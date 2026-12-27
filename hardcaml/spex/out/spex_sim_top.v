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
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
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
    host_owners,
    host_lane0_dir,
    host_pkt0_en,
    host_rec_we,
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
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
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
    input [5:0] host_owners;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_rec_we;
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

    wire [3:0] _3149;
    wire [2:0] _3178;
    wire [3:0] _3179;
    wire [2:0] _3176;
    wire [3:0] _3177;
    wire [3:0] _3180;
    wire [2:0] _3173;
    wire [3:0] _3174;
    wire [2:0] _3171;
    wire [3:0] _3172;
    wire [3:0] _3175;
    wire [3:0] _3181;
    wire [2:0] _3167;
    wire [3:0] _3168;
    wire [2:0] _3165;
    wire [3:0] _3166;
    wire [3:0] _3169;
    wire _3161;
    wire [3:0] _3163;
    wire _3158;
    wire [3:0] _3160;
    wire [3:0] _3164;
    wire [3:0] _3170;
    wire [3:0] _3182;
    wire _3154;
    wire [3:0] _3156;
    wire _3151;
    wire [3:0] _3153;
    wire [3:0] _3157;
    wire [3:0] _3183;
    wire [3:0] _3184;
    wire [3:0] _3186;
    wire [3:0] _1;
    reg [3:0] _3150;
    wire _3144;
    wire _3187;
    wire _3146;
    wire _3134;
    wire _3133;
    wire _3135;
    wire _3136;
    wire _3137;
    wire _3129;
    wire _3128;
    wire _3130;
    wire _3131;
    wire _3132;
    wire _3138;
    wire _3139;
    wire _3125;
    wire _3126;
    wire _3127;
    wire _3140;
    wire _3022;
    wire _3021;
    wire _3023;
    wire _3024;
    wire _3025;
    wire _3026;
    wire _3017;
    wire _3018;
    wire _3019;
    wire _3020;
    wire _3027;
    wire _3141;
    wire _2776;
    wire _2775;
    wire _2777;
    wire _2778;
    wire _2779;
    wire _2771;
    wire _2770;
    wire _2772;
    wire _2773;
    wire _2774;
    wire _2780;
    wire _2781;
    wire _2767;
    wire _2768;
    wire _2769;
    wire _2782;
    wire _2664;
    wire _2663;
    wire _2665;
    wire _2666;
    wire _2667;
    wire _2668;
    wire _2659;
    wire _2660;
    wire _2661;
    wire _2662;
    wire _2669;
    wire _2783;
    wire [1:0] _2416;
    wire _2417;
    wire _2415;
    wire _2418;
    wire _2419;
    wire _2413;
    wire _2414;
    wire _2420;
    wire _2391;
    wire _2392;
    wire _2393;
    wire _2394;
    wire _2395;
    wire [2:0] _2388;
    wire _2389;
    wire _2390;
    wire _2396;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2384;
    wire _2385;
    wire [2:0] _2378;
    wire _2379;
    wire _2380;
    wire _2386;
    wire _2372;
    wire _2373;
    wire _2374;
    wire _2375;
    wire _2376;
    wire _2370;
    wire _2371;
    wire _2377;
    wire _2387;
    wire _2397;
    wire _2421;
    wire _2784;
    wire _2359;
    wire _2360;
    wire _2361;
    wire _2362;
    wire _2363;
    wire _2357;
    wire _2358;
    wire _2364;
    wire _2349;
    wire _2350;
    wire _2351;
    wire _2352;
    wire _2353;
    wire _2347;
    wire _2348;
    wire _2354;
    wire _2340;
    wire _2341;
    wire _2342;
    wire _2343;
    wire _2344;
    wire _2338;
    wire _2339;
    wire _2345;
    wire _2355;
    wire _2365;
    wire _2331;
    wire _2332;
    wire _2333;
    wire _2334;
    wire _2335;
    wire _2325;
    wire _2326;
    wire _2327;
    wire _2328;
    wire _2329;
    wire _2323;
    wire _2324;
    wire _2330;
    wire _2336;
    wire _2366;
    wire [1:0] _2318;
    wire _2319;
    wire _2320;
    wire _2316;
    wire _2317;
    wire _2321;
    wire _2367;
    wire _2291;
    wire _2289;
    wire _2272;
    wire _2290;
    wire _2292;
    wire [7:0] _2256;
    wire [7:0] _2254;
    wire [7:0] _2244;
    wire [7:0] _2255;
    wire _2257;
    wire _2258;
    wire _2015;
    wire _2259;
    wire _2293;
    wire _2368;
    wire _2785;
    wire _3142;
    wire _3147;
    wire _3188;
    wire _3190;
    wire _3;
    reg _3145;
    wire [5:0] _3197;
    wire [1:0] _3191;
    wire [3:0] _3192;
    wire [5:0] _3193;
    wire [5:0] _3198;
    wire [1:0] _3202;
    wire _3204;
    wire _3205;
    wire [127:0] _3225;
    wire [127:0] _3221;
    wire [127:0] _3217;
    wire [127:0] _3213;
    wire [511:0] _3226;
    wire _3227;
    wire [1:0] _3207;
    wire [1:0] _3206;
    wire _3208;
    wire _3209;
    wire _3228;
    wire _3229;
    wire [1:0] _3231;
    wire [1:0] _3230;
    wire _3232;
    wire _3233;
    wire _3234;
    wire _3242;
    wire [3:0] _3464;
    wire [3:0] _3465;
    wire [3:0] _3460;
    wire _3461;
    wire _3462;
    wire _3463;
    wire [3:0] _3466;
    wire [3:0] _3468;
    wire [3:0] _11;
    reg [3:0] _3459;
    wire _3455;
    wire f_tb_lost;
    wire _3473;
    wire _3469;
    wire _3474;
    wire _3475;
    wire _3480;
    wire _3482;
    wire _13;
    reg _3478;
    wire _3517;
    wire _3518;
    wire _3520;
    wire _15;
    reg _3515;
    wire [7:0] _3530;
    wire [23:0] _3531;
    wire [7:0] _3558;
    wire [7:0] _26;
    reg [7:0] _3537;
    wire [2:0] _3634;
    wire [2:0] _3604;
    wire [2:0] _3605;
    wire [2:0] _3635;
    wire [2:0] _3637;
    wire [2:0] _3639;
    wire [2:0] _29;
    reg [2:0] _3601;
    wire [7:0] _3713;
    wire [2:0] _3706;
    wire [2:0] _3676;
    wire [2:0] _3677;
    wire [2:0] _3707;
    wire [2:0] _3709;
    wire [2:0] _3711;
    wire [2:0] _30;
    reg [2:0] _3673;
    wire [7:0] _3712;
    wire [15:0] _3714;
    wire [7:0] _3754;
    wire [7:0] _3755;
    wire [7:0] _3750;
    wire _3751;
    wire _3752;
    wire _3743;
    wire _3740;
    wire _3741;
    wire _3737;
    wire _3734;
    wire _3735;
    wire _3736;
    wire _3738;
    wire _3742;
    wire _3744;
    wire _3733;
    wire _3745;
    wire _3746;
    wire _3753;
    wire [7:0] _3756;
    wire [7:0] _3758;
    wire [7:0] _32;
    reg [7:0] _3749;
    wire [7:0] _3806;
    wire _3802;
    wire _3803;
    wire _3794;
    wire _3791;
    wire _3792;
    wire _3788;
    wire _3785;
    wire _3786;
    wire _3787;
    wire _3789;
    wire _3793;
    wire _3795;
    wire _3732;
    wire _3783;
    wire _3784;
    wire _3796;
    wire _3797;
    wire _3804;
    wire [7:0] _3807;
    wire [7:0] _3809;
    wire [7:0] _33;
    reg [7:0] _3800;
    wire [7:0] _3836;
    wire _3832;
    wire _3833;
    wire _3826;
    wire _3827;
    wire _3834;
    wire [7:0] _3837;
    wire [7:0] _3839;
    wire [7:0] _34;
    reg [7:0] _3830;
    wire [7:0] _3851;
    wire _3847;
    wire _3848;
    wire _3849;
    wire [7:0] _3852;
    wire [7:0] _3854;
    wire [7:0] _35;
    reg [7:0] _3845;
    wire [7:0] _3904;
    wire _3900;
    wire _3901;
    wire _3895;
    wire _3902;
    wire [7:0] _3905;
    wire _37;
    wire [7:0] _3907;
    wire [7:0] _38;
    reg [7:0] _3898;
    wire [39:0] _3908;
    wire _4068;
    wire _4069;
    wire _4066;
    wire _4070;
    reg [7:0] _4060;
    wire [7:0] _4051;
    wire [7:0] _4052;
    wire [7:0] _4053;
    reg [7:0] _4056;
    wire [7:0] _4038;
    wire [7:0] _40;
    wire [7:0] _4039;
    reg [7:0] _4042;
    wire [7:0] _4057;
    wire [7:0] _4061;
    wire _4063;
    wire _4064;
    wire _4035;
    wire _4036;
    wire _4033;
    wire _4037;
    wire _4029;
    wire [5:0] _4027;
    wire _4028;
    wire _4030;
    wire _4026;
    wire _4031;
    wire [3:0] f_trip_now;
    wire [3:0] _4072;
    wire [3:0] _4074;
    wire [3:0] _41;
    reg [3:0] trip_r;
    wire [31:0] _4113;
    wire [31:0] _4289;
    wire _4287;
    wire [31:0] _4290;
    wire _4279;
    wire [31:0] _4282;
    wire _4271;
    wire [31:0] _4274;
    wire _4263;
    wire [31:0] _4266;
    wire _4255;
    wire [31:0] _4258;
    wire _4247;
    wire [31:0] _4250;
    wire _4239;
    wire [31:0] _4242;
    wire _4231;
    wire [31:0] _4234;
    wire _4223;
    wire [31:0] _4226;
    wire _4215;
    wire [31:0] _4218;
    wire _4207;
    wire [31:0] _4210;
    wire _4199;
    wire [31:0] _4202;
    wire _4191;
    wire [31:0] _4194;
    wire _4183;
    wire [31:0] _4186;
    wire _4175;
    wire [31:0] _4178;
    wire _4167;
    wire [31:0] _4170;
    wire _4159;
    wire [31:0] _4162;
    wire _4151;
    wire [31:0] _4154;
    wire _4143;
    wire [31:0] _4146;
    wire _4135;
    wire [31:0] _4138;
    wire [11:0] _4129;
    wire [7:0] _4127;
    wire [5:0] _4126;
    wire [1:0] _4124;
    wire [1:0] _4125;
    wire [19:0] _4128;
    wire [31:0] _4130;
    wire [31:0] _4131;
    wire [30:0] _4132;
    wire [31:0] _4134;
    wire [31:0] _4139;
    wire [30:0] _4140;
    wire [31:0] _4142;
    wire [31:0] _4147;
    wire [30:0] _4148;
    wire [31:0] _4150;
    wire [31:0] _4155;
    wire [30:0] _4156;
    wire [31:0] _4158;
    wire [31:0] _4163;
    wire [30:0] _4164;
    wire [31:0] _4166;
    wire [31:0] _4171;
    wire [30:0] _4172;
    wire [31:0] _4174;
    wire [31:0] _4179;
    wire [30:0] _4180;
    wire [31:0] _4182;
    wire [31:0] _4187;
    wire [30:0] _4188;
    wire [31:0] _4190;
    wire [31:0] _4195;
    wire [30:0] _4196;
    wire [31:0] _4198;
    wire [31:0] _4203;
    wire [30:0] _4204;
    wire [31:0] _4206;
    wire [31:0] _4211;
    wire [30:0] _4212;
    wire [31:0] _4214;
    wire [31:0] _4219;
    wire [30:0] _4220;
    wire [31:0] _4222;
    wire [31:0] _4227;
    wire [30:0] _4228;
    wire [31:0] _4230;
    wire [31:0] _4235;
    wire [30:0] _4236;
    wire [31:0] _4238;
    wire [31:0] _4243;
    wire [30:0] _4244;
    wire [31:0] _4246;
    wire [31:0] _4251;
    wire [30:0] _4252;
    wire [31:0] _4254;
    wire [31:0] _4259;
    wire [30:0] _4260;
    wire [31:0] _4262;
    wire [31:0] _4267;
    wire [30:0] _4268;
    wire [31:0] _4270;
    wire [31:0] _4275;
    wire [30:0] _4276;
    wire [31:0] _4278;
    wire [31:0] _4283;
    wire [30:0] _4284;
    wire [31:0] _4286;
    wire [31:0] _4291;
    wire _4111;
    wire [31:0] _4292;
    reg _4077;
    wire _4078;
    wire [31:0] _4294;
    wire [31:0] _43;
    reg [31:0] _4114;
    wire _3004;
    wire _3016;
    wire _2646;
    wire _2658;
    wire _4300;
    wire _4299;
    wire _4301;
    wire _4306;
    wire _4308;
    wire _45;
    reg _4304;
    wire _4324;
    wire _4329;
    wire _4331;
    wire _47;
    reg _4327;
    wire [1:0] _4332;
    wire [2:0] _4411;
    wire [2:0] _4413;
    wire [2:0] _52;
    reg [2:0] _4410;
    wire _4406;
    wire [2:0] _4396;
    wire [2:0] _4393;
    wire [2:0] _4397;
    wire [2:0] _4389;
    wire [2:0] _4390;
    wire [2:0] _4398;
    wire _4376;
    wire _4372;
    wire _4373;
    wire _4374;
    wire _4375;
    wire _4377;
    wire _4383;
    wire _4365;
    wire _4366;
    wire _4364;
    wire _4367;
    wire _4368;
    wire _4369;
    wire _4361;
    wire _4362;
    wire [1:0] _55;
    wire _4359;
    wire _4360;
    wire _4363;
    wire _4370;
    wire _4352;
    wire _4356;
    wire _4348;
    wire _4349;
    wire _4344;
    wire _4350;
    wire _4342;
    wire _57;
    wire _4341;
    wire _4343;
    wire _4351;
    wire _4357;
    wire _4339;
    wire _59;
    wire _61;
    wire _4333;
    wire _4334;
    wire _4335;
    wire _4336;
    wire _4337;
    wire _4338;
    wire _4340;
    wire _4358;
    wire _4371;
    wire _4384;
    wire [2:0] _4399;
    wire _4401;
    wire _4402;
    wire _4407;
    wire _4415;
    wire _63;
    wire _4417;
    wire _64;
    reg _4405;
    wire _4425;
    wire _3893;
    wire _3892;
    wire _3894;
    wire _3890;
    wire f_cov_drop;
    wire _4418;
    wire _4423;
    wire _4426;
    wire _66;
    reg _4421;
    wire _4433;
    wire _3842;
    wire _4431;
    wire _4434;
    wire _68;
    reg _4429;
    wire _4473;
    wire _4447;
    wire f_pkt_drop1;
    wire _70;
    wire _4458;
    wire f_pkt_drop0;
    wire _71;
    wire _4465;
    wire _4463;
    wire _3824;
    wire _3817;
    wire _3825;
    wire _3781;
    wire _3777;
    wire _3782;
    wire _4460;
    wire _72;
    wire _4461;
    wire _4462;
    wire _4464;
    wire _4466;
    wire _4471;
    wire _4474;
    wire _73;
    reg _4469;
    wire _4485;
    wire _4475;
    wire _4476;
    wire _4481;
    wire _77;
    wire _4483;
    wire _4486;
    wire _78;
    reg _4479;
    wire _4527;
    wire _4508;
    wire _4496;
    wire _4498;
    wire _4494;
    wire _4500;
    wire _4501;
    wire _4502;
    reg _4489;
    wire _79;
    wire _4490;
    wire _80;
    wire _4492;
    wire _4503;
    wire _4505;
    wire _81;
    reg _4509;
    wire _82;
    wire _4524;
    wire [4:0] _84;
    wire [5:0] _4517;
    wire _4518;
    wire _4519;
    wire _86;
    wire _4520;
    wire [4:0] _4512;
    wire [4:0] _4510;
    wire [4:0] _88;
    wire _4511;
    wire [4:0] _4513;
    wire [5:0] _4514;
    wire _4515;
    wire _4516;
    wire _4521;
    wire _4525;
    wire _4526;
    wire _4528;
    wire _4529;
    wire _4693;
    wire _4691;
    wire _4690;
    wire _4692;
    wire _4694;
    wire _4682;
    wire _4680;
    wire _4678;
    wire _4676;
    wire _4674;
    wire _91;
    wire _4673;
    wire _4675;
    wire _4677;
    wire _4679;
    wire _4681;
    wire f_host_cov_we;
    wire _4684;
    wire _4685;
    wire [23:0] _4531;
    wire [23:0] _4534;
    wire [23:0] _4535;
    wire [23:0] _92;
    reg [23:0] _4532;
    wire [31:0] _4671;
    wire [11:0] _4665;
    wire _4662;
    wire _4663;
    wire [11:0] _4664;
    wire _4666;
    wire [11:0] _4667;
    wire [11:0] _4668;
    wire [11:0] _4577;
    wire [11:0] _4574;
    wire [12:0] _4571;
    wire [9:0] _4568;
    wire [12:0] _4569;
    wire [12:0] _4570;
    wire [2:0] _4540;
    wire [2:0] _4541;
    wire [2:0] _93;
    reg [2:0] _4565;
    wire [12:0] _4566;
    wire [12:0] _4549;
    wire [12:0] _4547;
    wire [12:0] _4546;
    wire [15:0] _4542;
    wire _4545;
    wire [12:0] _4548;
    wire [12:0] _4550;
    wire [12:0] _94;
    reg [12:0] _4561;
    wire _4567;
    wire [12:0] _4572;
    wire [12:0] _4558;
    wire _4573;
    wire [11:0] _4576;
    wire _4553;
    wire [15:0] _4551;
    wire _4552;
    wire _4554;
    wire _95;
    reg _4557;
    wire [11:0] _4578;
    wire [11:0] _96;
    reg [11:0] _4655;
    wire [11:0] _4581;
    wire [15:0] _4579;
    wire _4580;
    wire [11:0] _4583;
    wire [11:0] _97;
    reg [11:0] _4652;
    wire _4656;
    wire _4657;
    wire [11:0] _4658;
    wire [11:0] _4649;
    wire _4659;
    wire [11:0] _4660;
    wire _4648;
    wire [11:0] _4661;
    wire [7:0] _4644;
    wire _98;
    reg f_s2_two;
    wire [1:0] _4640;
    wire [6:0] _4634;
    wire [8:0] _4641;
    wire [7:0] _4632;
    wire [8:0] _4633;
    wire [8:0] _4642;
    wire _4643;
    wire [7:0] _4646;
    wire [31:0] _4669;
    wire [31:0] _100;
    wire [31:0] _4670;
    wire [31:0] _4672;
    reg [31:0] _4686[0:255];
    wire [7:0] _101;
    reg [7:0] _4630;
    wire [7:0] _102;
    reg [7:0] f_s2_addr;
    wire [7:0] _104;
    wire [7:0] _4623;
    wire _4599;
    wire _4595;
    wire _4596;
    wire _3885;
    wire _3888;
    wire _106;
    wire _3882;
    wire [24:0] _4538;
    reg [2:0] _4536;
    wire _4590;
    wire [12:0] _4586;
    reg [1:0] _4543;
    reg [15:0] _4544;
    wire _4585;
    wire [12:0] _4588;
    wire [24:0] _4591;
    wire [24:0] _4592;
    wire [24:0] _107;
    reg [24:0] f_wt_d;
    wire [7:0] _4593;
    wire _3886;
    wire _3887;
    wire [7:0] _4594;
    wire [7:0] _108;
    reg [7:0] f_s1_addr;
    wire _3870;
    wire _3862;
    wire [6:0] _3869;
    wire [7:0] f_cov_addr;
    wire _3875;
    wire _3861;
    wire _3876;
    wire _3877;
    wire _3878;
    wire _3883;
    wire _3884;
    wire _3889;
    wire _4597;
    wire _109;
    reg f_wt_v;
    wire _3856;
    wire _3855;
    wire f_cov_fire;
    wire _4598;
    wire _4600;
    wire _110;
    reg f_s1_v;
    wire _111;
    reg f_s2_v;
    wire [7:0] _4627;
    wire _113;
    wire [7:0] _4602;
    wire [7:0] _4603;
    wire [7:0] _4605;
    wire [7:0] _114;
    reg [7:0] _3523;
    wire _4607;
    wire _4609;
    wire _4610;
    wire _4612;
    wire _115;
    reg tr_full;
    wire _3510;
    wire _3511;
    wire [23:0] _3503;
    wire [23:0] _4615;
    wire [23:0] _4614;
    wire [23:0] _4616;
    wire [23:0] _4617;
    wire [23:0] _116;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _3504;
    wire [7:0] _118;
    wire [7:0] _3493;
    wire [7:0] _3494;
    wire _3496;
    wire _3497;
    wire _3491;
    wire _3492;
    wire _3498;
    wire _4619;
    wire _4621;
    wire _119;
    reg f_tr_first;
    wire _3499;
    wire _3505;
    wire _3486;
    wire _4622;
    wire _120;
    reg f_tr_on;
    wire _3487;
    wire _3506;
    wire _3512;
    wire _121;
    reg f_tw_v;
    wire [7:0] _4631;
    wire [31:0] _4687;
    reg [31:0] _4695;
    wire [31:0] _122;
    wire _4696;
    wire _4697;
    wire [31:0] _4699;
    wire _5354;
    wire _5355;
    wire [47:0] _5352;
    reg [47:0] _5356;
    wire _5348;
    wire _5349;
    reg [47:0] _5350;
    wire _5342;
    wire _5343;
    reg [47:0] _5344;
    wire [1:0] _4706;
    wire [1:0] _4707;
    wire [1:0] _125;
    reg [1:0] _4704;
    wire _5336;
    wire _5337;
    wire [30:0] _5310;
    wire [3:0] _5306;
    wire [27:0] _4715;
    wire [27:0] _4717;
    wire [27:0] _4718;
    wire [3:0] _4711;
    wire _4713;
    wire [27:0] _4719;
    wire [27:0] _126;
    reg [27:0] ts_hi_m1_n;
    wire [27:0] ts_hi_m1;
    wire [27:0] _5303;
    wire [3:0] _5300;
    reg [2:0] _4749;
    wire [2:0] _4741;
    wire [2:0] _4742;
    wire [2:0] _4735;
    wire _4731;
    wire _4732;
    wire _4729;
    wire _4733;
    wire [2:0] _4736;
    wire _4726;
    wire _4727;
    wire _4724;
    wire _4723;
    wire _4725;
    wire _4728;
    wire [2:0] _4738;
    wire [2:0] _4739;
    wire _4722;
    wire [2:0] _4740;
    wire _4721;
    wire [2:0] _4743;
    wire [2:0] _127;
    reg [2:0] _4746;
    wire [2:0] _4750;
    wire [2:0] _128;
    wire _5291;
    wire [2:0] _5293;
    reg [2:0] _4779;
    wire [2:0] _4771;
    wire [2:0] _4772;
    wire [2:0] _4765;
    wire _4761;
    wire _4762;
    wire _4759;
    wire _4763;
    wire [2:0] _4766;
    wire _4756;
    wire _4757;
    wire _4754;
    wire _4753;
    wire _4755;
    wire _4758;
    wire [2:0] _4768;
    wire [2:0] _4769;
    wire _4752;
    wire [2:0] _4770;
    wire _4751;
    wire [2:0] _4773;
    wire [2:0] _129;
    reg [2:0] _4776;
    wire [2:0] _4780;
    wire [2:0] _130;
    wire _5288;
    wire [2:0] _5290;
    wire [2:0] _5294;
    reg [2:0] _4809;
    wire [2:0] _4801;
    wire [2:0] _4802;
    wire [2:0] _4795;
    wire _4791;
    wire _4792;
    wire _4789;
    wire _4793;
    wire [2:0] _4796;
    wire _4786;
    wire _4787;
    wire _4784;
    wire _4783;
    wire _4785;
    wire _4788;
    wire [2:0] _4798;
    wire [2:0] _4799;
    wire _4782;
    wire [2:0] _4800;
    wire _4781;
    wire [2:0] _4803;
    wire [2:0] _131;
    reg [2:0] _4806;
    wire [2:0] _4810;
    wire [2:0] _132;
    wire _5284;
    wire [2:0] _5286;
    reg [2:0] _4839;
    wire [2:0] _4831;
    wire [2:0] _4832;
    wire [2:0] _4825;
    wire _4821;
    wire _4822;
    wire _4819;
    wire _4823;
    wire [2:0] _4826;
    wire _4816;
    wire _4817;
    wire _4814;
    wire _4813;
    wire _4815;
    wire _4818;
    wire [2:0] _4828;
    wire [2:0] _4829;
    wire _4812;
    wire [2:0] _4830;
    wire _4811;
    wire [2:0] _4833;
    wire [2:0] _133;
    reg [2:0] _4836;
    wire [2:0] _4840;
    wire [2:0] _134;
    wire _5281;
    wire [2:0] _5283;
    wire [2:0] _5287;
    wire [2:0] _5295;
    reg [2:0] _4869;
    wire [2:0] _4861;
    wire [2:0] _4862;
    wire [2:0] _4855;
    wire _4851;
    wire _4852;
    wire _4849;
    wire _4853;
    wire [2:0] _4856;
    wire _4846;
    wire _4847;
    wire _4844;
    wire _4843;
    wire _4845;
    wire _4848;
    wire [2:0] _4858;
    wire [2:0] _4859;
    wire _4842;
    wire [2:0] _4860;
    wire _4841;
    wire [2:0] _4863;
    wire [2:0] _135;
    reg [2:0] _4866;
    wire [2:0] _4870;
    wire [2:0] _136;
    wire _5276;
    wire [2:0] _5278;
    reg [2:0] _4899;
    wire [2:0] _4891;
    wire [2:0] _4892;
    wire [2:0] _4885;
    wire _4881;
    wire _4882;
    wire _4879;
    wire _4883;
    wire [2:0] _4886;
    wire _4876;
    wire _4877;
    wire _4874;
    wire _4873;
    wire _4875;
    wire _4878;
    wire [2:0] _4888;
    wire [2:0] _4889;
    wire _4872;
    wire [2:0] _4890;
    wire _4871;
    wire [2:0] _4893;
    wire [2:0] _137;
    reg [2:0] _4896;
    wire [2:0] _4900;
    wire [2:0] _138;
    wire _5273;
    wire [2:0] _5275;
    wire [2:0] _5279;
    reg [2:0] _4929;
    wire [2:0] _4921;
    wire [2:0] _4922;
    wire [2:0] _4915;
    wire _4911;
    wire _4912;
    wire _4909;
    wire _4913;
    wire [2:0] _4916;
    wire _4906;
    wire _4907;
    wire _4904;
    wire _4903;
    wire _4905;
    wire _4908;
    wire [2:0] _4918;
    wire [2:0] _4919;
    wire _4902;
    wire [2:0] _4920;
    wire _4901;
    wire [2:0] _4923;
    wire [2:0] _139;
    reg [2:0] _4926;
    wire [2:0] _4930;
    wire [2:0] _140;
    wire _5269;
    wire [2:0] _5271;
    reg [2:0] _4959;
    wire [2:0] _4951;
    wire [2:0] _4952;
    wire [2:0] _4945;
    wire _4941;
    wire _4942;
    wire _4939;
    wire _4943;
    wire [2:0] _4946;
    wire _4936;
    wire _4937;
    wire _4934;
    wire _4933;
    wire _4935;
    wire _4938;
    wire [2:0] _4948;
    wire [2:0] _4949;
    wire _4932;
    wire [2:0] _4950;
    wire _4931;
    wire [2:0] _4953;
    wire [2:0] _141;
    reg [2:0] _4956;
    wire [2:0] _4960;
    wire [2:0] _142;
    wire _5266;
    wire [2:0] _5268;
    wire [2:0] _5272;
    wire [2:0] _5280;
    wire [2:0] _5296;
    wire _5261;
    wire _5260;
    wire _5262;
    wire _5258;
    wire _5257;
    wire _5259;
    wire _5263;
    wire _5254;
    wire _5253;
    wire _5255;
    wire _5251;
    wire _5250;
    wire _5252;
    wire _5256;
    wire _5264;
    wire [2:0] _5297;
    reg [2:0] _4988;
    wire [2:0] _4980;
    wire [2:0] _4981;
    wire [2:0] _4974;
    wire _4970;
    wire _4971;
    wire _4968;
    wire _4972;
    wire [2:0] _4975;
    wire _4965;
    wire _4966;
    wire _4964;
    wire _4967;
    wire [2:0] _4977;
    wire [2:0] _4978;
    wire _4962;
    wire [2:0] _4979;
    wire _4961;
    wire [2:0] _4982;
    wire [2:0] _143;
    reg [2:0] _4985;
    wire [2:0] _4989;
    wire [2:0] _144;
    wire _5239;
    wire _5238;
    wire _5240;
    wire [2:0] _5242;
    reg [2:0] _5017;
    wire [2:0] _5009;
    wire [2:0] _5010;
    wire [2:0] _5003;
    wire _4999;
    wire _5000;
    wire _4997;
    wire _5001;
    wire [2:0] _5004;
    wire _4994;
    wire _4995;
    wire _4993;
    wire _4996;
    wire [2:0] _5006;
    wire [2:0] _5007;
    wire _4991;
    wire [2:0] _5008;
    wire _4990;
    wire [2:0] _5011;
    wire [2:0] _145;
    reg [2:0] _5014;
    wire [2:0] _5018;
    wire [2:0] _146;
    wire _5234;
    wire _5233;
    wire _5235;
    wire [2:0] _5237;
    wire _5243;
    wire [2:0] _5244;
    reg [2:0] _5046;
    wire [2:0] _5038;
    wire [2:0] _5039;
    wire [2:0] _5032;
    wire _5028;
    wire _5029;
    wire _5026;
    wire _5030;
    wire [2:0] _5033;
    wire _5023;
    wire _5024;
    wire _5022;
    wire _5025;
    wire [2:0] _5035;
    wire [2:0] _5036;
    wire _5020;
    wire [2:0] _5037;
    wire _5019;
    wire [2:0] _5040;
    wire [2:0] _147;
    reg [2:0] _5043;
    wire [2:0] _5047;
    wire [2:0] _148;
    wire _5227;
    wire _5226;
    wire _5228;
    wire [2:0] _5230;
    reg [2:0] _5075;
    wire [2:0] _5067;
    wire [2:0] _5068;
    wire [2:0] _5061;
    wire _5057;
    wire _5058;
    wire _5055;
    wire _5059;
    wire [2:0] _5062;
    wire _5052;
    wire _5053;
    wire _5051;
    wire _5054;
    wire [2:0] _5064;
    wire [2:0] _5065;
    wire _5049;
    wire [2:0] _5066;
    wire _5048;
    wire [2:0] _5069;
    wire [2:0] _149;
    reg [2:0] _5072;
    wire [2:0] _5076;
    wire [2:0] _150;
    wire _5222;
    wire _5221;
    wire _5223;
    wire [2:0] _5225;
    wire _5231;
    wire [2:0] _5232;
    wire _5245;
    wire [2:0] _5246;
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
    wire _5080;
    wire _5083;
    wire [2:0] _5093;
    wire [2:0] _5094;
    wire _5078;
    wire [2:0] _5095;
    wire _5077;
    wire [2:0] _5098;
    wire [2:0] _151;
    reg [2:0] _5101;
    wire [2:0] _5105;
    wire [2:0] _152;
    wire _5213;
    wire _5212;
    wire _5214;
    wire [2:0] _5216;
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
    wire [2:0] _153;
    reg [2:0] _5130;
    wire [2:0] _5134;
    wire [2:0] _154;
    wire _5208;
    wire _5207;
    wire _5209;
    wire [2:0] _5211;
    wire _5217;
    wire [2:0] _5218;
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
    wire [2:0] _155;
    reg [2:0] _5159;
    wire [2:0] _5163;
    wire [2:0] _156;
    wire _5201;
    wire _5200;
    wire _5202;
    wire [2:0] _5204;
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
    wire [2:0] _157;
    reg [2:0] _5188;
    wire [2:0] _5192;
    wire [2:0] _158;
    wire _5196;
    wire _5195;
    wire _5197;
    wire [2:0] _5199;
    wire _5205;
    wire [2:0] _5206;
    wire _5219;
    wire [2:0] _5220;
    wire _5247;
    wire [2:0] _5248;
    wire [2:0] _5249;
    wire [2:0] _5298;
    wire [3:0] _5299;
    wire [3:0] _5301;
    wire [3:0] _5193;
    wire _5302;
    wire [27:0] _5305;
    wire [31:0] _5307;
    wire _5308;
    wire _5309;
    wire [47:0] _5311;
    reg [47:0] _5314;
    wire [47:0] _159;
    reg [47:0] _5338;
    wire [1:0] _5331;
    wire [2:0] _5321;
    wire [2:0] _5319;
    wire [2:0] _5322;
    wire _3841;
    wire _4700;
    wire _4701;
    wire _5317;
    wire [2:0] _5323;
    reg [2:0] _5326;
    wire [2:0] _160;
    wire _4523;
    wire _5315;
    wire _162;
    wire _5316;
    wire [1:0] _5332;
    wire [1:0] _163;
    reg [1:0] _5329;
    reg [47:0] _5357;
    wire [4:0] _5569;
    wire _5570;
    wire _5571;
    reg [7:0] _5572;
    wire [4:0] _5563;
    wire _5564;
    wire _5565;
    reg [7:0] _5566;
    wire [4:0] _5557;
    wire _5558;
    wire _5559;
    reg [7:0] _5560;
    wire [4:0] _5551;
    wire _5552;
    wire _5553;
    reg [7:0] _5554;
    wire [4:0] _5545;
    wire _5546;
    wire _5547;
    reg [7:0] _5548;
    wire [4:0] _5539;
    wire _5540;
    wire _5541;
    reg [7:0] _5542;
    wire [4:0] _5533;
    wire _5534;
    wire _5535;
    reg [7:0] _5536;
    wire [4:0] _5527;
    wire _5528;
    wire _5529;
    reg [7:0] _5530;
    wire [4:0] _5521;
    wire _5522;
    wire _5523;
    reg [7:0] _5524;
    wire [4:0] _5515;
    wire _5516;
    wire _5517;
    reg [7:0] _5518;
    wire [4:0] _5509;
    wire _5510;
    wire _5511;
    reg [7:0] _5512;
    wire [4:0] _5503;
    wire _5504;
    wire _5505;
    reg [7:0] _5506;
    wire [4:0] _5497;
    wire _5498;
    wire _5499;
    reg [7:0] _5500;
    wire [4:0] _5491;
    wire _5492;
    wire _5493;
    reg [7:0] _5494;
    wire [4:0] _5485;
    wire _5486;
    wire _5487;
    reg [7:0] _5488;
    wire [4:0] _5479;
    wire _5480;
    wire _5481;
    reg [7:0] _5482;
    wire [4:0] _5473;
    wire _5474;
    wire _5475;
    reg [7:0] _5476;
    wire [4:0] _5467;
    wire _5468;
    wire _5469;
    reg [7:0] _5470;
    wire [4:0] _5461;
    wire _5462;
    wire _5463;
    reg [7:0] _5464;
    wire [4:0] _5455;
    wire _5456;
    wire _5457;
    reg [7:0] _5458;
    wire [4:0] _5449;
    wire _5450;
    wire _5451;
    reg [7:0] _5452;
    wire [4:0] _5443;
    wire _5444;
    wire _5445;
    reg [7:0] _5446;
    wire [4:0] _5437;
    wire _5438;
    wire _5439;
    reg [7:0] _5440;
    wire [4:0] _5431;
    wire _5432;
    wire _5433;
    reg [7:0] _5434;
    wire [4:0] _5425;
    wire _5426;
    wire _5427;
    reg [7:0] _5428;
    wire [4:0] _5419;
    wire _5420;
    wire _5421;
    reg [7:0] _5422;
    wire [4:0] _5413;
    wire _5414;
    wire _5415;
    reg [7:0] _5416;
    wire [4:0] _5407;
    wire _5408;
    wire _5409;
    reg [7:0] _5410;
    wire [4:0] _5401;
    wire _5402;
    wire _5403;
    reg [7:0] _5404;
    wire [4:0] _5395;
    wire _5396;
    wire _5397;
    reg [7:0] _5398;
    wire _5390;
    wire _5391;
    reg [7:0] _5392;
    wire [4:0] _5370;
    wire [4:0] _5371;
    wire [4:0] _5365;
    wire [4:0] _5366;
    wire [4:0] _5372;
    reg [4:0] _5375;
    wire [4:0] _166;
    wire _5384;
    wire _5385;
    reg [7:0] _5386;
    wire [4:0] _5379;
    wire [4:0] _5380;
    wire [4:0] _167;
    reg [4:0] _5369;
    reg [7:0] _5573;
    wire [31:0] _5574;
    wire [31:0] _5575;
    wire [31:0] _171;
    reg [31:0] ts_reg;
    wire [1:0] _4115;
    wire [1:0] _4117;
    reg [1:0] _4120;
    reg _4110;
    reg [1:0] _4123;
    reg _4081;
    wire [127:0] _5582;
    wire [127:0] _5581;
    wire [127:0] _5580;
    wire [127:0] _5579;
    wire [511:0] _5583;
    wire _5584;
    wire [1:0] _5576;
    wire _5578;
    wire _5585;
    wire [5:0] _5586;
    wire [1:0] _5587;
    wire _5589;
    wire [1:0] _5590;
    wire _5592;
    wire _5593;
    wire [7:0] _5864;
    wire [7:0] _5865;
    wire [7:0] _4048;
    wire [7:0] _4049;
    wire _5848;
    wire [1:0] _5844;
    wire _5846;
    wire _5849;
    wire _5842;
    wire [1:0] _5838;
    wire _5840;
    wire _5843;
    wire _5836;
    wire [1:0] _5832;
    wire _5834;
    wire _5837;
    wire _5830;
    wire [1:0] _5826;
    wire _5828;
    wire _5831;
    wire _5824;
    wire [1:0] _5820;
    wire _5822;
    wire _5825;
    wire _5818;
    wire [1:0] _5814;
    wire _5816;
    wire _5819;
    wire _5812;
    wire [1:0] _5808;
    wire _5810;
    wire _5813;
    wire _5806;
    wire [1:0] _5802;
    wire _5804;
    wire _5807;
    wire [7:0] _5850;
    wire _5798;
    wire [1:0] _5794;
    wire _5796;
    wire _5799;
    wire _5792;
    wire [1:0] _5788;
    wire _5790;
    wire _5793;
    wire _5786;
    wire [1:0] _5782;
    wire _5784;
    wire _5787;
    wire _5780;
    wire [1:0] _5776;
    wire _5778;
    wire _5781;
    wire _5774;
    wire [1:0] _5770;
    wire _5772;
    wire _5775;
    wire _5768;
    wire [1:0] _5764;
    wire _5766;
    wire _5769;
    wire _5762;
    wire [1:0] _5758;
    wire _5760;
    wire _5763;
    wire _5756;
    wire [1:0] _5752;
    wire _5754;
    wire _5757;
    wire [7:0] _5800;
    wire _5749;
    wire [1:0] _5745;
    wire _5747;
    wire _5750;
    wire _5743;
    wire [1:0] _5739;
    wire _5741;
    wire _5744;
    wire _5737;
    wire [1:0] _5733;
    wire _5735;
    wire _5738;
    wire _5731;
    wire [1:0] _5727;
    wire _5729;
    wire _5732;
    wire _5725;
    wire [1:0] _5721;
    wire _5723;
    wire _5726;
    wire _5719;
    wire [1:0] _5715;
    wire _5717;
    wire _5720;
    wire _5713;
    wire [1:0] _5709;
    wire _5711;
    wire _5714;
    wire _5707;
    wire [1:0] _5703;
    wire _5705;
    wire _5708;
    wire [7:0] _5751;
    wire _5700;
    wire [1:0] _5696;
    wire _5698;
    wire _5701;
    wire _5694;
    wire [1:0] _5690;
    wire _5692;
    wire _5695;
    wire _5688;
    wire [1:0] _5684;
    wire _5686;
    wire _5689;
    wire _5682;
    wire [1:0] _5678;
    wire _5680;
    wire _5683;
    wire _5676;
    wire [1:0] _5672;
    wire _5674;
    wire _5677;
    wire _5670;
    wire [1:0] _5666;
    wire _5668;
    wire _5671;
    wire _5664;
    wire [1:0] _5660;
    wire _5662;
    wire _5665;
    wire _5658;
    wire [1:0] _5654;
    wire _5656;
    wire _5659;
    wire [7:0] _5702;
    wire _5651;
    wire [1:0] _5647;
    wire _5649;
    wire _5652;
    wire _5645;
    wire [1:0] _5641;
    wire _5643;
    wire _5646;
    wire _5639;
    wire [1:0] _5635;
    wire _5637;
    wire _5640;
    wire _5633;
    wire [1:0] _5629;
    wire _5631;
    wire _5634;
    wire _5627;
    wire [1:0] _5623;
    wire _5625;
    wire _5628;
    wire _5621;
    wire [1:0] _5617;
    wire _5619;
    wire _5622;
    wire _5615;
    wire [1:0] _5611;
    wire _5613;
    wire _5616;
    wire _5609;
    wire [1:0] _5605;
    wire _5607;
    wire _5610;
    wire [7:0] _5653;
    reg [7:0] _5801;
    wire [7:0] _5851;
    wire [7:0] _5852;
    wire [7:0] _5603;
    wire [7:0] _5604;
    wire [7:0] _5853;
    wire [7:0] _5855;
    wire _5596;
    reg [7:0] _5597;
    wire [7:0] _181;
    wire [7:0] _5598;
    wire [7:0] _182;
    wire [7:0] _5856;
    wire [7:0] _5858;
    wire [7:0] _5860;
    wire [7:0] _183;
    reg [7:0] _5863;
    wire [7:0] _184;
    wire [1:0] _4043;
    wire [3:0] _4044;
    wire [7:0] _4045;
    wire [7:0] _4046;
    wire [7:0] _4047;
    wire [7:0] f_poe;
    wire [7:0] _5866;
    wire [7:0] _187;
    wire [7:0] _9189;
    reg _4019;
    wire _4017;
    wire _4016;
    wire _4014;
    wire _4015;
    wire _4013;
    wire _4012;
    wire _4011;
    wire [2:0] _4010;
    reg _4018;
    wire _4009;
    wire _4020;
    reg _4007;
    wire _4005;
    wire _4004;
    wire _4002;
    wire _4003;
    wire _4001;
    wire _4000;
    wire _3999;
    wire [2:0] _3998;
    reg _4006;
    wire _3997;
    wire _4008;
    reg _3995;
    wire _3993;
    wire _3992;
    wire _3990;
    wire _3991;
    wire _3989;
    wire _3988;
    wire _3987;
    wire [2:0] _3986;
    reg _3994;
    wire _3985;
    wire _3996;
    reg _3983;
    wire _3981;
    wire _3980;
    wire _3978;
    wire _3979;
    wire _3977;
    wire _3976;
    wire _3975;
    wire [2:0] _3974;
    reg _3982;
    wire _3973;
    wire _3984;
    reg _3971;
    wire _3969;
    wire _3968;
    wire _3966;
    wire _3967;
    wire _3965;
    wire _3964;
    wire _3963;
    wire [2:0] _3962;
    reg _3970;
    wire _3961;
    wire _3972;
    reg _3959;
    wire _3957;
    wire _3956;
    wire _3954;
    wire _3955;
    wire _3953;
    wire _3952;
    wire _3951;
    wire [2:0] _3950;
    reg _3958;
    wire _3949;
    wire _3960;
    reg _3947;
    wire _3945;
    wire _3944;
    wire _3942;
    wire _3943;
    wire _3941;
    wire _3940;
    wire _3939;
    wire [2:0] _3938;
    reg _3946;
    wire _3937;
    wire _3948;
    wire _5885;
    wire _189;
    wire _5883;
    wire _5884;
    wire _5886;
    wire _5888;
    wire _190;
    reg _3933;
    wire _192;
    wire f_lane1_ck;
    wire _5907;
    wire _194;
    wire _5905;
    wire _5906;
    wire _5908;
    wire _5910;
    wire _195;
    reg _3929;
    wire _197;
    wire f_lane0_ck;
    reg _3935;
    wire _3925;
    wire _3924;
    wire _3922;
    wire _3923;
    wire _3921;
    wire _3920;
    wire [7:0] _3916;
    wire [7:0] _3917;
    wire [3:0] _9177;
    wire [7:0] _9179;
    wire [5:0] _9173;
    wire [7:0] _9175;
    wire [6:0] _9169;
    wire [7:0] _9171;
    wire _9168;
    wire [7:0] _9172;
    wire _9167;
    wire [7:0] _9176;
    wire _9166;
    wire [7:0] _9180;
    wire [7:0] _9181;
    wire [3:0] _2239;
    wire [7:0] _2241;
    wire [5:0] _2235;
    wire [7:0] _2237;
    wire [6:0] _2231;
    wire [7:0] _2233;
    wire [7:0] _2228;
    wire [7:0] _2227;
    reg [7:0] _2230;
    wire _2210;
    wire [7:0] _2234;
    wire _2209;
    wire [7:0] _2238;
    wire _2208;
    wire [7:0] _2242;
    wire _2195;
    wire f_a_tx_en;
    wire [7:0] _2243;
    wire [7:0] _5854;
    wire [7:0] _9164;
    wire [1:0] _9157;
    wire _9159;
    wire [1:0] _9154;
    wire _9156;
    wire [1:0] _9151;
    wire _9153;
    wire [1:0] _9148;
    wire _9150;
    wire [1:0] _9145;
    wire _9147;
    wire [1:0] _9142;
    wire _9144;
    wire [1:0] _9139;
    wire _9141;
    wire [1:0] _9136;
    wire _9138;
    wire [7:0] _9160;
    wire [1:0] _9131;
    wire _9133;
    wire [1:0] _9128;
    wire _9130;
    wire [1:0] _9125;
    wire _9127;
    wire [1:0] _9122;
    wire _9124;
    wire [1:0] _9119;
    wire _9121;
    wire [1:0] _9116;
    wire _9118;
    wire [1:0] _9113;
    wire _9115;
    wire [1:0] _9110;
    wire _9112;
    wire [7:0] _9134;
    wire [1:0] _9106;
    wire _9108;
    wire [1:0] _9103;
    wire _9105;
    wire [1:0] _9100;
    wire _9102;
    wire [1:0] _9097;
    wire _9099;
    wire [1:0] _9094;
    wire _9096;
    wire [1:0] _9091;
    wire _9093;
    wire [1:0] _9088;
    wire _9090;
    wire [1:0] _9085;
    wire _9087;
    wire [7:0] _9109;
    wire [1:0] _9081;
    wire _9083;
    wire [1:0] _9078;
    wire _9080;
    wire [1:0] _9075;
    wire _9077;
    wire [1:0] _9072;
    wire _9074;
    wire [1:0] _9069;
    wire _9071;
    wire [1:0] _9066;
    wire _9068;
    wire [1:0] _9063;
    wire _9065;
    wire [1:0] _9060;
    wire _9062;
    wire [7:0] _9084;
    wire [1:0] _9056;
    wire _9058;
    wire [1:0] _9053;
    wire _9055;
    wire [1:0] _9050;
    wire _9052;
    wire [1:0] _9047;
    wire _9049;
    wire [1:0] _9044;
    wire _9046;
    wire [1:0] _9041;
    wire _9043;
    wire [1:0] _9038;
    wire _9040;
    wire [1:0] _9035;
    wire _9037;
    wire [7:0] _9059;
    reg [7:0] _9135;
    wire [7:0] _9161;
    wire [7:0] _9162;
    wire [1:0] _2248;
    wire [3:0] _2249;
    wire [7:0] _2250;
    wire [7:0] _2251;
    wire [1:0] _2245;
    wire [3:0] _2246;
    wire [7:0] _2247;
    wire [7:0] _2252;
    wire [7:0] _2253;
    wire [1:0] _2189;
    wire _2191;
    wire _2192;
    wire [1:0] _2185;
    wire _2187;
    wire _2188;
    wire [1:0] _2181;
    wire _2183;
    wire _2184;
    wire [1:0] _2177;
    wire _2179;
    wire _2180;
    wire [1:0] _2173;
    wire _2175;
    wire _2176;
    wire [1:0] _2169;
    wire _2171;
    wire _2172;
    wire [1:0] _2165;
    wire _2167;
    wire _2168;
    wire [15:0] _2160;
    wire [1:0] _2161;
    wire _2163;
    wire _2164;
    wire [7:0] _2193;
    wire [1:0] _2154;
    wire _2156;
    wire _2157;
    wire [1:0] _2150;
    wire _2152;
    wire _2153;
    wire [1:0] _2146;
    wire _2148;
    wire _2149;
    wire [1:0] _2142;
    wire _2144;
    wire _2145;
    wire [1:0] _2138;
    wire _2140;
    wire _2141;
    wire [1:0] _2134;
    wire _2136;
    wire _2137;
    wire [1:0] _2130;
    wire _2132;
    wire _2133;
    wire [15:0] _2125;
    wire [1:0] _2126;
    wire _2128;
    wire _2129;
    wire [7:0] _2158;
    wire [1:0] _2120;
    wire _2122;
    wire _2123;
    wire [1:0] _2116;
    wire _2118;
    wire _2119;
    wire [1:0] _2112;
    wire _2114;
    wire _2115;
    wire [1:0] _2108;
    wire _2110;
    wire _2111;
    wire [1:0] _2104;
    wire _2106;
    wire _2107;
    wire [1:0] _2100;
    wire _2102;
    wire _2103;
    wire [1:0] _2096;
    wire _2098;
    wire _2099;
    wire [15:0] _2091;
    wire [1:0] _2092;
    wire _2094;
    wire _2095;
    wire [7:0] _2124;
    wire [1:0] _2086;
    wire _2088;
    wire _2089;
    wire [1:0] _2082;
    wire _2084;
    wire _2085;
    wire [1:0] _2078;
    wire _2080;
    wire _2081;
    wire [1:0] _2074;
    wire _2076;
    wire _2077;
    wire [1:0] _2070;
    wire _2072;
    wire _2073;
    wire [1:0] _2066;
    wire _2068;
    wire _2069;
    wire [1:0] _2062;
    wire _2064;
    wire _2065;
    wire [15:0] _2057;
    wire [1:0] _2058;
    wire _2060;
    wire _2061;
    wire [7:0] _2090;
    wire [1:0] _2052;
    wire _2054;
    wire _2055;
    wire [1:0] _2048;
    wire _2050;
    wire _2051;
    wire [1:0] _2044;
    wire _2046;
    wire _2047;
    wire [1:0] _2040;
    wire _2042;
    wire _2043;
    wire [1:0] _2036;
    wire _2038;
    wire _2039;
    wire [1:0] _2032;
    wire _2034;
    wire _2035;
    wire [1:0] _2028;
    wire _2030;
    wire _2031;
    wire [15:0] _2023;
    wire [1:0] _2024;
    wire _2026;
    wire _2027;
    wire [7:0] _2056;
    reg [7:0] _2159;
    wire [7:0] _2194;
    wire [7:0] f_a_mask;
    wire [7:0] _9033;
    wire [7:0] _9034;
    wire [7:0] _9163;
    wire [7:0] _9165;
    wire [7:0] _9182;
    wire _5913;
    reg [7:0] _5914;
    wire [7:0] _198;
    wire [7:0] _5915;
    wire [7:0] _199;
    wire _2013;
    wire f_drive;
    wire _5601;
    wire [7:0] _9183;
    wire _3296;
    reg _3299;
    wire _3300;
    wire _3290;
    reg _3293;
    wire _201;
    wire _203;
    wire _3287;
    wire _3288;
    wire [7:0] _3279;
    wire [7:0] _3278;
    wire [7:0] _3280;
    wire _3281;
    wire _3282;
    wire _3275;
    wire _3276;
    wire [6:0] _3269;
    wire _3270;
    wire [6:0] _3264;
    wire _3268;
    wire _3271;
    wire _3277;
    wire _3283;
    wire _3263;
    wire _3284;
    wire [7:0] _3259;
    wire _3260;
    wire _3261;
    wire [6:0] _3253;
    wire _3254;
    wire [6:0] _3248;
    wire _3252;
    wire _3255;
    wire _3262;
    wire _3285;
    wire [31:0] _205;
    wire [31:0] _9024;
    wire [31:0] _6030;
    wire [30:0] _6028;
    wire [31:0] _6029;
    wire [31:0] _6031;
    wire [30:0] _6025;
    wire [31:0] _6026;
    wire [30:0] _6018;
    wire [31:0] _6019;
    wire [31:0] _6021;
    wire [30:0] _6015;
    wire [31:0] _6016;
    wire [30:0] _6008;
    wire [31:0] _6009;
    wire [31:0] _6011;
    wire [30:0] _6005;
    wire [31:0] _6006;
    wire [30:0] _5998;
    wire [31:0] _5999;
    wire [31:0] _6001;
    wire [30:0] _5995;
    wire [31:0] _5996;
    wire [30:0] _5988;
    wire [31:0] _5989;
    wire [31:0] _5991;
    wire [30:0] _5985;
    wire [31:0] _5986;
    wire [30:0] _5978;
    wire [31:0] _5979;
    wire [31:0] _5981;
    wire [30:0] _5975;
    wire [31:0] _5976;
    wire [30:0] _5968;
    wire [31:0] _5969;
    wire [31:0] _5971;
    wire [30:0] _5965;
    wire [31:0] _5966;
    wire [30:0] _5958;
    wire [31:0] _5959;
    wire [31:0] _5961;
    wire [30:0] _5955;
    wire [31:0] _5956;
    wire [7:0] _5949;
    wire [7:0] _5948;
    wire [7:0] _5947;
    wire [7:0] _5946;
    wire [7:0] _5945;
    wire [7:0] _5944;
    wire [7:0] _5943;
    wire [7:0] _5942;
    wire [7:0] _5941;
    wire [7:0] _5940;
    wire [7:0] _5939;
    wire [7:0] _5938;
    wire [7:0] _5937;
    wire [7:0] _5936;
    wire [7:0] _5935;
    wire [7:0] _5934;
    wire [3:0] _5931;
    wire [3:0] _5933;
    reg [7:0] _5950;
    wire [31:0] _5951;
    wire _5928;
    wire _5929;
    wire [31:0] _6033;
    wire [31:0] _5923;
    wire [31:0] _6034;
    wire [31:0] _206;
    reg [31:0] _5921;
    wire [31:0] _5952;
    wire _5953;
    wire [31:0] _5962;
    wire _5963;
    wire [31:0] _5972;
    wire _5973;
    wire [31:0] _5982;
    wire _5983;
    wire [31:0] _5992;
    wire _5993;
    wire [31:0] _6002;
    wire _6003;
    wire [31:0] _6012;
    wire _6013;
    wire [31:0] _6022;
    wire _6023;
    wire [31:0] _6032;
    wire [31:0] _9025;
    wire f_sw_match;
    wire _9027;
    wire _9029;
    wire _9018;
    wire _9019;
    wire _9021;
    wire _9023;
    wire f_sw_last;
    wire _9014;
    wire _208;
    wire _9008;
    wire _9009;
    wire _9010;
    wire _9011;
    wire _9016;
    wire _5917;
    wire _3239;
    wire _3237;
    wire _3240;
    reg [1:0] _9004;
    wire [1:0] _8996;
    wire [1:0] _8992;
    wire _8983;
    wire [1:0] _8985;
    wire _8982;
    wire [1:0] _8987;
    wire _8981;
    wire [1:0] _8989;
    wire [1:0] _8990;
    wire [1:0] _8993;
    wire _8978;
    wire [1:0] _8980;
    wire _8976;
    wire [1:0] _8994;
    wire _8975;
    wire [1:0] _8997;
    wire _8971;
    wire _8969;
    wire _8972;
    wire _8973;
    wire _2004;
    wire _2005;
    wire _2002;
    wire _2006;
    wire [7:0] _1997;
    wire [7:0] _1996;
    wire [7:0] _1998;
    wire _2000;
    wire _2007;
    wire _1995;
    wire _2008;
    wire [7:0] _1990;
    wire _1992;
    wire _1983;
    wire [15:0] _1978;
    wire _1979;
    wire _1980;
    wire _1977;
    wire _1981;
    wire _1984;
    wire _1976;
    wire _1985;
    wire _1973;
    wire _1969;
    wire _1970;
    wire _1967;
    wire _1971;
    wire _1974;
    wire _1965;
    wire [15:0] _1960;
    wire _1961;
    wire _1951;
    wire _1962;
    wire _1949;
    wire _1963;
    wire _1966;
    wire [1:0] _1948;
    reg _1986;
    wire _1946;
    wire _1944;
    wire _1947;
    wire _1987;
    wire _1937;
    wire _1936;
    wire _1938;
    wire _1939;
    wire _1940;
    wire [3:0] _1934;
    reg _1941;
    wire _1942;
    wire [15:0] _1926;
    wire [15:0] _1925;
    wire [15:0] _1927;
    wire [14:0] _1923;
    wire [14:0] _1922;
    wire _1924;
    wire [15:0] _1929;
    wire _1931;
    wire [16:0] _1916;
    reg [16:0] _1917;
    wire [15:0] _1906;
    wire [15:0] _1905;
    wire [15:0] _1907;
    wire [14:0] _1901;
    wire [14:0] _1900;
    wire _1898;
    wire _1899;
    wire [14:0] _1902;
    wire _1904;
    wire [15:0] _1909;
    wire [16:0] _1910;
    wire [16:0] _1911;
    reg [16:0] _1914;
    wire [16:0] _1918;
    wire _1919;
    wire _1920;
    wire [15:0] _1892;
    wire [14:0] _1890;
    wire [15:0] _1891;
    wire _1889;
    wire [15:0] _1893;
    wire _1895;
    reg [16:0] _1885;
    wire [13:0] _1833;
    wire [16:0] _1878;
    wire [15:0] _1830;
    wire [14:0] _1827;
    wire [14:0] _1826;
    wire _1824;
    wire _1825;
    wire [14:0] _1828;
    wire [15:0] _1829;
    wire _1821;
    wire _1820;
    wire _1818;
    wire _1819;
    wire _1822;
    wire [15:0] _1831;
    wire [16:0] _1832;
    wire [16:0] _1879;
    reg [16:0] _1882;
    wire [16:0] _1886;
    wire [16:0] _1816;
    wire _1887;
    wire _1888;
    wire _1896;
    wire _1921;
    wire [1:0] _1812;
    reg [15:0] _1813;
    wire _1815;
    wire _1932;
    wire [7:0] _1806;
    wire _1808;
    wire _1809;
    wire _1805;
    wire _1810;
    wire [7:0] _1799;
    wire [7:0] _1797;
    wire [7:0] _1798;
    wire [7:0] _1800;
    wire _1802;
    wire _1803;
    wire _1811;
    wire _1933;
    wire _1943;
    wire _1988;
    wire _1989;
    wire _1993;
    wire _1994;
    wire f_fire3;
    wire _1363;
    wire _1364;
    wire _1361;
    wire _1365;
    wire [7:0] _1356;
    wire [7:0] _1355;
    wire [7:0] _1357;
    wire _1359;
    wire _1366;
    wire _1354;
    wire _1367;
    wire [7:0] _1297;
    wire _1299;
    wire _1288;
    wire _1284;
    wire _1285;
    wire _1282;
    wire _1286;
    wire _1289;
    wire _1281;
    wire _1290;
    wire _1270;
    wire _1266;
    wire _1267;
    wire _1264;
    wire _1268;
    wire _1271;
    wire _1262;
    wire [15:0] _1257;
    wire _1258;
    wire _1248;
    wire _1259;
    wire _1246;
    wire _1260;
    wire _1263;
    wire [1:0] _1245;
    reg _1291;
    wire _1243;
    wire _1241;
    wire _1244;
    wire _1292;
    wire _1076;
    wire _1075;
    wire _1077;
    wire _1078;
    wire _1079;
    wire [3:0] _1073;
    reg _1236;
    wire _1237;
    wire [15:0] _1065;
    wire [15:0] _1064;
    wire [15:0] _1066;
    wire [14:0] _1061;
    wire _1063;
    wire [15:0] _1068;
    wire _1070;
    reg [16:0] _1056;
    wire [15:0] _1045;
    wire [15:0] _1044;
    wire [15:0] _1046;
    wire [14:0] _1040;
    wire [14:0] _1039;
    wire _1037;
    wire _1038;
    wire [14:0] _1041;
    wire _1043;
    wire [15:0] _1048;
    wire [16:0] _1049;
    wire [16:0] _1050;
    reg [16:0] _1053;
    wire [16:0] _1057;
    wire _1058;
    wire _1059;
    wire [15:0] _1031;
    wire [14:0] _1029;
    wire [15:0] _1030;
    wire _1028;
    wire [15:0] _1032;
    wire _1034;
    reg [16:0] _1024;
    wire [16:0] _1017;
    wire [15:0] _735;
    wire [14:0] _732;
    wire [14:0] _731;
    wire _729;
    wire _730;
    wire [14:0] _733;
    wire [15:0] _734;
    wire _726;
    wire _721;
    wire _719;
    wire _720;
    wire _727;
    wire [15:0] _736;
    wire [16:0] _737;
    wire [16:0] _1018;
    reg [16:0] _1021;
    wire [16:0] _1025;
    wire [16:0] _711;
    wire _1026;
    wire _1027;
    wire _1035;
    wire _1060;
    wire [1:0] _706;
    reg [15:0] _707;
    wire _709;
    wire _1071;
    wire [7:0] _700;
    wire _702;
    wire _703;
    wire _685;
    wire _704;
    wire [7:0] _678;
    wire [7:0] _676;
    wire [7:0] _677;
    wire [7:0] _679;
    wire _681;
    wire [5:0] _666;
    wire [127:0] _8962;
    reg [127:0] _8963;
    wire [127:0] _8959;
    wire _8955;
    wire [127:0] _8956;
    reg [2:0] _8950;
    wire [2:0] _8941;
    wire [2:0] _8937;
    wire _8932;
    wire [2:0] _8934;
    wire [2:0] _8930;
    wire [2:0] _8931;
    wire [7:0] _4101;
    wire _4103;
    wire _4104;
    wire _4099;
    wire _4097;
    wire _4098;
    wire _4100;
    wire f_unexp_now;
    reg _6049;
    wire _6038;
    wire _6039;
    wire _6041;
    wire _6042;
    wire _6037;
    wire _6035;
    wire _6043;
    wire _209;
    reg _6046;
    wire _6050;
    wire _210;
    wire _4095;
    reg [15:0] _8925;
    wire [15:0] _8916;
    wire _8912;
    wire [14:0] _8911;
    wire [15:0] _8913;
    wire [15:0] _8908;
    wire [15:0] _8909;
    wire _8905;
    wire _8906;
    wire _8907;
    wire [15:0] _8910;
    wire _8902;
    wire _8903;
    wire [15:0] _8914;
    wire [2:0] _7034;
    wire [2:0] _7032;
    wire [2:0] _7031;
    wire [2:0] _7030;
    wire [2:0] _7029;
    wire _1790;
    wire _1791;
    wire _1788;
    wire _1792;
    wire [7:0] _1783;
    wire [7:0] _1782;
    wire [7:0] _1784;
    wire _1786;
    wire _1793;
    wire _1781;
    wire _1794;
    wire [7:0] _1776;
    wire _1778;
    wire _1769;
    wire _1765;
    wire _1766;
    wire _1763;
    wire _1767;
    wire _1770;
    wire _1762;
    wire _1771;
    wire _1759;
    wire _1755;
    wire _1756;
    wire _1753;
    wire _1757;
    wire _1760;
    wire _1751;
    wire [15:0] _1746;
    wire _1747;
    wire _1737;
    wire _1748;
    wire _1735;
    wire _1749;
    wire _1752;
    wire [1:0] _1734;
    reg _1772;
    wire _1732;
    wire _1730;
    wire _1733;
    wire _1773;
    wire _1723;
    wire _1722;
    wire _1724;
    wire _1725;
    wire _1726;
    wire [3:0] _1720;
    reg _1727;
    wire _1728;
    wire [15:0] _1712;
    wire [15:0] _1711;
    wire [15:0] _1713;
    wire [14:0] _1708;
    wire _1710;
    wire [15:0] _1715;
    wire _1717;
    reg [16:0] _1703;
    wire [15:0] _1692;
    wire [15:0] _1691;
    wire [15:0] _1693;
    wire [14:0] _1687;
    wire [14:0] _1686;
    wire _1684;
    wire _1685;
    wire [14:0] _1688;
    wire _1690;
    wire [15:0] _1695;
    wire [16:0] _1696;
    wire [16:0] _1697;
    reg [16:0] _1700;
    wire [16:0] _1704;
    wire _1705;
    wire _1706;
    wire [15:0] _1678;
    wire [14:0] _1676;
    wire [15:0] _1677;
    wire _1675;
    wire [15:0] _1679;
    wire _1681;
    reg [16:0] _1671;
    wire [16:0] _1664;
    wire [15:0] _1616;
    wire [14:0] _1613;
    wire [14:0] _1612;
    wire _1610;
    wire _1611;
    wire [14:0] _1614;
    wire [15:0] _1615;
    wire _1607;
    wire _1606;
    wire _1604;
    wire _1605;
    wire _1608;
    wire [15:0] _1617;
    wire [16:0] _1618;
    wire [16:0] _1665;
    reg [16:0] _1668;
    wire [16:0] _1672;
    wire [16:0] _1602;
    wire _1673;
    wire _1674;
    wire _1682;
    wire _1707;
    wire [1:0] _1598;
    reg [15:0] _1599;
    wire _1601;
    wire _1718;
    wire [7:0] _1592;
    wire _1594;
    wire _1595;
    wire _1591;
    wire _1596;
    wire [7:0] _1585;
    wire [7:0] _1583;
    wire [7:0] _1584;
    wire [7:0] _1586;
    wire _1588;
    wire _1589;
    wire _1597;
    wire _1719;
    wire _1729;
    wire _1774;
    wire _1775;
    wire _1779;
    wire _1780;
    wire f_fire2;
    wire [1:0] _2018;
    wire _1576;
    wire _1577;
    wire _1574;
    wire _1578;
    wire [7:0] _1569;
    wire [7:0] _1568;
    wire [7:0] _1570;
    wire _1572;
    wire _1579;
    wire _1567;
    wire _1580;
    wire _1351;
    wire _1348;
    wire _1334;
    wire _1331;
    wire _1332;
    wire _1333;
    wire f_valid3;
    wire [7:0] _1338;
    wire _1322;
    wire _1319;
    wire _1320;
    wire _1321;
    wire f_valid2;
    wire [7:0] _1326;
    wire [7:0] _1314;
    wire [7:0] _1305;
    wire [7:0] _1306;
    wire [7:0] _1315;
    wire [7:0] _1327;
    wire [7:0] f_relevant;
    wire [7:0] _1340;
    wire _1342;
    wire _1343;
    wire _1301;
    wire _1302;
    wire f_amb_now;
    wire _1345;
    wire _1349;
    wire _1352;
    wire [7:0] _1295;
    reg [7:0] _6072;
    wire [7:0] _6061;
    wire [7:0] _6054;
    wire [7:0] _6055;
    wire [7:0] _6056;
    wire [7:0] _6062;
    wire _6052;
    wire [7:0] _6063;
    wire _6051;
    wire [7:0] _6064;
    wire [7:0] _6066;
    wire [7:0] _211;
    reg [7:0] _6069;
    wire [7:0] _6073;
    wire [7:0] _212;
    wire [7:0] f_multi_eff;
    wire [7:0] _1562;
    wire _1564;
    wire _1555;
    wire _1551;
    wire _1552;
    wire _1549;
    wire _1553;
    wire _1556;
    wire [3:0] _1277;
    wire [3:0] _1276;
    wire [3:0] _1278;
    wire [15:0] _1272;
    wire _6078;
    wire _6077;
    wire _6079;
    wire _6076;
    wire _6080;
    wire _6075;
    wire _6081;
    wire [14:0] _6074;
    wire [15:0] _6082;
    wire [15:0] _213;
    reg [15:0] _1274;
    wire [3:0] _1275;
    wire [3:0] _1279;
    wire _1548;
    wire _1557;
    wire _1545;
    wire _1541;
    wire _1542;
    wire _1539;
    wire _1543;
    wire _1546;
    wire _1537;
    wire [15:0] _1532;
    wire _1533;
    wire _1523;
    wire _1534;
    wire _1521;
    wire _1535;
    wire _1538;
    wire [1:0] _215;
    wire [1:0] _217;
    wire [1:0] _1520;
    reg _1558;
    wire _1518;
    reg [1:0] _6085;
    wire [1:0] _218;
    wire _6090;
    wire [1:0] _220;
    wire [1:0] _222;
    wire [1:0] _6086;
    wire [1:0] _6087;
    wire [1:0] _223;
    reg [1:0] _6091;
    wire [1:0] _224;
    wire [1:0] _6092;
    wire [1:0] _225;
    wire _1240;
    wire _1516;
    wire _1519;
    wire _1559;
    wire [7:0] _227;
    wire [7:0] _1231;
    wire [7:0] _1232;
    wire _1234;
    wire _1226;
    wire _1227;
    wire _1228;
    wire _1229;
    wire _6096;
    wire _6094;
    wire _6097;
    wire _6099;
    wire _6101;
    wire _228;
    reg _1225;
    wire _1230;
    wire f_flag15;
    wire [7:0] _6619;
    wire _6620;
    wire [7:0] _6578;
    wire [7:0] _6579;
    wire [15:0] _6580;
    wire [15:0] _6574;
    wire [14:0] _6572;
    wire [15:0] _6573;
    wire [15:0] _6575;
    wire [14:0] _6569;
    wire [15:0] _6570;
    wire [14:0] _6562;
    wire [15:0] _6563;
    wire [15:0] _6565;
    wire [14:0] _6559;
    wire [15:0] _6560;
    wire [14:0] _6552;
    wire [15:0] _6553;
    wire [15:0] _6555;
    wire [14:0] _6549;
    wire [15:0] _6550;
    wire [14:0] _6542;
    wire [15:0] _6543;
    wire [15:0] _6545;
    wire [14:0] _6539;
    wire [15:0] _6540;
    wire [14:0] _6532;
    wire [15:0] _6533;
    wire [15:0] _6535;
    wire [14:0] _6529;
    wire [15:0] _6530;
    wire [14:0] _6522;
    wire [15:0] _6523;
    wire [15:0] _6525;
    wire [14:0] _6519;
    wire [15:0] _6520;
    wire [14:0] _6512;
    wire [15:0] _6513;
    wire [15:0] _6515;
    wire [14:0] _6509;
    wire [15:0] _6510;
    wire [14:0] _6502;
    wire [15:0] _6503;
    wire [15:0] _6505;
    wire [14:0] _6499;
    wire [15:0] _6500;
    wire [15:0] _6495;
    wire [15:0] _6496;
    wire _6497;
    wire [15:0] _6506;
    wire _6507;
    wire [15:0] _6516;
    wire _6517;
    wire [15:0] _6526;
    wire _6527;
    wire [15:0] _6536;
    wire _6537;
    wire [15:0] _6546;
    wire _6547;
    wire [15:0] _6556;
    wire _6557;
    wire [15:0] _6566;
    wire _6567;
    wire [15:0] _6576;
    wire [7:0] _6490;
    wire [6:0] _6487;
    wire [7:0] _6489;
    wire [7:0] _6491;
    wire [6:0] _6484;
    wire [7:0] _6486;
    wire [6:0] _6477;
    wire [7:0] _6479;
    wire [7:0] _6481;
    wire [6:0] _6474;
    wire [7:0] _6476;
    wire [6:0] _6467;
    wire [7:0] _6469;
    wire [7:0] _6471;
    wire [6:0] _6464;
    wire [7:0] _6466;
    wire [6:0] _6457;
    wire [7:0] _6459;
    wire [7:0] _6461;
    wire [6:0] _6454;
    wire [7:0] _6456;
    wire [6:0] _6447;
    wire [7:0] _6449;
    wire [7:0] _6451;
    wire [6:0] _6444;
    wire [7:0] _6446;
    wire [6:0] _6437;
    wire [7:0] _6439;
    wire [7:0] _6441;
    wire [6:0] _6434;
    wire [7:0] _6436;
    wire [6:0] _6427;
    wire [7:0] _6429;
    wire [7:0] _6431;
    wire [6:0] _6424;
    wire [7:0] _6426;
    wire [6:0] _6417;
    wire [7:0] _6419;
    wire [7:0] _6421;
    wire [6:0] _6414;
    wire [7:0] _6416;
    reg [7:0] _6410;
    wire _6129;
    wire [7:0] _6411;
    wire [7:0] _6128;
    wire [7:0] _6412;
    wire _6413;
    wire [7:0] _6422;
    wire _6423;
    wire [7:0] _6432;
    wire _6433;
    wire [7:0] _6442;
    wire _6443;
    wire [7:0] _6452;
    wire _6453;
    wire [7:0] _6462;
    wire _6463;
    wire [7:0] _6472;
    wire _6473;
    wire [7:0] _6482;
    wire _6483;
    wire [7:0] _6492;
    wire [15:0] _6493;
    wire _6122;
    wire [15:0] _6125;
    wire _6584;
    wire [15:0] _6586;
    wire [15:0] _6582;
    wire [15:0] _6587;
    wire [15:0] _229;
    reg [15:0] _3526;
    wire _6610;
    wire _6606;
    wire _6604;
    wire _6602;
    wire _6605;
    wire _6607;
    reg _6599;
    wire _6596;
    wire _6600;
    wire _6592;
    reg _6595;
    wire _6601;
    wire _6608;
    wire _6612;
    wire _6614;
    wire _230;
    reg _6120;
    wire [15:0] _6126;
    reg [15:0] _6581;
    wire _6618;
    wire _6616;
    wire _6621;
    wire _6112;
    wire _6113;
    reg _6116;
    wire _6108;
    reg _6111;
    wire _6107;
    wire _6117;
    wire _6622;
    wire [1:0] _6103;
    wire _6105;
    wire _1217;
    wire _1218;
    wire _1219;
    wire _1220;
    wire _6102;
    wire _6106;
    wire _6624;
    wire _231;
    reg _1216;
    wire _1221;
    wire _1209;
    wire _1210;
    wire _1211;
    wire _1212;
    wire _6638;
    wire _6639;
    wire _6640;
    wire _6641;
    wire _6643;
    wire _6645;
    wire _232;
    reg _1208;
    wire _1213;
    wire [2:0] _234;
    wire [1:0] _1202;
    wire _1204;
    wire _1205;
    wire _1222;
    reg [7:0] _6654;
    wire [7:0] _6646;
    wire [7:0] _6648;
    wire [7:0] _235;
    reg [7:0] _6651;
    wire [7:0] _6655;
    wire [7:0] f_prev_rx;
    wire [7:0] _1196;
    wire [7:0] _1197;
    wire [7:0] _1198;
    wire _1200;
    wire _1191;
    wire _1192;
    wire _1193;
    wire _1194;
    wire [31:0] _6700;
    wire _6701;
    wire [15:0] _6695;
    wire [15:0] _6696;
    wire [15:0] _6697;
    wire _6699;
    wire _6702;
    wire _6670;
    wire _6671;
    wire _6673;
    wire _6674;
    wire _6675;
    wire _6676;
    wire _6678;
    wire _237;
    reg g_crc_bad;
    wire _6672;
    wire _6689;
    wire [5:0] _6687;
    wire _6688;
    wire _6690;
    wire _6691;
    wire _6692;
    wire _6693;
    wire _6694;
    wire _6682;
    wire _6680;
    wire _6679;
    wire _6681;
    wire _6683;
    wire _238;
    reg g_resid_chk;
    wire _6703;
    wire _6705;
    wire _6707;
    wire _239;
    reg _1190;
    wire _1195;
    wire f_flag13;
    wire _1183;
    wire _1184;
    wire _1185;
    wire _1186;
    wire _1187;
    wire _1173;
    wire _1174;
    wire _1175;
    wire _1176;
    wire _6711;
    wire _6709;
    wire _6712;
    wire _6714;
    wire _6716;
    wire _240;
    reg _1172;
    wire _1177;
    wire _1165;
    wire _1166;
    wire _1167;
    wire _1168;
    wire _6730;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6735;
    wire _6737;
    wire _241;
    reg _1164;
    wire _1169;
    wire _1157;
    wire _1158;
    wire _1159;
    wire _1160;
    wire _6783;
    wire [15:0] _6777;
    wire [15:0] _6778;
    wire [15:0] _6779;
    wire _6781;
    wire _6784;
    wire _6752;
    wire _6753;
    wire _6755;
    wire _6756;
    wire _6757;
    wire _6758;
    wire _6760;
    wire _242;
    reg g_crc_bad_0;
    wire _6754;
    wire _6771;
    wire _6770;
    wire _6772;
    wire _6773;
    wire _6774;
    wire _6775;
    wire _6776;
    wire _6764;
    wire _6762;
    wire _6761;
    wire _6763;
    wire _6765;
    wire _243;
    reg g_resid_chk_0;
    wire _6785;
    wire _6787;
    wire _6789;
    wire _244;
    reg _1156;
    wire _1161;
    wire _1149;
    wire _1150;
    wire _1151;
    wire _1152;
    wire _1153;
    wire [7:0] _246;
    wire [7:0] _1139;
    wire [7:0] _1140;
    wire [7:0] _248;
    wire [6:0] _1135;
    wire [7:0] _1136;
    wire _250;
    wire [7:0] _1137;
    wire [7:0] _1138;
    wire [7:0] _1141;
    wire f_match_a;
    wire _1131;
    wire _1129;
    wire _1127;
    wire _1125;
    wire _1123;
    wire _1121;
    wire _1119;
    reg [7:0] _6863;
    wire _6806;
    wire _6804;
    wire _6807;
    wire _6808;
    wire [7:0] _6855;
    wire [7:0] _6857;
    wire [7:0] _251;
    reg [7:0] _6860;
    wire [7:0] _6864;
    wire [7:0] _252;
    wire _1118;
    wire _1120;
    wire _1122;
    wire _1124;
    wire _1126;
    wire _1128;
    wire _1130;
    wire _1132;
    reg _6872;
    wire _6798;
    wire _6796;
    wire _6795;
    wire _6797;
    wire _6799;
    wire _6792;
    wire _6791;
    wire _6793;
    wire _6800;
    wire _6801;
    wire _6802;
    wire _6866;
    wire _253;
    reg _6869;
    wire _6873;
    wire _254;
    wire _1133;
    wire _1116;
    wire _1114;
    wire _1112;
    wire _1110;
    wire _1108;
    wire _1106;
    wire _1104;
    wire _1103;
    wire _1105;
    wire _1107;
    wire _1109;
    wire _1111;
    wire _1113;
    wire _1115;
    wire _1117;
    wire _256;
    wire f_flag6;
    wire [5:0] _6915;
    wire [5:0] _6913;
    wire [5:0] _6916;
    wire [5:0] _6909;
    wire [5:0] _6910;
    wire _6905;
    wire _6899;
    wire _6900;
    wire _6888;
    wire _6887;
    wire _6889;
    wire _6878;
    wire _6883;
    wire _6890;
    wire _6875;
    wire _6874;
    wire _6876;
    wire _6877;
    wire _6892;
    wire _257;
    reg _6886;
    wire _6901;
    wire _6898;
    wire _6902;
    wire _6895;
    wire _6896;
    wire _6590;
    wire _6588;
    wire _6589;
    wire _6591;
    wire _6879;
    reg _6882;
    wire _6893;
    wire _6894;
    wire _6897;
    wire _6903;
    wire _258;
    wire _6906;
    wire _6904;
    wire _6907;
    wire [5:0] _6918;
    reg [5:0] _6921;
    wire [5:0] f_rx_rc;
    wire _5359;
    wire _5376;
    wire _261;
    wire _5377;
    wire _5362;
    wire _5360;
    wire _6928;
    wire _6924;
    wire _6922;
    wire _6923;
    wire _6925;
    wire _6929;
    wire f_rx_push;
    wire _5361;
    wire _5363;
    wire _6911;
    wire [5:0] _6917;
    wire [5:0] _6930;
    reg [5:0] _6933;
    wire [5:0] f_rx_used;
    wire _1097;
    wire _1102;
    wire _1083;
    reg [7:0] _6988;
    wire [6:0] _6978;
    wire [7:0] _6979;
    wire [3:0] _6974;
    wire [7:0] _6975;
    wire [5:0] _6971;
    wire [7:0] _6972;
    wire [6:0] _6968;
    wire [7:0] _6969;
    wire [1:0] _2224;
    wire _2217;
    wire [1:0] _2225;
    reg [7:0] _6977;
    wire [7:0] _6980;
    wire _6966;
    wire _6965;
    wire _6964;
    wire _6963;
    wire _6962;
    wire _6961;
    wire _6960;
    wire _6959;
    wire [7:0] _6967;
    wire _6939;
    wire _6941;
    wire _6943;
    wire _264;
    reg f_tb_ok;
    wire _6401;
    wire _6402;
    wire [1:0] _6403;
    wire [3:0] _6404;
    wire [7:0] _6405;
    wire _6953;
    wire _6955;
    wire _6957;
    wire _265;
    reg f_tb_infl;
    wire [7:0] _6958;
    wire [7:0] _266;
    reg [7:0] f_tb_q;
    wire [7:0] _6406;
    wire [7:0] _6397;
    wire [7:0] _6407;
    reg [7:0] _6981;
    wire [7:0] _6982;
    wire [7:0] _267;
    reg [7:0] _6985;
    wire [7:0] _6989;
    wire [7:0] f_tx_sr;
    wire _1082;
    reg [7:0] _7006;
    wire [7:0] _270;
    wire [7:0] _7000;
    wire [7:0] _272;
    wire _274;
    wire [7:0] _7001;
    wire [7:0] _6998;
    wire [1:0] _6995;
    wire [1:0] _6993;
    wire [1:0] _6992;
    wire [1:0] _6991;
    wire [1:0] _6990;
    reg [1:0] _6994;
    wire [1:0] _6996;
    reg [7:0] _7002;
    wire [7:0] _7003;
    wire [7:0] _275;
    reg [7:0] _3529;
    wire [7:0] _7007;
    wire [7:0] _276;
    wire _1081;
    reg _7027;
    wire f_tx_head_mark;
    wire [8:0] _7018;
    wire _7019;
    wire _1094;
    wire _1095;
    wire _7015;
    wire _7014;
    wire _7016;
    wire _7020;
    wire _7011;
    wire _7009;
    wire _7012;
    wire _7013;
    wire _7021;
    wire _277;
    reg _7024;
    wire _7028;
    wire f_tx_last;
    wire _1509;
    wire _1508;
    wire _1510;
    wire _1511;
    wire _1512;
    wire [3:0] _1506;
    reg _1513;
    wire _1514;
    wire [15:0] _1498;
    wire [15:0] _1497;
    wire [15:0] _1499;
    wire [14:0] _1494;
    wire _1496;
    wire [15:0] _1501;
    wire _1503;
    reg [16:0] _1489;
    wire [15:0] _1478;
    wire [15:0] _1477;
    wire [15:0] _1479;
    wire [14:0] _1473;
    wire [14:0] _1472;
    wire _1470;
    wire _1471;
    wire [14:0] _1474;
    wire _1476;
    wire [15:0] _1481;
    wire [16:0] _1482;
    wire [16:0] _1483;
    reg [16:0] _1486;
    wire [16:0] _1490;
    wire _1491;
    wire _1492;
    wire [15:0] _1464;
    wire [14:0] _1462;
    wire [15:0] _1463;
    wire _1461;
    wire [15:0] _1465;
    wire _1467;
    reg [16:0] _1457;
    wire [16:0] _1450;
    wire [15:0] _1402;
    wire [14:0] _1399;
    wire [14:0] _1398;
    wire _1396;
    wire _1397;
    wire [14:0] _1400;
    wire [15:0] _1401;
    wire _1393;
    wire _1392;
    wire _1390;
    wire _1391;
    wire _1394;
    wire [15:0] _1403;
    wire [16:0] _1404;
    wire [16:0] _1451;
    reg [16:0] _1454;
    wire [16:0] _1458;
    wire [16:0] _1388;
    wire _1459;
    wire _1460;
    wire _1468;
    wire _1493;
    reg [15:0] _7064;
    wire [15:0] _7055;
    wire _7048;
    wire [15:0] _7049;
    wire [15:0] _7045;
    wire _7041;
    wire _7042;
    wire _7043;
    wire [15:0] _7046;
    wire _7038;
    wire _7039;
    wire [15:0] _7050;
    wire _7036;
    wire _7037;
    wire [15:0] _7056;
    wire [15:0] _7058;
    wire [15:0] _279;
    reg [15:0] _7061;
    wire [15:0] _7065;
    wire [15:0] _280;
    reg [15:0] _8840;
    reg [2:0] _1958;
    wire _1869;
    wire [2:0] _1871;
    wire _1866;
    wire [2:0] _1868;
    wire _1872;
    wire [2:0] _1873;
    wire _1861;
    wire [2:0] _1863;
    wire _1858;
    wire [2:0] _1860;
    wire _1864;
    wire [2:0] _1865;
    wire _1874;
    wire [2:0] _1875;
    wire _1851;
    wire [2:0] _1853;
    wire _1848;
    wire [2:0] _1850;
    wire _1854;
    wire [2:0] _1855;
    wire _1843;
    wire [2:0] _1845;
    wire [7:0] _1838;
    wire [7:0] _1837;
    wire _1835;
    wire _1836;
    wire [7:0] _1839;
    wire _1840;
    wire [2:0] _1842;
    wire _1846;
    wire [2:0] _1847;
    wire _1856;
    wire [2:0] _1857;
    wire _1876;
    wire [2:0] _1877;
    reg [2:0] _1955;
    wire [2:0] f_adjage3;
    reg [2:0] _1744;
    wire _1655;
    wire [2:0] _1657;
    wire _1652;
    wire [2:0] _1654;
    wire _1658;
    wire [2:0] _1659;
    wire _1647;
    wire [2:0] _1649;
    wire _1644;
    wire [2:0] _1646;
    wire _1650;
    wire [2:0] _1651;
    wire _1660;
    wire [2:0] _1661;
    wire _1637;
    wire [2:0] _1639;
    wire _1634;
    wire [2:0] _1636;
    wire _1640;
    wire [2:0] _1641;
    wire _1629;
    wire [2:0] _1631;
    wire [7:0] _1624;
    reg [127:0] _7077;
    wire [127:0] _7073;
    wire _7069;
    wire [127:0] _7070;
    wire [127:0] _7071;
    wire _7067;
    wire [127:0] _7072;
    wire _7066;
    wire [127:0] _7074;
    wire [127:0] _281;
    reg [127:0] _3216;
    wire [127:0] _7078;
    wire [127:0] _282;
    wire [7:0] _1623;
    wire _1621;
    wire _1622;
    wire [7:0] _1625;
    wire _1626;
    wire [2:0] _1628;
    wire _1632;
    wire [2:0] _1633;
    wire _1642;
    wire [2:0] _1643;
    wire _1662;
    wire [2:0] _1663;
    reg [2:0] _1741;
    wire [2:0] f_adjage2;
    reg [2:0] _1530;
    wire _1441;
    wire [2:0] _1443;
    wire _1438;
    wire [2:0] _1440;
    wire _1444;
    wire [2:0] _1445;
    wire _1433;
    wire [2:0] _1435;
    wire _1430;
    wire [2:0] _1432;
    wire _1436;
    wire [2:0] _1437;
    wire _1446;
    wire [2:0] _1447;
    wire _1423;
    wire [2:0] _1425;
    wire _1420;
    wire [2:0] _1422;
    wire _1426;
    wire [2:0] _1427;
    wire _1415;
    wire [2:0] _1417;
    wire [7:0] _1410;
    reg [127:0] _7090;
    wire [127:0] _7086;
    wire _7082;
    wire [127:0] _7083;
    wire [127:0] _7084;
    wire _7080;
    wire [127:0] _7085;
    wire _7079;
    wire [127:0] _7087;
    wire [127:0] _283;
    reg [127:0] _3220;
    wire [127:0] _7091;
    wire [127:0] _284;
    wire [7:0] _1409;
    wire _1407;
    wire _1408;
    wire [7:0] _1411;
    wire _1412;
    wire [2:0] _1414;
    wire _1418;
    wire [2:0] _1419;
    wire _1428;
    wire [2:0] _1429;
    wire _1448;
    wire [2:0] _1449;
    reg [2:0] _1527;
    wire [2:0] f_adjage1;
    reg [2:0] _1255;
    wire [2:0] _1007;
    wire [2:0] _1004;
    wire [2:0] _1001;
    reg [2:0] _7103;
    wire [2:0] _7095;
    wire _7093;
    wire [2:0] _7096;
    wire _7092;
    wire [2:0] _7097;
    wire [2:0] _285;
    reg [2:0] _7100;
    wire [2:0] _7104;
    wire [2:0] f_tage0;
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
    reg [2:0] _7116;
    wire [2:0] _7108;
    wire _7106;
    wire [2:0] _7109;
    wire _7105;
    wire [2:0] _7110;
    wire [2:0] _287;
    reg [2:0] _7113;
    wire [2:0] _7117;
    wire [2:0] f_tage1;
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
    wire [2:0] _945;
    wire [2:0] _942;
    wire [2:0] _939;
    reg [2:0] _7129;
    wire [2:0] _7121;
    wire _7119;
    wire [2:0] _7122;
    wire _7118;
    wire [2:0] _7123;
    wire [2:0] _289;
    reg [2:0] _7126;
    wire [2:0] _7130;
    wire [2:0] f_tage2;
    wire _934;
    wire _935;
    wire _932;
    wire _936;
    wire _937;
    wire [2:0] _940;
    wire _929;
    wire _930;
    wire _928;
    wire _931;
    wire [2:0] _943;
    wire _925;
    wire _924;
    wire _926;
    wire _927;
    wire [2:0] _946;
    wire _921;
    wire _922;
    wire [2:0] _947;
    wire _919;
    wire [2:0] _948;
    wire [2:0] _915;
    wire [2:0] _912;
    wire [2:0] _909;
    reg [2:0] _7142;
    wire [2:0] _7134;
    wire _7132;
    wire [2:0] _7135;
    wire _7131;
    wire [2:0] _7136;
    wire [2:0] _291;
    reg [2:0] _7139;
    wire [2:0] _7143;
    wire [2:0] f_tage3;
    wire _904;
    wire _905;
    wire _902;
    wire _906;
    wire _907;
    wire [2:0] _910;
    wire _899;
    wire _900;
    wire _898;
    wire _901;
    wire [2:0] _913;
    wire _895;
    wire _894;
    wire _896;
    wire _897;
    wire [2:0] _916;
    wire _891;
    wire _892;
    wire [2:0] _917;
    wire _889;
    wire [2:0] _918;
    wire _949;
    wire [2:0] _950;
    wire _1013;
    wire [2:0] _1014;
    wire [2:0] _881;
    wire [2:0] _878;
    wire [2:0] _875;
    reg [2:0] _7155;
    wire [2:0] _7147;
    wire _7145;
    wire [2:0] _7148;
    wire _7144;
    wire [2:0] _7149;
    wire [2:0] _293;
    reg [2:0] _7152;
    wire [2:0] _7156;
    wire [2:0] f_tage4;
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
    reg [2:0] _7168;
    wire [2:0] _7160;
    wire _7158;
    wire [2:0] _7161;
    wire _7157;
    wire [2:0] _7162;
    wire [2:0] _295;
    reg [2:0] _7165;
    wire [2:0] _7169;
    wire [2:0] f_tage5;
    wire _840;
    wire _841;
    wire _838;
    wire _842;
    wire _843;
    wire [2:0] _846;
    wire _835;
    wire _836;
    wire _834;
    wire _837;
    wire [2:0] _849;
    wire _831;
    wire _830;
    wire _832;
    wire _833;
    wire [2:0] _852;
    wire _827;
    wire _828;
    wire [2:0] _853;
    wire _825;
    wire [2:0] _854;
    wire _885;
    wire [2:0] _886;
    wire [2:0] _819;
    wire [2:0] _816;
    wire [2:0] _813;
    reg [2:0] _7181;
    wire [2:0] _7173;
    wire _7171;
    wire [2:0] _7174;
    wire _7170;
    wire [2:0] _7175;
    wire [2:0] _297;
    reg [2:0] _7178;
    wire [2:0] _7182;
    wire [2:0] f_tage6;
    wire _808;
    wire _809;
    wire _806;
    wire _810;
    wire _811;
    wire [2:0] _814;
    wire _803;
    wire _804;
    wire _802;
    wire _805;
    wire [2:0] _817;
    wire _799;
    wire _798;
    wire _800;
    wire _801;
    wire [2:0] _820;
    wire _795;
    wire _796;
    wire [2:0] _821;
    wire _793;
    wire [2:0] _822;
    wire [2:0] _789;
    wire [2:0] _786;
    wire [2:0] _783;
    reg [2:0] _7194;
    wire [2:0] _7186;
    wire _7184;
    wire [2:0] _7187;
    wire _7183;
    wire [2:0] _7188;
    wire [2:0] _299;
    reg [2:0] _7191;
    wire [2:0] _7195;
    wire [2:0] f_tage7;
    wire _769;
    wire _770;
    wire _767;
    wire _771;
    wire _781;
    wire [2:0] _784;
    wire _764;
    wire _765;
    wire _763;
    wire _766;
    wire [2:0] _787;
    wire _760;
    wire _759;
    wire _761;
    wire _762;
    wire [2:0] _790;
    wire _747;
    wire _748;
    wire [2:0] _791;
    wire [7:0] _743;
    reg [127:0] _8790;
    wire [127:0] _8786;
    reg [127:0] _724;
    wire _8771;
    wire _8772;
    wire [7:0] _8770;
    reg [7:0] _8773[0:255];
    wire [7:0] _8774;
    reg [7:0] _8777;
    wire _8763;
    wire _8764;
    wire [7:0] _8762;
    reg [7:0] _8765[0:255];
    wire [7:0] _8766;
    reg [7:0] _8769;
    wire _8755;
    wire _8756;
    wire [7:0] _8754;
    reg [7:0] _8757[0:255];
    wire [7:0] _8758;
    reg [7:0] _8761;
    wire _8747;
    wire _8748;
    wire [7:0] _8746;
    reg [7:0] _8749[0:255];
    wire [7:0] _8750;
    reg [7:0] _8753;
    wire _8739;
    wire _8740;
    wire [7:0] _8738;
    reg [7:0] _8741[0:255];
    wire [7:0] _8742;
    reg [7:0] _8745;
    wire _8731;
    wire _8732;
    wire [7:0] _8730;
    reg [7:0] _8733[0:255];
    wire [7:0] _8734;
    reg [7:0] _8737;
    wire _8723;
    wire _8724;
    wire [7:0] _8722;
    reg [7:0] _8725[0:255];
    wire [7:0] _8726;
    reg [7:0] _8729;
    wire _8715;
    wire _8716;
    wire [7:0] _8714;
    reg [7:0] _8717[0:255];
    wire [7:0] _8718;
    reg [7:0] _8721;
    wire _8707;
    wire _8708;
    wire [7:0] _8706;
    reg [7:0] _8709[0:255];
    wire [7:0] _8710;
    reg [7:0] _8713;
    wire _8699;
    wire _8700;
    wire [7:0] _8698;
    reg [7:0] _8701[0:255];
    wire [7:0] _8702;
    reg [7:0] _8705;
    wire _8691;
    wire _8692;
    wire [7:0] _8690;
    reg [7:0] _8693[0:255];
    wire [7:0] _8694;
    reg [7:0] _8697;
    wire _8683;
    wire _8684;
    wire [7:0] _8682;
    reg [7:0] _8685[0:255];
    wire [7:0] _8686;
    reg [7:0] _8689;
    wire _8675;
    wire _8676;
    wire [7:0] _8674;
    reg [7:0] _8677[0:255];
    wire [7:0] _8678;
    reg [7:0] _8681;
    wire _8667;
    wire _8668;
    wire [7:0] _8666;
    reg [7:0] _8669[0:255];
    wire [7:0] _8670;
    reg [7:0] _8673;
    wire _8659;
    wire _8660;
    wire [7:0] _8658;
    reg [7:0] _8661[0:255];
    wire [7:0] _8662;
    reg [7:0] _8665;
    wire _8654;
    wire _8651;
    wire _8652;
    wire _8653;
    wire _8655;
    wire _8650;
    wire _8656;
    wire _8642;
    wire _8641;
    wire _8640;
    wire _8639;
    wire _8638;
    wire _8637;
    wire _8636;
    wire _8634;
    wire _8635;
    wire _8632;
    wire _8633;
    wire _8630;
    wire _8631;
    wire _8628;
    wire _8629;
    wire _8625;
    wire _8626;
    wire _8627;
    wire _8622;
    wire _8623;
    wire _8624;
    wire _8618;
    wire _8619;
    wire _8620;
    wire _8621;
    wire _8614;
    wire _8615;
    wire _8616;
    wire _8617;
    wire _8610;
    wire _8609;
    wire _8611;
    wire _8608;
    wire _8612;
    wire [3:0] _8605;
    wire [3:0] _8604;
    wire [3:0] _8606;
    wire _8607;
    wire _8613;
    wire [15:0] _8643;
    wire _8644;
    wire _8601;
    wire _8598;
    wire _8597;
    wire _8599;
    wire _8600;
    wire _8602;
    wire _8603;
    wire _8645;
    wire [7:0] _302;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _7202;
    wire [7:0] _304;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _7209;
    wire [7:0] _306;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _7213;
    wire [7:0] _307;
    reg [7:0] f_tb_w;
    wire [7:0] _309;
    wire [7:0] _7221;
    wire [7:0] _310;
    reg [7:0] _7220;
    wire [7:0] _8588;
    wire [7:0] _8589;
    wire [7:0] _8590;
    wire [7:0] _8591;
    wire [15:0] _8592;
    wire [31:0] _8593;
    wire [63:0] _8594;
    wire [127:0] _8595;
    wire [7:0] _8596;
    reg [7:0] _8646[0:255];
    wire _8585;
    wire [6:0] _3265;
    wire _7226;
    wire _7224;
    wire _7227;
    wire [6:0] _7229;
    wire _7222;
    wire [6:0] _7230;
    wire [6:0] _311;
    reg [6:0] _3267;
    wire _7235;
    wire _7233;
    wire _7236;
    wire [6:0] _7238;
    wire _7231;
    wire [6:0] _7239;
    wire [6:0] _312;
    reg [6:0] _3251;
    wire [6:0] _3867;
    wire [6:0] _3868;
    wire [6:0] _314;
    wire _7240;
    wire [6:0] _7241;
    wire [6:0] _315;
    reg [6:0] _3274;
    wire [6:0] _3865;
    wire [6:0] _3863;
    wire [6:0] _3866;
    wire _8583;
    wire [6:0] _8584;
    wire [7:0] _8586;
    wire [12:0] _7244;
    wire [12:0] _7245;
    wire [12:0] _7243;
    wire [12:0] _7246;
    wire [12:0] _316;
    reg [12:0] f_sw_cnt;
    wire [7:0] _8581;
    wire [11:0] _318;
    wire [7:0] _8579;
    wire [11:0] _7520;
    wire [11:0] _7250;
    wire [11:0] _7251;
    wire [11:0] _319;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _7521;
    wire [11:0] _7517;
    wire [11:0] _7255;
    wire [11:0] _7256;
    wire [11:0] _320;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _7518;
    wire [11:0] _7260;
    wire [11:0] _321;
    reg [11:0] f_tb_wa;
    wire [11:0] _7515;
    wire _7216;
    wire [11:0] _323;
    wire [12:0] _4378;
    wire _4379;
    wire _4380;
    wire _325;
    wire _7264;
    wire _326;
    reg _7263;
    wire _7273;
    wire _7274;
    wire _327;
    reg _3534;
    wire _7267;
    wire _7265;
    wire _7266;
    wire _7268;
    wire f_pkt_gh;
    wire _7281;
    wire _7283;
    wire _7285;
    wire _328;
    reg f_pkt_host_v;
    wire _7286;
    wire _329;
    wire _4381;
    wire _4382;
    wire _7214;
    wire _331;
    wire _7215;
    wire _7217;
    wire [11:0] _7290;
    wire [11:0] _332;
    reg [11:0] _7289;
    wire _6946;
    wire _6947;
    wire f_tb_rd;
    wire _7292;
    wire _7294;
    wire _6944;
    wire _6945;
    wire _7296;
    wire _7297;
    wire _333;
    reg f_tb_rv;
    wire _7309;
    wire _3449;
    wire _3450;
    wire _3409;
    wire _3410;
    wire _3411;
    wire _3451;
    wire f_tb_wr;
    wire _3346;
    wire _3453;
    wire [3:0] _3329;
    wire _3330;
    wire _3331;
    wire [3:0] _3326;
    wire _3327;
    wire _3328;
    wire [3:0] _3323;
    wire _3324;
    wire _3325;
    wire [3:0] _3320;
    wire _3321;
    wire _3322;
    wire [3:0] _3317;
    wire _3318;
    wire _3319;
    wire [3:0] _3314;
    wire _3315;
    wire _3316;
    wire [3:0] _3311;
    wire [3:0] _335;
    wire _3312;
    wire _3313;
    wire [10:0] _3333;
    wire [10:0] _3309;
    wire [2:0] _7300;
    wire [10:0] _7301;
    wire [10:0] _7298;
    wire [10:0] _7299;
    wire [10:0] _7302;
    wire [10:0] _7304;
    wire [1:0] _2402;
    wire _2404;
    wire f_tb_addr;
    wire [1:0] _2398;
    wire _2400;
    wire f_tb_home;
    wire _2406;
    wire _2407;
    wire _2408;
    wire _6934;
    wire [10:0] _7305;
    wire _3302;
    wire [10:0] _7307;
    wire [10:0] _336;
    reg [10:0] f_tb_ptr;
    wire [10:0] _3334;
    wire [11:0] _3335;
    wire [7:0] _338;
    wire [11:0] _3307;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _3337;
    wire _3340;
    wire _3341;
    wire _340;
    wire _3304;
    wire _2409;
    wire _2410;
    wire _2411;
    wire _2412;
    wire _3303;
    wire _3305;
    wire _3342;
    wire f_tb_acc;
    wire _7311;
    wire _7313;
    wire _341;
    reg f_tb_wv;
    wire _7514;
    wire [11:0] _7516;
    wire [11:0] _7519;
    wire _3388;
    wire _3383;
    wire _8561;
    wire _8562;
    wire _8563;
    wire [1:0] _8566;
    wire _8554;
    wire _8555;
    wire _8556;
    wire _8557;
    wire [1:0] _8559;
    wire [2:0] _8540;
    wire [2:0] _8537;
    wire _8533;
    wire _8531;
    wire _8532;
    wire _8534;
    wire [2:0] _8538;
    wire _8529;
    wire [2:0] _8541;
    wire _8542;
    wire [2:0] _8523;
    wire _8519;
    wire _8517;
    wire _8518;
    wire _8520;
    wire [2:0] _8524;
    wire _8515;
    wire [2:0] _8526;
    wire _8527;
    wire _8543;
    wire _8544;
    wire _8545;
    wire _8511;
    wire _8509;
    wire _8512;
    wire [15:0] _8504;
    wire _8505;
    wire _8502;
    wire _8506;
    wire _8500;
    wire _8498;
    wire _8499;
    wire _8501;
    wire _8507;
    wire _8513;
    wire _8546;
    wire [1:0] _8548;
    wire [1:0] _8550;
    wire [1:0] _8494;
    wire _8488;
    wire [1:0] _8490;
    wire [1:0] _8492;
    wire [1:0] _8495;
    wire [1:0] _8497;
    wire _2693;
    wire _2690;
    wire [13:0] _2681;
    wire [15:0] _2682;
    wire [14:0] _2678;
    wire [15:0] _2679;
    wire [15:0] _2683;
    wire [14:0] _2675;
    wire [15:0] _2676;
    wire _2673;
    wire [15:0] _2684;
    reg [15:0] _2687;
    wire _2688;
    wire _2672;
    wire _2689;
    wire _2691;
    wire _2694;
    wire _8480;
    wire _8478;
    wire _8476;
    wire _8477;
    wire _8479;
    wire _8481;
    wire _8474;
    wire _8475;
    wire _8482;
    wire _8483;
    wire _3630;
    wire _3631;
    wire [2:0] _343;
    wire [2:0] _8465;
    wire [2:0] _8466;
    wire [2:0] _8461;
    wire _8457;
    wire _8455;
    wire _8456;
    wire _8458;
    wire [2:0] _8462;
    wire _8453;
    wire [2:0] _8467;
    wire [2:0] _8468;
    wire [2:0] _8447;
    wire [2:0] _8448;
    wire [2:0] _8443;
    wire _8439;
    wire _8437;
    wire _8438;
    wire _8440;
    wire [2:0] _8444;
    wire _8435;
    wire [2:0] _8449;
    wire [2:0] _8450;
    wire _2431;
    wire _8432;
    wire _8425;
    wire _344;
    wire _2656;
    wire _2650;
    wire _2649;
    wire _2651;
    wire _2652;
    wire _2653;
    wire _2654;
    wire [5:0] _8223;
    wire [5:0] _8221;
    wire [5:0] _8224;
    wire _3731;
    wire _6199;
    wire _6196;
    wire _346;
    wire _6197;
    wire _8217;
    wire _3771;
    wire _3770;
    wire _3772;
    wire _3773;
    wire _3774;
    wire _3766;
    wire _3765;
    wire _3767;
    wire _3768;
    wire _3769;
    wire _3775;
    wire _3762;
    wire _3763;
    wire _3119;
    wire [2:0] _3113;
    wire _3108;
    wire g_tx_bit;
    wire _3109;
    wire _3110;
    wire _3111;
    wire [2:0] _3114;
    wire _3116;
    wire _3117;
    wire _3097;
    wire _3096;
    wire _3098;
    wire _3118;
    wire _3120;
    reg _3123;
    wire _3083;
    wire _3084;
    wire _3074;
    wire [5:0] _3068;
    wire _3069;
    wire _3070;
    wire [9:0] _3064;
    wire _3066;
    wire _3067;
    wire _3071;
    wire _3061;
    wire _8205;
    wire _8206;
    wire _8207;
    wire [1:0] _8210;
    wire _8198;
    wire _8199;
    wire _8200;
    wire _8201;
    wire [1:0] _8203;
    wire [2:0] _8184;
    wire [2:0] _8181;
    wire _8177;
    wire _8175;
    wire _8176;
    wire _8178;
    wire [2:0] _8182;
    wire _8173;
    wire [2:0] _8185;
    wire _8186;
    wire [2:0] _8167;
    wire _8163;
    wire _8161;
    wire _8162;
    wire _8164;
    wire [2:0] _8168;
    wire _8159;
    wire [2:0] _8170;
    wire _8171;
    wire _8187;
    wire _8188;
    wire _8189;
    wire _8155;
    wire _8153;
    wire _8156;
    wire [15:0] _8148;
    wire _8149;
    wire _8146;
    wire _8150;
    wire _8144;
    wire _8142;
    wire _8143;
    wire _8145;
    wire _8151;
    wire _8157;
    wire _8190;
    wire [1:0] _8192;
    wire [1:0] _8194;
    wire [1:0] _8138;
    wire _8132;
    wire [1:0] _8134;
    wire [1:0] _8136;
    wire [1:0] _8139;
    wire _7344;
    wire _7345;
    wire _347;
    reg _7316;
    wire _7357;
    wire _7355;
    wire _7356;
    reg _7358;
    wire _7359;
    wire _7360;
    wire _7352;
    wire _7349;
    wire _7346;
    wire _7347;
    wire _7350;
    wire _7351;
    wire _7353;
    wire _7361;
    wire _7363;
    wire _7365;
    wire _7367;
    wire _7369;
    wire _348;
    reg f_lane1_out;
    wire _3668;
    wire _3669;
    wire _3051;
    wire _3048;
    wire [13:0] _3039;
    wire [15:0] _3040;
    wire [14:0] _3036;
    wire [15:0] _3037;
    wire [15:0] _3041;
    wire [14:0] _3033;
    wire [15:0] _3034;
    wire _3031;
    wire [15:0] _3042;
    reg [15:0] _3045;
    wire _3046;
    wire _3030;
    wire _3047;
    wire _3049;
    wire _3052;
    wire _8124;
    wire _8122;
    wire _8120;
    wire _8121;
    wire _8123;
    wire _8125;
    wire _8118;
    wire _8119;
    wire _8126;
    wire _8127;
    wire _3702;
    wire _3703;
    wire [2:0] _350;
    wire [2:0] _8109;
    wire [2:0] _8110;
    wire [2:0] _8105;
    wire _8101;
    wire _8099;
    wire _8100;
    wire _8102;
    wire [2:0] _8106;
    wire _8097;
    wire [2:0] _8111;
    wire [2:0] _8112;
    wire [2:0] _8091;
    wire [2:0] _8092;
    wire [2:0] _8087;
    wire _7372;
    wire _7370;
    wire _7371;
    wire _7373;
    wire _7375;
    wire _351;
    reg g_last;
    wire _3700;
    wire _3697;
    wire _3701;
    wire _7340;
    wire _7339;
    wire _7338;
    wire _7337;
    wire _7336;
    wire _7335;
    wire _7334;
    wire _7330;
    wire _7329;
    wire _7328;
    wire _7327;
    wire _7326;
    wire _7325;
    wire _7324;
    wire _7323;
    wire [7:0] _7331;
    wire [7:0] _7332;
    wire _7333;
    reg _7341;
    wire _353;
    wire [31:0] _355;
    wire [30:0] _7411;
    wire [31:0] _7413;
    wire _7404;
    wire _7405;
    wire [31:0] _7407;
    wire [30:0] _7401;
    wire [31:0] _7403;
    wire [31:0] _7408;
    wire [5:0] _7397;
    wire _7398;
    wire _7399;
    wire [9:0] _7392;
    wire _7394;
    wire _7395;
    wire _7391;
    wire _7396;
    wire _7400;
    wire [31:0] _7409;
    wire [31:0] _7410;
    wire [31:0] _7414;
    wire [31:0] _7415;
    wire [31:0] _7416;
    wire [31:0] _357;
    wire _7382;
    wire _7383;
    wire [31:0] _7385;
    wire [30:0] _7379;
    wire [31:0] _7381;
    wire [31:0] _7386;
    wire [30:0] _7376;
    wire [31:0] _7378;
    wire [31:0] _7387;
    wire [31:0] _7388;
    wire [31:0] _7389;
    wire [31:0] _7390;
    wire [31:0] _7417;
    wire [31:0] _7418;
    wire [31:0] _7420;
    wire [31:0] _358;
    reg [31:0] g_crc;
    wire _6668;
    wire _6669;
    wire _7342;
    wire _7343;
    wire _8083;
    wire _8081;
    wire _8082;
    wire _8084;
    wire [2:0] _8088;
    wire _8079;
    wire [2:0] _8093;
    wire [2:0] _8094;
    wire _2970;
    wire _2969;
    wire _2968;
    wire _2967;
    wire _2966;
    wire _2965;
    wire _2964;
    wire _5881;
    wire _5874;
    wire _7421;
    wire _5867;
    wire _5868;
    wire _5869;
    wire _7423;
    wire _359;
    reg g_ck_slot;
    wire _5872;
    wire _361;
    wire _5870;
    wire _5871;
    wire _5873;
    wire _5875;
    wire _5879;
    wire _5880;
    wire f_strobe1;
    wire _5903;
    wire _5896;
    wire _7733;
    wire _7454;
    wire _7455;
    wire _362;
    reg _7426;
    wire _7720;
    wire _7718;
    wire _7719;
    wire _7458;
    wire _7456;
    wire _7457;
    wire _7459;
    wire _7461;
    wire _363;
    reg g_last_0;
    wire _3628;
    wire _3625;
    wire _3629;
    wire _7450;
    wire _7449;
    wire _7448;
    wire _7447;
    wire _7446;
    wire _7445;
    wire _7444;
    wire _7440;
    wire _7439;
    wire _7438;
    wire _7437;
    wire _7436;
    wire _7435;
    wire _7434;
    wire _7493;
    wire _7495;
    wire _7497;
    wire _364;
    reg _3387;
    wire [7:0] _7501;
    wire [7:0] _365;
    reg [7:0] _7500;
    wire [7:0] _366;
    wire _6391;
    wire _6392;
    wire [8:0] _6389;
    reg [8:0] _6393;
    wire _6385;
    wire _6386;
    reg [8:0] _6387;
    wire _6379;
    wire _6380;
    reg [8:0] _6381;
    wire _6373;
    wire _6374;
    reg [8:0] _6375;
    wire _6367;
    wire _6368;
    reg [8:0] _6369;
    wire _6361;
    wire _6362;
    reg [8:0] _6363;
    wire _6355;
    wire _6356;
    reg [8:0] _6357;
    wire _6349;
    wire _6350;
    reg [8:0] _6351;
    wire _6343;
    wire _6344;
    reg [8:0] _6345;
    wire _6337;
    wire _6338;
    reg [8:0] _6339;
    wire _6331;
    wire _6332;
    reg [8:0] _6333;
    wire _6325;
    wire _6326;
    reg [8:0] _6327;
    wire _6319;
    wire _6320;
    reg [8:0] _6321;
    wire _6313;
    wire _6314;
    reg [8:0] _6315;
    wire _6307;
    wire _6308;
    reg [8:0] _6309;
    wire _6301;
    wire _6302;
    reg [8:0] _6303;
    wire _6295;
    wire _6296;
    reg [8:0] _6297;
    wire _6289;
    wire _6290;
    reg [8:0] _6291;
    wire _6283;
    wire _6284;
    reg [8:0] _6285;
    wire _6277;
    wire _6278;
    reg [8:0] _6279;
    wire _6271;
    wire _6272;
    reg [8:0] _6273;
    wire _6265;
    wire _6266;
    reg [8:0] _6267;
    wire _6259;
    wire _6260;
    reg [8:0] _6261;
    wire _6253;
    wire _6254;
    reg [8:0] _6255;
    wire _6247;
    wire _6248;
    reg [8:0] _6249;
    wire _6241;
    wire _6242;
    reg [8:0] _6243;
    wire _6235;
    wire _6236;
    reg [8:0] _6237;
    wire _6229;
    wire _6230;
    reg [8:0] _6231;
    wire _6223;
    wire _6224;
    reg [8:0] _6225;
    wire _6217;
    wire _6218;
    reg [8:0] _6219;
    wire _6211;
    wire _6212;
    reg [8:0] _6213;
    wire [4:0] _7503;
    wire [4:0] _7504;
    wire [4:0] _367;
    reg [4:0] _6203;
    wire _6205;
    wire _6206;
    wire _7511;
    wire [7:0] _7512;
    wire [7:0] _7510;
    wire [7:0] _7513;
    wire [7:0] _368;
    reg [7:0] _7509;
    wire [6:0] _7534;
    wire [7:0] _7535;
    wire [6:0] _7532;
    wire [7:0] _7533;
    wire _370;
    wire [7:0] _7536;
    wire [7:0] _7537;
    wire [7:0] _7538;
    wire [7:0] _7539;
    wire [7:0] _7540;
    wire [7:0] _3556;
    wire [7:0] _3555;
    wire [7:0] _3554;
    wire [7:0] _3553;
    wire [7:0] _3552;
    wire [7:0] _3551;
    wire [7:0] _3550;
    wire [7:0] _3549;
    wire [7:0] _3548;
    wire [7:0] _3547;
    wire [7:0] _3546;
    wire [7:0] _3545;
    wire [7:0] _3544;
    wire [7:0] _3543;
    wire [7:0] _3542;
    wire [7:0] _3541;
    wire [3:0] _7523;
    wire [3:0] _371;
    reg [3:0] _3540;
    reg [7:0] _3557;
    wire [7:0] _7527;
    wire [7:0] _372;
    reg [7:0] _7526;
    wire [7:0] _373;
    wire _7317;
    wire _7318;
    wire [7:0] _7319;
    wire [7:0] _7321;
    wire [7:0] _7322;
    wire [7:0] _7528;
    wire [7:0] _7529;
    wire [7:0] _7530;
    wire [7:0] _7531;
    wire [7:0] _7541;
    wire [7:0] _374;
    reg [7:0] g_byte;
    wire [7:0] _7641;
    wire [7:0] _7549;
    wire [7:0] _7547;
    wire [7:0] _7550;
    wire [7:0] _7551;
    wire [7:0] _375;
    reg [7:0] _7546;
    wire _6179;
    wire [7:0] _6181;
    wire _6177;
    wire [7:0] _6178;
    wire [7:0] _6182;
    wire [1:0] _6172;
    wire [7:0] _6174;
    wire [1:0] _6170;
    wire [7:0] _6171;
    wire [7:0] _6175;
    wire [2:0] _6165;
    wire [7:0] _6167;
    wire [2:0] _6163;
    wire [7:0] _6164;
    wire [7:0] _6168;
    wire [3:0] _6158;
    wire [7:0] _6160;
    wire [3:0] _6156;
    wire [7:0] _6157;
    wire [7:0] _6161;
    wire [4:0] _6151;
    wire [7:0] _6153;
    wire [4:0] _6149;
    wire [7:0] _6150;
    wire [7:0] _6154;
    wire [5:0] _6144;
    wire [7:0] _6146;
    wire [5:0] _6142;
    wire [7:0] _6143;
    wire [7:0] _6147;
    wire [6:0] _6137;
    wire [7:0] _6139;
    wire [6:0] _6135;
    wire [7:0] _6136;
    wire [7:0] _6140;
    reg _7566;
    wire _7555;
    wire _7557;
    wire _7553;
    wire _7559;
    wire _7560;
    wire _376;
    reg _7563;
    wire _7567;
    wire f_rx_msb;
    wire [7:0] _6133;
    wire [2:0] _6131;
    wire [2:0] _6132;
    reg [7:0] _6183;
    reg [7:0] _7595;
    wire [3:0] _7585;
    wire [3:0] _7584;
    wire [7:0] _7586;
    wire [1:0] _7582;
    wire [5:0] _7581;
    wire [7:0] _7583;
    wire _7579;
    wire [6:0] _7578;
    wire [7:0] _7580;
    reg [7:0] _7587;
    wire [3:0] _7575;
    wire [3:0] _7574;
    wire [7:0] _7576;
    wire [5:0] _7572;
    wire [1:0] _7571;
    wire [7:0] _7573;
    wire [6:0] _7569;
    reg [7:0] _6853;
    wire [3:0] _6836;
    wire [7:0] _6837;
    wire [5:0] _6832;
    wire [7:0] _6833;
    wire [6:0] _6828;
    wire [7:0] _6829;
    wire _379;
    wire [1:0] _6823;
    wire [3:0] _6824;
    wire [7:0] _6825;
    wire [7:0] _6826;
    wire _6822;
    wire [7:0] _6830;
    wire _6821;
    wire [7:0] _6834;
    wire _6820;
    wire [7:0] _6838;
    wire [7:0] _6854;
    wire _7568;
    wire [7:0] _7570;
    reg [7:0] _7577;
    reg [7:0] _7588;
    wire [7:0] _7589;
    wire [7:0] _380;
    reg [7:0] _7592;
    wire [7:0] _7596;
    wire [7:0] f_rx_sr;
    wire [7:0] _6184;
    reg [7:0] f_eng_d;
    wire _7548;
    wire _7636;
    wire _7542;
    wire _7543;
    wire _7634;
    reg [3:0] _7623;
    wire [3:0] _7612;
    wire [1:0] _6846;
    wire [4:0] _383;
    wire [2:0] _6843;
    wire [2:0] _6819;
    wire _6844;
    wire [1:0] _6847;
    wire [4:0] _6817;
    wire [4:0] _6816;
    wire [4:0] _6815;
    wire [4:0] _6814;
    wire [4:0] _6813;
    wire [4:0] _6812;
    wire [4:0] _6811;
    wire [39:0] _385;
    wire [4:0] _6810;
    reg [4:0] _6818;
    wire [1:0] _6839;
    wire _6841;
    wire _6842;
    wire [1:0] _6848;
    reg [4:0] _7609;
    wire [4:0] _7604;
    wire [4:0] _7610;
    wire _7611;
    wire [3:0] _7614;
    wire _7600;
    wire [3:0] _7602;
    wire _7598;
    wire [3:0] _7615;
    wire _7597;
    wire [3:0] _7616;
    wire [3:0] _7617;
    wire [3:0] _386;
    reg [3:0] _7620;
    wire [3:0] _7624;
    wire [3:0] f_rx_n;
    wire _2312;
    wire _2313;
    wire _2308;
    wire _2307;
    wire f_partial;
    wire _2310;
    wire _2314;
    wire _2302;
    wire _2299;
    wire _2300;
    wire _2303;
    wire f_tb_store;
    wire _2305;
    wire [1:0] f_a_rx_op;
    wire _2297;
    wire _2298;
    wire _2306;
    wire _2315;
    wire _3813;
    reg f_eng_push;
    wire _3822;
    wire _3819;
    wire _3820;
    wire _3818;
    wire _3821;
    wire _3823;
    wire _7637;
    wire _1098;
    wire _1099;
    wire _1100;
    wire _1101;
    reg _7631;
    wire _389;
    reg _7627;
    wire _390;
    wire _7628;
    wire _7632;
    wire _391;
    wire _7639;
    wire _392;
    reg f_eng_wait;
    wire [7:0] _7640;
    wire [7:0] _7642;
    wire [7:0] _7643;
    wire [7:0] _393;
    wire [7:0] _394;
    wire [8:0] _6192;
    wire [7:0] _396;
    wire _398;
    wire [8:0] _6191;
    wire [8:0] _6193;
    reg [8:0] _6207;
    wire [4:0] _7648;
    wire _7645;
    wire _4319;
    wire _4320;
    wire _4321;
    wire _4322;
    wire _4312;
    wire _4313;
    wire _4314;
    wire _4315;
    wire _4323;
    wire _1086;
    wire _1091;
    wire _1092;
    wire _1093;
    wire _2286;
    wire _2284;
    wire _2287;
    wire [2:0] _2222;
    wire [2:0] _2221;
    wire [2:0] _2220;
    wire [2:0] _2219;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _2279;
    wire _2281;
    wire _2277;
    wire [1:0] _2214;
    wire [1:0] _2213;
    wire [1:0] _2212;
    wire [1:0] _2211;
    reg [1:0] f_w_rx_op;
    wire _2275;
    wire _400;
    wire _2273;
    wire _2276;
    wire _2278;
    wire _2282;
    wire f_tb_load;
    wire _4296;
    wire _2270;
    wire [1:0] _2265;
    wire [1:0] _2263;
    wire [1:0] _2262;
    wire [1:0] _2261;
    wire [1:0] _2260;
    reg [1:0] _2264;
    wire [1:0] f_a_tx_op;
    wire _2268;
    wire _2271;
    wire _4295;
    wire _4297;
    wire _4298;
    wire _7644;
    wire _401;
    wire _7646;
    wire [4:0] _7649;
    wire [4:0] _402;
    reg [4:0] _6190;
    reg [8:0] _6394;
    wire [7:0] _6395;
    wire _7427;
    wire _7428;
    wire [7:0] _7429;
    wire [7:0] _7431;
    wire [6:0] _7656;
    wire [7:0] _7657;
    wire [6:0] _7654;
    wire [7:0] _7655;
    wire [7:0] _7658;
    wire [7:0] _7659;
    wire [7:0] _7660;
    wire [7:0] _7661;
    wire [7:0] _7662;
    wire [7:0] _7650;
    wire [7:0] _7651;
    wire [7:0] _7652;
    wire [7:0] _7653;
    wire [7:0] _7663;
    wire [7:0] _403;
    reg [7:0] g_byte_0;
    wire [7:0] _7432;
    wire _7433;
    wire [7:0] _7441;
    wire _405;
    wire [7:0] _7442;
    wire _7443;
    reg _7451;
    wire _407;
    wire [31:0] _409;
    wire [30:0] _7699;
    wire [31:0] _7701;
    wire _7692;
    wire _7693;
    wire [31:0] _7695;
    wire [30:0] _7689;
    wire [31:0] _7691;
    wire [31:0] _7696;
    wire [5:0] _7685;
    wire _7686;
    wire _7687;
    wire [9:0] _7680;
    wire _7682;
    wire _7683;
    wire _7679;
    wire _7684;
    wire _7688;
    wire [31:0] _7697;
    wire [31:0] _7698;
    wire [31:0] _7702;
    wire [31:0] _7703;
    wire [31:0] _7704;
    wire [31:0] _411;
    wire _7670;
    wire _7671;
    wire [31:0] _7673;
    wire [30:0] _7667;
    wire [31:0] _7669;
    wire [31:0] _7674;
    wire [30:0] _7664;
    wire [31:0] _7666;
    wire [31:0] _7675;
    wire [31:0] _7676;
    wire [31:0] _7677;
    wire [31:0] _7678;
    wire [31:0] _7705;
    wire [31:0] _7706;
    wire [31:0] _7708;
    wire [31:0] _412;
    reg [31:0] g_crc_0;
    wire _6750;
    wire _6751;
    wire _7452;
    wire _7453;
    reg _7721;
    wire _7722;
    wire _7723;
    wire _2612;
    wire _2611;
    wire _2610;
    wire _2609;
    wire _2608;
    wire _2607;
    wire _2606;
    wire _2605;
    wire [2:0] _414;
    reg f_samp0;
    wire _2599;
    wire _2600;
    reg _2596;
    wire _2597;
    wire _2589;
    wire _2588;
    wire _2587;
    wire _2586;
    wire _2585;
    wire _2584;
    wire _2583;
    wire _2582;
    wire [2:0] _416;
    reg _2590;
    reg _2593;
    wire _2598;
    wire _418;
    wire _2601;
    wire _2614;
    wire _2578;
    wire _2575;
    wire _2568;
    wire _2576;
    wire _2579;
    wire _2580;
    wire _2462;
    wire _2581;
    wire _2615;
    wire _7715;
    wire _7712;
    wire _7709;
    wire _7710;
    wire _7713;
    wire _7714;
    wire _7716;
    wire _7724;
    wire _7726;
    wire _7728;
    wire _7730;
    wire _7732;
    wire _419;
    reg f_lane0_out;
    wire _3596;
    wire _3597;
    wire _3590;
    wire _3591;
    wire _3587;
    wire _421;
    wire _3584;
    wire _3585;
    wire _3586;
    wire _3588;
    wire _3592;
    wire _3593;
    wire _3598;
    wire _5889;
    wire _5890;
    wire _5891;
    wire _7735;
    wire _422;
    reg g_ck_slot_0;
    wire _5894;
    wire _424;
    wire _5892;
    wire _5893;
    wire _5895;
    wire _5897;
    wire _5901;
    wire _5902;
    wire f_strobe0;
    wire _7736;
    wire _425;
    wire [6:0] _7790;
    wire [7:0] _7791;
    wire _7784;
    wire _7779;
    wire _7780;
    wire _7781;
    wire _7782;
    wire _7785;
    wire _7786;
    wire _7787;
    wire _7775;
    wire _7770;
    wire _7771;
    wire _7772;
    wire _7773;
    wire _7776;
    wire _7777;
    wire _7778;
    wire _7788;
    wire _7761;
    wire _7762;
    wire _7763;
    wire _7764;
    wire _7765;
    wire _7766;
    wire _7767;
    wire _7758;
    wire _7753;
    wire _7754;
    wire _7755;
    wire _7756;
    wire _7759;
    wire _7760;
    wire _7768;
    wire _7745;
    wire _7746;
    wire _7747;
    wire _7748;
    wire _7749;
    wire _7750;
    wire _7751;
    wire _7742;
    wire _7737;
    wire _7738;
    wire _7739;
    wire _7740;
    wire _7743;
    wire _7744;
    wire _7752;
    wire _7769;
    wire _7789;
    wire _426;
    wire [7:0] _7793;
    wire [7:0] _427;
    reg [7:0] f_strobes;
    wire _2963;
    wire [2:0] _429;
    reg f_samp1;
    wire _2960;
    wire _2961;
    reg _2957;
    wire _2958;
    wire _2950;
    wire _2949;
    wire _2948;
    wire _2947;
    wire _2946;
    wire _2945;
    wire _2944;
    wire _2943;
    wire [2:0] _431;
    reg _2951;
    reg _2954;
    wire _2959;
    wire _433;
    wire _2962;
    wire _2972;
    wire _2939;
    wire _2936;
    wire _2929;
    wire _2937;
    wire _2940;
    wire _2941;
    wire _2826;
    wire _2942;
    wire _2973;
    wire _2795;
    wire _8076;
    wire _3440;
    wire _3441;
    wire [12:0] _3435;
    wire [11:0] _435;
    wire [12:0] _3434;
    wire [12:0] f_pkt_addr1;
    wire _3437;
    wire _3438;
    wire [11:0] _437;
    wire [11:0] _7811;
    wire [11:0] _7812;
    wire [11:0] _7809;
    wire _7807;
    wire [11:0] _7810;
    wire _3444;
    wire _3448;
    wire f_pkt_wr1;
    wire _7795;
    wire _7797;
    wire _7799;
    wire _438;
    reg f_pkt_wv1;
    wire _4437;
    wire _4444;
    wire _4435;
    wire f_pkt_push1;
    wire _4445;
    wire f_pkt_acc1;
    wire [11:0] _7813;
    wire [11:0] _7815;
    wire [11:0] _439;
    reg [11:0] _3432;
    wire _3433;
    wire _3439;
    wire _3442;
    wire _3428;
    wire _3423;
    wire _3418;
    wire _7841;
    wire _7843;
    wire _440;
    reg _3416;
    wire _3412;
    wire _3413;
    wire _3417;
    wire _3419;
    wire _3424;
    wire _3429;
    wire f_pkt_tx_req1;
    wire _4441;
    wire _7863;
    wire [7:0] _3256;
    wire _7848;
    wire [7:0] _442;
    wire _7846;
    wire _7849;
    wire [7:0] _7851;
    wire _7844;
    wire [7:0] _7852;
    wire [7:0] _443;
    reg [7:0] _3258;
    wire [12:0] _3339;
    wire _3400;
    wire _3401;
    wire [12:0] _3395;
    wire [11:0] _445;
    wire [12:0] _3394;
    wire [12:0] f_pkt_addr0;
    wire _3397;
    wire _3398;
    wire [11:0] _447;
    wire [11:0] _7858;
    wire [11:0] _7855;
    wire _7853;
    wire [11:0] _7856;
    wire [11:0] _7859;
    wire [11:0] _7861;
    wire [11:0] _448;
    reg [11:0] _3392;
    wire _3393;
    wire _3399;
    wire _3402;
    wire f_pkt_wr0;
    wire _4451;
    wire _4455;
    wire _4449;
    wire f_pkt_push0;
    wire _4456;
    wire f_pkt_acc0;
    wire _7865;
    wire _450;
    wire _452;
    wire _454;
    wire _7276;
    wire _7277;
    wire _7278;
    wire _456;
    wire _7275;
    wire f_spec_we;
    wire _7867;
    wire _457;
    reg f_pkt_wv0;
    wire _3404;
    wire _3408;
    wire _4438;
    wire _4439;
    wire _4440;
    wire f_pkt_g1;
    wire _7868;
    wire _7870;
    wire _7872;
    wire _458;
    reg _3427;
    wire _8069;
    wire _459;
    wire _3014;
    wire _3008;
    wire _3007;
    wire _3009;
    wire _3010;
    wire _3011;
    wire _3012;
    wire _3013;
    wire _3005;
    wire _3006;
    wire _3015;
    wire _4317;
    wire [2:0] _7880;
    wire [2:0] _7881;
    wire [2:0] _7882;
    wire [2:0] _7883;
    wire [2:0] _7884;
    wire [2:0] _7874;
    wire [2:0] _7875;
    wire [2:0] _7876;
    wire [2:0] _7877;
    wire [2:0] _7878;
    wire [2:0] _7885;
    wire [2:0] _7887;
    wire [2:0] _460;
    reg [2:0] g_bitpos;
    wire _3002;
    wire [7:0] _7903;
    wire [7:0] _7904;
    wire [7:0] _461;
    reg [7:0] g_lim;
    wire [15:0] _2994;
    wire [15:0] _463;
    wire [3:0] _7895;
    wire [3:0] _465;
    wire _7896;
    wire [3:0] _7897;
    wire [7:0] _7899;
    wire [5:0] _467;
    wire [7:0] _7893;
    wire [7:0] _7900;
    wire [15:0] _7901;
    wire _7902;
    wire _7925;
    wire [5:0] _469;
    wire [5:0] _7911;
    wire _7912;
    wire [9:0] _7907;
    wire _7909;
    wire _7905;
    wire _471;
    wire _7906;
    wire _7910;
    wire _7913;
    wire _7915;
    wire _7916;
    wire _7917;
    wire _7918;
    wire _7919;
    wire _7921;
    wire _7923;
    wire _472;
    reg g_len_cap;
    wire _7926;
    wire _7928;
    wire _473;
    reg g_len_known;
    wire [15:0] _2995;
    wire [15:0] _8058;
    wire [15:0] _8059;
    wire [15:0] _8060;
    wire [15:0] _8061;
    wire [15:0] _8052;
    wire [15:0] _8053;
    wire [15:0] _8054;
    wire [5:0] _475;
    wire [5:0] _8043;
    wire _6662;
    wire _477;
    wire _8027;
    wire [15:0] _479;
    wire [15:0] _481;
    wire _7930;
    wire _7931;
    wire _7932;
    wire _7934;
    wire _482;
    reg g_prev;
    wire _3694;
    wire _7936;
    wire _7937;
    wire _483;
    reg _3690;
    wire _3686;
    wire _2907;
    wire [17:0] _2902;
    wire [18:0] _2898;
    wire [18:0] _2896;
    reg [18:0] _2899;
    wire _2900;
    wire _2901;
    wire [18:0] _2903;
    wire [17:0] _2894;
    wire _2892;
    wire _2893;
    wire [18:0] _2895;
    wire _2904;
    wire [17:0] _2889;
    wire _2884;
    wire _2883;
    wire _2885;
    wire [16:0] _2879;
    wire _2872;
    wire [1:0] _2873;
    wire [3:0] _2874;
    wire [7:0] _2875;
    wire [15:0] _2876;
    wire [16:0] _2877;
    wire [16:0] _2870;
    wire [16:0] _2878;
    wire _2863;
    wire _8006;
    wire _8003;
    wire _8004;
    wire _8005;
    wire _2931;
    wire _2932;
    wire [15:0] _2869;
    wire [15:0] _7988;
    wire [15:0] _7989;
    wire [15:0] _7990;
    wire [15:0] _7992;
    wire [15:0] _7993;
    wire [15:0] _7995;
    wire _7971;
    wire [16:0] _7963;
    reg [16:0] _7966;
    wire [16:0] _7958;
    wire [16:0] _7957;
    wire [16:0] _7959;
    reg [16:0] _7962;
    wire [7:0] _485;
    wire [8:0] _7975;
    wire [7:0] _7977;
    wire [7:0] _7978;
    wire [7:0] _7979;
    wire [7:0] _7981;
    wire [7:0] _486;
    reg [7:0] _7946;
    wire [8:0] _7974;
    wire [8:0] _7976;
    wire _7982;
    wire _7983;
    wire _7984;
    wire _7986;
    wire _487;
    reg g_extra;
    wire [16:0] _7967;
    wire [16:0] _7953;
    wire _7968;
    wire _2934;
    wire _2935;
    wire _7951;
    wire _2927;
    wire _2926;
    wire _2928;
    wire _7950;
    wire _7952;
    wire _7969;
    wire _2827;
    wire _2828;
    wire _2829;
    wire _7972;
    wire _7948;
    wire _7947;
    wire _7949;
    wire _7973;
    wire [15:0] _7997;
    wire _7942;
    wire _7939;
    wire _7938;
    wire _7940;
    wire _7941;
    wire _7943;
    wire [15:0] _7998;
    wire [15:0] _8000;
    wire [15:0] _488;
    reg [15:0] g_ph;
    wire _2930;
    wire _2857;
    wire _2856;
    wire _2855;
    wire _2854;
    wire _2853;
    wire _2852;
    wire _2851;
    wire _2850;
    reg _2858;
    reg _2861;
    wire _2862;
    wire _2881;
    wire _2882;
    wire _2933;
    wire [17:0] _2923;
    wire _2921;
    wire _2922;
    wire [18:0] _2924;
    wire [17:0] _2919;
    wire [14:0] _2910;
    wire [15:0] _2911;
    reg [15:0] _2914;
    wire [18:0] _2916;
    wire _2917;
    wire _2918;
    wire [18:0] _2920;
    wire _2925;
    wire _8001;
    wire _8002;
    wire _8007;
    wire _8008;
    wire _8010;
    wire _489;
    reg g_hoff;
    wire _2864;
    wire [16:0] _2880;
    wire [18:0] _2886;
    wire _2887;
    wire _2888;
    wire [18:0] _2890;
    wire [17:0] _2845;
    wire [18:0] _2838;
    wire [15:0] _491;
    wire [14:0] _2834;
    wire [18:0] _2836;
    wire [18:0] _2839;
    reg [18:0] _2842;
    wire _2843;
    wire _2844;
    wire [18:0] _2846;
    wire _2891;
    wire _2905;
    wire _1182;
    wire _2831;
    wire _2830;
    wire _2832;
    wire _2906;
    wire _2908;
    wire _7935;
    wire _8012;
    wire _8014;
    wire _8016;
    wire _492;
    reg _3684;
    wire _3680;
    wire _3681;
    wire _3685;
    wire _3687;
    wire _3691;
    wire _3679;
    wire _3695;
    wire [15:0] _8017;
    wire [15:0] _8018;
    wire [15:0] _8019;
    wire [15:0] _8021;
    wire [15:0] _493;
    reg [15:0] g_sr;
    wire [14:0] _6630;
    wire [15:0] _6631;
    wire [15:0] _6632;
    wire [15:0] _6633;
    wire _6635;
    wire _495;
    wire _6625;
    wire _6626;
    wire _6636;
    wire _8023;
    wire _8024;
    wire _8025;
    wire _8026;
    wire _8028;
    wire _496;
    reg g_hunt;
    wire _6660;
    wire _6659;
    wire _6661;
    wire _6663;
    wire _6664;
    wire [5:0] _8044;
    wire _3056;
    wire [5:0] _8045;
    wire [5:0] _8046;
    wire [5:0] _8037;
    wire [5:0] _8038;
    wire [5:0] _8039;
    wire [5:0] _8040;
    wire [5:0] _8041;
    wire [5:0] _8047;
    wire [5:0] _8048;
    wire [5:0] _8050;
    wire [5:0] _497;
    reg [5:0] g_left;
    wire _3104;
    wire _3105;
    wire _3099;
    wire _3106;
    wire [15:0] _8055;
    wire [15:0] _8056;
    wire [15:0] _8062;
    wire [15:0] _8064;
    wire [15:0] _498;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2983;
    wire _2997;
    wire _3003;
    wire _4316;
    wire _4318;
    wire _8065;
    wire _8066;
    wire _8067;
    wire _8071;
    wire _7805;
    wire _7800;
    wire _7801;
    wire _7802;
    wire _7803;
    wire _7806;
    wire _8073;
    wire _7831;
    wire _7832;
    wire _7833;
    wire _7834;
    wire _7835;
    wire _7836;
    wire _7837;
    wire _7828;
    wire _7823;
    wire _7824;
    wire _7825;
    wire _7826;
    wire _7829;
    wire _7830;
    wire _7838;
    wire _7821;
    wire _7816;
    wire _7817;
    wire _7818;
    wire _7819;
    wire _7822;
    wire _7839;
    wire _8075;
    wire _499;
    reg _3422;
    wire _8077;
    wire _500;
    wire _2790;
    wire _502;
    wire _2791;
    wire _2789;
    wire _2792;
    wire _2793;
    wire _2794;
    wire _2796;
    wire _2974;
    wire [2:0] _8095;
    wire [2:0] _8113;
    wire [2:0] _8115;
    wire [2:0] _503;
    reg [2:0] g_run;
    wire _2981;
    wire [1:0] _505;
    wire _2976;
    wire _2977;
    wire _2982;
    wire _3704;
    wire _8128;
    wire _8117;
    wire _8129;
    wire _8131;
    wire _506;
    reg g_slip;
    wire _2819;
    wire _2816;
    reg _2813;
    wire _2806;
    wire _2805;
    wire _2804;
    wire _2803;
    wire _2802;
    wire _2801;
    wire _2800;
    wire _2799;
    wire [2:0] _508;
    reg _2807;
    reg _2810;
    wire _2814;
    wire _2815;
    wire _2817;
    wire _2820;
    wire _2821;
    wire _2825;
    wire _3029;
    wire _3053;
    wire _510;
    wire _2797;
    wire _2798;
    wire _3054;
    wire [1:0] _512;
    wire _3662;
    wire _3663;
    wire _514;
    wire _3659;
    wire _516;
    wire _518;
    wire _3656;
    wire _3657;
    wire _3658;
    wire _3660;
    wire _3664;
    wire _3665;
    wire _3670;
    wire [1:0] _8141;
    wire [1:0] _8195;
    wire _3094;
    wire _3089;
    wire _3090;
    wire _3091;
    wire _3092;
    wire _3095;
    wire [1:0] _8197;
    wire _8034;
    wire _8029;
    wire _8030;
    wire _8031;
    wire _8032;
    wire _8035;
    wire [1:0] _8204;
    wire _3081;
    wire _3076;
    wire _3077;
    wire _3078;
    wire _3079;
    wire _3082;
    wire [1:0] _8211;
    wire _3648;
    wire _3649;
    wire _3650;
    wire _3651;
    wire _3652;
    wire _3653;
    wire _3654;
    wire _3645;
    wire _3640;
    wire _3641;
    wire _3642;
    wire _3643;
    wire _3646;
    wire _3647;
    wire _3655;
    wire [1:0] _8213;
    wire [1:0] _519;
    reg [1:0] g_mode;
    wire _2787;
    wire _3028;
    wire _3055;
    wire _3057;
    wire _3062;
    wire _3063;
    wire _3072;
    wire g_rx_push;
    wire _3085;
    reg g_push_r;
    wire _3124;
    wire _3764;
    wire _3776;
    wire _7505;
    wire _7506;
    wire _8215;
    wire _8218;
    wire _520;
    reg _3761;
    wire _3779;
    wire _3778;
    wire _3780;
    wire _3724;
    wire _3723;
    wire _3725;
    wire _3726;
    wire _3727;
    wire _3719;
    wire _3718;
    wire _3720;
    wire _3721;
    wire _3722;
    wire _3728;
    wire _3715;
    wire _3716;
    wire _2761;
    wire [2:0] _2755;
    wire _2750;
    wire g_tx_bit_0;
    wire _2751;
    wire _2752;
    wire _2753;
    wire [2:0] _2756;
    wire _2758;
    wire _2759;
    wire _2739;
    wire _2738;
    wire _2740;
    wire _2760;
    wire _2762;
    reg _2765;
    wire _2725;
    wire _2726;
    wire _2716;
    wire g_rx_push_0;
    wire _2727;
    reg g_push_r_0;
    wire _2766;
    wire _3717;
    wire _3729;
    wire _6926;
    wire _522;
    wire _6927;
    wire _523;
    wire _6198;
    wire _6200;
    wire _8219;
    wire [5:0] _8225;
    reg [5:0] _8228;
    wire [5:0] _524;
    wire f_tx_empty;
    wire _2655;
    wire _2647;
    wire _2648;
    wire _2657;
    wire _4310;
    wire [2:0] _8236;
    wire [5:0] _2710;
    wire _2711;
    wire _2712;
    wire [9:0] _2706;
    wire _2708;
    wire _2709;
    wire _2713;
    wire _2714;
    wire [2:0] _8237;
    wire [2:0] _8238;
    wire [2:0] _8239;
    wire [2:0] _8240;
    wire [2:0] _8230;
    wire [2:0] _8231;
    wire [2:0] _8232;
    wire [2:0] _8233;
    wire [2:0] _8234;
    wire [2:0] _8241;
    wire [2:0] _8243;
    wire [2:0] _525;
    reg [2:0] g_bitpos_0;
    wire _2644;
    wire [7:0] _8259;
    wire [7:0] _8260;
    wire [7:0] _526;
    reg [7:0] g_lim_0;
    wire [15:0] _2636;
    wire [15:0] _528;
    wire [3:0] _8251;
    wire [3:0] _530;
    wire _8252;
    wire [3:0] _8253;
    wire [7:0] _8255;
    wire [5:0] _532;
    wire [7:0] _8249;
    wire [7:0] _8256;
    wire [15:0] _8257;
    wire _8258;
    wire _8281;
    wire [5:0] _534;
    wire [5:0] _8267;
    wire _8268;
    wire [9:0] _8263;
    wire _8265;
    wire _8261;
    wire _536;
    wire _8262;
    wire _8266;
    wire _8269;
    wire _8271;
    wire _8272;
    wire _8273;
    wire _8274;
    wire _8275;
    wire _8277;
    wire _8279;
    wire _537;
    reg g_len_cap_0;
    wire _8282;
    wire _8284;
    wire _538;
    reg g_len_known_0;
    wire [15:0] _2637;
    wire [15:0] _8414;
    wire _2703;
    wire _2699;
    wire _2704;
    wire _2705;
    wire [15:0] _8415;
    wire [15:0] _8416;
    wire [15:0] _8417;
    wire [15:0] _8408;
    wire [15:0] _8409;
    wire [15:0] _8410;
    wire [5:0] _540;
    wire [5:0] _8399;
    wire _6744;
    wire _542;
    wire _8383;
    wire [15:0] _544;
    wire [15:0] _546;
    wire _8286;
    wire _8287;
    wire _8288;
    wire _8290;
    wire _547;
    reg g_prev_0;
    wire _3622;
    wire _8292;
    wire _8293;
    wire _548;
    reg _3618;
    wire _3614;
    wire _2546;
    wire [17:0] _2541;
    wire [18:0] _2535;
    reg [18:0] _2538;
    wire _2539;
    wire _2540;
    wire [18:0] _2542;
    wire [17:0] _2533;
    wire _2531;
    wire _2532;
    wire [18:0] _2534;
    wire _2543;
    wire [17:0] _2528;
    wire _2523;
    wire _2522;
    wire _2524;
    wire [16:0] _2518;
    wire _2511;
    wire [1:0] _2512;
    wire [3:0] _2513;
    wire [7:0] _2514;
    wire [15:0] _2515;
    wire [16:0] _2516;
    wire [16:0] _2509;
    wire [16:0] _2517;
    wire _2502;
    wire _8362;
    wire _8359;
    wire _8360;
    wire _8361;
    wire _2570;
    wire _2571;
    wire [15:0] _2508;
    wire [15:0] _8344;
    wire [15:0] _8345;
    wire [15:0] _8346;
    wire [15:0] _8348;
    wire [15:0] _8349;
    wire [15:0] _8351;
    wire _8327;
    wire [16:0] _8319;
    reg [16:0] _8322;
    wire [16:0] _8313;
    wire [16:0] _8315;
    reg [16:0] _8318;
    wire [7:0] _550;
    wire [8:0] _8331;
    wire [7:0] _8333;
    wire [7:0] _8334;
    wire [7:0] _8335;
    wire [7:0] _8337;
    wire [7:0] _551;
    reg [7:0] _8302;
    wire [8:0] _8330;
    wire [8:0] _8332;
    wire _8338;
    wire _8339;
    wire _8340;
    wire _8342;
    wire _552;
    reg g_extra_0;
    wire [16:0] _8323;
    wire [16:0] _8309;
    wire _8324;
    wire _2573;
    wire _2574;
    wire _8307;
    wire _2566;
    wire _2565;
    wire _2567;
    wire _8306;
    wire _8308;
    wire _8325;
    wire _2463;
    wire _2464;
    wire _2465;
    wire _8328;
    wire _8304;
    wire _8303;
    wire _8305;
    wire _8329;
    wire [15:0] _8353;
    wire _8298;
    wire _8295;
    wire _8294;
    wire _8296;
    wire _8297;
    wire _8299;
    wire [15:0] _8354;
    wire [15:0] _8356;
    wire [15:0] _553;
    reg [15:0] g_ph_0;
    wire _2569;
    wire _2496;
    wire _2495;
    wire _2494;
    wire _2493;
    wire _2492;
    wire _2491;
    wire _2490;
    wire [7:0] _555;
    reg [7:0] _2488;
    wire _2489;
    reg _2497;
    reg _2500;
    wire _2501;
    wire _2520;
    wire _2521;
    wire _2572;
    wire [17:0] _2562;
    wire _2560;
    wire _2561;
    wire [18:0] _2563;
    wire [17:0] _2558;
    wire [14:0] _2549;
    wire [15:0] _2550;
    reg [15:0] _2553;
    wire gnd;
    wire [18:0] _2555;
    wire _2556;
    wire _2557;
    wire [18:0] _2559;
    wire _2564;
    wire _8357;
    wire _8358;
    wire _8363;
    wire _8364;
    wire _8366;
    wire _556;
    reg g_hoff_0;
    wire _2503;
    wire [16:0] _2519;
    wire [18:0] _2525;
    wire _2526;
    wire _2527;
    wire [18:0] _2529;
    wire [17:0] _2481;
    wire [18:0] _2474;
    wire [15:0] _558;
    wire [14:0] _2470;
    wire [18:0] _2472;
    wire [18:0] _2475;
    reg [18:0] _2478;
    wire _2479;
    wire _2480;
    wire [18:0] _2482;
    wire _2530;
    wire _2544;
    wire _1148;
    wire _2467;
    wire _2466;
    wire _2468;
    wire _2545;
    wire _2547;
    wire _8291;
    wire _8368;
    wire _8370;
    wire _8372;
    wire _559;
    reg _3612;
    wire _3608;
    wire _3609;
    wire _3613;
    wire _3615;
    wire _3619;
    wire _3607;
    wire _3623;
    wire [15:0] _8373;
    wire [15:0] _8374;
    wire [15:0] _8375;
    wire [15:0] _8377;
    wire [15:0] _560;
    reg [15:0] g_sr_0;
    wire [14:0] _6722;
    wire [15:0] _6723;
    wire [15:0] _6724;
    wire [15:0] _6725;
    wire _6727;
    wire _562;
    wire _6717;
    wire _6718;
    wire _6728;
    wire _8379;
    wire _8380;
    wire _8381;
    wire _8382;
    wire _8384;
    wire _563;
    reg g_hunt_0;
    wire _6742;
    wire _6741;
    wire _6743;
    wire _6745;
    wire _6746;
    wire [5:0] _8400;
    wire _2698;
    wire [5:0] _8401;
    wire [5:0] _8402;
    wire [5:0] _8393;
    wire [5:0] _8394;
    wire [5:0] _8395;
    wire [5:0] _8396;
    wire [5:0] _8397;
    wire [5:0] _8403;
    wire [5:0] _8404;
    wire [5:0] _8406;
    wire [5:0] _564;
    reg [5:0] g_left_0;
    wire _2746;
    wire _2747;
    wire _2741;
    wire _2748;
    wire [15:0] _8411;
    wire [15:0] _8412;
    wire [15:0] _8418;
    wire [15:0] _8420;
    wire [15:0] _565;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2625;
    wire _2639;
    wire _2645;
    wire _4309;
    wire _4311;
    wire _8421;
    wire _8422;
    wire _8423;
    wire _8427;
    wire _8429;
    wire _8431;
    wire _566;
    reg _3382;
    wire _8433;
    wire _567;
    wire _2426;
    wire _2427;
    wire _2428;
    wire _2429;
    wire _2430;
    wire _2432;
    wire _2616;
    wire [2:0] _8451;
    wire [2:0] _8469;
    wire [2:0] _8471;
    wire [2:0] _568;
    reg [2:0] g_run_0;
    wire _2623;
    wire [1:0] _570;
    wire _2618;
    wire _2619;
    wire _2624;
    wire _3632;
    wire _8484;
    wire _8473;
    wire _8485;
    wire _8487;
    wire _571;
    reg g_slip_0;
    wire [1:0] _573;
    wire _2455;
    wire _2452;
    reg _2449;
    wire _2442;
    wire _2441;
    wire _2440;
    wire _2439;
    wire _2438;
    wire _2437;
    wire _2436;
    wire _2435;
    wire [2:0] _575;
    reg _2443;
    reg _2446;
    wire _2450;
    wire _2451;
    wire _2453;
    wire _2456;
    wire _2457;
    wire _2461;
    wire _2671;
    wire _2695;
    wire _577;
    wire _2433;
    wire _579;
    wire _2434;
    wire _2696;
    wire _2423;
    wire _2670;
    wire _2697;
    wire [1:0] _8551;
    wire _2736;
    wire _2731;
    wire _2732;
    wire _2733;
    wire _2734;
    wire _2737;
    wire [1:0] _8553;
    wire _8390;
    wire _8385;
    wire _8386;
    wire _8387;
    wire _8388;
    wire _8391;
    wire [1:0] _8560;
    wire _2723;
    wire _2718;
    wire _2719;
    wire _2720;
    wire _2721;
    wire _2724;
    wire [1:0] _8567;
    wire _3576;
    wire _3577;
    wire _3578;
    wire _3579;
    wire _3580;
    wire _3581;
    wire _3582;
    wire _3564;
    wire _3559;
    wire _3560;
    wire _3561;
    wire _3562;
    wire _3565;
    wire _3571;
    wire _3583;
    wire [1:0] _8569;
    wire [1:0] _580;
    reg [1:0] g_mode_0;
    wire _2425;
    wire _3378;
    wire _7491;
    wire _7486;
    wire _7487;
    wire _7488;
    wire _7489;
    wire _7492;
    wire _8575;
    wire _7477;
    wire _7478;
    wire _7479;
    wire _7480;
    wire _7481;
    wire _582;
    wire _7482;
    wire _7483;
    wire _7474;
    wire _7469;
    wire _7470;
    wire _7471;
    wire _7472;
    wire _7475;
    wire _7476;
    wire _7484;
    wire [2:0] _2206;
    wire [2:0] _2205;
    wire [2:0] _2204;
    wire [2:0] _2203;
    reg [2:0] f_w_tx_pin;
    wire _2199;
    wire _2198;
    wire _2197;
    wire _2196;
    reg _2200;
    wire _8570;
    wire _8571;
    wire [2:0] _8573;
    wire [2:0] f_lane_cmd;
    wire _7467;
    wire [5:0] _585;
    wire _7462;
    wire _7463;
    wire _7464;
    wire _7465;
    wire _7468;
    wire _7485;
    wire _8577;
    wire _586;
    reg _3376;
    wire _588;
    wire _3372;
    wire _590;
    wire _3373;
    wire _3377;
    wire _3379;
    wire _3384;
    wire _3389;
    wire f_pkt_tx_req0;
    wire _4452;
    wire _3366;
    wire _3370;
    wire _3371;
    wire f_pkt_g0;
    wire [11:0] _7522;
    wire [7:0] _8578;
    wire _3368;
    wire _592;
    wire _3367;
    wire f_store_we;
    wire [7:0] _8580;
    wire [7:0] _8582;
    wire _3357;
    wire _3358;
    wire _3354;
    wire _3355;
    wire _3356;
    wire f_late_leaves;
    wire _3360;
    wire _3352;
    wire _3353;
    wire _3361;
    wire _3348;
    wire _3349;
    wire _3350;
    wire f_fetch_rd;
    wire [7:0] _8587;
    wire [7:0] _8647;
    reg [7:0] _8657;
    wire [127:0] _8778;
    wire [127:0] _593;
    wire [127:0] _725;
    wire _8782;
    wire [127:0] _8783;
    wire [127:0] _8784;
    wire _8780;
    wire [127:0] _8785;
    wire _8779;
    wire [127:0] _8787;
    wire [127:0] _594;
    reg [127:0] _3224;
    wire [127:0] _8791;
    wire [127:0] _595;
    wire [7:0] _742;
    wire _740;
    wire _717;
    wire _741;
    wire [7:0] _744;
    wire _745;
    wire [2:0] _792;
    wire _823;
    wire [2:0] _824;
    wire _887;
    wire [2:0] _888;
    wire _1015;
    wire [2:0] _1016;
    reg [2:0] _1252;
    wire [2:0] f_adjage0;
    reg [2:0] _7052;
    wire [2:0] _7054;
    wire [15:0] _8831;
    wire _8827;
    wire [15:0] _8828;
    wire [15:0] _8824;
    wire _8820;
    wire _8821;
    wire [8:0] _778;
    wire _779;
    wire [5:0] _776;
    wire [5:0] _775;
    wire _777;
    reg [8:0] _8801;
    wire [8:0] _8792;
    wire [8:0] _8793;
    wire [8:0] _8795;
    wire [8:0] _596;
    reg [8:0] _8798;
    wire [8:0] _8802;
    wire [8:0] _597;
    wire [2:0] _772;
    wire _774;
    reg f_tick;
    wire _8822;
    wire [15:0] _8825;
    reg [2:0] _8813;
    wire [2:0] _8804;
    wire [2:0] _8805;
    wire [2:0] _8807;
    wire [2:0] _598;
    reg [2:0] _8810;
    wire [2:0] _8814;
    wire [2:0] f_ent_rst;
    wire _8817;
    wire [1:0] _754;
    wire _756;
    wire _757;
    wire _752;
    wire _601;
    wire _750;
    wire _753;
    wire f_pre_fix;
    wire _8818;
    wire [15:0] _8829;
    wire _8815;
    wire _8816;
    wire [15:0] _8832;
    wire [15:0] _8834;
    wire [15:0] _602;
    reg [15:0] _8837;
    wire [15:0] _8841;
    wire [15:0] _603;
    wire [1:0] _1384;
    reg [15:0] _1385;
    wire _1387;
    wire _1504;
    wire [1:0] _695;
    wire [3:0] _696;
    wire [7:0] _697;
    reg [7:0] _8857;
    wire [7:0] f_chgmask3;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _8847;
    wire [7:0] _8848;
    wire [7:0] _8849;
    wire [7:0] f_watch;
    wire [7:0] _8844;
    wire [7:0] _8845;
    wire [7:0] _8850;
    wire _605;
    wire _8842;
    wire [7:0] _8851;
    reg [7:0] _8854;
    wire [7:0] _8858;
    wire [7:0] f_kept;
    wire [7:0] _698;
    reg [7:0] _691;
    reg [7:0] _688;
    wire [7:0] _692;
    wire [7:0] f_chg_now;
    reg [7:0] _8898;
    reg [5:0] _8880;
    wire [5:0] _608;
    wire [5:0] _610;
    wire [5:0] _8876;
    wire [5:0] _8873;
    reg [5:0] _8866;
    wire [5:0] _612;
    wire [5:0] _614;
    wire [5:0] _8859;
    wire [5:0] _8860;
    wire [5:0] _615;
    reg [5:0] _8863;
    wire [5:0] _8867;
    wire [5:0] _616;
    wire [1:0] f_policy;
    wire _8870;
    wire [5:0] _8871;
    wire [5:0] _8872;
    wire [5:0] _8874;
    wire _8868;
    wire [5:0] _8875;
    wire [5:0] _8877;
    wire [5:0] _617;
    reg [5:0] _3196;
    wire [5:0] _8881;
    wire [5:0] _618;
    wire [99:0] _1328;
    wire [5:0] _1329;
    wire [5:0] _2003;
    wire [99:0] _1316;
    wire [5:0] _1317;
    wire [5:0] _1789;
    wire [5:0] _1575;
    wire [5:0] _1362;
    reg [5:0] _6057;
    wire _6058;
    wire _6059;
    wire [7:0] _8887;
    wire [7:0] _8885;
    wire [7:0] _8888;
    wire _8883;
    wire [7:0] _8889;
    wire _8882;
    wire [7:0] _8890;
    wire [7:0] _8892;
    wire [7:0] _619;
    reg [7:0] _8895;
    wire [7:0] _8899;
    wire [7:0] f_changed;
    wire [7:0] _694;
    wire [7:0] f_changed_all;
    wire [7:0] _1378;
    wire _1380;
    wire _1381;
    wire [7:0] f_chgmask1;
    wire _1377;
    wire _1382;
    wire [7:0] _1371;
    wire [7:0] _1369;
    wire [7:0] _622;
    reg [7:0] _672;
    reg [7:0] f_pins_s;
    wire [7:0] _1370;
    wire [7:0] _1372;
    wire _1374;
    wire [99:0] _1307;
    wire [5:0] _1308;
    wire _1310;
    wire f_valid1;
    wire _1375;
    wire _1383;
    wire _1505;
    wire _1515;
    wire _1560;
    wire _1561;
    wire _1565;
    wire _1566;
    wire f_fire1;
    wire [1:0] _2020;
    wire [1:0] f_winner;
    reg [2:0] _7033;
    wire [2:0] f_a_rst;
    wire _8900;
    wire _659;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _8901;
    wire [15:0] _8917;
    wire [15:0] _8919;
    wire [15:0] _623;
    reg [15:0] _8922;
    wire [15:0] _8926;
    wire [15:0] f_clk0;
    reg [15:0] _4092;
    wire [15:0] _4091;
    wire _4093;
    wire [1:0] _4086;
    wire _4088;
    wire _4089;
    wire _4084;
    wire _4082;
    wire _4083;
    wire _4085;
    wire _4090;
    wire _4094;
    wire _4096;
    wire _4106;
    wire f_viol_now;
    wire [2:0] _8935;
    wire [2:0] _8938;
    wire _8928;
    wire [2:0] _8939;
    wire _8927;
    wire [2:0] _8942;
    wire [2:0] _8944;
    wire [2:0] _625;
    reg [2:0] _8947;
    wire [2:0] _8951;
    wire [2:0] f_beat;
    wire _715;
    wire _712;
    wire _713;
    wire f_late;
    wire [127:0] _8957;
    wire _8953;
    wire [127:0] _8958;
    wire _8952;
    wire [127:0] _8960;
    wire [127:0] _627;
    reg [127:0] _3212;
    wire [127:0] _8964;
    wire [127:0] _628;
    wire [511:0] f_rec;
    wire [99:0] _664;
    wire [5:0] _665;
    wire _667;
    wire f_valid0;
    wire _682;
    wire _705;
    wire _1072;
    wire _1238;
    wire _1293;
    wire _1294;
    wire _1300;
    wire _1353;
    wire f_fire0;
    wire _1582;
    wire _1796;
    wire _2010;
    wire _8965;
    wire f_in_eval;
    wire _8966;
    wire _8967;
    wire _8974;
    wire _629;
    reg _3574;
    wire _3575;
    wire _5599;
    reg _3568;
    wire _3569;
    wire _631;
    wire _3570;
    wire f_stop_me;
    wire [1:0] _8999;
    wire [1:0] _9001;
    wire [1:0] _632;
    reg [1:0] _3201;
    wire [1:0] _9005;
    wire [1:0] _633;
    wire _3236;
    wire _3241;
    wire _635;
    wire _5916;
    wire _5918;
    wire _9007;
    wire _9017;
    wire _636;
    reg f_sweeping;
    wire _9030;
    wire _637;
    reg f_image_valid;
    wire _639;
    wire _3247;
    wire _3286;
    wire _3289;
    wire _3294;
    wire vdd;
    wire _641;
    wire _643;
    wire _9031;
    wire _9032;
    wire _644;
    reg _1089;
    wire f_slot;
    wire _3243;
    wire _3295;
    wire f_start_ok;
    wire [7:0] _9185;
    wire [7:0] _645;
    reg [7:0] _9188;
    wire [7:0] _646;
    wire _648;
    wire [1:0] _3911;
    wire [3:0] _3912;
    wire [7:0] _3913;
    wire [7:0] _650;
    wire [7:0] _3914;
    wire [7:0] _3915;
    wire [7:0] f_pout;
    wire _3919;
    wire [23:0] _652;
    wire [2:0] _3910;
    reg _3926;
    wire [7:0] _654;
    wire _3909;
    wire _3936;
    wire [7:0] _4021;
    wire [7:0] _9190;
    assign _3149 = 4'b0000;
    assign _3178 = 3'b000;
    assign _3179 = { f_slot,
                     _3178 };
    assign _3176 = 3'b001;
    assign _3177 = { f_slot,
                     _3176 };
    assign _3180 = _2259 ? _3179 : _3177;
    assign _3173 = 3'b010;
    assign _3174 = { f_slot,
                     _3173 };
    assign _3171 = 3'b011;
    assign _3172 = { f_slot,
                     _3171 };
    assign _3175 = _2321 ? _3174 : _3172;
    assign _3181 = _2293 ? _3180 : _3175;
    assign _3167 = 3'b100;
    assign _3168 = { f_slot,
                     _3167 };
    assign _3165 = 3'b101;
    assign _3166 = { f_slot,
                     _3165 };
    assign _3169 = _2397 ? _3168 : _3166;
    assign _3161 = _585[2:2];
    assign _3163 = { _3161,
                     _3176 };
    assign _3158 = _585[2:2];
    assign _3160 = { _3158,
                     _3173 };
    assign _3164 = _2669 ? _3163 : _3160;
    assign _3170 = _2421 ? _3169 : _3164;
    assign _3182 = _2368 ? _3181 : _3170;
    assign _3154 = _585[3:3];
    assign _3156 = { _3154,
                     _3176 };
    assign _3151 = _585[3:3];
    assign _3153 = { _3151,
                     _3173 };
    assign _3157 = _3027 ? _3156 : _3153;
    assign _3183 = _2785 ? _3182 : _3157;
    assign _3184 = _3147 ? _3183 : _3150;
    assign _3186 = _63 ? _3149 : _3184;
    assign _1 = _3186;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3150 <= _3149;
        else
            _3150 <= _1;
    end
    assign _3144 = 1'b0;
    assign _3187 = 1'b1;
    assign _3146 = ~ _3145;
    assign _3134 = _585[3:3];
    assign _3133 = _585[0:0];
    assign _3135 = _3133 ^ _3134;
    assign _3136 = _648 & _3135;
    assign _3137 = ~ _3136;
    assign _3129 = _585[3:3];
    assign _3128 = _585[1:1];
    assign _3130 = _3128 ^ _3129;
    assign _3131 = _648 & _3130;
    assign _3132 = ~ _3131;
    assign _3138 = _522 ? _3137 : _3132;
    assign _3139 = ~ _3138;
    assign _3125 = _502 & _518;
    assign _3126 = ~ _3125;
    assign _3127 = _3124 & _3126;
    assign _3140 = _3127 & _3139;
    assign _3022 = _585[3:3];
    assign _3021 = _585[0:0];
    assign _3023 = _3021 ^ _3022;
    assign _3024 = _648 & _3023;
    assign _3025 = ~ _3024;
    assign _3026 = ~ _3025;
    assign _3017 = ~ _518;
    assign _3018 = _502 & _3017;
    assign _3019 = ~ _3018;
    assign _3020 = _3016 & _3019;
    assign _3027 = _3020 & _3026;
    assign _3141 = _3027 | _3140;
    assign _2776 = _585[2:2];
    assign _2775 = _585[0:0];
    assign _2777 = _2775 ^ _2776;
    assign _2778 = _648 & _2777;
    assign _2779 = ~ _2778;
    assign _2771 = _585[2:2];
    assign _2770 = _585[1:1];
    assign _2772 = _2770 ^ _2771;
    assign _2773 = _648 & _2772;
    assign _2774 = ~ _2773;
    assign _2780 = _522 ? _2779 : _2774;
    assign _2781 = ~ _2780;
    assign _2767 = _590 & _588;
    assign _2768 = ~ _2767;
    assign _2769 = _2766 & _2768;
    assign _2782 = _2769 & _2781;
    assign _2664 = _585[2:2];
    assign _2663 = _585[0:0];
    assign _2665 = _2663 ^ _2664;
    assign _2666 = _648 & _2665;
    assign _2667 = ~ _2666;
    assign _2668 = ~ _2667;
    assign _2659 = ~ _588;
    assign _2660 = _590 & _2659;
    assign _2661 = ~ _2660;
    assign _2662 = _2658 & _2661;
    assign _2669 = _2662 & _2668;
    assign _2783 = _2669 | _2782;
    assign _2416 = 2'b11;
    assign _2417 = _2264 == _2416;
    assign _2415 = f_tb_home | f_tb_addr;
    assign _2418 = _2415 & _2417;
    assign _2419 = ~ _2418;
    assign _2413 = ~ _2412;
    assign _2414 = _2408 & _2413;
    assign _2420 = _2414 & _2419;
    assign _2391 = _585[3:3];
    assign _2392 = _2391 ^ f_slot;
    assign _2393 = _648 & _2392;
    assign _2394 = ~ _2393;
    assign _2395 = ~ _2394;
    assign _2388 = 3'b111;
    assign _2389 = f_lane_cmd == _2388;
    assign _2390 = _2010 & _2389;
    assign _2396 = _2390 & _2395;
    assign _2381 = _585[3:3];
    assign _2382 = _2381 ^ f_slot;
    assign _2383 = _648 & _2382;
    assign _2384 = ~ _2383;
    assign _2385 = ~ _2384;
    assign _2378 = 3'b110;
    assign _2379 = f_lane_cmd == _2378;
    assign _2380 = _2010 & _2379;
    assign _2386 = _2380 & _2385;
    assign _2372 = _585[3:3];
    assign _2373 = _2372 ^ f_slot;
    assign _2374 = _648 & _2373;
    assign _2375 = ~ _2374;
    assign _2376 = ~ _2375;
    assign _2370 = f_lane_cmd == _3165;
    assign _2371 = _2010 & _2370;
    assign _2377 = _2371 & _2376;
    assign _2387 = _2377 | _2386;
    assign _2397 = _2387 | _2396;
    assign _2421 = _2397 | _2420;
    assign _2784 = _2421 | _2783;
    assign _2359 = _585[2:2];
    assign _2360 = _2359 ^ f_slot;
    assign _2361 = _648 & _2360;
    assign _2362 = ~ _2361;
    assign _2363 = ~ _2362;
    assign _2357 = f_lane_cmd == _3171;
    assign _2358 = _2010 & _2357;
    assign _2364 = _2358 & _2363;
    assign _2349 = _585[2:2];
    assign _2350 = _2349 ^ f_slot;
    assign _2351 = _648 & _2350;
    assign _2352 = ~ _2351;
    assign _2353 = ~ _2352;
    assign _2347 = f_lane_cmd == _3173;
    assign _2348 = _2010 & _2347;
    assign _2354 = _2348 & _2353;
    assign _2340 = _585[2:2];
    assign _2341 = _2340 ^ f_slot;
    assign _2342 = _648 & _2341;
    assign _2343 = ~ _2342;
    assign _2344 = ~ _2343;
    assign _2338 = f_lane_cmd == _3176;
    assign _2339 = _2010 & _2338;
    assign _2345 = _2339 & _2344;
    assign _2355 = _2345 | _2354;
    assign _2365 = _2355 | _2364;
    assign _2331 = _585[2:2];
    assign _2332 = _2331 ^ f_slot;
    assign _2333 = _648 & _2332;
    assign _2334 = ~ _2333;
    assign _2335 = ~ _2334;
    assign _2325 = _585[3:3];
    assign _2326 = _2325 ^ f_slot;
    assign _2327 = _648 & _2326;
    assign _2328 = ~ _2327;
    assign _2329 = ~ _2328;
    assign _2323 = f_lane_cmd == _3167;
    assign _2324 = _2010 & _2323;
    assign _2330 = _2324 & _2329;
    assign _2336 = _2330 & _2335;
    assign _2366 = _2336 | _2365;
    assign _2318 = 2'b01;
    assign _2319 = _225 == _2318;
    assign _2320 = ~ _2319;
    assign _2316 = ~ _1101;
    assign _2317 = _2315 & _2316;
    assign _2321 = _2317 & _2320;
    assign _2367 = _2321 | _2366;
    assign _2291 = ~ _1093;
    assign _2289 = ~ f_tb_load;
    assign _2272 = f_act_en & _2271;
    assign _2290 = _2272 & _2289;
    assign _2292 = _2290 & _2291;
    assign _2256 = 8'b00000000;
    assign _2254 = ~ _2253;
    assign _2244 = _2194 | _2243;
    assign _2255 = _2244 & _2254;
    assign _2257 = _2255 == _2256;
    assign _2258 = ~ _2257;
    assign _2015 = f_act_en & f_drive;
    assign _2259 = _2015 & _2258;
    assign _2293 = _2259 | _2292;
    assign _2368 = _2293 | _2367;
    assign _2785 = _2368 | _2784;
    assign _3142 = _2785 | _3141;
    assign _3147 = _3142 & _3146;
    assign _3188 = _3147 ? _3187 : _3145;
    assign _3190 = _63 ? _3144 : _3188;
    assign _3 = _3190;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3145 <= _3144;
        else
            _3145 <= _3;
    end
    assign _3197 = f_slot ? _618 : _3196;
    assign _3191 = { _648,
                     _648 };
    assign _3192 = { _3191,
                     _3191 };
    assign _3193 = { _3192,
                     _3191 };
    assign _3198 = _3193 & _3197;
    assign _3202 = f_slot ? _633 : _3201;
    assign _3204 = _3202 == _2318;
    assign _3205 = _648 & _3204;
    assign _3225 = f_slot ? _595 : _3224;
    assign _3221 = f_slot ? _284 : _3220;
    assign _3217 = f_slot ? _282 : _3216;
    assign _3213 = f_slot ? _628 : _3212;
    assign _3226 = { _3213,
                     _3217,
                     _3221,
                     _3225 };
    assign _3227 = _3226[51:51];
    assign _3207 = 2'b10;
    assign _3206 = f_slot ? _633 : _3201;
    assign _3208 = _3206 == _3207;
    assign _3209 = _648 & _3208;
    assign _3228 = _3209 & _3227;
    assign _3229 = _648 & _79;
    assign _3231 = 2'b00;
    assign _3230 = f_slot ? _633 : _3201;
    assign _3232 = _3230 == _3231;
    assign _3233 = ~ _3232;
    assign _3234 = _648 & _3233;
    assign _3242 = ~ _3241;
    assign _3464 = 4'b0001;
    assign _3465 = _3459 + _3464;
    assign _3460 = 4'b1111;
    assign _3461 = _3459 == _3460;
    assign _3462 = ~ _3461;
    assign _3463 = f_tb_lost & _3462;
    assign _3466 = _3463 ? _3465 : _3459;
    assign _3468 = _3302 ? _3149 : _3466;
    assign _11 = _3468;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3459 <= _3149;
        else
            _3459 <= _11;
    end
    assign _3455 = ~ f_tb_acc;
    assign f_tb_lost = _3305 & _3455;
    assign _3473 = ~ f_tb_ok;
    assign _3469 = f_tb_load & _2412;
    assign _3474 = _3469 & _3473;
    assign _3475 = _3474 | f_tb_lost;
    assign _3480 = _3475 ? _3187 : _3478;
    assign _3482 = _3302 ? _3144 : _3480;
    assign _13 = _3482;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3478 <= _3144;
        else
            _3478 <= _13;
    end
    assign _3517 = tr_full ? _3187 : _3515;
    assign _3518 = _3512 ? _3517 : _3515;
    assign _3520 = _3295 ? _3144 : _3518;
    assign _15 = _3520;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3515 <= _3144;
        else
            _3515 <= _15;
    end
    assign _3530 = f_slot ? _3529 : _276;
    assign _3531 = { _3432,
                     _3392 };
    assign _3558 = _3534 ? _3557 : _3537;
    assign _26 = _3558;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3537 <= _2256;
        else
            _3537 <= _26;
    end
    assign _3634 = _3632 ? _3176 : _3605;
    assign _3604 = f_lane0_out ? _3167 : _3173;
    assign _3605 = _3598 ? _3604 : _3601;
    assign _3635 = _2697 ? _3634 : _3605;
    assign _3637 = _2724 ? _3178 : _3635;
    assign _3639 = _3583 ? _3178 : _3637;
    assign _29 = _3639;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3601 <= _3178;
        else
            _3601 <= _29;
    end
    assign _3713 = { _1148,
                     _1156,
                     _1164,
                     _1172,
                     gnd,
                     _3601 };
    assign _3706 = _3704 ? _3176 : _3677;
    assign _3676 = f_lane1_out ? _3167 : _3173;
    assign _3677 = _3670 ? _3676 : _3673;
    assign _3707 = _3055 ? _3706 : _3677;
    assign _3709 = _3082 ? _3178 : _3707;
    assign _3711 = _3655 ? _3178 : _3709;
    assign _30 = _3711;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3673 <= _3178;
        else
            _3673 <= _30;
    end
    assign _3712 = { _1182,
                     _1190,
                     _1208,
                     _1225,
                     gnd,
                     _3673 };
    assign _3714 = { _3712,
                     _3713 };
    assign _3754 = 8'b00000001;
    assign _3755 = _3749 + _3754;
    assign _3750 = 8'b11111111;
    assign _3751 = _3749 == _3750;
    assign _3752 = ~ _3751;
    assign _3743 = ~ g_rx_push_0;
    assign _3740 = _2756 == _3178;
    assign _3741 = ~ _3740;
    assign _3737 = _2423 | _1148;
    assign _3734 = ~ _2737;
    assign _3735 = _3583 & _3734;
    assign _3736 = _3735 & _588;
    assign _3738 = _3736 & _3737;
    assign _3742 = _3738 & _3741;
    assign _3744 = _3742 & _3743;
    assign _3733 = _3729 & _3732;
    assign _3745 = _3733 | _3744;
    assign _3746 = _3745 | _71;
    assign _3753 = _3746 & _3752;
    assign _3756 = _3753 ? _3755 : _3749;
    assign _3758 = _37 ? _2256 : _3756;
    assign _32 = _3758;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3749 <= _2256;
        else
            _3749 <= _32;
    end
    assign _3806 = _3800 + _3754;
    assign _3802 = _3800 == _3750;
    assign _3803 = ~ _3802;
    assign _3794 = ~ g_rx_push;
    assign _3791 = _3114 == _3178;
    assign _3792 = ~ _3791;
    assign _3788 = _2787 | _1182;
    assign _3785 = ~ _3095;
    assign _3786 = _3655 & _3785;
    assign _3787 = _3786 & _518;
    assign _3789 = _3787 & _3788;
    assign _3793 = _3789 & _3792;
    assign _3795 = _3793 & _3794;
    assign _3732 = _522 ? _3731 : _1097;
    assign _3783 = _3780 & _3732;
    assign _3784 = _3782 | _3783;
    assign _3796 = _3784 | _3795;
    assign _3797 = _3796 | _70;
    assign _3804 = _3797 & _3803;
    assign _3807 = _3804 ? _3806 : _3800;
    assign _3809 = _37 ? _2256 : _3807;
    assign _33 = _3809;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3800 <= _2256;
        else
            _3800 <= _33;
    end
    assign _3836 = _3830 + _3754;
    assign _3832 = _3830 == _3750;
    assign _3833 = ~ _3832;
    assign _3826 = _3823 & _1097;
    assign _3827 = _3825 | _3826;
    assign _3834 = _3827 & _3833;
    assign _3837 = _3834 ? _3836 : _3830;
    assign _3839 = _37 ? _2256 : _3837;
    assign _34 = _3839;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3830 <= _2256;
        else
            _3830 <= _34;
    end
    assign _3851 = _3845 + _3754;
    assign _3847 = _3845 == _3750;
    assign _3848 = ~ _3847;
    assign _3849 = _3842 & _3848;
    assign _3852 = _3849 ? _3851 : _3845;
    assign _3854 = _37 ? _2256 : _3852;
    assign _35 = _3854;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3845 <= _2256;
        else
            _3845 <= _35;
    end
    assign _3904 = _3898 + _3754;
    assign _3900 = _3898 == _3750;
    assign _3901 = ~ _3900;
    assign _3895 = f_cov_drop | _3894;
    assign _3902 = _3895 & _3901;
    assign _3905 = _3902 ? _3904 : _3898;
    assign _37 = host_drop_clear;
    assign _3907 = _37 ? _2256 : _3905;
    assign _38 = _3907;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3898 <= _2256;
        else
            _3898 <= _38;
    end
    assign _3908 = { _3898,
                     _3845,
                     _3830,
                     _3800,
                     _3749 };
    assign _4068 = _182 == _2256;
    assign _4069 = ~ _4068;
    assign _4066 = _225 == _2318;
    assign _4070 = _4066 & _4069;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4060 <= _2256;
        else
            _4060 <= _187;
    end
    assign _4051 = _187 & _40;
    assign _4052 = ~ _4051;
    assign _4053 = f_poe & _4052;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4056 <= _2256;
        else
            _4056 <= _4053;
    end
    assign _4038 = ~ _187;
    assign _40 = _4021;
    assign _4039 = _40 & _4038;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4042 <= _2256;
        else
            _4042 <= _4039;
    end
    assign _4057 = _4042 & _4056;
    assign _4061 = _4057 & _4060;
    assign _4063 = _4061 == _2256;
    assign _4064 = ~ _4063;
    assign _4035 = _3167 < f_beat;
    assign _4036 = f_in_fetch & _4035;
    assign _4033 = _633 == _2416;
    assign _4037 = _4033 | _4036;
    assign _4029 = f_rx_used < f_rx_rc;
    assign _4027 = 6'b100000;
    assign _4028 = _4027 < f_rx_used;
    assign _4030 = _4028 | _4029;
    assign _4026 = _4027 < _524;
    assign _4031 = _4026 | _4030;
    assign f_trip_now = { _4031,
                          _4037,
                          _4064,
                          _4070 };
    assign _4072 = trip_r | f_trip_now;
    assign _4074 = _63 ? _3149 : _4072;
    assign _41 = _4074;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            trip_r <= _3149;
        else
            trip_r <= _41;
    end
    assign _4113 = 32'b00000000000000000000000000000000;
    assign _4289 = 32'b00000000010000000000000000000111;
    assign _4287 = _4283[31:31];
    assign _4290 = _4287 ? _4289 : _4113;
    assign _4279 = _4275[31:31];
    assign _4282 = _4279 ? _4289 : _4113;
    assign _4271 = _4267[31:31];
    assign _4274 = _4271 ? _4289 : _4113;
    assign _4263 = _4259[31:31];
    assign _4266 = _4263 ? _4289 : _4113;
    assign _4255 = _4251[31:31];
    assign _4258 = _4255 ? _4289 : _4113;
    assign _4247 = _4243[31:31];
    assign _4250 = _4247 ? _4289 : _4113;
    assign _4239 = _4235[31:31];
    assign _4242 = _4239 ? _4289 : _4113;
    assign _4231 = _4227[31:31];
    assign _4234 = _4231 ? _4289 : _4113;
    assign _4223 = _4219[31:31];
    assign _4226 = _4223 ? _4289 : _4113;
    assign _4215 = _4211[31:31];
    assign _4218 = _4215 ? _4289 : _4113;
    assign _4207 = _4203[31:31];
    assign _4210 = _4207 ? _4289 : _4113;
    assign _4199 = _4195[31:31];
    assign _4202 = _4199 ? _4289 : _4113;
    assign _4191 = _4187[31:31];
    assign _4194 = _4191 ? _4289 : _4113;
    assign _4183 = _4179[31:31];
    assign _4186 = _4183 ? _4289 : _4113;
    assign _4175 = _4171[31:31];
    assign _4178 = _4175 ? _4289 : _4113;
    assign _4167 = _4163[31:31];
    assign _4170 = _4167 ? _4289 : _4113;
    assign _4159 = _4155[31:31];
    assign _4162 = _4159 ? _4289 : _4113;
    assign _4151 = _4147[31:31];
    assign _4154 = _4151 ? _4289 : _4113;
    assign _4143 = _4139[31:31];
    assign _4146 = _4143 ? _4289 : _4113;
    assign _4135 = _4131[31:31];
    assign _4138 = _4135 ? _4289 : _4113;
    assign _4129 = 12'b000000000000;
    assign _4127 = _159[7:0];
    assign _4126 = _159[15:10];
    assign _4124 = { _4081,
                     _4081 };
    assign _4125 = _4123 & _4124;
    assign _4128 = { _4081,
                     _4110,
                     _4120,
                     _4125,
                     _4126,
                     _4127 };
    assign _4130 = { _4128,
                     _4129 };
    assign _4131 = _4114 ^ _4130;
    assign _4132 = _4131[30:0];
    assign _4134 = { _4132,
                     _3144 };
    assign _4139 = _4134 ^ _4138;
    assign _4140 = _4139[30:0];
    assign _4142 = { _4140,
                     _3144 };
    assign _4147 = _4142 ^ _4146;
    assign _4148 = _4147[30:0];
    assign _4150 = { _4148,
                     _3144 };
    assign _4155 = _4150 ^ _4154;
    assign _4156 = _4155[30:0];
    assign _4158 = { _4156,
                     _3144 };
    assign _4163 = _4158 ^ _4162;
    assign _4164 = _4163[30:0];
    assign _4166 = { _4164,
                     _3144 };
    assign _4171 = _4166 ^ _4170;
    assign _4172 = _4171[30:0];
    assign _4174 = { _4172,
                     _3144 };
    assign _4179 = _4174 ^ _4178;
    assign _4180 = _4179[30:0];
    assign _4182 = { _4180,
                     _3144 };
    assign _4187 = _4182 ^ _4186;
    assign _4188 = _4187[30:0];
    assign _4190 = { _4188,
                     _3144 };
    assign _4195 = _4190 ^ _4194;
    assign _4196 = _4195[30:0];
    assign _4198 = { _4196,
                     _3144 };
    assign _4203 = _4198 ^ _4202;
    assign _4204 = _4203[30:0];
    assign _4206 = { _4204,
                     _3144 };
    assign _4211 = _4206 ^ _4210;
    assign _4212 = _4211[30:0];
    assign _4214 = { _4212,
                     _3144 };
    assign _4219 = _4214 ^ _4218;
    assign _4220 = _4219[30:0];
    assign _4222 = { _4220,
                     _3144 };
    assign _4227 = _4222 ^ _4226;
    assign _4228 = _4227[30:0];
    assign _4230 = { _4228,
                     _3144 };
    assign _4235 = _4230 ^ _4234;
    assign _4236 = _4235[30:0];
    assign _4238 = { _4236,
                     _3144 };
    assign _4243 = _4238 ^ _4242;
    assign _4244 = _4243[30:0];
    assign _4246 = { _4244,
                     _3144 };
    assign _4251 = _4246 ^ _4250;
    assign _4252 = _4251[30:0];
    assign _4254 = { _4252,
                     _3144 };
    assign _4259 = _4254 ^ _4258;
    assign _4260 = _4259[30:0];
    assign _4262 = { _4260,
                     _3144 };
    assign _4267 = _4262 ^ _4266;
    assign _4268 = _4267[30:0];
    assign _4270 = { _4268,
                     _3144 };
    assign _4275 = _4270 ^ _4274;
    assign _4276 = _4275[30:0];
    assign _4278 = { _4276,
                     _3144 };
    assign _4283 = _4278 ^ _4282;
    assign _4284 = _4283[30:0];
    assign _4286 = { _4284,
                     _3144 };
    assign _4291 = _4286 ^ _4290;
    assign _4111 = _4081 | _4110;
    assign _4292 = _4111 ? _4291 : _4114;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4077 <= _3144;
        else
            _4077 <= f_start_ok;
    end
    assign _4078 = f_start_ok | _4077;
    assign _4294 = _4078 ? _4113 : _4292;
    assign _43 = _4294;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4114 <= _4113;
        else
            _4114 <= _43;
    end
    assign _3004 = _2974 & _3003;
    assign _3016 = _3004 & _3015;
    assign _2646 = _2616 & _2645;
    assign _2658 = _2646 & _2657;
    assign _4300 = _2658 | _3016;
    assign _4299 = _4298 & f_tx_empty;
    assign _4301 = _4299 | _4300;
    assign _4306 = _4301 ? _3187 : _4304;
    assign _4308 = _63 ? _3144 : _4306;
    assign _45 = _4308;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4304 <= _3144;
        else
            _4304 <= _45;
    end
    assign _4324 = _4298 & _4323;
    assign _4329 = _4324 ? _3187 : _4327;
    assign _4331 = _63 ? _3144 : _4329;
    assign _47 = _4331;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4327 <= _3144;
        else
            _4327 <= _47;
    end
    assign _4332 = { _3418,
                     _3378 };
    assign _4411 = _4407 ? _4399 : _4410;
    assign _4413 = _63 ? _3178 : _4411;
    assign _52 = _4413;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4410 <= _3178;
        else
            _4410 <= _52;
    end
    assign _4406 = ~ _4405;
    assign _4396 = _4340 ? _3176 : _3173;
    assign _4393 = _4363 ? _3171 : _3167;
    assign _4397 = _4358 ? _4396 : _4393;
    assign _4389 = _4375 ? _3165 : _2378;
    assign _4390 = _4377 ? _4389 : _2388;
    assign _4398 = _4371 ? _4397 : _4390;
    assign _4376 = _346 & _522;
    assign _4372 = _592 | _91;
    assign _4373 = _4372 | _57;
    assign _4374 = _4373 | _331;
    assign _4375 = f_sweeping & _4374;
    assign _4377 = _4375 | _4376;
    assign _4383 = _4377 | _4382;
    assign _4365 = _203 & _201;
    assign _4366 = ~ _4365;
    assign _4364 = f_image_valid & _3285;
    assign _4367 = _4364 & _4366;
    assign _4368 = ~ _4367;
    assign _4369 = _639 & _4368;
    assign _4361 = _55[1:1];
    assign _4362 = _4361 & _3418;
    assign _55 = host_lane_we;
    assign _4359 = _55[0:0];
    assign _4360 = _4359 & _3378;
    assign _4363 = _4360 | _4362;
    assign _4370 = _4363 | _4369;
    assign _4352 = _91 | _57;
    assign _4356 = _4352 & f_tw_v;
    assign _4348 = f_s1_v | f_s2_v;
    assign _4349 = _4348 | f_wt_v;
    assign _4344 = _91 & _3241;
    assign _4350 = _4344 & _4349;
    assign _4342 = ~ _3241;
    assign _57 = host_cov_re;
    assign _4341 = _91 | _57;
    assign _4343 = _4341 & _4342;
    assign _4351 = _4343 | _4350;
    assign _4357 = _4351 | _4356;
    assign _4339 = ~ _3241;
    assign _59 = host_two_we;
    assign _61 = host_tbl_we;
    assign _4333 = _592 | _456;
    assign _4334 = _4333 | _454;
    assign _4335 = _4334 | _452;
    assign _4336 = _4335 | _450;
    assign _4337 = _4336 | _61;
    assign _4338 = _4337 | _59;
    assign _4340 = _4338 & _4339;
    assign _4358 = _4340 | _4357;
    assign _4371 = _4358 | _4370;
    assign _4384 = _4371 | _4383;
    assign _4399 = _4384 ? _4398 : _3178;
    assign _4401 = _4399 == _3178;
    assign _4402 = ~ _4401;
    assign _4407 = _4402 & _4406;
    assign _4415 = _4407 ? _3187 : _4405;
    assign _63 = host_err_clear;
    assign _4417 = _63 ? _3144 : _4415;
    assign _64 = _4417;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4405 <= _3144;
        else
            _4405 <= _64;
    end
    assign _4425 = _3295 ? _3144 : _4423;
    assign _3893 = ~ _113;
    assign _3892 = _3498 & tr_full;
    assign _3894 = _3892 & _3893;
    assign _3890 = ~ _3889;
    assign f_cov_drop = _3883 & _3890;
    assign _4418 = f_cov_drop | _3894;
    assign _4423 = _4418 ? _3187 : _4421;
    assign _4426 = f_start_ok ? _4425 : _4423;
    assign _66 = _4426;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4421 <= _3144;
        else
            _4421 <= _66;
    end
    assign _4433 = _3295 ? _3144 : _4431;
    assign _3842 = _390 & _3841;
    assign _4431 = _3842 ? _3187 : _4429;
    assign _4434 = f_start_ok ? _4433 : _4431;
    assign _68 = _4434;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4429 <= _3144;
        else
            _4429 <= _68;
    end
    assign _4473 = _3295 ? _3144 : _4471;
    assign _4447 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _4447;
    assign _70 = f_pkt_drop1;
    assign _4458 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _4458;
    assign _71 = f_pkt_drop0;
    assign _4465 = _71 | _70;
    assign _4463 = _523 & _3731;
    assign _3824 = ~ _3823;
    assign _3817 = f_eng_wait & f_eng_push;
    assign _3825 = _3817 & _3824;
    assign _3781 = ~ _3780;
    assign _3777 = _3761 & _3776;
    assign _3782 = _3777 & _3781;
    assign _4460 = _3782 | _3825;
    assign _72 = _4460;
    assign _4461 = f_rx_push & _1097;
    assign _4462 = _4461 | _72;
    assign _4464 = _4462 | _4463;
    assign _4466 = _4464 | _4465;
    assign _4471 = _4466 ? _3187 : _4469;
    assign _4474 = f_start_ok ? _4473 : _4471;
    assign _73 = _4474;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4469 <= _3144;
        else
            _4469 <= _73;
    end
    assign _4485 = _3295 ? _3144 : _4483;
    assign _4475 = f_rec[52:52];
    assign _4476 = f_entry_now & _4475;
    assign _4481 = _4476 ? _3187 : _4479;
    assign _77 = host_irq_ack;
    assign _4483 = _77 ? _3144 : _4481;
    assign _4486 = f_start_ok ? _4485 : _4483;
    assign _78 = _4486;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4479 <= _3144;
        else
            _4479 <= _78;
    end
    assign _4527 = _648 & _79;
    assign _4508 = ~ f_slot;
    assign _4496 = f_policy == _2416;
    assign _4498 = _4496 ? _3187 : _80;
    assign _4494 = f_policy == _3231;
    assign _4500 = _4494 ? _3187 : _4498;
    assign _4501 = f_viol_now ? _4500 : _80;
    assign _4502 = _2010 ? _80 : _4501;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4489 <= _3144;
        else
            if (f_slot)
                _4489 <= _81;
    end
    assign _79 = _4489;
    assign _4490 = f_slot ? _79 : _82;
    assign _80 = _4490;
    assign _4492 = _633 == _3207;
    assign _4503 = _4492 ? _4502 : _80;
    assign _4505 = f_start_ok ? _3144 : _4503;
    assign _81 = _4505;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4509 <= _3144;
        else
            if (_4508)
                _4509 <= _81;
    end
    assign _82 = _4509;
    assign _4524 = ~ _4523;
    assign _84 = host_tx_wm;
    assign _4517 = { gnd,
                     _84 };
    assign _4518 = _4517 < _524;
    assign _4519 = ~ _4518;
    assign _86 = host_tx_wm_en;
    assign _4520 = _86 & _4519;
    assign _4512 = 5'b00001;
    assign _4510 = 5'b00000;
    assign _88 = host_rx_wm;
    assign _4511 = _88 == _4510;
    assign _4513 = _4511 ? _4512 : _88;
    assign _4514 = { gnd,
                     _4513 };
    assign _4515 = f_rx_rc < _4514;
    assign _4516 = ~ _4515;
    assign _4521 = _4516 | _4520;
    assign _4525 = _4521 | _4524;
    assign _4526 = _4525 | _82;
    assign _4528 = _4526 | _4527;
    assign _4529 = _4528 | _4479;
    assign _4693 = ~ f_tw_v;
    assign _4691 = ~ f_host_cov_we;
    assign _4690 = ~ f_s2_v;
    assign _4692 = _4690 & _4691;
    assign _4694 = _4692 & _4693;
    assign _4682 = ~ f_sweeping;
    assign _4680 = ~ f_tw_v;
    assign _4678 = ~ f_wt_v;
    assign _4676 = ~ f_s1_v;
    assign _4674 = ~ f_s2_v;
    assign _91 = host_cov_we;
    assign _4673 = _91 & _3241;
    assign _4675 = _4673 & _4674;
    assign _4677 = _4675 & _4676;
    assign _4679 = _4677 & _4678;
    assign _4681 = _4679 & _4680;
    assign f_host_cov_we = _4681 & _4682;
    assign _4684 = f_s2_v | f_host_cov_we;
    assign _4685 = _4684 | f_tw_v;
    assign _4531 = 24'b000000000000000000000000;
    assign _4534 = f_tr_first ? _4531 : f_tr_gap;
    assign _4535 = _3512 ? _4534 : _4532;
    assign _92 = _4535;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4532 <= _4531;
        else
            _4532 <= _92;
    end
    assign _4671 = { _4532,
                     _688 };
    assign _4665 = _122[11:0];
    assign _4662 = _4655 < _4652;
    assign _4663 = f_s2_two & _4662;
    assign _4664 = _4663 ? _4652 : _4655;
    assign _4666 = _4664 < _4665;
    assign _4667 = _4666 ? _4665 : _4664;
    assign _4668 = _4648 ? _4664 : _4667;
    assign _4577 = 12'b111111111111;
    assign _4574 = _4572[11:0];
    assign _4571 = 13'b0000000000000;
    assign _4568 = 10'b0000000000;
    assign _4569 = { _4568,
                     _4565 };
    assign _4570 = _4561 - _4569;
    assign _4540 = f_wt_d[2:0];
    assign _4541 = _3887 ? _4540 : _4536;
    assign _93 = _4541;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4565 <= _3178;
        else
            _4565 <= _93;
    end
    assign _4566 = { _4568,
                     _4565 };
    assign _4549 = f_wt_d[16:4];
    assign _4547 = 13'b1111111111111;
    assign _4546 = _4544[12:0];
    assign _4542 = 16'b0001111111111111;
    assign _4545 = _4542 < _4544;
    assign _4548 = _4545 ? _4547 : _4546;
    assign _4550 = _3887 ? _4549 : _4548;
    assign _94 = _4550;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4561 <= _4571;
        else
            _4561 <= _94;
    end
    assign _4567 = _4561 < _4566;
    assign _4572 = _4567 ? _4571 : _4570;
    assign _4558 = 13'b0111111111111;
    assign _4573 = _4558 < _4572;
    assign _4576 = _4573 ? _4577 : _4574;
    assign _4553 = f_wt_d[3:3];
    assign _4551 = 16'b1111111111111111;
    assign _4552 = _4544 == _4551;
    assign _4554 = _3887 ? _4553 : _4552;
    assign _95 = _4554;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4557 <= _3144;
        else
            _4557 <= _95;
    end
    assign _4578 = _4557 ? _4577 : _4576;
    assign _96 = _4578;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4655 <= _4129;
        else
            _4655 <= _96;
    end
    assign _4581 = _4544[11:0];
    assign _4579 = 16'b0000111111111111;
    assign _4580 = _4579 < _4544;
    assign _4583 = _4580 ? _4577 : _4581;
    assign _97 = _4583;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4652 <= _4129;
        else
            _4652 <= _97;
    end
    assign _4656 = _4652 < _4655;
    assign _4657 = f_s2_two & _4656;
    assign _4658 = _4657 ? _4652 : _4655;
    assign _4649 = _122[23:12];
    assign _4659 = _4649 < _4658;
    assign _4660 = _4659 ? _4649 : _4658;
    assign _4648 = _4632 == _2256;
    assign _4661 = _4648 ? _4658 : _4660;
    assign _4644 = _4642[7:0];
    assign _98 = _3876;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_s2_two <= _3144;
        else
            f_s2_two <= _98;
    end
    assign _4640 = f_s2_two ? _3207 : _2318;
    assign _4634 = 7'b0000000;
    assign _4641 = { _4634,
                     _4640 };
    assign _4632 = _122[31:24];
    assign _4633 = { gnd,
                     _4632 };
    assign _4642 = _4633 + _4641;
    assign _4643 = _4642[8:8];
    assign _4646 = _4643 ? _3750 : _4644;
    assign _4669 = { _4646,
                     _4661,
                     _4668 };
    assign _100 = host_cov_wdata;
    assign _4670 = f_s2_v ? _4669 : _100;
    assign _4672 = f_tw_v ? _4671 : _4670;
    always @(posedge _643) begin
        if (_4685)
            _4686[_4631] <= _4672;
    end
    assign _101 = _3523;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4630 <= _2256;
        else
            _4630 <= _101;
    end
    assign _102 = f_s1_addr;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_s2_addr <= _2256;
        else
            f_s2_addr <= _102;
    end
    assign _104 = host_cov_addr;
    assign _4623 = f_s1_v ? f_s1_addr : _104;
    assign _4599 = ~ f_s1_v;
    assign _4595 = ~ _3887;
    assign _4596 = f_wt_v & _4595;
    assign _3885 = ~ f_wt_v;
    assign _3888 = _3885 | _3887;
    assign _106 = host_cov_wait;
    assign _3882 = f_s1_v | f_wt_v;
    assign _4538 = 25'b0000000000000000000000000;
    always @* begin
        case (f_winner)
        0:
            _4536 = f_adjage0;
        1:
            _4536 = f_adjage1;
        2:
            _4536 = f_adjage2;
        default:
            _4536 = f_adjage3;
        endcase
    end
    assign _4590 = _4544 == _4551;
    assign _4586 = _4544[12:0];
    always @* begin
        case (f_winner)
        0:
            _4543 = _706;
        1:
            _4543 = _1384;
        2:
            _4543 = _1598;
        default:
            _4543 = _1812;
        endcase
    end
    always @* begin
        case (_4543)
        0:
            _4544 = f_clk0;
        1:
            _4544 = _603;
        2:
            _4544 = _280;
        default:
            _4544 = _280;
        endcase
    end
    assign _4585 = _4542 < _4544;
    assign _4588 = _4585 ? _4547 : _4586;
    assign _4591 = { f_cov_addr,
                     _4588,
                     _4590,
                     _4536 };
    assign _4592 = _3889 ? _4591 : f_wt_d;
    assign _107 = _4592;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_wt_d <= _4538;
        else
            f_wt_d <= _107;
    end
    assign _4593 = f_wt_d[24:17];
    assign _3886 = ~ f_s1_v;
    assign _3887 = f_wt_v & _3886;
    assign _4594 = _3887 ? _4593 : f_cov_addr;
    assign _108 = _4594;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_s1_addr <= _2256;
        else
            f_s1_addr <= _108;
    end
    assign _3870 = f_winner[0:0];
    assign _3862 = f_winner[1:1];
    assign _3869 = _3862 ? _3868 : _3866;
    assign f_cov_addr = { _3869,
                          _3870 };
    assign _3875 = f_cov_addr == f_s1_addr;
    assign _3861 = f_cov_fire & f_s1_v;
    assign _3876 = _3861 & _3875;
    assign _3877 = ~ _3876;
    assign _3878 = f_cov_fire & _3877;
    assign _3883 = _3878 & _3882;
    assign _3884 = _3883 & _106;
    assign _3889 = _3884 & _3888;
    assign _4597 = _3889 | _4596;
    assign _109 = _4597;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_wt_v <= _3144;
        else
            f_wt_v <= _109;
    end
    assign _3856 = ~ f_tr_on;
    assign _3855 = _2010 & _201;
    assign f_cov_fire = _3855 & _3856;
    assign _4598 = f_cov_fire | f_wt_v;
    assign _4600 = _4598 & _4599;
    assign _110 = _4600;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_s1_v <= _3144;
        else
            f_s1_v <= _110;
    end
    assign _111 = f_s1_v;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_s2_v <= _3144;
        else
            f_s2_v <= _111;
    end
    assign _4627 = f_s2_v ? f_s2_addr : _4623;
    assign _113 = host_trace_wrap;
    assign _4602 = _3523 + _3754;
    assign _4603 = _3512 ? _4602 : _3523;
    assign _4605 = _3295 ? _2256 : _4603;
    assign _114 = _4605;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3523 <= _2256;
        else
            _3523 <= _114;
    end
    assign _4607 = _3523 == _3750;
    assign _4609 = _4607 ? _3187 : tr_full;
    assign _4610 = _3512 ? _4609 : tr_full;
    assign _4612 = _3295 ? _3144 : _4610;
    assign _115 = _4612;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            tr_full <= _3144;
        else
            tr_full <= _115;
    end
    assign _3510 = ~ tr_full;
    assign _3511 = _3510 | _113;
    assign _3503 = 24'b111111111111111111111111;
    assign _4615 = 24'b000000000000000000000001;
    assign _4614 = f_tr_gap + _4615;
    assign _4616 = _3506 ? _4615 : _4614;
    assign _4617 = _3487 ? _4616 : f_tr_gap;
    assign _116 = _4617;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tr_gap <= _4531;
        else
            f_tr_gap <= _116;
    end
    assign _3504 = f_tr_gap == _3503;
    assign _118 = host_trace_mask;
    assign _3493 = f_pins_s ^ _688;
    assign _3494 = _3493 & _118;
    assign _3496 = _3494 == _2256;
    assign _3497 = ~ _3496;
    assign _3491 = ~ f_tr_first;
    assign _3492 = _3487 & _3491;
    assign _3498 = _3492 & _3497;
    assign _4619 = _3487 ? _3144 : f_tr_first;
    assign _4621 = _3295 ? _3187 : _4619;
    assign _119 = _4621;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tr_first <= _3144;
        else
            f_tr_first <= _119;
    end
    assign _3499 = f_tr_first | _3498;
    assign _3505 = _3499 | _3504;
    assign _3486 = ~ _3241;
    assign _4622 = _3295 ? _203 : f_tr_on;
    assign _120 = _4622;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tr_on <= _3144;
        else
            f_tr_on <= _120;
    end
    assign _3487 = f_tr_on & _3486;
    assign _3506 = _3487 & _3505;
    assign _3512 = _3506 & _3511;
    assign _121 = _3512;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tw_v <= _3144;
        else
            f_tw_v <= _121;
    end
    assign _4631 = f_tw_v ? _4630 : _4627;
    assign _4687 = _4686[_4631];
    always @(posedge _643) begin
        if (_4694)
            _4695 <= _4687;
    end
    assign _122 = _4695;
    assign _4696 = ~ f_sweeping;
    assign _4697 = _3241 & _4696;
    assign _4699 = _4697 ? _122 : _4113;
    assign _5354 = _4704 == _2416;
    assign _5355 = _4701 & _5354;
    assign _5352 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5356 <= _5352;
        else
            if (_5355)
                _5356 <= _159;
    end
    assign _5348 = _4704 == _3207;
    assign _5349 = _4701 & _5348;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5350 <= _5352;
        else
            if (_5349)
                _5350 <= _159;
    end
    assign _5342 = _4704 == _2318;
    assign _5343 = _4701 & _5342;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5344 <= _5352;
        else
            if (_5343)
                _5344 <= _159;
    end
    assign _4706 = _4704 + _2318;
    assign _4707 = _4701 ? _4706 : _4704;
    assign _125 = _4707;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4704 <= _3231;
        else
            _4704 <= _125;
    end
    assign _5336 = _4704 == _3231;
    assign _5337 = _4701 & _5336;
    assign _5310 = _5307[30:0];
    assign _5306 = _5193 - _5301;
    assign _4715 = 28'b0000000000000000000000000000;
    assign _4717 = 28'b0000000000000000000000000001;
    assign _4718 = ts_hi_m1_n - _4717;
    assign _4711 = ts_reg[3:0];
    assign _4713 = _4711 == _3460;
    assign _4719 = _4713 ? _4718 : ts_hi_m1_n;
    assign _126 = _4719;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            ts_hi_m1_n <= _4715;
        else
            ts_hi_m1_n <= _126;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _5303 = ts_reg[31:4];
    assign _5300 = { _5298,
                     gnd };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4749 <= _3178;
        else
            _4749 <= _4746;
    end
    assign _4741 = _4733 ? _4735 : _128;
    assign _4742 = _4728 ? _3176 : _4741;
    assign _4735 = _128 + _3176;
    assign _4731 = _128 == _2388;
    assign _4732 = ~ _4731;
    assign _4729 = _212[0:0];
    assign _4733 = _4729 & _4732;
    assign _4736 = _4733 ? _4735 : _128;
    assign _4726 = _212[0:0];
    assign _4727 = ~ _4726;
    assign _4724 = f_changed[0:0];
    assign _4723 = f_chg_now[0:0];
    assign _4725 = _4723 & _4724;
    assign _4728 = _4725 & _4727;
    assign _4738 = _4728 ? _3176 : _4736;
    assign _4739 = f_late ? _4738 : _128;
    assign _4722 = _633 == _3207;
    assign _4740 = _4722 ? _4739 : _128;
    assign _4721 = _633 == _2318;
    assign _4743 = _4721 ? _4742 : _4740;
    assign _127 = _4743;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4746 <= _3178;
        else
            _4746 <= _127;
    end
    assign _4750 = _648 ? _4749 : _4746;
    assign _128 = _4750;
    assign _5291 = _212[0:0];
    assign _5293 = _5291 ? _128 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4779 <= _3178;
        else
            _4779 <= _4776;
    end
    assign _4771 = _4763 ? _4765 : _130;
    assign _4772 = _4758 ? _3176 : _4771;
    assign _4765 = _130 + _3176;
    assign _4761 = _130 == _2388;
    assign _4762 = ~ _4761;
    assign _4759 = _212[1:1];
    assign _4763 = _4759 & _4762;
    assign _4766 = _4763 ? _4765 : _130;
    assign _4756 = _212[1:1];
    assign _4757 = ~ _4756;
    assign _4754 = f_changed[1:1];
    assign _4753 = f_chg_now[1:1];
    assign _4755 = _4753 & _4754;
    assign _4758 = _4755 & _4757;
    assign _4768 = _4758 ? _3176 : _4766;
    assign _4769 = f_late ? _4768 : _130;
    assign _4752 = _633 == _3207;
    assign _4770 = _4752 ? _4769 : _130;
    assign _4751 = _633 == _2318;
    assign _4773 = _4751 ? _4772 : _4770;
    assign _129 = _4773;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4776 <= _3178;
        else
            _4776 <= _129;
    end
    assign _4780 = _648 ? _4779 : _4776;
    assign _130 = _4780;
    assign _5288 = _212[1:1];
    assign _5290 = _5288 ? _130 : _3178;
    assign _5294 = _5250 ? _5293 : _5290;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4809 <= _3178;
        else
            _4809 <= _4806;
    end
    assign _4801 = _4793 ? _4795 : _132;
    assign _4802 = _4788 ? _3176 : _4801;
    assign _4795 = _132 + _3176;
    assign _4791 = _132 == _2388;
    assign _4792 = ~ _4791;
    assign _4789 = _212[2:2];
    assign _4793 = _4789 & _4792;
    assign _4796 = _4793 ? _4795 : _132;
    assign _4786 = _212[2:2];
    assign _4787 = ~ _4786;
    assign _4784 = f_changed[2:2];
    assign _4783 = f_chg_now[2:2];
    assign _4785 = _4783 & _4784;
    assign _4788 = _4785 & _4787;
    assign _4798 = _4788 ? _3176 : _4796;
    assign _4799 = f_late ? _4798 : _132;
    assign _4782 = _633 == _3207;
    assign _4800 = _4782 ? _4799 : _132;
    assign _4781 = _633 == _2318;
    assign _4803 = _4781 ? _4802 : _4800;
    assign _131 = _4803;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4806 <= _3178;
        else
            _4806 <= _131;
    end
    assign _4810 = _648 ? _4809 : _4806;
    assign _132 = _4810;
    assign _5284 = _212[2:2];
    assign _5286 = _5284 ? _132 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4839 <= _3178;
        else
            _4839 <= _4836;
    end
    assign _4831 = _4823 ? _4825 : _134;
    assign _4832 = _4818 ? _3176 : _4831;
    assign _4825 = _134 + _3176;
    assign _4821 = _134 == _2388;
    assign _4822 = ~ _4821;
    assign _4819 = _212[3:3];
    assign _4823 = _4819 & _4822;
    assign _4826 = _4823 ? _4825 : _134;
    assign _4816 = _212[3:3];
    assign _4817 = ~ _4816;
    assign _4814 = f_changed[3:3];
    assign _4813 = f_chg_now[3:3];
    assign _4815 = _4813 & _4814;
    assign _4818 = _4815 & _4817;
    assign _4828 = _4818 ? _3176 : _4826;
    assign _4829 = f_late ? _4828 : _134;
    assign _4812 = _633 == _3207;
    assign _4830 = _4812 ? _4829 : _134;
    assign _4811 = _633 == _2318;
    assign _4833 = _4811 ? _4832 : _4830;
    assign _133 = _4833;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4836 <= _3178;
        else
            _4836 <= _133;
    end
    assign _4840 = _648 ? _4839 : _4836;
    assign _134 = _4840;
    assign _5281 = _212[3:3];
    assign _5283 = _5281 ? _134 : _3178;
    assign _5287 = _5253 ? _5286 : _5283;
    assign _5295 = _5252 ? _5294 : _5287;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4869 <= _3178;
        else
            _4869 <= _4866;
    end
    assign _4861 = _4853 ? _4855 : _136;
    assign _4862 = _4848 ? _3176 : _4861;
    assign _4855 = _136 + _3176;
    assign _4851 = _136 == _2388;
    assign _4852 = ~ _4851;
    assign _4849 = _212[4:4];
    assign _4853 = _4849 & _4852;
    assign _4856 = _4853 ? _4855 : _136;
    assign _4846 = _212[4:4];
    assign _4847 = ~ _4846;
    assign _4844 = f_changed[4:4];
    assign _4843 = f_chg_now[4:4];
    assign _4845 = _4843 & _4844;
    assign _4848 = _4845 & _4847;
    assign _4858 = _4848 ? _3176 : _4856;
    assign _4859 = f_late ? _4858 : _136;
    assign _4842 = _633 == _3207;
    assign _4860 = _4842 ? _4859 : _136;
    assign _4841 = _633 == _2318;
    assign _4863 = _4841 ? _4862 : _4860;
    assign _135 = _4863;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4866 <= _3178;
        else
            _4866 <= _135;
    end
    assign _4870 = _648 ? _4869 : _4866;
    assign _136 = _4870;
    assign _5276 = _212[4:4];
    assign _5278 = _5276 ? _136 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4899 <= _3178;
        else
            _4899 <= _4896;
    end
    assign _4891 = _4883 ? _4885 : _138;
    assign _4892 = _4878 ? _3176 : _4891;
    assign _4885 = _138 + _3176;
    assign _4881 = _138 == _2388;
    assign _4882 = ~ _4881;
    assign _4879 = _212[5:5];
    assign _4883 = _4879 & _4882;
    assign _4886 = _4883 ? _4885 : _138;
    assign _4876 = _212[5:5];
    assign _4877 = ~ _4876;
    assign _4874 = f_changed[5:5];
    assign _4873 = f_chg_now[5:5];
    assign _4875 = _4873 & _4874;
    assign _4878 = _4875 & _4877;
    assign _4888 = _4878 ? _3176 : _4886;
    assign _4889 = f_late ? _4888 : _138;
    assign _4872 = _633 == _3207;
    assign _4890 = _4872 ? _4889 : _138;
    assign _4871 = _633 == _2318;
    assign _4893 = _4871 ? _4892 : _4890;
    assign _137 = _4893;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4896 <= _3178;
        else
            _4896 <= _137;
    end
    assign _4900 = _648 ? _4899 : _4896;
    assign _138 = _4900;
    assign _5273 = _212[5:5];
    assign _5275 = _5273 ? _138 : _3178;
    assign _5279 = _5257 ? _5278 : _5275;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4929 <= _3178;
        else
            _4929 <= _4926;
    end
    assign _4921 = _4913 ? _4915 : _140;
    assign _4922 = _4908 ? _3176 : _4921;
    assign _4915 = _140 + _3176;
    assign _4911 = _140 == _2388;
    assign _4912 = ~ _4911;
    assign _4909 = _212[6:6];
    assign _4913 = _4909 & _4912;
    assign _4916 = _4913 ? _4915 : _140;
    assign _4906 = _212[6:6];
    assign _4907 = ~ _4906;
    assign _4904 = f_changed[6:6];
    assign _4903 = f_chg_now[6:6];
    assign _4905 = _4903 & _4904;
    assign _4908 = _4905 & _4907;
    assign _4918 = _4908 ? _3176 : _4916;
    assign _4919 = f_late ? _4918 : _140;
    assign _4902 = _633 == _3207;
    assign _4920 = _4902 ? _4919 : _140;
    assign _4901 = _633 == _2318;
    assign _4923 = _4901 ? _4922 : _4920;
    assign _139 = _4923;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4926 <= _3178;
        else
            _4926 <= _139;
    end
    assign _4930 = _648 ? _4929 : _4926;
    assign _140 = _4930;
    assign _5269 = _212[6:6];
    assign _5271 = _5269 ? _140 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4959 <= _3178;
        else
            _4959 <= _4956;
    end
    assign _4951 = _4943 ? _4945 : _142;
    assign _4952 = _4938 ? _3176 : _4951;
    assign _4945 = _142 + _3176;
    assign _4941 = _142 == _2388;
    assign _4942 = ~ _4941;
    assign _4939 = _212[7:7];
    assign _4943 = _4939 & _4942;
    assign _4946 = _4943 ? _4945 : _142;
    assign _4936 = _212[7:7];
    assign _4937 = ~ _4936;
    assign _4934 = f_changed[7:7];
    assign _4933 = f_chg_now[7:7];
    assign _4935 = _4933 & _4934;
    assign _4938 = _4935 & _4937;
    assign _4948 = _4938 ? _3176 : _4946;
    assign _4949 = f_late ? _4948 : _142;
    assign _4932 = _633 == _3207;
    assign _4950 = _4932 ? _4949 : _142;
    assign _4931 = _633 == _2318;
    assign _4953 = _4931 ? _4952 : _4950;
    assign _141 = _4953;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4956 <= _3178;
        else
            _4956 <= _141;
    end
    assign _4960 = _648 ? _4959 : _4956;
    assign _142 = _4960;
    assign _5266 = _212[7:7];
    assign _5268 = _5266 ? _142 : _3178;
    assign _5272 = _5260 ? _5271 : _5268;
    assign _5280 = _5259 ? _5279 : _5272;
    assign _5296 = _5256 ? _5295 : _5280;
    assign _5261 = _1340[7:7];
    assign _5260 = _1340[6:6];
    assign _5262 = _5260 | _5261;
    assign _5258 = _1340[5:5];
    assign _5257 = _1340[4:4];
    assign _5259 = _5257 | _5258;
    assign _5263 = _5259 | _5262;
    assign _5254 = _1340[3:3];
    assign _5253 = _1340[2:2];
    assign _5255 = _5253 | _5254;
    assign _5251 = _1340[1:1];
    assign _5250 = _1340[0:0];
    assign _5252 = _5250 | _5251;
    assign _5256 = _5252 | _5255;
    assign _5264 = _5256 | _5263;
    assign _5297 = _5264 ? _5296 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4988 <= _3178;
        else
            _4988 <= _4985;
    end
    assign _4980 = _4972 ? _4974 : _144;
    assign _4981 = _4967 ? _3176 : _4980;
    assign _4974 = _144 + _3176;
    assign _4970 = _144 == _2388;
    assign _4971 = ~ _4970;
    assign _4968 = f_changed[0:0];
    assign _4972 = _4968 & _4971;
    assign _4975 = _4972 ? _4974 : _144;
    assign _4965 = f_changed[0:0];
    assign _4966 = ~ _4965;
    assign _4964 = f_chg_now[0:0];
    assign _4967 = _4964 & _4966;
    assign _4977 = _4967 ? _3176 : _4975;
    assign _4978 = f_late ? _4977 : _3178;
    assign _4962 = _633 == _3207;
    assign _4979 = _4962 ? _4978 : _144;
    assign _4961 = _633 == _2318;
    assign _4982 = _4961 ? _4981 : _4979;
    assign _143 = _4982;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4985 <= _3178;
        else
            _4985 <= _143;
    end
    assign _4989 = _648 ? _4988 : _4985;
    assign _144 = _4989;
    assign _5239 = f_watch[0:0];
    assign _5238 = f_changed[0:0];
    assign _5240 = _5238 & _5239;
    assign _5242 = _5240 ? _144 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5017 <= _3178;
        else
            _5017 <= _5014;
    end
    assign _5009 = _5001 ? _5003 : _146;
    assign _5010 = _4996 ? _3176 : _5009;
    assign _5003 = _146 + _3176;
    assign _4999 = _146 == _2388;
    assign _5000 = ~ _4999;
    assign _4997 = f_changed[1:1];
    assign _5001 = _4997 & _5000;
    assign _5004 = _5001 ? _5003 : _146;
    assign _4994 = f_changed[1:1];
    assign _4995 = ~ _4994;
    assign _4993 = f_chg_now[1:1];
    assign _4996 = _4993 & _4995;
    assign _5006 = _4996 ? _3176 : _5004;
    assign _5007 = f_late ? _5006 : _3178;
    assign _4991 = _633 == _3207;
    assign _5008 = _4991 ? _5007 : _146;
    assign _4990 = _633 == _2318;
    assign _5011 = _4990 ? _5010 : _5008;
    assign _145 = _5011;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5014 <= _3178;
        else
            _5014 <= _145;
    end
    assign _5018 = _648 ? _5017 : _5014;
    assign _146 = _5018;
    assign _5234 = f_watch[1:1];
    assign _5233 = f_changed[1:1];
    assign _5235 = _5233 & _5234;
    assign _5237 = _5235 ? _146 : _3178;
    assign _5243 = _5237 < _5242;
    assign _5244 = _5243 ? _5242 : _5237;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5046 <= _3178;
        else
            _5046 <= _5043;
    end
    assign _5038 = _5030 ? _5032 : _148;
    assign _5039 = _5025 ? _3176 : _5038;
    assign _5032 = _148 + _3176;
    assign _5028 = _148 == _2388;
    assign _5029 = ~ _5028;
    assign _5026 = f_changed[2:2];
    assign _5030 = _5026 & _5029;
    assign _5033 = _5030 ? _5032 : _148;
    assign _5023 = f_changed[2:2];
    assign _5024 = ~ _5023;
    assign _5022 = f_chg_now[2:2];
    assign _5025 = _5022 & _5024;
    assign _5035 = _5025 ? _3176 : _5033;
    assign _5036 = f_late ? _5035 : _3178;
    assign _5020 = _633 == _3207;
    assign _5037 = _5020 ? _5036 : _148;
    assign _5019 = _633 == _2318;
    assign _5040 = _5019 ? _5039 : _5037;
    assign _147 = _5040;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5043 <= _3178;
        else
            _5043 <= _147;
    end
    assign _5047 = _648 ? _5046 : _5043;
    assign _148 = _5047;
    assign _5227 = f_watch[2:2];
    assign _5226 = f_changed[2:2];
    assign _5228 = _5226 & _5227;
    assign _5230 = _5228 ? _148 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5075 <= _3178;
        else
            _5075 <= _5072;
    end
    assign _5067 = _5059 ? _5061 : _150;
    assign _5068 = _5054 ? _3176 : _5067;
    assign _5061 = _150 + _3176;
    assign _5057 = _150 == _2388;
    assign _5058 = ~ _5057;
    assign _5055 = f_changed[3:3];
    assign _5059 = _5055 & _5058;
    assign _5062 = _5059 ? _5061 : _150;
    assign _5052 = f_changed[3:3];
    assign _5053 = ~ _5052;
    assign _5051 = f_chg_now[3:3];
    assign _5054 = _5051 & _5053;
    assign _5064 = _5054 ? _3176 : _5062;
    assign _5065 = f_late ? _5064 : _3178;
    assign _5049 = _633 == _3207;
    assign _5066 = _5049 ? _5065 : _150;
    assign _5048 = _633 == _2318;
    assign _5069 = _5048 ? _5068 : _5066;
    assign _149 = _5069;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5072 <= _3178;
        else
            _5072 <= _149;
    end
    assign _5076 = _648 ? _5075 : _5072;
    assign _150 = _5076;
    assign _5222 = f_watch[3:3];
    assign _5221 = f_changed[3:3];
    assign _5223 = _5221 & _5222;
    assign _5225 = _5223 ? _150 : _3178;
    assign _5231 = _5225 < _5230;
    assign _5232 = _5231 ? _5230 : _5225;
    assign _5245 = _5232 < _5244;
    assign _5246 = _5245 ? _5244 : _5232;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5104 <= _3178;
        else
            _5104 <= _5101;
    end
    assign _5096 = _5088 ? _5090 : _152;
    assign _5097 = _5083 ? _3176 : _5096;
    assign _5090 = _152 + _3176;
    assign _5086 = _152 == _2388;
    assign _5087 = ~ _5086;
    assign _5084 = f_changed[4:4];
    assign _5088 = _5084 & _5087;
    assign _5091 = _5088 ? _5090 : _152;
    assign _5081 = f_changed[4:4];
    assign _5082 = ~ _5081;
    assign _5080 = f_chg_now[4:4];
    assign _5083 = _5080 & _5082;
    assign _5093 = _5083 ? _3176 : _5091;
    assign _5094 = f_late ? _5093 : _3178;
    assign _5078 = _633 == _3207;
    assign _5095 = _5078 ? _5094 : _152;
    assign _5077 = _633 == _2318;
    assign _5098 = _5077 ? _5097 : _5095;
    assign _151 = _5098;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5101 <= _3178;
        else
            _5101 <= _151;
    end
    assign _5105 = _648 ? _5104 : _5101;
    assign _152 = _5105;
    assign _5213 = f_watch[4:4];
    assign _5212 = f_changed[4:4];
    assign _5214 = _5212 & _5213;
    assign _5216 = _5214 ? _152 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5133 <= _3178;
        else
            _5133 <= _5130;
    end
    assign _5125 = _5117 ? _5119 : _154;
    assign _5126 = _5112 ? _3176 : _5125;
    assign _5119 = _154 + _3176;
    assign _5115 = _154 == _2388;
    assign _5116 = ~ _5115;
    assign _5113 = f_changed[5:5];
    assign _5117 = _5113 & _5116;
    assign _5120 = _5117 ? _5119 : _154;
    assign _5110 = f_changed[5:5];
    assign _5111 = ~ _5110;
    assign _5109 = f_chg_now[5:5];
    assign _5112 = _5109 & _5111;
    assign _5122 = _5112 ? _3176 : _5120;
    assign _5123 = f_late ? _5122 : _3178;
    assign _5107 = _633 == _3207;
    assign _5124 = _5107 ? _5123 : _154;
    assign _5106 = _633 == _2318;
    assign _5127 = _5106 ? _5126 : _5124;
    assign _153 = _5127;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5130 <= _3178;
        else
            _5130 <= _153;
    end
    assign _5134 = _648 ? _5133 : _5130;
    assign _154 = _5134;
    assign _5208 = f_watch[5:5];
    assign _5207 = f_changed[5:5];
    assign _5209 = _5207 & _5208;
    assign _5211 = _5209 ? _154 : _3178;
    assign _5217 = _5211 < _5216;
    assign _5218 = _5217 ? _5216 : _5211;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5162 <= _3178;
        else
            _5162 <= _5159;
    end
    assign _5154 = _5146 ? _5148 : _156;
    assign _5155 = _5141 ? _3176 : _5154;
    assign _5148 = _156 + _3176;
    assign _5144 = _156 == _2388;
    assign _5145 = ~ _5144;
    assign _5142 = f_changed[6:6];
    assign _5146 = _5142 & _5145;
    assign _5149 = _5146 ? _5148 : _156;
    assign _5139 = f_changed[6:6];
    assign _5140 = ~ _5139;
    assign _5138 = f_chg_now[6:6];
    assign _5141 = _5138 & _5140;
    assign _5151 = _5141 ? _3176 : _5149;
    assign _5152 = f_late ? _5151 : _3178;
    assign _5136 = _633 == _3207;
    assign _5153 = _5136 ? _5152 : _156;
    assign _5135 = _633 == _2318;
    assign _5156 = _5135 ? _5155 : _5153;
    assign _155 = _5156;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5159 <= _3178;
        else
            _5159 <= _155;
    end
    assign _5163 = _648 ? _5162 : _5159;
    assign _156 = _5163;
    assign _5201 = f_watch[6:6];
    assign _5200 = f_changed[6:6];
    assign _5202 = _5200 & _5201;
    assign _5204 = _5202 ? _156 : _3178;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5191 <= _3178;
        else
            _5191 <= _5188;
    end
    assign _5183 = _5175 ? _5177 : _158;
    assign _5184 = _5170 ? _3176 : _5183;
    assign _5177 = _158 + _3176;
    assign _5173 = _158 == _2388;
    assign _5174 = ~ _5173;
    assign _5171 = f_changed[7:7];
    assign _5175 = _5171 & _5174;
    assign _5178 = _5175 ? _5177 : _158;
    assign _5168 = f_changed[7:7];
    assign _5169 = ~ _5168;
    assign _5167 = f_chg_now[7:7];
    assign _5170 = _5167 & _5169;
    assign _5180 = _5170 ? _3176 : _5178;
    assign _5181 = f_late ? _5180 : _3178;
    assign _5165 = _633 == _3207;
    assign _5182 = _5165 ? _5181 : _158;
    assign _5164 = _633 == _2318;
    assign _5185 = _5164 ? _5184 : _5182;
    assign _157 = _5185;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5188 <= _3178;
        else
            _5188 <= _157;
    end
    assign _5192 = _648 ? _5191 : _5188;
    assign _158 = _5192;
    assign _5196 = f_watch[7:7];
    assign _5195 = f_changed[7:7];
    assign _5197 = _5195 & _5196;
    assign _5199 = _5197 ? _158 : _3178;
    assign _5205 = _5199 < _5204;
    assign _5206 = _5205 ? _5204 : _5199;
    assign _5219 = _5206 < _5218;
    assign _5220 = _5219 ? _5218 : _5206;
    assign _5247 = _5220 < _5246;
    assign _5248 = _5247 ? _5246 : _5220;
    assign _5249 = f_unexp_now ? _5248 : _3178;
    assign _5298 = f_amb_now ? _5297 : _5249;
    assign _5299 = { gnd,
                     _5298 };
    assign _5301 = _648 ? _5300 : _5299;
    assign _5193 = ts_reg[3:0];
    assign _5302 = _5193 < _5301;
    assign _5305 = _5302 ? ts_hi_m1 : _5303;
    assign _5307 = { _5305,
                     _5306 };
    assign _5308 = _5307[31:31];
    assign _5309 = _648 ? f_slot : _5308;
    assign _5311 = { _5309,
                     _5310,
                     _618,
                     _4117,
                     f_pins_s };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5314 <= _5352;
        else
            _5314 <= _5311;
    end
    assign _159 = _5314;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5338 <= _5352;
        else
            if (_5337)
                _5338 <= _159;
    end
    assign _5331 = _5329 + _2318;
    assign _5321 = _160 + _3176;
    assign _5319 = _160 - _3176;
    assign _5322 = _4701 ? _5321 : _5319;
    assign _3841 = _160 == _3167;
    assign _4700 = ~ _3841;
    assign _4701 = _390 & _4700;
    assign _5317 = _4701 ^ _5316;
    assign _5323 = _5317 ? _5322 : _160;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5326 <= _3178;
        else
            _5326 <= _5323;
    end
    assign _160 = _5326;
    assign _4523 = _160 == _3178;
    assign _5315 = ~ _4523;
    assign _162 = host_vlog_pop;
    assign _5316 = _162 & _5315;
    assign _5332 = _5316 ? _5331 : _5329;
    assign _163 = _5332;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5329 <= _3231;
        else
            _5329 <= _163;
    end
    always @* begin
        case (_5329)
        0:
            _5357 = _5338;
        1:
            _5357 = _5344;
        2:
            _5357 = _5350;
        default:
            _5357 = _5356;
        endcase
    end
    assign _5569 = 5'b11111;
    assign _5570 = _166 == _5569;
    assign _5571 = _5363 & _5570;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5572 <= _2256;
        else
            if (_5571)
                _5572 <= _393;
    end
    assign _5563 = 5'b11110;
    assign _5564 = _166 == _5563;
    assign _5565 = _5363 & _5564;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5566 <= _2256;
        else
            if (_5565)
                _5566 <= _393;
    end
    assign _5557 = 5'b11101;
    assign _5558 = _166 == _5557;
    assign _5559 = _5363 & _5558;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5560 <= _2256;
        else
            if (_5559)
                _5560 <= _393;
    end
    assign _5551 = 5'b11100;
    assign _5552 = _166 == _5551;
    assign _5553 = _5363 & _5552;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5554 <= _2256;
        else
            if (_5553)
                _5554 <= _393;
    end
    assign _5545 = 5'b11011;
    assign _5546 = _166 == _5545;
    assign _5547 = _5363 & _5546;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5548 <= _2256;
        else
            if (_5547)
                _5548 <= _393;
    end
    assign _5539 = 5'b11010;
    assign _5540 = _166 == _5539;
    assign _5541 = _5363 & _5540;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5542 <= _2256;
        else
            if (_5541)
                _5542 <= _393;
    end
    assign _5533 = 5'b11001;
    assign _5534 = _166 == _5533;
    assign _5535 = _5363 & _5534;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5536 <= _2256;
        else
            if (_5535)
                _5536 <= _393;
    end
    assign _5527 = 5'b11000;
    assign _5528 = _166 == _5527;
    assign _5529 = _5363 & _5528;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5530 <= _2256;
        else
            if (_5529)
                _5530 <= _393;
    end
    assign _5521 = 5'b10111;
    assign _5522 = _166 == _5521;
    assign _5523 = _5363 & _5522;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5524 <= _2256;
        else
            if (_5523)
                _5524 <= _393;
    end
    assign _5515 = 5'b10110;
    assign _5516 = _166 == _5515;
    assign _5517 = _5363 & _5516;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5518 <= _2256;
        else
            if (_5517)
                _5518 <= _393;
    end
    assign _5509 = 5'b10101;
    assign _5510 = _166 == _5509;
    assign _5511 = _5363 & _5510;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5512 <= _2256;
        else
            if (_5511)
                _5512 <= _393;
    end
    assign _5503 = 5'b10100;
    assign _5504 = _166 == _5503;
    assign _5505 = _5363 & _5504;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5506 <= _2256;
        else
            if (_5505)
                _5506 <= _393;
    end
    assign _5497 = 5'b10011;
    assign _5498 = _166 == _5497;
    assign _5499 = _5363 & _5498;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5500 <= _2256;
        else
            if (_5499)
                _5500 <= _393;
    end
    assign _5491 = 5'b10010;
    assign _5492 = _166 == _5491;
    assign _5493 = _5363 & _5492;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5494 <= _2256;
        else
            if (_5493)
                _5494 <= _393;
    end
    assign _5485 = 5'b10001;
    assign _5486 = _166 == _5485;
    assign _5487 = _5363 & _5486;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5488 <= _2256;
        else
            if (_5487)
                _5488 <= _393;
    end
    assign _5479 = 5'b10000;
    assign _5480 = _166 == _5479;
    assign _5481 = _5363 & _5480;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5482 <= _2256;
        else
            if (_5481)
                _5482 <= _393;
    end
    assign _5473 = 5'b01111;
    assign _5474 = _166 == _5473;
    assign _5475 = _5363 & _5474;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5476 <= _2256;
        else
            if (_5475)
                _5476 <= _393;
    end
    assign _5467 = 5'b01110;
    assign _5468 = _166 == _5467;
    assign _5469 = _5363 & _5468;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5470 <= _2256;
        else
            if (_5469)
                _5470 <= _393;
    end
    assign _5461 = 5'b01101;
    assign _5462 = _166 == _5461;
    assign _5463 = _5363 & _5462;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5464 <= _2256;
        else
            if (_5463)
                _5464 <= _393;
    end
    assign _5455 = 5'b01100;
    assign _5456 = _166 == _5455;
    assign _5457 = _5363 & _5456;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5458 <= _2256;
        else
            if (_5457)
                _5458 <= _393;
    end
    assign _5449 = 5'b01011;
    assign _5450 = _166 == _5449;
    assign _5451 = _5363 & _5450;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5452 <= _2256;
        else
            if (_5451)
                _5452 <= _393;
    end
    assign _5443 = 5'b01010;
    assign _5444 = _166 == _5443;
    assign _5445 = _5363 & _5444;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5446 <= _2256;
        else
            if (_5445)
                _5446 <= _393;
    end
    assign _5437 = 5'b01001;
    assign _5438 = _166 == _5437;
    assign _5439 = _5363 & _5438;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5440 <= _2256;
        else
            if (_5439)
                _5440 <= _393;
    end
    assign _5431 = 5'b01000;
    assign _5432 = _166 == _5431;
    assign _5433 = _5363 & _5432;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5434 <= _2256;
        else
            if (_5433)
                _5434 <= _393;
    end
    assign _5425 = 5'b00111;
    assign _5426 = _166 == _5425;
    assign _5427 = _5363 & _5426;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5428 <= _2256;
        else
            if (_5427)
                _5428 <= _393;
    end
    assign _5419 = 5'b00110;
    assign _5420 = _166 == _5419;
    assign _5421 = _5363 & _5420;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5422 <= _2256;
        else
            if (_5421)
                _5422 <= _393;
    end
    assign _5413 = 5'b00101;
    assign _5414 = _166 == _5413;
    assign _5415 = _5363 & _5414;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5416 <= _2256;
        else
            if (_5415)
                _5416 <= _393;
    end
    assign _5407 = 5'b00100;
    assign _5408 = _166 == _5407;
    assign _5409 = _5363 & _5408;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5410 <= _2256;
        else
            if (_5409)
                _5410 <= _393;
    end
    assign _5401 = 5'b00011;
    assign _5402 = _166 == _5401;
    assign _5403 = _5363 & _5402;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5404 <= _2256;
        else
            if (_5403)
                _5404 <= _393;
    end
    assign _5395 = 5'b00010;
    assign _5396 = _166 == _5395;
    assign _5397 = _5363 & _5396;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5398 <= _2256;
        else
            if (_5397)
                _5398 <= _393;
    end
    assign _5390 = _166 == _4512;
    assign _5391 = _5363 & _5390;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5392 <= _2256;
        else
            if (_5391)
                _5392 <= _393;
    end
    assign _5370 = f_rx_rc[4:0];
    assign _5371 = _5369 + _5370;
    assign _5365 = _166 + _4512;
    assign _5366 = _5363 ? _5365 : _166;
    assign _5372 = _391 ? _5371 : _5366;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5375 <= _4510;
        else
            _5375 <= _5372;
    end
    assign _166 = _5375;
    assign _5384 = _166 == _4510;
    assign _5385 = _5363 & _5384;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5386 <= _2256;
        else
            if (_5385)
                _5386 <= _393;
    end
    assign _5379 = _5369 + _4512;
    assign _5380 = _5377 ? _5379 : _5369;
    assign _167 = _5380;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5369 <= _4510;
        else
            _5369 <= _167;
    end
    always @* begin
        case (_5369)
        0:
            _5573 = _5386;
        1:
            _5573 = _5392;
        2:
            _5573 = _5398;
        3:
            _5573 = _5404;
        4:
            _5573 = _5410;
        5:
            _5573 = _5416;
        6:
            _5573 = _5422;
        7:
            _5573 = _5428;
        8:
            _5573 = _5434;
        9:
            _5573 = _5440;
        10:
            _5573 = _5446;
        11:
            _5573 = _5452;
        12:
            _5573 = _5458;
        13:
            _5573 = _5464;
        14:
            _5573 = _5470;
        15:
            _5573 = _5476;
        16:
            _5573 = _5482;
        17:
            _5573 = _5488;
        18:
            _5573 = _5494;
        19:
            _5573 = _5500;
        20:
            _5573 = _5506;
        21:
            _5573 = _5512;
        22:
            _5573 = _5518;
        23:
            _5573 = _5524;
        24:
            _5573 = _5530;
        25:
            _5573 = _5536;
        26:
            _5573 = _5542;
        27:
            _5573 = _5548;
        28:
            _5573 = _5554;
        29:
            _5573 = _5560;
        30:
            _5573 = _5566;
        default:
            _5573 = _5572;
        endcase
    end
    assign _5574 = 32'b00000000000000000000000000000001;
    assign _5575 = ts_reg + _5574;
    assign _171 = _5575;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            ts_reg <= _4113;
        else
            ts_reg <= _171;
    end
    assign _4115 = { _4096,
                     f_unexp_now };
    assign _4117 = f_amb_now ? _3231 : _4115;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4120 <= _3231;
        else
            _4120 <= _4117;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4110 <= _3144;
        else
            _4110 <= f_viol_now;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4123 <= _3231;
        else
            _4123 <= f_winner;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _4081 <= _3144;
        else
            _4081 <= _2010;
    end
    assign _5582 = f_slot ? _3224 : _595;
    assign _5581 = f_slot ? _3220 : _284;
    assign _5580 = f_slot ? _3216 : _282;
    assign _5579 = f_slot ? _3212 : _628;
    assign _5583 = { _5579,
                     _5580,
                     _5581,
                     _5582 };
    assign _5584 = _5583[51:51];
    assign _5576 = f_slot ? _3201 : _633;
    assign _5578 = _5576 == _3207;
    assign _5585 = _5578 & _5584;
    assign _5586 = f_slot ? _3196 : _618;
    assign _5587 = f_slot ? _3201 : _633;
    assign _5589 = _5587 == _2318;
    assign _5590 = f_slot ? _3201 : _633;
    assign _5592 = _5590 == _3231;
    assign _5593 = ~ _5592;
    assign _5864 = _187 & _4021;
    assign _5865 = ~ _5864;
    assign _4048 = ~ _4046;
    assign _4049 = _4048 & _181;
    assign _5848 = _5844 == _3207;
    assign _5844 = _2160[1:0];
    assign _5846 = _5844 == _2318;
    assign _5849 = _5846 | _5848;
    assign _5842 = _5838 == _3207;
    assign _5838 = _2160[3:2];
    assign _5840 = _5838 == _2318;
    assign _5843 = _5840 | _5842;
    assign _5836 = _5832 == _3207;
    assign _5832 = _2160[5:4];
    assign _5834 = _5832 == _2318;
    assign _5837 = _5834 | _5836;
    assign _5830 = _5826 == _3207;
    assign _5826 = _2160[7:6];
    assign _5828 = _5826 == _2318;
    assign _5831 = _5828 | _5830;
    assign _5824 = _5820 == _3207;
    assign _5820 = _2160[9:8];
    assign _5822 = _5820 == _2318;
    assign _5825 = _5822 | _5824;
    assign _5818 = _5814 == _3207;
    assign _5814 = _2160[11:10];
    assign _5816 = _5814 == _2318;
    assign _5819 = _5816 | _5818;
    assign _5812 = _5808 == _3207;
    assign _5808 = _2160[13:12];
    assign _5810 = _5808 == _2318;
    assign _5813 = _5810 | _5812;
    assign _5806 = _5802 == _3207;
    assign _5802 = _2160[15:14];
    assign _5804 = _5802 == _2318;
    assign _5807 = _5804 | _5806;
    assign _5850 = { _5807,
                     _5813,
                     _5819,
                     _5825,
                     _5831,
                     _5837,
                     _5843,
                     _5849 };
    assign _5798 = _5794 == _3207;
    assign _5794 = _2125[1:0];
    assign _5796 = _5794 == _2318;
    assign _5799 = _5796 | _5798;
    assign _5792 = _5788 == _3207;
    assign _5788 = _2125[3:2];
    assign _5790 = _5788 == _2318;
    assign _5793 = _5790 | _5792;
    assign _5786 = _5782 == _3207;
    assign _5782 = _2125[5:4];
    assign _5784 = _5782 == _2318;
    assign _5787 = _5784 | _5786;
    assign _5780 = _5776 == _3207;
    assign _5776 = _2125[7:6];
    assign _5778 = _5776 == _2318;
    assign _5781 = _5778 | _5780;
    assign _5774 = _5770 == _3207;
    assign _5770 = _2125[9:8];
    assign _5772 = _5770 == _2318;
    assign _5775 = _5772 | _5774;
    assign _5768 = _5764 == _3207;
    assign _5764 = _2125[11:10];
    assign _5766 = _5764 == _2318;
    assign _5769 = _5766 | _5768;
    assign _5762 = _5758 == _3207;
    assign _5758 = _2125[13:12];
    assign _5760 = _5758 == _2318;
    assign _5763 = _5760 | _5762;
    assign _5756 = _5752 == _3207;
    assign _5752 = _2125[15:14];
    assign _5754 = _5752 == _2318;
    assign _5757 = _5754 | _5756;
    assign _5800 = { _5757,
                     _5763,
                     _5769,
                     _5775,
                     _5781,
                     _5787,
                     _5793,
                     _5799 };
    assign _5749 = _5745 == _3207;
    assign _5745 = _2091[1:0];
    assign _5747 = _5745 == _2318;
    assign _5750 = _5747 | _5749;
    assign _5743 = _5739 == _3207;
    assign _5739 = _2091[3:2];
    assign _5741 = _5739 == _2318;
    assign _5744 = _5741 | _5743;
    assign _5737 = _5733 == _3207;
    assign _5733 = _2091[5:4];
    assign _5735 = _5733 == _2318;
    assign _5738 = _5735 | _5737;
    assign _5731 = _5727 == _3207;
    assign _5727 = _2091[7:6];
    assign _5729 = _5727 == _2318;
    assign _5732 = _5729 | _5731;
    assign _5725 = _5721 == _3207;
    assign _5721 = _2091[9:8];
    assign _5723 = _5721 == _2318;
    assign _5726 = _5723 | _5725;
    assign _5719 = _5715 == _3207;
    assign _5715 = _2091[11:10];
    assign _5717 = _5715 == _2318;
    assign _5720 = _5717 | _5719;
    assign _5713 = _5709 == _3207;
    assign _5709 = _2091[13:12];
    assign _5711 = _5709 == _2318;
    assign _5714 = _5711 | _5713;
    assign _5707 = _5703 == _3207;
    assign _5703 = _2091[15:14];
    assign _5705 = _5703 == _2318;
    assign _5708 = _5705 | _5707;
    assign _5751 = { _5708,
                     _5714,
                     _5720,
                     _5726,
                     _5732,
                     _5738,
                     _5744,
                     _5750 };
    assign _5700 = _5696 == _3207;
    assign _5696 = _2057[1:0];
    assign _5698 = _5696 == _2318;
    assign _5701 = _5698 | _5700;
    assign _5694 = _5690 == _3207;
    assign _5690 = _2057[3:2];
    assign _5692 = _5690 == _2318;
    assign _5695 = _5692 | _5694;
    assign _5688 = _5684 == _3207;
    assign _5684 = _2057[5:4];
    assign _5686 = _5684 == _2318;
    assign _5689 = _5686 | _5688;
    assign _5682 = _5678 == _3207;
    assign _5678 = _2057[7:6];
    assign _5680 = _5678 == _2318;
    assign _5683 = _5680 | _5682;
    assign _5676 = _5672 == _3207;
    assign _5672 = _2057[9:8];
    assign _5674 = _5672 == _2318;
    assign _5677 = _5674 | _5676;
    assign _5670 = _5666 == _3207;
    assign _5666 = _2057[11:10];
    assign _5668 = _5666 == _2318;
    assign _5671 = _5668 | _5670;
    assign _5664 = _5660 == _3207;
    assign _5660 = _2057[13:12];
    assign _5662 = _5660 == _2318;
    assign _5665 = _5662 | _5664;
    assign _5658 = _5654 == _3207;
    assign _5654 = _2057[15:14];
    assign _5656 = _5654 == _2318;
    assign _5659 = _5656 | _5658;
    assign _5702 = { _5659,
                     _5665,
                     _5671,
                     _5677,
                     _5683,
                     _5689,
                     _5695,
                     _5701 };
    assign _5651 = _5647 == _3207;
    assign _5647 = _2023[1:0];
    assign _5649 = _5647 == _2318;
    assign _5652 = _5649 | _5651;
    assign _5645 = _5641 == _3207;
    assign _5641 = _2023[3:2];
    assign _5643 = _5641 == _2318;
    assign _5646 = _5643 | _5645;
    assign _5639 = _5635 == _3207;
    assign _5635 = _2023[5:4];
    assign _5637 = _5635 == _2318;
    assign _5640 = _5637 | _5639;
    assign _5633 = _5629 == _3207;
    assign _5629 = _2023[7:6];
    assign _5631 = _5629 == _2318;
    assign _5634 = _5631 | _5633;
    assign _5627 = _5623 == _3207;
    assign _5623 = _2023[9:8];
    assign _5625 = _5623 == _2318;
    assign _5628 = _5625 | _5627;
    assign _5621 = _5617 == _3207;
    assign _5617 = _2023[11:10];
    assign _5619 = _5617 == _2318;
    assign _5622 = _5619 | _5621;
    assign _5615 = _5611 == _3207;
    assign _5611 = _2023[13:12];
    assign _5613 = _5611 == _2318;
    assign _5616 = _5613 | _5615;
    assign _5609 = _5605 == _3207;
    assign _5605 = _2023[15:14];
    assign _5607 = _5605 == _2318;
    assign _5610 = _5607 | _5609;
    assign _5653 = { _5610,
                     _5616,
                     _5622,
                     _5628,
                     _5634,
                     _5640,
                     _5646,
                     _5652 };
    always @* begin
        case (f_winner)
        0:
            _5801 = _5653;
        1:
            _5801 = _5702;
        2:
            _5801 = _5751;
        default:
            _5801 = _5800;
        endcase
    end
    assign _5851 = f_entry_now ? _5850 : _5801;
    assign _5852 = _5851 & f_a_mask;
    assign _5603 = ~ f_a_mask;
    assign _5604 = _182 & _5603;
    assign _5853 = _5604 | _5852;
    assign _5855 = _5853 | _5854;
    assign _5596 = ~ f_slot;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5597 <= _2256;
        else
            if (_5596)
                _5597 <= _183;
    end
    assign _181 = _5597;
    assign _5598 = f_slot ? _184 : _181;
    assign _182 = _5598;
    assign _5856 = _5601 ? _5855 : _182;
    assign _5858 = f_stop_me ? _2256 : _5856;
    assign _5860 = f_start_ok ? _2256 : _5858;
    assign _183 = _5860;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5863 <= _2256;
        else
            if (f_slot)
                _5863 <= _183;
    end
    assign _184 = _5863;
    assign _4043 = { _648,
                     _648 };
    assign _4044 = { _4043,
                     _4043 };
    assign _4045 = { _4044,
                     _4044 };
    assign _4046 = _650 & _4045;
    assign _4047 = _4046 & _184;
    assign f_poe = _4047 | _4049;
    assign _5866 = f_poe & _5865;
    assign _187 = host_open_drain;
    assign _9189 = ~ _187;
    always @* begin
        case (_4010)
        0:
            _4019 = f_lane0_ck;
        1:
            _4019 = f_lane1_ck;
        default:
            _4019 = _4011;
        endcase
    end
    assign _4017 = f_lane1_out & _4011;
    assign _4016 = ~ f_lane1_out;
    assign _4014 = ~ f_lane0_out;
    assign _4015 = _4014 & _4011;
    assign _4013 = f_lane0_out & _4011;
    assign _4012 = ~ f_lane0_out;
    assign _4011 = f_pout[0:0];
    assign _4010 = _652[2:0];
    always @* begin
        case (_4010)
        0:
            _4018 = _4011;
        1:
            _4018 = f_lane0_out;
        2:
            _4018 = _4012;
        3:
            _4018 = _4013;
        4:
            _4018 = _4015;
        5:
            _4018 = f_lane1_out;
        6:
            _4018 = _4016;
        default:
            _4018 = _4017;
        endcase
    end
    assign _4009 = _654[0:0];
    assign _4020 = _4009 ? _4019 : _4018;
    always @* begin
        case (_3998)
        0:
            _4007 = f_lane0_ck;
        1:
            _4007 = f_lane1_ck;
        default:
            _4007 = _3999;
        endcase
    end
    assign _4005 = f_lane1_out & _3999;
    assign _4004 = ~ f_lane1_out;
    assign _4002 = ~ f_lane0_out;
    assign _4003 = _4002 & _3999;
    assign _4001 = f_lane0_out & _3999;
    assign _4000 = ~ f_lane0_out;
    assign _3999 = f_pout[1:1];
    assign _3998 = _652[5:3];
    always @* begin
        case (_3998)
        0:
            _4006 = _3999;
        1:
            _4006 = f_lane0_out;
        2:
            _4006 = _4000;
        3:
            _4006 = _4001;
        4:
            _4006 = _4003;
        5:
            _4006 = f_lane1_out;
        6:
            _4006 = _4004;
        default:
            _4006 = _4005;
        endcase
    end
    assign _3997 = _654[1:1];
    assign _4008 = _3997 ? _4007 : _4006;
    always @* begin
        case (_3986)
        0:
            _3995 = f_lane0_ck;
        1:
            _3995 = f_lane1_ck;
        default:
            _3995 = _3987;
        endcase
    end
    assign _3993 = f_lane1_out & _3987;
    assign _3992 = ~ f_lane1_out;
    assign _3990 = ~ f_lane0_out;
    assign _3991 = _3990 & _3987;
    assign _3989 = f_lane0_out & _3987;
    assign _3988 = ~ f_lane0_out;
    assign _3987 = f_pout[2:2];
    assign _3986 = _652[8:6];
    always @* begin
        case (_3986)
        0:
            _3994 = _3987;
        1:
            _3994 = f_lane0_out;
        2:
            _3994 = _3988;
        3:
            _3994 = _3989;
        4:
            _3994 = _3991;
        5:
            _3994 = f_lane1_out;
        6:
            _3994 = _3992;
        default:
            _3994 = _3993;
        endcase
    end
    assign _3985 = _654[2:2];
    assign _3996 = _3985 ? _3995 : _3994;
    always @* begin
        case (_3974)
        0:
            _3983 = f_lane0_ck;
        1:
            _3983 = f_lane1_ck;
        default:
            _3983 = _3975;
        endcase
    end
    assign _3981 = f_lane1_out & _3975;
    assign _3980 = ~ f_lane1_out;
    assign _3978 = ~ f_lane0_out;
    assign _3979 = _3978 & _3975;
    assign _3977 = f_lane0_out & _3975;
    assign _3976 = ~ f_lane0_out;
    assign _3975 = f_pout[3:3];
    assign _3974 = _652[11:9];
    always @* begin
        case (_3974)
        0:
            _3982 = _3975;
        1:
            _3982 = f_lane0_out;
        2:
            _3982 = _3976;
        3:
            _3982 = _3977;
        4:
            _3982 = _3979;
        5:
            _3982 = f_lane1_out;
        6:
            _3982 = _3980;
        default:
            _3982 = _3981;
        endcase
    end
    assign _3973 = _654[3:3];
    assign _3984 = _3973 ? _3983 : _3982;
    always @* begin
        case (_3962)
        0:
            _3971 = f_lane0_ck;
        1:
            _3971 = f_lane1_ck;
        default:
            _3971 = _3963;
        endcase
    end
    assign _3969 = f_lane1_out & _3963;
    assign _3968 = ~ f_lane1_out;
    assign _3966 = ~ f_lane0_out;
    assign _3967 = _3966 & _3963;
    assign _3965 = f_lane0_out & _3963;
    assign _3964 = ~ f_lane0_out;
    assign _3963 = f_pout[4:4];
    assign _3962 = _652[14:12];
    always @* begin
        case (_3962)
        0:
            _3970 = _3963;
        1:
            _3970 = f_lane0_out;
        2:
            _3970 = _3964;
        3:
            _3970 = _3965;
        4:
            _3970 = _3967;
        5:
            _3970 = f_lane1_out;
        6:
            _3970 = _3968;
        default:
            _3970 = _3969;
        endcase
    end
    assign _3961 = _654[4:4];
    assign _3972 = _3961 ? _3971 : _3970;
    always @* begin
        case (_3950)
        0:
            _3959 = f_lane0_ck;
        1:
            _3959 = f_lane1_ck;
        default:
            _3959 = _3951;
        endcase
    end
    assign _3957 = f_lane1_out & _3951;
    assign _3956 = ~ f_lane1_out;
    assign _3954 = ~ f_lane0_out;
    assign _3955 = _3954 & _3951;
    assign _3953 = f_lane0_out & _3951;
    assign _3952 = ~ f_lane0_out;
    assign _3951 = f_pout[5:5];
    assign _3950 = _652[17:15];
    always @* begin
        case (_3950)
        0:
            _3958 = _3951;
        1:
            _3958 = f_lane0_out;
        2:
            _3958 = _3952;
        3:
            _3958 = _3953;
        4:
            _3958 = _3955;
        5:
            _3958 = f_lane1_out;
        6:
            _3958 = _3956;
        default:
            _3958 = _3957;
        endcase
    end
    assign _3949 = _654[5:5];
    assign _3960 = _3949 ? _3959 : _3958;
    always @* begin
        case (_3938)
        0:
            _3947 = f_lane0_ck;
        1:
            _3947 = f_lane1_ck;
        default:
            _3947 = _3939;
        endcase
    end
    assign _3945 = f_lane1_out & _3939;
    assign _3944 = ~ f_lane1_out;
    assign _3942 = ~ f_lane0_out;
    assign _3943 = _3942 & _3939;
    assign _3941 = f_lane0_out & _3939;
    assign _3940 = ~ f_lane0_out;
    assign _3939 = f_pout[6:6];
    assign _3938 = _652[20:18];
    always @* begin
        case (_3938)
        0:
            _3946 = _3939;
        1:
            _3946 = f_lane0_out;
        2:
            _3946 = _3940;
        3:
            _3946 = _3941;
        4:
            _3946 = _3943;
        5:
            _3946 = f_lane1_out;
        6:
            _3946 = _3944;
        default:
            _3946 = _3945;
        endcase
    end
    assign _3937 = _654[6:6];
    assign _3948 = _3937 ? _3947 : _3946;
    assign _5885 = _3106 & _189;
    assign _189 = host_lane1_cpha;
    assign _5883 = ~ _189;
    assign _5884 = f_strobe1 ? _5883 : _3933;
    assign _5886 = _5874 ? _5885 : _5884;
    assign _5888 = _5869 ? _3144 : _5886;
    assign _190 = _5888;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3933 <= _3144;
        else
            _3933 <= _190;
    end
    assign _192 = host_lane1_cpol;
    assign f_lane1_ck = _192 ^ _3933;
    assign _5907 = _2748 & _194;
    assign _194 = host_lane0_cpha;
    assign _5905 = ~ _194;
    assign _5906 = f_strobe0 ? _5905 : _3929;
    assign _5908 = _5896 ? _5907 : _5906;
    assign _5910 = _5891 ? _3144 : _5908;
    assign _195 = _5910;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3929 <= _3144;
        else
            _3929 <= _195;
    end
    assign _197 = host_lane0_cpol;
    assign f_lane0_ck = _197 ^ _3929;
    always @* begin
        case (_3910)
        0:
            _3935 = f_lane0_ck;
        1:
            _3935 = f_lane1_ck;
        default:
            _3935 = _3919;
        endcase
    end
    assign _3925 = f_lane1_out & _3919;
    assign _3924 = ~ f_lane1_out;
    assign _3922 = ~ f_lane0_out;
    assign _3923 = _3922 & _3919;
    assign _3921 = f_lane0_out & _3919;
    assign _3920 = ~ f_lane0_out;
    assign _3916 = ~ _3914;
    assign _3917 = _3916 & _198;
    assign _9177 = _9176[3:0];
    assign _9179 = { _9177,
                     _3149 };
    assign _9173 = _9172[5:0];
    assign _9175 = { _9173,
                     _3231 };
    assign _9169 = f_tx_sr[6:0];
    assign _9171 = { _9169,
                     _3144 };
    assign _9168 = f_w_tx_pin[0:0];
    assign _9172 = _9168 ? _9171 : f_tx_sr;
    assign _9167 = f_w_tx_pin[1:1];
    assign _9176 = _9167 ? _9175 : _9172;
    assign _9166 = f_w_tx_pin[2:2];
    assign _9180 = _9166 ? _9179 : _9176;
    assign _9181 = _9180 & _5854;
    assign _2239 = _2238[3:0];
    assign _2241 = { _2239,
                     _3149 };
    assign _2235 = _2234[5:0];
    assign _2237 = { _2235,
                     _3231 };
    assign _2231 = _2230[6:0];
    assign _2233 = { _2231,
                     _3144 };
    assign _2228 = 8'b00001111;
    assign _2227 = 8'b00000011;
    always @* begin
        case (_2225)
        0:
            _2230 = _3754;
        1:
            _2230 = _2227;
        2:
            _2230 = _2228;
        default:
            _2230 = _3750;
        endcase
    end
    assign _2210 = f_w_tx_pin[0:0];
    assign _2234 = _2210 ? _2233 : _2230;
    assign _2209 = f_w_tx_pin[1:1];
    assign _2238 = _2209 ? _2237 : _2234;
    assign _2208 = f_w_tx_pin[2:2];
    assign _2242 = _2208 ? _2241 : _2238;
    assign _2195 = ~ f_entry_now;
    assign f_a_tx_en = _2195 & _2200;
    assign _2243 = f_a_tx_en ? _2242 : _2256;
    assign _5854 = _2243 & _2253;
    assign _9164 = ~ _5854;
    assign _9157 = _2160[1:0];
    assign _9159 = _9157 == _3207;
    assign _9154 = _2160[3:2];
    assign _9156 = _9154 == _3207;
    assign _9151 = _2160[5:4];
    assign _9153 = _9151 == _3207;
    assign _9148 = _2160[7:6];
    assign _9150 = _9148 == _3207;
    assign _9145 = _2160[9:8];
    assign _9147 = _9145 == _3207;
    assign _9142 = _2160[11:10];
    assign _9144 = _9142 == _3207;
    assign _9139 = _2160[13:12];
    assign _9141 = _9139 == _3207;
    assign _9136 = _2160[15:14];
    assign _9138 = _9136 == _3207;
    assign _9160 = { _9138,
                     _9141,
                     _9144,
                     _9147,
                     _9150,
                     _9153,
                     _9156,
                     _9159 };
    assign _9131 = _2125[1:0];
    assign _9133 = _9131 == _3207;
    assign _9128 = _2125[3:2];
    assign _9130 = _9128 == _3207;
    assign _9125 = _2125[5:4];
    assign _9127 = _9125 == _3207;
    assign _9122 = _2125[7:6];
    assign _9124 = _9122 == _3207;
    assign _9119 = _2125[9:8];
    assign _9121 = _9119 == _3207;
    assign _9116 = _2125[11:10];
    assign _9118 = _9116 == _3207;
    assign _9113 = _2125[13:12];
    assign _9115 = _9113 == _3207;
    assign _9110 = _2125[15:14];
    assign _9112 = _9110 == _3207;
    assign _9134 = { _9112,
                     _9115,
                     _9118,
                     _9121,
                     _9124,
                     _9127,
                     _9130,
                     _9133 };
    assign _9106 = _2091[1:0];
    assign _9108 = _9106 == _3207;
    assign _9103 = _2091[3:2];
    assign _9105 = _9103 == _3207;
    assign _9100 = _2091[5:4];
    assign _9102 = _9100 == _3207;
    assign _9097 = _2091[7:6];
    assign _9099 = _9097 == _3207;
    assign _9094 = _2091[9:8];
    assign _9096 = _9094 == _3207;
    assign _9091 = _2091[11:10];
    assign _9093 = _9091 == _3207;
    assign _9088 = _2091[13:12];
    assign _9090 = _9088 == _3207;
    assign _9085 = _2091[15:14];
    assign _9087 = _9085 == _3207;
    assign _9109 = { _9087,
                     _9090,
                     _9093,
                     _9096,
                     _9099,
                     _9102,
                     _9105,
                     _9108 };
    assign _9081 = _2057[1:0];
    assign _9083 = _9081 == _3207;
    assign _9078 = _2057[3:2];
    assign _9080 = _9078 == _3207;
    assign _9075 = _2057[5:4];
    assign _9077 = _9075 == _3207;
    assign _9072 = _2057[7:6];
    assign _9074 = _9072 == _3207;
    assign _9069 = _2057[9:8];
    assign _9071 = _9069 == _3207;
    assign _9066 = _2057[11:10];
    assign _9068 = _9066 == _3207;
    assign _9063 = _2057[13:12];
    assign _9065 = _9063 == _3207;
    assign _9060 = _2057[15:14];
    assign _9062 = _9060 == _3207;
    assign _9084 = { _9062,
                     _9065,
                     _9068,
                     _9071,
                     _9074,
                     _9077,
                     _9080,
                     _9083 };
    assign _9056 = _2023[1:0];
    assign _9058 = _9056 == _3207;
    assign _9053 = _2023[3:2];
    assign _9055 = _9053 == _3207;
    assign _9050 = _2023[5:4];
    assign _9052 = _9050 == _3207;
    assign _9047 = _2023[7:6];
    assign _9049 = _9047 == _3207;
    assign _9044 = _2023[9:8];
    assign _9046 = _9044 == _3207;
    assign _9041 = _2023[11:10];
    assign _9043 = _9041 == _3207;
    assign _9038 = _2023[13:12];
    assign _9040 = _9038 == _3207;
    assign _9035 = _2023[15:14];
    assign _9037 = _9035 == _3207;
    assign _9059 = { _9037,
                     _9040,
                     _9043,
                     _9046,
                     _9049,
                     _9052,
                     _9055,
                     _9058 };
    always @* begin
        case (f_winner)
        0:
            _9135 = _9059;
        1:
            _9135 = _9084;
        2:
            _9135 = _9109;
        default:
            _9135 = _9134;
        endcase
    end
    assign _9161 = f_entry_now ? _9160 : _9135;
    assign _9162 = _9161 & f_a_mask;
    assign _2248 = { f_slot,
                     f_slot };
    assign _2249 = { _2248,
                     _2248 };
    assign _2250 = { _2249,
                     _2249 };
    assign _2251 = _650 ^ _2250;
    assign _2245 = { _648,
                     _648 };
    assign _2246 = { _2245,
                     _2245 };
    assign _2247 = { _2246,
                     _2246 };
    assign _2252 = _2247 & _2251;
    assign _2253 = ~ _2252;
    assign _2189 = _2160[1:0];
    assign _2191 = _2189 == _3231;
    assign _2192 = ~ _2191;
    assign _2185 = _2160[3:2];
    assign _2187 = _2185 == _3231;
    assign _2188 = ~ _2187;
    assign _2181 = _2160[5:4];
    assign _2183 = _2181 == _3231;
    assign _2184 = ~ _2183;
    assign _2177 = _2160[7:6];
    assign _2179 = _2177 == _3231;
    assign _2180 = ~ _2179;
    assign _2173 = _2160[9:8];
    assign _2175 = _2173 == _3231;
    assign _2176 = ~ _2175;
    assign _2169 = _2160[11:10];
    assign _2171 = _2169 == _3231;
    assign _2172 = ~ _2171;
    assign _2165 = _2160[13:12];
    assign _2167 = _2165 == _3231;
    assign _2168 = ~ _2167;
    assign _2160 = f_rec[15:0];
    assign _2161 = _2160[15:14];
    assign _2163 = _2161 == _3231;
    assign _2164 = ~ _2163;
    assign _2193 = { _2164,
                     _2168,
                     _2172,
                     _2176,
                     _2180,
                     _2184,
                     _2188,
                     _2192 };
    assign _2154 = _2125[1:0];
    assign _2156 = _2154 == _3231;
    assign _2157 = ~ _2156;
    assign _2150 = _2125[3:2];
    assign _2152 = _2150 == _3231;
    assign _2153 = ~ _2152;
    assign _2146 = _2125[5:4];
    assign _2148 = _2146 == _3231;
    assign _2149 = ~ _2148;
    assign _2142 = _2125[7:6];
    assign _2144 = _2142 == _3231;
    assign _2145 = ~ _2144;
    assign _2138 = _2125[9:8];
    assign _2140 = _2138 == _3231;
    assign _2141 = ~ _2140;
    assign _2134 = _2125[11:10];
    assign _2136 = _2134 == _3231;
    assign _2137 = ~ _2136;
    assign _2130 = _2125[13:12];
    assign _2132 = _2130 == _3231;
    assign _2133 = ~ _2132;
    assign _2125 = _1328[77:62];
    assign _2126 = _2125[15:14];
    assign _2128 = _2126 == _3231;
    assign _2129 = ~ _2128;
    assign _2158 = { _2129,
                     _2133,
                     _2137,
                     _2141,
                     _2145,
                     _2149,
                     _2153,
                     _2157 };
    assign _2120 = _2091[1:0];
    assign _2122 = _2120 == _3231;
    assign _2123 = ~ _2122;
    assign _2116 = _2091[3:2];
    assign _2118 = _2116 == _3231;
    assign _2119 = ~ _2118;
    assign _2112 = _2091[5:4];
    assign _2114 = _2112 == _3231;
    assign _2115 = ~ _2114;
    assign _2108 = _2091[7:6];
    assign _2110 = _2108 == _3231;
    assign _2111 = ~ _2110;
    assign _2104 = _2091[9:8];
    assign _2106 = _2104 == _3231;
    assign _2107 = ~ _2106;
    assign _2100 = _2091[11:10];
    assign _2102 = _2100 == _3231;
    assign _2103 = ~ _2102;
    assign _2096 = _2091[13:12];
    assign _2098 = _2096 == _3231;
    assign _2099 = ~ _2098;
    assign _2091 = _1316[77:62];
    assign _2092 = _2091[15:14];
    assign _2094 = _2092 == _3231;
    assign _2095 = ~ _2094;
    assign _2124 = { _2095,
                     _2099,
                     _2103,
                     _2107,
                     _2111,
                     _2115,
                     _2119,
                     _2123 };
    assign _2086 = _2057[1:0];
    assign _2088 = _2086 == _3231;
    assign _2089 = ~ _2088;
    assign _2082 = _2057[3:2];
    assign _2084 = _2082 == _3231;
    assign _2085 = ~ _2084;
    assign _2078 = _2057[5:4];
    assign _2080 = _2078 == _3231;
    assign _2081 = ~ _2080;
    assign _2074 = _2057[7:6];
    assign _2076 = _2074 == _3231;
    assign _2077 = ~ _2076;
    assign _2070 = _2057[9:8];
    assign _2072 = _2070 == _3231;
    assign _2073 = ~ _2072;
    assign _2066 = _2057[11:10];
    assign _2068 = _2066 == _3231;
    assign _2069 = ~ _2068;
    assign _2062 = _2057[13:12];
    assign _2064 = _2062 == _3231;
    assign _2065 = ~ _2064;
    assign _2057 = _1307[77:62];
    assign _2058 = _2057[15:14];
    assign _2060 = _2058 == _3231;
    assign _2061 = ~ _2060;
    assign _2090 = { _2061,
                     _2065,
                     _2069,
                     _2073,
                     _2077,
                     _2081,
                     _2085,
                     _2089 };
    assign _2052 = _2023[1:0];
    assign _2054 = _2052 == _3231;
    assign _2055 = ~ _2054;
    assign _2048 = _2023[3:2];
    assign _2050 = _2048 == _3231;
    assign _2051 = ~ _2050;
    assign _2044 = _2023[5:4];
    assign _2046 = _2044 == _3231;
    assign _2047 = ~ _2046;
    assign _2040 = _2023[7:6];
    assign _2042 = _2040 == _3231;
    assign _2043 = ~ _2042;
    assign _2036 = _2023[9:8];
    assign _2038 = _2036 == _3231;
    assign _2039 = ~ _2038;
    assign _2032 = _2023[11:10];
    assign _2034 = _2032 == _3231;
    assign _2035 = ~ _2034;
    assign _2028 = _2023[13:12];
    assign _2030 = _2028 == _3231;
    assign _2031 = ~ _2030;
    assign _2023 = _664[77:62];
    assign _2024 = _2023[15:14];
    assign _2026 = _2024 == _3231;
    assign _2027 = ~ _2026;
    assign _2056 = { _2027,
                     _2031,
                     _2035,
                     _2039,
                     _2043,
                     _2047,
                     _2051,
                     _2055 };
    always @* begin
        case (f_winner)
        0:
            _2159 = _2056;
        1:
            _2159 = _2090;
        2:
            _2159 = _2124;
        default:
            _2159 = _2158;
        endcase
    end
    assign _2194 = f_entry_now ? _2193 : _2159;
    assign f_a_mask = _2194 & _2253;
    assign _9033 = ~ f_a_mask;
    assign _9034 = _199 & _9033;
    assign _9163 = _9034 | _9162;
    assign _9165 = _9163 & _9164;
    assign _9182 = _9165 | _9181;
    assign _5913 = ~ f_slot;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5914 <= _2256;
        else
            if (_5913)
                _5914 <= _645;
    end
    assign _198 = _5914;
    assign _5915 = f_slot ? _646 : _198;
    assign _199 = _5915;
    assign _2013 = _225 == _3231;
    assign f_drive = _2013 | _1240;
    assign _5601 = f_act_en & f_drive;
    assign _9183 = _5601 ? _9182 : _199;
    assign _3296 = _3295 & _648;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3299 <= _3144;
        else
            _3299 <= _3296;
    end
    assign _3300 = f_slot & _3299;
    assign _3290 = _3289 & f_slot;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3293 <= _3144;
        else
            _3293 <= _3290;
    end
    assign _201 = host_cover_en;
    assign _203 = host_trace_en;
    assign _3287 = _203 & _201;
    assign _3288 = ~ _3287;
    assign _3279 = { gnd,
                     _3267 };
    assign _3278 = { gnd,
                     _3274 };
    assign _3280 = _3278 + _3279;
    assign _3281 = _3258 < _3280;
    assign _3282 = ~ _3281;
    assign _3275 = _3274 < _3251;
    assign _3276 = ~ _3275;
    assign _3269 = { gnd,
                     _612 };
    assign _3270 = _3269 < _3267;
    assign _3264 = { gnd,
                     _608 };
    assign _3268 = _3264 < _3267;
    assign _3271 = _3268 & _3270;
    assign _3277 = _3271 & _3276;
    assign _3283 = _3277 & _3282;
    assign _3263 = ~ _648;
    assign _3284 = _3263 | _3283;
    assign _3259 = { gnd,
                     _3251 };
    assign _3260 = _3258 < _3259;
    assign _3261 = ~ _3260;
    assign _3253 = { gnd,
                     _614 };
    assign _3254 = _3253 < _3251;
    assign _3248 = { gnd,
                     _610 };
    assign _3252 = _3248 < _3251;
    assign _3255 = _3252 & _3254;
    assign _3262 = _3255 & _3261;
    assign _3285 = _3262 & _3284;
    assign _205 = host_crc_expect;
    assign _9024 = 32'b11111111111111111111111111111111;
    assign _6030 = 32'b11101101101110001000001100100000;
    assign _6028 = _6022[31:1];
    assign _6029 = { _3144,
                     _6028 };
    assign _6031 = _6029 ^ _6030;
    assign _6025 = _6022[31:1];
    assign _6026 = { _3144,
                     _6025 };
    assign _6018 = _6012[31:1];
    assign _6019 = { _3144,
                     _6018 };
    assign _6021 = _6019 ^ _6030;
    assign _6015 = _6012[31:1];
    assign _6016 = { _3144,
                     _6015 };
    assign _6008 = _6002[31:1];
    assign _6009 = { _3144,
                     _6008 };
    assign _6011 = _6009 ^ _6030;
    assign _6005 = _6002[31:1];
    assign _6006 = { _3144,
                     _6005 };
    assign _5998 = _5992[31:1];
    assign _5999 = { _3144,
                     _5998 };
    assign _6001 = _5999 ^ _6030;
    assign _5995 = _5992[31:1];
    assign _5996 = { _3144,
                     _5995 };
    assign _5988 = _5982[31:1];
    assign _5989 = { _3144,
                     _5988 };
    assign _5991 = _5989 ^ _6030;
    assign _5985 = _5982[31:1];
    assign _5986 = { _3144,
                     _5985 };
    assign _5978 = _5972[31:1];
    assign _5979 = { _3144,
                     _5978 };
    assign _5981 = _5979 ^ _6030;
    assign _5975 = _5972[31:1];
    assign _5976 = { _3144,
                     _5975 };
    assign _5968 = _5962[31:1];
    assign _5969 = { _3144,
                     _5968 };
    assign _5971 = _5969 ^ _6030;
    assign _5965 = _5962[31:1];
    assign _5966 = { _3144,
                     _5965 };
    assign _5958 = _5952[31:1];
    assign _5959 = { _3144,
                     _5958 };
    assign _5961 = _5959 ^ _6030;
    assign _5955 = _5952[31:1];
    assign _5956 = { _3144,
                     _5955 };
    assign _5949 = _593[127:120];
    assign _5948 = _593[119:112];
    assign _5947 = _593[111:104];
    assign _5946 = _593[103:96];
    assign _5945 = _593[95:88];
    assign _5944 = _593[87:80];
    assign _5943 = _593[79:72];
    assign _5942 = _593[71:64];
    assign _5941 = _593[63:56];
    assign _5940 = _593[55:48];
    assign _5939 = _593[47:40];
    assign _5938 = _593[39:32];
    assign _5937 = _593[31:24];
    assign _5936 = _593[23:16];
    assign _5935 = _593[15:8];
    assign _5934 = _593[7:0];
    assign _5931 = f_sw_cnt[3:0];
    assign _5933 = _5931 - _3464;
    always @* begin
        case (_5933)
        0:
            _5950 = _5934;
        1:
            _5950 = _5935;
        2:
            _5950 = _5936;
        3:
            _5950 = _5937;
        4:
            _5950 = _5938;
        5:
            _5950 = _5939;
        6:
            _5950 = _5940;
        7:
            _5950 = _5941;
        8:
            _5950 = _5942;
        9:
            _5950 = _5943;
        10:
            _5950 = _5944;
        11:
            _5950 = _5945;
        12:
            _5950 = _5946;
        13:
            _5950 = _5947;
        14:
            _5950 = _5948;
        default:
            _5950 = _5949;
        endcase
    end
    assign _5951 = { _4531,
                     _5950 };
    assign _5928 = f_sw_cnt == _4571;
    assign _5929 = ~ _5928;
    assign _6033 = _5929 ? _6032 : _5923;
    assign _5923 = _5918 ? _9024 : _5921;
    assign _6034 = f_sweeping ? _6033 : _5923;
    assign _206 = _6034;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _5921 <= _9024;
        else
            _5921 <= _206;
    end
    assign _5952 = _5921 ^ _5951;
    assign _5953 = _5952[0:0];
    assign _5962 = _5953 ? _5961 : _5956;
    assign _5963 = _5962[0:0];
    assign _5972 = _5963 ? _5971 : _5966;
    assign _5973 = _5972[0:0];
    assign _5982 = _5973 ? _5981 : _5976;
    assign _5983 = _5982[0:0];
    assign _5992 = _5983 ? _5991 : _5986;
    assign _5993 = _5992[0:0];
    assign _6002 = _5993 ? _6001 : _5996;
    assign _6003 = _6002[0:0];
    assign _6012 = _6003 ? _6011 : _6006;
    assign _6013 = _6012[0:0];
    assign _6022 = _6013 ? _6021 : _6016;
    assign _6023 = _6022[0:0];
    assign _6032 = _6023 ? _6031 : _6026;
    assign _9025 = _6032 ^ _9024;
    assign f_sw_match = _9025 == _205;
    assign _9027 = f_sw_last ? f_sw_match : _9023;
    assign _9029 = _9011 ? _3144 : _9027;
    assign _9018 = f_store_we | _208;
    assign _9019 = _9018 | f_spec_we;
    assign _9021 = _9019 ? _3144 : f_image_valid;
    assign _9023 = _5918 ? _3144 : _9021;
    assign f_sw_last = f_sw_cnt == _3339;
    assign _9014 = f_sw_last ? _3144 : _9007;
    assign _208 = host_crc_expect_we;
    assign _9008 = _639 | _592;
    assign _9009 = _9008 | _208;
    assign _9010 = _9009 | f_spec_we;
    assign _9011 = f_sweeping & _9010;
    assign _9016 = _9011 ? _3144 : _9014;
    assign _5917 = ~ f_sweeping;
    assign _3239 = _3201 == _3231;
    assign _3237 = ~ _648;
    assign _3240 = _3237 | _3239;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _9004 <= _3231;
        else
            _9004 <= _3201;
    end
    assign _8996 = f_entry_now ? _3207 : _633;
    assign _8992 = _6059 ? _2318 : _633;
    assign _8983 = f_policy == _2416;
    assign _8985 = _8983 ? _3231 : _633;
    assign _8982 = f_policy == _3207;
    assign _8987 = _8982 ? _2318 : _8985;
    assign _8981 = f_policy == _3231;
    assign _8989 = _8981 ? _3231 : _8987;
    assign _8990 = f_viol_now ? _8989 : _633;
    assign _8993 = _2010 ? _8992 : _8990;
    assign _8978 = _633 == _2416;
    assign _8980 = _8978 ? _3231 : _633;
    assign _8976 = _633 == _3207;
    assign _8994 = _8976 ? _8993 : _8980;
    assign _8975 = _633 == _2318;
    assign _8997 = _8975 ? _8996 : _8994;
    assign _8971 = f_policy == _3207;
    assign _8969 = f_policy == _2318;
    assign _8972 = _8969 | _8971;
    assign _8973 = ~ _8972;
    assign _2004 = _2003 == _618;
    assign _2005 = ~ _2004;
    assign _2002 = f_chgmask3 == _2256;
    assign _2006 = _2002 | _2005;
    assign _1997 = ~ f_chgmask3;
    assign _1996 = f_changed & f_watch;
    assign _1998 = _1996 & _1997;
    assign _2000 = _1998 == _2256;
    assign _2007 = _2000 & _2006;
    assign _1995 = ~ f_late;
    assign _2008 = _1995 | _2007;
    assign _1990 = f_chgmask3 & f_multi_eff;
    assign _1992 = _1990 == _2256;
    assign _1983 = _1929 == _4551;
    assign _1978 = 16'b0000000000000000;
    assign _1979 = _1929 == _1978;
    assign _1980 = _1979 & _1961;
    assign _1977 = _1816 == _1918;
    assign _1981 = _1977 | _1980;
    assign _1984 = _1815 ? _1983 : _1981;
    assign _1976 = _1279 == _3149;
    assign _1985 = _1976 | _1984;
    assign _1973 = _1929 == _4551;
    assign _1969 = _1929 == _1978;
    assign _1970 = _1969 & _1961;
    assign _1967 = _1816 == _1918;
    assign _1971 = _1967 | _1970;
    assign _1974 = _1815 ? _1973 : _1971;
    assign _1965 = _1893 == _4551;
    assign _1960 = { _4571,
                     f_adjage3 };
    assign _1961 = _1813 < _1960;
    assign _1951 = _1893 == _1978;
    assign _1962 = _1951 & _1961;
    assign _1949 = _1816 == _1886;
    assign _1963 = _1949 | _1962;
    assign _1966 = _1815 ? _1965 : _1963;
    assign _1948 = f_slot ? _215 : _217;
    always @* begin
        case (_1948)
        0:
            _1986 = vdd;
        1:
            _1986 = _1966;
        2:
            _1986 = _1974;
        default:
            _1986 = _1985;
        endcase
    end
    assign _1946 = _1929 == _4551;
    assign _1944 = ~ _1240;
    assign _1947 = _1944 | _1946;
    assign _1987 = _1947 | _1986;
    assign _1937 = _1328[61:61];
    assign _1936 = _1934 == _3149;
    assign _1938 = _1936 & _1937;
    assign _1939 = _1938 & f_tx_last;
    assign _1940 = ~ _1939;
    assign _1934 = _1328[60:57];
    always @* begin
        case (_1934)
        0:
            _1941 = _1940;
        1:
            _1941 = _1081;
        2:
            _1941 = _1082;
        3:
            _1941 = _1083;
        4:
            _1941 = _1095;
        5:
            _1941 = _1102;
        6:
            _1941 = f_flag6;
        7:
            _1941 = f_match_a;
        8:
            _1941 = _1153;
        9:
            _1941 = _1161;
        10:
            _1941 = _1169;
        11:
            _1941 = _1177;
        12:
            _1941 = _1187;
        13:
            _1941 = f_flag13;
        14:
            _1941 = _1222;
        default:
            _1941 = f_flag15;
        endcase
    end
    assign _1942 = _1941 ^ _1937;
    assign _1926 = { _1922,
                     gnd };
    assign _1925 = { gnd,
                     _1922 };
    assign _1927 = _1889 ? _1926 : _1925;
    assign _1923 = 15'b111111111111111;
    assign _1922 = _1328[37:23];
    assign _1924 = _1922 == _1923;
    assign _1929 = _1924 ? _4551 : _1927;
    assign _1931 = _1929 == _4551;
    assign _1916 = 17'b00000000000000000;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1917 <= _1916;
        else
            _1917 <= _1914;
    end
    assign _1906 = { _1902,
                     gnd };
    assign _1905 = { gnd,
                     _1902 };
    assign _1907 = _1822 ? _1906 : _1905;
    assign _1901 = _725[65:51];
    assign _1900 = _628[65:51];
    assign _1898 = f_beat == _3167;
    assign _1899 = _717 & _1898;
    assign _1902 = _1899 ? _1901 : _1900;
    assign _1904 = _1902 == _1923;
    assign _1909 = _1904 ? _4551 : _1907;
    assign _1910 = { gnd,
                     _1909 };
    assign _1911 = _1910 + _1878;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1914 <= _1916;
        else
            _1914 <= _1911;
    end
    assign _1918 = _648 ? _1917 : _1914;
    assign _1919 = _1918 < _1816;
    assign _1920 = ~ _1919;
    assign _1892 = { _1890,
                     gnd };
    assign _1890 = _1328[22:8];
    assign _1891 = { gnd,
                     _1890 };
    assign _1889 = _1328[38:38];
    assign _1893 = _1889 ? _1892 : _1891;
    assign _1895 = _1893 == _1978;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1885 <= _1916;
        else
            _1885 <= _1882;
    end
    assign _1833 = 14'b00000000000000;
    assign _1878 = { _1833,
                     _1877 };
    assign _1830 = { _1828,
                     gnd };
    assign _1827 = _725[50:36];
    assign _1826 = _628[50:36];
    assign _1824 = f_beat == _3167;
    assign _1825 = _717 & _1824;
    assign _1828 = _1825 ? _1827 : _1826;
    assign _1829 = { gnd,
                     _1828 };
    assign _1821 = _725[66:66];
    assign _1820 = _628[66:66];
    assign _1818 = f_beat == _3167;
    assign _1819 = _717 & _1818;
    assign _1822 = _1819 ? _1821 : _1820;
    assign _1831 = _1822 ? _1830 : _1829;
    assign _1832 = { gnd,
                     _1831 };
    assign _1879 = _1832 + _1878;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1882 <= _1916;
        else
            _1882 <= _1879;
    end
    assign _1886 = _648 ? _1885 : _1882;
    assign _1816 = { gnd,
                     _1813 };
    assign _1887 = _1816 < _1886;
    assign _1888 = ~ _1887;
    assign _1896 = _1888 | _1895;
    assign _1921 = _1896 & _1920;
    assign _1812 = _1328[56:55];
    always @* begin
        case (_1812)
        0:
            _1813 = f_clk0;
        1:
            _1813 = _603;
        2:
            _1813 = _280;
        default:
            _1813 = _280;
        endcase
    end
    assign _1815 = _1813 == _4551;
    assign _1932 = _1815 ? _1931 : _1921;
    assign _1806 = f_changed_all & f_chgmask3;
    assign _1808 = _1806 == _2256;
    assign _1809 = ~ _1808;
    assign _1805 = f_chgmask3 == _2256;
    assign _1810 = _1805 | _1809;
    assign _1799 = _1328[46:39];
    assign _1797 = _1328[54:47];
    assign _1798 = f_pins_s ^ _1797;
    assign _1800 = _1798 & _1799;
    assign _1802 = _1800 == _2256;
    assign _1803 = f_valid3 & _1802;
    assign _1811 = _1803 & _1810;
    assign _1933 = _1811 & _1932;
    assign _1943 = _1933 & _1942;
    assign _1988 = _1943 & _1987;
    assign _1989 = f_in_eval & _1988;
    assign _1993 = _1989 & _1992;
    assign _1994 = _1993 & _1352;
    assign f_fire3 = _1994 & _2008;
    assign _1363 = _1362 == _618;
    assign _1364 = ~ _1363;
    assign _1361 = f_chgmask0 == _2256;
    assign _1365 = _1361 | _1364;
    assign _1356 = ~ f_chgmask0;
    assign _1355 = f_changed & f_watch;
    assign _1357 = _1355 & _1356;
    assign _1359 = _1357 == _2256;
    assign _1366 = _1359 & _1365;
    assign _1354 = ~ f_late;
    assign _1367 = _1354 | _1366;
    assign _1297 = f_chgmask0 & f_multi_eff;
    assign _1299 = _1297 == _2256;
    assign _1288 = _1068 == _4551;
    assign _1284 = _1068 == _1978;
    assign _1285 = _1284 & _1258;
    assign _1282 = _711 == _1057;
    assign _1286 = _1282 | _1285;
    assign _1289 = _709 ? _1288 : _1286;
    assign _1281 = _1279 == _3149;
    assign _1290 = _1281 | _1289;
    assign _1270 = _1068 == _4551;
    assign _1266 = _1068 == _1978;
    assign _1267 = _1266 & _1258;
    assign _1264 = _711 == _1057;
    assign _1268 = _1264 | _1267;
    assign _1271 = _709 ? _1270 : _1268;
    assign _1262 = _1032 == _4551;
    assign _1257 = { _4571,
                     f_adjage0 };
    assign _1258 = _707 < _1257;
    assign _1248 = _1032 == _1978;
    assign _1259 = _1248 & _1258;
    assign _1246 = _711 == _1025;
    assign _1260 = _1246 | _1259;
    assign _1263 = _709 ? _1262 : _1260;
    assign _1245 = f_slot ? _215 : _217;
    always @* begin
        case (_1245)
        0:
            _1291 = vdd;
        1:
            _1291 = _1263;
        2:
            _1291 = _1271;
        default:
            _1291 = _1290;
        endcase
    end
    assign _1243 = _1068 == _4551;
    assign _1241 = ~ _1240;
    assign _1244 = _1241 | _1243;
    assign _1292 = _1244 | _1291;
    assign _1076 = _664[61:61];
    assign _1075 = _1073 == _3149;
    assign _1077 = _1075 & _1076;
    assign _1078 = _1077 & f_tx_last;
    assign _1079 = ~ _1078;
    assign _1073 = _664[60:57];
    always @* begin
        case (_1073)
        0:
            _1236 = _1079;
        1:
            _1236 = _1081;
        2:
            _1236 = _1082;
        3:
            _1236 = _1083;
        4:
            _1236 = _1095;
        5:
            _1236 = _1102;
        6:
            _1236 = f_flag6;
        7:
            _1236 = f_match_a;
        8:
            _1236 = _1153;
        9:
            _1236 = _1161;
        10:
            _1236 = _1169;
        11:
            _1236 = _1177;
        12:
            _1236 = _1187;
        13:
            _1236 = f_flag13;
        14:
            _1236 = _1222;
        default:
            _1236 = f_flag15;
        endcase
    end
    assign _1237 = _1236 ^ _1076;
    assign _1065 = { _1061,
                     gnd };
    assign _1064 = { gnd,
                     _1061 };
    assign _1066 = _1028 ? _1065 : _1064;
    assign _1061 = _664[37:23];
    assign _1063 = _1061 == _1923;
    assign _1068 = _1063 ? _4551 : _1066;
    assign _1070 = _1068 == _4551;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1056 <= _1916;
        else
            _1056 <= _1053;
    end
    assign _1045 = { _1041,
                     gnd };
    assign _1044 = { gnd,
                     _1041 };
    assign _1046 = _727 ? _1045 : _1044;
    assign _1040 = _725[93:79];
    assign _1039 = _595[93:79];
    assign _1037 = f_beat == _3176;
    assign _1038 = _717 & _1037;
    assign _1041 = _1038 ? _1040 : _1039;
    assign _1043 = _1041 == _1923;
    assign _1048 = _1043 ? _4551 : _1046;
    assign _1049 = { gnd,
                     _1048 };
    assign _1050 = _1049 + _1017;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1053 <= _1916;
        else
            _1053 <= _1050;
    end
    assign _1057 = _648 ? _1056 : _1053;
    assign _1058 = _1057 < _711;
    assign _1059 = ~ _1058;
    assign _1031 = { _1029,
                     gnd };
    assign _1029 = _664[22:8];
    assign _1030 = { gnd,
                     _1029 };
    assign _1028 = _664[38:38];
    assign _1032 = _1028 ? _1031 : _1030;
    assign _1034 = _1032 == _1978;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1024 <= _1916;
        else
            _1024 <= _1021;
    end
    assign _1017 = { _1833,
                     _1016 };
    assign _735 = { _733,
                    gnd };
    assign _732 = _725[78:64];
    assign _731 = _595[78:64];
    assign _729 = f_beat == _3176;
    assign _730 = _717 & _729;
    assign _733 = _730 ? _732 : _731;
    assign _734 = { gnd,
                    _733 };
    assign _726 = _725[94:94];
    assign _721 = _595[94:94];
    assign _719 = f_beat == _3176;
    assign _720 = _717 & _719;
    assign _727 = _720 ? _726 : _721;
    assign _736 = _727 ? _735 : _734;
    assign _737 = { gnd,
                    _736 };
    assign _1018 = _737 + _1017;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1021 <= _1916;
        else
            _1021 <= _1018;
    end
    assign _1025 = _648 ? _1024 : _1021;
    assign _711 = { gnd,
                    _707 };
    assign _1026 = _711 < _1025;
    assign _1027 = ~ _1026;
    assign _1035 = _1027 | _1034;
    assign _1060 = _1035 & _1059;
    assign _706 = _664[56:55];
    always @* begin
        case (_706)
        0:
            _707 = f_clk0;
        1:
            _707 = _603;
        2:
            _707 = _280;
        default:
            _707 = _280;
        endcase
    end
    assign _709 = _707 == _4551;
    assign _1071 = _709 ? _1070 : _1060;
    assign _700 = f_changed_all & f_chgmask0;
    assign _702 = _700 == _2256;
    assign _703 = ~ _702;
    assign _685 = f_chgmask0 == _2256;
    assign _704 = _685 | _703;
    assign _678 = _664[46:39];
    assign _676 = _664[54:47];
    assign _677 = f_pins_s ^ _676;
    assign _679 = _677 & _678;
    assign _681 = _679 == _2256;
    assign _666 = 6'b000000;
    assign _8962 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8963 <= _8962;
        else
            _8963 <= _3212;
    end
    assign _8959 = _8955 ? _725 : _628;
    assign _8955 = f_beat == _3167;
    assign _8956 = _8955 ? _725 : _628;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8950 <= _3178;
        else
            _8950 <= _8947;
    end
    assign _8941 = f_beat + _3176;
    assign _8937 = _6059 ? _3178 : _8931;
    assign _8932 = f_policy == _3207;
    assign _8934 = _8932 ? _3178 : _8931;
    assign _8930 = f_beat + _3176;
    assign _8931 = f_late ? _8930 : f_beat;
    assign _4101 = f_changed_all & f_watch;
    assign _4103 = _4101 == _2256;
    assign _4104 = ~ _4103;
    assign _4099 = ~ _2010;
    assign _4097 = ~ f_late;
    assign _4098 = f_in_eval & _4097;
    assign _4100 = _4098 & _4099;
    assign f_unexp_now = _4100 & _4104;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6049 <= _3144;
        else
            _6049 <= _6046;
    end
    assign _6038 = ~ f_amb_now;
    assign _6039 = _4096 & _6038;
    assign _6041 = _6039 ? _3187 : _6037;
    assign _6042 = _2010 ? _6037 : _6041;
    assign _6037 = f_act_en ? _3144 : _210;
    assign _6035 = _633 == _3207;
    assign _6043 = _6035 ? _6042 : _6037;
    assign _209 = _6043;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6046 <= _3144;
        else
            _6046 <= _209;
    end
    assign _6050 = _648 ? _6049 : _6046;
    assign _210 = _6050;
    assign _4095 = ~ _210;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8925 <= _1978;
        else
            _8925 <= _8922;
    end
    assign _8916 = { _4571,
                     _7054 };
    assign _8912 = f_pre_fix & f_tick;
    assign _8911 = 15'b000000000000000;
    assign _8913 = { _8911,
                     _8912 };
    assign _8908 = 16'b0000000000000001;
    assign _8909 = f_clk0 + _8908;
    assign _8905 = f_clk0 == _4551;
    assign _8906 = ~ _8905;
    assign _8907 = f_tick & _8906;
    assign _8910 = _8907 ? _8909 : f_clk0;
    assign _8902 = f_ent_rst[0:0];
    assign _8903 = f_pre_fix & _8902;
    assign _8914 = _8903 ? _8913 : _8910;
    assign _7034 = f_rec[18:16];
    assign _7032 = _1328[84:82];
    assign _7031 = _1316[84:82];
    assign _7030 = _1307[84:82];
    assign _7029 = _664[84:82];
    assign _1790 = _1789 == _618;
    assign _1791 = ~ _1790;
    assign _1788 = f_chgmask2 == _2256;
    assign _1792 = _1788 | _1791;
    assign _1783 = ~ f_chgmask2;
    assign _1782 = f_changed & f_watch;
    assign _1784 = _1782 & _1783;
    assign _1786 = _1784 == _2256;
    assign _1793 = _1786 & _1792;
    assign _1781 = ~ f_late;
    assign _1794 = _1781 | _1793;
    assign _1776 = f_chgmask2 & f_multi_eff;
    assign _1778 = _1776 == _2256;
    assign _1769 = _1715 == _4551;
    assign _1765 = _1715 == _1978;
    assign _1766 = _1765 & _1747;
    assign _1763 = _1602 == _1704;
    assign _1767 = _1763 | _1766;
    assign _1770 = _1601 ? _1769 : _1767;
    assign _1762 = _1279 == _3149;
    assign _1771 = _1762 | _1770;
    assign _1759 = _1715 == _4551;
    assign _1755 = _1715 == _1978;
    assign _1756 = _1755 & _1747;
    assign _1753 = _1602 == _1704;
    assign _1757 = _1753 | _1756;
    assign _1760 = _1601 ? _1759 : _1757;
    assign _1751 = _1679 == _4551;
    assign _1746 = { _4571,
                     f_adjage2 };
    assign _1747 = _1599 < _1746;
    assign _1737 = _1679 == _1978;
    assign _1748 = _1737 & _1747;
    assign _1735 = _1602 == _1672;
    assign _1749 = _1735 | _1748;
    assign _1752 = _1601 ? _1751 : _1749;
    assign _1734 = f_slot ? _215 : _217;
    always @* begin
        case (_1734)
        0:
            _1772 = vdd;
        1:
            _1772 = _1752;
        2:
            _1772 = _1760;
        default:
            _1772 = _1771;
        endcase
    end
    assign _1732 = _1715 == _4551;
    assign _1730 = ~ _1240;
    assign _1733 = _1730 | _1732;
    assign _1773 = _1733 | _1772;
    assign _1723 = _1316[61:61];
    assign _1722 = _1720 == _3149;
    assign _1724 = _1722 & _1723;
    assign _1725 = _1724 & f_tx_last;
    assign _1726 = ~ _1725;
    assign _1720 = _1316[60:57];
    always @* begin
        case (_1720)
        0:
            _1727 = _1726;
        1:
            _1727 = _1081;
        2:
            _1727 = _1082;
        3:
            _1727 = _1083;
        4:
            _1727 = _1095;
        5:
            _1727 = _1102;
        6:
            _1727 = f_flag6;
        7:
            _1727 = f_match_a;
        8:
            _1727 = _1153;
        9:
            _1727 = _1161;
        10:
            _1727 = _1169;
        11:
            _1727 = _1177;
        12:
            _1727 = _1187;
        13:
            _1727 = f_flag13;
        14:
            _1727 = _1222;
        default:
            _1727 = f_flag15;
        endcase
    end
    assign _1728 = _1727 ^ _1723;
    assign _1712 = { _1708,
                     gnd };
    assign _1711 = { gnd,
                     _1708 };
    assign _1713 = _1675 ? _1712 : _1711;
    assign _1708 = _1316[37:23];
    assign _1710 = _1708 == _1923;
    assign _1715 = _1710 ? _4551 : _1713;
    assign _1717 = _1715 == _4551;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1703 <= _1916;
        else
            _1703 <= _1700;
    end
    assign _1692 = { _1688,
                     gnd };
    assign _1691 = { gnd,
                     _1688 };
    assign _1693 = _1608 ? _1692 : _1691;
    assign _1687 = _725[93:79];
    assign _1686 = _282[93:79];
    assign _1684 = f_beat == _3171;
    assign _1685 = _717 & _1684;
    assign _1688 = _1685 ? _1687 : _1686;
    assign _1690 = _1688 == _1923;
    assign _1695 = _1690 ? _4551 : _1693;
    assign _1696 = { gnd,
                     _1695 };
    assign _1697 = _1696 + _1664;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1700 <= _1916;
        else
            _1700 <= _1697;
    end
    assign _1704 = _648 ? _1703 : _1700;
    assign _1705 = _1704 < _1602;
    assign _1706 = ~ _1705;
    assign _1678 = { _1676,
                     gnd };
    assign _1676 = _1316[22:8];
    assign _1677 = { gnd,
                     _1676 };
    assign _1675 = _1316[38:38];
    assign _1679 = _1675 ? _1678 : _1677;
    assign _1681 = _1679 == _1978;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1671 <= _1916;
        else
            _1671 <= _1668;
    end
    assign _1664 = { _1833,
                     _1663 };
    assign _1616 = { _1614,
                     gnd };
    assign _1613 = _725[78:64];
    assign _1612 = _282[78:64];
    assign _1610 = f_beat == _3171;
    assign _1611 = _717 & _1610;
    assign _1614 = _1611 ? _1613 : _1612;
    assign _1615 = { gnd,
                     _1614 };
    assign _1607 = _725[94:94];
    assign _1606 = _282[94:94];
    assign _1604 = f_beat == _3171;
    assign _1605 = _717 & _1604;
    assign _1608 = _1605 ? _1607 : _1606;
    assign _1617 = _1608 ? _1616 : _1615;
    assign _1618 = { gnd,
                     _1617 };
    assign _1665 = _1618 + _1664;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1668 <= _1916;
        else
            _1668 <= _1665;
    end
    assign _1672 = _648 ? _1671 : _1668;
    assign _1602 = { gnd,
                     _1599 };
    assign _1673 = _1602 < _1672;
    assign _1674 = ~ _1673;
    assign _1682 = _1674 | _1681;
    assign _1707 = _1682 & _1706;
    assign _1598 = _1316[56:55];
    always @* begin
        case (_1598)
        0:
            _1599 = f_clk0;
        1:
            _1599 = _603;
        2:
            _1599 = _280;
        default:
            _1599 = _280;
        endcase
    end
    assign _1601 = _1599 == _4551;
    assign _1718 = _1601 ? _1717 : _1707;
    assign _1592 = f_changed_all & f_chgmask2;
    assign _1594 = _1592 == _2256;
    assign _1595 = ~ _1594;
    assign _1591 = f_chgmask2 == _2256;
    assign _1596 = _1591 | _1595;
    assign _1585 = _1316[46:39];
    assign _1583 = _1316[54:47];
    assign _1584 = f_pins_s ^ _1583;
    assign _1586 = _1584 & _1585;
    assign _1588 = _1586 == _2256;
    assign _1589 = f_valid2 & _1588;
    assign _1597 = _1589 & _1596;
    assign _1719 = _1597 & _1718;
    assign _1729 = _1719 & _1728;
    assign _1774 = _1729 & _1773;
    assign _1775 = f_in_eval & _1774;
    assign _1779 = _1775 & _1778;
    assign _1780 = _1779 & _1352;
    assign f_fire2 = _1780 & _1794;
    assign _2018 = f_fire2 ? _3207 : _2416;
    assign _1576 = _1575 == _618;
    assign _1577 = ~ _1576;
    assign _1574 = f_chgmask1 == _2256;
    assign _1578 = _1574 | _1577;
    assign _1569 = ~ f_chgmask1;
    assign _1568 = f_changed & f_watch;
    assign _1570 = _1568 & _1569;
    assign _1572 = _1570 == _2256;
    assign _1579 = _1572 & _1578;
    assign _1567 = ~ f_late;
    assign _1580 = _1567 | _1579;
    assign _1351 = _1340 == _2256;
    assign _1348 = f_policy == _2318;
    assign _1334 = ~ f_late;
    assign _1331 = _1329 == _666;
    assign _1332 = ~ _1331;
    assign _1333 = _1332 & _712;
    assign f_valid3 = _1333 & _1334;
    assign _1338 = f_valid3 ? f_chgmask3 : _2256;
    assign _1322 = ~ f_late;
    assign _1319 = _1317 == _666;
    assign _1320 = ~ _1319;
    assign _1321 = _1320 & _712;
    assign f_valid2 = _1321 & _1322;
    assign _1326 = f_valid2 ? f_chgmask2 : _2256;
    assign _1314 = f_valid1 ? f_chgmask1 : _2256;
    assign _1305 = f_valid0 ? f_chgmask0 : _2256;
    assign _1306 = f_watch | _1305;
    assign _1315 = _1306 | _1314;
    assign _1327 = _1315 | _1326;
    assign f_relevant = _1327 | _1338;
    assign _1340 = f_multi_eff & f_relevant;
    assign _1342 = _1340 == _2256;
    assign _1343 = ~ _1342;
    assign _1301 = ~ f_late;
    assign _1302 = f_in_eval & _1301;
    assign f_amb_now = _1302 & _1343;
    assign _1345 = ~ f_amb_now;
    assign _1349 = _1345 | _1348;
    assign _1352 = f_late ? _1351 : _1349;
    assign _1295 = f_changed & f_chg_now;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6072 <= _2256;
        else
            _6072 <= _6069;
    end
    assign _6061 = _6059 ? _2256 : _6056;
    assign _6054 = f_changed & f_chg_now;
    assign _6055 = _212 | _6054;
    assign _6056 = f_late ? _6055 : _2256;
    assign _6062 = _2010 ? _6061 : _6056;
    assign _6052 = _633 == _3207;
    assign _6063 = _6052 ? _6062 : _212;
    assign _6051 = _633 == _2318;
    assign _6064 = _6051 ? _6055 : _6063;
    assign _6066 = f_start_ok ? _2256 : _6064;
    assign _211 = _6066;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6069 <= _2256;
        else
            _6069 <= _211;
    end
    assign _6073 = _648 ? _6072 : _6069;
    assign _212 = _6073;
    assign f_multi_eff = _212 | _1295;
    assign _1562 = f_chgmask1 & f_multi_eff;
    assign _1564 = _1562 == _2256;
    assign _1555 = _1501 == _4551;
    assign _1551 = _1501 == _1978;
    assign _1552 = _1551 & _1533;
    assign _1549 = _1388 == _1490;
    assign _1553 = _1549 | _1552;
    assign _1556 = _1387 ? _1555 : _1553;
    assign _1277 = _1274[7:4];
    assign _1276 = _1274[15:12];
    assign _1278 = _1276 ^ _1277;
    assign _1272 = 16'b1010110011100001;
    assign _6078 = _1274[10:10];
    assign _6077 = _1274[12:12];
    assign _6079 = _6077 ^ _6078;
    assign _6076 = _1274[13:13];
    assign _6080 = _6076 ^ _6079;
    assign _6075 = _1274[15:15];
    assign _6081 = _6075 ^ _6080;
    assign _6074 = _1274[14:0];
    assign _6082 = { _6074,
                     _6081 };
    assign _213 = _6082;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1274 <= _1272;
        else
            _1274 <= _213;
    end
    assign _1275 = _1274[3:0];
    assign _1279 = f_slot ? _1278 : _1275;
    assign _1548 = _1279 == _3149;
    assign _1557 = _1548 | _1556;
    assign _1545 = _1501 == _4551;
    assign _1541 = _1501 == _1978;
    assign _1542 = _1541 & _1533;
    assign _1539 = _1388 == _1490;
    assign _1543 = _1539 | _1542;
    assign _1546 = _1387 ? _1545 : _1543;
    assign _1537 = _1465 == _4551;
    assign _1532 = { _4571,
                     f_adjage1 };
    assign _1533 = _1385 < _1532;
    assign _1523 = _1465 == _1978;
    assign _1534 = _1523 & _1533;
    assign _1521 = _1388 == _1458;
    assign _1535 = _1521 | _1534;
    assign _1538 = _1387 ? _1537 : _1535;
    assign _215 = host_stress_mode_b;
    assign _217 = host_stress_mode;
    assign _1520 = f_slot ? _215 : _217;
    always @* begin
        case (_1520)
        0:
            _1558 = vdd;
        1:
            _1558 = _1538;
        2:
            _1558 = _1546;
        default:
            _1558 = _1557;
        endcase
    end
    assign _1518 = _1501 == _4551;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6085 <= _3231;
        else
            if (f_slot)
                _6085 <= _223;
    end
    assign _218 = _6085;
    assign _6090 = ~ f_slot;
    assign _220 = host_role_b;
    assign _222 = host_role;
    assign _6086 = f_slot ? _220 : _222;
    assign _6087 = f_start_ok ? _6086 : _225;
    assign _223 = _6087;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6091 <= _3231;
        else
            if (_6090)
                _6091 <= _223;
    end
    assign _224 = _6091;
    assign _6092 = f_slot ? _218 : _224;
    assign _225 = _6092;
    assign _1240 = _225 == _3207;
    assign _1516 = ~ _1240;
    assign _1519 = _1516 | _1518;
    assign _1559 = _1519 | _1558;
    assign _227 = host_match_b;
    assign _1231 = f_rx_sr ^ _227;
    assign _1232 = _1231 & _246;
    assign _1234 = _1232 == _2256;
    assign _1226 = _585[3:3];
    assign _1227 = _1226 ^ f_slot;
    assign _1228 = _648 & _1227;
    assign _1229 = ~ _1228;
    assign _6096 = _3704 ? _3187 : _6094;
    assign _6094 = _3670 ? _3187 : _1225;
    assign _6097 = _3055 ? _6096 : _6094;
    assign _6099 = _3082 ? _3144 : _6097;
    assign _6101 = _3655 ? _3144 : _6099;
    assign _228 = _6101;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1225 <= _3144;
        else
            _1225 <= _228;
    end
    assign _1230 = _1225 & _1229;
    assign f_flag15 = _250 ? _1234 : _1230;
    assign _6619 = _6126[7:0];
    assign _6620 = _6619 == _6411;
    assign _6578 = _6126[7:0];
    assign _6579 = _6578 + _6411;
    assign _6580 = { _2256,
                     _6579 };
    assign _6574 = 16'b1010000000000001;
    assign _6572 = _6566[15:1];
    assign _6573 = { _3144,
                     _6572 };
    assign _6575 = _6573 ^ _6574;
    assign _6569 = _6566[15:1];
    assign _6570 = { _3144,
                     _6569 };
    assign _6562 = _6556[15:1];
    assign _6563 = { _3144,
                     _6562 };
    assign _6565 = _6563 ^ _6574;
    assign _6559 = _6556[15:1];
    assign _6560 = { _3144,
                     _6559 };
    assign _6552 = _6546[15:1];
    assign _6553 = { _3144,
                     _6552 };
    assign _6555 = _6553 ^ _6574;
    assign _6549 = _6546[15:1];
    assign _6550 = { _3144,
                     _6549 };
    assign _6542 = _6536[15:1];
    assign _6543 = { _3144,
                     _6542 };
    assign _6545 = _6543 ^ _6574;
    assign _6539 = _6536[15:1];
    assign _6540 = { _3144,
                     _6539 };
    assign _6532 = _6526[15:1];
    assign _6533 = { _3144,
                     _6532 };
    assign _6535 = _6533 ^ _6574;
    assign _6529 = _6526[15:1];
    assign _6530 = { _3144,
                     _6529 };
    assign _6522 = _6516[15:1];
    assign _6523 = { _3144,
                     _6522 };
    assign _6525 = _6523 ^ _6574;
    assign _6519 = _6516[15:1];
    assign _6520 = { _3144,
                     _6519 };
    assign _6512 = _6506[15:1];
    assign _6513 = { _3144,
                     _6512 };
    assign _6515 = _6513 ^ _6574;
    assign _6509 = _6506[15:1];
    assign _6510 = { _3144,
                     _6509 };
    assign _6502 = _6496[15:1];
    assign _6503 = { _3144,
                     _6502 };
    assign _6505 = _6503 ^ _6574;
    assign _6499 = _6496[15:1];
    assign _6500 = { _3144,
                     _6499 };
    assign _6495 = { _2256,
                     _6411 };
    assign _6496 = _6126 ^ _6495;
    assign _6497 = _6496[0:0];
    assign _6506 = _6497 ? _6505 : _6500;
    assign _6507 = _6506[0:0];
    assign _6516 = _6507 ? _6515 : _6510;
    assign _6517 = _6516[0:0];
    assign _6526 = _6517 ? _6525 : _6520;
    assign _6527 = _6526[0:0];
    assign _6536 = _6527 ? _6535 : _6530;
    assign _6537 = _6536[0:0];
    assign _6546 = _6537 ? _6545 : _6540;
    assign _6547 = _6546[0:0];
    assign _6556 = _6547 ? _6555 : _6550;
    assign _6557 = _6556[0:0];
    assign _6566 = _6557 ? _6565 : _6560;
    assign _6567 = _6566[0:0];
    assign _6576 = _6567 ? _6575 : _6570;
    assign _6490 = 8'b00000111;
    assign _6487 = _6482[6:0];
    assign _6489 = { _6487,
                     _3144 };
    assign _6491 = _6489 ^ _6490;
    assign _6484 = _6482[6:0];
    assign _6486 = { _6484,
                     _3144 };
    assign _6477 = _6472[6:0];
    assign _6479 = { _6477,
                     _3144 };
    assign _6481 = _6479 ^ _6490;
    assign _6474 = _6472[6:0];
    assign _6476 = { _6474,
                     _3144 };
    assign _6467 = _6462[6:0];
    assign _6469 = { _6467,
                     _3144 };
    assign _6471 = _6469 ^ _6490;
    assign _6464 = _6462[6:0];
    assign _6466 = { _6464,
                     _3144 };
    assign _6457 = _6452[6:0];
    assign _6459 = { _6457,
                     _3144 };
    assign _6461 = _6459 ^ _6490;
    assign _6454 = _6452[6:0];
    assign _6456 = { _6454,
                     _3144 };
    assign _6447 = _6442[6:0];
    assign _6449 = { _6447,
                     _3144 };
    assign _6451 = _6449 ^ _6490;
    assign _6444 = _6442[6:0];
    assign _6446 = { _6444,
                     _3144 };
    assign _6437 = _6432[6:0];
    assign _6439 = { _6437,
                     _3144 };
    assign _6441 = _6439 ^ _6490;
    assign _6434 = _6432[6:0];
    assign _6436 = { _6434,
                     _3144 };
    assign _6427 = _6422[6:0];
    assign _6429 = { _6427,
                     _3144 };
    assign _6431 = _6429 ^ _6490;
    assign _6424 = _6422[6:0];
    assign _6426 = { _6424,
                     _3144 };
    assign _6417 = _6412[6:0];
    assign _6419 = { _6417,
                     _3144 };
    assign _6421 = _6419 ^ _6490;
    assign _6414 = _6412[6:0];
    assign _6416 = { _6414,
                     _3144 };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6410 <= _2256;
        else
            _6410 <= _6407;
    end
    assign _6129 = _234[2:2];
    assign _6411 = _6129 ? _6410 : f_eng_d;
    assign _6128 = _6126[7:0];
    assign _6412 = _6128 ^ _6411;
    assign _6413 = _6412[7:7];
    assign _6422 = _6413 ? _6421 : _6416;
    assign _6423 = _6422[7:7];
    assign _6432 = _6423 ? _6431 : _6426;
    assign _6433 = _6432[7:7];
    assign _6442 = _6433 ? _6441 : _6436;
    assign _6443 = _6442[7:7];
    assign _6452 = _6443 ? _6451 : _6446;
    assign _6453 = _6452[7:7];
    assign _6462 = _6453 ? _6461 : _6456;
    assign _6463 = _6462[7:7];
    assign _6472 = _6463 ? _6471 : _6466;
    assign _6473 = _6472[7:7];
    assign _6482 = _6473 ? _6481 : _6476;
    assign _6483 = _6482[7:7];
    assign _6492 = _6483 ? _6491 : _6486;
    assign _6493 = { _2256,
                     _6492 };
    assign _6122 = _6103 == _3207;
    assign _6125 = _6122 ? _4551 : _1978;
    assign _6584 = _6103 == _3231;
    assign _6586 = _6584 ? _1978 : _6125;
    assign _6582 = _6117 ? _6581 : _3526;
    assign _6587 = _6106 ? _6586 : _6582;
    assign _229 = _6587;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3526 <= _1978;
        else
            _3526 <= _229;
    end
    assign _6610 = _6117 ? _3144 : _6120;
    assign _6606 = f_w_rx_pin[2:2];
    assign _6604 = f_w_rx_op == _3231;
    assign _6602 = _1220 & _2010;
    assign _6605 = _6602 & _6604;
    assign _6607 = _6605 & _6606;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6599 <= _3144;
        else
            _6599 <= _1220;
    end
    assign _6596 = _390 & _389;
    assign _6600 = _6596 & _6599;
    assign _6592 = _6591 & _1220;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6595 <= _3144;
        else
            _6595 <= _6592;
    end
    assign _6601 = _6595 | _6600;
    assign _6608 = _6601 | _6607;
    assign _6612 = _6608 ? _3187 : _6610;
    assign _6614 = _6106 ? _3144 : _6612;
    assign _230 = _6614;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6120 <= _3144;
        else
            _6120 <= _230;
    end
    assign _6126 = _6120 ? _6125 : _3526;
    always @* begin
        case (_6103)
        0:
            _6581 = _6126;
        1:
            _6581 = _6493;
        2:
            _6581 = _6576;
        default:
            _6581 = _6580;
        endcase
    end
    assign _6618 = _6581 == _1978;
    assign _6616 = _6103 == _2416;
    assign _6621 = _6616 ? _6620 : _6618;
    assign _6112 = f_act_en & _2271;
    assign _6113 = _6112 & _1220;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6116 <= _3144;
        else
            _6116 <= _6113;
    end
    assign _6108 = _2315 & _1220;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6111 <= _3144;
        else
            _6111 <= _6108;
    end
    assign _6107 = _234[2:2];
    assign _6117 = _6107 ? _6116 : _6111;
    assign _6622 = _6117 ? _6621 : _1216;
    assign _6103 = _234[1:0];
    assign _6105 = _6103 == _3231;
    assign _1217 = _585[5:5];
    assign _1218 = _1217 ^ f_slot;
    assign _1219 = _648 & _1218;
    assign _1220 = ~ _1219;
    assign _6102 = f_start_ok & _1220;
    assign _6106 = _6102 | _6105;
    assign _6624 = _6106 ? _3144 : _6622;
    assign _231 = _6624;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1216 <= _3144;
        else
            _1216 <= _231;
    end
    assign _1221 = _1216 & _1220;
    assign _1209 = _585[3:3];
    assign _1210 = _1209 ^ f_slot;
    assign _1211 = _648 & _1210;
    assign _1212 = ~ _1211;
    assign _6638 = _6636 ? _3187 : _1208;
    assign _6639 = _3056 ? _6638 : _1208;
    assign _6640 = _3704 ? _1208 : _6639;
    assign _6641 = _3055 ? _6640 : _1208;
    assign _6643 = _3082 ? _3144 : _6641;
    assign _6645 = _3655 ? _3144 : _6643;
    assign _232 = _6645;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1208 <= _3144;
        else
            _1208 <= _232;
    end
    assign _1213 = _1208 & _1212;
    assign _234 = host_crc_cfg;
    assign _1202 = _234[1:0];
    assign _1204 = _1202 == _3231;
    assign _1205 = ~ _1204;
    assign _1222 = _1205 ? _1221 : _1213;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6654 <= _2256;
        else
            _6654 <= _6651;
    end
    assign _6646 = _2315 ? _6184 : f_prev_rx;
    assign _6648 = f_start_ok ? _2256 : _6646;
    assign _235 = _6648;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6651 <= _2256;
        else
            _6651 <= _235;
    end
    assign _6655 = _648 ? _6654 : _6651;
    assign f_prev_rx = _6655;
    assign _1196 = ~ f_prev_rx;
    assign _1197 = f_rx_sr ^ _1196;
    assign _1198 = _1197 & _246;
    assign _1200 = _1198 == _2256;
    assign _1191 = _585[3:3];
    assign _1192 = _1191 ^ f_slot;
    assign _1193 = _648 & _1192;
    assign _1194 = ~ _1193;
    assign _6700 = 32'b11000111000001001101110101111011;
    assign _6701 = g_crc == _6700;
    assign _6695 = g_crc[31:16];
    assign _6696 = _6695 ^ _481;
    assign _6697 = _6696 & _479;
    assign _6699 = _6697 == _1978;
    assign _6702 = _477 ? _6701 : _6699;
    assign _6670 = _3695 == _6669;
    assign _6671 = ~ _6670;
    assign _6673 = _6664 ? _6672 : g_crc_bad;
    assign _6674 = _3056 ? _6673 : g_crc_bad;
    assign _6675 = _3704 ? g_crc_bad : _6674;
    assign _6676 = _3055 ? _6675 : g_crc_bad;
    assign _6678 = _3082 ? _3144 : _6676;
    assign _237 = _6678;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_crc_bad <= _3144;
        else
            g_crc_bad <= _237;
    end
    assign _6672 = g_crc_bad | _6671;
    assign _6689 = ~ _6672;
    assign _6687 = 6'b000001;
    assign _6688 = g_left == _6687;
    assign _6690 = _6688 ? _6689 : _1190;
    assign _6691 = _6664 ? _6690 : _1190;
    assign _6692 = _3056 ? _6691 : _1190;
    assign _6693 = _3704 ? _1190 : _6692;
    assign _6694 = _3055 ? _6693 : _1190;
    assign _6682 = ~ _3655;
    assign _6680 = ~ _3082;
    assign _6679 = g_rx_push & _495;
    assign _6681 = _6679 & _6680;
    assign _6683 = _6681 & _6682;
    assign _238 = _6683;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_resid_chk <= _3144;
        else
            g_resid_chk <= _238;
    end
    assign _6703 = g_resid_chk ? _6702 : _6694;
    assign _6705 = _3082 ? _3144 : _6703;
    assign _6707 = _3655 ? _3144 : _6705;
    assign _239 = _6707;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1190 <= _3144;
        else
            _1190 <= _239;
    end
    assign _1195 = _1190 & _1194;
    assign f_flag13 = _250 ? _1200 : _1195;
    assign _1183 = _585[3:3];
    assign _1184 = _1183 ^ f_slot;
    assign _1185 = _648 & _1184;
    assign _1186 = ~ _1185;
    assign _1187 = _1182 & _1186;
    assign _1173 = _585[2:2];
    assign _1174 = _1173 ^ f_slot;
    assign _1175 = _648 & _1174;
    assign _1176 = ~ _1175;
    assign _6711 = _3632 ? _3187 : _6709;
    assign _6709 = _3598 ? _3187 : _1172;
    assign _6712 = _2697 ? _6711 : _6709;
    assign _6714 = _2724 ? _3144 : _6712;
    assign _6716 = _3583 ? _3144 : _6714;
    assign _240 = _6716;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1172 <= _3144;
        else
            _1172 <= _240;
    end
    assign _1177 = _1172 & _1176;
    assign _1165 = _585[2:2];
    assign _1166 = _1165 ^ f_slot;
    assign _1167 = _648 & _1166;
    assign _1168 = ~ _1167;
    assign _6730 = _6728 ? _3187 : _1164;
    assign _6731 = _2698 ? _6730 : _1164;
    assign _6732 = _3632 ? _1164 : _6731;
    assign _6733 = _2697 ? _6732 : _1164;
    assign _6735 = _2724 ? _3144 : _6733;
    assign _6737 = _3583 ? _3144 : _6735;
    assign _241 = _6737;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1164 <= _3144;
        else
            _1164 <= _241;
    end
    assign _1169 = _1164 & _1168;
    assign _1157 = _585[2:2];
    assign _1158 = _1157 ^ f_slot;
    assign _1159 = _648 & _1158;
    assign _1160 = ~ _1159;
    assign _6783 = g_crc_0 == _6700;
    assign _6777 = g_crc_0[31:16];
    assign _6778 = _6777 ^ _546;
    assign _6779 = _6778 & _544;
    assign _6781 = _6779 == _1978;
    assign _6784 = _542 ? _6783 : _6781;
    assign _6752 = _3623 == _6751;
    assign _6753 = ~ _6752;
    assign _6755 = _6746 ? _6754 : g_crc_bad_0;
    assign _6756 = _2698 ? _6755 : g_crc_bad_0;
    assign _6757 = _3632 ? g_crc_bad_0 : _6756;
    assign _6758 = _2697 ? _6757 : g_crc_bad_0;
    assign _6760 = _2724 ? _3144 : _6758;
    assign _242 = _6760;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_crc_bad_0 <= _3144;
        else
            g_crc_bad_0 <= _242;
    end
    assign _6754 = g_crc_bad_0 | _6753;
    assign _6771 = ~ _6754;
    assign _6770 = g_left_0 == _6687;
    assign _6772 = _6770 ? _6771 : _1156;
    assign _6773 = _6746 ? _6772 : _1156;
    assign _6774 = _2698 ? _6773 : _1156;
    assign _6775 = _3632 ? _1156 : _6774;
    assign _6776 = _2697 ? _6775 : _1156;
    assign _6764 = ~ _3583;
    assign _6762 = ~ _2724;
    assign _6761 = g_rx_push_0 & _562;
    assign _6763 = _6761 & _6762;
    assign _6765 = _6763 & _6764;
    assign _243 = _6765;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_resid_chk_0 <= _3144;
        else
            g_resid_chk_0 <= _243;
    end
    assign _6785 = g_resid_chk_0 ? _6784 : _6776;
    assign _6787 = _2724 ? _3144 : _6785;
    assign _6789 = _3583 ? _3144 : _6787;
    assign _244 = _6789;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1156 <= _3144;
        else
            _1156 <= _244;
    end
    assign _1161 = _1156 & _1160;
    assign _1149 = _585[2:2];
    assign _1150 = _1149 ^ f_slot;
    assign _1151 = _648 & _1150;
    assign _1152 = ~ _1151;
    assign _1153 = _1148 & _1152;
    assign _246 = host_match_mask;
    assign _1139 = 8'b11111110;
    assign _1140 = _250 ? _246 : _1139;
    assign _248 = host_match_addr;
    assign _1135 = _248[6:0];
    assign _1136 = { _1135,
                     gnd };
    assign _250 = host_match8;
    assign _1137 = _250 ? _248 : _1136;
    assign _1138 = f_rx_sr ^ _1137;
    assign _1141 = _1138 & _1140;
    assign f_match_a = _1141 == _2256;
    assign _1131 = _252[7:7];
    assign _1129 = _252[6:6];
    assign _1127 = _252[5:5];
    assign _1125 = _252[4:4];
    assign _1123 = _252[3:3];
    assign _1121 = _252[2:2];
    assign _1119 = _252[1:1];
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6863 <= _2256;
        else
            _6863 <= _6860;
    end
    assign _6806 = f_w_rx_op == _3207;
    assign _6804 = f_w_rx_op == _2318;
    assign _6807 = _6804 | _6806;
    assign _6808 = _2010 & _6807;
    assign _6855 = _6808 ? _6854 : _2256;
    assign _6857 = _6802 ? _2256 : _6855;
    assign _251 = _6857;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6860 <= _2256;
        else
            _6860 <= _251;
    end
    assign _6864 = _648 ? _6863 : _6860;
    assign _252 = _6864;
    assign _1118 = _252[0:0];
    assign _1120 = _1118 ^ _1119;
    assign _1122 = _1120 ^ _1121;
    assign _1124 = _1122 ^ _1123;
    assign _1126 = _1124 ^ _1125;
    assign _1128 = _1126 ^ _1127;
    assign _1130 = _1128 ^ _1129;
    assign _1132 = _1130 ^ _1131;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6872 <= _3144;
        else
            _6872 <= _6869;
    end
    assign _6798 = ~ _2303;
    assign _6796 = f_w_rx_pin[1:1];
    assign _6795 = f_w_rx_op == _2416;
    assign _6797 = _6795 & _6796;
    assign _6799 = _6797 & _6798;
    assign _6792 = f_w_rx_pin[2:2];
    assign _6791 = f_w_rx_op == _3231;
    assign _6793 = _6791 & _6792;
    assign _6800 = _6793 | _6799;
    assign _6801 = _2010 & _6800;
    assign _6802 = f_start_ok | _6801;
    assign _6866 = _6802 ? _3144 : _1133;
    assign _253 = _6866;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6869 <= _3144;
        else
            _6869 <= _253;
    end
    assign _6873 = _648 ? _6872 : _6869;
    assign _254 = _6873;
    assign _1133 = _254 ^ _1132;
    assign _1116 = f_rx_sr[7:7];
    assign _1114 = f_rx_sr[6:6];
    assign _1112 = f_rx_sr[5:5];
    assign _1110 = f_rx_sr[4:4];
    assign _1108 = f_rx_sr[3:3];
    assign _1106 = f_rx_sr[2:2];
    assign _1104 = f_rx_sr[1:1];
    assign _1103 = f_rx_sr[0:0];
    assign _1105 = _1103 ^ _1104;
    assign _1107 = _1105 ^ _1106;
    assign _1109 = _1107 ^ _1108;
    assign _1111 = _1109 ^ _1110;
    assign _1113 = _1111 ^ _1112;
    assign _1115 = _1113 ^ _1114;
    assign _1117 = _1115 ^ _1116;
    assign _256 = host_par_run;
    assign f_flag6 = _256 ? _1133 : _1117;
    assign _6915 = f_rx_used + _6687;
    assign _6913 = f_rx_used - _6687;
    assign _6916 = _5363 ? _6915 : _6913;
    assign _6909 = f_rx_rc - _6687;
    assign _6910 = _5377 ? _6909 : f_rx_rc;
    assign _6905 = ~ _391;
    assign _6899 = ~ f_eng_push;
    assign _6900 = _6882 & _6899;
    assign _6888 = _6882 & f_eng_push;
    assign _6887 = _6886 | _6882;
    assign _6889 = _3823 ? _6888 : _6887;
    assign _6878 = ~ _3823;
    assign _6883 = _6878 & _6882;
    assign _6890 = f_eng_wait ? _6889 : _6883;
    assign _6875 = ~ f_eng_push;
    assign _6874 = ~ f_eng_wait;
    assign _6876 = _6874 & _6875;
    assign _6877 = _391 | _6876;
    assign _6892 = _6877 ? _3144 : _6890;
    assign _257 = _6892;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6886 <= _3144;
        else
            _6886 <= _257;
    end
    assign _6901 = _6886 | _6900;
    assign _6898 = f_eng_wait & _3823;
    assign _6902 = _6898 & _6901;
    assign _6895 = ~ f_eng_push;
    assign _6896 = _6895 | _3823;
    assign _6590 = f_w_rx_pin[1:1];
    assign _6588 = ~ f_entry_now;
    assign _6589 = _2306 & _6588;
    assign _6591 = _6589 & _6590;
    assign _6879 = _6591 & _1101;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6882 <= _3144;
        else
            _6882 <= _6879;
    end
    assign _6893 = ~ f_eng_wait;
    assign _6894 = _6893 & _6882;
    assign _6897 = _6894 & _6896;
    assign _6903 = _6897 | _6902;
    assign _258 = _6903;
    assign _6906 = _258 & _6905;
    assign _6904 = ~ _389;
    assign _6907 = _6904 | _6906;
    assign _6918 = _6907 ? _6917 : _6910;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6921 <= _666;
        else
            _6921 <= _6918;
    end
    assign f_rx_rc = _6921;
    assign _5359 = f_rx_rc == _666;
    assign _5376 = ~ _5359;
    assign _261 = host_rx_pop;
    assign _5377 = _261 & _5376;
    assign _5362 = ~ _391;
    assign _5360 = ~ _1097;
    assign _6928 = ~ _6927;
    assign _6924 = f_eng_wait | f_eng_push;
    assign _6922 = _3761 | _3776;
    assign _6923 = _3729 | _6922;
    assign _6925 = _6923 | _6924;
    assign _6929 = _6925 & _6928;
    assign f_rx_push = _6929;
    assign _5361 = f_rx_push & _5360;
    assign _5363 = _5361 & _5362;
    assign _6911 = _5363 ^ _5377;
    assign _6917 = _6911 ? _6916 : f_rx_used;
    assign _6930 = _391 ? _6910 : _6917;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6933 <= _666;
        else
            _6933 <= _6930;
    end
    assign f_rx_used = _6933;
    assign _1097 = f_rx_used == _4027;
    assign _1102 = _1097 & _1101;
    assign _1083 = f_rx_sr[0:0];
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6988 <= _2256;
        else
            _6988 <= _6985;
    end
    assign _6978 = f_tx_sr[7:1];
    assign _6979 = { vdd,
                     _6978 };
    assign _6974 = f_tx_sr[7:4];
    assign _6975 = { _3460,
                     _6974 };
    assign _6971 = f_tx_sr[7:2];
    assign _6972 = { _2416,
                     _6971 };
    assign _6968 = f_tx_sr[7:1];
    assign _6969 = { vdd,
                     _6968 };
    assign _2224 = f_w_rx_pin[1:0];
    assign _2217 = f_w_rx_op == _3231;
    assign _2225 = _2217 ? _2224 : _3231;
    always @* begin
        case (_2225)
        0:
            _6977 = _6969;
        1:
            _6977 = _6972;
        2:
            _6977 = _6975;
        default:
            _6977 = _3750;
        endcase
    end
    assign _6980 = f_entry_now ? _6979 : _6977;
    assign _6966 = _6407[7:7];
    assign _6965 = _6407[6:6];
    assign _6964 = _6407[5:5];
    assign _6963 = _6407[4:4];
    assign _6962 = _6407[3:3];
    assign _6961 = _6407[2:2];
    assign _6960 = _6407[1:1];
    assign _6959 = _6407[0:0];
    assign _6967 = { _6959,
                     _6960,
                     _6961,
                     _6962,
                     _6963,
                     _6964,
                     _6965,
                     _6966 };
    assign _6939 = f_tb_infl ? _3187 : f_tb_ok;
    assign _6941 = _6934 ? _3144 : _6939;
    assign _6943 = _3302 ? _3144 : _6941;
    assign _264 = _6943;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_ok <= _3144;
        else
            f_tb_ok <= _264;
    end
    assign _6401 = f_tb_ok & _2412;
    assign _6402 = ~ _6401;
    assign _6403 = { _6402,
                     _6402 };
    assign _6404 = { _6403,
                     _6403 };
    assign _6405 = { _6404,
                     _6404 };
    assign _6953 = _6934 ? _3144 : f_tb_rd;
    assign _6955 = _6945 ? _3144 : _6953;
    assign _6957 = _3302 ? _3144 : _6955;
    assign _265 = _6957;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_infl <= _3144;
        else
            f_tb_infl <= _265;
    end
    assign _6958 = f_tb_infl ? _3557 : f_tb_q;
    assign _266 = _6958;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_q <= _2256;
        else
            f_tb_q <= _266;
    end
    assign _6406 = f_tb_q | _6405;
    assign _6397 = _1095 ? _3750 : _6395;
    assign _6407 = f_tb_load ? _6406 : _6397;
    always @* begin
        case (f_a_tx_op)
        0:
            _6981 = f_tx_sr;
        1:
            _6981 = _6407;
        2:
            _6981 = _6967;
        default:
            _6981 = _6980;
        endcase
    end
    assign _6982 = f_act_en ? _6981 : f_tx_sr;
    assign _267 = _6982;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6985 <= _2256;
        else
            _6985 <= _267;
    end
    assign _6989 = _648 ? _6988 : _6985;
    assign f_tx_sr = _6989;
    assign _1082 = f_tx_sr[0:0];
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7006 <= _2256;
        else
            _7006 <= _3529;
    end
    assign _270 = host_cnt_b;
    assign _7000 = _276 + _3754;
    assign _272 = host_cnt_a;
    assign _274 = host_cnt_updown;
    assign _7001 = _274 ? _7000 : _272;
    assign _6998 = _276 - _3754;
    assign _6995 = f_rec[22:21];
    assign _6993 = _1328[90:89];
    assign _6992 = _1316[90:89];
    assign _6991 = _1307[90:89];
    assign _6990 = _664[90:89];
    always @* begin
        case (f_winner)
        0:
            _6994 = _6990;
        1:
            _6994 = _6991;
        2:
            _6994 = _6992;
        default:
            _6994 = _6993;
        endcase
    end
    assign _6996 = f_entry_now ? _6995 : _6994;
    always @* begin
        case (_6996)
        0:
            _7002 = _276;
        1:
            _7002 = _6998;
        2:
            _7002 = _7001;
        default:
            _7002 = _270;
        endcase
    end
    assign _7003 = f_act_en ? _7002 : _276;
    assign _275 = _7003;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3529 <= _2256;
        else
            _3529 <= _275;
    end
    assign _7007 = _648 ? _7006 : _3529;
    assign _276 = _7007;
    assign _1081 = _276 == _2256;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7027 <= _3144;
        else
            _7027 <= _7024;
    end
    assign f_tx_head_mark = _6394[8:8];
    assign _7018 = { f_tx_head_mark,
                     _6395 };
    assign _7019 = _7018[8:8];
    assign _1094 = ~ _1093;
    assign _1095 = f_tx_empty | _1094;
    assign _7015 = ~ _1095;
    assign _7014 = ~ f_tb_load;
    assign _7016 = _7014 & _7015;
    assign _7020 = _7016 & _7019;
    assign _7011 = f_a_tx_op == _3207;
    assign _7009 = f_a_tx_op == _2318;
    assign _7012 = _7009 | _7011;
    assign _7013 = f_act_en & _7012;
    assign _7021 = _7013 ? _7020 : f_tx_last;
    assign _277 = _7021;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7024 <= _3144;
        else
            _7024 <= _277;
    end
    assign _7028 = _648 ? _7027 : _7024;
    assign f_tx_last = _7028;
    assign _1509 = _1307[61:61];
    assign _1508 = _1506 == _3149;
    assign _1510 = _1508 & _1509;
    assign _1511 = _1510 & f_tx_last;
    assign _1512 = ~ _1511;
    assign _1506 = _1307[60:57];
    always @* begin
        case (_1506)
        0:
            _1513 = _1512;
        1:
            _1513 = _1081;
        2:
            _1513 = _1082;
        3:
            _1513 = _1083;
        4:
            _1513 = _1095;
        5:
            _1513 = _1102;
        6:
            _1513 = f_flag6;
        7:
            _1513 = f_match_a;
        8:
            _1513 = _1153;
        9:
            _1513 = _1161;
        10:
            _1513 = _1169;
        11:
            _1513 = _1177;
        12:
            _1513 = _1187;
        13:
            _1513 = f_flag13;
        14:
            _1513 = _1222;
        default:
            _1513 = f_flag15;
        endcase
    end
    assign _1514 = _1513 ^ _1509;
    assign _1498 = { _1494,
                     gnd };
    assign _1497 = { gnd,
                     _1494 };
    assign _1499 = _1461 ? _1498 : _1497;
    assign _1494 = _1307[37:23];
    assign _1496 = _1494 == _1923;
    assign _1501 = _1496 ? _4551 : _1499;
    assign _1503 = _1501 == _4551;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1489 <= _1916;
        else
            _1489 <= _1486;
    end
    assign _1478 = { _1474,
                     gnd };
    assign _1477 = { gnd,
                     _1474 };
    assign _1479 = _1394 ? _1478 : _1477;
    assign _1473 = _725[65:51];
    assign _1472 = _284[65:51];
    assign _1470 = f_beat == _3173;
    assign _1471 = _717 & _1470;
    assign _1474 = _1471 ? _1473 : _1472;
    assign _1476 = _1474 == _1923;
    assign _1481 = _1476 ? _4551 : _1479;
    assign _1482 = { gnd,
                     _1481 };
    assign _1483 = _1482 + _1450;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1486 <= _1916;
        else
            _1486 <= _1483;
    end
    assign _1490 = _648 ? _1489 : _1486;
    assign _1491 = _1490 < _1388;
    assign _1492 = ~ _1491;
    assign _1464 = { _1462,
                     gnd };
    assign _1462 = _1307[22:8];
    assign _1463 = { gnd,
                     _1462 };
    assign _1461 = _1307[38:38];
    assign _1465 = _1461 ? _1464 : _1463;
    assign _1467 = _1465 == _1978;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1457 <= _1916;
        else
            _1457 <= _1454;
    end
    assign _1450 = { _1833,
                     _1449 };
    assign _1402 = { _1400,
                     gnd };
    assign _1399 = _725[50:36];
    assign _1398 = _284[50:36];
    assign _1396 = f_beat == _3173;
    assign _1397 = _717 & _1396;
    assign _1400 = _1397 ? _1399 : _1398;
    assign _1401 = { gnd,
                     _1400 };
    assign _1393 = _725[66:66];
    assign _1392 = _284[66:66];
    assign _1390 = f_beat == _3173;
    assign _1391 = _717 & _1390;
    assign _1394 = _1391 ? _1393 : _1392;
    assign _1403 = _1394 ? _1402 : _1401;
    assign _1404 = { gnd,
                     _1403 };
    assign _1451 = _1404 + _1450;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1454 <= _1916;
        else
            _1454 <= _1451;
    end
    assign _1458 = _648 ? _1457 : _1454;
    assign _1388 = { gnd,
                     _1385 };
    assign _1459 = _1388 < _1458;
    assign _1460 = ~ _1459;
    assign _1468 = _1460 | _1467;
    assign _1493 = _1468 & _1492;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7064 <= _1978;
        else
            _7064 <= _7061;
    end
    assign _7055 = { _4571,
                     _7054 };
    assign _7048 = f_pre_fix & f_tick;
    assign _7049 = { _8911,
                     _7048 };
    assign _7045 = _280 + _8908;
    assign _7041 = _280 == _4551;
    assign _7042 = ~ _7041;
    assign _7043 = f_tick & _7042;
    assign _7046 = _7043 ? _7045 : _280;
    assign _7038 = f_ent_rst[2:2];
    assign _7039 = f_pre_fix & _7038;
    assign _7050 = _7039 ? _7049 : _7046;
    assign _7036 = f_a_rst[2:2];
    assign _7037 = f_act_en & _7036;
    assign _7056 = _7037 ? _7055 : _7050;
    assign _7058 = f_start_ok ? _1978 : _7056;
    assign _279 = _7058;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7061 <= _1978;
        else
            _7061 <= _279;
    end
    assign _7065 = _648 ? _7064 : _7061;
    assign _280 = _7065;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8840 <= _1978;
        else
            _8840 <= _8837;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1958 <= _3178;
        else
            _1958 <= _1955;
    end
    assign _1869 = _1839[0:0];
    assign _1871 = _1869 ? _1009 : _3178;
    assign _1866 = _1839[1:1];
    assign _1868 = _1866 ? _979 : _3178;
    assign _1872 = _1868 < _1871;
    assign _1873 = _1872 ? _1871 : _1868;
    assign _1861 = _1839[2:2];
    assign _1863 = _1861 ? _947 : _3178;
    assign _1858 = _1839[3:3];
    assign _1860 = _1858 ? _917 : _3178;
    assign _1864 = _1860 < _1863;
    assign _1865 = _1864 ? _1863 : _1860;
    assign _1874 = _1865 < _1873;
    assign _1875 = _1874 ? _1873 : _1865;
    assign _1851 = _1839[4:4];
    assign _1853 = _1851 ? _883 : _3178;
    assign _1848 = _1839[5:5];
    assign _1850 = _1848 ? _853 : _3178;
    assign _1854 = _1850 < _1853;
    assign _1855 = _1854 ? _1853 : _1850;
    assign _1843 = _1839[6:6];
    assign _1845 = _1843 ? _821 : _3178;
    assign _1838 = _725[35:28];
    assign _1837 = _628[35:28];
    assign _1835 = f_beat == _3167;
    assign _1836 = _717 & _1835;
    assign _1839 = _1836 ? _1838 : _1837;
    assign _1840 = _1839[7:7];
    assign _1842 = _1840 ? _791 : _3178;
    assign _1846 = _1842 < _1845;
    assign _1847 = _1846 ? _1845 : _1842;
    assign _1856 = _1847 < _1855;
    assign _1857 = _1856 ? _1855 : _1847;
    assign _1876 = _1857 < _1875;
    assign _1877 = _1876 ? _1875 : _1857;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1955 <= _3178;
        else
            _1955 <= _1877;
    end
    assign f_adjage3 = _648 ? _1958 : _1955;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1744 <= _3178;
        else
            _1744 <= _1741;
    end
    assign _1655 = _1625[0:0];
    assign _1657 = _1655 ? _1009 : _3178;
    assign _1652 = _1625[1:1];
    assign _1654 = _1652 ? _979 : _3178;
    assign _1658 = _1654 < _1657;
    assign _1659 = _1658 ? _1657 : _1654;
    assign _1647 = _1625[2:2];
    assign _1649 = _1647 ? _947 : _3178;
    assign _1644 = _1625[3:3];
    assign _1646 = _1644 ? _917 : _3178;
    assign _1650 = _1646 < _1649;
    assign _1651 = _1650 ? _1649 : _1646;
    assign _1660 = _1651 < _1659;
    assign _1661 = _1660 ? _1659 : _1651;
    assign _1637 = _1625[4:4];
    assign _1639 = _1637 ? _883 : _3178;
    assign _1634 = _1625[5:5];
    assign _1636 = _1634 ? _853 : _3178;
    assign _1640 = _1636 < _1639;
    assign _1641 = _1640 ? _1639 : _1636;
    assign _1629 = _1625[6:6];
    assign _1631 = _1629 ? _821 : _3178;
    assign _1624 = _725[63:56];
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7077 <= _8962;
        else
            _7077 <= _3216;
    end
    assign _7073 = _7069 ? _725 : _282;
    assign _7069 = f_beat == _3171;
    assign _7070 = _7069 ? _725 : _282;
    assign _7071 = f_late ? _7070 : _282;
    assign _7067 = _633 == _3207;
    assign _7072 = _7067 ? _7071 : _282;
    assign _7066 = _633 == _2318;
    assign _7074 = _7066 ? _7073 : _7072;
    assign _281 = _7074;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3216 <= _8962;
        else
            _3216 <= _281;
    end
    assign _7078 = _648 ? _7077 : _3216;
    assign _282 = _7078;
    assign _1623 = _282[63:56];
    assign _1621 = f_beat == _3171;
    assign _1622 = _717 & _1621;
    assign _1625 = _1622 ? _1624 : _1623;
    assign _1626 = _1625[7:7];
    assign _1628 = _1626 ? _791 : _3178;
    assign _1632 = _1628 < _1631;
    assign _1633 = _1632 ? _1631 : _1628;
    assign _1642 = _1633 < _1641;
    assign _1643 = _1642 ? _1641 : _1633;
    assign _1662 = _1643 < _1661;
    assign _1663 = _1662 ? _1661 : _1643;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1741 <= _3178;
        else
            _1741 <= _1663;
    end
    assign f_adjage2 = _648 ? _1744 : _1741;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1530 <= _3178;
        else
            _1530 <= _1527;
    end
    assign _1441 = _1411[0:0];
    assign _1443 = _1441 ? _1009 : _3178;
    assign _1438 = _1411[1:1];
    assign _1440 = _1438 ? _979 : _3178;
    assign _1444 = _1440 < _1443;
    assign _1445 = _1444 ? _1443 : _1440;
    assign _1433 = _1411[2:2];
    assign _1435 = _1433 ? _947 : _3178;
    assign _1430 = _1411[3:3];
    assign _1432 = _1430 ? _917 : _3178;
    assign _1436 = _1432 < _1435;
    assign _1437 = _1436 ? _1435 : _1432;
    assign _1446 = _1437 < _1445;
    assign _1447 = _1446 ? _1445 : _1437;
    assign _1423 = _1411[4:4];
    assign _1425 = _1423 ? _883 : _3178;
    assign _1420 = _1411[5:5];
    assign _1422 = _1420 ? _853 : _3178;
    assign _1426 = _1422 < _1425;
    assign _1427 = _1426 ? _1425 : _1422;
    assign _1415 = _1411[6:6];
    assign _1417 = _1415 ? _821 : _3178;
    assign _1410 = _725[35:28];
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7090 <= _8962;
        else
            _7090 <= _3220;
    end
    assign _7086 = _7082 ? _725 : _284;
    assign _7082 = f_beat == _3173;
    assign _7083 = _7082 ? _725 : _284;
    assign _7084 = f_late ? _7083 : _284;
    assign _7080 = _633 == _3207;
    assign _7085 = _7080 ? _7084 : _284;
    assign _7079 = _633 == _2318;
    assign _7087 = _7079 ? _7086 : _7085;
    assign _283 = _7087;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3220 <= _8962;
        else
            _3220 <= _283;
    end
    assign _7091 = _648 ? _7090 : _3220;
    assign _284 = _7091;
    assign _1409 = _284[35:28];
    assign _1407 = f_beat == _3173;
    assign _1408 = _717 & _1407;
    assign _1411 = _1408 ? _1410 : _1409;
    assign _1412 = _1411[7:7];
    assign _1414 = _1412 ? _791 : _3178;
    assign _1418 = _1414 < _1417;
    assign _1419 = _1418 ? _1417 : _1414;
    assign _1428 = _1419 < _1427;
    assign _1429 = _1428 ? _1427 : _1419;
    assign _1448 = _1429 < _1447;
    assign _1449 = _1448 ? _1447 : _1429;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1527 <= _3178;
        else
            _1527 <= _1449;
    end
    assign f_adjage1 = _648 ? _1530 : _1527;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1255 <= _3178;
        else
            _1255 <= _1252;
    end
    assign _1007 = { _3231,
                     f_tick };
    assign _1004 = { _3231,
                     f_tick };
    assign _1001 = f_tage0 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7103 <= _3178;
        else
            _7103 <= _7100;
    end
    assign _7095 = f_late ? _1008 : _3178;
    assign _7093 = _633 == _3207;
    assign _7096 = _7093 ? _7095 : f_tage0;
    assign _7092 = _633 == _2318;
    assign _7097 = _7092 ? _1008 : _7096;
    assign _285 = _7097;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7100 <= _3178;
        else
            _7100 <= _285;
    end
    assign _7104 = _648 ? _7103 : _7100;
    assign f_tage0 = _7104;
    assign _996 = f_tage0 == _2388;
    assign _997 = ~ _996;
    assign _994 = f_changed[0:0];
    assign _998 = _994 & _997;
    assign _999 = _998 & f_tick;
    assign _1002 = _999 ? _1001 : f_tage0;
    assign _991 = f_changed[0:0];
    assign _992 = ~ _991;
    assign _990 = f_chg_now[0:0];
    assign _993 = _990 & _992;
    assign _1005 = _993 ? _1004 : _1002;
    assign _987 = f_changed[0:0];
    assign _986 = f_chg_now[0:0];
    assign _988 = _986 | _987;
    assign _989 = f_pre_fix & _988;
    assign _1008 = _989 ? _1007 : _1005;
    assign _983 = f_changed_all[0:0];
    assign _984 = _717 & _983;
    assign _1009 = _984 ? _1008 : _3178;
    assign _981 = _744[0:0];
    assign _1010 = _981 ? _1009 : _3178;
    assign _977 = { _3231,
                    f_tick };
    assign _974 = { _3231,
                    f_tick };
    assign _971 = f_tage1 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7116 <= _3178;
        else
            _7116 <= _7113;
    end
    assign _7108 = f_late ? _978 : _3178;
    assign _7106 = _633 == _3207;
    assign _7109 = _7106 ? _7108 : f_tage1;
    assign _7105 = _633 == _2318;
    assign _7110 = _7105 ? _978 : _7109;
    assign _287 = _7110;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7113 <= _3178;
        else
            _7113 <= _287;
    end
    assign _7117 = _648 ? _7116 : _7113;
    assign f_tage1 = _7117;
    assign _966 = f_tage1 == _2388;
    assign _967 = ~ _966;
    assign _964 = f_changed[1:1];
    assign _968 = _964 & _967;
    assign _969 = _968 & f_tick;
    assign _972 = _969 ? _971 : f_tage1;
    assign _961 = f_changed[1:1];
    assign _962 = ~ _961;
    assign _960 = f_chg_now[1:1];
    assign _963 = _960 & _962;
    assign _975 = _963 ? _974 : _972;
    assign _957 = f_changed[1:1];
    assign _956 = f_chg_now[1:1];
    assign _958 = _956 | _957;
    assign _959 = f_pre_fix & _958;
    assign _978 = _959 ? _977 : _975;
    assign _953 = f_changed_all[1:1];
    assign _954 = _717 & _953;
    assign _979 = _954 ? _978 : _3178;
    assign _951 = _744[1:1];
    assign _980 = _951 ? _979 : _3178;
    assign _1011 = _980 < _1010;
    assign _1012 = _1011 ? _1010 : _980;
    assign _945 = { _3231,
                    f_tick };
    assign _942 = { _3231,
                    f_tick };
    assign _939 = f_tage2 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7129 <= _3178;
        else
            _7129 <= _7126;
    end
    assign _7121 = f_late ? _946 : _3178;
    assign _7119 = _633 == _3207;
    assign _7122 = _7119 ? _7121 : f_tage2;
    assign _7118 = _633 == _2318;
    assign _7123 = _7118 ? _946 : _7122;
    assign _289 = _7123;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7126 <= _3178;
        else
            _7126 <= _289;
    end
    assign _7130 = _648 ? _7129 : _7126;
    assign f_tage2 = _7130;
    assign _934 = f_tage2 == _2388;
    assign _935 = ~ _934;
    assign _932 = f_changed[2:2];
    assign _936 = _932 & _935;
    assign _937 = _936 & f_tick;
    assign _940 = _937 ? _939 : f_tage2;
    assign _929 = f_changed[2:2];
    assign _930 = ~ _929;
    assign _928 = f_chg_now[2:2];
    assign _931 = _928 & _930;
    assign _943 = _931 ? _942 : _940;
    assign _925 = f_changed[2:2];
    assign _924 = f_chg_now[2:2];
    assign _926 = _924 | _925;
    assign _927 = f_pre_fix & _926;
    assign _946 = _927 ? _945 : _943;
    assign _921 = f_changed_all[2:2];
    assign _922 = _717 & _921;
    assign _947 = _922 ? _946 : _3178;
    assign _919 = _744[2:2];
    assign _948 = _919 ? _947 : _3178;
    assign _915 = { _3231,
                    f_tick };
    assign _912 = { _3231,
                    f_tick };
    assign _909 = f_tage3 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7142 <= _3178;
        else
            _7142 <= _7139;
    end
    assign _7134 = f_late ? _916 : _3178;
    assign _7132 = _633 == _3207;
    assign _7135 = _7132 ? _7134 : f_tage3;
    assign _7131 = _633 == _2318;
    assign _7136 = _7131 ? _916 : _7135;
    assign _291 = _7136;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7139 <= _3178;
        else
            _7139 <= _291;
    end
    assign _7143 = _648 ? _7142 : _7139;
    assign f_tage3 = _7143;
    assign _904 = f_tage3 == _2388;
    assign _905 = ~ _904;
    assign _902 = f_changed[3:3];
    assign _906 = _902 & _905;
    assign _907 = _906 & f_tick;
    assign _910 = _907 ? _909 : f_tage3;
    assign _899 = f_changed[3:3];
    assign _900 = ~ _899;
    assign _898 = f_chg_now[3:3];
    assign _901 = _898 & _900;
    assign _913 = _901 ? _912 : _910;
    assign _895 = f_changed[3:3];
    assign _894 = f_chg_now[3:3];
    assign _896 = _894 | _895;
    assign _897 = f_pre_fix & _896;
    assign _916 = _897 ? _915 : _913;
    assign _891 = f_changed_all[3:3];
    assign _892 = _717 & _891;
    assign _917 = _892 ? _916 : _3178;
    assign _889 = _744[3:3];
    assign _918 = _889 ? _917 : _3178;
    assign _949 = _918 < _948;
    assign _950 = _949 ? _948 : _918;
    assign _1013 = _950 < _1012;
    assign _1014 = _1013 ? _1012 : _950;
    assign _881 = { _3231,
                    f_tick };
    assign _878 = { _3231,
                    f_tick };
    assign _875 = f_tage4 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7155 <= _3178;
        else
            _7155 <= _7152;
    end
    assign _7147 = f_late ? _882 : _3178;
    assign _7145 = _633 == _3207;
    assign _7148 = _7145 ? _7147 : f_tage4;
    assign _7144 = _633 == _2318;
    assign _7149 = _7144 ? _882 : _7148;
    assign _293 = _7149;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7152 <= _3178;
        else
            _7152 <= _293;
    end
    assign _7156 = _648 ? _7155 : _7152;
    assign f_tage4 = _7156;
    assign _870 = f_tage4 == _2388;
    assign _871 = ~ _870;
    assign _868 = f_changed[4:4];
    assign _872 = _868 & _871;
    assign _873 = _872 & f_tick;
    assign _876 = _873 ? _875 : f_tage4;
    assign _865 = f_changed[4:4];
    assign _866 = ~ _865;
    assign _864 = f_chg_now[4:4];
    assign _867 = _864 & _866;
    assign _879 = _867 ? _878 : _876;
    assign _861 = f_changed[4:4];
    assign _860 = f_chg_now[4:4];
    assign _862 = _860 | _861;
    assign _863 = f_pre_fix & _862;
    assign _882 = _863 ? _881 : _879;
    assign _857 = f_changed_all[4:4];
    assign _858 = _717 & _857;
    assign _883 = _858 ? _882 : _3178;
    assign _855 = _744[4:4];
    assign _884 = _855 ? _883 : _3178;
    assign _851 = { _3231,
                    f_tick };
    assign _848 = { _3231,
                    f_tick };
    assign _845 = f_tage5 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7168 <= _3178;
        else
            _7168 <= _7165;
    end
    assign _7160 = f_late ? _852 : _3178;
    assign _7158 = _633 == _3207;
    assign _7161 = _7158 ? _7160 : f_tage5;
    assign _7157 = _633 == _2318;
    assign _7162 = _7157 ? _852 : _7161;
    assign _295 = _7162;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7165 <= _3178;
        else
            _7165 <= _295;
    end
    assign _7169 = _648 ? _7168 : _7165;
    assign f_tage5 = _7169;
    assign _840 = f_tage5 == _2388;
    assign _841 = ~ _840;
    assign _838 = f_changed[5:5];
    assign _842 = _838 & _841;
    assign _843 = _842 & f_tick;
    assign _846 = _843 ? _845 : f_tage5;
    assign _835 = f_changed[5:5];
    assign _836 = ~ _835;
    assign _834 = f_chg_now[5:5];
    assign _837 = _834 & _836;
    assign _849 = _837 ? _848 : _846;
    assign _831 = f_changed[5:5];
    assign _830 = f_chg_now[5:5];
    assign _832 = _830 | _831;
    assign _833 = f_pre_fix & _832;
    assign _852 = _833 ? _851 : _849;
    assign _827 = f_changed_all[5:5];
    assign _828 = _717 & _827;
    assign _853 = _828 ? _852 : _3178;
    assign _825 = _744[5:5];
    assign _854 = _825 ? _853 : _3178;
    assign _885 = _854 < _884;
    assign _886 = _885 ? _884 : _854;
    assign _819 = { _3231,
                    f_tick };
    assign _816 = { _3231,
                    f_tick };
    assign _813 = f_tage6 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7181 <= _3178;
        else
            _7181 <= _7178;
    end
    assign _7173 = f_late ? _820 : _3178;
    assign _7171 = _633 == _3207;
    assign _7174 = _7171 ? _7173 : f_tage6;
    assign _7170 = _633 == _2318;
    assign _7175 = _7170 ? _820 : _7174;
    assign _297 = _7175;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7178 <= _3178;
        else
            _7178 <= _297;
    end
    assign _7182 = _648 ? _7181 : _7178;
    assign f_tage6 = _7182;
    assign _808 = f_tage6 == _2388;
    assign _809 = ~ _808;
    assign _806 = f_changed[6:6];
    assign _810 = _806 & _809;
    assign _811 = _810 & f_tick;
    assign _814 = _811 ? _813 : f_tage6;
    assign _803 = f_changed[6:6];
    assign _804 = ~ _803;
    assign _802 = f_chg_now[6:6];
    assign _805 = _802 & _804;
    assign _817 = _805 ? _816 : _814;
    assign _799 = f_changed[6:6];
    assign _798 = f_chg_now[6:6];
    assign _800 = _798 | _799;
    assign _801 = f_pre_fix & _800;
    assign _820 = _801 ? _819 : _817;
    assign _795 = f_changed_all[6:6];
    assign _796 = _717 & _795;
    assign _821 = _796 ? _820 : _3178;
    assign _793 = _744[6:6];
    assign _822 = _793 ? _821 : _3178;
    assign _789 = { _3231,
                    f_tick };
    assign _786 = { _3231,
                    f_tick };
    assign _783 = f_tage7 + _3176;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7194 <= _3178;
        else
            _7194 <= _7191;
    end
    assign _7186 = f_late ? _790 : _3178;
    assign _7184 = _633 == _3207;
    assign _7187 = _7184 ? _7186 : f_tage7;
    assign _7183 = _633 == _2318;
    assign _7188 = _7183 ? _790 : _7187;
    assign _299 = _7188;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7191 <= _3178;
        else
            _7191 <= _299;
    end
    assign _7195 = _648 ? _7194 : _7191;
    assign f_tage7 = _7195;
    assign _769 = f_tage7 == _2388;
    assign _770 = ~ _769;
    assign _767 = f_changed[7:7];
    assign _771 = _767 & _770;
    assign _781 = _771 & f_tick;
    assign _784 = _781 ? _783 : f_tage7;
    assign _764 = f_changed[7:7];
    assign _765 = ~ _764;
    assign _763 = f_chg_now[7:7];
    assign _766 = _763 & _765;
    assign _787 = _766 ? _786 : _784;
    assign _760 = f_changed[7:7];
    assign _759 = f_chg_now[7:7];
    assign _761 = _759 | _760;
    assign _762 = f_pre_fix & _761;
    assign _790 = _762 ? _789 : _787;
    assign _747 = f_changed_all[7:7];
    assign _748 = _717 & _747;
    assign _791 = _748 ? _790 : _3178;
    assign _743 = _725[63:56];
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8790 <= _8962;
        else
            _8790 <= _3224;
    end
    assign _8786 = _8782 ? _725 : _595;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _724 <= _8962;
        else
            _724 <= _593;
    end
    assign _8771 = _8643[0:0];
    assign _8772 = _8603 & _8771;
    assign _8770 = _8595[7:0];
    always @(posedge _643) begin
        if (_8772)
            _8773[_8587] <= _8770;
    end
    assign _8774 = _8773[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8777 <= _8774;
    end
    assign _8763 = _8643[1:1];
    assign _8764 = _8603 & _8763;
    assign _8762 = _8595[15:8];
    always @(posedge _643) begin
        if (_8764)
            _8765[_8587] <= _8762;
    end
    assign _8766 = _8765[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8769 <= _8766;
    end
    assign _8755 = _8643[2:2];
    assign _8756 = _8603 & _8755;
    assign _8754 = _8595[23:16];
    always @(posedge _643) begin
        if (_8756)
            _8757[_8587] <= _8754;
    end
    assign _8758 = _8757[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8761 <= _8758;
    end
    assign _8747 = _8643[3:3];
    assign _8748 = _8603 & _8747;
    assign _8746 = _8595[31:24];
    always @(posedge _643) begin
        if (_8748)
            _8749[_8587] <= _8746;
    end
    assign _8750 = _8749[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8753 <= _8750;
    end
    assign _8739 = _8643[4:4];
    assign _8740 = _8603 & _8739;
    assign _8738 = _8595[39:32];
    always @(posedge _643) begin
        if (_8740)
            _8741[_8587] <= _8738;
    end
    assign _8742 = _8741[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8745 <= _8742;
    end
    assign _8731 = _8643[5:5];
    assign _8732 = _8603 & _8731;
    assign _8730 = _8595[47:40];
    always @(posedge _643) begin
        if (_8732)
            _8733[_8587] <= _8730;
    end
    assign _8734 = _8733[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8737 <= _8734;
    end
    assign _8723 = _8643[6:6];
    assign _8724 = _8603 & _8723;
    assign _8722 = _8595[55:48];
    always @(posedge _643) begin
        if (_8724)
            _8725[_8587] <= _8722;
    end
    assign _8726 = _8725[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8729 <= _8726;
    end
    assign _8715 = _8643[7:7];
    assign _8716 = _8603 & _8715;
    assign _8714 = _8595[63:56];
    always @(posedge _643) begin
        if (_8716)
            _8717[_8587] <= _8714;
    end
    assign _8718 = _8717[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8721 <= _8718;
    end
    assign _8707 = _8643[8:8];
    assign _8708 = _8603 & _8707;
    assign _8706 = _8595[71:64];
    always @(posedge _643) begin
        if (_8708)
            _8709[_8587] <= _8706;
    end
    assign _8710 = _8709[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8713 <= _8710;
    end
    assign _8699 = _8643[9:9];
    assign _8700 = _8603 & _8699;
    assign _8698 = _8595[79:72];
    always @(posedge _643) begin
        if (_8700)
            _8701[_8587] <= _8698;
    end
    assign _8702 = _8701[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8705 <= _8702;
    end
    assign _8691 = _8643[10:10];
    assign _8692 = _8603 & _8691;
    assign _8690 = _8595[87:80];
    always @(posedge _643) begin
        if (_8692)
            _8693[_8587] <= _8690;
    end
    assign _8694 = _8693[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8697 <= _8694;
    end
    assign _8683 = _8643[11:11];
    assign _8684 = _8603 & _8683;
    assign _8682 = _8595[95:88];
    always @(posedge _643) begin
        if (_8684)
            _8685[_8587] <= _8682;
    end
    assign _8686 = _8685[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8689 <= _8686;
    end
    assign _8675 = _8643[12:12];
    assign _8676 = _8603 & _8675;
    assign _8674 = _8595[103:96];
    always @(posedge _643) begin
        if (_8676)
            _8677[_8587] <= _8674;
    end
    assign _8678 = _8677[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8681 <= _8678;
    end
    assign _8667 = _8643[13:13];
    assign _8668 = _8603 & _8667;
    assign _8666 = _8595[111:104];
    always @(posedge _643) begin
        if (_8668)
            _8669[_8587] <= _8666;
    end
    assign _8670 = _8669[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8673 <= _8670;
    end
    assign _8659 = _8643[14:14];
    assign _8660 = _8603 & _8659;
    assign _8658 = _8595[119:112];
    always @(posedge _643) begin
        if (_8660)
            _8661[_8587] <= _8658;
    end
    assign _8662 = _8661[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8665 <= _8662;
    end
    assign _8654 = ~ _8602;
    assign _8651 = f_pkt_g0 | f_pkt_g1;
    assign _8652 = _8651 | f_tb_rd;
    assign _8653 = _8652 | f_pkt_gh;
    assign _8655 = _8653 & _8654;
    assign _8650 = f_fetch_rd | f_sweeping;
    assign _8656 = _8650 | _8655;
    assign _8642 = _8634 & _8632;
    assign _8641 = _8634 & _8630;
    assign _8640 = _8634 & _8628;
    assign _8639 = _8634 & _8626;
    assign _8638 = _8634 & _8623;
    assign _8637 = _8634 & _8620;
    assign _8636 = _8634 & _8616;
    assign _8634 = ~ _8607;
    assign _8635 = _8634 & _8612;
    assign _8632 = _8625 & _8622;
    assign _8633 = _8607 & _8632;
    assign _8630 = _8625 & _8619;
    assign _8631 = _8607 & _8630;
    assign _8628 = _8625 & _8615;
    assign _8629 = _8607 & _8628;
    assign _8625 = ~ _8608;
    assign _8626 = _8625 & _8611;
    assign _8627 = _8607 & _8626;
    assign _8622 = _8618 & _8614;
    assign _8623 = _8608 & _8622;
    assign _8624 = _8607 & _8623;
    assign _8618 = ~ _8609;
    assign _8619 = _8618 & _8610;
    assign _8620 = _8608 & _8619;
    assign _8621 = _8607 & _8620;
    assign _8614 = ~ _8610;
    assign _8615 = _8609 & _8614;
    assign _8616 = _8608 & _8615;
    assign _8617 = _8607 & _8616;
    assign _8610 = _8606[0:0];
    assign _8609 = _8606[1:1];
    assign _8611 = _8609 & _8610;
    assign _8608 = _8606[2:2];
    assign _8612 = _8608 & _8611;
    assign _8605 = _318[3:0];
    assign _8604 = _7522[3:0];
    assign _8606 = f_store_we ? _8605 : _8604;
    assign _8607 = _8606[3:3];
    assign _8613 = _8607 & _8612;
    assign _8643 = { _8613,
                     _8617,
                     _8621,
                     _8624,
                     _8627,
                     _8629,
                     _8631,
                     _8633,
                     _8635,
                     _8636,
                     _8637,
                     _8638,
                     _8639,
                     _8640,
                     _8641,
                     _8642 };
    assign _8644 = _8643[15:15];
    assign _8601 = f_pkt_gh & _7263;
    assign _8598 = f_pkt_g1 & _3448;
    assign _8597 = f_pkt_g0 & _3408;
    assign _8599 = _8597 | _8598;
    assign _8600 = _8599 | f_tb_wr;
    assign _8602 = _8600 | _8601;
    assign _8603 = f_store_we | _8602;
    assign _8645 = _8603 & _8644;
    assign _302 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _7202 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _304 = _7202;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_wd0 <= _2256;
        else
            f_pkt_wd0 <= _304;
    end
    assign f_pkt_pd1 = g_byte;
    assign _7209 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _306 = _7209;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_wd1 <= _2256;
        else
            f_pkt_wd1 <= _306;
    end
    assign _7213 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _307 = _7213;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_w <= _2256;
        else
            f_tb_w <= _307;
    end
    assign _309 = host_pkt_wdata;
    assign _7221 = _7217 ? _309 : _7220;
    assign _310 = _7221;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7220 <= _2256;
        else
            _7220 <= _310;
    end
    assign _8588 = f_tb_wv ? f_tb_w : _7220;
    assign _8589 = f_pkt_g1 ? f_pkt_wd1 : _8588;
    assign _8590 = f_pkt_g0 ? f_pkt_wd0 : _8589;
    assign _8591 = f_store_we ? _302 : _8590;
    assign _8592 = { _8591,
                     _8591 };
    assign _8593 = { _8592,
                     _8592 };
    assign _8594 = { _8593,
                     _8593 };
    assign _8595 = { _8594,
                     _8594 };
    assign _8596 = _8595[127:120];
    always @(posedge _643) begin
        if (_8645)
            _8646[_8587] <= _8596;
    end
    assign _8585 = f_beat[0:0];
    assign _3265 = 7'b1000000;
    assign _7226 = _3265 < _314;
    assign _7224 = _314 == _4634;
    assign _7227 = _7224 | _7226;
    assign _7229 = _7227 ? _3265 : _314;
    assign _7222 = _450 & _3241;
    assign _7230 = _7222 ? _7229 : _3267;
    assign _311 = _7230;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3267 <= _3265;
        else
            _3267 <= _311;
    end
    assign _7235 = _3265 < _314;
    assign _7233 = _314 == _4634;
    assign _7236 = _7233 | _7235;
    assign _7238 = _7236 ? _3265 : _314;
    assign _7231 = _454 & _3241;
    assign _7239 = _7231 ? _7238 : _3251;
    assign _312 = _7239;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3251 <= _3265;
        else
            _3251 <= _312;
    end
    assign _3867 = f_slot ? _3267 : _3251;
    assign _3868 = _3866 + _3867;
    assign _314 = host_main_locs;
    assign _7240 = _452 & _3241;
    assign _7241 = _7240 ? _314 : _3274;
    assign _315 = _7241;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3274 <= _4634;
        else
            _3274 <= _315;
    end
    assign _3865 = f_slot ? _3274 : _4634;
    assign _3863 = { gnd,
                     _618 };
    assign _3866 = _3863 + _3865;
    assign _8583 = f_beat[1:1];
    assign _8584 = _8583 ? _3868 : _3866;
    assign _8586 = { _8584,
                     _8585 };
    assign _7244 = 13'b0000000000001;
    assign _7245 = f_sw_cnt + _7244;
    assign _7243 = _5918 ? _4571 : f_sw_cnt;
    assign _7246 = f_sweeping ? _7245 : _7243;
    assign _316 = _7246;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_sw_cnt <= _4571;
        else
            f_sw_cnt <= _316;
    end
    assign _8581 = f_sw_cnt[11:4];
    assign _318 = host_rec_waddr;
    assign _8579 = _318[11:4];
    assign _7520 = f_pkt_addr0[11:0];
    assign _7250 = f_pkt_addr0[11:0];
    assign _7251 = f_pkt_acc0 ? _7250 : f_pkt_wa0;
    assign _319 = _7251;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_wa0 <= _4129;
        else
            f_pkt_wa0 <= _319;
    end
    assign _7521 = f_pkt_tx_req0 ? _7520 : f_pkt_wa0;
    assign _7517 = f_pkt_addr1[11:0];
    assign _7255 = f_pkt_addr1[11:0];
    assign _7256 = f_pkt_acc1 ? _7255 : f_pkt_wa1;
    assign _320 = _7256;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_wa1 <= _4129;
        else
            f_pkt_wa1 <= _320;
    end
    assign _7518 = f_pkt_tx_req1 ? _7517 : f_pkt_wa1;
    assign _7260 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _321 = _7260;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_wa <= _4129;
        else
            f_tb_wa <= _321;
    end
    assign _7515 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _7216 = ~ f_sweeping;
    assign _323 = host_pkt_addr;
    assign _4378 = { gnd,
                     _323 };
    assign _4379 = _4378 < _3339;
    assign _4380 = _325 & _4379;
    assign _325 = host_pkt_we;
    assign _7264 = _7217 ? _325 : _7263;
    assign _326 = _7264;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7263 <= _3144;
        else
            _7263 <= _326;
    end
    assign _7273 = ~ _7263;
    assign _7274 = f_pkt_gh & _7273;
    assign _327 = _7274;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3534 <= _3144;
        else
            _3534 <= _327;
    end
    assign _7267 = ~ f_tb_rv;
    assign _7265 = ~ f_tb_wv;
    assign _7266 = _3451 & _7265;
    assign _7268 = _7266 & _7267;
    assign f_pkt_gh = _7268 & f_pkt_host_v;
    assign _7281 = f_pkt_gh ? _3144 : f_pkt_host_v;
    assign _7283 = _7217 ? _3187 : _7281;
    assign _7285 = f_spec_we ? _3144 : _7283;
    assign _328 = _7285;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_host_v <= _3144;
        else
            f_pkt_host_v <= _328;
    end
    assign _7286 = f_pkt_host_v | _3534;
    assign _329 = _7286;
    assign _4381 = _329 | _4380;
    assign _4382 = _331 & _4381;
    assign _7214 = ~ _4382;
    assign _331 = host_pkt_req;
    assign _7215 = _331 & _7214;
    assign _7217 = _7215 & _7216;
    assign _7290 = _7217 ? _323 : _7289;
    assign _332 = _7290;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7289 <= _4129;
        else
            _7289 <= _332;
    end
    assign _6946 = ~ f_tb_wv;
    assign _6947 = _3451 & _6946;
    assign f_tb_rd = _6947 & f_tb_rv;
    assign _7292 = f_tb_rd ? _3144 : f_tb_rv;
    assign _7294 = _6934 ? _3187 : _7292;
    assign _6944 = f_stop_me | _629;
    assign _6945 = _2412 & _6944;
    assign _7296 = _6945 ? _3144 : _7294;
    assign _7297 = _3302 ? _400 : _7296;
    assign _333 = _7297;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_rv <= _3144;
        else
            f_tb_rv <= _333;
    end
    assign _7309 = f_tb_wr ? _3144 : f_tb_wv;
    assign _3449 = f_pkt_tx_req1 | _3448;
    assign _3450 = ~ _3449;
    assign _3409 = f_pkt_tx_req0 | _3408;
    assign _3410 = ~ _3409;
    assign _3411 = _3371 & _3410;
    assign _3451 = _3411 & _3450;
    assign f_tb_wr = _3451 & f_tb_wv;
    assign _3346 = ~ f_tb_wv;
    assign _3453 = _3346 | f_tb_wr;
    assign _3329 = 4'b0101;
    assign _3330 = _335 < _3329;
    assign _3331 = ~ _3330;
    assign _3326 = 4'b0110;
    assign _3327 = _335 < _3326;
    assign _3328 = ~ _3327;
    assign _3323 = 4'b0111;
    assign _3324 = _335 < _3323;
    assign _3325 = ~ _3324;
    assign _3320 = 4'b1000;
    assign _3321 = _335 < _3320;
    assign _3322 = ~ _3321;
    assign _3317 = 4'b1001;
    assign _3318 = _335 < _3317;
    assign _3319 = ~ _3318;
    assign _3314 = 4'b1010;
    assign _3315 = _335 < _3314;
    assign _3316 = ~ _3315;
    assign _3311 = 4'b1011;
    assign _335 = host_tbl_size;
    assign _3312 = _335 < _3311;
    assign _3313 = ~ _3312;
    assign _3333 = { _3313,
                     _3316,
                     _3319,
                     _3322,
                     _3325,
                     _3328,
                     _3331,
                     _3460 };
    assign _3309 = 11'b00000000000;
    assign _7300 = f_tb_ptr[2:0];
    assign _7301 = { _7300,
                     f_rx_sr };
    assign _7298 = 11'b00000000001;
    assign _7299 = f_tb_ptr + _7298;
    assign _7302 = f_tb_addr ? _7301 : _7299;
    assign _7304 = f_tb_home ? _3309 : _7302;
    assign _2402 = f_w_rx_pin[1:0];
    assign _2404 = _2402 == _3207;
    assign f_tb_addr = _2278 & _2404;
    assign _2398 = f_w_rx_pin[1:0];
    assign _2400 = _2398 == _2318;
    assign f_tb_home = _2278 & _2400;
    assign _2406 = f_tb_home | f_tb_addr;
    assign _2407 = _2406 | f_tb_load;
    assign _2408 = _2407 | f_tb_store;
    assign _6934 = _2408 & _2412;
    assign _7305 = _6934 ? _7304 : f_tb_ptr;
    assign _3302 = f_start_ok & _2412;
    assign _7307 = _3302 ? _3309 : _7305;
    assign _336 = _7307;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_ptr <= _3309;
        else
            f_tb_ptr <= _336;
    end
    assign _3334 = f_tb_ptr & _3333;
    assign _3335 = { gnd,
                     _3334 };
    assign _338 = host_tbl_base;
    assign _3307 = { _338,
                     _3149 };
    assign f_tb_addr_now = _3307 | _3335;
    assign _3337 = { gnd,
                     f_tb_addr_now };
    assign _3340 = _3337 < _3339;
    assign _3341 = ~ _3340;
    assign _340 = host_tbl_ro;
    assign _3304 = ~ _340;
    assign _2409 = _585[4:4];
    assign _2410 = _2409 ^ f_slot;
    assign _2411 = _648 & _2410;
    assign _2412 = ~ _2411;
    assign _3303 = f_tb_store & _2412;
    assign _3305 = _3303 & _3304;
    assign _3342 = _3305 & _3341;
    assign f_tb_acc = _3342 & _3453;
    assign _7311 = f_tb_acc ? _3187 : _7309;
    assign _7313 = f_spec_we ? _3144 : _7311;
    assign _341 = _7313;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_tb_wv <= _3144;
        else
            f_tb_wv <= _341;
    end
    assign _7514 = f_tb_wv | f_tb_rv;
    assign _7516 = _7514 ? _7515 : _7289;
    assign _7519 = f_pkt_g1 ? _7518 : _7516;
    assign _3388 = ~ _3387;
    assign _3383 = ~ _3382;
    assign _8561 = ~ _2434;
    assign _8562 = _588 & _8561;
    assign _8563 = _8562 | _2427;
    assign _8566 = _8563 ? _2318 : _3207;
    assign _8554 = ~ _2748;
    assign _8555 = _2616 & _8554;
    assign _8556 = _1148 | _8555;
    assign _8557 = _8556 | _8546;
    assign _8559 = _8557 ? _3207 : _8553;
    assign _8540 = g_run_0 + _3176;
    assign _8537 = g_run_0 + _3176;
    assign _8533 = vdd == g_last_0;
    assign _8531 = g_run_0 == _3178;
    assign _8532 = ~ _8531;
    assign _8534 = _8532 & _8533;
    assign _8538 = _8534 ? _8537 : _3176;
    assign _8529 = _570 == _3207;
    assign _8541 = _8529 ? _8540 : _8538;
    assign _8542 = _8541 == _343;
    assign _8523 = g_run_0 + _3176;
    assign _8519 = gnd == g_last_0;
    assign _8517 = g_run_0 == _3178;
    assign _8518 = ~ _8517;
    assign _8520 = _8518 & _8519;
    assign _8524 = _8520 ? _8523 : _3176;
    assign _8515 = _570 == _3207;
    assign _8526 = _8515 ? _3178 : _8524;
    assign _8527 = _8526 == _343;
    assign _8543 = _3623 ? _8542 : _8527;
    assign _8544 = _2619 & _8543;
    assign _8545 = ~ _8544;
    assign _8511 = g_left_0 == _6687;
    assign _8509 = g_left_0 == _666;
    assign _8512 = _6746 ? _8511 : _8509;
    assign _8504 = g_cnt_0 + _8908;
    assign _8505 = _8504 == _2637;
    assign _8502 = g_cnt_0 == _2637;
    assign _8506 = _2705 ? _8505 : _8502;
    assign _8500 = ~ _3632;
    assign _8498 = ~ g_hunt_0;
    assign _8499 = _2697 & _8498;
    assign _8501 = _8499 & _8500;
    assign _8507 = _8501 & _8506;
    assign _8513 = _8507 & _8512;
    assign _8546 = _8513 & _8545;
    assign _8548 = _8546 ? _2416 : _8497;
    assign _8550 = _3632 ? _3231 : _8548;
    assign _8494 = _2748 ? _8492 : _2416;
    assign _8488 = _2425 & _2453;
    assign _8490 = _8488 ? _3207 : g_mode_0;
    assign _8492 = _2429 ? _3207 : _8490;
    assign _8495 = _2616 ? _8494 : _8492;
    assign _8497 = _3598 ? _3231 : _8495;
    assign _2693 = _2687 == _1978;
    assign _2690 = _2508 == _2687;
    assign _2681 = _558[15:2];
    assign _2682 = { _3231,
                     _2681 };
    assign _2678 = _558[15:1];
    assign _2679 = { _3144,
                     _2678 };
    assign _2683 = _2679 + _2682;
    assign _2675 = _558[15:1];
    assign _2676 = { _3144,
                     _2675 };
    assign _2673 = _588 & _2455;
    assign _2684 = _2673 ? _2683 : _2676;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2687 <= _1978;
        else
            _2687 <= _2684;
    end
    assign _2688 = g_ph_0 == _2687;
    assign _2672 = ~ _2574;
    assign _2689 = _2672 & _2688;
    assign _2691 = _2567 ? _2690 : _2689;
    assign _2694 = _2465 ? _2693 : _2691;
    assign _8480 = ~ _2547;
    assign _8478 = ~ _3612;
    assign _8476 = ~ _2434;
    assign _8477 = _2455 & _8476;
    assign _8479 = _8477 & _8478;
    assign _8481 = _8479 & _8480;
    assign _8474 = ~ _6727;
    assign _8475 = g_hunt_0 & _8474;
    assign _8482 = _8475 & _8481;
    assign _8483 = _2698 ? _8482 : _8473;
    assign _3630 = _3623 == _3629;
    assign _3631 = ~ _3630;
    assign _343 = host_lane0_stuff_len;
    assign _8465 = g_run_0 + _3176;
    assign _8466 = _3623 ? _8465 : _3178;
    assign _8461 = g_run_0 + _3176;
    assign _8457 = _3623 == g_last_0;
    assign _8455 = g_run_0 == _3178;
    assign _8456 = ~ _8455;
    assign _8458 = _8456 & _8457;
    assign _8462 = _8458 ? _8461 : _3176;
    assign _8453 = _570 == _3207;
    assign _8467 = _8453 ? _8466 : _8462;
    assign _8468 = _3632 ? _8451 : _8467;
    assign _8447 = g_run_0 + _3176;
    assign _8448 = _7453 ? _8447 : _3178;
    assign _8443 = g_run_0 + _3176;
    assign _8439 = _7453 == g_last_0;
    assign _8437 = g_run_0 == _3178;
    assign _8438 = ~ _8437;
    assign _8440 = _8438 & _8439;
    assign _8444 = _8440 ? _8443 : _3176;
    assign _8435 = _570 == _3207;
    assign _8449 = _8435 ? _8448 : _8444;
    assign _8450 = _2748 ? _8449 : g_run_0;
    assign _2431 = ~ _588;
    assign _8432 = ~ _3402;
    assign _8425 = _3387 ? _3187 : _3382;
    assign _344 = _3382;
    assign _2656 = ~ _344;
    assign _2650 = _585[2:2];
    assign _2649 = _585[0:0];
    assign _2651 = _2649 ^ _2650;
    assign _2652 = _648 & _2651;
    assign _2653 = ~ _2652;
    assign _2654 = ~ _2653;
    assign _8223 = _524 + _6687;
    assign _8221 = _524 - _6687;
    assign _8224 = _6200 ? _8223 : _8221;
    assign _3731 = _524 == _4027;
    assign _6199 = ~ _3731;
    assign _6196 = ~ _522;
    assign _346 = host_tx_push;
    assign _6197 = _346 & _6196;
    assign _8217 = _7511 ? _3761 : _3144;
    assign _3771 = _585[3:3];
    assign _3770 = _585[0:0];
    assign _3772 = _3770 ^ _3771;
    assign _3773 = _648 & _3772;
    assign _3774 = ~ _3773;
    assign _3766 = _585[3:3];
    assign _3765 = _585[1:1];
    assign _3767 = _3765 ^ _3766;
    assign _3768 = _648 & _3767;
    assign _3769 = ~ _3768;
    assign _3775 = _522 ? _3774 : _3769;
    assign _3762 = _502 & _518;
    assign _3763 = ~ _3762;
    assign _3119 = ~ g_rx_push;
    assign _3113 = g_bitpos + _3176;
    assign _3108 = ~ _2982;
    assign g_tx_bit = _2974 & _3106;
    assign _3109 = g_tx_bit & _3108;
    assign _3110 = _3109 & g_data_left;
    assign _3111 = _3072 | _3110;
    assign _3114 = _3111 ? _3113 : g_bitpos;
    assign _3116 = _3114 == _3178;
    assign _3117 = ~ _3116;
    assign _3097 = ~ _477;
    assign _3096 = _3095 & _518;
    assign _3098 = _3096 & _3097;
    assign _3118 = _3098 & _3117;
    assign _3120 = _3118 & _3119;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3123 <= _3144;
        else
            _3123 <= _3120;
    end
    assign _3083 = _3082 & _477;
    assign _3084 = ~ _3083;
    assign _3074 = g_bitpos == _2388;
    assign _3068 = g_cnt[5:0];
    assign _3069 = _3068 < _467;
    assign _3070 = ~ _3069;
    assign _3064 = g_cnt[15:6];
    assign _3066 = _3064 == _4568;
    assign _3067 = ~ _3066;
    assign _3071 = _3067 | _3070;
    assign _3061 = ~ g_hunt;
    assign _8205 = ~ _2798;
    assign _8206 = _518 & _8205;
    assign _8207 = _8206 | _2791;
    assign _8210 = _8207 ? _2318 : _3207;
    assign _8198 = ~ _3106;
    assign _8199 = _2974 & _8198;
    assign _8200 = _1182 | _8199;
    assign _8201 = _8200 | _8190;
    assign _8203 = _8201 ? _3207 : _8197;
    assign _8184 = g_run + _3176;
    assign _8181 = g_run + _3176;
    assign _8177 = vdd == g_last;
    assign _8175 = g_run == _3178;
    assign _8176 = ~ _8175;
    assign _8178 = _8176 & _8177;
    assign _8182 = _8178 ? _8181 : _3176;
    assign _8173 = _505 == _3207;
    assign _8185 = _8173 ? _8184 : _8182;
    assign _8186 = _8185 == _350;
    assign _8167 = g_run + _3176;
    assign _8163 = gnd == g_last;
    assign _8161 = g_run == _3178;
    assign _8162 = ~ _8161;
    assign _8164 = _8162 & _8163;
    assign _8168 = _8164 ? _8167 : _3176;
    assign _8159 = _505 == _3207;
    assign _8170 = _8159 ? _3178 : _8168;
    assign _8171 = _8170 == _350;
    assign _8187 = _3695 ? _8186 : _8171;
    assign _8188 = _2977 & _8187;
    assign _8189 = ~ _8188;
    assign _8155 = g_left == _6687;
    assign _8153 = g_left == _666;
    assign _8156 = _6664 ? _8155 : _8153;
    assign _8148 = g_cnt + _8908;
    assign _8149 = _8148 == _2995;
    assign _8146 = g_cnt == _2995;
    assign _8150 = _3063 ? _8149 : _8146;
    assign _8144 = ~ _3704;
    assign _8142 = ~ g_hunt;
    assign _8143 = _3055 & _8142;
    assign _8145 = _8143 & _8144;
    assign _8151 = _8145 & _8150;
    assign _8157 = _8151 & _8156;
    assign _8190 = _8157 & _8189;
    assign _8192 = _8190 ? _2416 : _8141;
    assign _8194 = _3704 ? _3231 : _8192;
    assign _8138 = _3106 ? _8136 : _2416;
    assign _8132 = _2789 & _2817;
    assign _8134 = _8132 ? _3207 : g_mode;
    assign _8136 = _2793 ? _3207 : _8134;
    assign _8139 = _2974 ? _8138 : _8136;
    assign _7344 = _3106 ? _7343 : _7316;
    assign _7345 = _2974 ? _7344 : _7316;
    assign _347 = _7345;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7316 <= _3144;
        else
            _7316 <= _347;
    end
    assign _7357 = ~ _7343;
    assign _7355 = ~ f_lane1_out;
    assign _7356 = _7343 ? f_lane1_out : _7355;
    always @* begin
        case (_512)
        0:
            _7358 = _7343;
        1:
            _7358 = _7356;
        2:
            _7358 = _7357;
        default:
            _7358 = _7343;
        endcase
    end
    assign _7359 = _3106 ? _7358 : _3187;
    assign _7360 = _2974 ? _7359 : f_lane1_out;
    assign _7352 = ~ _2973;
    assign _7349 = _512 == _3207;
    assign _7346 = ~ _518;
    assign _7347 = _2787 & _7346;
    assign _7350 = _7347 & _7349;
    assign _7351 = _7350 & _3054;
    assign _7353 = _7351 & _7352;
    assign _7361 = _7353 ? _7316 : _7360;
    assign _7363 = _3670 ? _3187 : _7361;
    assign _7365 = _3095 ? _3187 : _7363;
    assign _7367 = _3082 ? _3187 : _7365;
    assign _7369 = _3655 ? _3187 : _7367;
    assign _348 = _7369;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _348;
    end
    assign _3668 = _2810 == f_lane1_out;
    assign _3669 = ~ _3668;
    assign _3051 = _3045 == _1978;
    assign _3048 = _2869 == _3045;
    assign _3039 = _491[15:2];
    assign _3040 = { _3231,
                     _3039 };
    assign _3036 = _491[15:1];
    assign _3037 = { _3144,
                     _3036 };
    assign _3041 = _3037 + _3040;
    assign _3033 = _491[15:1];
    assign _3034 = { _3144,
                     _3033 };
    assign _3031 = _518 & _2819;
    assign _3042 = _3031 ? _3041 : _3034;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3045 <= _1978;
        else
            _3045 <= _3042;
    end
    assign _3046 = g_ph == _3045;
    assign _3030 = ~ _2935;
    assign _3047 = _3030 & _3046;
    assign _3049 = _2928 ? _3048 : _3047;
    assign _3052 = _2829 ? _3051 : _3049;
    assign _8124 = ~ _2908;
    assign _8122 = ~ _3684;
    assign _8120 = ~ _2798;
    assign _8121 = _2819 & _8120;
    assign _8123 = _8121 & _8122;
    assign _8125 = _8123 & _8124;
    assign _8118 = ~ _6635;
    assign _8119 = g_hunt & _8118;
    assign _8126 = _8119 & _8125;
    assign _8127 = _3056 ? _8126 : _8117;
    assign _3702 = _3695 == _3701;
    assign _3703 = ~ _3702;
    assign _350 = host_lane1_stuff_len;
    assign _8109 = g_run + _3176;
    assign _8110 = _3695 ? _8109 : _3178;
    assign _8105 = g_run + _3176;
    assign _8101 = _3695 == g_last;
    assign _8099 = g_run == _3178;
    assign _8100 = ~ _8099;
    assign _8102 = _8100 & _8101;
    assign _8106 = _8102 ? _8105 : _3176;
    assign _8097 = _505 == _3207;
    assign _8111 = _8097 ? _8110 : _8106;
    assign _8112 = _3704 ? _8095 : _8111;
    assign _8091 = g_run + _3176;
    assign _8092 = _7343 ? _8091 : _3178;
    assign _8087 = g_run + _3176;
    assign _7372 = _3704 ? _7371 : _3695;
    assign _7370 = _3106 ? _7343 : g_last;
    assign _7371 = _2974 ? _7370 : g_last;
    assign _7373 = _3055 ? _7372 : _7371;
    assign _7375 = _3082 ? _3187 : _7373;
    assign _351 = _7375;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_last <= vdd;
        else
            g_last <= _351;
    end
    assign _3700 = ~ g_last;
    assign _3697 = _505 == _2318;
    assign _3701 = _3697 ? _3700 : gnd;
    assign _7340 = _7332[7:7];
    assign _7339 = _7332[6:6];
    assign _7338 = _7332[5:5];
    assign _7337 = _7332[4:4];
    assign _7336 = _7332[3:3];
    assign _7335 = _7332[2:2];
    assign _7334 = _7332[1:1];
    assign _7330 = _7322[7:7];
    assign _7329 = _7322[6:6];
    assign _7328 = _7322[5:5];
    assign _7327 = _7322[4:4];
    assign _7326 = _7322[3:3];
    assign _7325 = _7322[2:2];
    assign _7324 = _7322[1:1];
    assign _7323 = _7322[0:0];
    assign _7331 = { _7323,
                     _7324,
                     _7325,
                     _7326,
                     _7327,
                     _7328,
                     _7329,
                     _7330 };
    assign _7332 = _370 ? _7322 : _7331;
    assign _7333 = _7332[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _7341 = _7333;
        1:
            _7341 = _7334;
        2:
            _7341 = _7335;
        3:
            _7341 = _7336;
        4:
            _7341 = _7337;
        5:
            _7341 = _7338;
        6:
            _7341 = _7339;
        default:
            _7341 = _7340;
        endcase
    end
    assign _353 = host_lane1_crc_inv;
    assign _355 = host_lane1_init;
    assign _7411 = g_crc[30:0];
    assign _7413 = { _7411,
                     _3144 };
    assign _7404 = g_crc[31:31];
    assign _7405 = _3695 ^ _7404;
    assign _7407 = _7405 ? _357 : _4113;
    assign _7401 = g_crc[30:0];
    assign _7403 = { _7401,
                     _3144 };
    assign _7408 = _7403 ^ _7407;
    assign _7397 = g_cnt[5:0];
    assign _7398 = _7397 < _469;
    assign _7399 = ~ _7398;
    assign _7392 = g_cnt[15:6];
    assign _7394 = _7392 == _4568;
    assign _7395 = ~ _7394;
    assign _7391 = ~ _495;
    assign _7396 = _7391 | _7395;
    assign _7400 = _7396 | _7399;
    assign _7409 = _7400 ? _7408 : _7390;
    assign _7410 = _3063 ? _7409 : _7390;
    assign _7414 = _6664 ? _7413 : _7410;
    assign _7415 = _3056 ? _7414 : _7390;
    assign _7416 = _3704 ? _7390 : _7415;
    assign _357 = host_lane1_poly;
    assign _7382 = g_crc[31:31];
    assign _7383 = _7343 ^ _7382;
    assign _7385 = _7383 ? _357 : _4113;
    assign _7379 = g_crc[30:0];
    assign _7381 = { _7379,
                     _3144 };
    assign _7386 = _7381 ^ _7385;
    assign _7376 = g_crc[30:0];
    assign _7378 = { _7376,
                     _3144 };
    assign _7387 = g_data_left ? _7386 : _7378;
    assign _7388 = _2982 ? g_crc : _7387;
    assign _7389 = _3106 ? _7388 : g_crc;
    assign _7390 = _2974 ? _7389 : g_crc;
    assign _7417 = _3055 ? _7416 : _7390;
    assign _7418 = _3082 ? _355 : _7417;
    assign _7420 = _3655 ? _4113 : _7418;
    assign _358 = _7420;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_crc <= _4113;
        else
            g_crc <= _358;
    end
    assign _6668 = g_crc[31:31];
    assign _6669 = _6668 ^ _353;
    assign _7342 = g_data_left ? _7341 : _6669;
    assign _7343 = _2982 ? _3701 : _7342;
    assign _8083 = _7343 == g_last;
    assign _8081 = g_run == _3178;
    assign _8082 = ~ _8081;
    assign _8084 = _8082 & _8083;
    assign _8088 = _8084 ? _8087 : _3176;
    assign _8079 = _505 == _3207;
    assign _8093 = _8079 ? _8092 : _8088;
    assign _8094 = _3106 ? _8093 : g_run;
    assign _2970 = f_strobes[7:7];
    assign _2969 = f_strobes[6:6];
    assign _2968 = f_strobes[5:5];
    assign _2967 = f_strobes[4:4];
    assign _2966 = f_strobes[3:3];
    assign _2965 = f_strobes[2:2];
    assign _2964 = f_strobes[1:1];
    assign _5881 = ~ _2973;
    assign _5874 = _2974 & _5873;
    assign _7421 = _5874 ? _3106 : g_ck_slot;
    assign _5867 = _3670 | _3095;
    assign _5868 = _5867 | _3082;
    assign _5869 = _5868 | _3655;
    assign _7423 = _5869 ? _3144 : _7421;
    assign _359 = _7423;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_ck_slot <= _3144;
        else
            g_ck_slot <= _359;
    end
    assign _5872 = ~ _514;
    assign _361 = host_lane1_ck_en;
    assign _5870 = ~ _518;
    assign _5871 = _5870 & _361;
    assign _5873 = _5871 & _5872;
    assign _5875 = _5873 & _2787;
    assign _5879 = _5875 & g_ck_slot;
    assign _5880 = _5879 & _3054;
    assign f_strobe1 = _5880 & _5881;
    assign _5903 = ~ _2615;
    assign _5896 = _2616 & _5895;
    assign _7733 = _5896 ? _2748 : g_ck_slot_0;
    assign _7454 = _2748 ? _7453 : _7426;
    assign _7455 = _2616 ? _7454 : _7426;
    assign _362 = _7455;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7426 <= _3144;
        else
            _7426 <= _362;
    end
    assign _7720 = ~ _7453;
    assign _7718 = ~ f_lane0_out;
    assign _7719 = _7453 ? f_lane0_out : _7718;
    assign _7458 = _3632 ? _7457 : _3623;
    assign _7456 = _2748 ? _7453 : g_last_0;
    assign _7457 = _2616 ? _7456 : g_last_0;
    assign _7459 = _2697 ? _7458 : _7457;
    assign _7461 = _2724 ? _3187 : _7459;
    assign _363 = _7461;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_last_0 <= vdd;
        else
            g_last_0 <= _363;
    end
    assign _3628 = ~ g_last_0;
    assign _3625 = _570 == _2318;
    assign _3629 = _3625 ? _3628 : gnd;
    assign _7450 = _7442[7:7];
    assign _7449 = _7442[6:6];
    assign _7448 = _7442[5:5];
    assign _7447 = _7442[4:4];
    assign _7446 = _7442[3:3];
    assign _7445 = _7442[2:2];
    assign _7444 = _7442[1:1];
    assign _7440 = _7432[7:7];
    assign _7439 = _7432[6:6];
    assign _7438 = _7432[5:5];
    assign _7437 = _7432[4:4];
    assign _7436 = _7432[3:3];
    assign _7435 = _7432[2:2];
    assign _7434 = _7432[1:1];
    assign _7493 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7495 = _7492 ? _3144 : _7493;
    assign _7497 = _7485 ? _3144 : _7495;
    assign _364 = _7497;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3387 <= _3144;
        else
            _3387 <= _364;
    end
    assign _7501 = _3387 ? _3557 : _7500;
    assign _365 = _7501;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7500 <= _2256;
        else
            _7500 <= _365;
    end
    assign _366 = _7500;
    assign _6391 = _6203 == _5569;
    assign _6392 = _6200 & _6391;
    assign _6389 = 9'b000000000;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6393 <= _6389;
        else
            if (_6392)
                _6393 <= _6193;
    end
    assign _6385 = _6203 == _5563;
    assign _6386 = _6200 & _6385;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6387 <= _6389;
        else
            if (_6386)
                _6387 <= _6193;
    end
    assign _6379 = _6203 == _5557;
    assign _6380 = _6200 & _6379;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6381 <= _6389;
        else
            if (_6380)
                _6381 <= _6193;
    end
    assign _6373 = _6203 == _5551;
    assign _6374 = _6200 & _6373;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6375 <= _6389;
        else
            if (_6374)
                _6375 <= _6193;
    end
    assign _6367 = _6203 == _5545;
    assign _6368 = _6200 & _6367;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6369 <= _6389;
        else
            if (_6368)
                _6369 <= _6193;
    end
    assign _6361 = _6203 == _5539;
    assign _6362 = _6200 & _6361;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6363 <= _6389;
        else
            if (_6362)
                _6363 <= _6193;
    end
    assign _6355 = _6203 == _5533;
    assign _6356 = _6200 & _6355;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6357 <= _6389;
        else
            if (_6356)
                _6357 <= _6193;
    end
    assign _6349 = _6203 == _5527;
    assign _6350 = _6200 & _6349;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6351 <= _6389;
        else
            if (_6350)
                _6351 <= _6193;
    end
    assign _6343 = _6203 == _5521;
    assign _6344 = _6200 & _6343;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6345 <= _6389;
        else
            if (_6344)
                _6345 <= _6193;
    end
    assign _6337 = _6203 == _5515;
    assign _6338 = _6200 & _6337;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6339 <= _6389;
        else
            if (_6338)
                _6339 <= _6193;
    end
    assign _6331 = _6203 == _5509;
    assign _6332 = _6200 & _6331;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6333 <= _6389;
        else
            if (_6332)
                _6333 <= _6193;
    end
    assign _6325 = _6203 == _5503;
    assign _6326 = _6200 & _6325;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6327 <= _6389;
        else
            if (_6326)
                _6327 <= _6193;
    end
    assign _6319 = _6203 == _5497;
    assign _6320 = _6200 & _6319;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6321 <= _6389;
        else
            if (_6320)
                _6321 <= _6193;
    end
    assign _6313 = _6203 == _5491;
    assign _6314 = _6200 & _6313;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6315 <= _6389;
        else
            if (_6314)
                _6315 <= _6193;
    end
    assign _6307 = _6203 == _5485;
    assign _6308 = _6200 & _6307;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6309 <= _6389;
        else
            if (_6308)
                _6309 <= _6193;
    end
    assign _6301 = _6203 == _5479;
    assign _6302 = _6200 & _6301;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6303 <= _6389;
        else
            if (_6302)
                _6303 <= _6193;
    end
    assign _6295 = _6203 == _5473;
    assign _6296 = _6200 & _6295;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6297 <= _6389;
        else
            if (_6296)
                _6297 <= _6193;
    end
    assign _6289 = _6203 == _5467;
    assign _6290 = _6200 & _6289;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6291 <= _6389;
        else
            if (_6290)
                _6291 <= _6193;
    end
    assign _6283 = _6203 == _5461;
    assign _6284 = _6200 & _6283;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6285 <= _6389;
        else
            if (_6284)
                _6285 <= _6193;
    end
    assign _6277 = _6203 == _5455;
    assign _6278 = _6200 & _6277;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6279 <= _6389;
        else
            if (_6278)
                _6279 <= _6193;
    end
    assign _6271 = _6203 == _5449;
    assign _6272 = _6200 & _6271;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6273 <= _6389;
        else
            if (_6272)
                _6273 <= _6193;
    end
    assign _6265 = _6203 == _5443;
    assign _6266 = _6200 & _6265;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6267 <= _6389;
        else
            if (_6266)
                _6267 <= _6193;
    end
    assign _6259 = _6203 == _5437;
    assign _6260 = _6200 & _6259;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6261 <= _6389;
        else
            if (_6260)
                _6261 <= _6193;
    end
    assign _6253 = _6203 == _5431;
    assign _6254 = _6200 & _6253;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6255 <= _6389;
        else
            if (_6254)
                _6255 <= _6193;
    end
    assign _6247 = _6203 == _5425;
    assign _6248 = _6200 & _6247;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6249 <= _6389;
        else
            if (_6248)
                _6249 <= _6193;
    end
    assign _6241 = _6203 == _5419;
    assign _6242 = _6200 & _6241;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6243 <= _6389;
        else
            if (_6242)
                _6243 <= _6193;
    end
    assign _6235 = _6203 == _5413;
    assign _6236 = _6200 & _6235;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6237 <= _6389;
        else
            if (_6236)
                _6237 <= _6193;
    end
    assign _6229 = _6203 == _5407;
    assign _6230 = _6200 & _6229;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6231 <= _6389;
        else
            if (_6230)
                _6231 <= _6193;
    end
    assign _6223 = _6203 == _5401;
    assign _6224 = _6200 & _6223;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6225 <= _6389;
        else
            if (_6224)
                _6225 <= _6193;
    end
    assign _6217 = _6203 == _5395;
    assign _6218 = _6200 & _6217;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6219 <= _6389;
        else
            if (_6218)
                _6219 <= _6193;
    end
    assign _6211 = _6203 == _4512;
    assign _6212 = _6200 & _6211;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6213 <= _6389;
        else
            if (_6212)
                _6213 <= _6193;
    end
    assign _7503 = _6203 + _4512;
    assign _7504 = _6200 ? _7503 : _6203;
    assign _367 = _7504;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6203 <= _4510;
        else
            _6203 <= _367;
    end
    assign _6205 = _6203 == _4510;
    assign _6206 = _6200 & _6205;
    assign _7511 = _3761 & _3776;
    assign _7512 = _7511 ? g_byte : _7509;
    assign _7510 = _7506 ? g_byte : _7509;
    assign _7513 = _3780 ? _7512 : _7510;
    assign _368 = _7513;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7509 <= _2256;
        else
            _7509 <= _368;
    end
    assign _7534 = g_byte[7:1];
    assign _7535 = { _3695,
                     _7534 };
    assign _7532 = g_byte[6:0];
    assign _7533 = { _7532,
                     _3695 };
    assign _370 = host_lane1_lsb_first;
    assign _7536 = _370 ? _7535 : _7533;
    assign _7537 = _3072 ? _7536 : _7531;
    assign _7538 = _3063 ? _7537 : _7531;
    assign _7539 = _3056 ? _7538 : _7531;
    assign _7540 = _3704 ? _7531 : _7539;
    assign _3556 = _593[127:120];
    assign _3555 = _593[119:112];
    assign _3554 = _593[111:104];
    assign _3553 = _593[103:96];
    assign _3552 = _593[95:88];
    assign _3551 = _593[87:80];
    assign _3550 = _593[79:72];
    assign _3549 = _593[71:64];
    assign _3548 = _593[63:56];
    assign _3547 = _593[55:48];
    assign _3546 = _593[47:40];
    assign _3545 = _593[39:32];
    assign _3544 = _593[31:24];
    assign _3543 = _593[23:16];
    assign _3542 = _593[15:8];
    assign _3541 = _593[7:0];
    assign _7523 = _7522[3:0];
    assign _371 = _7523;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3540 <= _3149;
        else
            _3540 <= _371;
    end
    always @* begin
        case (_3540)
        0:
            _3557 = _3541;
        1:
            _3557 = _3542;
        2:
            _3557 = _3543;
        3:
            _3557 = _3544;
        4:
            _3557 = _3545;
        5:
            _3557 = _3546;
        6:
            _3557 = _3547;
        7:
            _3557 = _3548;
        8:
            _3557 = _3549;
        9:
            _3557 = _3550;
        10:
            _3557 = _3551;
        11:
            _3557 = _3552;
        12:
            _3557 = _3553;
        13:
            _3557 = _3554;
        14:
            _3557 = _3555;
        default:
            _3557 = _3556;
        endcase
    end
    assign _7527 = _3427 ? _3557 : _7526;
    assign _372 = _7527;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7526 <= _2256;
        else
            _7526 <= _372;
    end
    assign _373 = _7526;
    assign _7317 = ~ _518;
    assign _7318 = _502 & _7317;
    assign _7319 = _7318 ? _373 : _6395;
    assign _7321 = _3015 ? _3750 : _7319;
    assign _7322 = _3003 ? _7321 : g_byte;
    assign _7528 = g_data_left ? _7322 : g_byte;
    assign _7529 = _2982 ? g_byte : _7528;
    assign _7530 = _3106 ? _7529 : g_byte;
    assign _7531 = _2974 ? _7530 : g_byte;
    assign _7541 = _3055 ? _7540 : _7531;
    assign _374 = _7541;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_byte <= _2256;
        else
            g_byte <= _374;
    end
    assign _7641 = _3761 ? _7509 : g_byte;
    assign _7549 = _7548 ? f_eng_d : _7546;
    assign _7547 = _7543 ? f_eng_d : _7546;
    assign _7550 = _3823 ? _7549 : _7547;
    assign _7551 = _391 ? _7546 : _7550;
    assign _375 = _7551;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7546 <= _2256;
        else
            _7546 <= _375;
    end
    assign _6179 = f_rx_sr[0:0];
    assign _6181 = { _6179,
                     _4634 };
    assign _6177 = f_rx_sr[7:7];
    assign _6178 = { _4634,
                     _6177 };
    assign _6182 = f_rx_msb ? _6181 : _6178;
    assign _6172 = f_rx_sr[1:0];
    assign _6174 = { _6172,
                     _666 };
    assign _6170 = f_rx_sr[7:6];
    assign _6171 = { _666,
                     _6170 };
    assign _6175 = f_rx_msb ? _6174 : _6171;
    assign _6165 = f_rx_sr[2:0];
    assign _6167 = { _6165,
                     _4510 };
    assign _6163 = f_rx_sr[7:5];
    assign _6164 = { _4510,
                     _6163 };
    assign _6168 = f_rx_msb ? _6167 : _6164;
    assign _6158 = f_rx_sr[3:0];
    assign _6160 = { _6158,
                     _3149 };
    assign _6156 = f_rx_sr[7:4];
    assign _6157 = { _3149,
                     _6156 };
    assign _6161 = f_rx_msb ? _6160 : _6157;
    assign _6151 = f_rx_sr[4:0];
    assign _6153 = { _6151,
                     _3178 };
    assign _6149 = f_rx_sr[7:3];
    assign _6150 = { _3178,
                     _6149 };
    assign _6154 = f_rx_msb ? _6153 : _6150;
    assign _6144 = f_rx_sr[5:0];
    assign _6146 = { _6144,
                     _3231 };
    assign _6142 = f_rx_sr[7:2];
    assign _6143 = { _3231,
                     _6142 };
    assign _6147 = f_rx_msb ? _6146 : _6143;
    assign _6137 = f_rx_sr[6:0];
    assign _6139 = { _6137,
                     _3144 };
    assign _6135 = f_rx_sr[7:1];
    assign _6136 = { _3144,
                     _6135 };
    assign _6140 = f_rx_msb ? _6139 : _6136;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7566 <= _3144;
        else
            _7566 <= _7563;
    end
    assign _7555 = f_a_rx_op == _3207;
    assign _7557 = _7555 ? _3187 : f_rx_msb;
    assign _7553 = f_a_rx_op == _2318;
    assign _7559 = _7553 ? _3144 : _7557;
    assign _7560 = f_act_en ? _7559 : f_rx_msb;
    assign _376 = _7560;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7563 <= _3144;
        else
            _7563 <= _376;
    end
    assign _7567 = _648 ? _7566 : _7563;
    assign f_rx_msb = _7567;
    assign _6133 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _6131 = f_rx_n[2:0];
    assign _6132 = _3178 - _6131;
    always @* begin
        case (_6132)
        0:
            _6183 = _6133;
        1:
            _6183 = _6140;
        2:
            _6183 = _6147;
        3:
            _6183 = _6154;
        4:
            _6183 = _6161;
        5:
            _6183 = _6168;
        6:
            _6183 = _6175;
        default:
            _6183 = _6182;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7595 <= _2256;
        else
            _7595 <= _7592;
    end
    assign _7585 = _6854[3:0];
    assign _7584 = f_rx_sr[3:0];
    assign _7586 = { _7584,
                     _7585 };
    assign _7582 = _6854[1:0];
    assign _7581 = f_rx_sr[5:0];
    assign _7583 = { _7581,
                     _7582 };
    assign _7579 = _6854[0:0];
    assign _7578 = f_rx_sr[6:0];
    assign _7580 = { _7578,
                     _7579 };
    always @* begin
        case (_6848)
        0:
            _7587 = _7580;
        1:
            _7587 = _7583;
        2:
            _7587 = _7586;
        default:
            _7587 = _6854;
        endcase
    end
    assign _7575 = f_rx_sr[7:4];
    assign _7574 = _6854[3:0];
    assign _7576 = { _7574,
                     _7575 };
    assign _7572 = f_rx_sr[7:2];
    assign _7571 = _6854[1:0];
    assign _7573 = { _7571,
                     _7572 };
    assign _7569 = f_rx_sr[7:1];
    always @* begin
        case (_6848)
        0:
            _6853 = _3754;
        1:
            _6853 = _2227;
        2:
            _6853 = _2228;
        default:
            _6853 = _3750;
        endcase
    end
    assign _6836 = _6834[7:4];
    assign _6837 = { _3149,
                     _6836 };
    assign _6832 = _6830[7:2];
    assign _6833 = { _3231,
                     _6832 };
    assign _6828 = _6826[7:1];
    assign _6829 = { _3144,
                     _6828 };
    assign _379 = host_rx_inv;
    assign _6823 = { _379,
                     _379 };
    assign _6824 = { _6823,
                     _6823 };
    assign _6825 = { _6824,
                     _6824 };
    assign _6826 = f_pins_s ^ _6825;
    assign _6822 = _6819[0:0];
    assign _6830 = _6822 ? _6829 : _6826;
    assign _6821 = _6819[1:1];
    assign _6834 = _6821 ? _6833 : _6830;
    assign _6820 = _6819[2:2];
    assign _6838 = _6820 ? _6837 : _6834;
    assign _6854 = _6838 & _6853;
    assign _7568 = _6854[0:0];
    assign _7570 = { _7568,
                     _7569 };
    always @* begin
        case (_6848)
        0:
            _7577 = _7570;
        1:
            _7577 = _7573;
        2:
            _7577 = _7576;
        default:
            _7577 = _6854;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _7588 = f_rx_sr;
        1:
            _7588 = _7577;
        2:
            _7588 = _7587;
        default:
            _7588 = f_rx_sr;
        endcase
    end
    assign _7589 = f_act_en ? _7588 : f_rx_sr;
    assign _380 = _7589;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7592 <= _2256;
        else
            _7592 <= _380;
    end
    assign _7596 = _648 ? _7595 : _7592;
    assign f_rx_sr = _7596;
    assign _6184 = f_partial ? _6183 : f_rx_sr;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_eng_d <= _2256;
        else
            f_eng_d <= _6184;
    end
    assign _7548 = f_eng_wait & f_eng_push;
    assign _7636 = _7548 ? f_eng_wait : _3144;
    assign _7542 = ~ f_eng_wait;
    assign _7543 = _7542 & f_eng_push;
    assign _7634 = _7543 ? _3187 : f_eng_wait;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7623 <= _3149;
        else
            _7623 <= _7620;
    end
    assign _7612 = _7610[3:0];
    assign _6846 = _383[4:3];
    assign _383 = host_rx_group;
    assign _6843 = _383[2:0];
    assign _6819 = _6818[2:0];
    assign _6844 = _6819 == _6843;
    assign _6847 = _6844 ? _6846 : _3231;
    assign _6817 = _385[39:35];
    assign _6816 = _385[34:30];
    assign _6815 = _385[29:25];
    assign _6814 = _385[24:20];
    assign _6813 = _385[19:15];
    assign _6812 = _385[14:10];
    assign _6811 = _385[9:5];
    assign _385 = host_rx_map;
    assign _6810 = _385[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _6818 = _6810;
        1:
            _6818 = _6811;
        2:
            _6818 = _6812;
        3:
            _6818 = _6813;
        4:
            _6818 = _6814;
        5:
            _6818 = _6815;
        6:
            _6818 = _6816;
        default:
            _6818 = _6817;
        endcase
    end
    assign _6839 = _6818[4:3];
    assign _6841 = _6839 == _3231;
    assign _6842 = ~ _6841;
    assign _6848 = _6842 ? _6839 : _6847;
    always @* begin
        case (_6848)
        0:
            _7609 = _4512;
        1:
            _7609 = _5395;
        2:
            _7609 = _5407;
        default:
            _7609 = _5431;
        endcase
    end
    assign _7604 = { gnd,
                     f_rx_n };
    assign _7610 = _7604 + _7609;
    assign _7611 = _5431 < _7610;
    assign _7614 = _7611 ? _3320 : _7612;
    assign _7600 = f_a_rx_op == _2416;
    assign _7602 = _7600 ? _3149 : f_rx_n;
    assign _7598 = f_a_rx_op == _3207;
    assign _7615 = _7598 ? _7614 : _7602;
    assign _7597 = f_a_rx_op == _2318;
    assign _7616 = _7597 ? _7614 : _7615;
    assign _7617 = f_act_en ? _7616 : f_rx_n;
    assign _386 = _7617;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7620 <= _3149;
        else
            _7620 <= _386;
    end
    assign _7624 = _648 ? _7623 : _7620;
    assign f_rx_n = _7624;
    assign _2312 = f_rx_n == _3149;
    assign _2313 = ~ _2312;
    assign _2308 = f_w_rx_pin[0:0];
    assign _2307 = ~ f_entry_now;
    assign f_partial = _2307 & _2308;
    assign _2310 = ~ f_partial;
    assign _2314 = _2310 | _2313;
    assign _2302 = f_w_rx_op == _2416;
    assign _2299 = f_w_rx_pin[2:2];
    assign _2300 = _400 & _2299;
    assign _2303 = _2300 & _2302;
    assign f_tb_store = _2303 & _2010;
    assign _2305 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _3231 : f_w_rx_op;
    assign _2297 = f_a_rx_op == _2416;
    assign _2298 = f_act_en & _2297;
    assign _2306 = _2298 & _2305;
    assign _2315 = _2306 & _2314;
    assign _3813 = _2315 & _1101;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_eng_push <= _3144;
        else
            f_eng_push <= _3813;
    end
    assign _3822 = f_eng_wait | f_eng_push;
    assign _3819 = _3761 | _3776;
    assign _3820 = ~ _3819;
    assign _3818 = ~ _3729;
    assign _3821 = _3818 & _3820;
    assign _3823 = _3821 & _3822;
    assign _7637 = _3823 ? _7636 : _7634;
    assign _1098 = _585[1:1];
    assign _1099 = _1098 ^ f_slot;
    assign _1100 = _648 & _1099;
    assign _1101 = ~ _1100;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7631 <= _3144;
        else
            _7631 <= _1101;
    end
    assign _389 = host_rx_commit;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7627 <= _3144;
        else
            _7627 <= f_viol_now;
    end
    assign _390 = _7627;
    assign _7628 = _390 & _389;
    assign _7632 = _7628 & _7631;
    assign _391 = _7632;
    assign _7639 = _391 ? _3144 : _7637;
    assign _392 = _7639;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_eng_wait <= _3144;
        else
            f_eng_wait <= _392;
    end
    assign _7640 = f_eng_wait ? _7546 : f_eng_d;
    assign _7642 = _3780 ? _7641 : _7640;
    assign _7643 = _3729 ? g_byte_0 : _7642;
    assign _393 = _7643;
    assign _394 = _393;
    assign _6192 = { gnd,
                     _394 };
    assign _396 = host_tx_data;
    assign _398 = host_tx_mark;
    assign _6191 = { _398,
                     _396 };
    assign _6193 = _523 ? _6192 : _6191;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6207 <= _6389;
        else
            if (_6206)
                _6207 <= _6193;
    end
    assign _7648 = _6190 + _4512;
    assign _7645 = ~ f_tx_empty;
    assign _4319 = ~ _518;
    assign _4320 = _502 & _4319;
    assign _4321 = ~ _4320;
    assign _4322 = _4318 & _4321;
    assign _4312 = ~ _588;
    assign _4313 = _590 & _4312;
    assign _4314 = ~ _4313;
    assign _4315 = _4311 & _4314;
    assign _4323 = _4315 | _4322;
    assign _1086 = _585[0:0];
    assign _1091 = _1086 ^ f_slot;
    assign _1092 = _648 & _1091;
    assign _1093 = ~ _1092;
    assign _2286 = _2264 == _3207;
    assign _2284 = _2264 == _2318;
    assign _2287 = _2284 | _2286;
    assign _2222 = _1328[93:91];
    assign _2221 = _1316[93:91];
    assign _2220 = _1307[93:91];
    assign _2219 = _664[93:91];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2219;
        1:
            f_w_rx_pin = _2220;
        2:
            f_w_rx_pin = _2221;
        default:
            f_w_rx_pin = _2222;
        endcase
    end
    assign _2279 = f_w_rx_pin[1:0];
    assign _2281 = _2279 == _2416;
    assign _2277 = ~ _2200;
    assign _2214 = _1328[88:87];
    assign _2213 = _1316[88:87];
    assign _2212 = _1307[88:87];
    assign _2211 = _664[88:87];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2211;
        1:
            f_w_rx_op = _2212;
        2:
            f_w_rx_op = _2213;
        default:
            f_w_rx_op = _2214;
        endcase
    end
    assign _2275 = f_w_rx_op == _3231;
    assign _400 = host_tbl_en;
    assign _2273 = _400 & _2010;
    assign _2276 = _2273 & _2275;
    assign _2278 = _2276 & _2277;
    assign _2282 = _2278 & _2281;
    assign f_tb_load = _2282 & _2287;
    assign _4296 = ~ f_tb_load;
    assign _2270 = f_a_tx_op == _3207;
    assign _2265 = f_rec[20:19];
    assign _2263 = _1328[86:85];
    assign _2262 = _1316[86:85];
    assign _2261 = _1307[86:85];
    assign _2260 = _664[86:85];
    always @* begin
        case (f_winner)
        0:
            _2264 = _2260;
        1:
            _2264 = _2261;
        2:
            _2264 = _2262;
        default:
            _2264 = _2263;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2265 : _2264;
    assign _2268 = f_a_tx_op == _2318;
    assign _2271 = _2268 | _2270;
    assign _4295 = f_act_en & _2271;
    assign _4297 = _4295 & _4296;
    assign _4298 = _4297 & _1093;
    assign _7644 = _4298 | _4323;
    assign _401 = _7644;
    assign _7646 = _401 & _7645;
    assign _7649 = _7646 ? _7648 : _6190;
    assign _402 = _7649;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _6190 <= _4510;
        else
            _6190 <= _402;
    end
    always @* begin
        case (_6190)
        0:
            _6394 = _6207;
        1:
            _6394 = _6213;
        2:
            _6394 = _6219;
        3:
            _6394 = _6225;
        4:
            _6394 = _6231;
        5:
            _6394 = _6237;
        6:
            _6394 = _6243;
        7:
            _6394 = _6249;
        8:
            _6394 = _6255;
        9:
            _6394 = _6261;
        10:
            _6394 = _6267;
        11:
            _6394 = _6273;
        12:
            _6394 = _6279;
        13:
            _6394 = _6285;
        14:
            _6394 = _6291;
        15:
            _6394 = _6297;
        16:
            _6394 = _6303;
        17:
            _6394 = _6309;
        18:
            _6394 = _6315;
        19:
            _6394 = _6321;
        20:
            _6394 = _6327;
        21:
            _6394 = _6333;
        22:
            _6394 = _6339;
        23:
            _6394 = _6345;
        24:
            _6394 = _6351;
        25:
            _6394 = _6357;
        26:
            _6394 = _6363;
        27:
            _6394 = _6369;
        28:
            _6394 = _6375;
        29:
            _6394 = _6381;
        30:
            _6394 = _6387;
        default:
            _6394 = _6393;
        endcase
    end
    assign _6395 = _6394[7:0];
    assign _7427 = ~ _588;
    assign _7428 = _590 & _7427;
    assign _7429 = _7428 ? _366 : _6395;
    assign _7431 = _2657 ? _3750 : _7429;
    assign _7656 = g_byte_0[7:1];
    assign _7657 = { _3623,
                     _7656 };
    assign _7654 = g_byte_0[6:0];
    assign _7655 = { _7654,
                     _3623 };
    assign _7658 = _405 ? _7657 : _7655;
    assign _7659 = _2714 ? _7658 : _7653;
    assign _7660 = _2705 ? _7659 : _7653;
    assign _7661 = _2698 ? _7660 : _7653;
    assign _7662 = _3632 ? _7653 : _7661;
    assign _7650 = g_data_left_0 ? _7432 : g_byte_0;
    assign _7651 = _2624 ? g_byte_0 : _7650;
    assign _7652 = _2748 ? _7651 : g_byte_0;
    assign _7653 = _2616 ? _7652 : g_byte_0;
    assign _7663 = _2697 ? _7662 : _7653;
    assign _403 = _7663;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_byte_0 <= _2256;
        else
            g_byte_0 <= _403;
    end
    assign _7432 = _2645 ? _7431 : g_byte_0;
    assign _7433 = _7432[0:0];
    assign _7441 = { _7433,
                     _7434,
                     _7435,
                     _7436,
                     _7437,
                     _7438,
                     _7439,
                     _7440 };
    assign _405 = host_lane0_lsb_first;
    assign _7442 = _405 ? _7432 : _7441;
    assign _7443 = _7442[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _7451 = _7443;
        1:
            _7451 = _7444;
        2:
            _7451 = _7445;
        3:
            _7451 = _7446;
        4:
            _7451 = _7447;
        5:
            _7451 = _7448;
        6:
            _7451 = _7449;
        default:
            _7451 = _7450;
        endcase
    end
    assign _407 = host_lane0_crc_inv;
    assign _409 = host_lane0_init;
    assign _7699 = g_crc_0[30:0];
    assign _7701 = { _7699,
                     _3144 };
    assign _7692 = g_crc_0[31:31];
    assign _7693 = _3623 ^ _7692;
    assign _7695 = _7693 ? _411 : _4113;
    assign _7689 = g_crc_0[30:0];
    assign _7691 = { _7689,
                     _3144 };
    assign _7696 = _7691 ^ _7695;
    assign _7685 = g_cnt_0[5:0];
    assign _7686 = _7685 < _534;
    assign _7687 = ~ _7686;
    assign _7680 = g_cnt_0[15:6];
    assign _7682 = _7680 == _4568;
    assign _7683 = ~ _7682;
    assign _7679 = ~ _562;
    assign _7684 = _7679 | _7683;
    assign _7688 = _7684 | _7687;
    assign _7697 = _7688 ? _7696 : _7678;
    assign _7698 = _2705 ? _7697 : _7678;
    assign _7702 = _6746 ? _7701 : _7698;
    assign _7703 = _2698 ? _7702 : _7678;
    assign _7704 = _3632 ? _7678 : _7703;
    assign _411 = host_lane0_poly;
    assign _7670 = g_crc_0[31:31];
    assign _7671 = _7453 ^ _7670;
    assign _7673 = _7671 ? _411 : _4113;
    assign _7667 = g_crc_0[30:0];
    assign _7669 = { _7667,
                     _3144 };
    assign _7674 = _7669 ^ _7673;
    assign _7664 = g_crc_0[30:0];
    assign _7666 = { _7664,
                     _3144 };
    assign _7675 = g_data_left_0 ? _7674 : _7666;
    assign _7676 = _2624 ? g_crc_0 : _7675;
    assign _7677 = _2748 ? _7676 : g_crc_0;
    assign _7678 = _2616 ? _7677 : g_crc_0;
    assign _7705 = _2697 ? _7704 : _7678;
    assign _7706 = _2724 ? _409 : _7705;
    assign _7708 = _3583 ? _4113 : _7706;
    assign _412 = _7708;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_crc_0 <= _4113;
        else
            g_crc_0 <= _412;
    end
    assign _6750 = g_crc_0[31:31];
    assign _6751 = _6750 ^ _407;
    assign _7452 = g_data_left_0 ? _7451 : _6751;
    assign _7453 = _2624 ? _3629 : _7452;
    always @* begin
        case (_573)
        0:
            _7721 = _7453;
        1:
            _7721 = _7719;
        2:
            _7721 = _7720;
        default:
            _7721 = _7453;
        endcase
    end
    assign _7722 = _2748 ? _7721 : _3187;
    assign _7723 = _2616 ? _7722 : f_lane0_out;
    assign _2612 = f_strobes[7:7];
    assign _2611 = f_strobes[6:6];
    assign _2610 = f_strobes[5:5];
    assign _2609 = f_strobes[4:4];
    assign _2608 = f_strobes[3:3];
    assign _2607 = f_strobes[2:2];
    assign _2606 = f_strobes[1:1];
    assign _2605 = f_strobes[0:0];
    assign _414 = host_lane0_samp_dly;
    always @* begin
        case (_414)
        0:
            f_samp0 = _2605;
        1:
            f_samp0 = _2606;
        2:
            f_samp0 = _2607;
        3:
            f_samp0 = _2608;
        4:
            f_samp0 = _2609;
        5:
            f_samp0 = _2610;
        6:
            f_samp0 = _2611;
        default:
            f_samp0 = _2612;
        endcase
    end
    assign _2599 = ~ _2593;
    assign _2600 = _2596 & _2599;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2596 <= _3144;
        else
            _2596 <= _2593;
    end
    assign _2597 = ~ _2596;
    assign _2589 = _672[7:7];
    assign _2588 = _672[6:6];
    assign _2587 = _672[5:5];
    assign _2586 = _672[4:4];
    assign _2585 = _672[3:3];
    assign _2584 = _672[2:2];
    assign _2583 = _672[1:1];
    assign _2582 = _672[0:0];
    assign _416 = host_lane0_clk_pin;
    always @* begin
        case (_416)
        0:
            _2590 = _2582;
        1:
            _2590 = _2583;
        2:
            _2590 = _2584;
        3:
            _2590 = _2585;
        4:
            _2590 = _2586;
        5:
            _2590 = _2587;
        6:
            _2590 = _2588;
        default:
            _2590 = _2589;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2593 <= _3144;
        else
            _2593 <= _2590;
    end
    assign _2598 = _2593 & _2597;
    assign _418 = host_lane0_clk_edge;
    assign _2601 = _418 ? _2600 : _2598;
    assign _2614 = _2433 ? f_samp0 : _2601;
    assign _2578 = g_ph_0 == _1978;
    assign _2575 = ~ _2574;
    assign _2568 = ~ _2567;
    assign _2576 = _2568 & _2575;
    assign _2579 = _2576 & _2578;
    assign _2580 = _2465 ? vdd : _2579;
    assign _2462 = ~ _2461;
    assign _2581 = _2462 & _2580;
    assign _2615 = _2434 ? _2614 : _2581;
    assign _7715 = ~ _2615;
    assign _7712 = _573 == _3207;
    assign _7709 = ~ _588;
    assign _7710 = _2423 & _7709;
    assign _7713 = _7710 & _7712;
    assign _7714 = _7713 & _2696;
    assign _7716 = _7714 & _7715;
    assign _7724 = _7716 ? _7426 : _7723;
    assign _7726 = _3598 ? _3187 : _7724;
    assign _7728 = _2737 ? _3187 : _7726;
    assign _7730 = _2724 ? _3187 : _7728;
    assign _7732 = _3583 ? _3187 : _7730;
    assign _419 = _7732;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _419;
    end
    assign _3596 = _2446 == f_lane0_out;
    assign _3597 = ~ _3596;
    assign _3590 = _573 == _3207;
    assign _3591 = ~ _3590;
    assign _3587 = ~ _579;
    assign _421 = host_lane0_readback;
    assign _3584 = ~ _588;
    assign _3585 = _2423 & _3584;
    assign _3586 = _3585 & _421;
    assign _3588 = _3586 & _3587;
    assign _3592 = _3588 & _3591;
    assign _3593 = _3592 & _2696;
    assign _3598 = _3593 & _3597;
    assign _5889 = _3598 | _2737;
    assign _5890 = _5889 | _2724;
    assign _5891 = _5890 | _3583;
    assign _7735 = _5891 ? _3144 : _7733;
    assign _422 = _7735;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_ck_slot_0 <= _3144;
        else
            g_ck_slot_0 <= _422;
    end
    assign _5894 = ~ _579;
    assign _424 = host_lane0_ck_en;
    assign _5892 = ~ _588;
    assign _5893 = _5892 & _424;
    assign _5895 = _5893 & _5894;
    assign _5897 = _5895 & _2423;
    assign _5901 = _5897 & g_ck_slot_0;
    assign _5902 = _5901 & _2696;
    assign f_strobe0 = _5902 & _5903;
    assign _7736 = f_strobe0 | f_strobe1;
    assign _425 = _7736;
    assign _7790 = f_strobes[6:0];
    assign _7791 = { _7790,
                     _425 };
    assign _7784 = f_lane_cmd == _3165;
    assign _7779 = _585[3:3];
    assign _7780 = _7779 ^ f_slot;
    assign _7781 = _648 & _7780;
    assign _7782 = ~ _7781;
    assign _7785 = _7782 & _7784;
    assign _7786 = _7785 & _518;
    assign _7787 = _7786 & _510;
    assign _7775 = f_lane_cmd == _3176;
    assign _7770 = _585[2:2];
    assign _7771 = _7770 ^ f_slot;
    assign _7772 = _648 & _7771;
    assign _7773 = ~ _7772;
    assign _7776 = _7773 & _7775;
    assign _7777 = _7776 & _588;
    assign _7778 = _7777 & _577;
    assign _7788 = _7778 | _7787;
    assign _7761 = _585[3:3];
    assign _7762 = _7761 ^ f_slot;
    assign _7763 = _648 & _7762;
    assign _7764 = ~ _7763;
    assign _7765 = ~ _7764;
    assign _7766 = _582 | _7765;
    assign _7767 = _3575 & _7766;
    assign _7758 = f_lane_cmd == _3167;
    assign _7753 = _585[3:3];
    assign _7754 = _7753 ^ f_slot;
    assign _7755 = _648 & _7754;
    assign _7756 = ~ _7755;
    assign _7759 = _7756 & _7758;
    assign _7760 = _7759 | _3570;
    assign _7768 = _7760 | _7767;
    assign _7745 = _585[2:2];
    assign _7746 = _7745 ^ f_slot;
    assign _7747 = _648 & _7746;
    assign _7748 = ~ _7747;
    assign _7749 = ~ _7748;
    assign _7750 = _582 | _7749;
    assign _7751 = _3575 & _7750;
    assign _7742 = f_lane_cmd == _3167;
    assign _7737 = _585[2:2];
    assign _7738 = _7737 ^ f_slot;
    assign _7739 = _648 & _7738;
    assign _7740 = ~ _7739;
    assign _7743 = _7740 & _7742;
    assign _7744 = _7743 | _3570;
    assign _7752 = _7744 | _7751;
    assign _7769 = _7752 | _7768;
    assign _7789 = _7769 | _7788;
    assign _426 = _7789;
    assign _7793 = _426 ? _2256 : _7791;
    assign _427 = _7793;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_strobes <= _2256;
        else
            f_strobes <= _427;
    end
    assign _2963 = f_strobes[0:0];
    assign _429 = host_lane1_samp_dly;
    always @* begin
        case (_429)
        0:
            f_samp1 = _2963;
        1:
            f_samp1 = _2964;
        2:
            f_samp1 = _2965;
        3:
            f_samp1 = _2966;
        4:
            f_samp1 = _2967;
        5:
            f_samp1 = _2968;
        6:
            f_samp1 = _2969;
        default:
            f_samp1 = _2970;
        endcase
    end
    assign _2960 = ~ _2954;
    assign _2961 = _2957 & _2960;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2957 <= _3144;
        else
            _2957 <= _2954;
    end
    assign _2958 = ~ _2957;
    assign _2950 = _672[7:7];
    assign _2949 = _672[6:6];
    assign _2948 = _672[5:5];
    assign _2947 = _672[4:4];
    assign _2946 = _672[3:3];
    assign _2945 = _672[2:2];
    assign _2944 = _672[1:1];
    assign _2943 = _672[0:0];
    assign _431 = host_lane1_clk_pin;
    always @* begin
        case (_431)
        0:
            _2951 = _2943;
        1:
            _2951 = _2944;
        2:
            _2951 = _2945;
        3:
            _2951 = _2946;
        4:
            _2951 = _2947;
        5:
            _2951 = _2948;
        6:
            _2951 = _2949;
        default:
            _2951 = _2950;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2954 <= _3144;
        else
            _2954 <= _2951;
    end
    assign _2959 = _2954 & _2958;
    assign _433 = host_lane1_clk_edge;
    assign _2962 = _433 ? _2961 : _2959;
    assign _2972 = _2797 ? f_samp1 : _2962;
    assign _2939 = g_ph == _1978;
    assign _2936 = ~ _2935;
    assign _2929 = ~ _2928;
    assign _2937 = _2929 & _2936;
    assign _2940 = _2937 & _2939;
    assign _2941 = _2829 ? vdd : _2940;
    assign _2826 = ~ _2825;
    assign _2942 = _2826 & _2941;
    assign _2973 = _2798 ? _2972 : _2942;
    assign _2795 = ~ _518;
    assign _8076 = ~ _3442;
    assign _3440 = f_pkt_addr1 < _3339;
    assign _3441 = ~ _3440;
    assign _3435 = { gnd,
                     _3432 };
    assign _435 = host_pkt1_start;
    assign _3434 = { gnd,
                     _435 };
    assign f_pkt_addr1 = _3434 + _3435;
    assign _3437 = f_pkt_addr1[12:12];
    assign _3438 = ~ _3437;
    assign _437 = host_pkt1_len;
    assign _7811 = 12'b000000000001;
    assign _7812 = _3432 + _7811;
    assign _7809 = _3432 + _7811;
    assign _7807 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7810 = _7807 ? _7809 : _3432;
    assign _3444 = _502 & _518;
    assign _3448 = _3444 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _3448;
    assign _7795 = f_pkt_wr1 ? _3144 : f_pkt_wv1;
    assign _7797 = f_pkt_acc1 ? _3187 : _7795;
    assign _7799 = f_spec_we ? _3144 : _7797;
    assign _438 = _7799;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_wv1 <= _3144;
        else
            f_pkt_wv1 <= _438;
    end
    assign _4437 = ~ f_pkt_wv1;
    assign _4444 = _4437 | f_pkt_wr1;
    assign _4435 = _502 & _518;
    assign f_pkt_push1 = _3124 & _4435;
    assign _4445 = f_pkt_push1 & _4444;
    assign f_pkt_acc1 = _4445 & _3442;
    assign _7813 = f_pkt_acc1 ? _7812 : _7810;
    assign _7815 = _7806 ? _4129 : _7813;
    assign _439 = _7815;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3432 <= _4129;
        else
            _3432 <= _439;
    end
    assign _3433 = _3432 < _437;
    assign _3439 = _3433 & _3438;
    assign _3442 = _3439 & _3441;
    assign _3428 = ~ _3427;
    assign _3423 = ~ _3422;
    assign _3418 = _2789 | _2787;
    assign _7841 = _7806 ? _3187 : _3416;
    assign _7843 = _7839 ? _3144 : _7841;
    assign _440 = _7843;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3416 <= _3144;
        else
            _3416 <= _440;
    end
    assign _3412 = ~ _518;
    assign _3413 = _502 & _3412;
    assign _3417 = _3413 & _3416;
    assign _3419 = _3417 & _3418;
    assign _3424 = _3419 & _3423;
    assign _3429 = _3424 & _3428;
    assign f_pkt_tx_req1 = _3429 & _3442;
    assign _4441 = f_pkt_tx_req1 | _3448;
    assign _7863 = f_pkt_wr0 ? _3144 : f_pkt_wv0;
    assign _3256 = 8'b10000000;
    assign _7848 = _3256 < _442;
    assign _442 = host_spec_locs;
    assign _7846 = _442 == _2256;
    assign _7849 = _7846 | _7848;
    assign _7851 = _7849 ? _3256 : _442;
    assign _7844 = _456 & _3241;
    assign _7852 = _7844 ? _7851 : _3258;
    assign _443 = _7852;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3258 <= _3256;
        else
            _3258 <= _443;
    end
    assign _3339 = { _3258,
                     _4510 };
    assign _3400 = f_pkt_addr0 < _3339;
    assign _3401 = ~ _3400;
    assign _3395 = { gnd,
                     _3392 };
    assign _445 = host_pkt0_start;
    assign _3394 = { gnd,
                     _445 };
    assign f_pkt_addr0 = _3394 + _3395;
    assign _3397 = f_pkt_addr0[12:12];
    assign _3398 = ~ _3397;
    assign _447 = host_pkt0_len;
    assign _7858 = _3392 + _7811;
    assign _7855 = _3392 + _7811;
    assign _7853 = f_pkt_g0 & f_pkt_tx_req0;
    assign _7856 = _7853 ? _7855 : _3392;
    assign _7859 = f_pkt_acc0 ? _7858 : _7856;
    assign _7861 = _7492 ? _4129 : _7859;
    assign _448 = _7861;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3392 <= _4129;
        else
            _3392 <= _448;
    end
    assign _3393 = _3392 < _447;
    assign _3399 = _3393 & _3398;
    assign _3402 = _3399 & _3401;
    assign f_pkt_wr0 = f_pkt_g0 & _3408;
    assign _4451 = ~ f_pkt_wv0;
    assign _4455 = _4451 | f_pkt_wr0;
    assign _4449 = _590 & _588;
    assign f_pkt_push0 = _2766 & _4449;
    assign _4456 = f_pkt_push0 & _4455;
    assign f_pkt_acc0 = _4456 & _3402;
    assign _7865 = f_pkt_acc0 ? _3187 : _7863;
    assign _450 = host_main_b_we;
    assign _452 = host_base_b_we;
    assign _454 = host_main_locs_we;
    assign _7276 = _454 | _452;
    assign _7277 = _7276 | _450;
    assign _7278 = _7277 & _3241;
    assign _456 = host_spec_locs_we;
    assign _7275 = _456 & _3241;
    assign f_spec_we = _7275 | _7278;
    assign _7867 = f_spec_we ? _3144 : _7865;
    assign _457 = _7867;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pkt_wv0 <= _3144;
        else
            f_pkt_wv0 <= _457;
    end
    assign _3404 = _590 & _588;
    assign _3408 = _3404 & f_pkt_wv0;
    assign _4438 = f_pkt_tx_req0 | _3408;
    assign _4439 = ~ _4438;
    assign _4440 = _3371 & _4439;
    assign f_pkt_g1 = _4440 & _4441;
    assign _7868 = f_pkt_g1 & f_pkt_tx_req1;
    assign _7870 = _7806 ? _3144 : _7868;
    assign _7872 = _7839 ? _3144 : _7870;
    assign _458 = _7872;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3427 <= _3144;
        else
            _3427 <= _458;
    end
    assign _8069 = _3427 ? _3187 : _3422;
    assign _459 = _3422;
    assign _3014 = ~ _459;
    assign _3008 = _585[3:3];
    assign _3007 = _585[0:0];
    assign _3009 = _3007 ^ _3008;
    assign _3010 = _648 & _3009;
    assign _3011 = ~ _3010;
    assign _3012 = ~ _3011;
    assign _3013 = f_tx_empty | _3012;
    assign _3005 = ~ _518;
    assign _3006 = _502 & _3005;
    assign _3015 = _3006 ? _3014 : _3013;
    assign _4317 = ~ _3015;
    assign _7880 = g_bitpos + _3176;
    assign _7881 = _3072 ? _7880 : _7878;
    assign _7882 = _3063 ? _7881 : _7878;
    assign _7883 = _3056 ? _7882 : _7878;
    assign _7884 = _3704 ? _7878 : _7883;
    assign _7874 = g_bitpos + _3176;
    assign _7875 = g_data_left ? _7874 : g_bitpos;
    assign _7876 = _2982 ? g_bitpos : _7875;
    assign _7877 = _3106 ? _7876 : g_bitpos;
    assign _7878 = _2974 ? _7877 : g_bitpos;
    assign _7885 = _3055 ? _7884 : _7878;
    assign _7887 = _3082 ? _3178 : _7885;
    assign _460 = _7887;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_bitpos <= _3178;
        else
            g_bitpos <= _460;
    end
    assign _3002 = g_bitpos == _3178;
    assign _7903 = _7902 ? _7900 : g_lim;
    assign _7904 = g_len_cap ? _7903 : g_lim;
    assign _461 = _7904;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_lim <= _2256;
        else
            g_lim <= _461;
    end
    assign _2994 = { _2256,
                     g_lim };
    assign _463 = host_lane1_frame_bits;
    assign _7895 = g_sr[3:0];
    assign _465 = host_lane1_len_max;
    assign _7896 = _465 < _7895;
    assign _7897 = _7896 ? _465 : _7895;
    assign _7899 = { _3144,
                     _7897,
                     _3178 };
    assign _467 = host_lane1_skip;
    assign _7893 = { _3231,
                     _467 };
    assign _7900 = _7893 + _7899;
    assign _7901 = { _2256,
                     _7900 };
    assign _7902 = _7901 < _463;
    assign _7925 = _7902 ? _3187 : g_len_known;
    assign _469 = host_lane1_len_pos;
    assign _7911 = g_cnt[5:0];
    assign _7912 = _7911 == _469;
    assign _7907 = g_cnt[15:6];
    assign _7909 = _7907 == _4568;
    assign _7905 = ~ _495;
    assign _471 = host_lane1_len_en;
    assign _7906 = _471 & _7905;
    assign _7910 = _7906 & _7909;
    assign _7913 = _7910 & _7912;
    assign _7915 = _7913 ? _3187 : g_len_cap;
    assign _7916 = _3063 ? _7915 : g_len_cap;
    assign _7917 = _3056 ? _7916 : g_len_cap;
    assign _7918 = _3704 ? g_len_cap : _7917;
    assign _7919 = _3055 ? _7918 : g_len_cap;
    assign _7921 = g_len_cap ? _3144 : _7919;
    assign _7923 = _3082 ? _3144 : _7921;
    assign _472 = _7923;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_len_cap <= _3144;
        else
            g_len_cap <= _472;
    end
    assign _7926 = g_len_cap ? _7925 : g_len_known;
    assign _7928 = _3082 ? _3144 : _7926;
    assign _473 = _7928;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_len_known <= _3144;
        else
            g_len_known <= _473;
    end
    assign _2995 = g_len_known ? _2994 : _463;
    assign _8058 = g_cnt + _8908;
    assign _8059 = _3063 ? _8058 : _8056;
    assign _8060 = _3056 ? _8059 : _8056;
    assign _8061 = _3704 ? _8056 : _8060;
    assign _8052 = g_cnt + _8908;
    assign _8053 = g_data_left ? _8052 : g_cnt;
    assign _8054 = _2982 ? g_cnt : _8053;
    assign _475 = host_lane1_crc_width;
    assign _8043 = g_left - _6687;
    assign _6662 = ~ g_data_left;
    assign _477 = host_lane1_align;
    assign _8027 = _518 & _477;
    assign _479 = host_lane1_sync_mask;
    assign _481 = host_lane1_sync;
    assign _7930 = _512 == _2318;
    assign _7931 = _7930 ? _2810 : g_prev;
    assign _7932 = _3055 ? _7931 : g_prev;
    assign _7934 = _3082 ? _3187 : _7932;
    assign _482 = _7934;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_prev <= vdd;
        else
            g_prev <= _482;
    end
    assign _3694 = _2810 == g_prev;
    assign _7936 = _7935 ? _2810 : _3690;
    assign _7937 = _3055 ? _3690 : _7936;
    assign _483 = _7937;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3690 <= _3144;
        else
            _3690 <= _483;
    end
    assign _3686 = ~ _2908;
    assign _2907 = ~ g_slip;
    assign _2902 = _2899[17:0];
    assign _2898 = 19'b0000000000000000000;
    assign _2896 = _2836 + _2838;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2899 <= _2898;
        else
            _2899 <= _2896;
    end
    assign _2900 = _2899[18:18];
    assign _2901 = ~ _2900;
    assign _2903 = { _2901,
                     _2902 };
    assign _2894 = _2886[17:0];
    assign _2892 = _2886[18:18];
    assign _2893 = ~ _2892;
    assign _2895 = { _2893,
                     _2894 };
    assign _2904 = _2895 < _2903;
    assign _2889 = _2886[17:0];
    assign _2884 = ~ _2864;
    assign _2883 = ~ _2882;
    assign _2885 = _2883 & _2884;
    assign _2879 = { gnd,
                     g_ph };
    assign _2872 = g_ph == _1978;
    assign _2873 = { _2872,
                     _2872 };
    assign _2874 = { _2873,
                     _2873 };
    assign _2875 = { _2874,
                     _2874 };
    assign _2876 = { _2875,
                     _2875 };
    assign _2877 = { _2876,
                     _2872 };
    assign _2870 = { gnd,
                     _2869 };
    assign _2878 = _2870 | _2877;
    assign _2863 = ~ _2862;
    assign _8006 = ~ g_hoff;
    assign _8003 = _2789 & _2817;
    assign _8004 = _8003 & _2819;
    assign _8005 = _8004 ? _2862 : g_hoff;
    assign _2931 = _2914 < g_ph;
    assign _2932 = ~ _2931;
    assign _2869 = g_ph - _8908;
    assign _7988 = g_ph + _8908;
    assign _7989 = _2935 ? _7988 : g_ph;
    assign _7990 = _2928 ? _2869 : _7989;
    assign _7992 = _2829 ? _1978 : _7990;
    assign _7993 = _2825 ? _2914 : _7992;
    assign _7995 = _7993 + _8908;
    assign _7971 = _7967 == _1916;
    assign _7963 = { gnd,
                     _491 };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7966 <= _1916;
        else
            _7966 <= _7963;
    end
    assign _7958 = 17'b00000000000000001;
    assign _7957 = { gnd,
                     _491 };
    assign _7959 = _7957 - _7958;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7962 <= _1916;
        else
            _7962 <= _7959;
    end
    assign _485 = host_lane1_div_frac;
    assign _7975 = { gnd,
                     _485 };
    assign _7977 = _7976[7:0];
    assign _7978 = _7973 ? _7977 : _7946;
    assign _7979 = _7943 ? _7978 : _7946;
    assign _7981 = _3082 ? _2256 : _7979;
    assign _486 = _7981;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _7946 <= _2256;
        else
            _7946 <= _486;
    end
    assign _7974 = { gnd,
                     _7946 };
    assign _7976 = _7974 + _7975;
    assign _7982 = _7976[8:8];
    assign _7983 = _7973 ? _7982 : g_extra;
    assign _7984 = _7943 ? _7983 : g_extra;
    assign _7986 = _3082 ? _3144 : _7984;
    assign _487 = _7986;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_extra <= _3144;
        else
            g_extra <= _487;
    end
    assign _7967 = g_extra ? _7966 : _7962;
    assign _7953 = { gnd,
                     g_ph };
    assign _7968 = _7953 == _7967;
    assign _2934 = _2908 & _2933;
    assign _2935 = _2934 & g_hoff;
    assign _7951 = ~ _2935;
    assign _2927 = ~ g_hoff;
    assign _2926 = _2908 & _2925;
    assign _2928 = _2926 & _2927;
    assign _7950 = ~ _2928;
    assign _7952 = _7950 & _7951;
    assign _7969 = _7952 & _7968;
    assign _2827 = ~ _2819;
    assign _2828 = _2789 | _2827;
    assign _2829 = _2817 & _2828;
    assign _7972 = _2829 ? _7971 : _7969;
    assign _7948 = ~ _2825;
    assign _7947 = ~ _2798;
    assign _7949 = _7947 & _7948;
    assign _7973 = _7949 & _7972;
    assign _7997 = _7973 ? _1978 : _7995;
    assign _7942 = ~ _2798;
    assign _7939 = _2789 & _2817;
    assign _7938 = _2787 | _1182;
    assign _7940 = _7938 | _7939;
    assign _7941 = _7940 | _2793;
    assign _7943 = _7941 & _7942;
    assign _7998 = _7943 ? _7997 : g_ph;
    assign _8000 = _3082 ? _1978 : _7998;
    assign _488 = _8000;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_ph <= _1978;
        else
            g_ph <= _488;
    end
    assign _2930 = g_ph < _2914;
    assign _2857 = _2488[7:7];
    assign _2856 = _2488[6:6];
    assign _2855 = _2488[5:5];
    assign _2854 = _2488[4:4];
    assign _2853 = _2488[3:3];
    assign _2852 = _2488[2:2];
    assign _2851 = _2488[1:1];
    assign _2850 = _2488[0:0];
    always @* begin
        case (_508)
        0:
            _2858 = _2850;
        1:
            _2858 = _2851;
        2:
            _2858 = _2852;
        3:
            _2858 = _2853;
        4:
            _2858 = _2854;
        5:
            _2858 = _2855;
        6:
            _2858 = _2856;
        default:
            _2858 = _2857;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2861 <= _3144;
        else
            _2861 <= _2858;
    end
    assign _2862 = _2861 == _2810;
    assign _2881 = ~ g_hoff;
    assign _2882 = _2881 & _2862;
    assign _2933 = _2882 ? _2932 : _2930;
    assign _2923 = _2886[17:0];
    assign _2921 = _2886[18:18];
    assign _2922 = ~ _2921;
    assign _2924 = { _2922,
                     _2923 };
    assign _2919 = _2916[17:0];
    assign _2910 = _491[15:1];
    assign _2911 = { _3144,
                     _2910 };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2914 <= _1978;
        else
            _2914 <= _2911;
    end
    assign _2916 = { gnd,
                     _2914,
                     _2318 };
    assign _2917 = _2916[18:18];
    assign _2918 = ~ _2917;
    assign _2920 = { _2918,
                     _2919 };
    assign _2925 = _2920 < _2924;
    assign _8001 = _2925 | _2933;
    assign _8002 = _2908 & _8001;
    assign _8007 = _8002 ? _8006 : _8005;
    assign _8008 = _2825 ? _2862 : _8007;
    assign _8010 = _3082 ? _3144 : _8008;
    assign _489 = _8010;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_hoff <= _3144;
        else
            g_hoff <= _489;
    end
    assign _2864 = g_hoff & _2863;
    assign _2880 = _2864 ? _2879 : _2878;
    assign _2886 = { _2880,
                     _2885,
                     vdd };
    assign _2887 = _2886[18:18];
    assign _2888 = ~ _2887;
    assign _2890 = { _2888,
                     _2889 };
    assign _2845 = _2842[17:0];
    assign _2838 = { _3178,
                     _491 };
    assign _491 = host_lane1_div_int;
    assign _2834 = _491[15:1];
    assign _2836 = { _3231,
                     _2834,
                     _3231 };
    assign _2839 = _2836 - _2838;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2842 <= _2898;
        else
            _2842 <= _2839;
    end
    assign _2843 = _2842[18:18];
    assign _2844 = ~ _2843;
    assign _2846 = { _2844,
                     _2845 };
    assign _2891 = _2846 < _2890;
    assign _2905 = _2891 & _2904;
    assign _1182 = g_mode == _2416;
    assign _2831 = _2787 | _1182;
    assign _2830 = _2817 & _2819;
    assign _2832 = _2830 & _2831;
    assign _2906 = _2832 & _2905;
    assign _2908 = _2906 & _2907;
    assign _7935 = _2908 | _2825;
    assign _8012 = _7935 ? _3187 : _3684;
    assign _8014 = _3055 ? _3144 : _8012;
    assign _8016 = _3082 ? _3144 : _8014;
    assign _492 = _8016;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3684 <= _3144;
        else
            _3684 <= _492;
    end
    assign _3680 = ~ _2798;
    assign _3681 = _2819 & _3680;
    assign _3685 = _3681 & _3684;
    assign _3687 = _3685 & _3686;
    assign _3691 = _3687 ? _3690 : _2810;
    assign _3679 = _512 == _2318;
    assign _3695 = _3679 ? _3694 : _3691;
    assign _8017 = _3056 ? _6631 : g_sr;
    assign _8018 = _3704 ? g_sr : _8017;
    assign _8019 = _3055 ? _8018 : g_sr;
    assign _8021 = _3082 ? _1978 : _8019;
    assign _493 = _8021;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_sr <= _1978;
        else
            g_sr <= _493;
    end
    assign _6630 = g_sr[14:0];
    assign _6631 = { _6630,
                     _3695 };
    assign _6632 = _6631 ^ _481;
    assign _6633 = _6632 & _479;
    assign _6635 = _6633 == _1978;
    assign _495 = host_lane1_crc_resid;
    assign _6625 = ~ _495;
    assign _6626 = _6625 | g_hunt;
    assign _6636 = _6626 & _6635;
    assign _8023 = _6636 ? _3144 : g_hunt;
    assign _8024 = _3056 ? _8023 : g_hunt;
    assign _8025 = _3704 ? g_hunt : _8024;
    assign _8026 = _3055 ? _8025 : g_hunt;
    assign _8028 = _3082 ? _8027 : _8026;
    assign _496 = _8028;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_hunt <= _3144;
        else
            g_hunt <= _496;
    end
    assign _6660 = ~ g_hunt;
    assign _6659 = _3055 & _3056;
    assign _6661 = _6659 & _6660;
    assign _6663 = _6661 & _6662;
    assign _6664 = _6663 & _3105;
    assign _8044 = _6664 ? _8043 : _8041;
    assign _3056 = ~ _2982;
    assign _8045 = _3056 ? _8044 : _8041;
    assign _8046 = _3704 ? _8041 : _8045;
    assign _8037 = g_left - _6687;
    assign _8038 = g_data_left ? g_left : _8037;
    assign _8039 = _2982 ? g_left : _8038;
    assign _8040 = _3106 ? _8039 : g_left;
    assign _8041 = _2974 ? _8040 : g_left;
    assign _8047 = _3055 ? _8046 : _8041;
    assign _8048 = _8035 ? _475 : _8047;
    assign _8050 = _3082 ? _666 : _8048;
    assign _497 = _8050;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_left <= _666;
        else
            g_left <= _497;
    end
    assign _3104 = g_left == _666;
    assign _3105 = ~ _3104;
    assign _3099 = _2982 | g_data_left;
    assign _3106 = _3099 | _3105;
    assign _8055 = _3106 ? _8054 : g_cnt;
    assign _8056 = _2974 ? _8055 : g_cnt;
    assign _8062 = _3055 ? _8061 : _8056;
    assign _8064 = _3082 ? _1978 : _8062;
    assign _498 = _8064;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_cnt <= _1978;
        else
            g_cnt <= _498;
    end
    assign g_data_left = g_cnt < _2995;
    assign _2983 = ~ _2982;
    assign _2997 = _2983 & g_data_left;
    assign _3003 = _2997 & _3002;
    assign _4316 = _2974 & _3003;
    assign _4318 = _4316 & _4317;
    assign _8065 = ~ _518;
    assign _8066 = _502 & _8065;
    assign _8067 = _8066 & _4318;
    assign _8071 = _8067 ? _3144 : _8069;
    assign _7805 = f_lane_cmd == _3165;
    assign _7800 = _585[3:3];
    assign _7801 = _7800 ^ f_slot;
    assign _7802 = _648 & _7801;
    assign _7803 = ~ _7802;
    assign _7806 = _7803 & _7805;
    assign _8073 = _7806 ? _3144 : _8071;
    assign _7831 = _585[3:3];
    assign _7832 = _7831 ^ f_slot;
    assign _7833 = _648 & _7832;
    assign _7834 = ~ _7833;
    assign _7835 = ~ _7834;
    assign _7836 = _582 | _7835;
    assign _7837 = _3575 & _7836;
    assign _7828 = f_lane_cmd == _3167;
    assign _7823 = _585[3:3];
    assign _7824 = _7823 ^ f_slot;
    assign _7825 = _648 & _7824;
    assign _7826 = ~ _7825;
    assign _7829 = _7826 & _7828;
    assign _7830 = _7829 | _3570;
    assign _7838 = _7830 | _7837;
    assign _7821 = f_lane_cmd == _2378;
    assign _7816 = _585[3:3];
    assign _7817 = _7816 ^ f_slot;
    assign _7818 = _648 & _7817;
    assign _7819 = ~ _7818;
    assign _7822 = _7819 & _7821;
    assign _7839 = _7822 | _7838;
    assign _8075 = _7839 ? _3144 : _8073;
    assign _499 = _8075;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3422 <= _3144;
        else
            _3422 <= _499;
    end
    assign _8077 = _3422 | _8076;
    assign _500 = _8077;
    assign _2790 = ~ _518;
    assign _502 = host_pkt1_en;
    assign _2791 = _502 & _2790;
    assign _2789 = g_mode == _2318;
    assign _2792 = _2789 & _2791;
    assign _2793 = _2792 & _500;
    assign _2794 = _2787 | _2793;
    assign _2796 = _2794 & _2795;
    assign _2974 = _2796 & _2973;
    assign _8095 = _2974 ? _8094 : g_run;
    assign _8113 = _3055 ? _8112 : _8095;
    assign _8115 = _3082 ? _3178 : _8113;
    assign _503 = _8115;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_run <= _3178;
        else
            g_run <= _503;
    end
    assign _2981 = g_run == _350;
    assign _505 = host_lane1_stuff;
    assign _2976 = _505 == _3231;
    assign _2977 = ~ _2976;
    assign _2982 = _2977 & _2981;
    assign _3704 = _2982 & _3703;
    assign _8128 = _3704 ? _8117 : _8127;
    assign _8117 = _2825 ? _3144 : g_slip;
    assign _8129 = _3055 ? _8128 : _8117;
    assign _8131 = _3082 ? _3144 : _8129;
    assign _506 = _8131;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_slip <= _3144;
        else
            g_slip <= _506;
    end
    assign _2819 = _512 == _3207;
    assign _2816 = ~ _2798;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2813 <= _3144;
        else
            _2813 <= _2810;
    end
    assign _2806 = _672[7:7];
    assign _2805 = _672[6:6];
    assign _2804 = _672[5:5];
    assign _2803 = _672[4:4];
    assign _2802 = _672[3:3];
    assign _2801 = _672[2:2];
    assign _2800 = _672[1:1];
    assign _2799 = _672[0:0];
    assign _508 = host_lane1_data_pin;
    always @* begin
        case (_508)
        0:
            _2807 = _2799;
        1:
            _2807 = _2800;
        2:
            _2807 = _2801;
        3:
            _2807 = _2802;
        4:
            _2807 = _2803;
        5:
            _2807 = _2804;
        6:
            _2807 = _2805;
        default:
            _2807 = _2806;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2810 <= _3144;
        else
            _2810 <= _2807;
    end
    assign _2814 = _2810 ^ _2813;
    assign _2815 = _518 & _2814;
    assign _2817 = _2815 & _2816;
    assign _2820 = _2817 & _2819;
    assign _2821 = _2820 & _2787;
    assign _2825 = _2821 & g_slip;
    assign _3029 = ~ _2825;
    assign _3053 = _3029 & _3052;
    assign _510 = host_lane1_samp_lane;
    assign _2797 = _518 & _510;
    assign _2798 = _514 | _2797;
    assign _3054 = _2798 ? _2972 : _3053;
    assign _512 = host_lane1_code;
    assign _3662 = _512 == _3207;
    assign _3663 = ~ _3662;
    assign _514 = host_lane1_clk_pin_en;
    assign _3659 = ~ _514;
    assign _516 = host_lane1_readback;
    assign _518 = host_lane1_dir;
    assign _3656 = ~ _518;
    assign _3657 = _2787 & _3656;
    assign _3658 = _3657 & _516;
    assign _3660 = _3658 & _3659;
    assign _3664 = _3660 & _3663;
    assign _3665 = _3664 & _3054;
    assign _3670 = _3665 & _3669;
    assign _8141 = _3670 ? _3231 : _8139;
    assign _8195 = _3055 ? _8194 : _8141;
    assign _3094 = f_lane_cmd == _2378;
    assign _3089 = _585[3:3];
    assign _3090 = _3089 ^ f_slot;
    assign _3091 = _648 & _3090;
    assign _3092 = ~ _3091;
    assign _3095 = _3092 & _3094;
    assign _8197 = _3095 ? _3231 : _8195;
    assign _8034 = f_lane_cmd == _2388;
    assign _8029 = _585[3:3];
    assign _8030 = _8029 ^ f_slot;
    assign _8031 = _648 & _8030;
    assign _8032 = ~ _8031;
    assign _8035 = _8032 & _8034;
    assign _8204 = _8035 ? _8203 : _8197;
    assign _3081 = f_lane_cmd == _3165;
    assign _3076 = _585[3:3];
    assign _3077 = _3076 ^ f_slot;
    assign _3078 = _648 & _3077;
    assign _3079 = ~ _3078;
    assign _3082 = _3079 & _3081;
    assign _8211 = _3082 ? _8210 : _8204;
    assign _3648 = _585[3:3];
    assign _3649 = _3648 ^ f_slot;
    assign _3650 = _648 & _3649;
    assign _3651 = ~ _3650;
    assign _3652 = ~ _3651;
    assign _3653 = _582 | _3652;
    assign _3654 = _3575 & _3653;
    assign _3645 = f_lane_cmd == _3167;
    assign _3640 = _585[3:3];
    assign _3641 = _3640 ^ f_slot;
    assign _3642 = _648 & _3641;
    assign _3643 = ~ _3642;
    assign _3646 = _3643 & _3645;
    assign _3647 = _3646 | _3570;
    assign _3655 = _3647 | _3654;
    assign _8213 = _3655 ? _3231 : _8211;
    assign _519 = _8213;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_mode <= _3231;
        else
            g_mode <= _519;
    end
    assign _2787 = g_mode == _3207;
    assign _3028 = _2787 & _518;
    assign _3055 = _3028 & _3054;
    assign _3057 = _3055 & _3056;
    assign _3062 = _3057 & _3061;
    assign _3063 = _3062 & g_data_left;
    assign _3072 = _3063 & _3071;
    assign g_rx_push = _3072 & _3074;
    assign _3085 = g_rx_push & _3084;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_push_r <= _3144;
        else
            g_push_r <= _3085;
    end
    assign _3124 = g_push_r | _3123;
    assign _3764 = _3124 & _3763;
    assign _3776 = _3764 & _3775;
    assign _7505 = ~ _3761;
    assign _7506 = _7505 & _3776;
    assign _8215 = _7506 ? _3187 : _3761;
    assign _8218 = _3780 ? _8217 : _8215;
    assign _520 = _8218;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3761 <= _3144;
        else
            _3761 <= _520;
    end
    assign _3779 = _3761 | _3776;
    assign _3778 = ~ _3729;
    assign _3780 = _3778 & _3779;
    assign _3724 = _585[2:2];
    assign _3723 = _585[0:0];
    assign _3725 = _3723 ^ _3724;
    assign _3726 = _648 & _3725;
    assign _3727 = ~ _3726;
    assign _3719 = _585[2:2];
    assign _3718 = _585[1:1];
    assign _3720 = _3718 ^ _3719;
    assign _3721 = _648 & _3720;
    assign _3722 = ~ _3721;
    assign _3728 = _522 ? _3727 : _3722;
    assign _3715 = _590 & _588;
    assign _3716 = ~ _3715;
    assign _2761 = ~ g_rx_push_0;
    assign _2755 = g_bitpos_0 + _3176;
    assign _2750 = ~ _2624;
    assign g_tx_bit_0 = _2616 & _2748;
    assign _2751 = g_tx_bit_0 & _2750;
    assign _2752 = _2751 & g_data_left_0;
    assign _2753 = _2714 | _2752;
    assign _2756 = _2753 ? _2755 : g_bitpos_0;
    assign _2758 = _2756 == _3178;
    assign _2759 = ~ _2758;
    assign _2739 = ~ _542;
    assign _2738 = _2737 & _588;
    assign _2740 = _2738 & _2739;
    assign _2760 = _2740 & _2759;
    assign _2762 = _2760 & _2761;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2765 <= _3144;
        else
            _2765 <= _2762;
    end
    assign _2725 = _2724 & _542;
    assign _2726 = ~ _2725;
    assign _2716 = g_bitpos_0 == _2388;
    assign g_rx_push_0 = _2714 & _2716;
    assign _2727 = g_rx_push_0 & _2726;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_push_r_0 <= _3144;
        else
            g_push_r_0 <= _2727;
    end
    assign _2766 = g_push_r_0 | _2765;
    assign _3717 = _2766 & _3716;
    assign _3729 = _3717 & _3728;
    assign _6926 = _3729 | _3780;
    assign _522 = host_rx_to_tx;
    assign _6927 = _522 & _6926;
    assign _523 = _6927;
    assign _6198 = _523 | _6197;
    assign _6200 = _6198 & _6199;
    assign _8219 = _6200 ^ _7646;
    assign _8225 = _8219 ? _8224 : _524;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8228 <= _666;
        else
            _8228 <= _8225;
    end
    assign _524 = _8228;
    assign f_tx_empty = _524 == _666;
    assign _2655 = f_tx_empty | _2654;
    assign _2647 = ~ _588;
    assign _2648 = _590 & _2647;
    assign _2657 = _2648 ? _2656 : _2655;
    assign _4310 = ~ _2657;
    assign _8236 = g_bitpos_0 + _3176;
    assign _2710 = g_cnt_0[5:0];
    assign _2711 = _2710 < _532;
    assign _2712 = ~ _2711;
    assign _2706 = g_cnt_0[15:6];
    assign _2708 = _2706 == _4568;
    assign _2709 = ~ _2708;
    assign _2713 = _2709 | _2712;
    assign _2714 = _2705 & _2713;
    assign _8237 = _2714 ? _8236 : _8234;
    assign _8238 = _2705 ? _8237 : _8234;
    assign _8239 = _2698 ? _8238 : _8234;
    assign _8240 = _3632 ? _8234 : _8239;
    assign _8230 = g_bitpos_0 + _3176;
    assign _8231 = g_data_left_0 ? _8230 : g_bitpos_0;
    assign _8232 = _2624 ? g_bitpos_0 : _8231;
    assign _8233 = _2748 ? _8232 : g_bitpos_0;
    assign _8234 = _2616 ? _8233 : g_bitpos_0;
    assign _8241 = _2697 ? _8240 : _8234;
    assign _8243 = _2724 ? _3178 : _8241;
    assign _525 = _8243;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_bitpos_0 <= _3178;
        else
            g_bitpos_0 <= _525;
    end
    assign _2644 = g_bitpos_0 == _3178;
    assign _8259 = _8258 ? _8256 : g_lim_0;
    assign _8260 = g_len_cap_0 ? _8259 : g_lim_0;
    assign _526 = _8260;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_lim_0 <= _2256;
        else
            g_lim_0 <= _526;
    end
    assign _2636 = { _2256,
                     g_lim_0 };
    assign _528 = host_lane0_frame_bits;
    assign _8251 = g_sr_0[3:0];
    assign _530 = host_lane0_len_max;
    assign _8252 = _530 < _8251;
    assign _8253 = _8252 ? _530 : _8251;
    assign _8255 = { _3144,
                     _8253,
                     _3178 };
    assign _532 = host_lane0_skip;
    assign _8249 = { _3231,
                     _532 };
    assign _8256 = _8249 + _8255;
    assign _8257 = { _2256,
                     _8256 };
    assign _8258 = _8257 < _528;
    assign _8281 = _8258 ? _3187 : g_len_known_0;
    assign _534 = host_lane0_len_pos;
    assign _8267 = g_cnt_0[5:0];
    assign _8268 = _8267 == _534;
    assign _8263 = g_cnt_0[15:6];
    assign _8265 = _8263 == _4568;
    assign _8261 = ~ _562;
    assign _536 = host_lane0_len_en;
    assign _8262 = _536 & _8261;
    assign _8266 = _8262 & _8265;
    assign _8269 = _8266 & _8268;
    assign _8271 = _8269 ? _3187 : g_len_cap_0;
    assign _8272 = _2705 ? _8271 : g_len_cap_0;
    assign _8273 = _2698 ? _8272 : g_len_cap_0;
    assign _8274 = _3632 ? g_len_cap_0 : _8273;
    assign _8275 = _2697 ? _8274 : g_len_cap_0;
    assign _8277 = g_len_cap_0 ? _3144 : _8275;
    assign _8279 = _2724 ? _3144 : _8277;
    assign _537 = _8279;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_len_cap_0 <= _3144;
        else
            g_len_cap_0 <= _537;
    end
    assign _8282 = g_len_cap_0 ? _8281 : g_len_known_0;
    assign _8284 = _2724 ? _3144 : _8282;
    assign _538 = _8284;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_len_known_0 <= _3144;
        else
            g_len_known_0 <= _538;
    end
    assign _2637 = g_len_known_0 ? _2636 : _528;
    assign _8414 = g_cnt_0 + _8908;
    assign _2703 = ~ g_hunt_0;
    assign _2699 = _2697 & _2698;
    assign _2704 = _2699 & _2703;
    assign _2705 = _2704 & g_data_left_0;
    assign _8415 = _2705 ? _8414 : _8412;
    assign _8416 = _2698 ? _8415 : _8412;
    assign _8417 = _3632 ? _8412 : _8416;
    assign _8408 = g_cnt_0 + _8908;
    assign _8409 = g_data_left_0 ? _8408 : g_cnt_0;
    assign _8410 = _2624 ? g_cnt_0 : _8409;
    assign _540 = host_lane0_crc_width;
    assign _8399 = g_left_0 - _6687;
    assign _6744 = ~ g_data_left_0;
    assign _542 = host_lane0_align;
    assign _8383 = _588 & _542;
    assign _544 = host_lane0_sync_mask;
    assign _546 = host_lane0_sync;
    assign _8286 = _573 == _2318;
    assign _8287 = _8286 ? _2446 : g_prev_0;
    assign _8288 = _2697 ? _8287 : g_prev_0;
    assign _8290 = _2724 ? _3187 : _8288;
    assign _547 = _8290;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _547;
    end
    assign _3622 = _2446 == g_prev_0;
    assign _8292 = _8291 ? _2446 : _3618;
    assign _8293 = _2697 ? _3618 : _8292;
    assign _548 = _8293;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3618 <= _3144;
        else
            _3618 <= _548;
    end
    assign _3614 = ~ _2547;
    assign _2546 = ~ g_slip_0;
    assign _2541 = _2538[17:0];
    assign _2535 = _2472 + _2474;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2538 <= _2898;
        else
            _2538 <= _2535;
    end
    assign _2539 = _2538[18:18];
    assign _2540 = ~ _2539;
    assign _2542 = { _2540,
                     _2541 };
    assign _2533 = _2525[17:0];
    assign _2531 = _2525[18:18];
    assign _2532 = ~ _2531;
    assign _2534 = { _2532,
                     _2533 };
    assign _2543 = _2534 < _2542;
    assign _2528 = _2525[17:0];
    assign _2523 = ~ _2503;
    assign _2522 = ~ _2521;
    assign _2524 = _2522 & _2523;
    assign _2518 = { gnd,
                     g_ph_0 };
    assign _2511 = g_ph_0 == _1978;
    assign _2512 = { _2511,
                     _2511 };
    assign _2513 = { _2512,
                     _2512 };
    assign _2514 = { _2513,
                     _2513 };
    assign _2515 = { _2514,
                     _2514 };
    assign _2516 = { _2515,
                     _2511 };
    assign _2509 = { gnd,
                     _2508 };
    assign _2517 = _2509 | _2516;
    assign _2502 = ~ _2501;
    assign _8362 = ~ g_hoff_0;
    assign _8359 = _2425 & _2453;
    assign _8360 = _8359 & _2455;
    assign _8361 = _8360 ? _2501 : g_hoff_0;
    assign _2570 = _2553 < g_ph_0;
    assign _2571 = ~ _2570;
    assign _2508 = g_ph_0 - _8908;
    assign _8344 = g_ph_0 + _8908;
    assign _8345 = _2574 ? _8344 : g_ph_0;
    assign _8346 = _2567 ? _2508 : _8345;
    assign _8348 = _2465 ? _1978 : _8346;
    assign _8349 = _2461 ? _2553 : _8348;
    assign _8351 = _8349 + _8908;
    assign _8327 = _8323 == _1916;
    assign _8319 = { gnd,
                     _558 };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8322 <= _1916;
        else
            _8322 <= _8319;
    end
    assign _8313 = { gnd,
                     _558 };
    assign _8315 = _8313 - _7958;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8318 <= _1916;
        else
            _8318 <= _8315;
    end
    assign _550 = host_lane0_div_frac;
    assign _8331 = { gnd,
                     _550 };
    assign _8333 = _8332[7:0];
    assign _8334 = _8329 ? _8333 : _8302;
    assign _8335 = _8299 ? _8334 : _8302;
    assign _8337 = _2724 ? _2256 : _8335;
    assign _551 = _8337;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8302 <= _2256;
        else
            _8302 <= _551;
    end
    assign _8330 = { gnd,
                     _8302 };
    assign _8332 = _8330 + _8331;
    assign _8338 = _8332[8:8];
    assign _8339 = _8329 ? _8338 : g_extra_0;
    assign _8340 = _8299 ? _8339 : g_extra_0;
    assign _8342 = _2724 ? _3144 : _8340;
    assign _552 = _8342;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_extra_0 <= _3144;
        else
            g_extra_0 <= _552;
    end
    assign _8323 = g_extra_0 ? _8322 : _8318;
    assign _8309 = { gnd,
                     g_ph_0 };
    assign _8324 = _8309 == _8323;
    assign _2573 = _2547 & _2572;
    assign _2574 = _2573 & g_hoff_0;
    assign _8307 = ~ _2574;
    assign _2566 = ~ g_hoff_0;
    assign _2565 = _2547 & _2564;
    assign _2567 = _2565 & _2566;
    assign _8306 = ~ _2567;
    assign _8308 = _8306 & _8307;
    assign _8325 = _8308 & _8324;
    assign _2463 = ~ _2455;
    assign _2464 = _2425 | _2463;
    assign _2465 = _2453 & _2464;
    assign _8328 = _2465 ? _8327 : _8325;
    assign _8304 = ~ _2461;
    assign _8303 = ~ _2434;
    assign _8305 = _8303 & _8304;
    assign _8329 = _8305 & _8328;
    assign _8353 = _8329 ? _1978 : _8351;
    assign _8298 = ~ _2434;
    assign _8295 = _2425 & _2453;
    assign _8294 = _2423 | _1148;
    assign _8296 = _8294 | _8295;
    assign _8297 = _8296 | _2429;
    assign _8299 = _8297 & _8298;
    assign _8354 = _8299 ? _8353 : g_ph_0;
    assign _8356 = _2724 ? _1978 : _8354;
    assign _553 = _8356;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_ph_0 <= _1978;
        else
            g_ph_0 <= _553;
    end
    assign _2569 = g_ph_0 < _2553;
    assign _2496 = _2488[7:7];
    assign _2495 = _2488[6:6];
    assign _2494 = _2488[5:5];
    assign _2493 = _2488[4:4];
    assign _2492 = _2488[3:3];
    assign _2491 = _2488[2:2];
    assign _2490 = _2488[1:1];
    assign _555 = pins_hn;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2488 <= _2256;
        else
            _2488 <= _555;
    end
    assign _2489 = _2488[0:0];
    always @* begin
        case (_575)
        0:
            _2497 = _2489;
        1:
            _2497 = _2490;
        2:
            _2497 = _2491;
        3:
            _2497 = _2492;
        4:
            _2497 = _2493;
        5:
            _2497 = _2494;
        6:
            _2497 = _2495;
        default:
            _2497 = _2496;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2500 <= _3144;
        else
            _2500 <= _2497;
    end
    assign _2501 = _2500 == _2446;
    assign _2520 = ~ g_hoff_0;
    assign _2521 = _2520 & _2501;
    assign _2572 = _2521 ? _2571 : _2569;
    assign _2562 = _2525[17:0];
    assign _2560 = _2525[18:18];
    assign _2561 = ~ _2560;
    assign _2563 = { _2561,
                     _2562 };
    assign _2558 = _2555[17:0];
    assign _2549 = _558[15:1];
    assign _2550 = { _3144,
                     _2549 };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2553 <= _1978;
        else
            _2553 <= _2550;
    end
    assign gnd = 1'b0;
    assign _2555 = { gnd,
                     _2553,
                     _2318 };
    assign _2556 = _2555[18:18];
    assign _2557 = ~ _2556;
    assign _2559 = { _2557,
                     _2558 };
    assign _2564 = _2559 < _2563;
    assign _8357 = _2564 | _2572;
    assign _8358 = _2547 & _8357;
    assign _8363 = _8358 ? _8362 : _8361;
    assign _8364 = _2461 ? _2501 : _8363;
    assign _8366 = _2724 ? _3144 : _8364;
    assign _556 = _8366;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_hoff_0 <= _3144;
        else
            g_hoff_0 <= _556;
    end
    assign _2503 = g_hoff_0 & _2502;
    assign _2519 = _2503 ? _2518 : _2517;
    assign _2525 = { _2519,
                     _2524,
                     vdd };
    assign _2526 = _2525[18:18];
    assign _2527 = ~ _2526;
    assign _2529 = { _2527,
                     _2528 };
    assign _2481 = _2478[17:0];
    assign _2474 = { _3178,
                     _558 };
    assign _558 = host_lane0_div_int;
    assign _2470 = _558[15:1];
    assign _2472 = { _3231,
                     _2470,
                     _3231 };
    assign _2475 = _2472 - _2474;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2478 <= _2898;
        else
            _2478 <= _2475;
    end
    assign _2479 = _2478[18:18];
    assign _2480 = ~ _2479;
    assign _2482 = { _2480,
                     _2481 };
    assign _2530 = _2482 < _2529;
    assign _2544 = _2530 & _2543;
    assign _1148 = g_mode_0 == _2416;
    assign _2467 = _2423 | _1148;
    assign _2466 = _2453 & _2455;
    assign _2468 = _2466 & _2467;
    assign _2545 = _2468 & _2544;
    assign _2547 = _2545 & _2546;
    assign _8291 = _2547 | _2461;
    assign _8368 = _8291 ? _3187 : _3612;
    assign _8370 = _2697 ? _3144 : _8368;
    assign _8372 = _2724 ? _3144 : _8370;
    assign _559 = _8372;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3612 <= _3144;
        else
            _3612 <= _559;
    end
    assign _3608 = ~ _2434;
    assign _3609 = _2455 & _3608;
    assign _3613 = _3609 & _3612;
    assign _3615 = _3613 & _3614;
    assign _3619 = _3615 ? _3618 : _2446;
    assign _3607 = _573 == _2318;
    assign _3623 = _3607 ? _3622 : _3619;
    assign _8373 = _2698 ? _6723 : g_sr_0;
    assign _8374 = _3632 ? g_sr_0 : _8373;
    assign _8375 = _2697 ? _8374 : g_sr_0;
    assign _8377 = _2724 ? _1978 : _8375;
    assign _560 = _8377;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_sr_0 <= _1978;
        else
            g_sr_0 <= _560;
    end
    assign _6722 = g_sr_0[14:0];
    assign _6723 = { _6722,
                     _3623 };
    assign _6724 = _6723 ^ _546;
    assign _6725 = _6724 & _544;
    assign _6727 = _6725 == _1978;
    assign _562 = host_lane0_crc_resid;
    assign _6717 = ~ _562;
    assign _6718 = _6717 | g_hunt_0;
    assign _6728 = _6718 & _6727;
    assign _8379 = _6728 ? _3144 : g_hunt_0;
    assign _8380 = _2698 ? _8379 : g_hunt_0;
    assign _8381 = _3632 ? g_hunt_0 : _8380;
    assign _8382 = _2697 ? _8381 : g_hunt_0;
    assign _8384 = _2724 ? _8383 : _8382;
    assign _563 = _8384;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_hunt_0 <= _3144;
        else
            g_hunt_0 <= _563;
    end
    assign _6742 = ~ g_hunt_0;
    assign _6741 = _2697 & _2698;
    assign _6743 = _6741 & _6742;
    assign _6745 = _6743 & _6744;
    assign _6746 = _6745 & _2747;
    assign _8400 = _6746 ? _8399 : _8397;
    assign _2698 = ~ _2624;
    assign _8401 = _2698 ? _8400 : _8397;
    assign _8402 = _3632 ? _8397 : _8401;
    assign _8393 = g_left_0 - _6687;
    assign _8394 = g_data_left_0 ? g_left_0 : _8393;
    assign _8395 = _2624 ? g_left_0 : _8394;
    assign _8396 = _2748 ? _8395 : g_left_0;
    assign _8397 = _2616 ? _8396 : g_left_0;
    assign _8403 = _2697 ? _8402 : _8397;
    assign _8404 = _8391 ? _540 : _8403;
    assign _8406 = _2724 ? _666 : _8404;
    assign _564 = _8406;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_left_0 <= _666;
        else
            g_left_0 <= _564;
    end
    assign _2746 = g_left_0 == _666;
    assign _2747 = ~ _2746;
    assign _2741 = _2624 | g_data_left_0;
    assign _2748 = _2741 | _2747;
    assign _8411 = _2748 ? _8410 : g_cnt_0;
    assign _8412 = _2616 ? _8411 : g_cnt_0;
    assign _8418 = _2697 ? _8417 : _8412;
    assign _8420 = _2724 ? _1978 : _8418;
    assign _565 = _8420;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_cnt_0 <= _1978;
        else
            g_cnt_0 <= _565;
    end
    assign g_data_left_0 = g_cnt_0 < _2637;
    assign _2625 = ~ _2624;
    assign _2639 = _2625 & g_data_left_0;
    assign _2645 = _2639 & _2644;
    assign _4309 = _2616 & _2645;
    assign _4311 = _4309 & _4310;
    assign _8421 = ~ _588;
    assign _8422 = _590 & _8421;
    assign _8423 = _8422 & _4311;
    assign _8427 = _8423 ? _3144 : _8425;
    assign _8429 = _7492 ? _3144 : _8427;
    assign _8431 = _7485 ? _3144 : _8429;
    assign _566 = _8431;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3382 <= _3144;
        else
            _3382 <= _566;
    end
    assign _8433 = _3382 | _8432;
    assign _567 = _8433;
    assign _2426 = ~ _588;
    assign _2427 = _590 & _2426;
    assign _2428 = _2425 & _2427;
    assign _2429 = _2428 & _567;
    assign _2430 = _2423 | _2429;
    assign _2432 = _2430 & _2431;
    assign _2616 = _2432 & _2615;
    assign _8451 = _2616 ? _8450 : g_run_0;
    assign _8469 = _2697 ? _8468 : _8451;
    assign _8471 = _2724 ? _3178 : _8469;
    assign _568 = _8471;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_run_0 <= _3178;
        else
            g_run_0 <= _568;
    end
    assign _2623 = g_run_0 == _343;
    assign _570 = host_lane0_stuff;
    assign _2618 = _570 == _3231;
    assign _2619 = ~ _2618;
    assign _2624 = _2619 & _2623;
    assign _3632 = _2624 & _3631;
    assign _8484 = _3632 ? _8473 : _8483;
    assign _8473 = _2461 ? _3144 : g_slip_0;
    assign _8485 = _2697 ? _8484 : _8473;
    assign _8487 = _2724 ? _3144 : _8485;
    assign _571 = _8487;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_slip_0 <= _3144;
        else
            g_slip_0 <= _571;
    end
    assign _573 = host_lane0_code;
    assign _2455 = _573 == _3207;
    assign _2452 = ~ _2434;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2449 <= _3144;
        else
            _2449 <= _2446;
    end
    assign _2442 = _672[7:7];
    assign _2441 = _672[6:6];
    assign _2440 = _672[5:5];
    assign _2439 = _672[4:4];
    assign _2438 = _672[3:3];
    assign _2437 = _672[2:2];
    assign _2436 = _672[1:1];
    assign _2435 = _672[0:0];
    assign _575 = host_lane0_data_pin;
    always @* begin
        case (_575)
        0:
            _2443 = _2435;
        1:
            _2443 = _2436;
        2:
            _2443 = _2437;
        3:
            _2443 = _2438;
        4:
            _2443 = _2439;
        5:
            _2443 = _2440;
        6:
            _2443 = _2441;
        default:
            _2443 = _2442;
        endcase
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _2446 <= _3144;
        else
            _2446 <= _2443;
    end
    assign _2450 = _2446 ^ _2449;
    assign _2451 = _588 & _2450;
    assign _2453 = _2451 & _2452;
    assign _2456 = _2453 & _2455;
    assign _2457 = _2456 & _2423;
    assign _2461 = _2457 & g_slip_0;
    assign _2671 = ~ _2461;
    assign _2695 = _2671 & _2694;
    assign _577 = host_lane0_samp_lane;
    assign _2433 = _588 & _577;
    assign _579 = host_lane0_clk_pin_en;
    assign _2434 = _579 | _2433;
    assign _2696 = _2434 ? _2614 : _2695;
    assign _2423 = g_mode_0 == _3207;
    assign _2670 = _2423 & _588;
    assign _2697 = _2670 & _2696;
    assign _8551 = _2697 ? _8550 : _8497;
    assign _2736 = f_lane_cmd == _3173;
    assign _2731 = _585[2:2];
    assign _2732 = _2731 ^ f_slot;
    assign _2733 = _648 & _2732;
    assign _2734 = ~ _2733;
    assign _2737 = _2734 & _2736;
    assign _8553 = _2737 ? _3231 : _8551;
    assign _8390 = f_lane_cmd == _3171;
    assign _8385 = _585[2:2];
    assign _8386 = _8385 ^ f_slot;
    assign _8387 = _648 & _8386;
    assign _8388 = ~ _8387;
    assign _8391 = _8388 & _8390;
    assign _8560 = _8391 ? _8559 : _8553;
    assign _2723 = f_lane_cmd == _3176;
    assign _2718 = _585[2:2];
    assign _2719 = _2718 ^ f_slot;
    assign _2720 = _648 & _2719;
    assign _2721 = ~ _2720;
    assign _2724 = _2721 & _2723;
    assign _8567 = _2724 ? _8566 : _8560;
    assign _3576 = _585[2:2];
    assign _3577 = _3576 ^ f_slot;
    assign _3578 = _648 & _3577;
    assign _3579 = ~ _3578;
    assign _3580 = ~ _3579;
    assign _3581 = _582 | _3580;
    assign _3582 = _3575 & _3581;
    assign _3564 = f_lane_cmd == _3167;
    assign _3559 = _585[2:2];
    assign _3560 = _3559 ^ f_slot;
    assign _3561 = _648 & _3560;
    assign _3562 = ~ _3561;
    assign _3565 = _3562 & _3564;
    assign _3571 = _3565 | _3570;
    assign _3583 = _3571 | _3582;
    assign _8569 = _3583 ? _3231 : _8567;
    assign _580 = _8569;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            g_mode_0 <= _3231;
        else
            g_mode_0 <= _580;
    end
    assign _2425 = g_mode_0 == _2318;
    assign _3378 = _2425 | _2423;
    assign _7491 = f_lane_cmd == _3176;
    assign _7486 = _585[2:2];
    assign _7487 = _7486 ^ f_slot;
    assign _7488 = _648 & _7487;
    assign _7489 = ~ _7488;
    assign _7492 = _7489 & _7491;
    assign _8575 = _7492 ? _3187 : _3376;
    assign _7477 = _585[2:2];
    assign _7478 = _7477 ^ f_slot;
    assign _7479 = _648 & _7478;
    assign _7480 = ~ _7479;
    assign _7481 = ~ _7480;
    assign _582 = host_halt_both;
    assign _7482 = _582 | _7481;
    assign _7483 = _3575 & _7482;
    assign _7474 = f_lane_cmd == _3167;
    assign _7469 = _585[2:2];
    assign _7470 = _7469 ^ f_slot;
    assign _7471 = _648 & _7470;
    assign _7472 = ~ _7471;
    assign _7475 = _7472 & _7474;
    assign _7476 = _7475 | _3570;
    assign _7484 = _7476 | _7483;
    assign _2206 = _1328[81:79];
    assign _2205 = _1316[81:79];
    assign _2204 = _1307[81:79];
    assign _2203 = _664[81:79];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _2203;
        1:
            f_w_tx_pin = _2204;
        2:
            f_w_tx_pin = _2205;
        default:
            f_w_tx_pin = _2206;
        endcase
    end
    assign _2199 = _1328[78:78];
    assign _2198 = _1316[78:78];
    assign _2197 = _1307[78:78];
    assign _2196 = _664[78:78];
    always @* begin
        case (f_winner)
        0:
            _2200 = _2196;
        1:
            _2200 = _2197;
        2:
            _2200 = _2198;
        default:
            _2200 = _2199;
        endcase
    end
    assign _8570 = ~ _2200;
    assign _8571 = _2010 & _8570;
    assign _8573 = _8571 ? f_w_tx_pin : _3178;
    assign f_lane_cmd = _8573;
    assign _7467 = f_lane_cmd == _3173;
    assign _585 = host_owners;
    assign _7462 = _585[2:2];
    assign _7463 = _7462 ^ f_slot;
    assign _7464 = _648 & _7463;
    assign _7465 = ~ _7464;
    assign _7468 = _7465 & _7467;
    assign _7485 = _7468 | _7484;
    assign _8577 = _7485 ? _3144 : _8575;
    assign _586 = _8577;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3376 <= _3144;
        else
            _3376 <= _586;
    end
    assign _588 = host_lane0_dir;
    assign _3372 = ~ _588;
    assign _590 = host_pkt0_en;
    assign _3373 = _590 & _3372;
    assign _3377 = _3373 & _3376;
    assign _3379 = _3377 & _3378;
    assign _3384 = _3379 & _3383;
    assign _3389 = _3384 & _3388;
    assign f_pkt_tx_req0 = _3389 & _3402;
    assign _4452 = f_pkt_tx_req0 | _3408;
    assign _3366 = f_fetch_rd | f_sweeping;
    assign _3370 = _3366 | f_store_we;
    assign _3371 = ~ _3370;
    assign f_pkt_g0 = _3371 & _4452;
    assign _7522 = f_pkt_g0 ? _7521 : _7519;
    assign _8578 = _7522[11:4];
    assign _3368 = ~ f_sweeping;
    assign _592 = host_rec_we;
    assign _3367 = _592 & _3241;
    assign f_store_we = _3367 & _3368;
    assign _8580 = f_store_we ? _8579 : _8578;
    assign _8582 = f_sweeping ? _8581 : _8580;
    assign _3357 = _1362 == _618;
    assign _3358 = ~ _3357;
    assign _3354 = _1575 == _618;
    assign _3355 = ~ _3354;
    assign _3356 = f_fire1 & _3355;
    assign f_late_leaves = f_fire0 ? _3358 : _3356;
    assign _3360 = ~ f_late_leaves;
    assign _3352 = f_beat == _3171;
    assign _3353 = f_late & _3352;
    assign _3361 = _3353 & _3360;
    assign _3348 = f_beat < _3173;
    assign _3349 = _3348 | _712;
    assign _3350 = f_in_fetch & _3349;
    assign f_fetch_rd = _3350 | _3361;
    assign _8587 = f_fetch_rd ? _8586 : _8582;
    assign _8647 = _8646[_8587];
    always @(posedge _643) begin
        if (_8656)
            _8657 <= _8647;
    end
    assign _8778 = { _8657,
                     _8665,
                     _8673,
                     _8681,
                     _8689,
                     _8697,
                     _8705,
                     _8713,
                     _8721,
                     _8729,
                     _8737,
                     _8745,
                     _8753,
                     _8761,
                     _8769,
                     _8777 };
    assign _593 = _8778;
    assign _725 = _648 ? _724 : _593;
    assign _8782 = f_beat == _3176;
    assign _8783 = _8782 ? _725 : _595;
    assign _8784 = f_late ? _8783 : _595;
    assign _8780 = _633 == _3207;
    assign _8785 = _8780 ? _8784 : _595;
    assign _8779 = _633 == _2318;
    assign _8787 = _8779 ? _8786 : _8785;
    assign _594 = _8787;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3224 <= _8962;
        else
            _3224 <= _594;
    end
    assign _8791 = _648 ? _8790 : _3224;
    assign _595 = _8791;
    assign _742 = _595[63:56];
    assign _740 = f_beat == _3176;
    assign _717 = f_in_fetch | f_late;
    assign _741 = _717 & _740;
    assign _744 = _741 ? _743 : _742;
    assign _745 = _744[7:7];
    assign _792 = _745 ? _791 : _3178;
    assign _823 = _792 < _822;
    assign _824 = _823 ? _822 : _792;
    assign _887 = _824 < _886;
    assign _888 = _887 ? _886 : _824;
    assign _1015 = _888 < _1014;
    assign _1016 = _1015 ? _1014 : _888;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1252 <= _3178;
        else
            _1252 <= _1016;
    end
    assign f_adjage0 = _648 ? _1255 : _1252;
    always @* begin
        case (f_winner)
        0:
            _7052 = f_adjage0;
        1:
            _7052 = f_adjage1;
        2:
            _7052 = f_adjage2;
        default:
            _7052 = f_adjage3;
        endcase
    end
    assign _7054 = f_entry_now ? _3178 : _7052;
    assign _8831 = { _4571,
                     _7054 };
    assign _8827 = f_pre_fix & f_tick;
    assign _8828 = { _8911,
                     _8827 };
    assign _8824 = _603 + _8908;
    assign _8820 = _603 == _4551;
    assign _8821 = ~ _8820;
    assign _778 = 9'b111111111;
    assign _779 = _597 == _778;
    assign _776 = 6'b111111;
    assign _775 = _597[5:0];
    assign _777 = _775 == _776;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8801 <= _6389;
        else
            _8801 <= _8798;
    end
    assign _8792 = 9'b000000001;
    assign _8793 = _597 + _8792;
    assign _8795 = f_start_ok ? _6389 : _8793;
    assign _596 = _8795;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8798 <= _6389;
        else
            _8798 <= _596;
    end
    assign _8802 = _648 ? _8801 : _8798;
    assign _597 = _8802;
    assign _772 = _597[2:0];
    assign _774 = _772 == _2388;
    always @* begin
        case (_754)
        0:
            f_tick = vdd;
        1:
            f_tick = _774;
        2:
            f_tick = _777;
        default:
            f_tick = _779;
        endcase
    end
    assign _8822 = f_tick & _8821;
    assign _8825 = _8822 ? _8824 : _603;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8813 <= _3178;
        else
            _8813 <= _8810;
    end
    assign _8804 = _2010 ? _7033 : _3178;
    assign _8805 = f_in_eval ? _8804 : f_ent_rst;
    assign _8807 = f_start_ok ? _2388 : _8805;
    assign _598 = _8807;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8810 <= _3178;
        else
            _8810 <= _598;
    end
    assign _8814 = _648 ? _8813 : _8810;
    assign f_ent_rst = _8814;
    assign _8817 = f_ent_rst[1:1];
    assign _754 = f_rec[54:53];
    assign _756 = _754 == _3231;
    assign _757 = ~ _756;
    assign _752 = f_beat == _3173;
    assign _601 = host_pre_entry;
    assign _750 = _601 & f_in_fetch;
    assign _753 = _750 & _752;
    assign f_pre_fix = _753 & _757;
    assign _8818 = f_pre_fix & _8817;
    assign _8829 = _8818 ? _8828 : _8825;
    assign _8815 = f_a_rst[1:1];
    assign _8816 = f_act_en & _8815;
    assign _8832 = _8816 ? _8831 : _8829;
    assign _8834 = f_start_ok ? _1978 : _8832;
    assign _602 = _8834;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8837 <= _1978;
        else
            _8837 <= _602;
    end
    assign _8841 = _648 ? _8840 : _8837;
    assign _603 = _8841;
    assign _1384 = _1307[56:55];
    always @* begin
        case (_1384)
        0:
            _1385 = f_clk0;
        1:
            _1385 = _603;
        2:
            _1385 = _280;
        default:
            _1385 = _280;
        endcase
    end
    assign _1387 = _1385 == _4551;
    assign _1504 = _1387 ? _1503 : _1493;
    assign _695 = { f_in_eval,
                    f_in_eval };
    assign _696 = { _695,
                    _695 };
    assign _697 = { _696,
                    _696 };
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8857 <= _2256;
        else
            _8857 <= _8854;
    end
    assign f_chgmask3 = _1328[7:0];
    assign f_chgmask2 = _1316[7:0];
    assign f_chgmask0 = _664[7:0];
    always @* begin
        case (f_winner)
        0:
            _8847 = f_chgmask0;
        1:
            _8847 = f_chgmask1;
        2:
            _8847 = f_chgmask2;
        default:
            _8847 = f_chgmask3;
        endcase
    end
    assign _8848 = _2010 ? _8847 : _2256;
    assign _8849 = ~ _8848;
    assign f_watch = f_rec[48:41];
    assign _8844 = ~ f_watch;
    assign _8845 = f_changed_all & _8844;
    assign _8850 = _8845 & _8849;
    assign _605 = host_keep_chg;
    assign _8842 = f_in_eval & _605;
    assign _8851 = _8842 ? _8850 : _2256;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8854 <= _2256;
        else
            _8854 <= _8851;
    end
    assign _8858 = _648 ? _8857 : _8854;
    assign f_kept = _8858;
    assign _698 = f_kept & _697;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _691 <= _2256;
        else
            _691 <= _688;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _688 <= _2256;
        else
            _688 <= f_pins_s;
    end
    assign _692 = _648 ? _691 : _688;
    assign f_chg_now = f_pins_s ^ _692;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8898 <= _2256;
        else
            _8898 <= _8895;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8880 <= _666;
        else
            _8880 <= _3196;
    end
    assign _608 = host_start_loc_b;
    assign _610 = host_start_loc;
    assign _8876 = f_slot ? _608 : _610;
    assign _8873 = _6059 ? _6057 : _618;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8866 <= _666;
        else
            _8866 <= _8863;
    end
    assign _612 = host_recover_loc_b;
    assign _614 = host_recover_loc;
    assign _8859 = f_slot ? _612 : _614;
    assign _8860 = f_start_ok ? _8859 : _616;
    assign _615 = _8860;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8863 <= _666;
        else
            _8863 <= _615;
    end
    assign _8867 = _648 ? _8866 : _8863;
    assign _616 = _8867;
    assign f_policy = f_rec[50:49];
    assign _8870 = f_policy == _3207;
    assign _8871 = _8870 ? _616 : _618;
    assign _8872 = f_viol_now ? _8871 : _618;
    assign _8874 = _2010 ? _8873 : _8872;
    assign _8868 = _633 == _3207;
    assign _8875 = _8868 ? _8874 : _618;
    assign _8877 = f_start_ok ? _8876 : _8875;
    assign _617 = _8877;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3196 <= _666;
        else
            _3196 <= _617;
    end
    assign _8881 = _648 ? _8880 : _3196;
    assign _618 = _8881;
    assign _1328 = f_rec[511:412];
    assign _1329 = _1328[99:94];
    assign _2003 = ~ _1329;
    assign _1316 = f_rec[411:312];
    assign _1317 = _1316[99:94];
    assign _1789 = ~ _1317;
    assign _1575 = ~ _1308;
    assign _1362 = ~ _665;
    always @* begin
        case (f_winner)
        0:
            _6057 = _1362;
        1:
            _6057 = _1575;
        2:
            _6057 = _1789;
        default:
            _6057 = _2003;
        endcase
    end
    assign _6058 = _6057 == _618;
    assign _6059 = ~ _6058;
    assign _8887 = _6059 ? _2256 : _8885;
    assign _8885 = f_late ? f_changed_all : _2256;
    assign _8888 = _2010 ? _8887 : _8885;
    assign _8883 = _633 == _3207;
    assign _8889 = _8883 ? _8888 : f_changed;
    assign _8882 = _633 == _2318;
    assign _8890 = _8882 ? f_changed_all : _8889;
    assign _8892 = f_start_ok ? _2256 : _8890;
    assign _619 = _8892;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8895 <= _2256;
        else
            _8895 <= _619;
    end
    assign _8899 = _648 ? _8898 : _8895;
    assign f_changed = _8899;
    assign _694 = f_changed | f_chg_now;
    assign f_changed_all = _694 | _698;
    assign _1378 = f_changed_all & f_chgmask1;
    assign _1380 = _1378 == _2256;
    assign _1381 = ~ _1380;
    assign f_chgmask1 = _1307[7:0];
    assign _1377 = f_chgmask1 == _2256;
    assign _1382 = _1377 | _1381;
    assign _1371 = _1307[46:39];
    assign _1369 = _1307[54:47];
    assign _622 = pins_in;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _672 <= _2256;
        else
            _672 <= _622;
    end
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_pins_s <= _2256;
        else
            f_pins_s <= _672;
    end
    assign _1370 = f_pins_s ^ _1369;
    assign _1372 = _1370 & _1371;
    assign _1374 = _1372 == _2256;
    assign _1307 = f_rec[255:156];
    assign _1308 = _1307[99:94];
    assign _1310 = _1308 == _666;
    assign f_valid1 = ~ _1310;
    assign _1375 = f_valid1 & _1374;
    assign _1383 = _1375 & _1382;
    assign _1505 = _1383 & _1504;
    assign _1515 = _1505 & _1514;
    assign _1560 = _1515 & _1559;
    assign _1561 = f_in_eval & _1560;
    assign _1565 = _1561 & _1564;
    assign _1566 = _1565 & _1352;
    assign f_fire1 = _1566 & _1580;
    assign _2020 = f_fire1 ? _2318 : _2018;
    assign f_winner = f_fire0 ? _3231 : _2020;
    always @* begin
        case (f_winner)
        0:
            _7033 = _7029;
        1:
            _7033 = _7030;
        2:
            _7033 = _7031;
        default:
            _7033 = _7032;
        endcase
    end
    assign f_a_rst = f_entry_now ? _7034 : _7033;
    assign _8900 = f_a_rst[0:0];
    assign _659 = f_beat == _3173;
    assign f_in_fetch = _633 == _2318;
    assign f_entry_now = f_in_fetch & _659;
    assign f_act_en = f_entry_now | _2010;
    assign _8901 = f_act_en & _8900;
    assign _8917 = _8901 ? _8916 : _8914;
    assign _8919 = f_start_ok ? _1978 : _8917;
    assign _623 = _8919;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8922 <= _1978;
        else
            _8922 <= _623;
    end
    assign _8926 = _648 ? _8925 : _8922;
    assign f_clk0 = _8926;
    always @* begin
        case (_4086)
        0:
            _4092 = f_clk0;
        1:
            _4092 = _603;
        2:
            _4092 = _280;
        default:
            _4092 = _280;
        endcase
    end
    assign _4091 = f_rec[40:25];
    assign _4093 = _4091 < _4092;
    assign _4086 = f_rec[24:23];
    assign _4088 = _4086 == _2416;
    assign _4089 = ~ _4088;
    assign _4084 = ~ _2010;
    assign _4082 = ~ f_late;
    assign _4083 = f_in_eval & _4082;
    assign _4085 = _4083 & _4084;
    assign _4090 = _4085 & _4089;
    assign _4094 = _4090 & _4093;
    assign _4096 = _4094 & _4095;
    assign _4106 = _4096 | f_unexp_now;
    assign f_viol_now = _4106 | f_amb_now;
    assign _8935 = f_viol_now ? _8934 : _8931;
    assign _8938 = _2010 ? _8937 : _8935;
    assign _8928 = _633 == _3207;
    assign _8939 = _8928 ? _8938 : f_beat;
    assign _8927 = _633 == _2318;
    assign _8942 = _8927 ? _8941 : _8939;
    assign _8944 = f_start_ok ? _3178 : _8942;
    assign _625 = _8944;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _8947 <= _3178;
        else
            _8947 <= _625;
    end
    assign _8951 = _648 ? _8950 : _8947;
    assign f_beat = _8951;
    assign _715 = f_beat < _3165;
    assign _712 = f_rec[55:55];
    assign _713 = f_in_eval & _712;
    assign f_late = _713 & _715;
    assign _8957 = f_late ? _8956 : _628;
    assign _8953 = _633 == _3207;
    assign _8958 = _8953 ? _8957 : _628;
    assign _8952 = _633 == _2318;
    assign _8960 = _8952 ? _8959 : _8958;
    assign _627 = _8960;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3212 <= _8962;
        else
            _3212 <= _627;
    end
    assign _8964 = _648 ? _8963 : _3212;
    assign _628 = _8964;
    assign f_rec = { _628,
                     _282,
                     _284,
                     _595 };
    assign _664 = f_rec[155:56];
    assign _665 = _664[99:94];
    assign _667 = _665 == _666;
    assign f_valid0 = ~ _667;
    assign _682 = f_valid0 & _681;
    assign _705 = _682 & _704;
    assign _1072 = _705 & _1071;
    assign _1238 = _1072 & _1237;
    assign _1293 = _1238 & _1292;
    assign _1294 = f_in_eval & _1293;
    assign _1300 = _1294 & _1299;
    assign _1353 = _1300 & _1352;
    assign f_fire0 = _1353 & _1367;
    assign _1582 = f_fire0 | f_fire1;
    assign _1796 = _1582 | f_fire2;
    assign _2010 = _1796 | f_fire3;
    assign _8965 = ~ _2010;
    assign f_in_eval = _633 == _3207;
    assign _8966 = f_in_eval & _8965;
    assign _8967 = _8966 & f_viol_now;
    assign _8974 = _8967 & _8973;
    assign _629 = _8974;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3574 <= _3144;
        else
            _3574 <= _629;
    end
    assign _3575 = _648 & _3574;
    assign _5599 = _3575 & _582;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3568 <= _3144;
        else
            _3568 <= _631;
    end
    assign _3569 = _648 & _3568;
    assign _631 = host_stop;
    assign _3570 = _631 | _3569;
    assign f_stop_me = _3570 | _5599;
    assign _8999 = f_stop_me ? _3231 : _8997;
    assign _9001 = f_start_ok ? _2318 : _8999;
    assign _632 = _9001;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _3201 <= _3231;
        else
            _3201 <= _632;
    end
    assign _9005 = _648 ? _9004 : _3201;
    assign _633 = _9005;
    assign _3236 = _633 == _3231;
    assign _3241 = _3236 & _3240;
    assign _635 = host_verify;
    assign _5916 = _635 & _3241;
    assign _5918 = _5916 & _5917;
    assign _9007 = _5918 ? _3187 : f_sweeping;
    assign _9017 = f_sweeping ? _9016 : _9007;
    assign _636 = _9017;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_sweeping <= _3144;
        else
            f_sweeping <= _636;
    end
    assign _9030 = f_sweeping ? _9029 : _9023;
    assign _637 = _9030;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            f_image_valid <= _3144;
        else
            f_image_valid <= _637;
    end
    assign _639 = host_start;
    assign _3247 = _639 & f_image_valid;
    assign _3286 = _3247 & _3285;
    assign _3289 = _3286 & _3288;
    assign _3294 = _3289 | _3293;
    assign vdd = 1'b1;
    assign _641 = clear;
    assign _643 = clock;
    assign _9031 = ~ _1089;
    assign _9032 = _648 & _9031;
    assign _644 = _9032;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _1089 <= _3144;
        else
            _1089 <= _644;
    end
    assign f_slot = _648 & _1089;
    assign _3243 = ~ f_slot;
    assign _3295 = _3243 & _3294;
    assign f_start_ok = _3295 | _3300;
    assign _9185 = f_start_ok ? _2256 : _9183;
    assign _645 = _9185;
    always @(posedge _643 or posedge _641) begin
        if (_641)
            _9188 <= _2256;
        else
            if (f_slot)
                _9188 <= _645;
    end
    assign _646 = _9188;
    assign _648 = host_dual;
    assign _3911 = { _648,
                     _648 };
    assign _3912 = { _3911,
                     _3911 };
    assign _3913 = { _3912,
                     _3912 };
    assign _650 = host_own;
    assign _3914 = _650 & _3913;
    assign _3915 = _3914 & _646;
    assign f_pout = _3915 | _3917;
    assign _3919 = f_pout[7:7];
    assign _652 = host_pin_src;
    assign _3910 = _652[23:21];
    always @* begin
        case (_3910)
        0:
            _3926 = _3919;
        1:
            _3926 = f_lane0_out;
        2:
            _3926 = _3920;
        3:
            _3926 = _3921;
        4:
            _3926 = _3923;
        5:
            _3926 = f_lane1_out;
        6:
            _3926 = _3924;
        default:
            _3926 = _3925;
        endcase
    end
    assign _654 = host_pin_src_hi;
    assign _3909 = _654[7:7];
    assign _3936 = _3909 ? _3935 : _3926;
    assign _4021 = { _3936,
                     _3948,
                     _3960,
                     _3972,
                     _3984,
                     _3996,
                     _4008,
                     _4020 };
    assign _9190 = _4021 & _9189;
    assign tr_gap = f_tr_gap;
    assign pins_out = _9190;
    assign pins_oe = _5866;
    assign st_running = _5593;
    assign st_in_entry = _5589;
    assign st_cur_loc = _5586;
    assign st_accepting = _5585;
    assign st_taken = _4081;
    assign st_taken_edge = _4123;
    assign st_viol = _4110;
    assign st_viol_kind = _4120;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3731;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _5573;
    assign st_rx_empty = _5359;
    assign st_vlog_data = _5357;
    assign st_vlog_empty = _4523;
    assign st_cov_rdata = _4699;
    assign st_irq = _4529;
    assign st_halted_viol = _82;
    assign st_rx_overflow = _4469;
    assign st_vlog_overflow = _4429;
    assign st_cov_overrun = _4421;
    assign st_host_err = _4405;
    assign st_host_err_cause = _4410;
    assign st_lane_active = _4332;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _4327;
    assign st_tx_underrun = _4304;
    assign st_digest = _4114;
    assign st_trip = trip_r;
    assign st_drops = _3908;
    assign st_lane_status = _3714;
    assign st_pkt_busy = _329;
    assign st_pkt_rdata = _3537;
    assign st_pkt_cnt = _3531;
    assign st_cnt = _3530;
    assign st_crc = _3526;
    assign st_spec_locs = _3258;
    assign st_main_locs = _3251;
    assign st_base_b = _3274;
    assign st_main_b = _3267;
    assign st_trace_ptr = _3523;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _3515;
    assign st_tbl_late = _3478;
    assign st_tbl_drops = _3459;
    assign st_busy = _3242;
    assign st_running_b = _3234;
    assign st_halted_viol_b = _3229;
    assign st_accepting_b = _3228;
    assign st_in_entry_b = _3205;
    assign st_cur_loc_b = _3198;
    assign st_own_err = _3145;
    assign st_own_err_what = _3150;

endmodule
