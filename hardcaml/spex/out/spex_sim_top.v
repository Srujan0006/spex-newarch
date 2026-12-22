module spex_sim_top (
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_err_clear,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    host_cov_we,
    host_cov_wdata,
    host_cov_addr,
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
    host_start_loc,
    host_role,
    host_pre_entry,
    host_lane0_div_frac,
    host_lane1_ck_en,
    host_lane0_stuff_len,
    host_tx_push,
    host_lane1_div_frac,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_match_b,
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_mask,
    host_match_addr,
    host_match8,
    host_par_run,
    host_rx_pop,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
    host_pkt1_start,
    host_pkt1_len,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_rx_inv,
    host_rx_group,
    host_rx_map,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_stuff,
    host_lane1_samp_dly,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_data_pin,
    host_lane1_code,
    host_lane1_clk_pin_en,
    host_lane1_readback,
    host_rx_to_tx,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_len_en,
    host_lane0_stuff,
    host_lane0_readback,
    host_lane0_ck_en,
    host_lane1_samp_lane,
    host_lane1_dir,
    host_lane0_samp_dly,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    pins_hn,
    host_lane0_div_int,
    host_lane0_code,
    host_lane0_data_pin,
    host_lane0_samp_lane,
    host_lane0_clk_pin_en,
    host_lane0_dir,
    host_pkt0_en,
    host_spec_locs_we,
    host_rec_we,
    host_keep_chg,
    pins_in,
    host_recover_loc,
    clear,
    clock,
    host_fetch_ahead,
    host_stop,
    host_verify,
    host_start,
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
    st_trace_wrapped
);

    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_err_clear;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input host_cov_we;
    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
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
    input [5:0] host_start_loc;
    input [1:0] host_role;
    input host_pre_entry;
    input [7:0] host_lane0_div_frac;
    input host_lane1_ck_en;
    input [2:0] host_lane0_stuff_len;
    input host_tx_push;
    input [7:0] host_lane1_div_frac;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input [7:0] host_match_b;
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_mask;
    input [7:0] host_match_addr;
    input host_match8;
    input host_par_run;
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_rx_inv;
    input [4:0] host_rx_group;
    input [39:0] host_rx_map;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [1:0] host_lane1_stuff;
    input [2:0] host_lane1_samp_dly;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [2:0] host_lane1_data_pin;
    input [1:0] host_lane1_code;
    input host_lane1_clk_pin_en;
    input host_lane1_readback;
    input host_rx_to_tx;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input host_lane0_len_en;
    input [1:0] host_lane0_stuff;
    input host_lane0_readback;
    input host_lane0_ck_en;
    input host_lane1_samp_lane;
    input host_lane1_dir;
    input [2:0] host_lane0_samp_dly;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
    input host_lane0_samp_lane;
    input host_lane0_clk_pin_en;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_spec_locs_we;
    input host_rec_we;
    input host_keep_chg;
    input [7:0] pins_in;
    input [5:0] host_recover_loc;
    input clear;
    input clock;
    input host_fetch_ahead;
    input host_stop;
    input host_verify;
    input host_start;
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

    wire _592;
    wire _594;
    wire _595;
    wire _596;
    wire _598;
    wire _1;
    reg _593;
    wire [23:0] _614;
    wire [7:0] _619;
    wire [7:0] _641;
    wire [7:0] _9;
    reg [7:0] _620;
    wire [2:0] _863;
    wire [2:0] _904;
    wire [2:0] _905;
    wire [2:0] _866;
    wire [2:0] _865;
    wire [2:0] _867;
    wire [2:0] _868;
    wire [2:0] _906;
    wire [2:0] _908;
    wire [2:0] _910;
    wire [2:0] _12;
    reg [2:0] _864;
    wire [7:0] _1193;
    wire [2:0] _1168;
    wire [2:0] _1130;
    wire [2:0] _1131;
    wire [2:0] _1169;
    wire [2:0] _1171;
    wire [2:0] _1173;
    wire [2:0] _13;
    reg [2:0] _1127;
    wire [7:0] _1183;
    wire [15:0] _1194;
    wire [7:0] _1303;
    wire [7:0] _1304;
    wire [7:0] _1299;
    wire _1300;
    wire _1301;
    wire _1292;
    wire _1289;
    wire _1290;
    wire _1286;
    wire _1283;
    wire _1284;
    wire _1285;
    wire _1287;
    wire _1291;
    wire _1293;
    wire _1282;
    wire _1294;
    wire _1295;
    wire _1302;
    wire [7:0] _1305;
    wire [7:0] _1307;
    wire [7:0] _15;
    reg [7:0] _1298;
    wire [7:0] _1422;
    wire _1418;
    wire _1419;
    wire _1410;
    wire _1407;
    wire _1408;
    wire _1404;
    wire _1401;
    wire _1402;
    wire _1403;
    wire _1405;
    wire _1409;
    wire _1411;
    wire _1281;
    wire _1399;
    wire _1400;
    wire _1412;
    wire _1413;
    wire _1420;
    wire [7:0] _1423;
    wire [7:0] _1425;
    wire [7:0] _16;
    reg [7:0] _1416;
    wire [7:0] _2641;
    wire _2637;
    wire _2638;
    wire _2631;
    wire _2632;
    wire _2639;
    wire [7:0] _2642;
    wire [7:0] _2644;
    wire [7:0] _17;
    reg [7:0] _2635;
    wire [7:0] _2656;
    wire _2652;
    wire _2653;
    wire _2654;
    wire [7:0] _2657;
    wire [7:0] _2659;
    wire [7:0] _18;
    reg [7:0] _2650;
    wire [7:0] _2686;
    wire _2682;
    wire _2683;
    wire _2677;
    wire _2684;
    wire [7:0] _2687;
    wire _20;
    wire [7:0] _2689;
    wire [7:0] _21;
    reg [7:0] _2680;
    wire [39:0] _2690;
    wire [3:0] _2800;
    wire _2840;
    wire _2841;
    wire [1:0] _2837;
    wire _2838;
    wire _2842;
    reg [7:0] _2832;
    wire [7:0] _2823;
    wire [7:0] _2824;
    wire [7:0] _2825;
    reg [7:0] _2828;
    wire [7:0] _2815;
    wire [7:0] _23;
    wire [7:0] _2816;
    reg [7:0] _2819;
    wire [7:0] _2829;
    wire [7:0] _2833;
    wire _2835;
    wire _2836;
    wire _2812;
    wire _2813;
    wire [1:0] _2809;
    wire _2810;
    wire _2814;
    wire _2806;
    wire [5:0] _2804;
    wire _2805;
    wire _2807;
    wire _2803;
    wire _2808;
    wire [3:0] f_trip_now;
    wire [3:0] _2844;
    wire [3:0] _2846;
    wire [3:0] _24;
    reg [3:0] trip_r;
    wire [31:0] _2882;
    wire [31:0] _3058;
    wire _3056;
    wire [31:0] _3059;
    wire _3048;
    wire [31:0] _3051;
    wire _3040;
    wire [31:0] _3043;
    wire _3032;
    wire [31:0] _3035;
    wire _3024;
    wire [31:0] _3027;
    wire _3016;
    wire [31:0] _3019;
    wire _3008;
    wire [31:0] _3011;
    wire _3000;
    wire [31:0] _3003;
    wire _2992;
    wire [31:0] _2995;
    wire _2984;
    wire [31:0] _2987;
    wire _2976;
    wire [31:0] _2979;
    wire _2968;
    wire [31:0] _2971;
    wire _2960;
    wire [31:0] _2963;
    wire _2952;
    wire [31:0] _2955;
    wire _2944;
    wire [31:0] _2947;
    wire _2936;
    wire [31:0] _2939;
    wire _2928;
    wire [31:0] _2931;
    wire _2920;
    wire [31:0] _2923;
    wire _2912;
    wire [31:0] _2915;
    wire _2904;
    wire [31:0] _2907;
    wire [11:0] _2898;
    wire [7:0] _2896;
    wire [5:0] _2895;
    wire [1:0] _2893;
    wire [1:0] _2894;
    wire [19:0] _2897;
    wire [31:0] _2899;
    wire [31:0] _2900;
    wire [30:0] _2901;
    wire [31:0] _2903;
    wire [31:0] _2908;
    wire [30:0] _2909;
    wire [31:0] _2911;
    wire [31:0] _2916;
    wire [30:0] _2917;
    wire [31:0] _2919;
    wire [31:0] _2924;
    wire [30:0] _2925;
    wire [31:0] _2927;
    wire [31:0] _2932;
    wire [30:0] _2933;
    wire [31:0] _2935;
    wire [31:0] _2940;
    wire [30:0] _2941;
    wire [31:0] _2943;
    wire [31:0] _2948;
    wire [30:0] _2949;
    wire [31:0] _2951;
    wire [31:0] _2956;
    wire [30:0] _2957;
    wire [31:0] _2959;
    wire [31:0] _2964;
    wire [30:0] _2965;
    wire [31:0] _2967;
    wire [31:0] _2972;
    wire [30:0] _2973;
    wire [31:0] _2975;
    wire [31:0] _2980;
    wire [30:0] _2981;
    wire [31:0] _2983;
    wire [31:0] _2988;
    wire [30:0] _2989;
    wire [31:0] _2991;
    wire [31:0] _2996;
    wire [30:0] _2997;
    wire [31:0] _2999;
    wire [31:0] _3004;
    wire [30:0] _3005;
    wire [31:0] _3007;
    wire [31:0] _3012;
    wire [30:0] _3013;
    wire [31:0] _3015;
    wire [31:0] _3020;
    wire [30:0] _3021;
    wire [31:0] _3023;
    wire [31:0] _3028;
    wire [30:0] _3029;
    wire [31:0] _3031;
    wire [31:0] _3036;
    wire [30:0] _3037;
    wire [31:0] _3039;
    wire [31:0] _3044;
    wire [30:0] _3045;
    wire [31:0] _3047;
    wire [31:0] _3052;
    wire [30:0] _3053;
    wire [31:0] _3055;
    wire [31:0] _3060;
    wire _2880;
    wire [31:0] _3061;
    reg _2849;
    wire _2850;
    wire [31:0] _3063;
    wire [31:0] _26;
    reg [31:0] _2883;
    wire _3096;
    wire _3101;
    wire _3085;
    wire _3090;
    wire _3102;
    wire _3078;
    wire _3079;
    wire _3103;
    wire _3108;
    wire _3110;
    wire _28;
    reg _3106;
    wire _3111;
    wire _3127;
    wire _3132;
    wire _3134;
    wire _30;
    reg _3130;
    wire [1:0] _3140;
    wire [2:0] _3215;
    wire [2:0] _3217;
    wire [2:0] _35;
    reg [2:0] _3214;
    wire _3210;
    wire [2:0] _3200;
    wire [2:0] _3196;
    wire [2:0] _3197;
    wire [2:0] _3201;
    wire [2:0] _3192;
    wire [2:0] _3191;
    wire [2:0] _3193;
    wire [2:0] _3190;
    wire [2:0] _3194;
    wire [2:0] _3202;
    wire _3178;
    wire _3174;
    wire _3175;
    wire _3176;
    wire _3177;
    wire _3179;
    wire _3187;
    wire _3167;
    wire _3168;
    wire _3166;
    wire _3169;
    wire _3170;
    wire _3171;
    wire _3163;
    wire _3164;
    wire [1:0] _38;
    wire _3161;
    wire _3162;
    wire _3165;
    wire _3172;
    wire _3154;
    wire _3158;
    wire _3151;
    wire _3147;
    wire _3152;
    wire _3145;
    wire _40;
    wire _3144;
    wire _3146;
    wire _3153;
    wire _3159;
    wire _3142;
    wire _3141;
    wire _3143;
    wire _3160;
    wire _3173;
    wire _3188;
    wire [2:0] _3203;
    wire _3205;
    wire _3206;
    wire _3211;
    wire _3219;
    wire _42;
    wire _3221;
    wire _43;
    reg _3209;
    wire _2675;
    wire _2674;
    wire _2676;
    wire _2671;
    wire _2672;
    wire _2666;
    wire _2673;
    wire _3222;
    wire _3227;
    wire _3229;
    wire _45;
    reg _3225;
    wire _2647;
    wire _3234;
    wire _3236;
    wire _47;
    reg _3232;
    wire _3281;
    wire f_pkt_drop1;
    wire _49;
    wire _3305;
    wire f_pkt_drop0;
    wire _50;
    wire _3312;
    wire _3310;
    wire _2629;
    wire _2622;
    wire _2630;
    wire _1397;
    wire _1393;
    wire _1398;
    wire _3307;
    wire _51;
    wire _3308;
    wire _3309;
    wire _3311;
    wire _3313;
    wire _3318;
    wire _3320;
    wire _52;
    reg _3316;
    wire _3325;
    wire _3324;
    wire _3326;
    wire _3327;
    wire _3332;
    wire _56;
    wire _3334;
    wire _3336;
    wire _57;
    reg _3330;
    wire _3342;
    wire _3344;
    wire _3340;
    wire _3346;
    wire _3347;
    wire _3348;
    wire _3338;
    wire _3349;
    wire _3351;
    wire _58;
    reg _3323;
    wire _3366;
    wire [4:0] _60;
    wire [5:0] _3359;
    wire _3360;
    wire _3361;
    wire _62;
    wire _3362;
    wire [4:0] _3354;
    wire [4:0] _3352;
    wire [4:0] _64;
    wire _3353;
    wire [4:0] _3355;
    wire [5:0] _3356;
    wire _3357;
    wire _3358;
    wire _3363;
    wire _3367;
    wire _3368;
    wire _3369;
    wire _3510;
    wire _3508;
    wire _3507;
    wire _3509;
    wire _3511;
    wire _3499;
    wire _3497;
    wire _3495;
    wire _3493;
    wire _67;
    wire _3492;
    wire _3494;
    wire _3496;
    wire _3498;
    wire f_host_cov_we;
    wire _3501;
    wire _3502;
    wire [23:0] _3371;
    wire [23:0] _3374;
    wire [23:0] _3375;
    wire [23:0] _68;
    reg [23:0] _3372;
    wire [31:0] _3490;
    wire [11:0] _3484;
    wire _3481;
    wire _3482;
    wire [11:0] _3483;
    wire _3485;
    wire [11:0] _3486;
    wire [11:0] _3487;
    wire [11:0] _3408;
    wire [11:0] _3405;
    wire [12:0] _3402;
    wire [9:0] _3399;
    wire [12:0] _3400;
    wire [12:0] _3401;
    reg [2:0] _3376;
    wire [2:0] _69;
    reg [2:0] _3396;
    wire [12:0] _3397;
    wire [12:0] _3382;
    wire [12:0] _3381;
    wire [15:0] _3377;
    wire _3380;
    wire [12:0] _3383;
    wire [12:0] _70;
    reg [12:0] _3392;
    wire _3398;
    wire [12:0] _3403;
    wire [12:0] _3389;
    wire _3404;
    wire [11:0] _3407;
    wire [15:0] _3384;
    wire _3385;
    wire _71;
    reg _3388;
    wire [11:0] _3409;
    wire [11:0] _72;
    reg [11:0] _3474;
    wire [11:0] _3412;
    reg [1:0] _3378;
    reg [15:0] _3379;
    wire [15:0] _3410;
    wire _3411;
    wire [11:0] _3414;
    wire [11:0] _73;
    reg [11:0] _3471;
    wire _3475;
    wire _3476;
    wire [11:0] _3477;
    wire [11:0] _3468;
    wire _3478;
    wire [11:0] _3479;
    wire _3467;
    wire [11:0] _3480;
    wire [7:0] _3463;
    wire [1:0] _3458;
    wire _3416;
    wire _3415;
    wire _3417;
    wire _74;
    reg _3456;
    wire [1:0] _3459;
    wire [6:0] _3453;
    wire [8:0] _3460;
    wire [7:0] _3451;
    wire [8:0] _3452;
    wire [8:0] _3461;
    wire _3462;
    wire [7:0] _3465;
    wire [31:0] _3488;
    wire [31:0] _76;
    wire [31:0] _3489;
    wire [31:0] _3491;
    reg [31:0] _3503[0:255];
    wire [7:0] _77;
    reg [7:0] _3449;
    wire [7:0] _78;
    reg [7:0] _3445;
    wire [7:0] _2667;
    wire [7:0] _79;
    reg [7:0] _2670;
    wire [7:0] _81;
    wire [7:0] _3442;
    wire _3418;
    wire _2661;
    wire _2660;
    wire _2662;
    wire _3419;
    wire _82;
    reg _2665;
    wire _83;
    reg _3150;
    wire [7:0] _3446;
    wire _85;
    wire [7:0] _3421;
    wire [7:0] _3422;
    wire [7:0] _3424;
    wire [7:0] _86;
    reg [7:0] _601;
    wire _3426;
    wire _3428;
    wire _3429;
    wire _3431;
    wire _87;
    reg tr_full;
    wire _588;
    wire _589;
    wire [23:0] _581;
    wire [23:0] _3434;
    wire [23:0] _3433;
    wire [23:0] _3435;
    wire [23:0] _3436;
    wire [23:0] _88;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _582;
    wire [7:0] _90;
    wire [7:0] _572;
    wire _574;
    wire _575;
    wire _560;
    wire _561;
    wire _576;
    wire _3438;
    wire _3440;
    wire _91;
    reg f_tr_first;
    wire _577;
    wire _583;
    wire _555;
    wire _3441;
    wire _92;
    reg f_tr_on;
    wire _556;
    wire _584;
    wire _590;
    wire _93;
    reg f_tw_v;
    wire [7:0] _3450;
    wire [31:0] _3504;
    reg [31:0] _3512;
    wire [31:0] _94;
    wire _3513;
    wire _3514;
    wire [31:0] _3516;
    wire _4061;
    wire _4062;
    wire [47:0] _4059;
    reg [47:0] _4063;
    wire _4055;
    wire _4056;
    reg [47:0] _4057;
    wire _4049;
    wire _4050;
    reg [47:0] _4051;
    wire _4043;
    wire _4044;
    reg [47:0] _4045;
    wire _4037;
    wire _4038;
    reg [47:0] _4039;
    wire _4031;
    wire _4032;
    reg [47:0] _4033;
    wire _4025;
    wire _4026;
    reg [47:0] _4027;
    wire [2:0] _3523;
    wire [2:0] _3524;
    wire [2:0] _97;
    reg [2:0] _3521;
    wire _4019;
    wire _4020;
    wire [2:0] _3992;
    wire [28:0] _3532;
    wire [28:0] _3534;
    wire [28:0] _3535;
    wire [2:0] _3528;
    wire _3530;
    wire [28:0] _3536;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3989;
    wire [2:0] _3554;
    wire _3550;
    wire _3551;
    wire _3548;
    wire _3552;
    wire [2:0] _3555;
    wire _3545;
    wire _3546;
    wire _3543;
    wire _3542;
    wire _3544;
    wire _3547;
    wire [2:0] _3557;
    wire _3538;
    wire [2:0] _3558;
    wire [2:0] _99;
    reg [2:0] _3541;
    wire _3980;
    wire [2:0] _3982;
    wire [2:0] _3575;
    wire _3571;
    wire _3572;
    wire _3569;
    wire _3573;
    wire [2:0] _3576;
    wire _3566;
    wire _3567;
    wire _3564;
    wire _3563;
    wire _3565;
    wire _3568;
    wire [2:0] _3578;
    wire _3559;
    wire [2:0] _3579;
    wire [2:0] _100;
    reg [2:0] _3562;
    wire _3977;
    wire [2:0] _3979;
    wire [2:0] _3983;
    wire [2:0] _3596;
    wire _3592;
    wire _3593;
    wire _3590;
    wire _3594;
    wire [2:0] _3597;
    wire _3587;
    wire _3588;
    wire _3585;
    wire _3584;
    wire _3586;
    wire _3589;
    wire [2:0] _3599;
    wire _3580;
    wire [2:0] _3600;
    wire [2:0] _101;
    reg [2:0] _3583;
    wire _3973;
    wire [2:0] _3975;
    wire [2:0] _3617;
    wire _3613;
    wire _3614;
    wire _3611;
    wire _3615;
    wire [2:0] _3618;
    wire _3608;
    wire _3609;
    wire _3606;
    wire _3605;
    wire _3607;
    wire _3610;
    wire [2:0] _3620;
    wire _3601;
    wire [2:0] _3621;
    wire [2:0] _102;
    reg [2:0] _3604;
    wire _3970;
    wire [2:0] _3972;
    wire [2:0] _3976;
    wire [2:0] _3984;
    wire [2:0] _3638;
    wire _3634;
    wire _3635;
    wire _3632;
    wire _3636;
    wire [2:0] _3639;
    wire _3629;
    wire _3630;
    wire _3627;
    wire _3626;
    wire _3628;
    wire _3631;
    wire [2:0] _3641;
    wire _3622;
    wire [2:0] _3642;
    wire [2:0] _103;
    reg [2:0] _3625;
    wire _3965;
    wire [2:0] _3967;
    wire [2:0] _3659;
    wire _3655;
    wire _3656;
    wire _3653;
    wire _3657;
    wire [2:0] _3660;
    wire _3650;
    wire _3651;
    wire _3648;
    wire _3647;
    wire _3649;
    wire _3652;
    wire [2:0] _3662;
    wire _3643;
    wire [2:0] _3663;
    wire [2:0] _104;
    reg [2:0] _3646;
    wire _3962;
    wire [2:0] _3964;
    wire [2:0] _3968;
    wire [2:0] _3680;
    wire _3676;
    wire _3677;
    wire _3674;
    wire _3678;
    wire [2:0] _3681;
    wire _3671;
    wire _3672;
    wire _3669;
    wire _3668;
    wire _3670;
    wire _3673;
    wire [2:0] _3683;
    wire _3664;
    wire [2:0] _3684;
    wire [2:0] _105;
    reg [2:0] _3667;
    wire _3958;
    wire [2:0] _3960;
    wire [2:0] _3701;
    wire _3697;
    wire _3698;
    wire _3695;
    wire _3699;
    wire [2:0] _3702;
    wire _3692;
    wire _3693;
    wire _3690;
    wire _3689;
    wire _3691;
    wire _3694;
    wire [2:0] _3704;
    wire _3685;
    wire [2:0] _3705;
    wire [2:0] _106;
    reg [2:0] _3688;
    wire _3955;
    wire [2:0] _3957;
    wire [2:0] _3961;
    wire [2:0] _3969;
    wire [2:0] _3985;
    wire _3950;
    wire _3949;
    wire _3951;
    wire _3947;
    wire _3946;
    wire _3948;
    wire _3952;
    wire _3943;
    wire _3942;
    wire _3944;
    wire _3940;
    wire _3939;
    wire _3941;
    wire _3945;
    wire _3953;
    wire [2:0] _3986;
    wire [2:0] _3723;
    wire _3719;
    wire _3720;
    wire _3717;
    wire _3721;
    wire [2:0] _3724;
    wire _3714;
    wire _3715;
    wire _3713;
    wire _3716;
    wire [2:0] _3726;
    wire _3707;
    wire [2:0] _3712;
    wire _3706;
    wire [2:0] _3727;
    wire [2:0] _107;
    reg [2:0] _3710;
    wire _3928;
    wire _3927;
    wire _3929;
    wire [2:0] _3931;
    wire [2:0] _3745;
    wire _3741;
    wire _3742;
    wire _3739;
    wire _3743;
    wire [2:0] _3746;
    wire _3736;
    wire _3737;
    wire _3735;
    wire _3738;
    wire [2:0] _3748;
    wire _3729;
    wire [2:0] _3734;
    wire _3728;
    wire [2:0] _3749;
    wire [2:0] _108;
    reg [2:0] _3732;
    wire _3923;
    wire _3922;
    wire _3924;
    wire [2:0] _3926;
    wire _3932;
    wire [2:0] _3933;
    wire [2:0] _3767;
    wire _3763;
    wire _3764;
    wire _3761;
    wire _3765;
    wire [2:0] _3768;
    wire _3758;
    wire _3759;
    wire _3757;
    wire _3760;
    wire [2:0] _3770;
    wire _3751;
    wire [2:0] _3756;
    wire _3750;
    wire [2:0] _3771;
    wire [2:0] _109;
    reg [2:0] _3754;
    wire _3916;
    wire _3915;
    wire _3917;
    wire [2:0] _3919;
    wire [2:0] _3789;
    wire _3785;
    wire _3786;
    wire _3783;
    wire _3787;
    wire [2:0] _3790;
    wire _3780;
    wire _3781;
    wire _3779;
    wire _3782;
    wire [2:0] _3792;
    wire _3773;
    wire [2:0] _3778;
    wire _3772;
    wire [2:0] _3793;
    wire [2:0] _110;
    reg [2:0] _3776;
    wire _3911;
    wire _3910;
    wire _3912;
    wire [2:0] _3914;
    wire _3920;
    wire [2:0] _3921;
    wire _3934;
    wire [2:0] _3935;
    wire [2:0] _3811;
    wire _3807;
    wire _3808;
    wire _3805;
    wire _3809;
    wire [2:0] _3812;
    wire _3802;
    wire _3803;
    wire _3801;
    wire _3804;
    wire [2:0] _3814;
    wire _3795;
    wire [2:0] _3800;
    wire _3794;
    wire [2:0] _3815;
    wire [2:0] _111;
    reg [2:0] _3798;
    wire _3902;
    wire _3901;
    wire _3903;
    wire [2:0] _3905;
    wire [2:0] _3833;
    wire _3829;
    wire _3830;
    wire _3827;
    wire _3831;
    wire [2:0] _3834;
    wire _3824;
    wire _3825;
    wire _3823;
    wire _3826;
    wire [2:0] _3836;
    wire _3817;
    wire [2:0] _3822;
    wire _3816;
    wire [2:0] _3837;
    wire [2:0] _112;
    reg [2:0] _3820;
    wire _3897;
    wire _3896;
    wire _3898;
    wire [2:0] _3900;
    wire _3906;
    wire [2:0] _3907;
    wire [2:0] _3855;
    wire _3851;
    wire _3852;
    wire _3849;
    wire _3853;
    wire [2:0] _3856;
    wire _3846;
    wire _3847;
    wire _3845;
    wire _3848;
    wire [2:0] _3858;
    wire _3839;
    wire [2:0] _3844;
    wire _3838;
    wire [2:0] _3859;
    wire [2:0] _113;
    reg [2:0] _3842;
    wire _3890;
    wire _3889;
    wire _3891;
    wire [2:0] _3893;
    wire [2:0] _3877;
    wire _3873;
    wire _3874;
    wire _3871;
    wire _3875;
    wire [2:0] _3878;
    wire _3868;
    wire _3869;
    wire _3867;
    wire _3870;
    wire [2:0] _3880;
    wire _3861;
    wire [2:0] _3866;
    wire _3860;
    wire [2:0] _3881;
    wire [2:0] _114;
    reg [2:0] _3864;
    wire _3885;
    wire _3884;
    wire _3886;
    wire [2:0] _3888;
    wire _3894;
    wire [2:0] _3895;
    wire _3908;
    wire [2:0] _3909;
    wire _3936;
    wire [2:0] _3937;
    wire [2:0] _3938;
    wire [2:0] _3987;
    wire [2:0] _3882;
    wire _3988;
    wire [28:0] _3991;
    wire [31:0] _3993;
    wire [47:0] _3994;
    reg [47:0] _3997;
    wire [47:0] _115;
    reg [47:0] _4021;
    wire [2:0] _4014;
    wire [3:0] _4003;
    wire [3:0] _4004;
    wire [3:0] _4002;
    wire [3:0] _4005;
    wire [3:0] _2645;
    wire _2646;
    wire _3517;
    wire _3518;
    wire _4000;
    wire [3:0] _4006;
    reg [3:0] _4009;
    wire [3:0] _116;
    wire _3365;
    wire _3998;
    wire _118;
    wire _3999;
    wire [2:0] _4015;
    wire [2:0] _119;
    reg [2:0] _4012;
    reg [47:0] _4064;
    wire [4:0] _4276;
    wire _4277;
    wire _4278;
    reg [7:0] _4279;
    wire [4:0] _4270;
    wire _4271;
    wire _4272;
    reg [7:0] _4273;
    wire [4:0] _4264;
    wire _4265;
    wire _4266;
    reg [7:0] _4267;
    wire [4:0] _4258;
    wire _4259;
    wire _4260;
    reg [7:0] _4261;
    wire [4:0] _4252;
    wire _4253;
    wire _4254;
    reg [7:0] _4255;
    wire [4:0] _4246;
    wire _4247;
    wire _4248;
    reg [7:0] _4249;
    wire [4:0] _4240;
    wire _4241;
    wire _4242;
    reg [7:0] _4243;
    wire [4:0] _4234;
    wire _4235;
    wire _4236;
    reg [7:0] _4237;
    wire [4:0] _4228;
    wire _4229;
    wire _4230;
    reg [7:0] _4231;
    wire [4:0] _4222;
    wire _4223;
    wire _4224;
    reg [7:0] _4225;
    wire [4:0] _4216;
    wire _4217;
    wire _4218;
    reg [7:0] _4219;
    wire [4:0] _4210;
    wire _4211;
    wire _4212;
    reg [7:0] _4213;
    wire [4:0] _4204;
    wire _4205;
    wire _4206;
    reg [7:0] _4207;
    wire [4:0] _4198;
    wire _4199;
    wire _4200;
    reg [7:0] _4201;
    wire [4:0] _4192;
    wire _4193;
    wire _4194;
    reg [7:0] _4195;
    wire [4:0] _4186;
    wire _4187;
    wire _4188;
    reg [7:0] _4189;
    wire [4:0] _4180;
    wire _4181;
    wire _4182;
    reg [7:0] _4183;
    wire [4:0] _4174;
    wire _4175;
    wire _4176;
    reg [7:0] _4177;
    wire [4:0] _4168;
    wire _4169;
    wire _4170;
    reg [7:0] _4171;
    wire [4:0] _4162;
    wire _4163;
    wire _4164;
    reg [7:0] _4165;
    wire [4:0] _4156;
    wire _4157;
    wire _4158;
    reg [7:0] _4159;
    wire [4:0] _4150;
    wire _4151;
    wire _4152;
    reg [7:0] _4153;
    wire [4:0] _4144;
    wire _4145;
    wire _4146;
    reg [7:0] _4147;
    wire [4:0] _4138;
    wire _4139;
    wire _4140;
    reg [7:0] _4141;
    wire [4:0] _4132;
    wire _4133;
    wire _4134;
    reg [7:0] _4135;
    wire [4:0] _4126;
    wire _4127;
    wire _4128;
    reg [7:0] _4129;
    wire [4:0] _4120;
    wire _4121;
    wire _4122;
    reg [7:0] _4123;
    wire [4:0] _4114;
    wire _4115;
    wire _4116;
    reg [7:0] _4117;
    wire [4:0] _4108;
    wire _4109;
    wire _4110;
    reg [7:0] _4111;
    wire [4:0] _4102;
    wire _4103;
    wire _4104;
    reg [7:0] _4105;
    wire _4097;
    wire _4098;
    reg [7:0] _4099;
    wire [4:0] _4077;
    wire [4:0] _4078;
    wire [4:0] _4072;
    wire [4:0] _4073;
    wire [4:0] _4079;
    reg [4:0] _4082;
    wire [4:0] _122;
    wire _4091;
    wire _4092;
    reg [7:0] _4093;
    wire [4:0] _4086;
    wire [4:0] _4087;
    wire [4:0] _123;
    reg [4:0] _4076;
    reg [7:0] _4280;
    wire [31:0] _4281;
    wire [31:0] _4282;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _2888;
    wire [1:0] _2884;
    wire [1:0] _2886;
    reg [1:0] _2889;
    reg _2879;
    reg [1:0] _2892;
    reg _2853;
    wire _4283;
    wire _4284;
    wire _4285;
    wire [7:0] _4357;
    wire [7:0] _4358;
    wire [7:0] _4307;
    wire [7:0] _4306;
    wire [7:0] _4308;
    wire [7:0] _4304;
    wire [7:0] _4303;
    wire [7:0] _4302;
    wire [7:0] _4301;
    reg [7:0] _4305;
    wire [7:0] _4309;
    wire [7:0] _4310;
    wire [7:0] _4299;
    wire [7:0] _4300;
    wire [7:0] _4311;
    wire [7:0] _4351;
    wire [7:0] _4352;
    wire [7:0] _4354;
    wire [7:0] _4356;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _4359;
    wire [7:0] _140;
    wire [7:0] _7109;
    reg _2796;
    wire _2794;
    wire _2793;
    wire _2791;
    wire _2792;
    wire _2790;
    wire _2789;
    wire _2788;
    wire [2:0] _2787;
    reg _2795;
    wire _2786;
    wire _2797;
    reg _2784;
    wire _2782;
    wire _2781;
    wire _2779;
    wire _2780;
    wire _2778;
    wire _2777;
    wire _2776;
    wire [2:0] _2775;
    reg _2783;
    wire _2774;
    wire _2785;
    reg _2772;
    wire _2770;
    wire _2769;
    wire _2767;
    wire _2768;
    wire _2766;
    wire _2765;
    wire _2764;
    wire [2:0] _2763;
    reg _2771;
    wire _2762;
    wire _2773;
    reg _2760;
    wire _2758;
    wire _2757;
    wire _2755;
    wire _2756;
    wire _2754;
    wire _2753;
    wire _2752;
    wire [2:0] _2751;
    reg _2759;
    wire _2750;
    wire _2761;
    reg _2748;
    wire _2746;
    wire _2745;
    wire _2743;
    wire _2744;
    wire _2742;
    wire _2741;
    wire _2740;
    wire [2:0] _2739;
    reg _2747;
    wire _2738;
    wire _2749;
    reg _2736;
    wire _2734;
    wire _2733;
    wire _2731;
    wire _2732;
    wire _2730;
    wire _2729;
    wire _2728;
    wire [2:0] _2727;
    reg _2735;
    wire _2726;
    wire _2737;
    reg _2724;
    wire _2722;
    wire _2721;
    wire _2719;
    wire _2720;
    wire _2718;
    wire _2717;
    wire _2716;
    wire [2:0] _2715;
    reg _2723;
    wire _2714;
    wire _2725;
    wire _4378;
    wire _142;
    wire _4376;
    wire _4377;
    wire _4379;
    wire _4381;
    wire _143;
    reg _2710;
    wire _145;
    wire f_lane1_ck;
    wire _4400;
    wire _147;
    wire _4398;
    wire _4399;
    wire _4401;
    wire _4403;
    wire _148;
    reg _2706;
    wire _150;
    wire f_lane0_ck;
    reg _2712;
    wire _2702;
    wire _2701;
    wire _2699;
    wire _2700;
    wire _2698;
    wire _2697;
    wire [3:0] _7100;
    wire [7:0] _7102;
    wire [5:0] _7096;
    wire [7:0] _7098;
    wire [6:0] _7092;
    wire [7:0] _7094;
    wire _7091;
    wire [7:0] _7095;
    wire _7090;
    wire [7:0] _7099;
    wire _7089;
    wire [7:0] _7103;
    wire [7:0] _7104;
    wire [3:0] _4346;
    wire [7:0] _4348;
    wire [5:0] _4342;
    wire [7:0] _4344;
    wire [6:0] _4338;
    wire [7:0] _4340;
    wire [7:0] _4335;
    wire [7:0] _4334;
    reg [7:0] _4337;
    wire _4327;
    wire [7:0] _4341;
    wire _4326;
    wire [7:0] _4345;
    wire _4325;
    wire [7:0] _4349;
    wire _4312;
    wire f_a_tx_en;
    wire [7:0] _4350;
    wire [7:0] _7087;
    wire [7:0] _7082;
    wire [7:0] _7081;
    wire [7:0] _7083;
    wire [7:0] _7079;
    wire [7:0] _7078;
    wire [7:0] _7077;
    wire [7:0] _7076;
    reg [7:0] _7080;
    wire [7:0] _7084;
    wire [7:0] _7085;
    wire [7:0] _4296;
    wire [7:0] _4295;
    wire [7:0] _4297;
    wire [7:0] _4293;
    wire [7:0] _4292;
    wire [7:0] _4291;
    wire [7:0] _4290;
    reg [7:0] _4294;
    wire [7:0] f_a_mask;
    wire [7:0] _7074;
    wire [7:0] _7075;
    wire [7:0] _7086;
    wire [7:0] _7088;
    wire [7:0] _7105;
    wire _4287;
    wire f_drive;
    wire _4289;
    wire [7:0] _7106;
    wire _152;
    wire _154;
    wire _544;
    wire _545;
    wire [6:0] _540;
    wire _541;
    wire [6:0] _535;
    wire _539;
    wire _542;
    wire [31:0] _156;
    wire [31:0] _7067;
    wire [31:0] _4518;
    wire [30:0] _4516;
    wire [31:0] _4517;
    wire [31:0] _4519;
    wire [30:0] _4513;
    wire [31:0] _4514;
    wire [30:0] _4506;
    wire [31:0] _4507;
    wire [31:0] _4509;
    wire [30:0] _4503;
    wire [31:0] _4504;
    wire [30:0] _4496;
    wire [31:0] _4497;
    wire [31:0] _4499;
    wire [30:0] _4493;
    wire [31:0] _4494;
    wire [30:0] _4486;
    wire [31:0] _4487;
    wire [31:0] _4489;
    wire [30:0] _4483;
    wire [31:0] _4484;
    wire [30:0] _4476;
    wire [31:0] _4477;
    wire [31:0] _4479;
    wire [30:0] _4473;
    wire [31:0] _4474;
    wire [30:0] _4466;
    wire [31:0] _4467;
    wire [31:0] _4469;
    wire [30:0] _4463;
    wire [31:0] _4464;
    wire [30:0] _4456;
    wire [31:0] _4457;
    wire [31:0] _4459;
    wire [30:0] _4453;
    wire [31:0] _4454;
    wire [30:0] _4446;
    wire [31:0] _4447;
    wire [31:0] _4449;
    wire [30:0] _4443;
    wire [31:0] _4444;
    wire [7:0] _4437;
    wire [7:0] _4436;
    wire [7:0] _4435;
    wire [7:0] _4434;
    wire [7:0] _4433;
    wire [7:0] _4432;
    wire [7:0] _4431;
    wire [7:0] _4430;
    wire [7:0] _4429;
    wire [7:0] _4428;
    wire [7:0] _4427;
    wire [7:0] _4426;
    wire [7:0] _4425;
    wire [7:0] _4424;
    wire [7:0] _4423;
    wire [7:0] _4422;
    wire [3:0] _4419;
    wire [3:0] _4421;
    reg [7:0] _4438;
    wire [31:0] _4439;
    wire _4416;
    wire _4417;
    wire [31:0] _4521;
    wire [31:0] _4411;
    wire [31:0] _4522;
    wire [31:0] _157;
    reg [31:0] _4409;
    wire [31:0] _4440;
    wire _4441;
    wire [31:0] _4450;
    wire _4451;
    wire [31:0] _4460;
    wire _4461;
    wire [31:0] _4470;
    wire _4471;
    wire [31:0] _4480;
    wire _4481;
    wire [31:0] _4490;
    wire _4491;
    wire [31:0] _4500;
    wire _4501;
    wire [31:0] _4510;
    wire _4511;
    wire [31:0] _4520;
    wire [31:0] _7068;
    wire f_sw_match;
    wire _7070;
    wire _7072;
    wire _7061;
    wire _7062;
    wire _7064;
    wire _7066;
    wire f_sw_last;
    wire _7057;
    wire _159;
    wire _7051;
    wire _7052;
    wire _7053;
    wire _7054;
    wire _7059;
    wire _4405;
    wire [1:0] _7043;
    wire [1:0] _7039;
    wire _7030;
    wire [1:0] _7032;
    wire _7029;
    wire [1:0] _7034;
    wire _7028;
    wire [1:0] _7036;
    wire [1:0] _7037;
    wire [7:0] _2578;
    wire _2580;
    wire _2571;
    wire [15:0] _2566;
    wire _2567;
    wire _2568;
    wire _2565;
    wire _2569;
    wire _2572;
    wire [3:0] _2562;
    wire _2564;
    wire _2573;
    wire _2560;
    wire _2556;
    wire _2557;
    wire _2554;
    wire _2558;
    wire _2561;
    wire _2552;
    wire [15:0] _2547;
    wire _2548;
    wire _2542;
    wire _2549;
    wire _2540;
    wire _2550;
    wire _2553;
    wire [1:0] _2539;
    reg _2574;
    wire _2538;
    wire _2575;
    wire [15:0] _2523;
    wire _2525;
    wire [16:0] _2518;
    wire [15:0] _2513;
    wire [15:0] _2511;
    wire [15:0] _2510;
    wire _2508;
    wire _2509;
    wire [15:0] _2512;
    wire [15:0] _2514;
    wire [16:0] _2515;
    wire [16:0] _2516;
    reg [16:0] _2519;
    wire _2520;
    wire _2521;
    wire [15:0] _2503;
    wire _2505;
    wire [13:0] _2449;
    wire [16:0] _2496;
    wire [15:0] _2446;
    wire [15:0] _2440;
    wire [15:0] _2439;
    wire _2437;
    wire _2438;
    wire [15:0] _2441;
    wire [15:0] _2447;
    wire [16:0] _2448;
    wire [16:0] _2497;
    reg [16:0] _2500;
    wire [16:0] _2435;
    wire _2501;
    wire _2502;
    wire _2506;
    wire _2522;
    wire [1:0] _2431;
    reg [15:0] _2432;
    wire _2434;
    wire _2526;
    wire [7:0] _2425;
    wire _2427;
    wire _2428;
    wire _2424;
    wire _2429;
    wire [7:0] _2418;
    wire [7:0] _2416;
    wire [7:0] _2417;
    wire [7:0] _2419;
    wire _2421;
    wire _2422;
    wire _2430;
    wire _2527;
    wire _2537;
    wire _2576;
    wire _2577;
    wire _2581;
    wire f_fire3;
    wire [7:0] _2045;
    wire _2047;
    wire _2033;
    wire _2029;
    wire _2030;
    wire _2027;
    wire _2031;
    wire _2034;
    wire [3:0] _2024;
    wire _2026;
    wire _2035;
    wire _2019;
    wire _2015;
    wire _2016;
    wire _2013;
    wire _2017;
    wire _2020;
    wire _2011;
    wire [15:0] _2006;
    wire _2007;
    wire _2001;
    wire _2008;
    wire _1999;
    wire _2009;
    wire _2012;
    wire [1:0] _1998;
    reg _2036;
    wire _1997;
    wire _2037;
    wire [15:0] _1893;
    wire _1895;
    wire [15:0] _1883;
    wire [15:0] _1881;
    wire [15:0] _1880;
    wire _1878;
    wire _1879;
    wire [15:0] _1882;
    wire [15:0] _1884;
    wire [16:0] _1885;
    wire [16:0] _1886;
    reg [16:0] _1889;
    wire _1890;
    wire _1891;
    wire [15:0] _1873;
    wire _1875;
    wire [16:0] _1866;
    wire [15:0] _1538;
    wire [15:0] _1533;
    wire [15:0] _1532;
    wire _1530;
    wire _1531;
    wire [15:0] _1534;
    wire [15:0] _1539;
    wire [16:0] _1540;
    wire [16:0] _1867;
    reg [16:0] _1870;
    wire [16:0] _1525;
    wire _1871;
    wire _1872;
    wire _1876;
    wire _1892;
    wire [1:0] _1512;
    reg [15:0] _1522;
    wire _1524;
    wire _1896;
    wire [7:0] _1506;
    wire _1508;
    wire _1509;
    wire _1496;
    wire _1510;
    wire [7:0] _1489;
    wire [7:0] _1487;
    wire [7:0] _1488;
    wire [7:0] _1490;
    wire _1492;
    wire [127:0] _1473;
    wire _7018;
    wire [127:0] _7019;
    wire [2:0] _7010;
    wire [2:0] _7012;
    wire [2:0] _7006;
    wire _7001;
    wire [2:0] _7003;
    wire [7:0] _2870;
    wire _2872;
    wire _2873;
    wire _2868;
    wire _2869;
    wire f_unexp_now;
    wire _4526;
    wire _4527;
    wire _4529;
    wire _4530;
    wire _4525;
    wire _4523;
    wire _4531;
    wire _160;
    reg _2865;
    wire _2866;
    wire [15:0] _6995;
    wire _6991;
    wire [14:0] _6990;
    wire [15:0] _6992;
    wire [15:0] _6987;
    wire [15:0] _6988;
    wire _6984;
    wire _6985;
    wire _6986;
    wire [15:0] _6989;
    wire _6981;
    wire _6982;
    wire [15:0] _6993;
    wire _6979;
    wire _1462;
    wire _1466;
    wire _1460;
    wire _1467;
    wire _1455;
    wire _4721;
    wire _4722;
    wire _4698;
    wire _4723;
    wire [5:0] _1453;
    wire [5:0] _162;
    wire [7:0] _2410;
    wire _2412;
    wire _2403;
    wire _2399;
    wire _2400;
    wire _2397;
    wire _2401;
    wire _2404;
    wire [3:0] _2394;
    wire _2396;
    wire _2405;
    wire _2392;
    wire _2388;
    wire _2389;
    wire _2386;
    wire _2390;
    wire _2393;
    wire _2384;
    wire [15:0] _2379;
    wire _2380;
    wire _2374;
    wire _2381;
    wire _2372;
    wire _2382;
    wire _2385;
    wire [1:0] _2371;
    reg _2406;
    wire _2370;
    wire _2407;
    wire [15:0] _2355;
    wire _2357;
    wire [15:0] _2345;
    wire [15:0] _2343;
    wire [15:0] _2342;
    wire _2340;
    wire _2341;
    wire [15:0] _2344;
    wire [15:0] _2346;
    wire [16:0] _2347;
    wire [16:0] _2348;
    reg [16:0] _2351;
    wire _2352;
    wire _2353;
    wire [15:0] _2335;
    wire _2337;
    wire [16:0] _2328;
    wire [15:0] _2278;
    wire [15:0] _2273;
    wire [15:0] _2272;
    wire _2270;
    wire _2271;
    wire [15:0] _2274;
    wire [15:0] _2279;
    wire [16:0] _2280;
    wire [16:0] _2329;
    reg [16:0] _2332;
    wire [16:0] _2268;
    wire _2333;
    wire _2334;
    wire _2338;
    wire _2354;
    wire [1:0] _2264;
    reg [15:0] _2265;
    wire _2267;
    wire _2358;
    wire [7:0] _2258;
    wire _2260;
    wire _2261;
    wire _2257;
    wire _2262;
    wire [7:0] _2251;
    wire [7:0] _2249;
    wire [7:0] _2250;
    wire [7:0] _2252;
    wire _2254;
    wire _2255;
    wire _2263;
    wire _2359;
    wire _2369;
    wire _2408;
    wire _2409;
    wire _2413;
    wire f_fire2;
    wire [1:0] _2587;
    wire _2079;
    wire [7:0] _2069;
    wire [7:0] _2063;
    wire [7:0] _2057;
    wire [7:0] _2051;
    wire [7:0] _2052;
    wire [7:0] _2058;
    wire [7:0] _2064;
    wire [7:0] f_relevant;
    wire [7:0] _2071;
    wire _2073;
    wire _2074;
    wire f_amb_now;
    wire _2076;
    wire _2080;
    wire [7:0] _2043;
    wire [7:0] _4536;
    wire [7:0] _4537;
    wire _4533;
    wire [7:0] _4535;
    wire _4532;
    wire [7:0] _4538;
    wire [7:0] _4540;
    wire [7:0] _163;
    reg [7:0] _2042;
    wire [7:0] f_multi_eff;
    wire [7:0] _2243;
    wire _2245;
    wire _2236;
    wire _2232;
    wire _2233;
    wire _2230;
    wire _2234;
    wire _2237;
    wire [15:0] _2021;
    wire _4545;
    wire _4544;
    wire _4546;
    wire _4543;
    wire _4547;
    wire _4542;
    wire _4548;
    wire [14:0] _4541;
    wire [15:0] _4549;
    wire [15:0] _164;
    reg [15:0] _2023;
    wire [3:0] _2227;
    wire _2229;
    wire _2238;
    wire _2225;
    wire _2221;
    wire _2222;
    wire _2219;
    wire _2223;
    wire _2226;
    wire _2217;
    wire [15:0] _2212;
    wire _2213;
    wire _2207;
    wire _2214;
    wire _2205;
    wire _2215;
    wire _2218;
    wire [1:0] _2204;
    reg _2239;
    wire [1:0] _166;
    wire [1:0] _4550;
    wire [1:0] _167;
    reg [1:0] _1994;
    wire _1996;
    wire _2203;
    wire _2240;
    wire [15:0] _2188;
    wire _2190;
    wire [15:0] _2178;
    wire [15:0] _2176;
    wire [15:0] _2175;
    wire _2173;
    wire _2174;
    wire [15:0] _2177;
    wire [15:0] _2179;
    wire [16:0] _2180;
    wire [16:0] _2181;
    reg [16:0] _2184;
    wire _2185;
    wire _2186;
    wire [15:0] _2168;
    wire _2170;
    wire [16:0] _2161;
    wire [15:0] _2111;
    wire [15:0] _2106;
    wire [15:0] _2105;
    wire _2103;
    wire _2104;
    wire [15:0] _2107;
    wire [15:0] _2112;
    wire [16:0] _2113;
    wire [16:0] _2162;
    reg [16:0] _2165;
    wire [16:0] _2101;
    wire _2166;
    wire _2167;
    wire _2171;
    wire _2187;
    wire [15:0] _4582;
    wire _4575;
    wire [15:0] _4576;
    wire [15:0] _4572;
    wire _4568;
    wire _4569;
    wire _4570;
    wire [15:0] _4573;
    wire _4565;
    wire _4566;
    wire [15:0] _4577;
    wire _4560;
    wire _4561;
    wire [15:0] _4583;
    wire [15:0] _4585;
    wire [15:0] _168;
    reg [15:0] _1521;
    wire _2487;
    wire [2:0] _2489;
    wire _2484;
    wire [2:0] _2486;
    wire _2490;
    wire [2:0] _2491;
    wire _2479;
    wire [2:0] _2481;
    wire _2476;
    wire [2:0] _2478;
    wire _2482;
    wire [2:0] _2483;
    wire _2492;
    wire [2:0] _2493;
    wire _2469;
    wire [2:0] _2471;
    wire _2466;
    wire [2:0] _2468;
    wire _2472;
    wire [2:0] _2473;
    wire _2461;
    wire [2:0] _2463;
    wire [1:0] _4586;
    wire _4588;
    wire _4589;
    wire [127:0] _4590;
    wire [127:0] _169;
    reg [127:0] f_shadow3;
    wire [127:0] _2445;
    wire [7:0] _2456;
    wire [7:0] _2454;
    wire [7:0] _2453;
    wire _2451;
    wire _2452;
    wire [7:0] _2455;
    wire [7:0] _2457;
    wire _2458;
    wire [2:0] _2460;
    wire _2464;
    wire [2:0] _2465;
    wire _2474;
    wire [2:0] _2475;
    wire _2494;
    wire [2:0] _2495;
    reg [2:0] f_adjage3;
    wire _2319;
    wire [2:0] _2321;
    wire _2316;
    wire [2:0] _2318;
    wire _2322;
    wire [2:0] _2323;
    wire _2311;
    wire [2:0] _2313;
    wire _2308;
    wire [2:0] _2310;
    wire _2314;
    wire [2:0] _2315;
    wire _2324;
    wire [2:0] _2325;
    wire _2301;
    wire [2:0] _2303;
    wire _2298;
    wire [2:0] _2300;
    wire _2304;
    wire [2:0] _2305;
    wire _2293;
    wire [2:0] _2295;
    wire [7:0] _2288;
    wire [7:0] _2286;
    wire [1:0] _4591;
    wire _4593;
    wire _4594;
    wire [127:0] _4595;
    wire [127:0] _170;
    reg [127:0] f_shadow2;
    wire _4598;
    wire [127:0] _4599;
    wire [127:0] _4600;
    wire _4596;
    wire [127:0] _4601;
    wire [127:0] _171;
    reg [127:0] _1477;
    wire [7:0] _2285;
    wire _2283;
    wire _2284;
    wire [7:0] _2287;
    wire [7:0] _2289;
    wire _2290;
    wire [2:0] _2292;
    wire _2296;
    wire [2:0] _2297;
    wire _2306;
    wire [2:0] _2307;
    wire _2326;
    wire [2:0] _2327;
    reg [2:0] f_adjage2;
    wire _2152;
    wire [2:0] _2154;
    wire _2149;
    wire [2:0] _2151;
    wire _2155;
    wire [2:0] _2156;
    wire _2144;
    wire [2:0] _2146;
    wire _2141;
    wire [2:0] _2143;
    wire _2147;
    wire [2:0] _2148;
    wire _2157;
    wire [2:0] _2158;
    wire _2134;
    wire [2:0] _2136;
    wire _2131;
    wire [2:0] _2133;
    wire _2137;
    wire [2:0] _2138;
    wire _2126;
    wire [2:0] _2128;
    wire [7:0] _2121;
    wire [7:0] _2119;
    wire [1:0] _4602;
    wire _4604;
    wire _4605;
    wire [127:0] _4606;
    wire [127:0] _172;
    reg [127:0] f_shadow1;
    wire _4609;
    wire [127:0] _4610;
    wire [127:0] _4611;
    wire _4607;
    wire [127:0] _4612;
    wire [127:0] _173;
    reg [127:0] _1480;
    wire [7:0] _2118;
    wire _2116;
    wire _2117;
    wire [7:0] _2120;
    wire [7:0] _2122;
    wire _2123;
    wire [2:0] _2125;
    wire _2129;
    wire [2:0] _2130;
    wire _2139;
    wire [2:0] _2140;
    wire _2159;
    wire [2:0] _2160;
    reg [2:0] f_adjage1;
    wire _1855;
    wire [2:0] _1856;
    wire [2:0] _1852;
    wire [2:0] _1849;
    wire _4614;
    wire [2:0] _4616;
    wire _4613;
    wire [2:0] _4617;
    wire [2:0] _174;
    reg [2:0] f_tage0;
    wire _1844;
    wire _1845;
    wire _1839;
    wire _1846;
    wire _1847;
    wire [2:0] _1850;
    wire _1836;
    wire _1837;
    wire _1835;
    wire _1838;
    wire [2:0] _1853;
    wire _1832;
    wire _1831;
    wire _1833;
    wire _1834;
    wire [2:0] _1857;
    wire _1828;
    wire _1829;
    wire [2:0] _1858;
    wire _1826;
    wire [2:0] _1859;
    wire _1821;
    wire [2:0] _1822;
    wire [2:0] _1818;
    wire [2:0] _1815;
    wire _4619;
    wire [2:0] _4621;
    wire _4618;
    wire [2:0] _4622;
    wire [2:0] _175;
    reg [2:0] f_tage1;
    wire _1810;
    wire _1811;
    wire _1805;
    wire _1812;
    wire _1813;
    wire [2:0] _1816;
    wire _1802;
    wire _1803;
    wire _1801;
    wire _1804;
    wire [2:0] _1819;
    wire _1798;
    wire _1797;
    wire _1799;
    wire _1800;
    wire [2:0] _1823;
    wire _1794;
    wire _1795;
    wire [2:0] _1824;
    wire _1792;
    wire [2:0] _1825;
    wire _1860;
    wire [2:0] _1861;
    wire _1785;
    wire [2:0] _1786;
    wire [2:0] _1782;
    wire [2:0] _1779;
    wire _4624;
    wire [2:0] _4626;
    wire _4623;
    wire [2:0] _4627;
    wire [2:0] _176;
    reg [2:0] f_tage2;
    wire _1774;
    wire _1775;
    wire _1769;
    wire _1776;
    wire _1777;
    wire [2:0] _1780;
    wire _1766;
    wire _1767;
    wire _1765;
    wire _1768;
    wire [2:0] _1783;
    wire _1762;
    wire _1761;
    wire _1763;
    wire _1764;
    wire [2:0] _1787;
    wire _1758;
    wire _1759;
    wire [2:0] _1788;
    wire _1756;
    wire [2:0] _1789;
    wire _1751;
    wire [2:0] _1752;
    wire [2:0] _1748;
    wire [2:0] _1745;
    wire _4629;
    wire [2:0] _4631;
    wire _4628;
    wire [2:0] _4632;
    wire [2:0] _177;
    reg [2:0] f_tage3;
    wire _1740;
    wire _1741;
    wire _1735;
    wire _1742;
    wire _1743;
    wire [2:0] _1746;
    wire _1732;
    wire _1733;
    wire _1731;
    wire _1734;
    wire [2:0] _1749;
    wire _1728;
    wire _1727;
    wire _1729;
    wire _1730;
    wire [2:0] _1753;
    wire _1724;
    wire _1725;
    wire [2:0] _1754;
    wire _1722;
    wire [2:0] _1755;
    wire _1790;
    wire [2:0] _1791;
    wire _1862;
    wire [2:0] _1863;
    wire _1713;
    wire [2:0] _1714;
    wire [2:0] _1710;
    wire [2:0] _1707;
    wire _4634;
    wire [2:0] _4636;
    wire _4633;
    wire [2:0] _4637;
    wire [2:0] _178;
    reg [2:0] f_tage4;
    wire _1702;
    wire _1703;
    wire _1697;
    wire _1704;
    wire _1705;
    wire [2:0] _1708;
    wire _1694;
    wire _1695;
    wire _1693;
    wire _1696;
    wire [2:0] _1711;
    wire _1690;
    wire _1689;
    wire _1691;
    wire _1692;
    wire [2:0] _1715;
    wire _1686;
    wire _1687;
    wire [2:0] _1716;
    wire _1684;
    wire [2:0] _1717;
    wire _1679;
    wire [2:0] _1680;
    wire [2:0] _1676;
    wire [2:0] _1673;
    wire _4639;
    wire [2:0] _4641;
    wire _4638;
    wire [2:0] _4642;
    wire [2:0] _179;
    reg [2:0] f_tage5;
    wire _1668;
    wire _1669;
    wire _1663;
    wire _1670;
    wire _1671;
    wire [2:0] _1674;
    wire _1660;
    wire _1661;
    wire _1659;
    wire _1662;
    wire [2:0] _1677;
    wire _1656;
    wire _1655;
    wire _1657;
    wire _1658;
    wire [2:0] _1681;
    wire _1652;
    wire _1653;
    wire [2:0] _1682;
    wire _1650;
    wire [2:0] _1683;
    wire _1718;
    wire [2:0] _1719;
    wire _1643;
    wire [2:0] _1644;
    wire [2:0] _1640;
    wire [2:0] _1637;
    wire _4644;
    wire [2:0] _4646;
    wire _4643;
    wire [2:0] _4647;
    wire [2:0] _180;
    reg [2:0] f_tage6;
    wire _1632;
    wire _1633;
    wire _1627;
    wire _1634;
    wire _1635;
    wire [2:0] _1638;
    wire _1624;
    wire _1625;
    wire _1623;
    wire _1626;
    wire [2:0] _1641;
    wire _1620;
    wire _1619;
    wire _1621;
    wire _1622;
    wire [2:0] _1645;
    wire _1616;
    wire _1617;
    wire [2:0] _1646;
    wire _1614;
    wire [2:0] _1647;
    wire _1609;
    wire [2:0] _1610;
    wire [2:0] _1606;
    wire [2:0] _1603;
    wire _4649;
    wire [2:0] _4651;
    wire _4648;
    wire [2:0] _4652;
    wire [2:0] _181;
    reg [2:0] f_tage7;
    wire _1586;
    wire _1587;
    wire _1581;
    wire _1588;
    wire _1601;
    wire [2:0] _1604;
    wire _1578;
    wire _1579;
    wire _1577;
    wire _1580;
    wire [2:0] _1607;
    wire _1574;
    wire _1573;
    wire _1575;
    wire _1576;
    wire [2:0] _1611;
    wire _1552;
    wire _1553;
    wire [2:0] _1612;
    wire [7:0] _1548;
    wire [7:0] _1546;
    wire [63:0] _4659;
    wire [63:0] _4658;
    wire [63:0] _4660;
    wire [63:0] _4657;
    wire [127:0] _4661;
    wire _4655;
    wire [127:0] _4656;
    wire [127:0] _4662;
    wire _4653;
    wire [127:0] _4663;
    wire [127:0] _182;
    reg [127:0] _1483;
    wire [7:0] _1545;
    wire _1543;
    wire _1544;
    wire [7:0] _1547;
    wire [7:0] _1549;
    wire _1550;
    wire [2:0] _1613;
    wire _1648;
    wire [2:0] _1649;
    wire _1720;
    wire [2:0] _1721;
    wire _1864;
    wire [2:0] _1865;
    reg [2:0] f_adjage0;
    reg [2:0] _4579;
    wire [2:0] _4581;
    wire [15:0] _6933;
    wire _6929;
    wire [15:0] _6930;
    wire [15:0] _6926;
    wire _6922;
    wire _6923;
    wire [8:0] _1598;
    wire _1599;
    wire [5:0] _1596;
    wire [5:0] _1595;
    wire _1597;
    wire [8:0] _1590;
    wire [8:0] _4664;
    wire [8:0] _4665;
    wire [8:0] _4667;
    wire [8:0] _183;
    reg [8:0] _1591;
    wire [2:0] _1592;
    wire _1594;
    reg f_tick;
    wire _6924;
    wire [15:0] _6927;
    wire [2:0] _4669;
    wire [2:0] _4670;
    wire [2:0] _4672;
    wire [2:0] _184;
    reg [2:0] f_ent_rst;
    wire _6919;
    wire [1:0] _1567;
    wire _1569;
    wire _1570;
    wire _1565;
    wire _1571;
    wire [1:0] _1560;
    wire _1562;
    wire _1563;
    wire _1557;
    wire _186;
    wire _1555;
    wire _1558;
    wire _1564;
    wire f_pre_fix;
    wire _6920;
    wire [15:0] _6931;
    wire [2:0] _4726;
    wire [2:0] _4727;
    wire [2:0] _4729;
    wire [2:0] _4730;
    wire [2:0] _187;
    reg [2:0] f_pf_got;
    wire [1:0] _6912;
    wire _6914;
    wire _6901;
    wire _5898;
    wire _5899;
    wire _5893;
    wire _5887;
    wire _5888;
    wire _5864;
    wire _5865;
    wire _6897;
    wire _6895;
    wire _5055;
    wire _5050;
    wire _6877;
    wire _6878;
    wire _6879;
    wire [1:0] _6882;
    wire _6870;
    wire _6871;
    wire _6872;
    wire _6873;
    wire [1:0] _6875;
    wire [2:0] _6856;
    wire [2:0] _6853;
    wire _6849;
    wire _6847;
    wire _6848;
    wire _6850;
    wire [2:0] _6854;
    wire _6845;
    wire [2:0] _6857;
    wire _6858;
    wire [2:0] _6839;
    wire _6835;
    wire _6833;
    wire _6834;
    wire _6836;
    wire [2:0] _6840;
    wire _6831;
    wire [2:0] _6842;
    wire _6843;
    wire _6859;
    wire _6860;
    wire _6861;
    wire [5:0] _6826;
    wire _6827;
    wire _6825;
    wire _6828;
    wire [15:0] _6820;
    wire _6821;
    wire _6818;
    wire _6822;
    wire _6816;
    wire _6817;
    wire _6823;
    wire _6829;
    wire _6862;
    wire [1:0] _6864;
    wire [1:0] _6866;
    wire [1:0] _6812;
    wire _6806;
    wire [1:0] _6808;
    wire [1:0] _6810;
    wire [1:0] _6813;
    wire [1:0] _6815;
    wire _810;
    wire _807;
    wire [13:0] _798;
    wire [15:0] _799;
    wire [14:0] _795;
    wire [15:0] _796;
    wire [15:0] _800;
    wire [14:0] _792;
    wire [15:0] _793;
    wire _790;
    wire [15:0] _801;
    reg [15:0] _804;
    wire _805;
    wire _789;
    wire _806;
    wire _781;
    wire [17:0] _758;
    wire [18:0] _754;
    wire [18:0] _752;
    reg [18:0] _755;
    wire _756;
    wire _757;
    wire [18:0] _759;
    wire [17:0] _750;
    wire _748;
    wire _749;
    wire [18:0] _751;
    wire _760;
    wire [17:0] _745;
    wire _740;
    wire _739;
    wire _741;
    wire [16:0] _735;
    wire _728;
    wire [1:0] _729;
    wire [3:0] _730;
    wire [7:0] _731;
    wire [15:0] _732;
    wire [16:0] _733;
    wire [16:0] _726;
    wire [16:0] _734;
    wire _719;
    wire _6802;
    wire _6799;
    wire _6800;
    wire _6801;
    wire _784;
    wire _785;
    wire [15:0] _725;
    wire [15:0] _6785;
    wire [15:0] _6786;
    wire [15:0] _6787;
    wire [15:0] _6789;
    wire [15:0] _6791;
    wire _4762;
    wire [16:0] _4754;
    reg [16:0] _4757;
    wire [16:0] _4749;
    wire [16:0] _4748;
    wire [16:0] _4750;
    reg [16:0] _4753;
    wire [7:0] _189;
    wire [8:0] _4766;
    wire [7:0] _4768;
    wire [7:0] _4769;
    wire [7:0] _4770;
    wire [7:0] _4772;
    wire [7:0] _190;
    reg [7:0] _4739;
    wire [8:0] _4765;
    wire [8:0] _4767;
    wire _4773;
    wire _4774;
    wire _4775;
    wire _4777;
    wire _191;
    reg g_extra;
    wire [16:0] _4758;
    wire [16:0] _4744;
    wire _4759;
    wire _4742;
    wire _4741;
    wire _4743;
    wire _4760;
    wire _4763;
    wire _4740;
    wire _4764;
    wire [15:0] _6793;
    wire _4735;
    wire _6782;
    wire _6775;
    wire _3113;
    wire _842;
    wire _841;
    wire _840;
    wire _839;
    wire _838;
    wire _837;
    wire _836;
    wire _4374;
    wire _4367;
    wire _4778;
    wire _4360;
    wire _4361;
    wire _4362;
    wire _4780;
    wire _192;
    reg g_ck_slot;
    wire _4365;
    wire _194;
    wire _4363;
    wire _4364;
    wire _4366;
    wire _4368;
    wire _4372;
    wire _4373;
    wire f_strobe1;
    wire _4396;
    wire _4389;
    wire _6750;
    wire _5027;
    wire _5028;
    wire _195;
    reg _4783;
    wire _6737;
    wire _6735;
    wire _6736;
    reg _6738;
    wire [2:0] _197;
    wire [2:0] _6719;
    wire [2:0] _6720;
    wire [2:0] _6715;
    wire _6711;
    wire _6709;
    wire _6710;
    wire _6712;
    wire [2:0] _6716;
    wire _6707;
    wire [2:0] _6721;
    wire [2:0] _6722;
    wire [2:0] _6701;
    wire [2:0] _6702;
    wire [2:0] _6697;
    wire _5023;
    wire _5022;
    wire _5021;
    wire _5020;
    wire _5019;
    wire _5018;
    wire _5017;
    wire _5013;
    wire _5012;
    wire _5011;
    wire _5010;
    wire _5009;
    wire _5008;
    wire _5007;
    wire _5062;
    wire _5064;
    wire _5066;
    wire _198;
    reg _5054;
    wire [7:0] _5070;
    wire [7:0] _199;
    reg [7:0] _5069;
    wire [7:0] _200;
    wire _4792;
    wire _4793;
    wire [7:0] _5002;
    wire _201;
    wire _3088;
    wire [5:0] _6511;
    wire [5:0] _6509;
    wire [5:0] _6512;
    wire _1280;
    wire _4805;
    wire _4802;
    wire _203;
    wire _4803;
    wire _6505;
    wire _1390;
    wire _1391;
    wire _1384;
    wire [2:0] _1378;
    wire _1373;
    wire g_tx_bit;
    wire _1374;
    wire _1375;
    wire _1376;
    wire [2:0] _1379;
    wire _1381;
    wire _1382;
    wire _1347;
    wire _1383;
    wire _1385;
    reg _1388;
    wire _1340;
    wire [5:0] _1331;
    wire _1332;
    wire _1333;
    wire [9:0] _1327;
    wire _1329;
    wire _1330;
    wire _1334;
    wire _6493;
    wire _6494;
    wire _6495;
    wire [1:0] _6498;
    wire _6486;
    wire _6487;
    wire _6488;
    wire _6489;
    wire [1:0] _6491;
    wire [2:0] _6472;
    wire [2:0] _6469;
    wire _6465;
    wire _6463;
    wire _6464;
    wire _6466;
    wire [2:0] _6470;
    wire _6461;
    wire [2:0] _6473;
    wire _6474;
    wire [2:0] _6455;
    wire _6451;
    wire _6449;
    wire _6450;
    wire _6452;
    wire [2:0] _6456;
    wire _6447;
    wire [2:0] _6458;
    wire _6459;
    wire _6475;
    wire _6476;
    wire _6477;
    wire _6443;
    wire _6441;
    wire _6444;
    wire [15:0] _6436;
    wire _6437;
    wire _6434;
    wire _6438;
    wire _6432;
    wire _6433;
    wire _6439;
    wire _6445;
    wire _6478;
    wire [1:0] _6480;
    wire [1:0] _6482;
    wire [1:0] _6428;
    wire _6422;
    wire [1:0] _6424;
    wire [1:0] _6426;
    wire [1:0] _6429;
    wire _5109;
    wire _5110;
    wire _204;
    reg _5073;
    wire _5122;
    wire _5120;
    wire _5121;
    reg _5123;
    wire _5124;
    wire _5125;
    wire _5117;
    wire _5114;
    wire _5111;
    wire _5112;
    wire _5115;
    wire _5116;
    wire _5118;
    wire _5126;
    wire _5128;
    wire _5130;
    wire _5132;
    wire _5134;
    wire _205;
    reg f_lane1_out;
    wire _1122;
    wire _1123;
    wire _1076;
    wire _1073;
    wire [13:0] _1064;
    wire [15:0] _1065;
    wire [14:0] _1061;
    wire [15:0] _1062;
    wire [15:0] _1066;
    wire [14:0] _1058;
    wire [15:0] _1059;
    wire _1056;
    wire [15:0] _1067;
    reg [15:0] _1070;
    wire _1071;
    wire _1055;
    wire _1072;
    wire _1047;
    wire [17:0] _1024;
    wire [18:0] _1018;
    reg [18:0] _1021;
    wire _1022;
    wire _1023;
    wire [18:0] _1025;
    wire [17:0] _1016;
    wire _1014;
    wire _1015;
    wire [18:0] _1017;
    wire _1026;
    wire [17:0] _1011;
    wire _1006;
    wire _1005;
    wire _1007;
    wire [16:0] _1001;
    wire _994;
    wire [1:0] _995;
    wire [3:0] _996;
    wire [7:0] _997;
    wire [15:0] _998;
    wire [16:0] _999;
    wire [16:0] _992;
    wire [16:0] _1000;
    wire _985;
    wire _6418;
    wire _6415;
    wire _6416;
    wire _6417;
    wire _1050;
    wire _1051;
    wire [15:0] _991;
    wire [15:0] _6401;
    wire [15:0] _6402;
    wire [15:0] _6403;
    wire [15:0] _6405;
    wire [15:0] _6407;
    wire _5166;
    wire [16:0] _5158;
    reg [16:0] _5161;
    wire [16:0] _5152;
    wire [16:0] _5154;
    reg [16:0] _5157;
    wire [7:0] _207;
    wire [8:0] _5170;
    wire [7:0] _5172;
    wire [7:0] _5173;
    wire [7:0] _5174;
    wire [7:0] _5176;
    wire [7:0] _208;
    reg [7:0] _5143;
    wire [8:0] _5169;
    wire [8:0] _5171;
    wire _5177;
    wire _5178;
    wire _5179;
    wire _5181;
    wire _209;
    reg g_extra_0;
    wire [16:0] _5162;
    wire [16:0] _5148;
    wire _5163;
    wire _5146;
    wire _5145;
    wire _5147;
    wire _5164;
    wire _5167;
    wire _5144;
    wire _5168;
    wire [15:0] _6409;
    wire _5139;
    wire _6398;
    wire _6391;
    wire _3120;
    wire _3094;
    wire [2:0] _211;
    wire [2:0] _6380;
    wire [2:0] _6381;
    wire [2:0] _6376;
    wire _6372;
    wire _6370;
    wire _6371;
    wire _6373;
    wire [2:0] _6377;
    wire _6368;
    wire [2:0] _6382;
    wire [2:0] _6383;
    wire [2:0] _6362;
    wire [2:0] _6363;
    wire [2:0] _6358;
    wire _6354;
    wire _6352;
    wire _6353;
    wire _6355;
    wire [2:0] _6359;
    wire _6350;
    wire [2:0] _6364;
    wire [7:0] _5200;
    wire [7:0] _5201;
    wire [7:0] _212;
    reg [7:0] g_lim;
    wire [15:0] _1323;
    wire [15:0] _214;
    wire [3:0] _5192;
    wire [3:0] _216;
    wire _5193;
    wire [3:0] _5194;
    wire [7:0] _5196;
    wire [5:0] _218;
    wire [7:0] _5187;
    wire [7:0] _5197;
    wire [15:0] _5198;
    wire _5199;
    wire _5222;
    wire [5:0] _5208;
    wire _5209;
    wire [9:0] _5204;
    wire _5206;
    wire _5202;
    wire _220;
    wire _5203;
    wire _5207;
    wire _5210;
    wire _5212;
    wire _5213;
    wire _5214;
    wire _5215;
    wire _5216;
    wire _5218;
    wire _5220;
    wire _221;
    reg g_len_cap;
    wire _5223;
    wire _5225;
    wire _222;
    reg g_len_known;
    wire [15:0] _1324;
    wire [15:0] _6342;
    wire [15:0] _6343;
    wire [15:0] _6344;
    wire _6317;
    wire _5105;
    wire _5104;
    wire _5103;
    wire _5102;
    wire _5101;
    wire _5100;
    wire _5099;
    wire _5095;
    wire _5094;
    wire _5093;
    wire _5092;
    wire _5091;
    wire _5090;
    wire _5089;
    wire [7:0] _639;
    wire [7:0] _638;
    wire [7:0] _637;
    wire [7:0] _636;
    wire [7:0] _635;
    wire [7:0] _634;
    wire [7:0] _633;
    wire [7:0] _632;
    wire [7:0] _631;
    wire [7:0] _630;
    wire [7:0] _629;
    wire [7:0] _628;
    wire [7:0] _627;
    wire [7:0] _626;
    wire [7:0] _625;
    wire _6026;
    wire _6034;
    wire _6025;
    wire _6035;
    wire _6036;
    wire _6020;
    wire [127:0] _224;
    wire [7:0] _6016;
    wire [3:0] _6013;
    wire _6015;
    wire [7:0] _6017;
    wire [7:0] _6011;
    wire [3:0] _6008;
    wire _6010;
    wire [7:0] _6012;
    wire [7:0] _6006;
    wire [3:0] _6004;
    wire [3:0] _6003;
    wire _6005;
    wire [7:0] _6007;
    wire [7:0] _6001;
    wire [3:0] _5999;
    wire [3:0] _5998;
    wire _6000;
    wire [7:0] _6002;
    wire [7:0] _5996;
    wire [3:0] _5994;
    wire [3:0] _5993;
    wire _5995;
    wire [7:0] _5997;
    wire [7:0] _5991;
    wire [3:0] _5989;
    wire [3:0] _5988;
    wire _5990;
    wire [7:0] _5992;
    wire [7:0] _5986;
    wire [3:0] _5984;
    wire [3:0] _5983;
    wire _5985;
    wire [7:0] _5987;
    wire [7:0] _5981;
    wire [3:0] _5979;
    wire [3:0] _5978;
    wire _5980;
    wire [7:0] _5982;
    wire [7:0] _5976;
    wire [3:0] _5973;
    wire _5975;
    wire [7:0] _5977;
    wire [7:0] _5971;
    wire [3:0] _5969;
    wire [3:0] _5968;
    wire _5970;
    wire [7:0] _5972;
    wire [7:0] _5966;
    wire [3:0] _5964;
    wire [3:0] _5963;
    wire _5965;
    wire [7:0] _5967;
    wire [7:0] _5961;
    wire [3:0] _5959;
    wire [3:0] _5958;
    wire _5960;
    wire [7:0] _5962;
    wire [7:0] _5956;
    wire [3:0] _5954;
    wire [3:0] _5953;
    wire _5955;
    wire [7:0] _5957;
    wire [7:0] _5951;
    wire [3:0] _5949;
    wire [3:0] _5948;
    wire _5950;
    wire [7:0] _5952;
    wire [7:0] _5946;
    wire [3:0] _5944;
    wire [3:0] _5943;
    wire _5945;
    wire [7:0] _5947;
    wire [7:0] _226;
    wire [7:0] _5233;
    wire [7:0] _227;
    reg [7:0] _5232;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5237;
    wire [7:0] _229;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5241;
    wire [7:0] _231;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5941;
    wire [7:0] _5940;
    wire [3:0] _5938;
    wire [3:0] _5937;
    wire _5939;
    wire [7:0] _5942;
    wire [127:0] _6018;
    wire [127:0] _6019;
    reg [127:0] _6021[0:255];
    wire [1:0] _5931;
    wire [1:0] _5930;
    wire [1:0] _5932;
    wire [2:0] f_beat;
    wire [1:0] _5934;
    wire [7:0] _5935;
    wire [12:0] _5244;
    wire [12:0] _5245;
    wire [12:0] _5243;
    wire [12:0] _5246;
    wire [12:0] _232;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5928;
    wire [7:0] _234;
    wire [1:0] _5924;
    wire [5:0] _4717;
    wire [5:0] _4716;
    wire [5:0] _4718;
    wire _4714;
    wire _4713;
    wire _4715;
    wire [5:0] _4719;
    wire [5:0] _4710;
    wire [5:0] _4709;
    wire [5:0] _4711;
    wire _4707;
    wire _4706;
    wire _4708;
    wire [5:0] _4712;
    wire _2531;
    wire _2530;
    wire _2532;
    wire _2533;
    wire _2534;
    wire [3:0] _2528;
    reg _2535;
    wire _2536;
    wire [5:0] _4692;
    wire _4693;
    wire _4694;
    wire f_valid3;
    wire _4695;
    wire _4704;
    wire _2363;
    wire _2362;
    wire _2364;
    wire _2365;
    wire _2366;
    wire [3:0] _2360;
    reg _2367;
    wire _2368;
    wire [5:0] _4687;
    wire _4688;
    wire _4689;
    wire f_valid2;
    wire _4690;
    wire _4702;
    wire _2196;
    wire _2195;
    wire _2197;
    wire _2198;
    wire _2199;
    wire [3:0] _2193;
    reg _2200;
    wire _2201;
    wire [5:0] _4682;
    wire _4683;
    wire _4684;
    wire _4685;
    wire _4700;
    wire [7:0] _236;
    wire [7:0] _1984;
    wire [7:0] _1985;
    wire _1987;
    wire _5250;
    wire _5248;
    wire _5251;
    wire _5253;
    wire _5255;
    wire _237;
    reg _1182;
    wire f_flag15;
    wire [7:0] _5545;
    wire _5546;
    wire [7:0] _5511;
    wire [7:0] _5512;
    wire [15:0] _5513;
    wire [15:0] _5507;
    wire [14:0] _5505;
    wire [15:0] _5506;
    wire [15:0] _5508;
    wire [14:0] _5502;
    wire [15:0] _5503;
    wire [14:0] _5495;
    wire [15:0] _5496;
    wire [15:0] _5498;
    wire [14:0] _5492;
    wire [15:0] _5493;
    wire [14:0] _5485;
    wire [15:0] _5486;
    wire [15:0] _5488;
    wire [14:0] _5482;
    wire [15:0] _5483;
    wire [14:0] _5475;
    wire [15:0] _5476;
    wire [15:0] _5478;
    wire [14:0] _5472;
    wire [15:0] _5473;
    wire [14:0] _5465;
    wire [15:0] _5466;
    wire [15:0] _5468;
    wire [14:0] _5462;
    wire [15:0] _5463;
    wire [14:0] _5455;
    wire [15:0] _5456;
    wire [15:0] _5458;
    wire [14:0] _5452;
    wire [15:0] _5453;
    wire [14:0] _5445;
    wire [15:0] _5446;
    wire [15:0] _5448;
    wire [14:0] _5442;
    wire [15:0] _5443;
    wire [14:0] _5435;
    wire [15:0] _5436;
    wire [15:0] _5438;
    wire [14:0] _5432;
    wire [15:0] _5433;
    wire [15:0] _5428;
    wire [15:0] _5429;
    wire _5430;
    wire [15:0] _5439;
    wire _5440;
    wire [15:0] _5449;
    wire _5450;
    wire [15:0] _5459;
    wire _5460;
    wire [15:0] _5469;
    wire _5470;
    wire [15:0] _5479;
    wire _5480;
    wire [15:0] _5489;
    wire _5490;
    wire [15:0] _5499;
    wire _5500;
    wire [15:0] _5509;
    wire [7:0] _5423;
    wire [6:0] _5420;
    wire [7:0] _5422;
    wire [7:0] _5424;
    wire [6:0] _5417;
    wire [7:0] _5419;
    wire [6:0] _5410;
    wire [7:0] _5412;
    wire [7:0] _5414;
    wire [6:0] _5407;
    wire [7:0] _5409;
    wire [6:0] _5400;
    wire [7:0] _5402;
    wire [7:0] _5404;
    wire [6:0] _5397;
    wire [7:0] _5399;
    wire [6:0] _5390;
    wire [7:0] _5392;
    wire [7:0] _5394;
    wire [6:0] _5387;
    wire [7:0] _5389;
    wire [6:0] _5380;
    wire [7:0] _5382;
    wire [7:0] _5384;
    wire [6:0] _5377;
    wire [7:0] _5379;
    wire [6:0] _5370;
    wire [7:0] _5372;
    wire [7:0] _5374;
    wire [6:0] _5367;
    wire [7:0] _5369;
    wire [6:0] _5360;
    wire [7:0] _5362;
    wire [7:0] _5364;
    wire [6:0] _5357;
    wire [7:0] _5359;
    wire [6:0] _5350;
    wire [7:0] _5352;
    wire [7:0] _5354;
    wire [6:0] _5347;
    wire [7:0] _5349;
    reg [7:0] _5343;
    wire _5277;
    wire [7:0] _5344;
    wire [7:0] _5276;
    wire [7:0] _5345;
    wire _5346;
    wire [7:0] _5355;
    wire _5356;
    wire [7:0] _5365;
    wire _5366;
    wire [7:0] _5375;
    wire _5376;
    wire [7:0] _5385;
    wire _5386;
    wire [7:0] _5395;
    wire _5396;
    wire [7:0] _5405;
    wire _5406;
    wire [7:0] _5415;
    wire _5416;
    wire [7:0] _5425;
    wire [15:0] _5426;
    wire _5270;
    wire [15:0] _5273;
    wire _5517;
    wire [15:0] _5519;
    wire [15:0] _5515;
    wire [15:0] _5520;
    wire [15:0] _238;
    reg [15:0] _604;
    wire _5536;
    wire _5532;
    wire _5530;
    wire _5531;
    wire _5533;
    wire _5528;
    wire _5534;
    wire _5538;
    wire _5540;
    wire _239;
    reg _5268;
    wire [15:0] _5274;
    reg [15:0] _5514;
    wire _5544;
    wire _5542;
    wire _5547;
    wire _5261;
    reg _5264;
    wire _5260;
    wire _5265;
    wire _5548;
    wire [1:0] _5256;
    wire _5258;
    wire _5259;
    wire _5550;
    wire _240;
    reg _1982;
    wire [15:0] _5553;
    wire [15:0] _5554;
    wire [15:0] _5555;
    wire [15:0] _5557;
    wire [15:0] _241;
    reg [15:0] g_sr;
    wire [14:0] _5551;
    wire [15:0] _5552;
    wire [15:0] _5559;
    wire [15:0] _5560;
    wire _5562;
    wire _5558;
    wire _5563;
    wire _5565;
    wire _5566;
    wire _5567;
    wire _5568;
    wire _5570;
    wire _5572;
    wire _242;
    reg _1179;
    wire [2:0] _244;
    wire [1:0] _1976;
    wire _1978;
    wire _1979;
    wire _1983;
    wire [7:0] _5573;
    wire [7:0] _5575;
    wire [7:0] _245;
    reg [7:0] f_prev_rx;
    wire [7:0] _1970;
    wire [7:0] _1971;
    wire [7:0] _1972;
    wire _1974;
    wire [15:0] _247;
    wire [15:0] _249;
    wire [15:0] _5608;
    wire [15:0] _5609;
    wire [15:0] _5610;
    wire _5612;
    wire _5583;
    wire _5584;
    wire _5586;
    wire _5587;
    wire _5588;
    wire _5589;
    wire _5591;
    wire _250;
    reg g_crc_bad;
    wire _5585;
    wire _5602;
    wire _5601;
    wire _5603;
    wire _5604;
    wire _5605;
    wire _5606;
    wire _5607;
    wire _5595;
    wire _5593;
    wire _5592;
    wire _5594;
    wire _5596;
    wire _251;
    reg g_resid_chk;
    wire _5613;
    wire _5615;
    wire _5617;
    wire _252;
    reg _1176;
    wire f_flag13;
    wire _5621;
    wire _5619;
    wire _5622;
    wire _5624;
    wire _5626;
    wire _253;
    reg _1192;
    wire [15:0] _5633;
    wire [15:0] _5634;
    wire _5636;
    wire _5627;
    wire _5637;
    wire _5639;
    wire _5640;
    wire _5641;
    wire _5642;
    wire _5644;
    wire _5646;
    wire _254;
    reg _1189;
    wire [15:0] _256;
    wire [15:0] _258;
    wire [15:0] _5679;
    wire [15:0] _5680;
    wire [15:0] _5681;
    wire _5683;
    wire _5654;
    wire _5655;
    wire _5657;
    wire _5658;
    wire _5659;
    wire _5660;
    wire _5662;
    wire _259;
    reg g_crc_bad_0;
    wire _5656;
    wire _5673;
    wire _5672;
    wire _5674;
    wire _5675;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5666;
    wire _5664;
    wire _5663;
    wire _5665;
    wire _5667;
    wire _260;
    reg g_resid_chk_0;
    wire _5684;
    wire _5686;
    wire _5688;
    wire _261;
    reg _1186;
    wire [7:0] _263;
    wire [7:0] _1962;
    wire [7:0] _1963;
    wire [7:0] _265;
    wire [6:0] _1958;
    wire [7:0] _1959;
    wire _267;
    wire [7:0] _1960;
    wire [7:0] _1961;
    wire [7:0] _1964;
    wire f_match_a;
    wire _1954;
    wire _1952;
    wire _1950;
    wire _1948;
    wire _1946;
    wire _1944;
    wire _1942;
    wire _5703;
    wire _5701;
    wire _5704;
    wire _5705;
    wire [7:0] _5752;
    wire [7:0] _5754;
    wire [7:0] _268;
    reg [7:0] _1940;
    wire _1941;
    wire _1943;
    wire _1945;
    wire _1947;
    wire _1949;
    wire _1951;
    wire _1953;
    wire _1955;
    wire _5695;
    wire _5694;
    wire _5696;
    wire _5691;
    wire _5690;
    wire _5692;
    wire _5697;
    wire _5698;
    wire _5699;
    wire _5756;
    wire _269;
    reg _1937;
    wire _1956;
    wire _1933;
    wire _1931;
    wire _1929;
    wire _1927;
    wire _1925;
    wire _1923;
    wire _1921;
    wire _1920;
    wire _1922;
    wire _1924;
    wire _1926;
    wire _1928;
    wire _1930;
    wire _1932;
    wire _1934;
    wire _271;
    wire f_flag6;
    wire [5:0] _5794;
    wire [5:0] _5792;
    wire [5:0] _5795;
    wire [5:0] _5788;
    wire [5:0] _5789;
    wire _5784;
    wire _5778;
    wire _5779;
    wire _5767;
    wire _5766;
    wire _5768;
    wire _5761;
    wire _5762;
    wire _5769;
    wire _5758;
    wire _5757;
    wire _5759;
    wire _5760;
    wire _5771;
    wire _272;
    reg _5765;
    wire _5780;
    wire _5777;
    wire _5781;
    wire _5774;
    wire _5775;
    wire _5523;
    wire _5521;
    wire _5522;
    wire _5524;
    reg _5527;
    wire _5772;
    wire _5773;
    wire _5776;
    wire _5782;
    wire _273;
    wire _5785;
    wire _5783;
    wire _5786;
    wire [5:0] _5797;
    reg [5:0] _5800;
    wire [5:0] f_rx_rc;
    wire _4066;
    wire _4083;
    wire _276;
    wire _4084;
    wire _4069;
    wire _4067;
    wire _5807;
    wire _5803;
    wire _5801;
    wire _5802;
    wire _5804;
    wire _5808;
    wire f_rx_push;
    wire _4068;
    wire _4070;
    wire _5790;
    wire [5:0] _5796;
    wire [5:0] _5809;
    reg [5:0] _5812;
    wire [5:0] f_rx_used;
    wire _1278;
    wire _1917;
    wire [6:0] _5832;
    wire [7:0] _5833;
    wire [3:0] _5828;
    wire [7:0] _5829;
    wire [5:0] _5825;
    wire [7:0] _5826;
    wire [6:0] _5822;
    wire [7:0] _5823;
    wire [1:0] _4331;
    wire _4329;
    wire [1:0] _4332;
    reg [7:0] _5831;
    wire [7:0] _5834;
    wire _5820;
    wire _5819;
    wire _5818;
    wire _5817;
    wire _5816;
    wire _5815;
    wire _5814;
    wire _5813;
    wire [7:0] _5821;
    wire [7:0] _5340;
    reg [7:0] _5835;
    wire [7:0] _5836;
    wire [7:0] _279;
    reg [7:0] f_tx_sr;
    wire _1913;
    wire [7:0] _281;
    wire [7:0] _5849;
    wire [7:0] _283;
    wire _285;
    wire [7:0] _5850;
    wire [7:0] _5847;
    wire [1:0] _5843;
    wire [1:0] _5842;
    wire [1:0] _5844;
    wire [1:0] _5840;
    wire [1:0] _5839;
    wire [1:0] _5838;
    wire [1:0] _5837;
    reg [1:0] _5841;
    wire [1:0] _5845;
    reg [7:0] _5851;
    wire [7:0] _5852;
    wire [7:0] _286;
    reg [7:0] _607;
    wire _1909;
    wire f_tx_head_mark;
    wire _5859;
    wire _5861;
    wire _5856;
    wire _5854;
    wire _5857;
    wire _5858;
    wire _5862;
    wire _287;
    reg f_tx_last;
    wire _1901;
    wire _1900;
    wire _1902;
    wire _1906;
    wire _1907;
    wire [3:0] _1898;
    reg _1989;
    wire _1990;
    wire _4699;
    wire _4701;
    wire _4703;
    wire _4705;
    wire [5:0] _4720;
    wire [5:0] _5863;
    wire [5:0] _288;
    reg [5:0] f_pf_loc;
    wire [7:0] _5925;
    wire [7:0] _5923;
    wire [7:0] _5926;
    wire [7:0] _5927;
    wire [7:0] _5929;
    wire [7:0] _5936;
    wire [127:0] _6022;
    reg [127:0] _6037;
    wire [127:0] _289;
    wire [7:0] _624;
    reg [11:0] _5921;
    wire [11:0] _5918;
    wire [11:0] _6038;
    wire [11:0] _6039;
    wire [11:0] _290;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5919;
    wire [11:0] _5912;
    wire [11:0] _6040;
    wire [11:0] _6041;
    wire [11:0] _291;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5913;
    wire _5228;
    wire [11:0] _293;
    wire [12:0] _3180;
    wire _3183;
    wire _3184;
    wire _6045;
    wire _6046;
    wire _294;
    reg _617;
    wire _6052;
    wire _6053;
    wire _296;
    wire _6047;
    wire _297;
    reg _6044;
    wire _6049;
    wire _6030;
    wire _6031;
    wire _6027;
    wire _6028;
    wire _6029;
    wire _6032;
    wire f_pkt_gh;
    wire _6050;
    wire _6054;
    wire _6056;
    wire _6058;
    wire _6060;
    wire _298;
    reg _5892;
    wire _6061;
    wire _299;
    wire _3185;
    wire _3186;
    wire _5226;
    wire _301;
    wire _5227;
    wire _5229;
    wire [11:0] _6062;
    wire [11:0] _302;
    reg [11:0] _5908;
    wire [11:0] _5914;
    wire [11:0] _5920;
    wire [11:0] _5922;
    wire [3:0] _6063;
    wire [3:0] _303;
    reg [3:0] _623;
    reg [7:0] _640;
    wire _5885;
    wire _5886;
    wire _3277;
    wire _3278;
    wire [12:0] _3272;
    wire [11:0] _305;
    wire [12:0] _3271;
    wire [12:0] f_pkt_addr1;
    wire _3274;
    wire _3275;
    wire [11:0] _307;
    wire [11:0] _6076;
    wire [11:0] _6077;
    wire [11:0] _6074;
    wire _6072;
    wire [11:0] _6075;
    wire _3266;
    wire f_pkt_wr1;
    wire _6065;
    wire _6067;
    wire _6069;
    wire _308;
    reg f_pkt_wv1;
    wire _3242;
    wire _3268;
    wire _3237;
    wire f_pkt_push1;
    wire _3269;
    wire f_pkt_acc1;
    wire [11:0] _6078;
    wire [11:0] _6080;
    wire [11:0] _309;
    reg [11:0] _610;
    wire _3270;
    wire _3276;
    wire _3279;
    wire _5882;
    wire _5877;
    wire _3138;
    wire _6088;
    wire _6090;
    wire _310;
    reg _5871;
    wire _5867;
    wire _5868;
    wire _5872;
    wire _5873;
    wire _5878;
    wire _5883;
    wire f_pkt_tx_req1;
    wire _5904;
    wire _6114;
    wire [6:0] _536;
    wire _6094;
    wire [6:0] _312;
    wire _6092;
    wire _6095;
    wire [6:0] _6097;
    wire [6:0] _6098;
    wire [6:0] _313;
    reg [6:0] _538;
    wire [12:0] _3182;
    wire _3301;
    wire _3302;
    wire [12:0] _3296;
    wire [11:0] _315;
    wire [12:0] _3295;
    wire [12:0] f_pkt_addr0;
    wire _3298;
    wire _3299;
    wire [11:0] _317;
    wire [11:0] _6104;
    wire [11:0] _6101;
    wire _6099;
    wire [11:0] _6102;
    wire [11:0] _6105;
    wire [11:0] _6107;
    wire [11:0] _318;
    reg [11:0] _613;
    wire _3294;
    wire _3300;
    wire _3303;
    wire [1:0] _6110;
    wire [1:0] _6112;
    wire [1:0] _319;
    reg [1:0] _3264;
    wire _3290;
    wire _3260;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _3288;
    wire _3292;
    wire _3283;
    wire f_pkt_push0;
    wire _3293;
    wire f_pkt_acc0;
    wire _6116;
    wire _6118;
    wire _320;
    reg f_pkt_wv0;
    wire _5058;
    wire _5059;
    wire _5901;
    wire _5902;
    wire _5903;
    wire f_pkt_g1;
    wire _6119;
    wire _6121;
    wire _6123;
    wire _321;
    reg _5881;
    wire [7:0] _6127;
    wire [7:0] _322;
    reg [7:0] _6126;
    wire [7:0] _323;
    wire _4997;
    wire _4998;
    reg [8:0] _4999;
    wire _4991;
    wire _4992;
    reg [8:0] _4993;
    wire _4985;
    wire _4986;
    reg [8:0] _4987;
    wire _4979;
    wire _4980;
    reg [8:0] _4981;
    wire _4973;
    wire _4974;
    reg [8:0] _4975;
    wire _4967;
    wire _4968;
    reg [8:0] _4969;
    wire _4961;
    wire _4962;
    reg [8:0] _4963;
    wire _4955;
    wire _4956;
    reg [8:0] _4957;
    wire _4949;
    wire _4950;
    reg [8:0] _4951;
    wire _4943;
    wire _4944;
    reg [8:0] _4945;
    wire _4937;
    wire _4938;
    reg [8:0] _4939;
    wire _4931;
    wire _4932;
    reg [8:0] _4933;
    wire _4925;
    wire _4926;
    reg [8:0] _4927;
    wire _4919;
    wire _4920;
    reg [8:0] _4921;
    wire _4913;
    wire _4914;
    reg [8:0] _4915;
    wire _4907;
    wire _4908;
    reg [8:0] _4909;
    wire _4901;
    wire _4902;
    reg [8:0] _4903;
    wire _4895;
    wire _4896;
    reg [8:0] _4897;
    wire _4889;
    wire _4890;
    reg [8:0] _4891;
    wire _4883;
    wire _4884;
    reg [8:0] _4885;
    wire _4877;
    wire _4878;
    reg [8:0] _4879;
    wire _4871;
    wire _4872;
    reg [8:0] _4873;
    wire _4865;
    wire _4866;
    reg [8:0] _4867;
    wire _4859;
    wire _4860;
    reg [8:0] _4861;
    wire _4853;
    wire _4854;
    reg [8:0] _4855;
    wire _4847;
    wire _4848;
    reg [8:0] _4849;
    wire _4841;
    wire _4842;
    reg [8:0] _4843;
    wire _4835;
    wire _4836;
    reg [8:0] _4837;
    wire _4829;
    wire _4830;
    reg [8:0] _4831;
    wire _4823;
    wire _4824;
    reg [8:0] _4825;
    wire _4817;
    wire _4818;
    reg [8:0] _4819;
    wire [4:0] _6129;
    wire [4:0] _6130;
    wire [4:0] _324;
    reg [4:0] _4809;
    wire _4811;
    wire _4812;
    wire _6137;
    wire [7:0] _6138;
    wire [7:0] _6136;
    wire [7:0] _6139;
    wire [7:0] _325;
    reg [7:0] _6135;
    wire [7:0] _6214;
    wire [7:0] _6147;
    wire [7:0] _6145;
    wire [7:0] _6148;
    wire [7:0] _6149;
    wire [7:0] _326;
    reg [7:0] _6144;
    wire _5330;
    wire [7:0] _5332;
    wire _5328;
    wire [7:0] _5329;
    wire [7:0] _5333;
    wire [1:0] _5323;
    wire [7:0] _5325;
    wire [1:0] _5321;
    wire [7:0] _5322;
    wire [7:0] _5326;
    wire [2:0] _5316;
    wire [7:0] _5318;
    wire [2:0] _5314;
    wire [7:0] _5315;
    wire [7:0] _5319;
    wire [3:0] _5309;
    wire [7:0] _5311;
    wire [3:0] _5307;
    wire [7:0] _5308;
    wire [7:0] _5312;
    wire [4:0] _5302;
    wire [7:0] _5304;
    wire [4:0] _5300;
    wire [7:0] _5301;
    wire [7:0] _5305;
    wire [5:0] _5295;
    wire [7:0] _5297;
    wire [5:0] _5293;
    wire [7:0] _5294;
    wire [7:0] _5298;
    wire [6:0] _5288;
    wire [7:0] _5290;
    wire [6:0] _5286;
    wire [7:0] _5287;
    wire [7:0] _5291;
    wire _6153;
    wire _6155;
    wire _6151;
    wire _6157;
    wire _6158;
    wire _327;
    reg f_rx_msb;
    wire [7:0] _5284;
    wire [2:0] _5279;
    wire [2:0] _5280;
    reg [7:0] _5334;
    wire [3:0] _6176;
    wire [3:0] _6175;
    wire [7:0] _6177;
    wire [1:0] _6173;
    wire [5:0] _6172;
    wire [7:0] _6174;
    wire _6170;
    wire [6:0] _6169;
    wire [7:0] _6171;
    reg [7:0] _6178;
    wire [3:0] _6166;
    wire [3:0] _6165;
    wire [7:0] _6167;
    wire [5:0] _6163;
    wire [1:0] _6162;
    wire [7:0] _6164;
    wire [6:0] _6160;
    reg [7:0] _5750;
    wire [3:0] _5733;
    wire [7:0] _5734;
    wire [5:0] _5729;
    wire [7:0] _5730;
    wire [6:0] _5725;
    wire [7:0] _5726;
    wire _329;
    wire [1:0] _5720;
    wire [3:0] _5721;
    wire [7:0] _5722;
    wire [7:0] _5723;
    wire _5719;
    wire [7:0] _5727;
    wire _5718;
    wire [7:0] _5731;
    wire _5717;
    wire [7:0] _5735;
    wire [7:0] _5751;
    wire _6159;
    wire [7:0] _6161;
    reg [7:0] _6168;
    reg [7:0] _6179;
    wire [7:0] _6180;
    wire [7:0] _330;
    reg [7:0] f_rx_sr;
    wire [7:0] _5335;
    reg [7:0] f_eng_d;
    wire _6146;
    wire _6209;
    wire _6140;
    wire _6141;
    wire _6207;
    wire [3:0] _6196;
    wire [1:0] _5743;
    wire [4:0] _332;
    wire [2:0] _5740;
    wire [2:0] _5716;
    wire _5741;
    wire [1:0] _5744;
    wire [4:0] _5714;
    wire [4:0] _5713;
    wire [4:0] _5712;
    wire [4:0] _5711;
    wire [4:0] _5710;
    wire [4:0] _5709;
    wire [4:0] _5708;
    wire [39:0] _334;
    wire [4:0] _5707;
    reg [4:0] _5715;
    wire [1:0] _5736;
    wire _5738;
    wire _5739;
    wire [1:0] _5745;
    reg [4:0] _6193;
    wire [4:0] _6188;
    wire [4:0] _6194;
    wire _6195;
    wire [3:0] _6198;
    wire _6184;
    wire [3:0] _6186;
    wire _6182;
    wire [3:0] _6199;
    wire _6181;
    wire [3:0] _6200;
    wire [3:0] _6201;
    wire [3:0] _335;
    reg [3:0] f_rx_n;
    wire _2615;
    wire _2616;
    wire [2:0] _2606;
    wire [2:0] _2605;
    wire [2:0] _2604;
    wire [2:0] _2603;
    reg [2:0] f_w_rx_pin;
    wire _2608;
    wire _2602;
    wire f_partial;
    wire _2610;
    wire _2617;
    wire [1:0] _2595;
    wire [1:0] _2594;
    wire [1:0] _2593;
    wire [1:0] _2592;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2600;
    wire _2601;
    wire _2618;
    reg f_eng_push;
    wire _2627;
    wire _2624;
    wire _2625;
    wire _2623;
    wire _2626;
    wire _2628;
    wire _6210;
    wire _337;
    reg _6204;
    wire _338;
    wire _6205;
    wire _339;
    wire _6212;
    wire _340;
    reg f_eng_wait;
    wire [7:0] _6213;
    wire [7:0] _6215;
    wire [7:0] _6216;
    wire [7:0] _341;
    wire [7:0] _342;
    wire [8:0] _4798;
    wire [7:0] _344;
    wire _346;
    wire [8:0] _4797;
    wire [8:0] _4799;
    reg [8:0] _4813;
    wire [4:0] _6222;
    wire _6219;
    wire _3122;
    wire _3123;
    wire _3124;
    wire _3125;
    wire _3115;
    wire _3116;
    wire _3117;
    wire _3118;
    wire _3126;
    wire _3076;
    wire [1:0] _3070;
    wire [1:0] _3069;
    wire [1:0] _3071;
    wire [1:0] _3067;
    wire [1:0] _3066;
    wire [1:0] _3065;
    wire [1:0] _3064;
    reg [1:0] _3068;
    wire [1:0] f_a_tx_op;
    wire _3074;
    wire _3077;
    wire _6217;
    wire _6218;
    wire _347;
    wire _6220;
    wire [4:0] _6223;
    wire [4:0] _348;
    reg [4:0] _4796;
    reg [8:0] _5000;
    wire [7:0] _5001;
    wire _5082;
    wire _5083;
    wire [7:0] _5084;
    wire _349;
    wire _3099;
    wire _3097;
    wire _3098;
    wire _3100;
    wire [7:0] _5086;
    wire [6:0] _6230;
    wire [7:0] _6231;
    wire [6:0] _6228;
    wire [7:0] _6229;
    wire [7:0] _6232;
    wire [7:0] _6233;
    wire [7:0] _6234;
    wire [7:0] _6235;
    wire [7:0] _6236;
    wire [7:0] _6224;
    wire [7:0] _6225;
    wire [7:0] _6226;
    wire [7:0] _6227;
    wire [7:0] _6237;
    wire [7:0] _350;
    reg [7:0] g_byte;
    wire [7:0] _5087;
    wire _5088;
    wire [7:0] _5096;
    wire _352;
    wire [7:0] _5097;
    wire _5098;
    wire [2:0] _6245;
    wire [2:0] _6246;
    wire [2:0] _6247;
    wire [2:0] _6248;
    wire [2:0] _6249;
    wire [2:0] _6239;
    wire [2:0] _6240;
    wire [2:0] _6241;
    wire [2:0] _6242;
    wire [2:0] _6243;
    wire [2:0] _6250;
    wire [2:0] _6252;
    wire [2:0] _353;
    reg [2:0] g_bitpos;
    reg _5106;
    wire _355;
    wire [31:0] _357;
    wire [30:0] _6305;
    wire [31:0] _6307;
    wire _6298;
    wire _6299;
    wire [31:0] _6301;
    wire [30:0] _6295;
    wire [31:0] _6297;
    wire [31:0] _6302;
    wire [5:0] _359;
    wire [5:0] _6291;
    wire _6292;
    wire _6293;
    wire [9:0] _6286;
    wire _6288;
    wire _6289;
    wire _361;
    wire _6285;
    wire _6290;
    wire _6294;
    wire [31:0] _6303;
    wire [31:0] _6304;
    wire [5:0] _363;
    wire [5:0] _6262;
    wire [5:0] _6263;
    wire [5:0] _6264;
    wire [5:0] _6265;
    wire [5:0] _6256;
    wire [5:0] _6257;
    wire [5:0] _6258;
    wire [5:0] _6259;
    wire [5:0] _6260;
    wire [5:0] _6266;
    wire [5:0] _6267;
    wire [5:0] _6269;
    wire [5:0] _364;
    reg [5:0] g_left;
    wire _1369;
    wire _1370;
    wire _5580;
    wire _5579;
    wire _5581;
    wire _5582;
    wire [31:0] _6308;
    wire _1311;
    wire [31:0] _6309;
    wire [31:0] _6310;
    wire [31:0] _366;
    wire _6276;
    wire _6277;
    wire [31:0] _6279;
    wire [30:0] _6273;
    wire [31:0] _6275;
    wire [31:0] _6280;
    wire [30:0] _6270;
    wire [31:0] _6272;
    wire [31:0] _6281;
    wire [31:0] _6282;
    wire [31:0] _6283;
    wire [31:0] _6284;
    wire [31:0] _6311;
    wire [31:0] _6312;
    wire [31:0] _6314;
    wire [31:0] _367;
    reg [31:0] g_crc;
    wire _5077;
    wire _5078;
    wire _5107;
    wire _5108;
    wire _6315;
    wire _6316;
    wire _6318;
    wire _6320;
    wire _368;
    reg g_last;
    wire _1162;
    wire _1159;
    wire _1163;
    wire _6322;
    wire _6323;
    wire _6324;
    wire _6326;
    wire _369;
    reg g_prev;
    wire _1156;
    wire _6327;
    wire _6328;
    wire _370;
    reg _1152;
    wire _1148;
    wire _6330;
    wire _6332;
    wire _6334;
    wire _371;
    reg _1146;
    wire _1142;
    wire _1143;
    wire _1147;
    wire _1149;
    wire _1153;
    wire _1141;
    wire _1157;
    wire _1164;
    wire _1165;
    wire _1166;
    wire [15:0] _6345;
    wire [15:0] _6336;
    wire [15:0] _6337;
    wire [15:0] _6338;
    wire [15:0] _6339;
    wire [15:0] _6340;
    wire [15:0] _6346;
    wire [15:0] _6348;
    wire [15:0] _372;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1364;
    wire _1371;
    wire [2:0] _6365;
    wire [2:0] _6366;
    wire [2:0] _6384;
    wire [2:0] _6386;
    wire [2:0] _373;
    reg [2:0] g_run;
    wire _1138;
    wire [1:0] _375;
    wire _1133;
    wire _1134;
    wire _1139;
    wire _3091;
    wire _3092;
    wire _3095;
    wire _1105;
    wire _1104;
    wire _1103;
    wire _1102;
    wire _1101;
    wire _1100;
    wire _1099;
    wire _1098;
    wire [2:0] _377;
    reg f_samp1;
    wire _1095;
    wire _1096;
    reg _1092;
    wire _1093;
    wire _1085;
    wire _1084;
    wire _1083;
    wire _1082;
    wire _1081;
    wire _1080;
    wire _1079;
    wire _1078;
    wire [2:0] _379;
    reg _1086;
    reg _1089;
    wire _1094;
    wire _381;
    wire _1097;
    wire _1107;
    wire _1359;
    wire _1053;
    wire _1054;
    wire _1356;
    wire _1355;
    wire _1357;
    wire _1360;
    wire _1361;
    wire _1362;
    wire _1353;
    wire _1352;
    wire _1354;
    wire _1363;
    wire _3119;
    wire _3121;
    wire _6387;
    wire _6388;
    wire _6389;
    wire _6393;
    wire _6071;
    wire _6395;
    wire _6084;
    wire _6082;
    wire _6085;
    wire _6086;
    wire _6397;
    wire _382;
    reg _5876;
    wire _6399;
    wire _383;
    wire _1348;
    wire _385;
    wire _1349;
    wire _1350;
    wire _1351;
    wire _5136;
    wire _5135;
    wire _5137;
    wire _5138;
    wire _5140;
    wire [15:0] _6410;
    wire [15:0] _6412;
    wire [15:0] _386;
    reg [15:0] g_ph;
    wire _1049;
    wire _979;
    wire _978;
    wire _977;
    wire _976;
    wire _975;
    wire _974;
    wire _973;
    wire _972;
    reg _980;
    reg _983;
    wire _984;
    wire _1003;
    wire _1004;
    wire _1052;
    wire [17:0] _1043;
    wire _1041;
    wire _1042;
    wire [18:0] _1044;
    wire [17:0] _1039;
    wire [14:0] _1030;
    wire [15:0] _1031;
    reg [15:0] _1034;
    wire [18:0] _1036;
    wire _1037;
    wire _1038;
    wire [18:0] _1040;
    wire _1045;
    wire _6413;
    wire _6414;
    wire _6419;
    wire _6421;
    wire _387;
    reg g_hoff;
    wire _986;
    wire [16:0] _1002;
    wire [18:0] _1008;
    wire _1009;
    wire _1010;
    wire [18:0] _1012;
    wire [17:0] _967;
    wire [18:0] _960;
    wire [15:0] _389;
    wire [14:0] _956;
    wire [18:0] _958;
    wire [18:0] _961;
    reg [18:0] _964;
    wire _965;
    wire _966;
    wire [18:0] _968;
    wire _1013;
    wire _1027;
    wire _952;
    wire _953;
    wire _950;
    wire _954;
    wire _1028;
    wire _1046;
    wire _1048;
    wire _1074;
    wire _946;
    wire _947;
    wire _944;
    wire _948;
    wire _941;
    reg _938;
    wire _931;
    wire _930;
    wire _929;
    wire _928;
    wire _927;
    wire _926;
    wire _925;
    wire _924;
    wire [2:0] _391;
    reg _932;
    reg _935;
    wire _939;
    wire _940;
    wire _942;
    wire _949;
    wire _1077;
    wire _922;
    wire _923;
    wire _1108;
    wire [1:0] _393;
    wire _1116;
    wire _1117;
    wire _395;
    wire _1113;
    wire _397;
    wire _1110;
    wire _1111;
    wire _1112;
    wire _1114;
    wire _1118;
    wire _1119;
    wire _1124;
    wire [1:0] _6431;
    wire [1:0] _6483;
    wire _1346;
    wire [1:0] _6485;
    wire _6254;
    wire [1:0] _6492;
    wire _915;
    wire [1:0] _6499;
    wire _912;
    wire _913;
    wire [1:0] _6501;
    wire [1:0] _398;
    reg [1:0] g_mode;
    wire _920;
    wire _921;
    wire _1109;
    wire _1312;
    wire _1326;
    wire _1335;
    wire g_rx_push;
    reg g_push_r;
    wire _1389;
    wire _1392;
    wire _6131;
    wire _6132;
    wire _6503;
    wire _6506;
    wire _399;
    reg _1310;
    wire _1395;
    wire _1394;
    wire _1396;
    wire _1274;
    wire _1275;
    wire _1268;
    wire [2:0] _1262;
    wire _1257;
    wire g_tx_bit_0;
    wire _1258;
    wire _1259;
    wire _1260;
    wire [2:0] _1263;
    wire _1265;
    wire _1266;
    wire _1231;
    wire _1267;
    wire _1269;
    reg _1272;
    wire _1224;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1273;
    wire _1276;
    wire _5805;
    wire _401;
    wire _5806;
    wire _402;
    wire _4804;
    wire _4806;
    wire _6507;
    wire [5:0] _6513;
    reg [5:0] _6516;
    wire [5:0] _403;
    wire f_tx_empty;
    wire _3086;
    wire _3087;
    wire _3089;
    wire [7:0] _5004;
    wire [6:0] _6523;
    wire [7:0] _6524;
    wire [6:0] _6521;
    wire [7:0] _6522;
    wire [7:0] _6525;
    wire [7:0] _6526;
    wire [7:0] _6527;
    wire [7:0] _6528;
    wire [7:0] _6529;
    wire [7:0] _6517;
    wire [7:0] _6518;
    wire [7:0] _6519;
    wire [7:0] _6520;
    wire [7:0] _6530;
    wire [7:0] _404;
    reg [7:0] g_byte_0;
    wire _3083;
    wire _3080;
    wire _3081;
    wire _3084;
    wire [7:0] _5005;
    wire _5006;
    wire [7:0] _5014;
    wire _406;
    wire [7:0] _5015;
    wire _5016;
    wire [2:0] _6538;
    wire [5:0] _1215;
    wire _1216;
    wire _1217;
    wire [9:0] _1211;
    wire _1213;
    wire _1214;
    wire _1218;
    wire _1219;
    wire [2:0] _6539;
    wire [2:0] _6540;
    wire [2:0] _6541;
    wire [2:0] _6542;
    wire [2:0] _6532;
    wire [2:0] _6533;
    wire [2:0] _6534;
    wire [2:0] _6535;
    wire [2:0] _6536;
    wire [2:0] _6543;
    wire [2:0] _6545;
    wire [2:0] _407;
    reg [2:0] g_bitpos_0;
    reg _5024;
    wire _409;
    wire [31:0] _411;
    wire [30:0] _6598;
    wire [31:0] _6600;
    wire _6591;
    wire _6592;
    wire [31:0] _6594;
    wire [30:0] _6588;
    wire [31:0] _6590;
    wire [31:0] _6595;
    wire [5:0] _6584;
    wire _6585;
    wire _6586;
    wire [9:0] _6579;
    wire _6581;
    wire _6582;
    wire _6578;
    wire _6583;
    wire _6587;
    wire [31:0] _6596;
    wire [31:0] _6597;
    wire [5:0] _413;
    wire [5:0] _6555;
    wire [5:0] _6556;
    wire [5:0] _6557;
    wire [5:0] _6558;
    wire [5:0] _6549;
    wire [5:0] _6550;
    wire [5:0] _6551;
    wire [5:0] _6552;
    wire [5:0] _6553;
    wire [5:0] _6559;
    wire [5:0] _6560;
    wire [5:0] _6562;
    wire [5:0] _414;
    reg [5:0] g_left_0;
    wire _1253;
    wire _1254;
    wire _5651;
    wire _5650;
    wire _5652;
    wire _5653;
    wire [31:0] _6601;
    wire [31:0] _6602;
    wire [31:0] _6603;
    wire [31:0] _416;
    wire _6569;
    wire _6570;
    wire [31:0] _6572;
    wire [30:0] _6566;
    wire [31:0] _6568;
    wire [31:0] _6573;
    wire [30:0] _6563;
    wire [31:0] _6565;
    wire [31:0] _6574;
    wire [31:0] _6575;
    wire [31:0] _6576;
    wire [31:0] _6577;
    wire [31:0] _6604;
    wire [31:0] _6605;
    wire [31:0] _6607;
    wire [31:0] _417;
    reg [31:0] g_crc_0;
    wire _4787;
    wire _4788;
    wire [7:0] _6623;
    wire [7:0] _6624;
    wire [7:0] _418;
    reg [7:0] g_lim_0;
    wire [15:0] _1207;
    wire [15:0] _420;
    wire [14:0] _5631;
    wire [15:0] _5632;
    wire [15:0] _6625;
    wire [15:0] _6626;
    wire [15:0] _6627;
    wire [15:0] _6629;
    wire [15:0] _421;
    reg [15:0] g_sr_0;
    wire [3:0] _6615;
    wire [3:0] _423;
    wire _6616;
    wire [3:0] _6617;
    wire [7:0] _6619;
    wire [5:0] _425;
    wire [7:0] _6613;
    wire [7:0] _6620;
    wire [15:0] _6621;
    wire _6622;
    wire _6650;
    wire [5:0] _427;
    wire [5:0] _6636;
    wire _6637;
    wire [9:0] _6632;
    wire _6634;
    wire _429;
    wire _6630;
    wire _431;
    wire _6631;
    wire _6635;
    wire _6638;
    wire _6640;
    wire _6641;
    wire _6642;
    wire _6643;
    wire _6644;
    wire _6646;
    wire _6648;
    wire _432;
    reg g_len_cap_0;
    wire _6651;
    wire _6653;
    wire _433;
    reg g_len_known_0;
    wire [15:0] _1208;
    wire [15:0] _6681;
    wire _1196;
    wire _1210;
    wire [15:0] _6682;
    wire _1195;
    wire [15:0] _6683;
    wire _6656;
    wire _6654;
    wire _6655;
    wire _6657;
    wire _6659;
    wire _434;
    reg g_last_0;
    wire _899;
    wire _896;
    wire _900;
    wire _6661;
    wire _6662;
    wire _6663;
    wire _6665;
    wire _435;
    reg g_prev_0;
    wire _893;
    wire _6666;
    wire _6667;
    wire _436;
    reg _889;
    wire _885;
    wire _6669;
    wire _6671;
    wire _6673;
    wire _437;
    reg _883;
    wire _879;
    wire _880;
    wire _884;
    wire _886;
    wire _890;
    wire _878;
    wire _894;
    wire _901;
    wire _902;
    wire _903;
    wire [15:0] _6684;
    wire [15:0] _6675;
    wire [15:0] _6676;
    wire [15:0] _6677;
    wire [15:0] _6678;
    wire [15:0] _6679;
    wire [15:0] _6685;
    wire [15:0] _6687;
    wire [15:0] _438;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _5025;
    wire _5026;
    wire _6693;
    wire _6691;
    wire _6692;
    wire _6694;
    wire [2:0] _6698;
    wire _6689;
    wire [2:0] _6703;
    wire [2:0] _6704;
    wire [2:0] _6705;
    wire [2:0] _6723;
    wire [2:0] _6725;
    wire [2:0] _439;
    reg [2:0] g_run_0;
    wire _875;
    wire [1:0] _441;
    wire _870;
    wire _871;
    wire _876;
    wire _1248;
    wire _1255;
    wire _6739;
    wire _6740;
    wire _6732;
    wire _6729;
    wire _6726;
    wire _6727;
    wire _6730;
    wire _6731;
    wire _6733;
    wire _6741;
    wire _6743;
    wire _6745;
    wire _6747;
    wire _6749;
    wire _442;
    reg f_lane0_out;
    wire _859;
    wire _860;
    wire _853;
    wire _854;
    wire _850;
    wire _444;
    wire _847;
    wire _848;
    wire _849;
    wire _851;
    wire _855;
    wire _856;
    wire _861;
    wire _4382;
    wire _4383;
    wire _4384;
    wire _6752;
    wire _445;
    reg g_ck_slot_0;
    wire _4387;
    wire _447;
    wire _4385;
    wire _4386;
    wire _4388;
    wire _4390;
    wire _4394;
    wire _4395;
    wire f_strobe0;
    wire _6753;
    wire _448;
    wire [6:0] _6767;
    wire [7:0] _6768;
    wire _450;
    wire _452;
    wire _6762;
    wire _6763;
    wire _6764;
    wire _6758;
    wire _6759;
    wire _6760;
    wire _6765;
    wire _6755;
    wire _6756;
    wire _6766;
    wire _453;
    wire [7:0] _6770;
    wire [7:0] _454;
    reg [7:0] f_strobes;
    wire _835;
    wire [2:0] _456;
    reg f_samp0;
    wire _829;
    wire _830;
    reg _826;
    wire _827;
    wire _819;
    wire _818;
    wire _817;
    wire _816;
    wire _815;
    wire _814;
    wire _813;
    wire _812;
    wire [2:0] _458;
    reg _820;
    reg _823;
    wire _828;
    wire _460;
    wire _831;
    wire _844;
    wire _1243;
    wire _787;
    wire _788;
    wire _1240;
    wire _1239;
    wire _1241;
    wire _1244;
    wire _1245;
    wire _1246;
    wire _1237;
    wire _1236;
    wire _1238;
    wire _1247;
    wire _3112;
    wire _3114;
    wire _6771;
    wire _6772;
    wire _6773;
    wire _6777;
    wire _6779;
    wire _6781;
    wire _461;
    reg _5049;
    wire _6783;
    wire _462;
    wire _1232;
    wire _1233;
    wire _1234;
    wire _1235;
    wire _4732;
    wire _4731;
    wire _4733;
    wire _4734;
    wire _4736;
    wire [15:0] _6794;
    wire [15:0] _6796;
    wire [15:0] _463;
    reg [15:0] g_ph_0;
    wire _783;
    wire _713;
    wire _712;
    wire _711;
    wire _710;
    wire _709;
    wire _708;
    wire _707;
    wire [7:0] _465;
    reg [7:0] _705;
    wire _706;
    reg _714;
    reg _717;
    wire _718;
    wire _737;
    wire _738;
    wire _786;
    wire [17:0] _777;
    wire _775;
    wire _776;
    wire [18:0] _778;
    wire [17:0] _773;
    wire [14:0] _764;
    wire [15:0] _765;
    reg [15:0] _768;
    wire gnd;
    wire [18:0] _770;
    wire _771;
    wire _772;
    wire [18:0] _774;
    wire _779;
    wire _6797;
    wire _6798;
    wire _6803;
    wire _6805;
    wire _466;
    reg g_hoff_0;
    wire _720;
    wire [16:0] _736;
    wire [18:0] _742;
    wire _743;
    wire _744;
    wire [18:0] _746;
    wire [17:0] _698;
    wire [18:0] _691;
    wire [15:0] _468;
    wire [14:0] _687;
    wire [18:0] _689;
    wire [18:0] _692;
    reg [18:0] _695;
    wire _696;
    wire _697;
    wire [18:0] _699;
    wire _747;
    wire _761;
    wire _683;
    wire _684;
    wire _681;
    wire _685;
    wire _762;
    wire _780;
    wire _782;
    wire _808;
    wire [1:0] _470;
    wire _677;
    wire _678;
    wire _679;
    wire _672;
    reg _669;
    wire _662;
    wire _661;
    wire _660;
    wire _659;
    wire _658;
    wire _657;
    wire _656;
    wire _655;
    wire [2:0] _472;
    reg _663;
    reg _666;
    wire _670;
    wire _671;
    wire _673;
    wire _680;
    wire _811;
    wire _474;
    wire _653;
    wire _476;
    wire _654;
    wire _845;
    wire _651;
    wire _652;
    wire _846;
    wire [1:0] _6867;
    wire _1230;
    wire [1:0] _6869;
    wire _6547;
    wire [1:0] _6876;
    wire _646;
    wire [1:0] _6883;
    wire _643;
    wire _644;
    wire [1:0] _6885;
    wire [1:0] _477;
    reg [1:0] g_mode_0;
    wire _675;
    wire _3139;
    wire _5036;
    wire _6891;
    wire _5032;
    wire [2:0] _4323;
    wire [2:0] _4322;
    wire [2:0] _4321;
    wire [2:0] _4320;
    reg [2:0] f_w_tx_pin;
    wire _4316;
    wire _4315;
    wire _4314;
    wire _4313;
    reg _4317;
    wire _6886;
    wire _6887;
    wire [2:0] _6889;
    wire [2:0] f_lane_cmd;
    wire _5030;
    wire _5033;
    wire _5034;
    wire _6893;
    wire _479;
    reg _5044;
    wire _481;
    wire _5040;
    wire _483;
    wire _5041;
    wire _5045;
    wire _5046;
    wire _5051;
    wire _5056;
    wire f_pkt_tx_req0;
    wire _5060;
    wire f_pkt_g0;
    wire _6894;
    wire _6896;
    wire _6898;
    wire _485;
    wire f_spec_we;
    wire _6900;
    wire _486;
    reg _3245;
    wire _5038;
    wire _3257;
    wire _488;
    wire _3256;
    wire f_store_we;
    wire [2:0] _6904;
    wire [2:0] _6905;
    wire [2:0] _6907;
    wire [2:0] _6908;
    wire [2:0] _489;
    reg [2:0] f_pf_n;
    wire _3251;
    wire _3252;
    wire _3247;
    wire _3253;
    wire f_fetch_rd;
    wire _3255;
    wire _3259;
    wire _5037;
    wire _5039;
    wire _5866;
    wire _5889;
    wire _5894;
    wire _5895;
    wire _5896;
    wire _5897;
    wire _5900;
    wire _6902;
    wire _6910;
    wire _6911;
    wire _490;
    reg f_pf_infl;
    wire _6915;
    wire [127:0] _6916;
    wire [127:0] _491;
    reg [127:0] f_shadow0;
    wire [63:0] _1566;
    wire [2:0] _4557;
    wire [2:0] _4556;
    wire [2:0] _4558;
    wire [2:0] _4554;
    wire [2:0] _4553;
    wire [2:0] _4552;
    wire [2:0] _4551;
    reg [2:0] _4555;
    wire [2:0] f_a_rst;
    wire _6917;
    wire _6918;
    wire [15:0] _6934;
    wire [15:0] _6936;
    wire [15:0] _492;
    reg [15:0] _1518;
    wire [1:0] _2097;
    reg [15:0] _2098;
    wire _2100;
    wire _2191;
    wire [1:0] _1501;
    wire [3:0] _1502;
    wire [7:0] _1503;
    wire [111:0] _2065;
    wire [7:0] f_chgmask3;
    wire [111:0] _2059;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6942;
    wire [7:0] _6943;
    wire [7:0] _6944;
    wire [7:0] f_watch;
    wire [7:0] _6939;
    wire [7:0] _6940;
    wire [7:0] _6945;
    wire _494;
    wire _6937;
    wire [7:0] _6946;
    reg [7:0] _6949;
    wire [7:0] f_kept;
    wire [7:0] _1504;
    reg [7:0] _570;
    wire [7:0] f_chg_now;
    wire _6951;
    wire [7:0] _6953;
    wire _6950;
    wire [7:0] _6954;
    wire [7:0] _6956;
    wire [7:0] _496;
    reg [7:0] f_changed;
    wire [7:0] _1500;
    wire [7:0] f_changed_all;
    wire [7:0] _2091;
    wire _2093;
    wire _2094;
    wire [7:0] f_chgmask1;
    wire _2090;
    wire _2095;
    wire [7:0] _2084;
    wire [7:0] _2082;
    wire [7:0] _498;
    reg [7:0] _564;
    reg [7:0] f_pins_s;
    wire [7:0] _2083;
    wire [7:0] _2085;
    wire _2087;
    wire [111:0] _2053;
    wire f_valid1;
    wire _2088;
    wire _2096;
    wire _2192;
    wire _2202;
    wire _2241;
    wire _2242;
    wire _2246;
    wire f_fire1;
    wire [1:0] _2589;
    wire [1:0] f_winner;
    reg [5:0] _6966;
    wire _6967;
    wire _6968;
    wire [5:0] _6969;
    wire [5:0] _500;
    wire [5:0] _6960;
    wire [5:0] _501;
    reg [5:0] _6959;
    wire [1:0] f_policy;
    wire _6963;
    wire [5:0] _6964;
    wire [5:0] _6965;
    wire [5:0] _6970;
    wire _6961;
    wire [5:0] _6971;
    wire [5:0] _6972;
    wire [5:0] _502;
    reg [5:0] _1454;
    wire [5:0] _4678;
    wire _4679;
    wire _4680;
    wire _4681;
    wire _4686;
    wire _4691;
    wire _4696;
    wire _4677;
    wire _4697;
    wire _4724;
    wire _6974;
    wire _4674;
    wire _4675;
    wire _4673;
    wire _4676;
    wire _6976;
    wire _503;
    reg f_pf_on;
    wire vdd;
    wire _505;
    wire _507;
    wire _6977;
    wire _6978;
    wire _508;
    reg _1442;
    wire _510;
    wire _1443;
    wire _1438;
    wire _1439;
    wire _1444;
    wire _1448;
    wire _1456;
    wire _1468;
    wire _1435;
    wire _1436;
    wire f_entry_now;
    wire f_act_en;
    wire _6980;
    wire [15:0] _6996;
    wire [15:0] _6998;
    wire [15:0] _511;
    reg [15:0] f_clk0;
    wire [1:0] _2859;
    reg [15:0] _2860;
    wire [15:0] _2858;
    wire _2861;
    wire [63:0] _1559;
    wire _2856;
    wire _2854;
    wire _2855;
    wire _2857;
    wire _2862;
    wire _2867;
    wire _2875;
    wire f_viol_now;
    wire [2:0] _7004;
    wire [2:0] _7007;
    wire _7000;
    wire [2:0] _7008;
    wire _6999;
    wire [2:0] _7013;
    wire [2:0] _7015;
    wire [2:0] _512;
    reg [2:0] f_beat_r;
    wire _1527;
    wire f_in_fetch;
    wire _1528;
    wire [127:0] _7020;
    wire _7016;
    wire [127:0] _7021;
    wire [127:0] _513;
    reg [127:0] _1474;
    wire [511:0] f_rec;
    wire [111:0] _1485;
    wire f_valid0;
    wire _1493;
    wire _1511;
    wire _1897;
    wire _1991;
    wire _2038;
    wire f_in_eval;
    wire _2039;
    wire _2048;
    wire f_fire0;
    wire _2248;
    wire _2415;
    wire _2583;
    wire [1:0] _7040;
    wire _7025;
    wire [1:0] _7027;
    wire _7023;
    wire [1:0] _7041;
    wire _7022;
    wire [1:0] _7044;
    wire _515;
    wire [1:0] _7046;
    wire [1:0] _7048;
    wire [1:0] _516;
    reg [1:0] _552;
    wire _554;
    wire _518;
    wire _4404;
    wire _4406;
    wire _7050;
    wire _7060;
    wire _519;
    reg f_sweeping;
    wire _7073;
    wire _520;
    reg f_image_valid;
    wire _522;
    wire _533;
    wire _543;
    wire _546;
    wire [7:0] _7108;
    wire [7:0] _523;
    reg [7:0] f_pout;
    wire _2696;
    wire [23:0] _525;
    wire [2:0] _2692;
    reg _2703;
    wire [7:0] _527;
    wire _2691;
    wire _2713;
    wire [7:0] _2798;
    wire [7:0] _7110;
    assign _592 = 1'b0;
    assign _594 = 1'b1;
    assign _595 = tr_full ? _594 : _593;
    assign _596 = _590 ? _595 : _593;
    assign _598 = _546 ? _592 : _596;
    assign _1 = _598;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _593 <= _592;
        else
            _593 <= _1;
    end
    assign _614 = { _610,
                    _613 };
    assign _619 = 8'b00000000;
    assign _641 = _617 ? _640 : _620;
    assign _9 = _641;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _620 <= _619;
        else
            _620 <= _9;
    end
    assign _863 = 3'b000;
    assign _904 = 3'b001;
    assign _905 = _903 ? _904 : _868;
    assign _866 = 3'b100;
    assign _865 = 3'b010;
    assign _867 = f_lane0_out ? _866 : _865;
    assign _868 = _861 ? _867 : _864;
    assign _906 = _846 ? _905 : _868;
    assign _908 = _646 ? _863 : _906;
    assign _910 = _644 ? _863 : _908;
    assign _12 = _910;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _864 <= _863;
        else
            _864 <= _12;
    end
    assign _1193 = { _683,
                     _1186,
                     _1189,
                     _1192,
                     gnd,
                     _864 };
    assign _1168 = _1166 ? _904 : _1131;
    assign _1130 = f_lane1_out ? _866 : _865;
    assign _1131 = _1124 ? _1130 : _1127;
    assign _1169 = _1109 ? _1168 : _1131;
    assign _1171 = _915 ? _863 : _1169;
    assign _1173 = _913 ? _863 : _1171;
    assign _13 = _1173;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1127 <= _863;
        else
            _1127 <= _13;
    end
    assign _1183 = { _952,
                     _1176,
                     _1179,
                     _1182,
                     gnd,
                     _1127 };
    assign _1194 = { _1183,
                     _1193 };
    assign _1303 = 8'b00000001;
    assign _1304 = _1298 + _1303;
    assign _1299 = 8'b11111111;
    assign _1300 = _1298 == _1299;
    assign _1301 = ~ _1300;
    assign _1292 = ~ g_rx_push_0;
    assign _1289 = _1263 == _863;
    assign _1290 = ~ _1289;
    assign _1286 = _651 | _683;
    assign _1283 = ~ _1230;
    assign _1284 = _644 & _1283;
    assign _1285 = _1284 & _481;
    assign _1287 = _1285 & _1286;
    assign _1291 = _1287 & _1290;
    assign _1293 = _1291 & _1292;
    assign _1282 = _1276 & _1281;
    assign _1294 = _1282 | _1293;
    assign _1295 = _1294 | _50;
    assign _1302 = _1295 & _1301;
    assign _1305 = _1302 ? _1304 : _1298;
    assign _1307 = _20 ? _619 : _1305;
    assign _15 = _1307;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1298 <= _619;
        else
            _1298 <= _15;
    end
    assign _1422 = _1416 + _1303;
    assign _1418 = _1416 == _1299;
    assign _1419 = ~ _1418;
    assign _1410 = ~ g_rx_push;
    assign _1407 = _1379 == _863;
    assign _1408 = ~ _1407;
    assign _1404 = _920 | _952;
    assign _1401 = ~ _1346;
    assign _1402 = _913 & _1401;
    assign _1403 = _1402 & _452;
    assign _1405 = _1403 & _1404;
    assign _1409 = _1405 & _1408;
    assign _1411 = _1409 & _1410;
    assign _1281 = _401 ? _1280 : _1278;
    assign _1399 = _1396 & _1281;
    assign _1400 = _1398 | _1399;
    assign _1412 = _1400 | _1411;
    assign _1413 = _1412 | _49;
    assign _1420 = _1413 & _1419;
    assign _1423 = _1420 ? _1422 : _1416;
    assign _1425 = _20 ? _619 : _1423;
    assign _16 = _1425;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1416 <= _619;
        else
            _1416 <= _16;
    end
    assign _2641 = _2635 + _1303;
    assign _2637 = _2635 == _1299;
    assign _2638 = ~ _2637;
    assign _2631 = _2628 & _1278;
    assign _2632 = _2630 | _2631;
    assign _2639 = _2632 & _2638;
    assign _2642 = _2639 ? _2641 : _2635;
    assign _2644 = _20 ? _619 : _2642;
    assign _17 = _2644;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2635 <= _619;
        else
            _2635 <= _17;
    end
    assign _2656 = _2650 + _1303;
    assign _2652 = _2650 == _1299;
    assign _2653 = ~ _2652;
    assign _2654 = _2647 & _2653;
    assign _2657 = _2654 ? _2656 : _2650;
    assign _2659 = _20 ? _619 : _2657;
    assign _18 = _2659;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2650 <= _619;
        else
            _2650 <= _18;
    end
    assign _2686 = _2680 + _1303;
    assign _2682 = _2680 == _1299;
    assign _2683 = ~ _2682;
    assign _2677 = _2673 | _2676;
    assign _2684 = _2677 & _2683;
    assign _2687 = _2684 ? _2686 : _2680;
    assign _20 = host_drop_clear;
    assign _2689 = _20 ? _619 : _2687;
    assign _21 = _2689;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2680 <= _619;
        else
            _2680 <= _21;
    end
    assign _2690 = { _2680,
                     _2650,
                     _2635,
                     _1416,
                     _1298 };
    assign _2800 = 4'b0000;
    assign _2840 = f_poe == _619;
    assign _2841 = ~ _2840;
    assign _2837 = 2'b01;
    assign _2838 = _1994 == _2837;
    assign _2842 = _2838 & _2841;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2832 <= _619;
        else
            _2832 <= _140;
    end
    assign _2823 = _140 & _23;
    assign _2824 = ~ _2823;
    assign _2825 = f_poe & _2824;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2828 <= _619;
        else
            _2828 <= _2825;
    end
    assign _2815 = ~ _140;
    assign _23 = _2798;
    assign _2816 = _23 & _2815;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2819 <= _619;
        else
            _2819 <= _2816;
    end
    assign _2829 = _2819 & _2828;
    assign _2833 = _2829 & _2832;
    assign _2835 = _2833 == _619;
    assign _2836 = ~ _2835;
    assign _2812 = _866 < f_beat_r;
    assign _2813 = f_in_fetch & _2812;
    assign _2809 = 2'b11;
    assign _2810 = _552 == _2809;
    assign _2814 = _2810 | _2813;
    assign _2806 = f_rx_used < f_rx_rc;
    assign _2804 = 6'b100000;
    assign _2805 = _2804 < f_rx_used;
    assign _2807 = _2805 | _2806;
    assign _2803 = _2804 < _403;
    assign _2808 = _2803 | _2807;
    assign f_trip_now = { _2808,
                          _2814,
                          _2836,
                          _2842 };
    assign _2844 = trip_r | f_trip_now;
    assign _2846 = _42 ? _2800 : _2844;
    assign _24 = _2846;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            trip_r <= _2800;
        else
            trip_r <= _24;
    end
    assign _2882 = 32'b00000000000000000000000000000000;
    assign _3058 = 32'b00000000010000000000000000000111;
    assign _3056 = _3052[31:31];
    assign _3059 = _3056 ? _3058 : _2882;
    assign _3048 = _3044[31:31];
    assign _3051 = _3048 ? _3058 : _2882;
    assign _3040 = _3036[31:31];
    assign _3043 = _3040 ? _3058 : _2882;
    assign _3032 = _3028[31:31];
    assign _3035 = _3032 ? _3058 : _2882;
    assign _3024 = _3020[31:31];
    assign _3027 = _3024 ? _3058 : _2882;
    assign _3016 = _3012[31:31];
    assign _3019 = _3016 ? _3058 : _2882;
    assign _3008 = _3004[31:31];
    assign _3011 = _3008 ? _3058 : _2882;
    assign _3000 = _2996[31:31];
    assign _3003 = _3000 ? _3058 : _2882;
    assign _2992 = _2988[31:31];
    assign _2995 = _2992 ? _3058 : _2882;
    assign _2984 = _2980[31:31];
    assign _2987 = _2984 ? _3058 : _2882;
    assign _2976 = _2972[31:31];
    assign _2979 = _2976 ? _3058 : _2882;
    assign _2968 = _2964[31:31];
    assign _2971 = _2968 ? _3058 : _2882;
    assign _2960 = _2956[31:31];
    assign _2963 = _2960 ? _3058 : _2882;
    assign _2952 = _2948[31:31];
    assign _2955 = _2952 ? _3058 : _2882;
    assign _2944 = _2940[31:31];
    assign _2947 = _2944 ? _3058 : _2882;
    assign _2936 = _2932[31:31];
    assign _2939 = _2936 ? _3058 : _2882;
    assign _2928 = _2924[31:31];
    assign _2931 = _2928 ? _3058 : _2882;
    assign _2920 = _2916[31:31];
    assign _2923 = _2920 ? _3058 : _2882;
    assign _2912 = _2908[31:31];
    assign _2915 = _2912 ? _3058 : _2882;
    assign _2904 = _2900[31:31];
    assign _2907 = _2904 ? _3058 : _2882;
    assign _2898 = 12'b000000000000;
    assign _2896 = _115[7:0];
    assign _2895 = _115[15:10];
    assign _2893 = { _2853,
                     _2853 };
    assign _2894 = _2892 & _2893;
    assign _2897 = { _2853,
                     _2879,
                     _2889,
                     _2894,
                     _2895,
                     _2896 };
    assign _2899 = { _2897,
                     _2898 };
    assign _2900 = _2883 ^ _2899;
    assign _2901 = _2900[30:0];
    assign _2903 = { _2901,
                     _592 };
    assign _2908 = _2903 ^ _2907;
    assign _2909 = _2908[30:0];
    assign _2911 = { _2909,
                     _592 };
    assign _2916 = _2911 ^ _2915;
    assign _2917 = _2916[30:0];
    assign _2919 = { _2917,
                     _592 };
    assign _2924 = _2919 ^ _2923;
    assign _2925 = _2924[30:0];
    assign _2927 = { _2925,
                     _592 };
    assign _2932 = _2927 ^ _2931;
    assign _2933 = _2932[30:0];
    assign _2935 = { _2933,
                     _592 };
    assign _2940 = _2935 ^ _2939;
    assign _2941 = _2940[30:0];
    assign _2943 = { _2941,
                     _592 };
    assign _2948 = _2943 ^ _2947;
    assign _2949 = _2948[30:0];
    assign _2951 = { _2949,
                     _592 };
    assign _2956 = _2951 ^ _2955;
    assign _2957 = _2956[30:0];
    assign _2959 = { _2957,
                     _592 };
    assign _2964 = _2959 ^ _2963;
    assign _2965 = _2964[30:0];
    assign _2967 = { _2965,
                     _592 };
    assign _2972 = _2967 ^ _2971;
    assign _2973 = _2972[30:0];
    assign _2975 = { _2973,
                     _592 };
    assign _2980 = _2975 ^ _2979;
    assign _2981 = _2980[30:0];
    assign _2983 = { _2981,
                     _592 };
    assign _2988 = _2983 ^ _2987;
    assign _2989 = _2988[30:0];
    assign _2991 = { _2989,
                     _592 };
    assign _2996 = _2991 ^ _2995;
    assign _2997 = _2996[30:0];
    assign _2999 = { _2997,
                     _592 };
    assign _3004 = _2999 ^ _3003;
    assign _3005 = _3004[30:0];
    assign _3007 = { _3005,
                     _592 };
    assign _3012 = _3007 ^ _3011;
    assign _3013 = _3012[30:0];
    assign _3015 = { _3013,
                     _592 };
    assign _3020 = _3015 ^ _3019;
    assign _3021 = _3020[30:0];
    assign _3023 = { _3021,
                     _592 };
    assign _3028 = _3023 ^ _3027;
    assign _3029 = _3028[30:0];
    assign _3031 = { _3029,
                     _592 };
    assign _3036 = _3031 ^ _3035;
    assign _3037 = _3036[30:0];
    assign _3039 = { _3037,
                     _592 };
    assign _3044 = _3039 ^ _3043;
    assign _3045 = _3044[30:0];
    assign _3047 = { _3045,
                     _592 };
    assign _3052 = _3047 ^ _3051;
    assign _3053 = _3052[30:0];
    assign _3055 = { _3053,
                     _592 };
    assign _3060 = _3055 ^ _3059;
    assign _2880 = _2853 | _2879;
    assign _3061 = _2880 ? _3060 : _2883;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2849 <= _592;
        else
            _2849 <= _546;
    end
    assign _2850 = _546 | _2849;
    assign _3063 = _2850 ? _2882 : _3061;
    assign _26 = _3063;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2883 <= _2882;
        else
            _2883 <= _26;
    end
    assign _3096 = _1363 & _3095;
    assign _3101 = _3096 & _3100;
    assign _3085 = _1247 & _3084;
    assign _3090 = _3085 & _3089;
    assign _3102 = _3090 | _3101;
    assign _3078 = f_act_en & _3077;
    assign _3079 = _3078 & f_tx_empty;
    assign _3103 = _3079 | _3102;
    assign _3108 = _3103 ? _594 : _3106;
    assign _3110 = _42 ? _592 : _3108;
    assign _28 = _3110;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3106 <= _592;
        else
            _3106 <= _28;
    end
    assign _3111 = f_act_en & _3077;
    assign _3127 = _3111 & _3126;
    assign _3132 = _3127 ? _594 : _3130;
    assign _3134 = _42 ? _592 : _3132;
    assign _30 = _3134;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3130 <= _592;
        else
            _3130 <= _30;
    end
    assign _3140 = { _3138,
                     _3139 };
    assign _3215 = _3211 ? _3203 : _3214;
    assign _3217 = _42 ? _863 : _3215;
    assign _35 = _3217;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3214 <= _863;
        else
            _3214 <= _35;
    end
    assign _3210 = ~ _3209;
    assign _3200 = _3143 ? _904 : _865;
    assign _3196 = 3'b011;
    assign _3197 = _3165 ? _3196 : _866;
    assign _3201 = _3160 ? _3200 : _3197;
    assign _3192 = 3'b101;
    assign _3191 = 3'b110;
    assign _3193 = _3177 ? _3192 : _3191;
    assign _3190 = 3'b111;
    assign _3194 = _3179 ? _3193 : _3190;
    assign _3202 = _3173 ? _3201 : _3194;
    assign _3178 = _203 & _401;
    assign _3174 = _488 | _67;
    assign _3175 = _3174 | _40;
    assign _3176 = _3175 | _301;
    assign _3177 = f_sweeping & _3176;
    assign _3179 = _3177 | _3178;
    assign _3187 = _3179 | _3186;
    assign _3167 = _154 & _152;
    assign _3168 = ~ _3167;
    assign _3166 = f_image_valid & _542;
    assign _3169 = _3166 & _3168;
    assign _3170 = ~ _3169;
    assign _3171 = _522 & _3170;
    assign _3163 = _38[1:1];
    assign _3164 = _3163 & _3138;
    assign _38 = host_lane_we;
    assign _3161 = _38[0:0];
    assign _3162 = _3161 & _3139;
    assign _3165 = _3162 | _3164;
    assign _3172 = _3165 | _3171;
    assign _3154 = _67 | _40;
    assign _3158 = _3154 & f_tw_v;
    assign _3151 = _2665 | _3150;
    assign _3147 = _67 & _554;
    assign _3152 = _3147 & _3151;
    assign _3145 = ~ _554;
    assign _40 = host_cov_re;
    assign _3144 = _67 | _40;
    assign _3146 = _3144 & _3145;
    assign _3153 = _3146 | _3152;
    assign _3159 = _3153 | _3158;
    assign _3142 = ~ _554;
    assign _3141 = _488 | _485;
    assign _3143 = _3141 & _3142;
    assign _3160 = _3143 | _3159;
    assign _3173 = _3160 | _3172;
    assign _3188 = _3173 | _3187;
    assign _3203 = _3188 ? _3202 : _863;
    assign _3205 = _3203 == _863;
    assign _3206 = ~ _3205;
    assign _3211 = _3206 & _3210;
    assign _3219 = _3211 ? _594 : _3209;
    assign _42 = host_err_clear;
    assign _3221 = _42 ? _592 : _3219;
    assign _43 = _3221;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3209 <= _592;
        else
            _3209 <= _43;
    end
    assign _2675 = ~ _85;
    assign _2674 = _576 & tr_full;
    assign _2676 = _2674 & _2675;
    assign _2671 = _2667 == _2670;
    assign _2672 = ~ _2671;
    assign _2666 = _2662 & _2665;
    assign _2673 = _2666 & _2672;
    assign _3222 = _2673 | _2676;
    assign _3227 = _3222 ? _594 : _3225;
    assign _3229 = _546 ? _592 : _3227;
    assign _45 = _3229;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3225 <= _592;
        else
            _3225 <= _45;
    end
    assign _2647 = _338 & _2646;
    assign _3234 = _2647 ? _594 : _3232;
    assign _3236 = _546 ? _592 : _3234;
    assign _47 = _3236;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3232 <= _592;
        else
            _3232 <= _47;
    end
    assign _3281 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3281;
    assign _49 = f_pkt_drop1;
    assign _3305 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3305;
    assign _50 = f_pkt_drop0;
    assign _3312 = _50 | _49;
    assign _3310 = _402 & _1280;
    assign _2629 = ~ _2628;
    assign _2622 = f_eng_wait & f_eng_push;
    assign _2630 = _2622 & _2629;
    assign _1397 = ~ _1396;
    assign _1393 = _1310 & _1392;
    assign _1398 = _1393 & _1397;
    assign _3307 = _1398 | _2630;
    assign _51 = _3307;
    assign _3308 = f_rx_push & _1278;
    assign _3309 = _3308 | _51;
    assign _3311 = _3309 | _3310;
    assign _3313 = _3311 | _3312;
    assign _3318 = _3313 ? _594 : _3316;
    assign _3320 = _546 ? _592 : _3318;
    assign _52 = _3320;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3316 <= _592;
        else
            _3316 <= _52;
    end
    assign _3325 = _1566[61:61];
    assign _3324 = _1559[61:61];
    assign _3326 = _1456 ? _3325 : _3324;
    assign _3327 = f_entry_now & _3326;
    assign _3332 = _3327 ? _594 : _3330;
    assign _56 = host_irq_ack;
    assign _3334 = _56 ? _592 : _3332;
    assign _3336 = _546 ? _592 : _3334;
    assign _57 = _3336;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3330 <= _592;
        else
            _3330 <= _57;
    end
    assign _3342 = f_policy == _2809;
    assign _3344 = _3342 ? _594 : _3323;
    assign _3340 = f_policy == _2888;
    assign _3346 = _3340 ? _594 : _3344;
    assign _3347 = f_viol_now ? _3346 : _3323;
    assign _3348 = _2583 ? _3323 : _3347;
    assign _3338 = _552 == _3458;
    assign _3349 = _3338 ? _3348 : _3323;
    assign _3351 = _546 ? _592 : _3349;
    assign _58 = _3351;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3323 <= _592;
        else
            _3323 <= _58;
    end
    assign _3366 = ~ _3365;
    assign _60 = host_tx_wm;
    assign _3359 = { gnd,
                     _60 };
    assign _3360 = _3359 < _403;
    assign _3361 = ~ _3360;
    assign _62 = host_tx_wm_en;
    assign _3362 = _62 & _3361;
    assign _3354 = 5'b00001;
    assign _3352 = 5'b00000;
    assign _64 = host_rx_wm;
    assign _3353 = _64 == _3352;
    assign _3355 = _3353 ? _3354 : _64;
    assign _3356 = { gnd,
                     _3355 };
    assign _3357 = f_rx_rc < _3356;
    assign _3358 = ~ _3357;
    assign _3363 = _3358 | _3362;
    assign _3367 = _3363 | _3366;
    assign _3368 = _3367 | _3323;
    assign _3369 = _3368 | _3330;
    assign _3510 = ~ f_tw_v;
    assign _3508 = ~ f_host_cov_we;
    assign _3507 = ~ _3150;
    assign _3509 = _3507 & _3508;
    assign _3511 = _3509 & _3510;
    assign _3499 = ~ f_sweeping;
    assign _3497 = ~ f_tw_v;
    assign _3495 = ~ _2665;
    assign _3493 = ~ _3150;
    assign _67 = host_cov_we;
    assign _3492 = _67 & _554;
    assign _3494 = _3492 & _3493;
    assign _3496 = _3494 & _3495;
    assign _3498 = _3496 & _3497;
    assign f_host_cov_we = _3498 & _3499;
    assign _3501 = _3150 | f_host_cov_we;
    assign _3502 = _3501 | f_tw_v;
    assign _3371 = 24'b000000000000000000000000;
    assign _3374 = f_tr_first ? _3371 : f_tr_gap;
    assign _3375 = _590 ? _3374 : _3372;
    assign _68 = _3375;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3372 <= _3371;
        else
            _3372 <= _68;
    end
    assign _3490 = { _3372,
                     _570 };
    assign _3484 = _94[11:0];
    assign _3481 = _3474 < _3471;
    assign _3482 = _3456 & _3481;
    assign _3483 = _3482 ? _3471 : _3474;
    assign _3485 = _3483 < _3484;
    assign _3486 = _3485 ? _3484 : _3483;
    assign _3487 = _3467 ? _3483 : _3486;
    assign _3408 = 12'b111111111111;
    assign _3405 = _3403[11:0];
    assign _3402 = 13'b0000000000000;
    assign _3399 = 10'b0000000000;
    assign _3400 = { _3399,
                     _3396 };
    assign _3401 = _3392 - _3400;
    always @* begin
        case (f_winner)
        0:
            _3376 = f_adjage0;
        1:
            _3376 = f_adjage1;
        2:
            _3376 = f_adjage2;
        default:
            _3376 = f_adjage3;
        endcase
    end
    assign _69 = _3376;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3396 <= _863;
        else
            _3396 <= _69;
    end
    assign _3397 = { _3399,
                     _3396 };
    assign _3382 = 13'b1111111111111;
    assign _3381 = _3379[12:0];
    assign _3377 = 16'b0001111111111111;
    assign _3380 = _3377 < _3379;
    assign _3383 = _3380 ? _3382 : _3381;
    assign _70 = _3383;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3392 <= _3402;
        else
            _3392 <= _70;
    end
    assign _3398 = _3392 < _3397;
    assign _3403 = _3398 ? _3402 : _3401;
    assign _3389 = 13'b0111111111111;
    assign _3404 = _3389 < _3403;
    assign _3407 = _3404 ? _3408 : _3405;
    assign _3384 = 16'b1111111111111111;
    assign _3385 = _3379 == _3384;
    assign _71 = _3385;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3388 <= _592;
        else
            _3388 <= _71;
    end
    assign _3409 = _3388 ? _3408 : _3407;
    assign _72 = _3409;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3474 <= _2898;
        else
            _3474 <= _72;
    end
    assign _3412 = _3379[11:0];
    always @* begin
        case (f_winner)
        0:
            _3378 = _1512;
        1:
            _3378 = _2097;
        2:
            _3378 = _2264;
        default:
            _3378 = _2431;
        endcase
    end
    always @* begin
        case (_3378)
        0:
            _3379 = f_clk0;
        1:
            _3379 = _1518;
        2:
            _3379 = _1521;
        default:
            _3379 = _1521;
        endcase
    end
    assign _3410 = 16'b0000111111111111;
    assign _3411 = _3410 < _3379;
    assign _3414 = _3411 ? _3408 : _3412;
    assign _73 = _3414;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3471 <= _2898;
        else
            _3471 <= _73;
    end
    assign _3475 = _3471 < _3474;
    assign _3476 = _3456 & _3475;
    assign _3477 = _3476 ? _3471 : _3474;
    assign _3468 = _94[23:12];
    assign _3478 = _3468 < _3477;
    assign _3479 = _3478 ? _3468 : _3477;
    assign _3467 = _3451 == _619;
    assign _3480 = _3467 ? _3477 : _3479;
    assign _3463 = _3461[7:0];
    assign _3458 = 2'b10;
    assign _3416 = _2667 == _2670;
    assign _3415 = _2662 & _2665;
    assign _3417 = _3415 & _3416;
    assign _74 = _3417;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3456 <= _592;
        else
            _3456 <= _74;
    end
    assign _3459 = _3456 ? _3458 : _2837;
    assign _3453 = 7'b0000000;
    assign _3460 = { _3453,
                     _3459 };
    assign _3451 = _94[31:24];
    assign _3452 = { gnd,
                     _3451 };
    assign _3461 = _3452 + _3460;
    assign _3462 = _3461[8:8];
    assign _3465 = _3462 ? _1299 : _3463;
    assign _3488 = { _3465,
                     _3480,
                     _3487 };
    assign _76 = host_cov_wdata;
    assign _3489 = _3150 ? _3488 : _76;
    assign _3491 = f_tw_v ? _3490 : _3489;
    always @(posedge _507) begin
        if (_3502)
            _3503[_3450] <= _3491;
    end
    assign _77 = _601;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3449 <= _619;
        else
            _3449 <= _77;
    end
    assign _78 = _2670;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3445 <= _619;
        else
            _3445 <= _78;
    end
    assign _2667 = { _1454,
                     f_winner };
    assign _79 = _2667;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2670 <= _619;
        else
            _2670 <= _79;
    end
    assign _81 = host_cov_addr;
    assign _3442 = _2665 ? _2670 : _81;
    assign _3418 = ~ _2665;
    assign _2661 = ~ f_tr_on;
    assign _2660 = _2583 & _152;
    assign _2662 = _2660 & _2661;
    assign _3419 = _2662 & _3418;
    assign _82 = _3419;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2665 <= _592;
        else
            _2665 <= _82;
    end
    assign _83 = _2665;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3150 <= _592;
        else
            _3150 <= _83;
    end
    assign _3446 = _3150 ? _3445 : _3442;
    assign _85 = host_trace_wrap;
    assign _3421 = _601 + _1303;
    assign _3422 = _590 ? _3421 : _601;
    assign _3424 = _546 ? _619 : _3422;
    assign _86 = _3424;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _601 <= _619;
        else
            _601 <= _86;
    end
    assign _3426 = _601 == _1299;
    assign _3428 = _3426 ? _594 : tr_full;
    assign _3429 = _590 ? _3428 : tr_full;
    assign _3431 = _546 ? _592 : _3429;
    assign _87 = _3431;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            tr_full <= _592;
        else
            tr_full <= _87;
    end
    assign _588 = ~ tr_full;
    assign _589 = _588 | _85;
    assign _581 = 24'b111111111111111111111111;
    assign _3434 = 24'b000000000000000000000001;
    assign _3433 = f_tr_gap + _3434;
    assign _3435 = _584 ? _3434 : _3433;
    assign _3436 = _556 ? _3435 : f_tr_gap;
    assign _88 = _3436;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tr_gap <= _3371;
        else
            f_tr_gap <= _88;
    end
    assign _582 = f_tr_gap == _581;
    assign _90 = host_trace_mask;
    assign _572 = f_chg_now & _90;
    assign _574 = _572 == _619;
    assign _575 = ~ _574;
    assign _560 = ~ f_tr_first;
    assign _561 = _556 & _560;
    assign _576 = _561 & _575;
    assign _3438 = _556 ? _592 : f_tr_first;
    assign _3440 = _546 ? _594 : _3438;
    assign _91 = _3440;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tr_first <= _592;
        else
            f_tr_first <= _91;
    end
    assign _577 = f_tr_first | _576;
    assign _583 = _577 | _582;
    assign _555 = ~ _554;
    assign _3441 = _546 ? _154 : f_tr_on;
    assign _92 = _3441;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tr_on <= _592;
        else
            f_tr_on <= _92;
    end
    assign _556 = f_tr_on & _555;
    assign _584 = _556 & _583;
    assign _590 = _584 & _589;
    assign _93 = _590;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tw_v <= _592;
        else
            f_tw_v <= _93;
    end
    assign _3450 = f_tw_v ? _3449 : _3446;
    assign _3504 = _3503[_3450];
    always @(posedge _507) begin
        if (_3511)
            _3512 <= _3504;
    end
    assign _94 = _3512;
    assign _3513 = ~ f_sweeping;
    assign _3514 = _554 & _3513;
    assign _3516 = _3514 ? _94 : _2882;
    assign _4061 = _3521 == _3190;
    assign _4062 = _3518 & _4061;
    assign _4059 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4063 <= _4059;
        else
            if (_4062)
                _4063 <= _115;
    end
    assign _4055 = _3521 == _3191;
    assign _4056 = _3518 & _4055;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4057 <= _4059;
        else
            if (_4056)
                _4057 <= _115;
    end
    assign _4049 = _3521 == _3192;
    assign _4050 = _3518 & _4049;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4051 <= _4059;
        else
            if (_4050)
                _4051 <= _115;
    end
    assign _4043 = _3521 == _866;
    assign _4044 = _3518 & _4043;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4045 <= _4059;
        else
            if (_4044)
                _4045 <= _115;
    end
    assign _4037 = _3521 == _3196;
    assign _4038 = _3518 & _4037;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4039 <= _4059;
        else
            if (_4038)
                _4039 <= _115;
    end
    assign _4031 = _3521 == _865;
    assign _4032 = _3518 & _4031;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4033 <= _4059;
        else
            if (_4032)
                _4033 <= _115;
    end
    assign _4025 = _3521 == _904;
    assign _4026 = _3518 & _4025;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4027 <= _4059;
        else
            if (_4026)
                _4027 <= _115;
    end
    assign _3523 = _3521 + _904;
    assign _3524 = _3518 ? _3523 : _3521;
    assign _97 = _3524;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3521 <= _863;
        else
            _3521 <= _97;
    end
    assign _4019 = _3521 == _863;
    assign _4020 = _3518 & _4019;
    assign _3992 = _3882 - _3987;
    assign _3532 = 29'b00000000000000000000000000000;
    assign _3534 = 29'b00000000000000000000000000001;
    assign _3535 = ts_hi_m1_n - _3534;
    assign _3528 = ts_reg[2:0];
    assign _3530 = _3528 == _3190;
    assign _3536 = _3530 ? _3535 : ts_hi_m1_n;
    assign _98 = _3536;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            ts_hi_m1_n <= _3532;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3989 = ts_reg[31:3];
    assign _3554 = _3541 + _904;
    assign _3550 = _3541 == _3190;
    assign _3551 = ~ _3550;
    assign _3548 = _2042[0:0];
    assign _3552 = _3548 & _3551;
    assign _3555 = _3552 ? _3554 : _3541;
    assign _3545 = _2042[0:0];
    assign _3546 = ~ _3545;
    assign _3543 = f_changed[0:0];
    assign _3542 = f_chg_now[0:0];
    assign _3544 = _3542 & _3543;
    assign _3547 = _3544 & _3546;
    assign _3557 = _3547 ? _904 : _3555;
    assign _3538 = _552 == _2837;
    assign _3558 = _3538 ? _3557 : _3541;
    assign _99 = _3558;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3541 <= _863;
        else
            _3541 <= _99;
    end
    assign _3980 = _2042[0:0];
    assign _3982 = _3980 ? _3541 : _863;
    assign _3575 = _3562 + _904;
    assign _3571 = _3562 == _3190;
    assign _3572 = ~ _3571;
    assign _3569 = _2042[1:1];
    assign _3573 = _3569 & _3572;
    assign _3576 = _3573 ? _3575 : _3562;
    assign _3566 = _2042[1:1];
    assign _3567 = ~ _3566;
    assign _3564 = f_changed[1:1];
    assign _3563 = f_chg_now[1:1];
    assign _3565 = _3563 & _3564;
    assign _3568 = _3565 & _3567;
    assign _3578 = _3568 ? _904 : _3576;
    assign _3559 = _552 == _2837;
    assign _3579 = _3559 ? _3578 : _3562;
    assign _100 = _3579;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3562 <= _863;
        else
            _3562 <= _100;
    end
    assign _3977 = _2042[1:1];
    assign _3979 = _3977 ? _3562 : _863;
    assign _3983 = _3939 ? _3982 : _3979;
    assign _3596 = _3583 + _904;
    assign _3592 = _3583 == _3190;
    assign _3593 = ~ _3592;
    assign _3590 = _2042[2:2];
    assign _3594 = _3590 & _3593;
    assign _3597 = _3594 ? _3596 : _3583;
    assign _3587 = _2042[2:2];
    assign _3588 = ~ _3587;
    assign _3585 = f_changed[2:2];
    assign _3584 = f_chg_now[2:2];
    assign _3586 = _3584 & _3585;
    assign _3589 = _3586 & _3588;
    assign _3599 = _3589 ? _904 : _3597;
    assign _3580 = _552 == _2837;
    assign _3600 = _3580 ? _3599 : _3583;
    assign _101 = _3600;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3583 <= _863;
        else
            _3583 <= _101;
    end
    assign _3973 = _2042[2:2];
    assign _3975 = _3973 ? _3583 : _863;
    assign _3617 = _3604 + _904;
    assign _3613 = _3604 == _3190;
    assign _3614 = ~ _3613;
    assign _3611 = _2042[3:3];
    assign _3615 = _3611 & _3614;
    assign _3618 = _3615 ? _3617 : _3604;
    assign _3608 = _2042[3:3];
    assign _3609 = ~ _3608;
    assign _3606 = f_changed[3:3];
    assign _3605 = f_chg_now[3:3];
    assign _3607 = _3605 & _3606;
    assign _3610 = _3607 & _3609;
    assign _3620 = _3610 ? _904 : _3618;
    assign _3601 = _552 == _2837;
    assign _3621 = _3601 ? _3620 : _3604;
    assign _102 = _3621;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3604 <= _863;
        else
            _3604 <= _102;
    end
    assign _3970 = _2042[3:3];
    assign _3972 = _3970 ? _3604 : _863;
    assign _3976 = _3942 ? _3975 : _3972;
    assign _3984 = _3941 ? _3983 : _3976;
    assign _3638 = _3625 + _904;
    assign _3634 = _3625 == _3190;
    assign _3635 = ~ _3634;
    assign _3632 = _2042[4:4];
    assign _3636 = _3632 & _3635;
    assign _3639 = _3636 ? _3638 : _3625;
    assign _3629 = _2042[4:4];
    assign _3630 = ~ _3629;
    assign _3627 = f_changed[4:4];
    assign _3626 = f_chg_now[4:4];
    assign _3628 = _3626 & _3627;
    assign _3631 = _3628 & _3630;
    assign _3641 = _3631 ? _904 : _3639;
    assign _3622 = _552 == _2837;
    assign _3642 = _3622 ? _3641 : _3625;
    assign _103 = _3642;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3625 <= _863;
        else
            _3625 <= _103;
    end
    assign _3965 = _2042[4:4];
    assign _3967 = _3965 ? _3625 : _863;
    assign _3659 = _3646 + _904;
    assign _3655 = _3646 == _3190;
    assign _3656 = ~ _3655;
    assign _3653 = _2042[5:5];
    assign _3657 = _3653 & _3656;
    assign _3660 = _3657 ? _3659 : _3646;
    assign _3650 = _2042[5:5];
    assign _3651 = ~ _3650;
    assign _3648 = f_changed[5:5];
    assign _3647 = f_chg_now[5:5];
    assign _3649 = _3647 & _3648;
    assign _3652 = _3649 & _3651;
    assign _3662 = _3652 ? _904 : _3660;
    assign _3643 = _552 == _2837;
    assign _3663 = _3643 ? _3662 : _3646;
    assign _104 = _3663;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3646 <= _863;
        else
            _3646 <= _104;
    end
    assign _3962 = _2042[5:5];
    assign _3964 = _3962 ? _3646 : _863;
    assign _3968 = _3946 ? _3967 : _3964;
    assign _3680 = _3667 + _904;
    assign _3676 = _3667 == _3190;
    assign _3677 = ~ _3676;
    assign _3674 = _2042[6:6];
    assign _3678 = _3674 & _3677;
    assign _3681 = _3678 ? _3680 : _3667;
    assign _3671 = _2042[6:6];
    assign _3672 = ~ _3671;
    assign _3669 = f_changed[6:6];
    assign _3668 = f_chg_now[6:6];
    assign _3670 = _3668 & _3669;
    assign _3673 = _3670 & _3672;
    assign _3683 = _3673 ? _904 : _3681;
    assign _3664 = _552 == _2837;
    assign _3684 = _3664 ? _3683 : _3667;
    assign _105 = _3684;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3667 <= _863;
        else
            _3667 <= _105;
    end
    assign _3958 = _2042[6:6];
    assign _3960 = _3958 ? _3667 : _863;
    assign _3701 = _3688 + _904;
    assign _3697 = _3688 == _3190;
    assign _3698 = ~ _3697;
    assign _3695 = _2042[7:7];
    assign _3699 = _3695 & _3698;
    assign _3702 = _3699 ? _3701 : _3688;
    assign _3692 = _2042[7:7];
    assign _3693 = ~ _3692;
    assign _3690 = f_changed[7:7];
    assign _3689 = f_chg_now[7:7];
    assign _3691 = _3689 & _3690;
    assign _3694 = _3691 & _3693;
    assign _3704 = _3694 ? _904 : _3702;
    assign _3685 = _552 == _2837;
    assign _3705 = _3685 ? _3704 : _3688;
    assign _106 = _3705;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3688 <= _863;
        else
            _3688 <= _106;
    end
    assign _3955 = _2042[7:7];
    assign _3957 = _3955 ? _3688 : _863;
    assign _3961 = _3949 ? _3960 : _3957;
    assign _3969 = _3948 ? _3968 : _3961;
    assign _3985 = _3945 ? _3984 : _3969;
    assign _3950 = _2071[7:7];
    assign _3949 = _2071[6:6];
    assign _3951 = _3949 | _3950;
    assign _3947 = _2071[5:5];
    assign _3946 = _2071[4:4];
    assign _3948 = _3946 | _3947;
    assign _3952 = _3948 | _3951;
    assign _3943 = _2071[3:3];
    assign _3942 = _2071[2:2];
    assign _3944 = _3942 | _3943;
    assign _3940 = _2071[1:1];
    assign _3939 = _2071[0:0];
    assign _3941 = _3939 | _3940;
    assign _3945 = _3941 | _3944;
    assign _3953 = _3945 | _3952;
    assign _3986 = _3953 ? _3985 : _863;
    assign _3723 = _3710 + _904;
    assign _3719 = _3710 == _3190;
    assign _3720 = ~ _3719;
    assign _3717 = f_changed[0:0];
    assign _3721 = _3717 & _3720;
    assign _3724 = _3721 ? _3723 : _3710;
    assign _3714 = f_changed[0:0];
    assign _3715 = ~ _3714;
    assign _3713 = f_chg_now[0:0];
    assign _3716 = _3713 & _3715;
    assign _3726 = _3716 ? _904 : _3724;
    assign _3707 = _552 == _3458;
    assign _3712 = _3707 ? _863 : _3710;
    assign _3706 = _552 == _2837;
    assign _3727 = _3706 ? _3726 : _3712;
    assign _107 = _3727;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3710 <= _863;
        else
            _3710 <= _107;
    end
    assign _3928 = f_watch[0:0];
    assign _3927 = f_changed[0:0];
    assign _3929 = _3927 & _3928;
    assign _3931 = _3929 ? _3710 : _863;
    assign _3745 = _3732 + _904;
    assign _3741 = _3732 == _3190;
    assign _3742 = ~ _3741;
    assign _3739 = f_changed[1:1];
    assign _3743 = _3739 & _3742;
    assign _3746 = _3743 ? _3745 : _3732;
    assign _3736 = f_changed[1:1];
    assign _3737 = ~ _3736;
    assign _3735 = f_chg_now[1:1];
    assign _3738 = _3735 & _3737;
    assign _3748 = _3738 ? _904 : _3746;
    assign _3729 = _552 == _3458;
    assign _3734 = _3729 ? _863 : _3732;
    assign _3728 = _552 == _2837;
    assign _3749 = _3728 ? _3748 : _3734;
    assign _108 = _3749;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3732 <= _863;
        else
            _3732 <= _108;
    end
    assign _3923 = f_watch[1:1];
    assign _3922 = f_changed[1:1];
    assign _3924 = _3922 & _3923;
    assign _3926 = _3924 ? _3732 : _863;
    assign _3932 = _3926 < _3931;
    assign _3933 = _3932 ? _3931 : _3926;
    assign _3767 = _3754 + _904;
    assign _3763 = _3754 == _3190;
    assign _3764 = ~ _3763;
    assign _3761 = f_changed[2:2];
    assign _3765 = _3761 & _3764;
    assign _3768 = _3765 ? _3767 : _3754;
    assign _3758 = f_changed[2:2];
    assign _3759 = ~ _3758;
    assign _3757 = f_chg_now[2:2];
    assign _3760 = _3757 & _3759;
    assign _3770 = _3760 ? _904 : _3768;
    assign _3751 = _552 == _3458;
    assign _3756 = _3751 ? _863 : _3754;
    assign _3750 = _552 == _2837;
    assign _3771 = _3750 ? _3770 : _3756;
    assign _109 = _3771;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3754 <= _863;
        else
            _3754 <= _109;
    end
    assign _3916 = f_watch[2:2];
    assign _3915 = f_changed[2:2];
    assign _3917 = _3915 & _3916;
    assign _3919 = _3917 ? _3754 : _863;
    assign _3789 = _3776 + _904;
    assign _3785 = _3776 == _3190;
    assign _3786 = ~ _3785;
    assign _3783 = f_changed[3:3];
    assign _3787 = _3783 & _3786;
    assign _3790 = _3787 ? _3789 : _3776;
    assign _3780 = f_changed[3:3];
    assign _3781 = ~ _3780;
    assign _3779 = f_chg_now[3:3];
    assign _3782 = _3779 & _3781;
    assign _3792 = _3782 ? _904 : _3790;
    assign _3773 = _552 == _3458;
    assign _3778 = _3773 ? _863 : _3776;
    assign _3772 = _552 == _2837;
    assign _3793 = _3772 ? _3792 : _3778;
    assign _110 = _3793;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3776 <= _863;
        else
            _3776 <= _110;
    end
    assign _3911 = f_watch[3:3];
    assign _3910 = f_changed[3:3];
    assign _3912 = _3910 & _3911;
    assign _3914 = _3912 ? _3776 : _863;
    assign _3920 = _3914 < _3919;
    assign _3921 = _3920 ? _3919 : _3914;
    assign _3934 = _3921 < _3933;
    assign _3935 = _3934 ? _3933 : _3921;
    assign _3811 = _3798 + _904;
    assign _3807 = _3798 == _3190;
    assign _3808 = ~ _3807;
    assign _3805 = f_changed[4:4];
    assign _3809 = _3805 & _3808;
    assign _3812 = _3809 ? _3811 : _3798;
    assign _3802 = f_changed[4:4];
    assign _3803 = ~ _3802;
    assign _3801 = f_chg_now[4:4];
    assign _3804 = _3801 & _3803;
    assign _3814 = _3804 ? _904 : _3812;
    assign _3795 = _552 == _3458;
    assign _3800 = _3795 ? _863 : _3798;
    assign _3794 = _552 == _2837;
    assign _3815 = _3794 ? _3814 : _3800;
    assign _111 = _3815;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3798 <= _863;
        else
            _3798 <= _111;
    end
    assign _3902 = f_watch[4:4];
    assign _3901 = f_changed[4:4];
    assign _3903 = _3901 & _3902;
    assign _3905 = _3903 ? _3798 : _863;
    assign _3833 = _3820 + _904;
    assign _3829 = _3820 == _3190;
    assign _3830 = ~ _3829;
    assign _3827 = f_changed[5:5];
    assign _3831 = _3827 & _3830;
    assign _3834 = _3831 ? _3833 : _3820;
    assign _3824 = f_changed[5:5];
    assign _3825 = ~ _3824;
    assign _3823 = f_chg_now[5:5];
    assign _3826 = _3823 & _3825;
    assign _3836 = _3826 ? _904 : _3834;
    assign _3817 = _552 == _3458;
    assign _3822 = _3817 ? _863 : _3820;
    assign _3816 = _552 == _2837;
    assign _3837 = _3816 ? _3836 : _3822;
    assign _112 = _3837;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3820 <= _863;
        else
            _3820 <= _112;
    end
    assign _3897 = f_watch[5:5];
    assign _3896 = f_changed[5:5];
    assign _3898 = _3896 & _3897;
    assign _3900 = _3898 ? _3820 : _863;
    assign _3906 = _3900 < _3905;
    assign _3907 = _3906 ? _3905 : _3900;
    assign _3855 = _3842 + _904;
    assign _3851 = _3842 == _3190;
    assign _3852 = ~ _3851;
    assign _3849 = f_changed[6:6];
    assign _3853 = _3849 & _3852;
    assign _3856 = _3853 ? _3855 : _3842;
    assign _3846 = f_changed[6:6];
    assign _3847 = ~ _3846;
    assign _3845 = f_chg_now[6:6];
    assign _3848 = _3845 & _3847;
    assign _3858 = _3848 ? _904 : _3856;
    assign _3839 = _552 == _3458;
    assign _3844 = _3839 ? _863 : _3842;
    assign _3838 = _552 == _2837;
    assign _3859 = _3838 ? _3858 : _3844;
    assign _113 = _3859;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3842 <= _863;
        else
            _3842 <= _113;
    end
    assign _3890 = f_watch[6:6];
    assign _3889 = f_changed[6:6];
    assign _3891 = _3889 & _3890;
    assign _3893 = _3891 ? _3842 : _863;
    assign _3877 = _3864 + _904;
    assign _3873 = _3864 == _3190;
    assign _3874 = ~ _3873;
    assign _3871 = f_changed[7:7];
    assign _3875 = _3871 & _3874;
    assign _3878 = _3875 ? _3877 : _3864;
    assign _3868 = f_changed[7:7];
    assign _3869 = ~ _3868;
    assign _3867 = f_chg_now[7:7];
    assign _3870 = _3867 & _3869;
    assign _3880 = _3870 ? _904 : _3878;
    assign _3861 = _552 == _3458;
    assign _3866 = _3861 ? _863 : _3864;
    assign _3860 = _552 == _2837;
    assign _3881 = _3860 ? _3880 : _3866;
    assign _114 = _3881;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3864 <= _863;
        else
            _3864 <= _114;
    end
    assign _3885 = f_watch[7:7];
    assign _3884 = f_changed[7:7];
    assign _3886 = _3884 & _3885;
    assign _3888 = _3886 ? _3864 : _863;
    assign _3894 = _3888 < _3893;
    assign _3895 = _3894 ? _3893 : _3888;
    assign _3908 = _3895 < _3907;
    assign _3909 = _3908 ? _3907 : _3895;
    assign _3936 = _3909 < _3935;
    assign _3937 = _3936 ? _3935 : _3909;
    assign _3938 = f_unexp_now ? _3937 : _863;
    assign _3987 = f_amb_now ? _3986 : _3938;
    assign _3882 = ts_reg[2:0];
    assign _3988 = _3882 < _3987;
    assign _3991 = _3988 ? ts_hi_m1 : _3989;
    assign _3993 = { _3991,
                     _3992 };
    assign _3994 = { _3993,
                     _1454,
                     _2886,
                     f_pins_s };
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3997 <= _4059;
        else
            _3997 <= _3994;
    end
    assign _115 = _3997;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4021 <= _4059;
        else
            if (_4020)
                _4021 <= _115;
    end
    assign _4014 = _4012 + _904;
    assign _4003 = 4'b0001;
    assign _4004 = _116 + _4003;
    assign _4002 = _116 - _4003;
    assign _4005 = _3518 ? _4004 : _4002;
    assign _2645 = 4'b1000;
    assign _2646 = _116 == _2645;
    assign _3517 = ~ _2646;
    assign _3518 = _338 & _3517;
    assign _4000 = _3518 ^ _3999;
    assign _4006 = _4000 ? _4005 : _116;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4009 <= _2800;
        else
            _4009 <= _4006;
    end
    assign _116 = _4009;
    assign _3365 = _116 == _2800;
    assign _3998 = ~ _3365;
    assign _118 = host_vlog_pop;
    assign _3999 = _118 & _3998;
    assign _4015 = _3999 ? _4014 : _4012;
    assign _119 = _4015;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4012 <= _863;
        else
            _4012 <= _119;
    end
    always @* begin
        case (_4012)
        0:
            _4064 = _4021;
        1:
            _4064 = _4027;
        2:
            _4064 = _4033;
        3:
            _4064 = _4039;
        4:
            _4064 = _4045;
        5:
            _4064 = _4051;
        6:
            _4064 = _4057;
        default:
            _4064 = _4063;
        endcase
    end
    assign _4276 = 5'b11111;
    assign _4277 = _122 == _4276;
    assign _4278 = _4070 & _4277;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4279 <= _619;
        else
            if (_4278)
                _4279 <= _341;
    end
    assign _4270 = 5'b11110;
    assign _4271 = _122 == _4270;
    assign _4272 = _4070 & _4271;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4273 <= _619;
        else
            if (_4272)
                _4273 <= _341;
    end
    assign _4264 = 5'b11101;
    assign _4265 = _122 == _4264;
    assign _4266 = _4070 & _4265;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4267 <= _619;
        else
            if (_4266)
                _4267 <= _341;
    end
    assign _4258 = 5'b11100;
    assign _4259 = _122 == _4258;
    assign _4260 = _4070 & _4259;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4261 <= _619;
        else
            if (_4260)
                _4261 <= _341;
    end
    assign _4252 = 5'b11011;
    assign _4253 = _122 == _4252;
    assign _4254 = _4070 & _4253;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4255 <= _619;
        else
            if (_4254)
                _4255 <= _341;
    end
    assign _4246 = 5'b11010;
    assign _4247 = _122 == _4246;
    assign _4248 = _4070 & _4247;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4249 <= _619;
        else
            if (_4248)
                _4249 <= _341;
    end
    assign _4240 = 5'b11001;
    assign _4241 = _122 == _4240;
    assign _4242 = _4070 & _4241;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4243 <= _619;
        else
            if (_4242)
                _4243 <= _341;
    end
    assign _4234 = 5'b11000;
    assign _4235 = _122 == _4234;
    assign _4236 = _4070 & _4235;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4237 <= _619;
        else
            if (_4236)
                _4237 <= _341;
    end
    assign _4228 = 5'b10111;
    assign _4229 = _122 == _4228;
    assign _4230 = _4070 & _4229;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4231 <= _619;
        else
            if (_4230)
                _4231 <= _341;
    end
    assign _4222 = 5'b10110;
    assign _4223 = _122 == _4222;
    assign _4224 = _4070 & _4223;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4225 <= _619;
        else
            if (_4224)
                _4225 <= _341;
    end
    assign _4216 = 5'b10101;
    assign _4217 = _122 == _4216;
    assign _4218 = _4070 & _4217;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4219 <= _619;
        else
            if (_4218)
                _4219 <= _341;
    end
    assign _4210 = 5'b10100;
    assign _4211 = _122 == _4210;
    assign _4212 = _4070 & _4211;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4213 <= _619;
        else
            if (_4212)
                _4213 <= _341;
    end
    assign _4204 = 5'b10011;
    assign _4205 = _122 == _4204;
    assign _4206 = _4070 & _4205;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4207 <= _619;
        else
            if (_4206)
                _4207 <= _341;
    end
    assign _4198 = 5'b10010;
    assign _4199 = _122 == _4198;
    assign _4200 = _4070 & _4199;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4201 <= _619;
        else
            if (_4200)
                _4201 <= _341;
    end
    assign _4192 = 5'b10001;
    assign _4193 = _122 == _4192;
    assign _4194 = _4070 & _4193;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4195 <= _619;
        else
            if (_4194)
                _4195 <= _341;
    end
    assign _4186 = 5'b10000;
    assign _4187 = _122 == _4186;
    assign _4188 = _4070 & _4187;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4189 <= _619;
        else
            if (_4188)
                _4189 <= _341;
    end
    assign _4180 = 5'b01111;
    assign _4181 = _122 == _4180;
    assign _4182 = _4070 & _4181;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4183 <= _619;
        else
            if (_4182)
                _4183 <= _341;
    end
    assign _4174 = 5'b01110;
    assign _4175 = _122 == _4174;
    assign _4176 = _4070 & _4175;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4177 <= _619;
        else
            if (_4176)
                _4177 <= _341;
    end
    assign _4168 = 5'b01101;
    assign _4169 = _122 == _4168;
    assign _4170 = _4070 & _4169;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4171 <= _619;
        else
            if (_4170)
                _4171 <= _341;
    end
    assign _4162 = 5'b01100;
    assign _4163 = _122 == _4162;
    assign _4164 = _4070 & _4163;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4165 <= _619;
        else
            if (_4164)
                _4165 <= _341;
    end
    assign _4156 = 5'b01011;
    assign _4157 = _122 == _4156;
    assign _4158 = _4070 & _4157;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4159 <= _619;
        else
            if (_4158)
                _4159 <= _341;
    end
    assign _4150 = 5'b01010;
    assign _4151 = _122 == _4150;
    assign _4152 = _4070 & _4151;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4153 <= _619;
        else
            if (_4152)
                _4153 <= _341;
    end
    assign _4144 = 5'b01001;
    assign _4145 = _122 == _4144;
    assign _4146 = _4070 & _4145;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4147 <= _619;
        else
            if (_4146)
                _4147 <= _341;
    end
    assign _4138 = 5'b01000;
    assign _4139 = _122 == _4138;
    assign _4140 = _4070 & _4139;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4141 <= _619;
        else
            if (_4140)
                _4141 <= _341;
    end
    assign _4132 = 5'b00111;
    assign _4133 = _122 == _4132;
    assign _4134 = _4070 & _4133;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4135 <= _619;
        else
            if (_4134)
                _4135 <= _341;
    end
    assign _4126 = 5'b00110;
    assign _4127 = _122 == _4126;
    assign _4128 = _4070 & _4127;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4129 <= _619;
        else
            if (_4128)
                _4129 <= _341;
    end
    assign _4120 = 5'b00101;
    assign _4121 = _122 == _4120;
    assign _4122 = _4070 & _4121;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4123 <= _619;
        else
            if (_4122)
                _4123 <= _341;
    end
    assign _4114 = 5'b00100;
    assign _4115 = _122 == _4114;
    assign _4116 = _4070 & _4115;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4117 <= _619;
        else
            if (_4116)
                _4117 <= _341;
    end
    assign _4108 = 5'b00011;
    assign _4109 = _122 == _4108;
    assign _4110 = _4070 & _4109;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4111 <= _619;
        else
            if (_4110)
                _4111 <= _341;
    end
    assign _4102 = 5'b00010;
    assign _4103 = _122 == _4102;
    assign _4104 = _4070 & _4103;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4105 <= _619;
        else
            if (_4104)
                _4105 <= _341;
    end
    assign _4097 = _122 == _3354;
    assign _4098 = _4070 & _4097;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4099 <= _619;
        else
            if (_4098)
                _4099 <= _341;
    end
    assign _4077 = f_rx_rc[4:0];
    assign _4078 = _4076 + _4077;
    assign _4072 = _122 + _3354;
    assign _4073 = _4070 ? _4072 : _122;
    assign _4079 = _339 ? _4078 : _4073;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4082 <= _3352;
        else
            _4082 <= _4079;
    end
    assign _122 = _4082;
    assign _4091 = _122 == _3352;
    assign _4092 = _4070 & _4091;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4093 <= _619;
        else
            if (_4092)
                _4093 <= _341;
    end
    assign _4086 = _4076 + _3354;
    assign _4087 = _4084 ? _4086 : _4076;
    assign _123 = _4087;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4076 <= _3352;
        else
            _4076 <= _123;
    end
    always @* begin
        case (_4076)
        0:
            _4280 = _4093;
        1:
            _4280 = _4099;
        2:
            _4280 = _4105;
        3:
            _4280 = _4111;
        4:
            _4280 = _4117;
        5:
            _4280 = _4123;
        6:
            _4280 = _4129;
        7:
            _4280 = _4135;
        8:
            _4280 = _4141;
        9:
            _4280 = _4147;
        10:
            _4280 = _4153;
        11:
            _4280 = _4159;
        12:
            _4280 = _4165;
        13:
            _4280 = _4171;
        14:
            _4280 = _4177;
        15:
            _4280 = _4183;
        16:
            _4280 = _4189;
        17:
            _4280 = _4195;
        18:
            _4280 = _4201;
        19:
            _4280 = _4207;
        20:
            _4280 = _4213;
        21:
            _4280 = _4219;
        22:
            _4280 = _4225;
        23:
            _4280 = _4231;
        24:
            _4280 = _4237;
        25:
            _4280 = _4243;
        26:
            _4280 = _4249;
        27:
            _4280 = _4255;
        28:
            _4280 = _4261;
        29:
            _4280 = _4267;
        30:
            _4280 = _4273;
        default:
            _4280 = _4279;
        endcase
    end
    assign _4281 = 32'b00000000000000000000000000000001;
    assign _4282 = ts_reg + _4281;
    assign _127 = _4282;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            ts_reg <= _2882;
        else
            ts_reg <= _127;
    end
    assign _2888 = 2'b00;
    assign _2884 = { _2867,
                     f_unexp_now };
    assign _2886 = f_amb_now ? _2888 : _2884;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2889 <= _2888;
        else
            _2889 <= _2886;
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2879 <= _592;
        else
            _2879 <= f_viol_now;
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2892 <= _2888;
        else
            _2892 <= f_winner;
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2853 <= _592;
        else
            _2853 <= _2583;
    end
    assign _4283 = _1559[60:60];
    assign _4284 = f_in_eval & _4283;
    assign _4285 = ~ _554;
    assign _4357 = _140 & _2798;
    assign _4358 = ~ _4357;
    assign _4307 = _1566[23:16];
    assign _4306 = _1559[23:16];
    assign _4308 = _1456 ? _4307 : _4306;
    assign _4304 = _2065[86:79];
    assign _4303 = _2059[86:79];
    assign _4302 = _2053[86:79];
    assign _4301 = _1485[86:79];
    always @* begin
        case (f_winner)
        0:
            _4305 = _4301;
        1:
            _4305 = _4302;
        2:
            _4305 = _4303;
        default:
            _4305 = _4304;
        endcase
    end
    assign _4309 = f_entry_now ? _4308 : _4305;
    assign _4310 = _4309 & f_a_mask;
    assign _4299 = ~ f_a_mask;
    assign _4300 = f_poe & _4299;
    assign _4311 = _4300 | _4310;
    assign _4351 = _4311 | _4350;
    assign _4352 = _4289 ? _4351 : f_poe;
    assign _4354 = _515 ? _619 : _4352;
    assign _4356 = _546 ? _619 : _4354;
    assign _137 = _4356;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_poe <= _619;
        else
            f_poe <= _137;
    end
    assign _4359 = f_poe & _4358;
    assign _140 = host_open_drain;
    assign _7109 = ~ _140;
    always @* begin
        case (_2787)
        0:
            _2796 = f_lane0_ck;
        1:
            _2796 = f_lane1_ck;
        default:
            _2796 = _2788;
        endcase
    end
    assign _2794 = f_lane1_out & _2788;
    assign _2793 = ~ f_lane1_out;
    assign _2791 = ~ f_lane0_out;
    assign _2792 = _2791 & _2788;
    assign _2790 = f_lane0_out & _2788;
    assign _2789 = ~ f_lane0_out;
    assign _2788 = f_pout[0:0];
    assign _2787 = _525[2:0];
    always @* begin
        case (_2787)
        0:
            _2795 = _2788;
        1:
            _2795 = f_lane0_out;
        2:
            _2795 = _2789;
        3:
            _2795 = _2790;
        4:
            _2795 = _2792;
        5:
            _2795 = f_lane1_out;
        6:
            _2795 = _2793;
        default:
            _2795 = _2794;
        endcase
    end
    assign _2786 = _527[0:0];
    assign _2797 = _2786 ? _2796 : _2795;
    always @* begin
        case (_2775)
        0:
            _2784 = f_lane0_ck;
        1:
            _2784 = f_lane1_ck;
        default:
            _2784 = _2776;
        endcase
    end
    assign _2782 = f_lane1_out & _2776;
    assign _2781 = ~ f_lane1_out;
    assign _2779 = ~ f_lane0_out;
    assign _2780 = _2779 & _2776;
    assign _2778 = f_lane0_out & _2776;
    assign _2777 = ~ f_lane0_out;
    assign _2776 = f_pout[1:1];
    assign _2775 = _525[5:3];
    always @* begin
        case (_2775)
        0:
            _2783 = _2776;
        1:
            _2783 = f_lane0_out;
        2:
            _2783 = _2777;
        3:
            _2783 = _2778;
        4:
            _2783 = _2780;
        5:
            _2783 = f_lane1_out;
        6:
            _2783 = _2781;
        default:
            _2783 = _2782;
        endcase
    end
    assign _2774 = _527[1:1];
    assign _2785 = _2774 ? _2784 : _2783;
    always @* begin
        case (_2763)
        0:
            _2772 = f_lane0_ck;
        1:
            _2772 = f_lane1_ck;
        default:
            _2772 = _2764;
        endcase
    end
    assign _2770 = f_lane1_out & _2764;
    assign _2769 = ~ f_lane1_out;
    assign _2767 = ~ f_lane0_out;
    assign _2768 = _2767 & _2764;
    assign _2766 = f_lane0_out & _2764;
    assign _2765 = ~ f_lane0_out;
    assign _2764 = f_pout[2:2];
    assign _2763 = _525[8:6];
    always @* begin
        case (_2763)
        0:
            _2771 = _2764;
        1:
            _2771 = f_lane0_out;
        2:
            _2771 = _2765;
        3:
            _2771 = _2766;
        4:
            _2771 = _2768;
        5:
            _2771 = f_lane1_out;
        6:
            _2771 = _2769;
        default:
            _2771 = _2770;
        endcase
    end
    assign _2762 = _527[2:2];
    assign _2773 = _2762 ? _2772 : _2771;
    always @* begin
        case (_2751)
        0:
            _2760 = f_lane0_ck;
        1:
            _2760 = f_lane1_ck;
        default:
            _2760 = _2752;
        endcase
    end
    assign _2758 = f_lane1_out & _2752;
    assign _2757 = ~ f_lane1_out;
    assign _2755 = ~ f_lane0_out;
    assign _2756 = _2755 & _2752;
    assign _2754 = f_lane0_out & _2752;
    assign _2753 = ~ f_lane0_out;
    assign _2752 = f_pout[3:3];
    assign _2751 = _525[11:9];
    always @* begin
        case (_2751)
        0:
            _2759 = _2752;
        1:
            _2759 = f_lane0_out;
        2:
            _2759 = _2753;
        3:
            _2759 = _2754;
        4:
            _2759 = _2756;
        5:
            _2759 = f_lane1_out;
        6:
            _2759 = _2757;
        default:
            _2759 = _2758;
        endcase
    end
    assign _2750 = _527[3:3];
    assign _2761 = _2750 ? _2760 : _2759;
    always @* begin
        case (_2739)
        0:
            _2748 = f_lane0_ck;
        1:
            _2748 = f_lane1_ck;
        default:
            _2748 = _2740;
        endcase
    end
    assign _2746 = f_lane1_out & _2740;
    assign _2745 = ~ f_lane1_out;
    assign _2743 = ~ f_lane0_out;
    assign _2744 = _2743 & _2740;
    assign _2742 = f_lane0_out & _2740;
    assign _2741 = ~ f_lane0_out;
    assign _2740 = f_pout[4:4];
    assign _2739 = _525[14:12];
    always @* begin
        case (_2739)
        0:
            _2747 = _2740;
        1:
            _2747 = f_lane0_out;
        2:
            _2747 = _2741;
        3:
            _2747 = _2742;
        4:
            _2747 = _2744;
        5:
            _2747 = f_lane1_out;
        6:
            _2747 = _2745;
        default:
            _2747 = _2746;
        endcase
    end
    assign _2738 = _527[4:4];
    assign _2749 = _2738 ? _2748 : _2747;
    always @* begin
        case (_2727)
        0:
            _2736 = f_lane0_ck;
        1:
            _2736 = f_lane1_ck;
        default:
            _2736 = _2728;
        endcase
    end
    assign _2734 = f_lane1_out & _2728;
    assign _2733 = ~ f_lane1_out;
    assign _2731 = ~ f_lane0_out;
    assign _2732 = _2731 & _2728;
    assign _2730 = f_lane0_out & _2728;
    assign _2729 = ~ f_lane0_out;
    assign _2728 = f_pout[5:5];
    assign _2727 = _525[17:15];
    always @* begin
        case (_2727)
        0:
            _2735 = _2728;
        1:
            _2735 = f_lane0_out;
        2:
            _2735 = _2729;
        3:
            _2735 = _2730;
        4:
            _2735 = _2732;
        5:
            _2735 = f_lane1_out;
        6:
            _2735 = _2733;
        default:
            _2735 = _2734;
        endcase
    end
    assign _2726 = _527[5:5];
    assign _2737 = _2726 ? _2736 : _2735;
    always @* begin
        case (_2715)
        0:
            _2724 = f_lane0_ck;
        1:
            _2724 = f_lane1_ck;
        default:
            _2724 = _2716;
        endcase
    end
    assign _2722 = f_lane1_out & _2716;
    assign _2721 = ~ f_lane1_out;
    assign _2719 = ~ f_lane0_out;
    assign _2720 = _2719 & _2716;
    assign _2718 = f_lane0_out & _2716;
    assign _2717 = ~ f_lane0_out;
    assign _2716 = f_pout[6:6];
    assign _2715 = _525[20:18];
    always @* begin
        case (_2715)
        0:
            _2723 = _2716;
        1:
            _2723 = f_lane0_out;
        2:
            _2723 = _2717;
        3:
            _2723 = _2718;
        4:
            _2723 = _2720;
        5:
            _2723 = f_lane1_out;
        6:
            _2723 = _2721;
        default:
            _2723 = _2722;
        endcase
    end
    assign _2714 = _527[6:6];
    assign _2725 = _2714 ? _2724 : _2723;
    assign _4378 = _1371 & _142;
    assign _142 = host_lane1_cpha;
    assign _4376 = ~ _142;
    assign _4377 = f_strobe1 ? _4376 : _2710;
    assign _4379 = _4367 ? _4378 : _4377;
    assign _4381 = _4362 ? _592 : _4379;
    assign _143 = _4381;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2710 <= _592;
        else
            _2710 <= _143;
    end
    assign _145 = host_lane1_cpol;
    assign f_lane1_ck = _145 ^ _2710;
    assign _4400 = _1255 & _147;
    assign _147 = host_lane0_cpha;
    assign _4398 = ~ _147;
    assign _4399 = f_strobe0 ? _4398 : _2706;
    assign _4401 = _4389 ? _4400 : _4399;
    assign _4403 = _4384 ? _592 : _4401;
    assign _148 = _4403;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2706 <= _592;
        else
            _2706 <= _148;
    end
    assign _150 = host_lane0_cpol;
    assign f_lane0_ck = _150 ^ _2706;
    always @* begin
        case (_2692)
        0:
            _2712 = f_lane0_ck;
        1:
            _2712 = f_lane1_ck;
        default:
            _2712 = _2696;
        endcase
    end
    assign _2702 = f_lane1_out & _2696;
    assign _2701 = ~ f_lane1_out;
    assign _2699 = ~ f_lane0_out;
    assign _2700 = _2699 & _2696;
    assign _2698 = f_lane0_out & _2696;
    assign _2697 = ~ f_lane0_out;
    assign _7100 = _7099[3:0];
    assign _7102 = { _7100,
                     _2800 };
    assign _7096 = _7095[5:0];
    assign _7098 = { _7096,
                     _2888 };
    assign _7092 = f_tx_sr[6:0];
    assign _7094 = { _7092,
                     _592 };
    assign _7091 = f_w_tx_pin[0:0];
    assign _7095 = _7091 ? _7094 : f_tx_sr;
    assign _7090 = f_w_tx_pin[1:1];
    assign _7099 = _7090 ? _7098 : _7095;
    assign _7089 = f_w_tx_pin[2:2];
    assign _7103 = _7089 ? _7102 : _7099;
    assign _7104 = _7103 & _4350;
    assign _4346 = _4345[3:0];
    assign _4348 = { _4346,
                     _2800 };
    assign _4342 = _4341[5:0];
    assign _4344 = { _4342,
                     _2888 };
    assign _4338 = _4337[6:0];
    assign _4340 = { _4338,
                     _592 };
    assign _4335 = 8'b00001111;
    assign _4334 = 8'b00000011;
    always @* begin
        case (_4332)
        0:
            _4337 = _1303;
        1:
            _4337 = _4334;
        2:
            _4337 = _4335;
        default:
            _4337 = _1299;
        endcase
    end
    assign _4327 = f_w_tx_pin[0:0];
    assign _4341 = _4327 ? _4340 : _4337;
    assign _4326 = f_w_tx_pin[1:1];
    assign _4345 = _4326 ? _4344 : _4341;
    assign _4325 = f_w_tx_pin[2:2];
    assign _4349 = _4325 ? _4348 : _4345;
    assign _4312 = ~ f_entry_now;
    assign f_a_tx_en = _4312 & _4317;
    assign _4350 = f_a_tx_en ? _4349 : _619;
    assign _7087 = ~ _4350;
    assign _7082 = _1566[15:8];
    assign _7081 = _1559[15:8];
    assign _7083 = _1456 ? _7082 : _7081;
    assign _7079 = _2065[78:71];
    assign _7078 = _2059[78:71];
    assign _7077 = _2053[78:71];
    assign _7076 = _1485[78:71];
    always @* begin
        case (f_winner)
        0:
            _7080 = _7076;
        1:
            _7080 = _7077;
        2:
            _7080 = _7078;
        default:
            _7080 = _7079;
        endcase
    end
    assign _7084 = f_entry_now ? _7083 : _7080;
    assign _7085 = _7084 & f_a_mask;
    assign _4296 = _1566[7:0];
    assign _4295 = _1559[7:0];
    assign _4297 = _1456 ? _4296 : _4295;
    assign _4293 = _2065[70:63];
    assign _4292 = _2059[70:63];
    assign _4291 = _2053[70:63];
    assign _4290 = _1485[70:63];
    always @* begin
        case (f_winner)
        0:
            _4294 = _4290;
        1:
            _4294 = _4291;
        2:
            _4294 = _4292;
        default:
            _4294 = _4293;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4297 : _4294;
    assign _7074 = ~ f_a_mask;
    assign _7075 = f_pout & _7074;
    assign _7086 = _7075 | _7085;
    assign _7088 = _7086 & _7087;
    assign _7105 = _7088 | _7104;
    assign _4287 = _1994 == _2888;
    assign f_drive = _4287 | _1996;
    assign _4289 = f_act_en & f_drive;
    assign _7106 = _4289 ? _7105 : f_pout;
    assign _152 = host_cover_en;
    assign _154 = host_trace_en;
    assign _544 = _154 & _152;
    assign _545 = ~ _544;
    assign _540 = { gnd,
                    _500 };
    assign _541 = _540 < _538;
    assign _535 = { gnd,
                    _162 };
    assign _539 = _535 < _538;
    assign _542 = _539 & _541;
    assign _156 = host_crc_expect;
    assign _7067 = 32'b11111111111111111111111111111111;
    assign _4518 = 32'b11101101101110001000001100100000;
    assign _4516 = _4510[31:1];
    assign _4517 = { _592,
                     _4516 };
    assign _4519 = _4517 ^ _4518;
    assign _4513 = _4510[31:1];
    assign _4514 = { _592,
                     _4513 };
    assign _4506 = _4500[31:1];
    assign _4507 = { _592,
                     _4506 };
    assign _4509 = _4507 ^ _4518;
    assign _4503 = _4500[31:1];
    assign _4504 = { _592,
                     _4503 };
    assign _4496 = _4490[31:1];
    assign _4497 = { _592,
                     _4496 };
    assign _4499 = _4497 ^ _4518;
    assign _4493 = _4490[31:1];
    assign _4494 = { _592,
                     _4493 };
    assign _4486 = _4480[31:1];
    assign _4487 = { _592,
                     _4486 };
    assign _4489 = _4487 ^ _4518;
    assign _4483 = _4480[31:1];
    assign _4484 = { _592,
                     _4483 };
    assign _4476 = _4470[31:1];
    assign _4477 = { _592,
                     _4476 };
    assign _4479 = _4477 ^ _4518;
    assign _4473 = _4470[31:1];
    assign _4474 = { _592,
                     _4473 };
    assign _4466 = _4460[31:1];
    assign _4467 = { _592,
                     _4466 };
    assign _4469 = _4467 ^ _4518;
    assign _4463 = _4460[31:1];
    assign _4464 = { _592,
                     _4463 };
    assign _4456 = _4450[31:1];
    assign _4457 = { _592,
                     _4456 };
    assign _4459 = _4457 ^ _4518;
    assign _4453 = _4450[31:1];
    assign _4454 = { _592,
                     _4453 };
    assign _4446 = _4440[31:1];
    assign _4447 = { _592,
                     _4446 };
    assign _4449 = _4447 ^ _4518;
    assign _4443 = _4440[31:1];
    assign _4444 = { _592,
                     _4443 };
    assign _4437 = _289[127:120];
    assign _4436 = _289[119:112];
    assign _4435 = _289[111:104];
    assign _4434 = _289[103:96];
    assign _4433 = _289[95:88];
    assign _4432 = _289[87:80];
    assign _4431 = _289[79:72];
    assign _4430 = _289[71:64];
    assign _4429 = _289[63:56];
    assign _4428 = _289[55:48];
    assign _4427 = _289[47:40];
    assign _4426 = _289[39:32];
    assign _4425 = _289[31:24];
    assign _4424 = _289[23:16];
    assign _4423 = _289[15:8];
    assign _4422 = _289[7:0];
    assign _4419 = f_sw_cnt[3:0];
    assign _4421 = _4419 - _4003;
    always @* begin
        case (_4421)
        0:
            _4438 = _4422;
        1:
            _4438 = _4423;
        2:
            _4438 = _4424;
        3:
            _4438 = _4425;
        4:
            _4438 = _4426;
        5:
            _4438 = _4427;
        6:
            _4438 = _4428;
        7:
            _4438 = _4429;
        8:
            _4438 = _4430;
        9:
            _4438 = _4431;
        10:
            _4438 = _4432;
        11:
            _4438 = _4433;
        12:
            _4438 = _4434;
        13:
            _4438 = _4435;
        14:
            _4438 = _4436;
        default:
            _4438 = _4437;
        endcase
    end
    assign _4439 = { _3371,
                     _4438 };
    assign _4416 = f_sw_cnt == _3402;
    assign _4417 = ~ _4416;
    assign _4521 = _4417 ? _4520 : _4411;
    assign _4411 = _4406 ? _7067 : _4409;
    assign _4522 = f_sweeping ? _4521 : _4411;
    assign _157 = _4522;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4409 <= _7067;
        else
            _4409 <= _157;
    end
    assign _4440 = _4409 ^ _4439;
    assign _4441 = _4440[0:0];
    assign _4450 = _4441 ? _4449 : _4444;
    assign _4451 = _4450[0:0];
    assign _4460 = _4451 ? _4459 : _4454;
    assign _4461 = _4460[0:0];
    assign _4470 = _4461 ? _4469 : _4464;
    assign _4471 = _4470[0:0];
    assign _4480 = _4471 ? _4479 : _4474;
    assign _4481 = _4480[0:0];
    assign _4490 = _4481 ? _4489 : _4484;
    assign _4491 = _4490[0:0];
    assign _4500 = _4491 ? _4499 : _4494;
    assign _4501 = _4500[0:0];
    assign _4510 = _4501 ? _4509 : _4504;
    assign _4511 = _4510[0:0];
    assign _4520 = _4511 ? _4519 : _4514;
    assign _7068 = _4520 ^ _7067;
    assign f_sw_match = _7068 == _156;
    assign _7070 = f_sw_last ? f_sw_match : _7066;
    assign _7072 = _7054 ? _592 : _7070;
    assign _7061 = f_store_we | _159;
    assign _7062 = _7061 | f_spec_we;
    assign _7064 = _7062 ? _592 : f_image_valid;
    assign _7066 = _4406 ? _592 : _7064;
    assign f_sw_last = f_sw_cnt == _3182;
    assign _7057 = f_sw_last ? _592 : _7050;
    assign _159 = host_crc_expect_we;
    assign _7051 = _522 | _488;
    assign _7052 = _7051 | _159;
    assign _7053 = _7052 | f_spec_we;
    assign _7054 = f_sweeping & _7053;
    assign _7059 = _7054 ? _592 : _7057;
    assign _4405 = ~ f_sweeping;
    assign _7043 = f_entry_now ? _3458 : _552;
    assign _7039 = _6968 ? _2837 : _552;
    assign _7030 = f_policy == _2809;
    assign _7032 = _7030 ? _2888 : _552;
    assign _7029 = f_policy == _3458;
    assign _7034 = _7029 ? _2837 : _7032;
    assign _7028 = f_policy == _2888;
    assign _7036 = _7028 ? _2888 : _7034;
    assign _7037 = f_viol_now ? _7036 : _552;
    assign _2578 = f_chgmask3 & f_multi_eff;
    assign _2580 = _2578 == _619;
    assign _2571 = _2523 == _3384;
    assign _2566 = 16'b0000000000000000;
    assign _2567 = _2523 == _2566;
    assign _2568 = _2567 & _2548;
    assign _2565 = _2435 == _2519;
    assign _2569 = _2565 | _2568;
    assign _2572 = _2434 ? _2571 : _2569;
    assign _2562 = _2023[3:0];
    assign _2564 = _2562 == _2800;
    assign _2573 = _2564 | _2572;
    assign _2560 = _2523 == _3384;
    assign _2556 = _2523 == _2566;
    assign _2557 = _2556 & _2548;
    assign _2554 = _2435 == _2519;
    assign _2558 = _2554 | _2557;
    assign _2561 = _2434 ? _2560 : _2558;
    assign _2552 = _2503 == _3384;
    assign _2547 = { _3402,
                     f_adjage3 };
    assign _2548 = _2432 < _2547;
    assign _2542 = _2503 == _2566;
    assign _2549 = _2542 & _2548;
    assign _2540 = _2435 == _2500;
    assign _2550 = _2540 | _2549;
    assign _2553 = _2434 ? _2552 : _2550;
    assign _2539 = _2065[104:103];
    always @* begin
        case (_2539)
        0:
            _2574 = vdd;
        1:
            _2574 = _2553;
        2:
            _2574 = _2561;
        default:
            _2574 = _2573;
        endcase
    end
    assign _2538 = ~ _1996;
    assign _2575 = _2538 | _2574;
    assign _2523 = _2065[57:42];
    assign _2525 = _2523 == _3384;
    assign _2518 = 17'b00000000000000000;
    assign _2513 = _2445[73:58];
    assign _2511 = _289[73:58];
    assign _2510 = _1474[73:58];
    assign _2508 = f_beat_r == _866;
    assign _2509 = f_in_fetch & _2508;
    assign _2512 = _2509 ? _2511 : _2510;
    assign _2514 = _1528 ? _2513 : _2512;
    assign _2515 = { gnd,
                     _2514 };
    assign _2516 = _2515 + _2496;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2519 <= _2518;
        else
            _2519 <= _2516;
    end
    assign _2520 = _2519 < _2435;
    assign _2521 = ~ _2520;
    assign _2503 = _2065[41:26];
    assign _2505 = _2503 == _2566;
    assign _2449 = 14'b00000000000000;
    assign _2496 = { _2449,
                     _2495 };
    assign _2446 = _2445[57:42];
    assign _2440 = _289[57:42];
    assign _2439 = _1474[57:42];
    assign _2437 = f_beat_r == _866;
    assign _2438 = f_in_fetch & _2437;
    assign _2441 = _2438 ? _2440 : _2439;
    assign _2447 = _1528 ? _2446 : _2441;
    assign _2448 = { gnd,
                     _2447 };
    assign _2497 = _2448 + _2496;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2500 <= _2518;
        else
            _2500 <= _2497;
    end
    assign _2435 = { gnd,
                     _2432 };
    assign _2501 = _2435 < _2500;
    assign _2502 = ~ _2501;
    assign _2506 = _2502 | _2505;
    assign _2522 = _2506 & _2521;
    assign _2431 = _2065[25:24];
    always @* begin
        case (_2431)
        0:
            _2432 = f_clk0;
        1:
            _2432 = _1518;
        2:
            _2432 = _1521;
        default:
            _2432 = _1521;
        endcase
    end
    assign _2434 = _2432 == _3384;
    assign _2526 = _2434 ? _2525 : _2522;
    assign _2425 = f_changed_all & f_chgmask3;
    assign _2427 = _2425 == _619;
    assign _2428 = ~ _2427;
    assign _2424 = f_chgmask3 == _619;
    assign _2429 = _2424 | _2428;
    assign _2418 = _2065[7:0];
    assign _2416 = _2065[15:8];
    assign _2417 = f_pins_s ^ _2416;
    assign _2419 = _2417 & _2418;
    assign _2421 = _2419 == _619;
    assign _2422 = f_valid3 & _2421;
    assign _2430 = _2422 & _2429;
    assign _2527 = _2430 & _2526;
    assign _2537 = _2527 & _2536;
    assign _2576 = _2537 & _2575;
    assign _2577 = f_in_eval & _2576;
    assign _2581 = _2577 & _2580;
    assign f_fire3 = _2581 & _2080;
    assign _2045 = f_chgmask0 & f_multi_eff;
    assign _2047 = _2045 == _619;
    assign _2033 = _1893 == _3384;
    assign _2029 = _1893 == _2566;
    assign _2030 = _2029 & _2007;
    assign _2027 = _1525 == _1889;
    assign _2031 = _2027 | _2030;
    assign _2034 = _1524 ? _2033 : _2031;
    assign _2024 = _2023[3:0];
    assign _2026 = _2024 == _2800;
    assign _2035 = _2026 | _2034;
    assign _2019 = _1893 == _3384;
    assign _2015 = _1893 == _2566;
    assign _2016 = _2015 & _2007;
    assign _2013 = _1525 == _1889;
    assign _2017 = _2013 | _2016;
    assign _2020 = _1524 ? _2019 : _2017;
    assign _2011 = _1873 == _3384;
    assign _2006 = { _3402,
                     f_adjage0 };
    assign _2007 = _1522 < _2006;
    assign _2001 = _1873 == _2566;
    assign _2008 = _2001 & _2007;
    assign _1999 = _1525 == _1870;
    assign _2009 = _1999 | _2008;
    assign _2012 = _1524 ? _2011 : _2009;
    assign _1998 = _1485[104:103];
    always @* begin
        case (_1998)
        0:
            _2036 = vdd;
        1:
            _2036 = _2012;
        2:
            _2036 = _2020;
        default:
            _2036 = _2035;
        endcase
    end
    assign _1997 = ~ _1996;
    assign _2037 = _1997 | _2036;
    assign _1893 = _1485[57:42];
    assign _1895 = _1893 == _3384;
    assign _1883 = f_shadow0[121:106];
    assign _1881 = _289[121:106];
    assign _1880 = _1483[121:106];
    assign _1878 = f_beat_r == _904;
    assign _1879 = f_in_fetch & _1878;
    assign _1882 = _1879 ? _1881 : _1880;
    assign _1884 = _1528 ? _1883 : _1882;
    assign _1885 = { gnd,
                     _1884 };
    assign _1886 = _1885 + _1866;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1889 <= _2518;
        else
            _1889 <= _1886;
    end
    assign _1890 = _1889 < _1525;
    assign _1891 = ~ _1890;
    assign _1873 = _1485[41:26];
    assign _1875 = _1873 == _2566;
    assign _1866 = { _2449,
                     _1865 };
    assign _1538 = f_shadow0[105:90];
    assign _1533 = _289[105:90];
    assign _1532 = _1483[105:90];
    assign _1530 = f_beat_r == _904;
    assign _1531 = f_in_fetch & _1530;
    assign _1534 = _1531 ? _1533 : _1532;
    assign _1539 = _1528 ? _1538 : _1534;
    assign _1540 = { gnd,
                     _1539 };
    assign _1867 = _1540 + _1866;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1870 <= _2518;
        else
            _1870 <= _1867;
    end
    assign _1525 = { gnd,
                     _1522 };
    assign _1871 = _1525 < _1870;
    assign _1872 = ~ _1871;
    assign _1876 = _1872 | _1875;
    assign _1892 = _1876 & _1891;
    assign _1512 = _1485[25:24];
    always @* begin
        case (_1512)
        0:
            _1522 = f_clk0;
        1:
            _1522 = _1518;
        2:
            _1522 = _1521;
        default:
            _1522 = _1521;
        endcase
    end
    assign _1524 = _1522 == _3384;
    assign _1896 = _1524 ? _1895 : _1892;
    assign _1506 = f_changed_all & f_chgmask0;
    assign _1508 = _1506 == _619;
    assign _1509 = ~ _1508;
    assign _1496 = f_chgmask0 == _619;
    assign _1510 = _1496 | _1509;
    assign _1489 = _1485[7:0];
    assign _1487 = _1485[15:8];
    assign _1488 = f_pins_s ^ _1487;
    assign _1490 = _1488 & _1489;
    assign _1492 = _1490 == _619;
    assign _1473 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _7018 = f_beat_r == _866;
    assign _7019 = _7018 ? _289 : _1474;
    assign _7010 = f_beat_r + _904;
    assign _7012 = _1456 ? _863 : _7010;
    assign _7006 = _6968 ? _863 : f_beat_r;
    assign _7001 = f_policy == _3458;
    assign _7003 = _7001 ? _863 : f_beat_r;
    assign _2870 = f_changed_all & f_watch;
    assign _2872 = _2870 == _619;
    assign _2873 = ~ _2872;
    assign _2868 = ~ _2583;
    assign _2869 = f_in_eval & _2868;
    assign f_unexp_now = _2869 & _2873;
    assign _4526 = ~ f_amb_now;
    assign _4527 = _2867 & _4526;
    assign _4529 = _4527 ? _594 : _4525;
    assign _4530 = _2583 ? _4525 : _4529;
    assign _4525 = f_act_en ? _592 : _2865;
    assign _4523 = _552 == _3458;
    assign _4531 = _4523 ? _4530 : _4525;
    assign _160 = _4531;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2865 <= _592;
        else
            _2865 <= _160;
    end
    assign _2866 = ~ _2865;
    assign _6995 = { _3402,
                     _4581 };
    assign _6991 = _1564 & f_tick;
    assign _6990 = 15'b000000000000000;
    assign _6992 = { _6990,
                     _6991 };
    assign _6987 = 16'b0000000000000001;
    assign _6988 = f_clk0 + _6987;
    assign _6984 = f_clk0 == _3384;
    assign _6985 = ~ _6984;
    assign _6986 = f_tick & _6985;
    assign _6989 = _6986 ? _6988 : f_clk0;
    assign _6981 = f_ent_rst[0:0];
    assign _6982 = f_pre_fix & _6981;
    assign _6993 = _6982 ? _6992 : _6989;
    assign _6979 = f_a_rst[0:0];
    assign _1462 = f_pf_got == _3196;
    assign _1466 = _1462 & f_pf_infl;
    assign _1460 = f_pf_got[2:2];
    assign _1467 = _1460 | _1466;
    assign _1455 = f_pf_loc == _1454;
    assign _4721 = _4720 == f_pf_loc;
    assign _4722 = ~ _4721;
    assign _4698 = ~ f_pf_on;
    assign _4723 = _4698 | _4722;
    assign _1453 = 6'b000000;
    assign _162 = host_start_loc;
    assign _2410 = f_chgmask2 & f_multi_eff;
    assign _2412 = _2410 == _619;
    assign _2403 = _2355 == _3384;
    assign _2399 = _2355 == _2566;
    assign _2400 = _2399 & _2380;
    assign _2397 = _2268 == _2351;
    assign _2401 = _2397 | _2400;
    assign _2404 = _2267 ? _2403 : _2401;
    assign _2394 = _2023[3:0];
    assign _2396 = _2394 == _2800;
    assign _2405 = _2396 | _2404;
    assign _2392 = _2355 == _3384;
    assign _2388 = _2355 == _2566;
    assign _2389 = _2388 & _2380;
    assign _2386 = _2268 == _2351;
    assign _2390 = _2386 | _2389;
    assign _2393 = _2267 ? _2392 : _2390;
    assign _2384 = _2335 == _3384;
    assign _2379 = { _3402,
                     f_adjage2 };
    assign _2380 = _2265 < _2379;
    assign _2374 = _2335 == _2566;
    assign _2381 = _2374 & _2380;
    assign _2372 = _2268 == _2332;
    assign _2382 = _2372 | _2381;
    assign _2385 = _2267 ? _2384 : _2382;
    assign _2371 = _2059[104:103];
    always @* begin
        case (_2371)
        0:
            _2406 = vdd;
        1:
            _2406 = _2385;
        2:
            _2406 = _2393;
        default:
            _2406 = _2405;
        endcase
    end
    assign _2370 = ~ _1996;
    assign _2407 = _2370 | _2406;
    assign _2355 = _2059[57:42];
    assign _2357 = _2355 == _3384;
    assign _2345 = f_shadow2[89:74];
    assign _2343 = _289[89:74];
    assign _2342 = _1477[89:74];
    assign _2340 = f_beat_r == _3196;
    assign _2341 = f_in_fetch & _2340;
    assign _2344 = _2341 ? _2343 : _2342;
    assign _2346 = _1528 ? _2345 : _2344;
    assign _2347 = { gnd,
                     _2346 };
    assign _2348 = _2347 + _2328;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2351 <= _2518;
        else
            _2351 <= _2348;
    end
    assign _2352 = _2351 < _2268;
    assign _2353 = ~ _2352;
    assign _2335 = _2059[41:26];
    assign _2337 = _2335 == _2566;
    assign _2328 = { _2449,
                     _2327 };
    assign _2278 = f_shadow2[73:58];
    assign _2273 = _289[73:58];
    assign _2272 = _1477[73:58];
    assign _2270 = f_beat_r == _3196;
    assign _2271 = f_in_fetch & _2270;
    assign _2274 = _2271 ? _2273 : _2272;
    assign _2279 = _1528 ? _2278 : _2274;
    assign _2280 = { gnd,
                     _2279 };
    assign _2329 = _2280 + _2328;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2332 <= _2518;
        else
            _2332 <= _2329;
    end
    assign _2268 = { gnd,
                     _2265 };
    assign _2333 = _2268 < _2332;
    assign _2334 = ~ _2333;
    assign _2338 = _2334 | _2337;
    assign _2354 = _2338 & _2353;
    assign _2264 = _2059[25:24];
    always @* begin
        case (_2264)
        0:
            _2265 = f_clk0;
        1:
            _2265 = _1518;
        2:
            _2265 = _1521;
        default:
            _2265 = _1521;
        endcase
    end
    assign _2267 = _2265 == _3384;
    assign _2358 = _2267 ? _2357 : _2354;
    assign _2258 = f_changed_all & f_chgmask2;
    assign _2260 = _2258 == _619;
    assign _2261 = ~ _2260;
    assign _2257 = f_chgmask2 == _619;
    assign _2262 = _2257 | _2261;
    assign _2251 = _2059[7:0];
    assign _2249 = _2059[15:8];
    assign _2250 = f_pins_s ^ _2249;
    assign _2252 = _2250 & _2251;
    assign _2254 = _2252 == _619;
    assign _2255 = f_valid2 & _2254;
    assign _2263 = _2255 & _2262;
    assign _2359 = _2263 & _2358;
    assign _2369 = _2359 & _2368;
    assign _2408 = _2369 & _2407;
    assign _2409 = f_in_eval & _2408;
    assign _2413 = _2409 & _2412;
    assign f_fire2 = _2413 & _2080;
    assign _2587 = f_fire2 ? _3458 : _2809;
    assign _2079 = f_policy == _2837;
    assign _2069 = f_valid3 ? f_chgmask3 : _619;
    assign _2063 = f_valid2 ? f_chgmask2 : _619;
    assign _2057 = f_valid1 ? f_chgmask1 : _619;
    assign _2051 = f_valid0 ? f_chgmask0 : _619;
    assign _2052 = f_watch | _2051;
    assign _2058 = _2052 | _2057;
    assign _2064 = _2058 | _2063;
    assign f_relevant = _2064 | _2069;
    assign _2071 = f_multi_eff & f_relevant;
    assign _2073 = _2071 == _619;
    assign _2074 = ~ _2073;
    assign f_amb_now = f_in_eval & _2074;
    assign _2076 = ~ f_amb_now;
    assign _2080 = _2076 | _2079;
    assign _2043 = f_changed & f_chg_now;
    assign _4536 = f_changed & f_chg_now;
    assign _4537 = _2042 | _4536;
    assign _4533 = _552 == _3458;
    assign _4535 = _4533 ? _619 : _2042;
    assign _4532 = _552 == _2837;
    assign _4538 = _4532 ? _4537 : _4535;
    assign _4540 = _546 ? _619 : _4538;
    assign _163 = _4540;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2042 <= _619;
        else
            _2042 <= _163;
    end
    assign f_multi_eff = _2042 | _2043;
    assign _2243 = f_chgmask1 & f_multi_eff;
    assign _2245 = _2243 == _619;
    assign _2236 = _2188 == _3384;
    assign _2232 = _2188 == _2566;
    assign _2233 = _2232 & _2213;
    assign _2230 = _2101 == _2184;
    assign _2234 = _2230 | _2233;
    assign _2237 = _2100 ? _2236 : _2234;
    assign _2021 = 16'b1010110011100001;
    assign _4545 = _2023[10:10];
    assign _4544 = _2023[12:12];
    assign _4546 = _4544 ^ _4545;
    assign _4543 = _2023[13:13];
    assign _4547 = _4543 ^ _4546;
    assign _4542 = _2023[15:15];
    assign _4548 = _4542 ^ _4547;
    assign _4541 = _2023[14:0];
    assign _4549 = { _4541,
                     _4548 };
    assign _164 = _4549;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2023 <= _2021;
        else
            _2023 <= _164;
    end
    assign _2227 = _2023[3:0];
    assign _2229 = _2227 == _2800;
    assign _2238 = _2229 | _2237;
    assign _2225 = _2188 == _3384;
    assign _2221 = _2188 == _2566;
    assign _2222 = _2221 & _2213;
    assign _2219 = _2101 == _2184;
    assign _2223 = _2219 | _2222;
    assign _2226 = _2100 ? _2225 : _2223;
    assign _2217 = _2168 == _3384;
    assign _2212 = { _3402,
                     f_adjage1 };
    assign _2213 = _2098 < _2212;
    assign _2207 = _2168 == _2566;
    assign _2214 = _2207 & _2213;
    assign _2205 = _2101 == _2165;
    assign _2215 = _2205 | _2214;
    assign _2218 = _2100 ? _2217 : _2215;
    assign _2204 = _2053[104:103];
    always @* begin
        case (_2204)
        0:
            _2239 = vdd;
        1:
            _2239 = _2218;
        2:
            _2239 = _2226;
        default:
            _2239 = _2238;
        endcase
    end
    assign _166 = host_role;
    assign _4550 = _546 ? _166 : _1994;
    assign _167 = _4550;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1994 <= _2888;
        else
            _1994 <= _167;
    end
    assign _1996 = _1994 == _3458;
    assign _2203 = ~ _1996;
    assign _2240 = _2203 | _2239;
    assign _2188 = _2053[57:42];
    assign _2190 = _2188 == _3384;
    assign _2178 = f_shadow1[105:90];
    assign _2176 = _289[105:90];
    assign _2175 = _1480[105:90];
    assign _2173 = f_beat_r == _865;
    assign _2174 = f_in_fetch & _2173;
    assign _2177 = _2174 ? _2176 : _2175;
    assign _2179 = _1528 ? _2178 : _2177;
    assign _2180 = { gnd,
                     _2179 };
    assign _2181 = _2180 + _2161;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2184 <= _2518;
        else
            _2184 <= _2181;
    end
    assign _2185 = _2184 < _2101;
    assign _2186 = ~ _2185;
    assign _2168 = _2053[41:26];
    assign _2170 = _2168 == _2566;
    assign _2161 = { _2449,
                     _2160 };
    assign _2111 = f_shadow1[89:74];
    assign _2106 = _289[89:74];
    assign _2105 = _1480[89:74];
    assign _2103 = f_beat_r == _865;
    assign _2104 = f_in_fetch & _2103;
    assign _2107 = _2104 ? _2106 : _2105;
    assign _2112 = _1528 ? _2111 : _2107;
    assign _2113 = { gnd,
                     _2112 };
    assign _2162 = _2113 + _2161;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _2165 <= _2518;
        else
            _2165 <= _2162;
    end
    assign _2101 = { gnd,
                     _2098 };
    assign _2166 = _2101 < _2165;
    assign _2167 = ~ _2166;
    assign _2171 = _2167 | _2170;
    assign _2187 = _2171 & _2186;
    assign _4582 = { _3402,
                     _4581 };
    assign _4575 = _1564 & f_tick;
    assign _4576 = { _6990,
                     _4575 };
    assign _4572 = _1521 + _6987;
    assign _4568 = _1521 == _3384;
    assign _4569 = ~ _4568;
    assign _4570 = f_tick & _4569;
    assign _4573 = _4570 ? _4572 : _1521;
    assign _4565 = f_ent_rst[2:2];
    assign _4566 = f_pre_fix & _4565;
    assign _4577 = _4566 ? _4576 : _4573;
    assign _4560 = f_a_rst[2:2];
    assign _4561 = f_act_en & _4560;
    assign _4583 = _4561 ? _4582 : _4577;
    assign _4585 = _546 ? _2566 : _4583;
    assign _168 = _4585;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1521 <= _2566;
        else
            _1521 <= _168;
    end
    assign _2487 = _2457[0:0];
    assign _2489 = _2487 ? _1858 : _863;
    assign _2484 = _2457[1:1];
    assign _2486 = _2484 ? _1824 : _863;
    assign _2490 = _2486 < _2489;
    assign _2491 = _2490 ? _2489 : _2486;
    assign _2479 = _2457[2:2];
    assign _2481 = _2479 ? _1788 : _863;
    assign _2476 = _2457[3:3];
    assign _2478 = _2476 ? _1754 : _863;
    assign _2482 = _2478 < _2481;
    assign _2483 = _2482 ? _2481 : _2478;
    assign _2492 = _2483 < _2491;
    assign _2493 = _2492 ? _2491 : _2483;
    assign _2469 = _2457[4:4];
    assign _2471 = _2469 ? _1716 : _863;
    assign _2466 = _2457[5:5];
    assign _2468 = _2466 ? _1682 : _863;
    assign _2472 = _2468 < _2471;
    assign _2473 = _2472 ? _2471 : _2468;
    assign _2461 = _2457[6:6];
    assign _2463 = _2461 ? _1646 : _863;
    assign _4586 = f_pf_got[1:0];
    assign _4588 = _4586 == _2809;
    assign _4589 = f_pf_infl & _4588;
    assign _4590 = _4589 ? _289 : f_shadow3;
    assign _169 = _4590;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_shadow3 <= _1473;
        else
            f_shadow3 <= _169;
    end
    assign _2445 = f_pf_infl ? _289 : f_shadow3;
    assign _2456 = _2445[39:32];
    assign _2454 = _289[39:32];
    assign _2453 = _1474[39:32];
    assign _2451 = f_beat_r == _866;
    assign _2452 = f_in_fetch & _2451;
    assign _2455 = _2452 ? _2454 : _2453;
    assign _2457 = _1528 ? _2456 : _2455;
    assign _2458 = _2457[7:7];
    assign _2460 = _2458 ? _1612 : _863;
    assign _2464 = _2460 < _2463;
    assign _2465 = _2464 ? _2463 : _2460;
    assign _2474 = _2465 < _2473;
    assign _2475 = _2474 ? _2473 : _2465;
    assign _2494 = _2475 < _2493;
    assign _2495 = _2494 ? _2493 : _2475;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_adjage3 <= _863;
        else
            f_adjage3 <= _2495;
    end
    assign _2319 = _2289[0:0];
    assign _2321 = _2319 ? _1858 : _863;
    assign _2316 = _2289[1:1];
    assign _2318 = _2316 ? _1824 : _863;
    assign _2322 = _2318 < _2321;
    assign _2323 = _2322 ? _2321 : _2318;
    assign _2311 = _2289[2:2];
    assign _2313 = _2311 ? _1788 : _863;
    assign _2308 = _2289[3:3];
    assign _2310 = _2308 ? _1754 : _863;
    assign _2314 = _2310 < _2313;
    assign _2315 = _2314 ? _2313 : _2310;
    assign _2324 = _2315 < _2323;
    assign _2325 = _2324 ? _2323 : _2315;
    assign _2301 = _2289[4:4];
    assign _2303 = _2301 ? _1716 : _863;
    assign _2298 = _2289[5:5];
    assign _2300 = _2298 ? _1682 : _863;
    assign _2304 = _2300 < _2303;
    assign _2305 = _2304 ? _2303 : _2300;
    assign _2293 = _2289[6:6];
    assign _2295 = _2293 ? _1646 : _863;
    assign _2288 = f_shadow2[55:48];
    assign _2286 = _289[55:48];
    assign _4591 = f_pf_got[1:0];
    assign _4593 = _4591 == _3458;
    assign _4594 = f_pf_infl & _4593;
    assign _4595 = _4594 ? _289 : f_shadow2;
    assign _170 = _4595;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_shadow2 <= _1473;
        else
            f_shadow2 <= _170;
    end
    assign _4598 = f_beat_r == _3196;
    assign _4599 = _4598 ? _289 : _1477;
    assign _4600 = _1528 ? f_shadow2 : _4599;
    assign _4596 = _552 == _2837;
    assign _4601 = _4596 ? _4600 : _1477;
    assign _171 = _4601;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1477 <= _1473;
        else
            _1477 <= _171;
    end
    assign _2285 = _1477[55:48];
    assign _2283 = f_beat_r == _3196;
    assign _2284 = f_in_fetch & _2283;
    assign _2287 = _2284 ? _2286 : _2285;
    assign _2289 = _1528 ? _2288 : _2287;
    assign _2290 = _2289[7:7];
    assign _2292 = _2290 ? _1612 : _863;
    assign _2296 = _2292 < _2295;
    assign _2297 = _2296 ? _2295 : _2292;
    assign _2306 = _2297 < _2305;
    assign _2307 = _2306 ? _2305 : _2297;
    assign _2326 = _2307 < _2325;
    assign _2327 = _2326 ? _2325 : _2307;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_adjage2 <= _863;
        else
            f_adjage2 <= _2327;
    end
    assign _2152 = _2122[0:0];
    assign _2154 = _2152 ? _1858 : _863;
    assign _2149 = _2122[1:1];
    assign _2151 = _2149 ? _1824 : _863;
    assign _2155 = _2151 < _2154;
    assign _2156 = _2155 ? _2154 : _2151;
    assign _2144 = _2122[2:2];
    assign _2146 = _2144 ? _1788 : _863;
    assign _2141 = _2122[3:3];
    assign _2143 = _2141 ? _1754 : _863;
    assign _2147 = _2143 < _2146;
    assign _2148 = _2147 ? _2146 : _2143;
    assign _2157 = _2148 < _2156;
    assign _2158 = _2157 ? _2156 : _2148;
    assign _2134 = _2122[4:4];
    assign _2136 = _2134 ? _1716 : _863;
    assign _2131 = _2122[5:5];
    assign _2133 = _2131 ? _1682 : _863;
    assign _2137 = _2133 < _2136;
    assign _2138 = _2137 ? _2136 : _2133;
    assign _2126 = _2122[6:6];
    assign _2128 = _2126 ? _1646 : _863;
    assign _2121 = f_shadow1[71:64];
    assign _2119 = _289[71:64];
    assign _4602 = f_pf_got[1:0];
    assign _4604 = _4602 == _2837;
    assign _4605 = f_pf_infl & _4604;
    assign _4606 = _4605 ? _289 : f_shadow1;
    assign _172 = _4606;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_shadow1 <= _1473;
        else
            f_shadow1 <= _172;
    end
    assign _4609 = f_beat_r == _865;
    assign _4610 = _4609 ? _289 : _1480;
    assign _4611 = _1528 ? f_shadow1 : _4610;
    assign _4607 = _552 == _2837;
    assign _4612 = _4607 ? _4611 : _1480;
    assign _173 = _4612;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1480 <= _1473;
        else
            _1480 <= _173;
    end
    assign _2118 = _1480[71:64];
    assign _2116 = f_beat_r == _865;
    assign _2117 = f_in_fetch & _2116;
    assign _2120 = _2117 ? _2119 : _2118;
    assign _2122 = _1528 ? _2121 : _2120;
    assign _2123 = _2122[7:7];
    assign _2125 = _2123 ? _1612 : _863;
    assign _2129 = _2125 < _2128;
    assign _2130 = _2129 ? _2128 : _2125;
    assign _2139 = _2130 < _2138;
    assign _2140 = _2139 ? _2138 : _2130;
    assign _2159 = _2140 < _2158;
    assign _2160 = _2159 ? _2158 : _2140;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_adjage1 <= _863;
        else
            f_adjage1 <= _2160;
    end
    assign _1855 = _1564 & f_tick;
    assign _1856 = { _2888,
                     _1855 };
    assign _1852 = { _2888,
                     f_tick };
    assign _1849 = f_tage0 + _904;
    assign _4614 = _552 == _3458;
    assign _4616 = _4614 ? _863 : f_tage0;
    assign _4613 = _552 == _2837;
    assign _4617 = _4613 ? _1857 : _4616;
    assign _174 = _4617;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage0 <= _863;
        else
            f_tage0 <= _174;
    end
    assign _1844 = f_tage0 == _3190;
    assign _1845 = ~ _1844;
    assign _1839 = f_changed[0:0];
    assign _1846 = _1839 & _1845;
    assign _1847 = _1846 & f_tick;
    assign _1850 = _1847 ? _1849 : f_tage0;
    assign _1836 = f_changed[0:0];
    assign _1837 = ~ _1836;
    assign _1835 = f_chg_now[0:0];
    assign _1838 = _1835 & _1837;
    assign _1853 = _1838 ? _1852 : _1850;
    assign _1832 = f_changed[0:0];
    assign _1831 = f_chg_now[0:0];
    assign _1833 = _1831 | _1832;
    assign _1834 = f_pre_fix & _1833;
    assign _1857 = _1834 ? _1856 : _1853;
    assign _1828 = f_changed_all[0:0];
    assign _1829 = f_in_fetch & _1828;
    assign _1858 = _1829 ? _1857 : _863;
    assign _1826 = _1549[0:0];
    assign _1859 = _1826 ? _1858 : _863;
    assign _1821 = _1564 & f_tick;
    assign _1822 = { _2888,
                     _1821 };
    assign _1818 = { _2888,
                     f_tick };
    assign _1815 = f_tage1 + _904;
    assign _4619 = _552 == _3458;
    assign _4621 = _4619 ? _863 : f_tage1;
    assign _4618 = _552 == _2837;
    assign _4622 = _4618 ? _1823 : _4621;
    assign _175 = _4622;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage1 <= _863;
        else
            f_tage1 <= _175;
    end
    assign _1810 = f_tage1 == _3190;
    assign _1811 = ~ _1810;
    assign _1805 = f_changed[1:1];
    assign _1812 = _1805 & _1811;
    assign _1813 = _1812 & f_tick;
    assign _1816 = _1813 ? _1815 : f_tage1;
    assign _1802 = f_changed[1:1];
    assign _1803 = ~ _1802;
    assign _1801 = f_chg_now[1:1];
    assign _1804 = _1801 & _1803;
    assign _1819 = _1804 ? _1818 : _1816;
    assign _1798 = f_changed[1:1];
    assign _1797 = f_chg_now[1:1];
    assign _1799 = _1797 | _1798;
    assign _1800 = f_pre_fix & _1799;
    assign _1823 = _1800 ? _1822 : _1819;
    assign _1794 = f_changed_all[1:1];
    assign _1795 = f_in_fetch & _1794;
    assign _1824 = _1795 ? _1823 : _863;
    assign _1792 = _1549[1:1];
    assign _1825 = _1792 ? _1824 : _863;
    assign _1860 = _1825 < _1859;
    assign _1861 = _1860 ? _1859 : _1825;
    assign _1785 = _1564 & f_tick;
    assign _1786 = { _2888,
                     _1785 };
    assign _1782 = { _2888,
                     f_tick };
    assign _1779 = f_tage2 + _904;
    assign _4624 = _552 == _3458;
    assign _4626 = _4624 ? _863 : f_tage2;
    assign _4623 = _552 == _2837;
    assign _4627 = _4623 ? _1787 : _4626;
    assign _176 = _4627;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage2 <= _863;
        else
            f_tage2 <= _176;
    end
    assign _1774 = f_tage2 == _3190;
    assign _1775 = ~ _1774;
    assign _1769 = f_changed[2:2];
    assign _1776 = _1769 & _1775;
    assign _1777 = _1776 & f_tick;
    assign _1780 = _1777 ? _1779 : f_tage2;
    assign _1766 = f_changed[2:2];
    assign _1767 = ~ _1766;
    assign _1765 = f_chg_now[2:2];
    assign _1768 = _1765 & _1767;
    assign _1783 = _1768 ? _1782 : _1780;
    assign _1762 = f_changed[2:2];
    assign _1761 = f_chg_now[2:2];
    assign _1763 = _1761 | _1762;
    assign _1764 = f_pre_fix & _1763;
    assign _1787 = _1764 ? _1786 : _1783;
    assign _1758 = f_changed_all[2:2];
    assign _1759 = f_in_fetch & _1758;
    assign _1788 = _1759 ? _1787 : _863;
    assign _1756 = _1549[2:2];
    assign _1789 = _1756 ? _1788 : _863;
    assign _1751 = _1564 & f_tick;
    assign _1752 = { _2888,
                     _1751 };
    assign _1748 = { _2888,
                     f_tick };
    assign _1745 = f_tage3 + _904;
    assign _4629 = _552 == _3458;
    assign _4631 = _4629 ? _863 : f_tage3;
    assign _4628 = _552 == _2837;
    assign _4632 = _4628 ? _1753 : _4631;
    assign _177 = _4632;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage3 <= _863;
        else
            f_tage3 <= _177;
    end
    assign _1740 = f_tage3 == _3190;
    assign _1741 = ~ _1740;
    assign _1735 = f_changed[3:3];
    assign _1742 = _1735 & _1741;
    assign _1743 = _1742 & f_tick;
    assign _1746 = _1743 ? _1745 : f_tage3;
    assign _1732 = f_changed[3:3];
    assign _1733 = ~ _1732;
    assign _1731 = f_chg_now[3:3];
    assign _1734 = _1731 & _1733;
    assign _1749 = _1734 ? _1748 : _1746;
    assign _1728 = f_changed[3:3];
    assign _1727 = f_chg_now[3:3];
    assign _1729 = _1727 | _1728;
    assign _1730 = f_pre_fix & _1729;
    assign _1753 = _1730 ? _1752 : _1749;
    assign _1724 = f_changed_all[3:3];
    assign _1725 = f_in_fetch & _1724;
    assign _1754 = _1725 ? _1753 : _863;
    assign _1722 = _1549[3:3];
    assign _1755 = _1722 ? _1754 : _863;
    assign _1790 = _1755 < _1789;
    assign _1791 = _1790 ? _1789 : _1755;
    assign _1862 = _1791 < _1861;
    assign _1863 = _1862 ? _1861 : _1791;
    assign _1713 = _1564 & f_tick;
    assign _1714 = { _2888,
                     _1713 };
    assign _1710 = { _2888,
                     f_tick };
    assign _1707 = f_tage4 + _904;
    assign _4634 = _552 == _3458;
    assign _4636 = _4634 ? _863 : f_tage4;
    assign _4633 = _552 == _2837;
    assign _4637 = _4633 ? _1715 : _4636;
    assign _178 = _4637;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage4 <= _863;
        else
            f_tage4 <= _178;
    end
    assign _1702 = f_tage4 == _3190;
    assign _1703 = ~ _1702;
    assign _1697 = f_changed[4:4];
    assign _1704 = _1697 & _1703;
    assign _1705 = _1704 & f_tick;
    assign _1708 = _1705 ? _1707 : f_tage4;
    assign _1694 = f_changed[4:4];
    assign _1695 = ~ _1694;
    assign _1693 = f_chg_now[4:4];
    assign _1696 = _1693 & _1695;
    assign _1711 = _1696 ? _1710 : _1708;
    assign _1690 = f_changed[4:4];
    assign _1689 = f_chg_now[4:4];
    assign _1691 = _1689 | _1690;
    assign _1692 = f_pre_fix & _1691;
    assign _1715 = _1692 ? _1714 : _1711;
    assign _1686 = f_changed_all[4:4];
    assign _1687 = f_in_fetch & _1686;
    assign _1716 = _1687 ? _1715 : _863;
    assign _1684 = _1549[4:4];
    assign _1717 = _1684 ? _1716 : _863;
    assign _1679 = _1564 & f_tick;
    assign _1680 = { _2888,
                     _1679 };
    assign _1676 = { _2888,
                     f_tick };
    assign _1673 = f_tage5 + _904;
    assign _4639 = _552 == _3458;
    assign _4641 = _4639 ? _863 : f_tage5;
    assign _4638 = _552 == _2837;
    assign _4642 = _4638 ? _1681 : _4641;
    assign _179 = _4642;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage5 <= _863;
        else
            f_tage5 <= _179;
    end
    assign _1668 = f_tage5 == _3190;
    assign _1669 = ~ _1668;
    assign _1663 = f_changed[5:5];
    assign _1670 = _1663 & _1669;
    assign _1671 = _1670 & f_tick;
    assign _1674 = _1671 ? _1673 : f_tage5;
    assign _1660 = f_changed[5:5];
    assign _1661 = ~ _1660;
    assign _1659 = f_chg_now[5:5];
    assign _1662 = _1659 & _1661;
    assign _1677 = _1662 ? _1676 : _1674;
    assign _1656 = f_changed[5:5];
    assign _1655 = f_chg_now[5:5];
    assign _1657 = _1655 | _1656;
    assign _1658 = f_pre_fix & _1657;
    assign _1681 = _1658 ? _1680 : _1677;
    assign _1652 = f_changed_all[5:5];
    assign _1653 = f_in_fetch & _1652;
    assign _1682 = _1653 ? _1681 : _863;
    assign _1650 = _1549[5:5];
    assign _1683 = _1650 ? _1682 : _863;
    assign _1718 = _1683 < _1717;
    assign _1719 = _1718 ? _1717 : _1683;
    assign _1643 = _1564 & f_tick;
    assign _1644 = { _2888,
                     _1643 };
    assign _1640 = { _2888,
                     f_tick };
    assign _1637 = f_tage6 + _904;
    assign _4644 = _552 == _3458;
    assign _4646 = _4644 ? _863 : f_tage6;
    assign _4643 = _552 == _2837;
    assign _4647 = _4643 ? _1645 : _4646;
    assign _180 = _4647;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage6 <= _863;
        else
            f_tage6 <= _180;
    end
    assign _1632 = f_tage6 == _3190;
    assign _1633 = ~ _1632;
    assign _1627 = f_changed[6:6];
    assign _1634 = _1627 & _1633;
    assign _1635 = _1634 & f_tick;
    assign _1638 = _1635 ? _1637 : f_tage6;
    assign _1624 = f_changed[6:6];
    assign _1625 = ~ _1624;
    assign _1623 = f_chg_now[6:6];
    assign _1626 = _1623 & _1625;
    assign _1641 = _1626 ? _1640 : _1638;
    assign _1620 = f_changed[6:6];
    assign _1619 = f_chg_now[6:6];
    assign _1621 = _1619 | _1620;
    assign _1622 = f_pre_fix & _1621;
    assign _1645 = _1622 ? _1644 : _1641;
    assign _1616 = f_changed_all[6:6];
    assign _1617 = f_in_fetch & _1616;
    assign _1646 = _1617 ? _1645 : _863;
    assign _1614 = _1549[6:6];
    assign _1647 = _1614 ? _1646 : _863;
    assign _1609 = _1564 & f_tick;
    assign _1610 = { _2888,
                     _1609 };
    assign _1606 = { _2888,
                     f_tick };
    assign _1603 = f_tage7 + _904;
    assign _4649 = _552 == _3458;
    assign _4651 = _4649 ? _863 : f_tage7;
    assign _4648 = _552 == _2837;
    assign _4652 = _4648 ? _1611 : _4651;
    assign _181 = _4652;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tage7 <= _863;
        else
            f_tage7 <= _181;
    end
    assign _1586 = f_tage7 == _3190;
    assign _1587 = ~ _1586;
    assign _1581 = f_changed[7:7];
    assign _1588 = _1581 & _1587;
    assign _1601 = _1588 & f_tick;
    assign _1604 = _1601 ? _1603 : f_tage7;
    assign _1578 = f_changed[7:7];
    assign _1579 = ~ _1578;
    assign _1577 = f_chg_now[7:7];
    assign _1580 = _1577 & _1579;
    assign _1607 = _1580 ? _1606 : _1604;
    assign _1574 = f_changed[7:7];
    assign _1573 = f_chg_now[7:7];
    assign _1575 = _1573 | _1574;
    assign _1576 = f_pre_fix & _1575;
    assign _1611 = _1576 ? _1610 : _1607;
    assign _1552 = f_changed_all[7:7];
    assign _1553 = f_in_fetch & _1552;
    assign _1612 = _1553 ? _1611 : _863;
    assign _1548 = f_shadow0[87:80];
    assign _1546 = _289[87:80];
    assign _4659 = f_shadow0[63:0];
    assign _4658 = _1483[63:0];
    assign _4660 = _1468 ? _4659 : _4658;
    assign _4657 = f_shadow0[127:64];
    assign _4661 = { _4657,
                     _4660 };
    assign _4655 = f_beat_r == _904;
    assign _4656 = _4655 ? _289 : _1483;
    assign _4662 = _1528 ? _4661 : _4656;
    assign _4653 = _552 == _2837;
    assign _4663 = _4653 ? _4662 : _1483;
    assign _182 = _4663;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1483 <= _1473;
        else
            _1483 <= _182;
    end
    assign _1545 = _1483[87:80];
    assign _1543 = f_beat_r == _904;
    assign _1544 = f_in_fetch & _1543;
    assign _1547 = _1544 ? _1546 : _1545;
    assign _1549 = _1528 ? _1548 : _1547;
    assign _1550 = _1549[7:7];
    assign _1613 = _1550 ? _1612 : _863;
    assign _1648 = _1613 < _1647;
    assign _1649 = _1648 ? _1647 : _1613;
    assign _1720 = _1649 < _1719;
    assign _1721 = _1720 ? _1719 : _1649;
    assign _1864 = _1721 < _1863;
    assign _1865 = _1864 ? _1863 : _1721;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_adjage0 <= _863;
        else
            f_adjage0 <= _1865;
    end
    always @* begin
        case (f_winner)
        0:
            _4579 = f_adjage0;
        1:
            _4579 = f_adjage1;
        2:
            _4579 = f_adjage2;
        default:
            _4579 = f_adjage3;
        endcase
    end
    assign _4581 = f_entry_now ? _863 : _4579;
    assign _6933 = { _3402,
                     _4581 };
    assign _6929 = _1564 & f_tick;
    assign _6930 = { _6990,
                     _6929 };
    assign _6926 = _1518 + _6987;
    assign _6922 = _1518 == _3384;
    assign _6923 = ~ _6922;
    assign _1598 = 9'b111111111;
    assign _1599 = _1591 == _1598;
    assign _1596 = 6'b111111;
    assign _1595 = _1591[5:0];
    assign _1597 = _1595 == _1596;
    assign _1590 = 9'b000000000;
    assign _4664 = 9'b000000001;
    assign _4665 = _1591 + _4664;
    assign _4667 = _546 ? _1590 : _4665;
    assign _183 = _4667;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1591 <= _1590;
        else
            _1591 <= _183;
    end
    assign _1592 = _1591[2:0];
    assign _1594 = _1592 == _3190;
    always @* begin
        case (_1560)
        0:
            f_tick = vdd;
        1:
            f_tick = _1594;
        2:
            f_tick = _1597;
        default:
            f_tick = _1599;
        endcase
    end
    assign _6924 = f_tick & _6923;
    assign _6927 = _6924 ? _6926 : _1518;
    assign _4669 = _2583 ? _4555 : _863;
    assign _4670 = f_in_eval ? _4669 : f_ent_rst;
    assign _4672 = _546 ? _3190 : _4670;
    assign _184 = _4672;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_ent_rst <= _863;
        else
            f_ent_rst <= _184;
    end
    assign _6919 = f_ent_rst[1:1];
    assign _1567 = _1566[63:62];
    assign _1569 = _1567 == _2888;
    assign _1570 = ~ _1569;
    assign _1565 = _186 & _1468;
    assign _1571 = _1565 & _1570;
    assign _1560 = _1559[63:62];
    assign _1562 = _1560 == _2888;
    assign _1563 = ~ _1562;
    assign _1557 = f_beat_r == _865;
    assign _186 = host_pre_entry;
    assign _1555 = _186 & f_in_fetch;
    assign _1558 = _1555 & _1557;
    assign _1564 = _1558 & _1563;
    assign f_pre_fix = _1564 | _1571;
    assign _6920 = f_pre_fix & _6919;
    assign _6931 = _6920 ? _6930 : _6927;
    assign _4726 = f_pf_got + _904;
    assign _4727 = f_pf_infl ? _4726 : f_pf_got;
    assign _4729 = _4724 ? _863 : _4727;
    assign _4730 = _4676 ? _863 : _4729;
    assign _187 = _4730;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pf_got <= _863;
        else
            f_pf_got <= _187;
    end
    assign _6912 = f_pf_got[1:0];
    assign _6914 = _6912 == _2888;
    assign _6901 = _1456 & f_fetch_rd;
    assign _5898 = f_pf_n[2:2];
    assign _5899 = ~ _5898;
    assign _5893 = ~ _5892;
    assign _5887 = f_pkt_tx_req1 | _5886;
    assign _5888 = ~ _5887;
    assign _5864 = f_pkt_tx_req0 | _5059;
    assign _5865 = ~ _5864;
    assign _6897 = f_pkt_gh & _6044;
    assign _6895 = f_pkt_g1 & _5886;
    assign _5055 = ~ _5054;
    assign _5050 = ~ _5049;
    assign _6877 = ~ _654;
    assign _6878 = _481 & _6877;
    assign _6879 = _6878 | _1233;
    assign _6882 = _6879 ? _2837 : _3458;
    assign _6870 = ~ _1255;
    assign _6871 = _1247 & _6870;
    assign _6872 = _683 | _6871;
    assign _6873 = _6872 | _6862;
    assign _6875 = _6873 ? _3458 : _6869;
    assign _6856 = g_run_0 + _904;
    assign _6853 = g_run_0 + _904;
    assign _6849 = vdd == g_last_0;
    assign _6847 = g_run_0 == _863;
    assign _6848 = ~ _6847;
    assign _6850 = _6848 & _6849;
    assign _6854 = _6850 ? _6853 : _904;
    assign _6845 = _441 == _3458;
    assign _6857 = _6845 ? _6856 : _6854;
    assign _6858 = _6857 == _197;
    assign _6839 = g_run_0 + _904;
    assign _6835 = gnd == g_last_0;
    assign _6833 = g_run_0 == _863;
    assign _6834 = ~ _6833;
    assign _6836 = _6834 & _6835;
    assign _6840 = _6836 ? _6839 : _904;
    assign _6831 = _441 == _3458;
    assign _6842 = _6831 ? _863 : _6840;
    assign _6843 = _6842 == _197;
    assign _6859 = _894 ? _6858 : _6843;
    assign _6860 = _871 & _6859;
    assign _6861 = ~ _6860;
    assign _6826 = 6'b000001;
    assign _6827 = g_left_0 == _6826;
    assign _6825 = g_left_0 == _1453;
    assign _6828 = _5653 ? _6827 : _6825;
    assign _6820 = g_cnt_0 + _6987;
    assign _6821 = _6820 == _1208;
    assign _6818 = g_cnt_0 == _1208;
    assign _6822 = _1210 ? _6821 : _6818;
    assign _6816 = ~ _903;
    assign _6817 = _846 & _6816;
    assign _6823 = _6817 & _6822;
    assign _6829 = _6823 & _6828;
    assign _6862 = _6829 & _6861;
    assign _6864 = _6862 ? _2809 : _6815;
    assign _6866 = _903 ? _2888 : _6864;
    assign _6812 = _1255 ? _6810 : _2809;
    assign _6806 = _675 & _673;
    assign _6808 = _6806 ? _3458 : g_mode_0;
    assign _6810 = _1235 ? _3458 : _6808;
    assign _6813 = _1247 ? _6812 : _6810;
    assign _6815 = _861 ? _2888 : _6813;
    assign _810 = _804 == _2566;
    assign _807 = _725 == _804;
    assign _798 = _468[15:2];
    assign _799 = { _2888,
                    _798 };
    assign _795 = _468[15:1];
    assign _796 = { _592,
                    _795 };
    assign _800 = _796 + _799;
    assign _792 = _468[15:1];
    assign _793 = { _592,
                    _792 };
    assign _790 = _481 & _677;
    assign _801 = _790 ? _800 : _793;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _804 <= _2566;
        else
            _804 <= _801;
    end
    assign _805 = g_ph_0 == _804;
    assign _789 = ~ _788;
    assign _806 = _789 & _805;
    assign _781 = ~ g_hoff_0;
    assign _758 = _755[17:0];
    assign _754 = 19'b0000000000000000000;
    assign _752 = _689 + _691;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _755 <= _754;
        else
            _755 <= _752;
    end
    assign _756 = _755[18:18];
    assign _757 = ~ _756;
    assign _759 = { _757,
                    _758 };
    assign _750 = _742[17:0];
    assign _748 = _742[18:18];
    assign _749 = ~ _748;
    assign _751 = { _749,
                    _750 };
    assign _760 = _751 < _759;
    assign _745 = _742[17:0];
    assign _740 = ~ _720;
    assign _739 = ~ _738;
    assign _741 = _739 & _740;
    assign _735 = { gnd,
                    g_ph_0 };
    assign _728 = g_ph_0 == _2566;
    assign _729 = { _728,
                    _728 };
    assign _730 = { _729,
                    _729 };
    assign _731 = { _730,
                    _730 };
    assign _732 = { _731,
                    _731 };
    assign _733 = { _732,
                    _728 };
    assign _726 = { gnd,
                    _725 };
    assign _734 = _726 | _733;
    assign _719 = ~ _718;
    assign _6802 = ~ g_hoff_0;
    assign _6799 = _675 & _673;
    assign _6800 = _6799 & _677;
    assign _6801 = _6800 ? _718 : g_hoff_0;
    assign _784 = _768 < g_ph_0;
    assign _785 = ~ _784;
    assign _725 = g_ph_0 - _6987;
    assign _6785 = g_ph_0 + _6987;
    assign _6786 = _788 ? _6785 : g_ph_0;
    assign _6787 = _782 ? _725 : _6786;
    assign _6789 = _680 ? _2566 : _6787;
    assign _6791 = _6789 + _6987;
    assign _4762 = _4758 == _2518;
    assign _4754 = { gnd,
                     _468 };
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4757 <= _2518;
        else
            _4757 <= _4754;
    end
    assign _4749 = 17'b00000000000000001;
    assign _4748 = { gnd,
                     _468 };
    assign _4750 = _4748 - _4749;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4753 <= _2518;
        else
            _4753 <= _4750;
    end
    assign _189 = host_lane0_div_frac;
    assign _4766 = { gnd,
                     _189 };
    assign _4768 = _4767[7:0];
    assign _4769 = _4764 ? _4768 : _4739;
    assign _4770 = _4736 ? _4769 : _4739;
    assign _4772 = _646 ? _619 : _4770;
    assign _190 = _4772;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4739 <= _619;
        else
            _4739 <= _190;
    end
    assign _4765 = { gnd,
                     _4739 };
    assign _4767 = _4765 + _4766;
    assign _4773 = _4767[8:8];
    assign _4774 = _4764 ? _4773 : g_extra;
    assign _4775 = _4736 ? _4774 : g_extra;
    assign _4777 = _646 ? _592 : _4775;
    assign _191 = _4777;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_extra <= _592;
        else
            g_extra <= _191;
    end
    assign _4758 = g_extra ? _4757 : _4753;
    assign _4744 = { gnd,
                     g_ph_0 };
    assign _4759 = _4744 == _4758;
    assign _4742 = ~ _788;
    assign _4741 = ~ _782;
    assign _4743 = _4741 & _4742;
    assign _4760 = _4743 & _4759;
    assign _4763 = _680 ? _4762 : _4760;
    assign _4740 = ~ _654;
    assign _4764 = _4740 & _4763;
    assign _6793 = _4764 ? _2566 : _6791;
    assign _4735 = ~ _654;
    assign _6782 = ~ _3303;
    assign _6775 = _5054 ? _594 : _5049;
    assign _3113 = ~ _3089;
    assign _842 = f_strobes[7:7];
    assign _841 = f_strobes[6:6];
    assign _840 = f_strobes[5:5];
    assign _839 = f_strobes[4:4];
    assign _838 = f_strobes[3:3];
    assign _837 = f_strobes[2:2];
    assign _836 = f_strobes[1:1];
    assign _4374 = ~ _1362;
    assign _4367 = _1363 & _4366;
    assign _4778 = _4367 ? _1371 : g_ck_slot;
    assign _4360 = _1124 | _1346;
    assign _4361 = _4360 | _915;
    assign _4362 = _4361 | _913;
    assign _4780 = _4362 ? _592 : _4778;
    assign _192 = _4780;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_ck_slot <= _592;
        else
            g_ck_slot <= _192;
    end
    assign _4365 = ~ _395;
    assign _194 = host_lane1_ck_en;
    assign _4363 = ~ _452;
    assign _4364 = _4363 & _194;
    assign _4366 = _4364 & _4365;
    assign _4368 = _4366 & _920;
    assign _4372 = _4368 & g_ck_slot;
    assign _4373 = _4372 & _1108;
    assign f_strobe1 = _4373 & _4374;
    assign _4396 = ~ _1246;
    assign _4389 = _1247 & _4388;
    assign _6750 = _4389 ? _1255 : g_ck_slot_0;
    assign _5027 = _1255 ? _5026 : _4783;
    assign _5028 = _1247 ? _5027 : _4783;
    assign _195 = _5028;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4783 <= _592;
        else
            _4783 <= _195;
    end
    assign _6737 = ~ _5026;
    assign _6735 = ~ f_lane0_out;
    assign _6736 = _5026 ? f_lane0_out : _6735;
    always @* begin
        case (_470)
        0:
            _6738 = _5026;
        1:
            _6738 = _6736;
        2:
            _6738 = _6737;
        default:
            _6738 = _5026;
        endcase
    end
    assign _197 = host_lane0_stuff_len;
    assign _6719 = g_run_0 + _904;
    assign _6720 = _894 ? _6719 : _863;
    assign _6715 = g_run_0 + _904;
    assign _6711 = _894 == g_last_0;
    assign _6709 = g_run_0 == _863;
    assign _6710 = ~ _6709;
    assign _6712 = _6710 & _6711;
    assign _6716 = _6712 ? _6715 : _904;
    assign _6707 = _441 == _3458;
    assign _6721 = _6707 ? _6720 : _6716;
    assign _6722 = _903 ? _6705 : _6721;
    assign _6701 = g_run_0 + _904;
    assign _6702 = _5026 ? _6701 : _863;
    assign _6697 = g_run_0 + _904;
    assign _5023 = _5015[7:7];
    assign _5022 = _5015[6:6];
    assign _5021 = _5015[5:5];
    assign _5020 = _5015[4:4];
    assign _5019 = _5015[3:3];
    assign _5018 = _5015[2:2];
    assign _5017 = _5015[1:1];
    assign _5013 = _5005[7:7];
    assign _5012 = _5005[6:6];
    assign _5011 = _5005[5:5];
    assign _5010 = _5005[4:4];
    assign _5009 = _5005[3:3];
    assign _5008 = _5005[2:2];
    assign _5007 = _5005[1:1];
    assign _5062 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5064 = _5036 ? _592 : _5062;
    assign _5066 = _5034 ? _592 : _5064;
    assign _198 = _5066;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5054 <= _592;
        else
            _5054 <= _198;
    end
    assign _5070 = _5054 ? _640 : _5069;
    assign _199 = _5070;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5069 <= _619;
        else
            _5069 <= _199;
    end
    assign _200 = _5069;
    assign _4792 = ~ _481;
    assign _4793 = _483 & _4792;
    assign _5002 = _4793 ? _200 : _5001;
    assign _201 = _5049;
    assign _3088 = ~ _201;
    assign _6511 = _403 + _6826;
    assign _6509 = _403 - _6826;
    assign _6512 = _4806 ? _6511 : _6509;
    assign _1280 = _403 == _2804;
    assign _4805 = ~ _1280;
    assign _4802 = ~ _401;
    assign _203 = host_tx_push;
    assign _4803 = _203 & _4802;
    assign _6505 = _6137 ? _1310 : _592;
    assign _1390 = _385 & _452;
    assign _1391 = ~ _1390;
    assign _1384 = ~ g_rx_push;
    assign _1378 = g_bitpos + _904;
    assign _1373 = ~ _1139;
    assign g_tx_bit = _1363 & _1371;
    assign _1374 = g_tx_bit & _1373;
    assign _1375 = _1374 & g_data_left;
    assign _1376 = _1335 | _1375;
    assign _1379 = _1376 ? _1378 : g_bitpos;
    assign _1381 = _1379 == _863;
    assign _1382 = ~ _1381;
    assign _1347 = _1346 & _452;
    assign _1383 = _1347 & _1382;
    assign _1385 = _1383 & _1384;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1388 <= _592;
        else
            _1388 <= _1385;
    end
    assign _1340 = g_bitpos == _3190;
    assign _1331 = g_cnt[5:0];
    assign _1332 = _1331 < _218;
    assign _1333 = ~ _1332;
    assign _1327 = g_cnt[15:6];
    assign _1329 = _1327 == _3399;
    assign _1330 = ~ _1329;
    assign _1334 = _1330 | _1333;
    assign _6493 = ~ _923;
    assign _6494 = _452 & _6493;
    assign _6495 = _6494 | _1349;
    assign _6498 = _6495 ? _2837 : _3458;
    assign _6486 = ~ _1371;
    assign _6487 = _1363 & _6486;
    assign _6488 = _952 | _6487;
    assign _6489 = _6488 | _6478;
    assign _6491 = _6489 ? _3458 : _6485;
    assign _6472 = g_run + _904;
    assign _6469 = g_run + _904;
    assign _6465 = vdd == g_last;
    assign _6463 = g_run == _863;
    assign _6464 = ~ _6463;
    assign _6466 = _6464 & _6465;
    assign _6470 = _6466 ? _6469 : _904;
    assign _6461 = _375 == _3458;
    assign _6473 = _6461 ? _6472 : _6470;
    assign _6474 = _6473 == _211;
    assign _6455 = g_run + _904;
    assign _6451 = gnd == g_last;
    assign _6449 = g_run == _863;
    assign _6450 = ~ _6449;
    assign _6452 = _6450 & _6451;
    assign _6456 = _6452 ? _6455 : _904;
    assign _6447 = _375 == _3458;
    assign _6458 = _6447 ? _863 : _6456;
    assign _6459 = _6458 == _211;
    assign _6475 = _1157 ? _6474 : _6459;
    assign _6476 = _1134 & _6475;
    assign _6477 = ~ _6476;
    assign _6443 = g_left == _6826;
    assign _6441 = g_left == _1453;
    assign _6444 = _5582 ? _6443 : _6441;
    assign _6436 = g_cnt + _6987;
    assign _6437 = _6436 == _1324;
    assign _6434 = g_cnt == _1324;
    assign _6438 = _1326 ? _6437 : _6434;
    assign _6432 = ~ _1166;
    assign _6433 = _1109 & _6432;
    assign _6439 = _6433 & _6438;
    assign _6445 = _6439 & _6444;
    assign _6478 = _6445 & _6477;
    assign _6480 = _6478 ? _2809 : _6431;
    assign _6482 = _1166 ? _2888 : _6480;
    assign _6428 = _1371 ? _6426 : _2809;
    assign _6422 = _944 & _942;
    assign _6424 = _6422 ? _3458 : g_mode;
    assign _6426 = _1351 ? _3458 : _6424;
    assign _6429 = _1363 ? _6428 : _6426;
    assign _5109 = _1371 ? _5108 : _5073;
    assign _5110 = _1363 ? _5109 : _5073;
    assign _204 = _5110;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5073 <= _592;
        else
            _5073 <= _204;
    end
    assign _5122 = ~ _5108;
    assign _5120 = ~ f_lane1_out;
    assign _5121 = _5108 ? f_lane1_out : _5120;
    always @* begin
        case (_393)
        0:
            _5123 = _5108;
        1:
            _5123 = _5121;
        2:
            _5123 = _5122;
        default:
            _5123 = _5108;
        endcase
    end
    assign _5124 = _1371 ? _5123 : _594;
    assign _5125 = _1363 ? _5124 : f_lane1_out;
    assign _5117 = ~ _1362;
    assign _5114 = _393 == _3458;
    assign _5111 = ~ _452;
    assign _5112 = _920 & _5111;
    assign _5115 = _5112 & _5114;
    assign _5116 = _5115 & _1108;
    assign _5118 = _5116 & _5117;
    assign _5126 = _5118 ? _5073 : _5125;
    assign _5128 = _1124 ? _594 : _5126;
    assign _5130 = _1346 ? _594 : _5128;
    assign _5132 = _915 ? _594 : _5130;
    assign _5134 = _913 ? _594 : _5132;
    assign _205 = _5134;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _205;
    end
    assign _1122 = _935 == f_lane1_out;
    assign _1123 = ~ _1122;
    assign _1076 = _1070 == _2566;
    assign _1073 = _991 == _1070;
    assign _1064 = _389[15:2];
    assign _1065 = { _2888,
                     _1064 };
    assign _1061 = _389[15:1];
    assign _1062 = { _592,
                     _1061 };
    assign _1066 = _1062 + _1065;
    assign _1058 = _389[15:1];
    assign _1059 = { _592,
                     _1058 };
    assign _1056 = _452 & _946;
    assign _1067 = _1056 ? _1066 : _1059;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1070 <= _2566;
        else
            _1070 <= _1067;
    end
    assign _1071 = g_ph == _1070;
    assign _1055 = ~ _1054;
    assign _1072 = _1055 & _1071;
    assign _1047 = ~ g_hoff;
    assign _1024 = _1021[17:0];
    assign _1018 = _958 + _960;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1021 <= _754;
        else
            _1021 <= _1018;
    end
    assign _1022 = _1021[18:18];
    assign _1023 = ~ _1022;
    assign _1025 = { _1023,
                     _1024 };
    assign _1016 = _1008[17:0];
    assign _1014 = _1008[18:18];
    assign _1015 = ~ _1014;
    assign _1017 = { _1015,
                     _1016 };
    assign _1026 = _1017 < _1025;
    assign _1011 = _1008[17:0];
    assign _1006 = ~ _986;
    assign _1005 = ~ _1004;
    assign _1007 = _1005 & _1006;
    assign _1001 = { gnd,
                     g_ph };
    assign _994 = g_ph == _2566;
    assign _995 = { _994,
                    _994 };
    assign _996 = { _995,
                    _995 };
    assign _997 = { _996,
                    _996 };
    assign _998 = { _997,
                    _997 };
    assign _999 = { _998,
                    _994 };
    assign _992 = { gnd,
                    _991 };
    assign _1000 = _992 | _999;
    assign _985 = ~ _984;
    assign _6418 = ~ g_hoff;
    assign _6415 = _944 & _942;
    assign _6416 = _6415 & _946;
    assign _6417 = _6416 ? _984 : g_hoff;
    assign _1050 = _1034 < g_ph;
    assign _1051 = ~ _1050;
    assign _991 = g_ph - _6987;
    assign _6401 = g_ph + _6987;
    assign _6402 = _1054 ? _6401 : g_ph;
    assign _6403 = _1048 ? _991 : _6402;
    assign _6405 = _949 ? _2566 : _6403;
    assign _6407 = _6405 + _6987;
    assign _5166 = _5162 == _2518;
    assign _5158 = { gnd,
                     _389 };
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5161 <= _2518;
        else
            _5161 <= _5158;
    end
    assign _5152 = { gnd,
                     _389 };
    assign _5154 = _5152 - _4749;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5157 <= _2518;
        else
            _5157 <= _5154;
    end
    assign _207 = host_lane1_div_frac;
    assign _5170 = { gnd,
                     _207 };
    assign _5172 = _5171[7:0];
    assign _5173 = _5168 ? _5172 : _5143;
    assign _5174 = _5140 ? _5173 : _5143;
    assign _5176 = _915 ? _619 : _5174;
    assign _208 = _5176;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5143 <= _619;
        else
            _5143 <= _208;
    end
    assign _5169 = { gnd,
                     _5143 };
    assign _5171 = _5169 + _5170;
    assign _5177 = _5171[8:8];
    assign _5178 = _5168 ? _5177 : g_extra_0;
    assign _5179 = _5140 ? _5178 : g_extra_0;
    assign _5181 = _915 ? _592 : _5179;
    assign _209 = _5181;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_extra_0 <= _592;
        else
            g_extra_0 <= _209;
    end
    assign _5162 = g_extra_0 ? _5161 : _5157;
    assign _5148 = { gnd,
                     g_ph };
    assign _5163 = _5148 == _5162;
    assign _5146 = ~ _1054;
    assign _5145 = ~ _1048;
    assign _5147 = _5145 & _5146;
    assign _5164 = _5147 & _5163;
    assign _5167 = _949 ? _5166 : _5164;
    assign _5144 = ~ _923;
    assign _5168 = _5144 & _5167;
    assign _6409 = _5168 ? _2566 : _6407;
    assign _5139 = ~ _923;
    assign _6398 = ~ _3279;
    assign _6391 = _5881 ? _594 : _5876;
    assign _3120 = ~ _3100;
    assign _3094 = g_bitpos == _863;
    assign _211 = host_lane1_stuff_len;
    assign _6380 = g_run + _904;
    assign _6381 = _1157 ? _6380 : _863;
    assign _6376 = g_run + _904;
    assign _6372 = _1157 == g_last;
    assign _6370 = g_run == _863;
    assign _6371 = ~ _6370;
    assign _6373 = _6371 & _6372;
    assign _6377 = _6373 ? _6376 : _904;
    assign _6368 = _375 == _3458;
    assign _6382 = _6368 ? _6381 : _6377;
    assign _6383 = _1166 ? _6366 : _6382;
    assign _6362 = g_run + _904;
    assign _6363 = _5108 ? _6362 : _863;
    assign _6358 = g_run + _904;
    assign _6354 = _5108 == g_last;
    assign _6352 = g_run == _863;
    assign _6353 = ~ _6352;
    assign _6355 = _6353 & _6354;
    assign _6359 = _6355 ? _6358 : _904;
    assign _6350 = _375 == _3458;
    assign _6364 = _6350 ? _6363 : _6359;
    assign _5200 = _5199 ? _5197 : g_lim;
    assign _5201 = g_len_cap ? _5200 : g_lim;
    assign _212 = _5201;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_lim <= _619;
        else
            g_lim <= _212;
    end
    assign _1323 = { _619,
                     g_lim };
    assign _214 = host_lane1_frame_bits;
    assign _5192 = g_sr[3:0];
    assign _216 = host_lane1_len_max;
    assign _5193 = _216 < _5192;
    assign _5194 = _5193 ? _216 : _5192;
    assign _5196 = { _592,
                     _5194,
                     _863 };
    assign _218 = host_lane1_skip;
    assign _5187 = { _2888,
                     _218 };
    assign _5197 = _5187 + _5196;
    assign _5198 = { _619,
                     _5197 };
    assign _5199 = _5198 < _214;
    assign _5222 = _5199 ? _594 : g_len_known;
    assign _5208 = g_cnt[5:0];
    assign _5209 = _5208 == _359;
    assign _5204 = g_cnt[15:6];
    assign _5206 = _5204 == _3399;
    assign _5202 = ~ _361;
    assign _220 = host_lane1_len_en;
    assign _5203 = _220 & _5202;
    assign _5207 = _5203 & _5206;
    assign _5210 = _5207 & _5209;
    assign _5212 = _5210 ? _594 : g_len_cap;
    assign _5213 = _1326 ? _5212 : g_len_cap;
    assign _5214 = _1311 ? _5213 : g_len_cap;
    assign _5215 = _1166 ? g_len_cap : _5214;
    assign _5216 = _1109 ? _5215 : g_len_cap;
    assign _5218 = g_len_cap ? _592 : _5216;
    assign _5220 = _915 ? _592 : _5218;
    assign _221 = _5220;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_len_cap <= _592;
        else
            g_len_cap <= _221;
    end
    assign _5223 = g_len_cap ? _5222 : g_len_known;
    assign _5225 = _915 ? _592 : _5223;
    assign _222 = _5225;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_len_known <= _592;
        else
            g_len_known <= _222;
    end
    assign _1324 = g_len_known ? _1323 : _214;
    assign _6342 = g_cnt + _6987;
    assign _6343 = _1326 ? _6342 : _6340;
    assign _6344 = _1311 ? _6343 : _6340;
    assign _6317 = _1166 ? _6316 : _1157;
    assign _5105 = _5097[7:7];
    assign _5104 = _5097[6:6];
    assign _5103 = _5097[5:5];
    assign _5102 = _5097[4:4];
    assign _5101 = _5097[3:3];
    assign _5100 = _5097[2:2];
    assign _5099 = _5097[1:1];
    assign _5095 = _5087[7:7];
    assign _5094 = _5087[6:6];
    assign _5093 = _5087[5:5];
    assign _5092 = _5087[4:4];
    assign _5091 = _5087[3:3];
    assign _5090 = _5087[2:2];
    assign _5089 = _5087[1:1];
    assign _639 = _289[127:120];
    assign _638 = _289[119:112];
    assign _637 = _289[111:104];
    assign _636 = _289[103:96];
    assign _635 = _289[95:88];
    assign _634 = _289[87:80];
    assign _633 = _289[79:72];
    assign _632 = _289[71:64];
    assign _631 = _289[63:56];
    assign _630 = _289[55:48];
    assign _629 = _289[47:40];
    assign _628 = _289[39:32];
    assign _627 = _289[31:24];
    assign _626 = _289[23:16];
    assign _625 = _289[15:8];
    assign _6026 = f_pkt_g0 | f_pkt_g1;
    assign _6034 = _6026 | f_pkt_gh;
    assign _6025 = f_fetch_rd | f_sweeping;
    assign _6035 = _6025 | _6034;
    assign _6036 = _6035 | _5900;
    assign _6020 = f_store_we | f_rmw_go;
    assign _224 = host_rec_wdata;
    assign _6016 = _289[7:0];
    assign _6013 = _5921[3:0];
    assign _6015 = _6013 == _2800;
    assign _6017 = _6015 ? _5941 : _6016;
    assign _6011 = _289[15:8];
    assign _6008 = _5921[3:0];
    assign _6010 = _6008 == _4003;
    assign _6012 = _6010 ? _5941 : _6011;
    assign _6006 = _289[23:16];
    assign _6004 = 4'b0010;
    assign _6003 = _5921[3:0];
    assign _6005 = _6003 == _6004;
    assign _6007 = _6005 ? _5941 : _6006;
    assign _6001 = _289[31:24];
    assign _5999 = 4'b0011;
    assign _5998 = _5921[3:0];
    assign _6000 = _5998 == _5999;
    assign _6002 = _6000 ? _5941 : _6001;
    assign _5996 = _289[39:32];
    assign _5994 = 4'b0100;
    assign _5993 = _5921[3:0];
    assign _5995 = _5993 == _5994;
    assign _5997 = _5995 ? _5941 : _5996;
    assign _5991 = _289[47:40];
    assign _5989 = 4'b0101;
    assign _5988 = _5921[3:0];
    assign _5990 = _5988 == _5989;
    assign _5992 = _5990 ? _5941 : _5991;
    assign _5986 = _289[55:48];
    assign _5984 = 4'b0110;
    assign _5983 = _5921[3:0];
    assign _5985 = _5983 == _5984;
    assign _5987 = _5985 ? _5941 : _5986;
    assign _5981 = _289[63:56];
    assign _5979 = 4'b0111;
    assign _5978 = _5921[3:0];
    assign _5980 = _5978 == _5979;
    assign _5982 = _5980 ? _5941 : _5981;
    assign _5976 = _289[71:64];
    assign _5973 = _5921[3:0];
    assign _5975 = _5973 == _2645;
    assign _5977 = _5975 ? _5941 : _5976;
    assign _5971 = _289[79:72];
    assign _5969 = 4'b1001;
    assign _5968 = _5921[3:0];
    assign _5970 = _5968 == _5969;
    assign _5972 = _5970 ? _5941 : _5971;
    assign _5966 = _289[87:80];
    assign _5964 = 4'b1010;
    assign _5963 = _5921[3:0];
    assign _5965 = _5963 == _5964;
    assign _5967 = _5965 ? _5941 : _5966;
    assign _5961 = _289[95:88];
    assign _5959 = 4'b1011;
    assign _5958 = _5921[3:0];
    assign _5960 = _5958 == _5959;
    assign _5962 = _5960 ? _5941 : _5961;
    assign _5956 = _289[103:96];
    assign _5954 = 4'b1100;
    assign _5953 = _5921[3:0];
    assign _5955 = _5953 == _5954;
    assign _5957 = _5955 ? _5941 : _5956;
    assign _5951 = _289[111:104];
    assign _5949 = 4'b1101;
    assign _5948 = _5921[3:0];
    assign _5950 = _5948 == _5949;
    assign _5952 = _5950 ? _5941 : _5951;
    assign _5946 = _289[119:112];
    assign _5944 = 4'b1110;
    assign _5943 = _5921[3:0];
    assign _5945 = _5943 == _5944;
    assign _5947 = _5945 ? _5941 : _5946;
    assign _226 = host_pkt_wdata;
    assign _5233 = _5229 ? _226 : _5232;
    assign _227 = _5233;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5232 <= _619;
        else
            _5232 <= _227;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5237 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _229 = _5237;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pkt_wd1 <= _619;
        else
            f_pkt_wd1 <= _229;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _5241 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _231 = _5241;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pkt_wd0 <= _619;
        else
            f_pkt_wd0 <= _231;
    end
    always @* begin
        case (_3264)
        0:
            _5941 = f_pkt_wd0;
        1:
            _5941 = f_pkt_wd1;
        2:
            _5941 = _5232;
        default:
            _5941 = _5232;
        endcase
    end
    assign _5940 = _289[127:120];
    assign _5938 = 4'b1111;
    assign _5937 = _5921[3:0];
    assign _5939 = _5937 == _5938;
    assign _5942 = _5939 ? _5941 : _5940;
    assign _6018 = { _5942,
                     _5947,
                     _5952,
                     _5957,
                     _5962,
                     _5967,
                     _5972,
                     _5977,
                     _5982,
                     _5987,
                     _5992,
                     _5997,
                     _6002,
                     _6007,
                     _6012,
                     _6017 };
    assign _6019 = f_store_we ? _224 : _6018;
    always @(posedge _507) begin
        if (_6020)
            _6021[_5936] <= _6019;
    end
    assign _5931 = f_pf_n[1:0];
    assign _5930 = f_beat_r[1:0];
    assign _5932 = _1456 ? _5931 : _5930;
    assign f_beat = { gnd,
                      _5932 };
    assign _5934 = f_beat[1:0];
    assign _5935 = { _1454,
                     _5934 };
    assign _5244 = 13'b0000000000001;
    assign _5245 = f_sw_cnt + _5244;
    assign _5243 = _4406 ? _3402 : f_sw_cnt;
    assign _5246 = f_sweeping ? _5245 : _5243;
    assign _232 = _5246;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_sw_cnt <= _3402;
        else
            f_sw_cnt <= _232;
    end
    assign _5928 = f_sw_cnt[11:4];
    assign _234 = host_rec_waddr;
    assign _5924 = f_pf_n[1:0];
    assign _4717 = _4699 ? _4678 : _4682;
    assign _4716 = _4702 ? _4687 : _4692;
    assign _4718 = _4713 ? _4717 : _4716;
    assign _4714 = _4702 | _4704;
    assign _4713 = _4699 | _4700;
    assign _4715 = _4713 | _4714;
    assign _4719 = _4715 ? _4718 : _4692;
    assign _4710 = _4681 ? _4678 : _4682;
    assign _4709 = _4690 ? _4687 : _4692;
    assign _4711 = _4706 ? _4710 : _4709;
    assign _4707 = _4690 | _4695;
    assign _4706 = _4681 | _4685;
    assign _4708 = _4706 | _4707;
    assign _4712 = _4708 ? _4711 : _4692;
    assign _2531 = _2065[62:62];
    assign _2530 = _2528 == _2800;
    assign _2532 = _2530 & _2531;
    assign _2533 = _2532 & f_tx_last;
    assign _2534 = ~ _2533;
    assign _2528 = _2065[61:58];
    always @* begin
        case (_2528)
        0:
            _2535 = _2534;
        1:
            _2535 = _1909;
        2:
            _2535 = _1913;
        3:
            _2535 = _1917;
        4:
            _2535 = f_tx_empty;
        5:
            _2535 = _1278;
        6:
            _2535 = f_flag6;
        7:
            _2535 = f_match_a;
        8:
            _2535 = _683;
        9:
            _2535 = _1186;
        10:
            _2535 = _1189;
        11:
            _2535 = _1192;
        12:
            _2535 = _952;
        13:
            _2535 = f_flag13;
        14:
            _2535 = _1983;
        default:
            _2535 = f_flag15;
        endcase
    end
    assign _2536 = _2535 ^ _2531;
    assign _4692 = _2065[110:105];
    assign _4693 = _4692 == _1454;
    assign _4694 = ~ _4693;
    assign f_valid3 = _2065[111:111];
    assign _4695 = f_valid3 & _4694;
    assign _4704 = _4695 & _2536;
    assign _2363 = _2059[62:62];
    assign _2362 = _2360 == _2800;
    assign _2364 = _2362 & _2363;
    assign _2365 = _2364 & f_tx_last;
    assign _2366 = ~ _2365;
    assign _2360 = _2059[61:58];
    always @* begin
        case (_2360)
        0:
            _2367 = _2366;
        1:
            _2367 = _1909;
        2:
            _2367 = _1913;
        3:
            _2367 = _1917;
        4:
            _2367 = f_tx_empty;
        5:
            _2367 = _1278;
        6:
            _2367 = f_flag6;
        7:
            _2367 = f_match_a;
        8:
            _2367 = _683;
        9:
            _2367 = _1186;
        10:
            _2367 = _1189;
        11:
            _2367 = _1192;
        12:
            _2367 = _952;
        13:
            _2367 = f_flag13;
        14:
            _2367 = _1983;
        default:
            _2367 = f_flag15;
        endcase
    end
    assign _2368 = _2367 ^ _2363;
    assign _4687 = _2059[110:105];
    assign _4688 = _4687 == _1454;
    assign _4689 = ~ _4688;
    assign f_valid2 = _2059[111:111];
    assign _4690 = f_valid2 & _4689;
    assign _4702 = _4690 & _2368;
    assign _2196 = _2053[62:62];
    assign _2195 = _2193 == _2800;
    assign _2197 = _2195 & _2196;
    assign _2198 = _2197 & f_tx_last;
    assign _2199 = ~ _2198;
    assign _2193 = _2053[61:58];
    always @* begin
        case (_2193)
        0:
            _2200 = _2199;
        1:
            _2200 = _1909;
        2:
            _2200 = _1913;
        3:
            _2200 = _1917;
        4:
            _2200 = f_tx_empty;
        5:
            _2200 = _1278;
        6:
            _2200 = f_flag6;
        7:
            _2200 = f_match_a;
        8:
            _2200 = _683;
        9:
            _2200 = _1186;
        10:
            _2200 = _1189;
        11:
            _2200 = _1192;
        12:
            _2200 = _952;
        13:
            _2200 = f_flag13;
        14:
            _2200 = _1983;
        default:
            _2200 = f_flag15;
        endcase
    end
    assign _2201 = _2200 ^ _2196;
    assign _4682 = _2053[110:105];
    assign _4683 = _4682 == _1454;
    assign _4684 = ~ _4683;
    assign _4685 = f_valid1 & _4684;
    assign _4700 = _4685 & _2201;
    assign _236 = host_match_b;
    assign _1984 = f_rx_sr ^ _236;
    assign _1985 = _1984 & _263;
    assign _1987 = _1985 == _619;
    assign _5250 = _1166 ? _594 : _5248;
    assign _5248 = _1124 ? _594 : _1182;
    assign _5251 = _1109 ? _5250 : _5248;
    assign _5253 = _915 ? _592 : _5251;
    assign _5255 = _913 ? _592 : _5253;
    assign _237 = _5255;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1182 <= _592;
        else
            _1182 <= _237;
    end
    assign f_flag15 = _267 ? _1987 : _1182;
    assign _5545 = _5274[7:0];
    assign _5546 = _5545 == _5344;
    assign _5511 = _5274[7:0];
    assign _5512 = _5511 + _5344;
    assign _5513 = { _619,
                     _5512 };
    assign _5507 = 16'b1010000000000001;
    assign _5505 = _5499[15:1];
    assign _5506 = { _592,
                     _5505 };
    assign _5508 = _5506 ^ _5507;
    assign _5502 = _5499[15:1];
    assign _5503 = { _592,
                     _5502 };
    assign _5495 = _5489[15:1];
    assign _5496 = { _592,
                     _5495 };
    assign _5498 = _5496 ^ _5507;
    assign _5492 = _5489[15:1];
    assign _5493 = { _592,
                     _5492 };
    assign _5485 = _5479[15:1];
    assign _5486 = { _592,
                     _5485 };
    assign _5488 = _5486 ^ _5507;
    assign _5482 = _5479[15:1];
    assign _5483 = { _592,
                     _5482 };
    assign _5475 = _5469[15:1];
    assign _5476 = { _592,
                     _5475 };
    assign _5478 = _5476 ^ _5507;
    assign _5472 = _5469[15:1];
    assign _5473 = { _592,
                     _5472 };
    assign _5465 = _5459[15:1];
    assign _5466 = { _592,
                     _5465 };
    assign _5468 = _5466 ^ _5507;
    assign _5462 = _5459[15:1];
    assign _5463 = { _592,
                     _5462 };
    assign _5455 = _5449[15:1];
    assign _5456 = { _592,
                     _5455 };
    assign _5458 = _5456 ^ _5507;
    assign _5452 = _5449[15:1];
    assign _5453 = { _592,
                     _5452 };
    assign _5445 = _5439[15:1];
    assign _5446 = { _592,
                     _5445 };
    assign _5448 = _5446 ^ _5507;
    assign _5442 = _5439[15:1];
    assign _5443 = { _592,
                     _5442 };
    assign _5435 = _5429[15:1];
    assign _5436 = { _592,
                     _5435 };
    assign _5438 = _5436 ^ _5507;
    assign _5432 = _5429[15:1];
    assign _5433 = { _592,
                     _5432 };
    assign _5428 = { _619,
                     _5344 };
    assign _5429 = _5274 ^ _5428;
    assign _5430 = _5429[0:0];
    assign _5439 = _5430 ? _5438 : _5433;
    assign _5440 = _5439[0:0];
    assign _5449 = _5440 ? _5448 : _5443;
    assign _5450 = _5449[0:0];
    assign _5459 = _5450 ? _5458 : _5453;
    assign _5460 = _5459[0:0];
    assign _5469 = _5460 ? _5468 : _5463;
    assign _5470 = _5469[0:0];
    assign _5479 = _5470 ? _5478 : _5473;
    assign _5480 = _5479[0:0];
    assign _5489 = _5480 ? _5488 : _5483;
    assign _5490 = _5489[0:0];
    assign _5499 = _5490 ? _5498 : _5493;
    assign _5500 = _5499[0:0];
    assign _5509 = _5500 ? _5508 : _5503;
    assign _5423 = 8'b00000111;
    assign _5420 = _5415[6:0];
    assign _5422 = { _5420,
                     _592 };
    assign _5424 = _5422 ^ _5423;
    assign _5417 = _5415[6:0];
    assign _5419 = { _5417,
                     _592 };
    assign _5410 = _5405[6:0];
    assign _5412 = { _5410,
                     _592 };
    assign _5414 = _5412 ^ _5423;
    assign _5407 = _5405[6:0];
    assign _5409 = { _5407,
                     _592 };
    assign _5400 = _5395[6:0];
    assign _5402 = { _5400,
                     _592 };
    assign _5404 = _5402 ^ _5423;
    assign _5397 = _5395[6:0];
    assign _5399 = { _5397,
                     _592 };
    assign _5390 = _5385[6:0];
    assign _5392 = { _5390,
                     _592 };
    assign _5394 = _5392 ^ _5423;
    assign _5387 = _5385[6:0];
    assign _5389 = { _5387,
                     _592 };
    assign _5380 = _5375[6:0];
    assign _5382 = { _5380,
                     _592 };
    assign _5384 = _5382 ^ _5423;
    assign _5377 = _5375[6:0];
    assign _5379 = { _5377,
                     _592 };
    assign _5370 = _5365[6:0];
    assign _5372 = { _5370,
                     _592 };
    assign _5374 = _5372 ^ _5423;
    assign _5367 = _5365[6:0];
    assign _5369 = { _5367,
                     _592 };
    assign _5360 = _5355[6:0];
    assign _5362 = { _5360,
                     _592 };
    assign _5364 = _5362 ^ _5423;
    assign _5357 = _5355[6:0];
    assign _5359 = { _5357,
                     _592 };
    assign _5350 = _5345[6:0];
    assign _5352 = { _5350,
                     _592 };
    assign _5354 = _5352 ^ _5423;
    assign _5347 = _5345[6:0];
    assign _5349 = { _5347,
                     _592 };
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5343 <= _619;
        else
            _5343 <= _5340;
    end
    assign _5277 = _244[2:2];
    assign _5344 = _5277 ? _5343 : f_eng_d;
    assign _5276 = _5274[7:0];
    assign _5345 = _5276 ^ _5344;
    assign _5346 = _5345[7:7];
    assign _5355 = _5346 ? _5354 : _5349;
    assign _5356 = _5355[7:7];
    assign _5365 = _5356 ? _5364 : _5359;
    assign _5366 = _5365[7:7];
    assign _5375 = _5366 ? _5374 : _5369;
    assign _5376 = _5375[7:7];
    assign _5385 = _5376 ? _5384 : _5379;
    assign _5386 = _5385[7:7];
    assign _5395 = _5386 ? _5394 : _5389;
    assign _5396 = _5395[7:7];
    assign _5405 = _5396 ? _5404 : _5399;
    assign _5406 = _5405[7:7];
    assign _5415 = _5406 ? _5414 : _5409;
    assign _5416 = _5415[7:7];
    assign _5425 = _5416 ? _5424 : _5419;
    assign _5426 = { _619,
                     _5425 };
    assign _5270 = _5256 == _3458;
    assign _5273 = _5270 ? _3384 : _2566;
    assign _5517 = _5256 == _2888;
    assign _5519 = _5517 ? _2566 : _5273;
    assign _5515 = _5265 ? _5514 : _604;
    assign _5520 = _5259 ? _5519 : _5515;
    assign _238 = _5520;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _604 <= _2566;
        else
            _604 <= _238;
    end
    assign _5536 = _5265 ? _592 : _5268;
    assign _5532 = f_w_rx_pin[2:2];
    assign _5530 = f_w_rx_op == _2888;
    assign _5531 = _2583 & _5530;
    assign _5533 = _5531 & _5532;
    assign _5528 = _5527 | _339;
    assign _5534 = _5528 | _5533;
    assign _5538 = _5534 ? _594 : _5536;
    assign _5540 = _5259 ? _592 : _5538;
    assign _239 = _5540;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5268 <= _592;
        else
            _5268 <= _239;
    end
    assign _5274 = _5268 ? _5273 : _604;
    always @* begin
        case (_5256)
        0:
            _5514 = _5274;
        1:
            _5514 = _5426;
        2:
            _5514 = _5509;
        default:
            _5514 = _5513;
        endcase
    end
    assign _5544 = _5514 == _2566;
    assign _5542 = _5256 == _2809;
    assign _5547 = _5542 ? _5546 : _5544;
    assign _5261 = f_act_en & _3077;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5264 <= _592;
        else
            _5264 <= _5261;
    end
    assign _5260 = _244[2:2];
    assign _5265 = _5260 ? _5264 : f_eng_push;
    assign _5548 = _5265 ? _5547 : _1982;
    assign _5256 = _244[1:0];
    assign _5258 = _5256 == _2888;
    assign _5259 = _546 | _5258;
    assign _5550 = _5259 ? _592 : _5548;
    assign _240 = _5550;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1982 <= _592;
        else
            _1982 <= _240;
    end
    assign _5553 = _1311 ? _5552 : g_sr;
    assign _5554 = _1166 ? g_sr : _5553;
    assign _5555 = _1109 ? _5554 : g_sr;
    assign _5557 = _915 ? _2566 : _5555;
    assign _241 = _5557;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_sr <= _2566;
        else
            g_sr <= _241;
    end
    assign _5551 = g_sr[14:0];
    assign _5552 = { _5551,
                     _1157 };
    assign _5559 = _5552 ^ _249;
    assign _5560 = _5559 & _247;
    assign _5562 = _5560 == _2566;
    assign _5558 = ~ _361;
    assign _5563 = _5558 & _5562;
    assign _5565 = _5563 ? _594 : _1179;
    assign _5566 = _1311 ? _5565 : _1179;
    assign _5567 = _1166 ? _1179 : _5566;
    assign _5568 = _1109 ? _5567 : _1179;
    assign _5570 = _915 ? _592 : _5568;
    assign _5572 = _913 ? _592 : _5570;
    assign _242 = _5572;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1179 <= _592;
        else
            _1179 <= _242;
    end
    assign _244 = host_crc_cfg;
    assign _1976 = _244[1:0];
    assign _1978 = _1976 == _2888;
    assign _1979 = ~ _1978;
    assign _1983 = _1979 ? _1982 : _1179;
    assign _5573 = _2618 ? _5335 : f_prev_rx;
    assign _5575 = _546 ? _619 : _5573;
    assign _245 = _5575;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_prev_rx <= _619;
        else
            f_prev_rx <= _245;
    end
    assign _1970 = ~ f_prev_rx;
    assign _1971 = f_rx_sr ^ _1970;
    assign _1972 = _1971 & _263;
    assign _1974 = _1972 == _619;
    assign _247 = host_lane1_sync_mask;
    assign _249 = host_lane1_sync;
    assign _5608 = g_crc[31:16];
    assign _5609 = _5608 ^ _249;
    assign _5610 = _5609 & _247;
    assign _5612 = _5610 == _2566;
    assign _5583 = _1157 == _5078;
    assign _5584 = ~ _5583;
    assign _5586 = _5582 ? _5585 : g_crc_bad;
    assign _5587 = _1311 ? _5586 : g_crc_bad;
    assign _5588 = _1166 ? g_crc_bad : _5587;
    assign _5589 = _1109 ? _5588 : g_crc_bad;
    assign _5591 = _915 ? _592 : _5589;
    assign _250 = _5591;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_crc_bad <= _592;
        else
            g_crc_bad <= _250;
    end
    assign _5585 = g_crc_bad | _5584;
    assign _5602 = ~ _5585;
    assign _5601 = g_left == _6826;
    assign _5603 = _5601 ? _5602 : _1176;
    assign _5604 = _5582 ? _5603 : _1176;
    assign _5605 = _1311 ? _5604 : _1176;
    assign _5606 = _1166 ? _1176 : _5605;
    assign _5607 = _1109 ? _5606 : _1176;
    assign _5595 = ~ _913;
    assign _5593 = ~ _915;
    assign _5592 = g_rx_push & _361;
    assign _5594 = _5592 & _5593;
    assign _5596 = _5594 & _5595;
    assign _251 = _5596;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_resid_chk <= _592;
        else
            g_resid_chk <= _251;
    end
    assign _5613 = g_resid_chk ? _5612 : _5607;
    assign _5615 = _915 ? _592 : _5613;
    assign _5617 = _913 ? _592 : _5615;
    assign _252 = _5617;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1176 <= _592;
        else
            _1176 <= _252;
    end
    assign f_flag13 = _267 ? _1974 : _1176;
    assign _5621 = _903 ? _594 : _5619;
    assign _5619 = _861 ? _594 : _1192;
    assign _5622 = _846 ? _5621 : _5619;
    assign _5624 = _646 ? _592 : _5622;
    assign _5626 = _644 ? _592 : _5624;
    assign _253 = _5626;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1192 <= _592;
        else
            _1192 <= _253;
    end
    assign _5633 = _5632 ^ _258;
    assign _5634 = _5633 & _256;
    assign _5636 = _5634 == _2566;
    assign _5627 = ~ _429;
    assign _5637 = _5627 & _5636;
    assign _5639 = _5637 ? _594 : _1189;
    assign _5640 = _1195 ? _5639 : _1189;
    assign _5641 = _903 ? _1189 : _5640;
    assign _5642 = _846 ? _5641 : _1189;
    assign _5644 = _646 ? _592 : _5642;
    assign _5646 = _644 ? _592 : _5644;
    assign _254 = _5646;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1189 <= _592;
        else
            _1189 <= _254;
    end
    assign _256 = host_lane0_sync_mask;
    assign _258 = host_lane0_sync;
    assign _5679 = g_crc_0[31:16];
    assign _5680 = _5679 ^ _258;
    assign _5681 = _5680 & _256;
    assign _5683 = _5681 == _2566;
    assign _5654 = _894 == _4788;
    assign _5655 = ~ _5654;
    assign _5657 = _5653 ? _5656 : g_crc_bad_0;
    assign _5658 = _1195 ? _5657 : g_crc_bad_0;
    assign _5659 = _903 ? g_crc_bad_0 : _5658;
    assign _5660 = _846 ? _5659 : g_crc_bad_0;
    assign _5662 = _646 ? _592 : _5660;
    assign _259 = _5662;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_crc_bad_0 <= _592;
        else
            g_crc_bad_0 <= _259;
    end
    assign _5656 = g_crc_bad_0 | _5655;
    assign _5673 = ~ _5656;
    assign _5672 = g_left_0 == _6826;
    assign _5674 = _5672 ? _5673 : _1186;
    assign _5675 = _5653 ? _5674 : _1186;
    assign _5676 = _1195 ? _5675 : _1186;
    assign _5677 = _903 ? _1186 : _5676;
    assign _5678 = _846 ? _5677 : _1186;
    assign _5666 = ~ _644;
    assign _5664 = ~ _646;
    assign _5663 = g_rx_push_0 & _429;
    assign _5665 = _5663 & _5664;
    assign _5667 = _5665 & _5666;
    assign _260 = _5667;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_resid_chk_0 <= _592;
        else
            g_resid_chk_0 <= _260;
    end
    assign _5684 = g_resid_chk_0 ? _5683 : _5678;
    assign _5686 = _646 ? _592 : _5684;
    assign _5688 = _644 ? _592 : _5686;
    assign _261 = _5688;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1186 <= _592;
        else
            _1186 <= _261;
    end
    assign _263 = host_match_mask;
    assign _1962 = 8'b11111110;
    assign _1963 = _267 ? _263 : _1962;
    assign _265 = host_match_addr;
    assign _1958 = _265[6:0];
    assign _1959 = { _1958,
                     gnd };
    assign _267 = host_match8;
    assign _1960 = _267 ? _265 : _1959;
    assign _1961 = f_rx_sr ^ _1960;
    assign _1964 = _1961 & _1963;
    assign f_match_a = _1964 == _619;
    assign _1954 = _1940[7:7];
    assign _1952 = _1940[6:6];
    assign _1950 = _1940[5:5];
    assign _1948 = _1940[4:4];
    assign _1946 = _1940[3:3];
    assign _1944 = _1940[2:2];
    assign _1942 = _1940[1:1];
    assign _5703 = f_w_rx_op == _3458;
    assign _5701 = f_w_rx_op == _2837;
    assign _5704 = _5701 | _5703;
    assign _5705 = _2583 & _5704;
    assign _5752 = _5705 ? _5751 : _619;
    assign _5754 = _5699 ? _619 : _5752;
    assign _268 = _5754;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1940 <= _619;
        else
            _1940 <= _268;
    end
    assign _1941 = _1940[0:0];
    assign _1943 = _1941 ^ _1942;
    assign _1945 = _1943 ^ _1944;
    assign _1947 = _1945 ^ _1946;
    assign _1949 = _1947 ^ _1948;
    assign _1951 = _1949 ^ _1950;
    assign _1953 = _1951 ^ _1952;
    assign _1955 = _1953 ^ _1954;
    assign _5695 = f_w_rx_pin[1:1];
    assign _5694 = f_w_rx_op == _2809;
    assign _5696 = _5694 & _5695;
    assign _5691 = f_w_rx_pin[2:2];
    assign _5690 = f_w_rx_op == _2888;
    assign _5692 = _5690 & _5691;
    assign _5697 = _5692 | _5696;
    assign _5698 = _2583 & _5697;
    assign _5699 = _546 | _5698;
    assign _5756 = _5699 ? _592 : _1956;
    assign _269 = _5756;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1937 <= _592;
        else
            _1937 <= _269;
    end
    assign _1956 = _1937 ^ _1955;
    assign _1933 = f_rx_sr[7:7];
    assign _1931 = f_rx_sr[6:6];
    assign _1929 = f_rx_sr[5:5];
    assign _1927 = f_rx_sr[4:4];
    assign _1925 = f_rx_sr[3:3];
    assign _1923 = f_rx_sr[2:2];
    assign _1921 = f_rx_sr[1:1];
    assign _1920 = f_rx_sr[0:0];
    assign _1922 = _1920 ^ _1921;
    assign _1924 = _1922 ^ _1923;
    assign _1926 = _1924 ^ _1925;
    assign _1928 = _1926 ^ _1927;
    assign _1930 = _1928 ^ _1929;
    assign _1932 = _1930 ^ _1931;
    assign _1934 = _1932 ^ _1933;
    assign _271 = host_par_run;
    assign f_flag6 = _271 ? _1956 : _1934;
    assign _5794 = f_rx_used + _6826;
    assign _5792 = f_rx_used - _6826;
    assign _5795 = _4070 ? _5794 : _5792;
    assign _5788 = f_rx_rc - _6826;
    assign _5789 = _4084 ? _5788 : f_rx_rc;
    assign _5784 = ~ _339;
    assign _5778 = ~ f_eng_push;
    assign _5779 = _5527 & _5778;
    assign _5767 = _5527 & f_eng_push;
    assign _5766 = _5765 | _5527;
    assign _5768 = _2628 ? _5767 : _5766;
    assign _5761 = ~ _2628;
    assign _5762 = _5761 & _5527;
    assign _5769 = f_eng_wait ? _5768 : _5762;
    assign _5758 = ~ f_eng_push;
    assign _5757 = ~ f_eng_wait;
    assign _5759 = _5757 & _5758;
    assign _5760 = _339 | _5759;
    assign _5771 = _5760 ? _592 : _5769;
    assign _272 = _5771;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5765 <= _592;
        else
            _5765 <= _272;
    end
    assign _5780 = _5765 | _5779;
    assign _5777 = f_eng_wait & _2628;
    assign _5781 = _5777 & _5780;
    assign _5774 = ~ f_eng_push;
    assign _5775 = _5774 | _2628;
    assign _5523 = f_w_rx_pin[1:1];
    assign _5521 = ~ f_entry_now;
    assign _5522 = _2601 & _5521;
    assign _5524 = _5522 & _5523;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5527 <= _592;
        else
            _5527 <= _5524;
    end
    assign _5772 = ~ f_eng_wait;
    assign _5773 = _5772 & _5527;
    assign _5776 = _5773 & _5775;
    assign _5782 = _5776 | _5781;
    assign _273 = _5782;
    assign _5785 = _273 & _5784;
    assign _5783 = ~ _337;
    assign _5786 = _5783 | _5785;
    assign _5797 = _5786 ? _5796 : _5789;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5800 <= _1453;
        else
            _5800 <= _5797;
    end
    assign f_rx_rc = _5800;
    assign _4066 = f_rx_rc == _1453;
    assign _4083 = ~ _4066;
    assign _276 = host_rx_pop;
    assign _4084 = _276 & _4083;
    assign _4069 = ~ _339;
    assign _4067 = ~ _1278;
    assign _5807 = ~ _5806;
    assign _5803 = f_eng_wait | f_eng_push;
    assign _5801 = _1310 | _1392;
    assign _5802 = _1276 | _5801;
    assign _5804 = _5802 | _5803;
    assign _5808 = _5804 & _5807;
    assign f_rx_push = _5808;
    assign _4068 = f_rx_push & _4067;
    assign _4070 = _4068 & _4069;
    assign _5790 = _4070 ^ _4084;
    assign _5796 = _5790 ? _5795 : f_rx_used;
    assign _5809 = _339 ? _5789 : _5796;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5812 <= _1453;
        else
            _5812 <= _5809;
    end
    assign f_rx_used = _5812;
    assign _1278 = f_rx_used == _2804;
    assign _1917 = f_rx_sr[0:0];
    assign _5832 = f_tx_sr[7:1];
    assign _5833 = { vdd,
                     _5832 };
    assign _5828 = f_tx_sr[7:4];
    assign _5829 = { _5938,
                     _5828 };
    assign _5825 = f_tx_sr[7:2];
    assign _5826 = { _2809,
                     _5825 };
    assign _5822 = f_tx_sr[7:1];
    assign _5823 = { vdd,
                     _5822 };
    assign _4331 = f_w_rx_pin[1:0];
    assign _4329 = f_w_rx_op == _2888;
    assign _4332 = _4329 ? _4331 : _2888;
    always @* begin
        case (_4332)
        0:
            _5831 = _5823;
        1:
            _5831 = _5826;
        2:
            _5831 = _5829;
        default:
            _5831 = _1299;
        endcase
    end
    assign _5834 = f_entry_now ? _5833 : _5831;
    assign _5820 = _5340[7:7];
    assign _5819 = _5340[6:6];
    assign _5818 = _5340[5:5];
    assign _5817 = _5340[4:4];
    assign _5816 = _5340[3:3];
    assign _5815 = _5340[2:2];
    assign _5814 = _5340[1:1];
    assign _5813 = _5340[0:0];
    assign _5821 = { _5813,
                     _5814,
                     _5815,
                     _5816,
                     _5817,
                     _5818,
                     _5819,
                     _5820 };
    assign _5340 = f_tx_empty ? _1299 : _5001;
    always @* begin
        case (f_a_tx_op)
        0:
            _5835 = f_tx_sr;
        1:
            _5835 = _5340;
        2:
            _5835 = _5821;
        default:
            _5835 = _5834;
        endcase
    end
    assign _5836 = f_act_en ? _5835 : f_tx_sr;
    assign _279 = _5836;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tx_sr <= _619;
        else
            f_tx_sr <= _279;
    end
    assign _1913 = f_tx_sr[0:0];
    assign _281 = host_cnt_b;
    assign _5849 = _607 + _1303;
    assign _283 = host_cnt_a;
    assign _285 = host_cnt_updown;
    assign _5850 = _285 ? _5849 : _283;
    assign _5847 = _607 - _1303;
    assign _5843 = _1566[30:29];
    assign _5842 = _1559[30:29];
    assign _5844 = _1456 ? _5843 : _5842;
    assign _5840 = _2065[99:98];
    assign _5839 = _2059[99:98];
    assign _5838 = _2053[99:98];
    assign _5837 = _1485[99:98];
    always @* begin
        case (f_winner)
        0:
            _5841 = _5837;
        1:
            _5841 = _5838;
        2:
            _5841 = _5839;
        default:
            _5841 = _5840;
        endcase
    end
    assign _5845 = f_entry_now ? _5844 : _5841;
    always @* begin
        case (_5845)
        0:
            _5851 = _607;
        1:
            _5851 = _5847;
        2:
            _5851 = _5850;
        default:
            _5851 = _281;
        endcase
    end
    assign _5852 = f_act_en ? _5851 : _607;
    assign _286 = _5852;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _607 <= _619;
        else
            _607 <= _286;
    end
    assign _1909 = _607 == _619;
    assign f_tx_head_mark = _5000[8:8];
    assign _5859 = ~ f_tx_empty;
    assign _5861 = _5859 & f_tx_head_mark;
    assign _5856 = f_a_tx_op == _3458;
    assign _5854 = f_a_tx_op == _2837;
    assign _5857 = _5854 | _5856;
    assign _5858 = f_act_en & _5857;
    assign _5862 = _5858 ? _5861 : f_tx_last;
    assign _287 = _5862;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_tx_last <= _592;
        else
            f_tx_last <= _287;
    end
    assign _1901 = _1485[62:62];
    assign _1900 = _1898 == _2800;
    assign _1902 = _1900 & _1901;
    assign _1906 = _1902 & f_tx_last;
    assign _1907 = ~ _1906;
    assign _1898 = _1485[61:58];
    always @* begin
        case (_1898)
        0:
            _1989 = _1907;
        1:
            _1989 = _1909;
        2:
            _1989 = _1913;
        3:
            _1989 = _1917;
        4:
            _1989 = f_tx_empty;
        5:
            _1989 = _1278;
        6:
            _1989 = f_flag6;
        7:
            _1989 = f_match_a;
        8:
            _1989 = _683;
        9:
            _1989 = _1186;
        10:
            _1989 = _1189;
        11:
            _1989 = _1192;
        12:
            _1989 = _952;
        13:
            _1989 = f_flag13;
        14:
            _1989 = _1983;
        default:
            _1989 = f_flag15;
        endcase
    end
    assign _1990 = _1989 ^ _1901;
    assign _4699 = _4681 & _1990;
    assign _4701 = _4699 | _4700;
    assign _4703 = _4701 | _4702;
    assign _4705 = _4703 | _4704;
    assign _4720 = _4705 ? _4719 : _4712;
    assign _5863 = _4724 ? _4720 : f_pf_loc;
    assign _288 = _5863;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pf_loc <= _1453;
        else
            f_pf_loc <= _288;
    end
    assign _5925 = { f_pf_loc,
                     _5924 };
    assign _5923 = _5922[11:4];
    assign _5926 = _5900 ? _5925 : _5923;
    assign _5927 = f_store_we ? _234 : _5926;
    assign _5929 = f_sweeping ? _5928 : _5927;
    assign _5936 = f_fetch_rd ? _5935 : _5929;
    assign _6022 = _6021[_5936];
    always @(posedge _507) begin
        if (_6036)
            _6037 <= _6022;
    end
    assign _289 = _6037;
    assign _624 = _289[7:0];
    always @* begin
        case (_3264)
        0:
            _5921 = f_pkt_wa0;
        1:
            _5921 = f_pkt_wa1;
        2:
            _5921 = _5908;
        default:
            _5921 = _5908;
        endcase
    end
    assign _5918 = f_pkt_addr0[11:0];
    assign _6038 = f_pkt_addr0[11:0];
    assign _6039 = f_pkt_acc0 ? _6038 : f_pkt_wa0;
    assign _290 = _6039;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pkt_wa0 <= _2898;
        else
            f_pkt_wa0 <= _290;
    end
    assign _5919 = f_pkt_tx_req0 ? _5918 : f_pkt_wa0;
    assign _5912 = f_pkt_addr1[11:0];
    assign _6040 = f_pkt_addr1[11:0];
    assign _6041 = f_pkt_acc1 ? _6040 : f_pkt_wa1;
    assign _291 = _6041;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pkt_wa1 <= _2898;
        else
            f_pkt_wa1 <= _291;
    end
    assign _5913 = f_pkt_tx_req1 ? _5912 : f_pkt_wa1;
    assign _5228 = ~ f_sweeping;
    assign _293 = host_pkt_addr;
    assign _3180 = { gnd,
                     _293 };
    assign _3183 = _3180 < _3182;
    assign _3184 = _296 & _3183;
    assign _6045 = ~ _6044;
    assign _6046 = f_pkt_gh & _6045;
    assign _294 = _6046;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _617 <= _592;
        else
            _617 <= _294;
    end
    assign _6052 = _3264 == _3458;
    assign _6053 = f_rmw_go & _6052;
    assign _296 = host_pkt_we;
    assign _6047 = _5229 ? _296 : _6044;
    assign _297 = _6047;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6044 <= _592;
        else
            _6044 <= _297;
    end
    assign _6049 = ~ _6044;
    assign _6030 = f_pkt_tx_req1 | _5886;
    assign _6031 = ~ _6030;
    assign _6027 = f_pkt_tx_req0 | _5059;
    assign _6028 = ~ _6027;
    assign _6029 = _5039 & _6028;
    assign _6032 = _6029 & _6031;
    assign f_pkt_gh = _6032 & _5892;
    assign _6050 = f_pkt_gh & _6049;
    assign _6054 = _6050 | _6053;
    assign _6056 = _6054 ? _592 : _5892;
    assign _6058 = _5229 ? _594 : _6056;
    assign _6060 = f_spec_we ? _592 : _6058;
    assign _298 = _6060;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5892 <= _592;
        else
            _5892 <= _298;
    end
    assign _6061 = _5892 | _617;
    assign _299 = _6061;
    assign _3185 = _299 | _3184;
    assign _3186 = _301 & _3185;
    assign _5226 = ~ _3186;
    assign _301 = host_pkt_req;
    assign _5227 = _301 & _5226;
    assign _5229 = _5227 & _5228;
    assign _6062 = _5229 ? _293 : _5908;
    assign _302 = _6062;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5908 <= _2898;
        else
            _5908 <= _302;
    end
    assign _5914 = f_pkt_g1 ? _5913 : _5908;
    assign _5920 = f_pkt_g0 ? _5919 : _5914;
    assign _5922 = f_rmw_go ? _5921 : _5920;
    assign _6063 = _5922[3:0];
    assign _303 = _6063;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _623 <= _2800;
        else
            _623 <= _303;
    end
    always @* begin
        case (_623)
        0:
            _640 = _624;
        1:
            _640 = _625;
        2:
            _640 = _626;
        3:
            _640 = _627;
        4:
            _640 = _628;
        5:
            _640 = _629;
        6:
            _640 = _630;
        7:
            _640 = _631;
        8:
            _640 = _632;
        9:
            _640 = _633;
        10:
            _640 = _634;
        11:
            _640 = _635;
        12:
            _640 = _636;
        13:
            _640 = _637;
        14:
            _640 = _638;
        default:
            _640 = _639;
        endcase
    end
    assign _5885 = _385 & _452;
    assign _5886 = _5885 & f_pkt_wv1;
    assign _3277 = f_pkt_addr1 < _3182;
    assign _3278 = ~ _3277;
    assign _3272 = { gnd,
                     _610 };
    assign _305 = host_pkt1_start;
    assign _3271 = { gnd,
                     _305 };
    assign f_pkt_addr1 = _3271 + _3272;
    assign _3274 = f_pkt_addr1[12:12];
    assign _3275 = ~ _3274;
    assign _307 = host_pkt1_len;
    assign _6076 = 12'b000000000001;
    assign _6077 = _610 + _6076;
    assign _6074 = _610 + _6076;
    assign _6072 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6075 = _6072 ? _6074 : _610;
    assign _3266 = _3264 == _2837;
    assign f_pkt_wr1 = f_rmw_go & _3266;
    assign _6065 = f_pkt_wr1 ? _592 : f_pkt_wv1;
    assign _6067 = f_pkt_acc1 ? _594 : _6065;
    assign _6069 = f_spec_we ? _592 : _6067;
    assign _308 = _6069;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pkt_wv1 <= _592;
        else
            f_pkt_wv1 <= _308;
    end
    assign _3242 = ~ f_pkt_wv1;
    assign _3268 = _3242 | f_pkt_wr1;
    assign _3237 = _385 & _452;
    assign f_pkt_push1 = _1389 & _3237;
    assign _3269 = f_pkt_push1 & _3268;
    assign f_pkt_acc1 = _3269 & _3279;
    assign _6078 = f_pkt_acc1 ? _6077 : _6075;
    assign _6080 = _6071 ? _2898 : _6078;
    assign _309 = _6080;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _610 <= _2898;
        else
            _610 <= _309;
    end
    assign _3270 = _610 < _307;
    assign _3276 = _3270 & _3275;
    assign _3279 = _3276 & _3278;
    assign _5882 = ~ _5881;
    assign _5877 = ~ _5876;
    assign _3138 = _944 | _920;
    assign _6088 = _6071 ? _594 : _5871;
    assign _6090 = _6086 ? _592 : _6088;
    assign _310 = _6090;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5871 <= _592;
        else
            _5871 <= _310;
    end
    assign _5867 = ~ _452;
    assign _5868 = _385 & _5867;
    assign _5872 = _5868 & _5871;
    assign _5873 = _5872 & _3138;
    assign _5878 = _5873 & _5877;
    assign _5883 = _5878 & _5882;
    assign f_pkt_tx_req1 = _5883 & _3279;
    assign _5904 = f_pkt_tx_req1 | _5886;
    assign _6114 = f_pkt_wr0 ? _592 : f_pkt_wv0;
    assign _536 = 7'b1000000;
    assign _6094 = _536 < _312;
    assign _312 = host_spec_locs;
    assign _6092 = _312 == _3453;
    assign _6095 = _6092 | _6094;
    assign _6097 = _6095 ? _536 : _312;
    assign _6098 = f_spec_we ? _6097 : _538;
    assign _313 = _6098;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _538 <= _536;
        else
            _538 <= _313;
    end
    assign _3182 = { _538,
                     _1453 };
    assign _3301 = f_pkt_addr0 < _3182;
    assign _3302 = ~ _3301;
    assign _3296 = { gnd,
                     _613 };
    assign _315 = host_pkt0_start;
    assign _3295 = { gnd,
                     _315 };
    assign f_pkt_addr0 = _3295 + _3296;
    assign _3298 = f_pkt_addr0[12:12];
    assign _3299 = ~ _3298;
    assign _317 = host_pkt0_len;
    assign _6104 = _613 + _6076;
    assign _6101 = _613 + _6076;
    assign _6099 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6102 = _6099 ? _6101 : _613;
    assign _6105 = f_pkt_acc0 ? _6104 : _6102;
    assign _6107 = _5036 ? _2898 : _6105;
    assign _318 = _6107;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _613 <= _2898;
        else
            _613 <= _318;
    end
    assign _3294 = _613 < _317;
    assign _3300 = _3294 & _3299;
    assign _3303 = _3300 & _3302;
    assign _6110 = f_pkt_g1 ? _2837 : _3458;
    assign _6112 = f_pkt_g0 ? _2888 : _6110;
    assign _319 = _6112;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3264 <= _2888;
        else
            _3264 <= _319;
    end
    assign _3290 = _3264 == _2888;
    assign _3260 = ~ _3259;
    assign f_rmw_go = _3245 & _3260;
    assign f_pkt_wr0 = f_rmw_go & _3290;
    assign _3288 = ~ f_pkt_wv0;
    assign _3292 = _3288 | f_pkt_wr0;
    assign _3283 = _483 & _481;
    assign f_pkt_push0 = _1273 & _3283;
    assign _3293 = f_pkt_push0 & _3292;
    assign f_pkt_acc0 = _3293 & _3303;
    assign _6116 = f_pkt_acc0 ? _594 : _6114;
    assign _6118 = f_spec_we ? _592 : _6116;
    assign _320 = _6118;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pkt_wv0 <= _592;
        else
            f_pkt_wv0 <= _320;
    end
    assign _5058 = _483 & _481;
    assign _5059 = _5058 & f_pkt_wv0;
    assign _5901 = f_pkt_tx_req0 | _5059;
    assign _5902 = ~ _5901;
    assign _5903 = _5039 & _5902;
    assign f_pkt_g1 = _5903 & _5904;
    assign _6119 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6121 = _6071 ? _592 : _6119;
    assign _6123 = _6086 ? _592 : _6121;
    assign _321 = _6123;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5881 <= _592;
        else
            _5881 <= _321;
    end
    assign _6127 = _5881 ? _640 : _6126;
    assign _322 = _6127;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6126 <= _619;
        else
            _6126 <= _322;
    end
    assign _323 = _6126;
    assign _4997 = _4809 == _4276;
    assign _4998 = _4806 & _4997;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4999 <= _1590;
        else
            if (_4998)
                _4999 <= _4799;
    end
    assign _4991 = _4809 == _4270;
    assign _4992 = _4806 & _4991;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4993 <= _1590;
        else
            if (_4992)
                _4993 <= _4799;
    end
    assign _4985 = _4809 == _4264;
    assign _4986 = _4806 & _4985;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4987 <= _1590;
        else
            if (_4986)
                _4987 <= _4799;
    end
    assign _4979 = _4809 == _4258;
    assign _4980 = _4806 & _4979;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4981 <= _1590;
        else
            if (_4980)
                _4981 <= _4799;
    end
    assign _4973 = _4809 == _4252;
    assign _4974 = _4806 & _4973;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4975 <= _1590;
        else
            if (_4974)
                _4975 <= _4799;
    end
    assign _4967 = _4809 == _4246;
    assign _4968 = _4806 & _4967;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4969 <= _1590;
        else
            if (_4968)
                _4969 <= _4799;
    end
    assign _4961 = _4809 == _4240;
    assign _4962 = _4806 & _4961;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4963 <= _1590;
        else
            if (_4962)
                _4963 <= _4799;
    end
    assign _4955 = _4809 == _4234;
    assign _4956 = _4806 & _4955;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4957 <= _1590;
        else
            if (_4956)
                _4957 <= _4799;
    end
    assign _4949 = _4809 == _4228;
    assign _4950 = _4806 & _4949;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4951 <= _1590;
        else
            if (_4950)
                _4951 <= _4799;
    end
    assign _4943 = _4809 == _4222;
    assign _4944 = _4806 & _4943;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4945 <= _1590;
        else
            if (_4944)
                _4945 <= _4799;
    end
    assign _4937 = _4809 == _4216;
    assign _4938 = _4806 & _4937;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4939 <= _1590;
        else
            if (_4938)
                _4939 <= _4799;
    end
    assign _4931 = _4809 == _4210;
    assign _4932 = _4806 & _4931;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4933 <= _1590;
        else
            if (_4932)
                _4933 <= _4799;
    end
    assign _4925 = _4809 == _4204;
    assign _4926 = _4806 & _4925;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4927 <= _1590;
        else
            if (_4926)
                _4927 <= _4799;
    end
    assign _4919 = _4809 == _4198;
    assign _4920 = _4806 & _4919;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4921 <= _1590;
        else
            if (_4920)
                _4921 <= _4799;
    end
    assign _4913 = _4809 == _4192;
    assign _4914 = _4806 & _4913;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4915 <= _1590;
        else
            if (_4914)
                _4915 <= _4799;
    end
    assign _4907 = _4809 == _4186;
    assign _4908 = _4806 & _4907;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4909 <= _1590;
        else
            if (_4908)
                _4909 <= _4799;
    end
    assign _4901 = _4809 == _4180;
    assign _4902 = _4806 & _4901;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4903 <= _1590;
        else
            if (_4902)
                _4903 <= _4799;
    end
    assign _4895 = _4809 == _4174;
    assign _4896 = _4806 & _4895;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4897 <= _1590;
        else
            if (_4896)
                _4897 <= _4799;
    end
    assign _4889 = _4809 == _4168;
    assign _4890 = _4806 & _4889;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4891 <= _1590;
        else
            if (_4890)
                _4891 <= _4799;
    end
    assign _4883 = _4809 == _4162;
    assign _4884 = _4806 & _4883;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4885 <= _1590;
        else
            if (_4884)
                _4885 <= _4799;
    end
    assign _4877 = _4809 == _4156;
    assign _4878 = _4806 & _4877;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4879 <= _1590;
        else
            if (_4878)
                _4879 <= _4799;
    end
    assign _4871 = _4809 == _4150;
    assign _4872 = _4806 & _4871;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4873 <= _1590;
        else
            if (_4872)
                _4873 <= _4799;
    end
    assign _4865 = _4809 == _4144;
    assign _4866 = _4806 & _4865;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4867 <= _1590;
        else
            if (_4866)
                _4867 <= _4799;
    end
    assign _4859 = _4809 == _4138;
    assign _4860 = _4806 & _4859;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4861 <= _1590;
        else
            if (_4860)
                _4861 <= _4799;
    end
    assign _4853 = _4809 == _4132;
    assign _4854 = _4806 & _4853;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4855 <= _1590;
        else
            if (_4854)
                _4855 <= _4799;
    end
    assign _4847 = _4809 == _4126;
    assign _4848 = _4806 & _4847;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4849 <= _1590;
        else
            if (_4848)
                _4849 <= _4799;
    end
    assign _4841 = _4809 == _4120;
    assign _4842 = _4806 & _4841;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4843 <= _1590;
        else
            if (_4842)
                _4843 <= _4799;
    end
    assign _4835 = _4809 == _4114;
    assign _4836 = _4806 & _4835;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4837 <= _1590;
        else
            if (_4836)
                _4837 <= _4799;
    end
    assign _4829 = _4809 == _4108;
    assign _4830 = _4806 & _4829;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4831 <= _1590;
        else
            if (_4830)
                _4831 <= _4799;
    end
    assign _4823 = _4809 == _4102;
    assign _4824 = _4806 & _4823;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4825 <= _1590;
        else
            if (_4824)
                _4825 <= _4799;
    end
    assign _4817 = _4809 == _3354;
    assign _4818 = _4806 & _4817;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4819 <= _1590;
        else
            if (_4818)
                _4819 <= _4799;
    end
    assign _6129 = _4809 + _3354;
    assign _6130 = _4806 ? _6129 : _4809;
    assign _324 = _6130;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4809 <= _3352;
        else
            _4809 <= _324;
    end
    assign _4811 = _4809 == _3352;
    assign _4812 = _4806 & _4811;
    assign _6137 = _1310 & _1392;
    assign _6138 = _6137 ? g_byte : _6135;
    assign _6136 = _6132 ? g_byte : _6135;
    assign _6139 = _1396 ? _6138 : _6136;
    assign _325 = _6139;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6135 <= _619;
        else
            _6135 <= _325;
    end
    assign _6214 = _1310 ? _6135 : g_byte;
    assign _6147 = _6146 ? f_eng_d : _6144;
    assign _6145 = _6141 ? f_eng_d : _6144;
    assign _6148 = _2628 ? _6147 : _6145;
    assign _6149 = _339 ? _6144 : _6148;
    assign _326 = _6149;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6144 <= _619;
        else
            _6144 <= _326;
    end
    assign _5330 = f_rx_sr[0:0];
    assign _5332 = { _5330,
                     _3453 };
    assign _5328 = f_rx_sr[7:7];
    assign _5329 = { _3453,
                     _5328 };
    assign _5333 = f_rx_msb ? _5332 : _5329;
    assign _5323 = f_rx_sr[1:0];
    assign _5325 = { _5323,
                     _1453 };
    assign _5321 = f_rx_sr[7:6];
    assign _5322 = { _1453,
                     _5321 };
    assign _5326 = f_rx_msb ? _5325 : _5322;
    assign _5316 = f_rx_sr[2:0];
    assign _5318 = { _5316,
                     _3352 };
    assign _5314 = f_rx_sr[7:5];
    assign _5315 = { _3352,
                     _5314 };
    assign _5319 = f_rx_msb ? _5318 : _5315;
    assign _5309 = f_rx_sr[3:0];
    assign _5311 = { _5309,
                     _2800 };
    assign _5307 = f_rx_sr[7:4];
    assign _5308 = { _2800,
                     _5307 };
    assign _5312 = f_rx_msb ? _5311 : _5308;
    assign _5302 = f_rx_sr[4:0];
    assign _5304 = { _5302,
                     _863 };
    assign _5300 = f_rx_sr[7:3];
    assign _5301 = { _863,
                     _5300 };
    assign _5305 = f_rx_msb ? _5304 : _5301;
    assign _5295 = f_rx_sr[5:0];
    assign _5297 = { _5295,
                     _2888 };
    assign _5293 = f_rx_sr[7:2];
    assign _5294 = { _2888,
                     _5293 };
    assign _5298 = f_rx_msb ? _5297 : _5294;
    assign _5288 = f_rx_sr[6:0];
    assign _5290 = { _5288,
                     _592 };
    assign _5286 = f_rx_sr[7:1];
    assign _5287 = { _592,
                     _5286 };
    assign _5291 = f_rx_msb ? _5290 : _5287;
    assign _6153 = f_a_rx_op == _3458;
    assign _6155 = _6153 ? _594 : f_rx_msb;
    assign _6151 = f_a_rx_op == _2837;
    assign _6157 = _6151 ? _592 : _6155;
    assign _6158 = f_act_en ? _6157 : f_rx_msb;
    assign _327 = _6158;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_rx_msb <= _592;
        else
            f_rx_msb <= _327;
    end
    assign _5284 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5279 = f_rx_n[2:0];
    assign _5280 = _863 - _5279;
    always @* begin
        case (_5280)
        0:
            _5334 = _5284;
        1:
            _5334 = _5291;
        2:
            _5334 = _5298;
        3:
            _5334 = _5305;
        4:
            _5334 = _5312;
        5:
            _5334 = _5319;
        6:
            _5334 = _5326;
        default:
            _5334 = _5333;
        endcase
    end
    assign _6176 = _5751[3:0];
    assign _6175 = f_rx_sr[3:0];
    assign _6177 = { _6175,
                     _6176 };
    assign _6173 = _5751[1:0];
    assign _6172 = f_rx_sr[5:0];
    assign _6174 = { _6172,
                     _6173 };
    assign _6170 = _5751[0:0];
    assign _6169 = f_rx_sr[6:0];
    assign _6171 = { _6169,
                     _6170 };
    always @* begin
        case (_5745)
        0:
            _6178 = _6171;
        1:
            _6178 = _6174;
        2:
            _6178 = _6177;
        default:
            _6178 = _5751;
        endcase
    end
    assign _6166 = f_rx_sr[7:4];
    assign _6165 = _5751[3:0];
    assign _6167 = { _6165,
                     _6166 };
    assign _6163 = f_rx_sr[7:2];
    assign _6162 = _5751[1:0];
    assign _6164 = { _6162,
                     _6163 };
    assign _6160 = f_rx_sr[7:1];
    always @* begin
        case (_5745)
        0:
            _5750 = _1303;
        1:
            _5750 = _4334;
        2:
            _5750 = _4335;
        default:
            _5750 = _1299;
        endcase
    end
    assign _5733 = _5731[7:4];
    assign _5734 = { _2800,
                     _5733 };
    assign _5729 = _5727[7:2];
    assign _5730 = { _2888,
                     _5729 };
    assign _5725 = _5723[7:1];
    assign _5726 = { _592,
                     _5725 };
    assign _329 = host_rx_inv;
    assign _5720 = { _329,
                     _329 };
    assign _5721 = { _5720,
                     _5720 };
    assign _5722 = { _5721,
                     _5721 };
    assign _5723 = f_pins_s ^ _5722;
    assign _5719 = _5716[0:0];
    assign _5727 = _5719 ? _5726 : _5723;
    assign _5718 = _5716[1:1];
    assign _5731 = _5718 ? _5730 : _5727;
    assign _5717 = _5716[2:2];
    assign _5735 = _5717 ? _5734 : _5731;
    assign _5751 = _5735 & _5750;
    assign _6159 = _5751[0:0];
    assign _6161 = { _6159,
                     _6160 };
    always @* begin
        case (_5745)
        0:
            _6168 = _6161;
        1:
            _6168 = _6164;
        2:
            _6168 = _6167;
        default:
            _6168 = _5751;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6179 = f_rx_sr;
        1:
            _6179 = _6168;
        2:
            _6179 = _6178;
        default:
            _6179 = f_rx_sr;
        endcase
    end
    assign _6180 = f_act_en ? _6179 : f_rx_sr;
    assign _330 = _6180;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_rx_sr <= _619;
        else
            f_rx_sr <= _330;
    end
    assign _5335 = f_partial ? _5334 : f_rx_sr;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_eng_d <= _619;
        else
            f_eng_d <= _5335;
    end
    assign _6146 = f_eng_wait & f_eng_push;
    assign _6209 = _6146 ? f_eng_wait : _592;
    assign _6140 = ~ f_eng_wait;
    assign _6141 = _6140 & f_eng_push;
    assign _6207 = _6141 ? _594 : f_eng_wait;
    assign _6196 = _6194[3:0];
    assign _5743 = _332[4:3];
    assign _332 = host_rx_group;
    assign _5740 = _332[2:0];
    assign _5716 = _5715[2:0];
    assign _5741 = _5716 == _5740;
    assign _5744 = _5741 ? _5743 : _2888;
    assign _5714 = _334[39:35];
    assign _5713 = _334[34:30];
    assign _5712 = _334[29:25];
    assign _5711 = _334[24:20];
    assign _5710 = _334[19:15];
    assign _5709 = _334[14:10];
    assign _5708 = _334[9:5];
    assign _334 = host_rx_map;
    assign _5707 = _334[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5715 = _5707;
        1:
            _5715 = _5708;
        2:
            _5715 = _5709;
        3:
            _5715 = _5710;
        4:
            _5715 = _5711;
        5:
            _5715 = _5712;
        6:
            _5715 = _5713;
        default:
            _5715 = _5714;
        endcase
    end
    assign _5736 = _5715[4:3];
    assign _5738 = _5736 == _2888;
    assign _5739 = ~ _5738;
    assign _5745 = _5739 ? _5736 : _5744;
    always @* begin
        case (_5745)
        0:
            _6193 = _3354;
        1:
            _6193 = _4102;
        2:
            _6193 = _4114;
        default:
            _6193 = _4138;
        endcase
    end
    assign _6188 = { gnd,
                     f_rx_n };
    assign _6194 = _6188 + _6193;
    assign _6195 = _4138 < _6194;
    assign _6198 = _6195 ? _2645 : _6196;
    assign _6184 = f_a_rx_op == _2809;
    assign _6186 = _6184 ? _2800 : f_rx_n;
    assign _6182 = f_a_rx_op == _3458;
    assign _6199 = _6182 ? _6198 : _6186;
    assign _6181 = f_a_rx_op == _2837;
    assign _6200 = _6181 ? _6198 : _6199;
    assign _6201 = f_act_en ? _6200 : f_rx_n;
    assign _335 = _6201;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_rx_n <= _2800;
        else
            f_rx_n <= _335;
    end
    assign _2615 = f_rx_n == _2800;
    assign _2616 = ~ _2615;
    assign _2606 = _2065[102:100];
    assign _2605 = _2059[102:100];
    assign _2604 = _2053[102:100];
    assign _2603 = _1485[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2603;
        1:
            f_w_rx_pin = _2604;
        2:
            f_w_rx_pin = _2605;
        default:
            f_w_rx_pin = _2606;
        endcase
    end
    assign _2608 = f_w_rx_pin[0:0];
    assign _2602 = ~ f_entry_now;
    assign f_partial = _2602 & _2608;
    assign _2610 = ~ f_partial;
    assign _2617 = _2610 | _2616;
    assign _2595 = _2065[97:96];
    assign _2594 = _2059[97:96];
    assign _2593 = _2053[97:96];
    assign _2592 = _1485[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2592;
        1:
            f_w_rx_op = _2593;
        2:
            f_w_rx_op = _2594;
        default:
            f_w_rx_op = _2595;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2888 : f_w_rx_op;
    assign _2600 = f_a_rx_op == _2809;
    assign _2601 = f_act_en & _2600;
    assign _2618 = _2601 & _2617;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_eng_push <= _592;
        else
            f_eng_push <= _2618;
    end
    assign _2627 = f_eng_wait | f_eng_push;
    assign _2624 = _1310 | _1392;
    assign _2625 = ~ _2624;
    assign _2623 = ~ _1276;
    assign _2626 = _2623 & _2625;
    assign _2628 = _2626 & _2627;
    assign _6210 = _2628 ? _6209 : _6207;
    assign _337 = host_rx_commit;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6204 <= _592;
        else
            _6204 <= f_viol_now;
    end
    assign _338 = _6204;
    assign _6205 = _338 & _337;
    assign _339 = _6205;
    assign _6212 = _339 ? _592 : _6210;
    assign _340 = _6212;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_eng_wait <= _592;
        else
            f_eng_wait <= _340;
    end
    assign _6213 = f_eng_wait ? _6144 : f_eng_d;
    assign _6215 = _1396 ? _6214 : _6213;
    assign _6216 = _1276 ? g_byte_0 : _6215;
    assign _341 = _6216;
    assign _342 = _341;
    assign _4798 = { gnd,
                     _342 };
    assign _344 = host_tx_data;
    assign _346 = host_tx_mark;
    assign _4797 = { _346,
                     _344 };
    assign _4799 = _402 ? _4798 : _4797;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4813 <= _1590;
        else
            if (_4812)
                _4813 <= _4799;
    end
    assign _6222 = _4796 + _3354;
    assign _6219 = ~ f_tx_empty;
    assign _3122 = ~ _452;
    assign _3123 = _385 & _3122;
    assign _3124 = ~ _3123;
    assign _3125 = _3121 & _3124;
    assign _3115 = ~ _481;
    assign _3116 = _483 & _3115;
    assign _3117 = ~ _3116;
    assign _3118 = _3114 & _3117;
    assign _3126 = _3118 | _3125;
    assign _3076 = f_a_tx_op == _3458;
    assign _3070 = _1566[28:27];
    assign _3069 = _1559[28:27];
    assign _3071 = _1456 ? _3070 : _3069;
    assign _3067 = _2065[95:94];
    assign _3066 = _2059[95:94];
    assign _3065 = _2053[95:94];
    assign _3064 = _1485[95:94];
    always @* begin
        case (f_winner)
        0:
            _3068 = _3064;
        1:
            _3068 = _3065;
        2:
            _3068 = _3066;
        default:
            _3068 = _3067;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3071 : _3068;
    assign _3074 = f_a_tx_op == _2837;
    assign _3077 = _3074 | _3076;
    assign _6217 = f_act_en & _3077;
    assign _6218 = _6217 | _3126;
    assign _347 = _6218;
    assign _6220 = _347 & _6219;
    assign _6223 = _6220 ? _6222 : _4796;
    assign _348 = _6223;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _4796 <= _3352;
        else
            _4796 <= _348;
    end
    always @* begin
        case (_4796)
        0:
            _5000 = _4813;
        1:
            _5000 = _4819;
        2:
            _5000 = _4825;
        3:
            _5000 = _4831;
        4:
            _5000 = _4837;
        5:
            _5000 = _4843;
        6:
            _5000 = _4849;
        7:
            _5000 = _4855;
        8:
            _5000 = _4861;
        9:
            _5000 = _4867;
        10:
            _5000 = _4873;
        11:
            _5000 = _4879;
        12:
            _5000 = _4885;
        13:
            _5000 = _4891;
        14:
            _5000 = _4897;
        15:
            _5000 = _4903;
        16:
            _5000 = _4909;
        17:
            _5000 = _4915;
        18:
            _5000 = _4921;
        19:
            _5000 = _4927;
        20:
            _5000 = _4933;
        21:
            _5000 = _4939;
        22:
            _5000 = _4945;
        23:
            _5000 = _4951;
        24:
            _5000 = _4957;
        25:
            _5000 = _4963;
        26:
            _5000 = _4969;
        27:
            _5000 = _4975;
        28:
            _5000 = _4981;
        29:
            _5000 = _4987;
        30:
            _5000 = _4993;
        default:
            _5000 = _4999;
        endcase
    end
    assign _5001 = _5000[7:0];
    assign _5082 = ~ _452;
    assign _5083 = _385 & _5082;
    assign _5084 = _5083 ? _323 : _5001;
    assign _349 = _5876;
    assign _3099 = ~ _349;
    assign _3097 = ~ _452;
    assign _3098 = _385 & _3097;
    assign _3100 = _3098 ? _3099 : f_tx_empty;
    assign _5086 = _3100 ? _1299 : _5084;
    assign _6230 = g_byte[7:1];
    assign _6231 = { _1157,
                     _6230 };
    assign _6228 = g_byte[6:0];
    assign _6229 = { _6228,
                     _1157 };
    assign _6232 = _352 ? _6231 : _6229;
    assign _6233 = _1335 ? _6232 : _6227;
    assign _6234 = _1326 ? _6233 : _6227;
    assign _6235 = _1311 ? _6234 : _6227;
    assign _6236 = _1166 ? _6227 : _6235;
    assign _6224 = g_data_left ? _5087 : g_byte;
    assign _6225 = _1139 ? g_byte : _6224;
    assign _6226 = _1371 ? _6225 : g_byte;
    assign _6227 = _1363 ? _6226 : g_byte;
    assign _6237 = _1109 ? _6236 : _6227;
    assign _350 = _6237;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_byte <= _619;
        else
            g_byte <= _350;
    end
    assign _5087 = _3095 ? _5086 : g_byte;
    assign _5088 = _5087[0:0];
    assign _5096 = { _5088,
                     _5089,
                     _5090,
                     _5091,
                     _5092,
                     _5093,
                     _5094,
                     _5095 };
    assign _352 = host_lane1_lsb_first;
    assign _5097 = _352 ? _5087 : _5096;
    assign _5098 = _5097[0:0];
    assign _6245 = g_bitpos + _904;
    assign _6246 = _1335 ? _6245 : _6243;
    assign _6247 = _1326 ? _6246 : _6243;
    assign _6248 = _1311 ? _6247 : _6243;
    assign _6249 = _1166 ? _6243 : _6248;
    assign _6239 = g_bitpos + _904;
    assign _6240 = g_data_left ? _6239 : g_bitpos;
    assign _6241 = _1139 ? g_bitpos : _6240;
    assign _6242 = _1371 ? _6241 : g_bitpos;
    assign _6243 = _1363 ? _6242 : g_bitpos;
    assign _6250 = _1109 ? _6249 : _6243;
    assign _6252 = _915 ? _863 : _6250;
    assign _353 = _6252;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_bitpos <= _863;
        else
            g_bitpos <= _353;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5106 = _5098;
        1:
            _5106 = _5099;
        2:
            _5106 = _5100;
        3:
            _5106 = _5101;
        4:
            _5106 = _5102;
        5:
            _5106 = _5103;
        6:
            _5106 = _5104;
        default:
            _5106 = _5105;
        endcase
    end
    assign _355 = host_lane1_crc_inv;
    assign _357 = host_lane1_init;
    assign _6305 = g_crc[30:0];
    assign _6307 = { _6305,
                     _592 };
    assign _6298 = g_crc[31:31];
    assign _6299 = _1157 ^ _6298;
    assign _6301 = _6299 ? _366 : _2882;
    assign _6295 = g_crc[30:0];
    assign _6297 = { _6295,
                     _592 };
    assign _6302 = _6297 ^ _6301;
    assign _359 = host_lane1_len_pos;
    assign _6291 = g_cnt[5:0];
    assign _6292 = _6291 < _359;
    assign _6293 = ~ _6292;
    assign _6286 = g_cnt[15:6];
    assign _6288 = _6286 == _3399;
    assign _6289 = ~ _6288;
    assign _361 = host_lane1_crc_resid;
    assign _6285 = ~ _361;
    assign _6290 = _6285 | _6289;
    assign _6294 = _6290 | _6293;
    assign _6303 = _6294 ? _6302 : _6284;
    assign _6304 = _1326 ? _6303 : _6284;
    assign _363 = host_lane1_crc_width;
    assign _6262 = g_left - _6826;
    assign _6263 = _5582 ? _6262 : _6260;
    assign _6264 = _1311 ? _6263 : _6260;
    assign _6265 = _1166 ? _6260 : _6264;
    assign _6256 = g_left - _6826;
    assign _6257 = g_data_left ? g_left : _6256;
    assign _6258 = _1139 ? g_left : _6257;
    assign _6259 = _1371 ? _6258 : g_left;
    assign _6260 = _1363 ? _6259 : g_left;
    assign _6266 = _1109 ? _6265 : _6260;
    assign _6267 = _6254 ? _363 : _6266;
    assign _6269 = _915 ? _1453 : _6267;
    assign _364 = _6269;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_left <= _1453;
        else
            g_left <= _364;
    end
    assign _1369 = g_left == _1453;
    assign _1370 = ~ _1369;
    assign _5580 = ~ g_data_left;
    assign _5579 = _1109 & _1311;
    assign _5581 = _5579 & _5580;
    assign _5582 = _5581 & _1370;
    assign _6308 = _5582 ? _6307 : _6304;
    assign _1311 = ~ _1139;
    assign _6309 = _1311 ? _6308 : _6284;
    assign _6310 = _1166 ? _6284 : _6309;
    assign _366 = host_lane1_poly;
    assign _6276 = g_crc[31:31];
    assign _6277 = _5108 ^ _6276;
    assign _6279 = _6277 ? _366 : _2882;
    assign _6273 = g_crc[30:0];
    assign _6275 = { _6273,
                     _592 };
    assign _6280 = _6275 ^ _6279;
    assign _6270 = g_crc[30:0];
    assign _6272 = { _6270,
                     _592 };
    assign _6281 = g_data_left ? _6280 : _6272;
    assign _6282 = _1139 ? g_crc : _6281;
    assign _6283 = _1371 ? _6282 : g_crc;
    assign _6284 = _1363 ? _6283 : g_crc;
    assign _6311 = _1109 ? _6310 : _6284;
    assign _6312 = _915 ? _357 : _6311;
    assign _6314 = _913 ? _2882 : _6312;
    assign _367 = _6314;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_crc <= _2882;
        else
            g_crc <= _367;
    end
    assign _5077 = g_crc[31:31];
    assign _5078 = _5077 ^ _355;
    assign _5107 = g_data_left ? _5106 : _5078;
    assign _5108 = _1139 ? _1163 : _5107;
    assign _6315 = _1371 ? _5108 : g_last;
    assign _6316 = _1363 ? _6315 : g_last;
    assign _6318 = _1109 ? _6317 : _6316;
    assign _6320 = _915 ? _594 : _6318;
    assign _368 = _6320;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_last <= vdd;
        else
            g_last <= _368;
    end
    assign _1162 = ~ g_last;
    assign _1159 = _375 == _2837;
    assign _1163 = _1159 ? _1162 : gnd;
    assign _6322 = _393 == _2837;
    assign _6323 = _6322 ? _935 : g_prev;
    assign _6324 = _1109 ? _6323 : g_prev;
    assign _6326 = _915 ? _594 : _6324;
    assign _369 = _6326;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_prev <= vdd;
        else
            g_prev <= _369;
    end
    assign _1156 = _935 == g_prev;
    assign _6327 = _1028 ? _935 : _1152;
    assign _6328 = _1109 ? _1152 : _6327;
    assign _370 = _6328;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1152 <= _592;
        else
            _1152 <= _370;
    end
    assign _1148 = ~ _1028;
    assign _6330 = _1028 ? _594 : _1146;
    assign _6332 = _1109 ? _592 : _6330;
    assign _6334 = _915 ? _592 : _6332;
    assign _371 = _6334;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1146 <= _592;
        else
            _1146 <= _371;
    end
    assign _1142 = ~ _923;
    assign _1143 = _946 & _1142;
    assign _1147 = _1143 & _1146;
    assign _1149 = _1147 & _1148;
    assign _1153 = _1149 ? _1152 : _935;
    assign _1141 = _393 == _2837;
    assign _1157 = _1141 ? _1156 : _1153;
    assign _1164 = _1157 == _1163;
    assign _1165 = ~ _1164;
    assign _1166 = _1139 & _1165;
    assign _6345 = _1166 ? _6340 : _6344;
    assign _6336 = g_cnt + _6987;
    assign _6337 = g_data_left ? _6336 : g_cnt;
    assign _6338 = _1139 ? g_cnt : _6337;
    assign _6339 = _1371 ? _6338 : g_cnt;
    assign _6340 = _1363 ? _6339 : g_cnt;
    assign _6346 = _1109 ? _6345 : _6340;
    assign _6348 = _915 ? _2566 : _6346;
    assign _372 = _6348;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_cnt <= _2566;
        else
            g_cnt <= _372;
    end
    assign g_data_left = g_cnt < _1324;
    assign _1364 = _1139 | g_data_left;
    assign _1371 = _1364 | _1370;
    assign _6365 = _1371 ? _6364 : g_run;
    assign _6366 = _1363 ? _6365 : g_run;
    assign _6384 = _1109 ? _6383 : _6366;
    assign _6386 = _915 ? _863 : _6384;
    assign _373 = _6386;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_run <= _863;
        else
            g_run <= _373;
    end
    assign _1138 = g_run == _211;
    assign _375 = host_lane1_stuff;
    assign _1133 = _375 == _2888;
    assign _1134 = ~ _1133;
    assign _1139 = _1134 & _1138;
    assign _3091 = ~ _1139;
    assign _3092 = _3091 & g_data_left;
    assign _3095 = _3092 & _3094;
    assign _1105 = f_strobes[7:7];
    assign _1104 = f_strobes[6:6];
    assign _1103 = f_strobes[5:5];
    assign _1102 = f_strobes[4:4];
    assign _1101 = f_strobes[3:3];
    assign _1100 = f_strobes[2:2];
    assign _1099 = f_strobes[1:1];
    assign _1098 = f_strobes[0:0];
    assign _377 = host_lane1_samp_dly;
    always @* begin
        case (_377)
        0:
            f_samp1 = _1098;
        1:
            f_samp1 = _1099;
        2:
            f_samp1 = _1100;
        3:
            f_samp1 = _1101;
        4:
            f_samp1 = _1102;
        5:
            f_samp1 = _1103;
        6:
            f_samp1 = _1104;
        default:
            f_samp1 = _1105;
        endcase
    end
    assign _1095 = ~ _1089;
    assign _1096 = _1092 & _1095;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1092 <= _592;
        else
            _1092 <= _1089;
    end
    assign _1093 = ~ _1092;
    assign _1085 = _564[7:7];
    assign _1084 = _564[6:6];
    assign _1083 = _564[5:5];
    assign _1082 = _564[4:4];
    assign _1081 = _564[3:3];
    assign _1080 = _564[2:2];
    assign _1079 = _564[1:1];
    assign _1078 = _564[0:0];
    assign _379 = host_lane1_clk_pin;
    always @* begin
        case (_379)
        0:
            _1086 = _1078;
        1:
            _1086 = _1079;
        2:
            _1086 = _1080;
        3:
            _1086 = _1081;
        4:
            _1086 = _1082;
        5:
            _1086 = _1083;
        6:
            _1086 = _1084;
        default:
            _1086 = _1085;
        endcase
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1089 <= _592;
        else
            _1089 <= _1086;
    end
    assign _1094 = _1089 & _1093;
    assign _381 = host_lane1_clk_edge;
    assign _1097 = _381 ? _1096 : _1094;
    assign _1107 = _922 ? f_samp1 : _1097;
    assign _1359 = g_ph == _2566;
    assign _1053 = _1028 & _1052;
    assign _1054 = _1053 & g_hoff;
    assign _1356 = ~ _1054;
    assign _1355 = ~ _1048;
    assign _1357 = _1355 & _1356;
    assign _1360 = _1357 & _1359;
    assign _1361 = _949 ? vdd : _1360;
    assign _1362 = _923 ? _1107 : _1361;
    assign _1353 = ~ _452;
    assign _1352 = _920 | _1351;
    assign _1354 = _1352 & _1353;
    assign _1363 = _1354 & _1362;
    assign _3119 = _1363 & _3095;
    assign _3121 = _3119 & _3120;
    assign _6387 = ~ _452;
    assign _6388 = _385 & _6387;
    assign _6389 = _6388 & _3121;
    assign _6393 = _6389 ? _592 : _6391;
    assign _6071 = f_lane_cmd == _3192;
    assign _6395 = _6071 ? _592 : _6393;
    assign _6084 = f_lane_cmd == _866;
    assign _6082 = f_lane_cmd == _3191;
    assign _6085 = _6082 | _6084;
    assign _6086 = _6085 | _515;
    assign _6397 = _6086 ? _592 : _6395;
    assign _382 = _6397;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5876 <= _592;
        else
            _5876 <= _382;
    end
    assign _6399 = _5876 | _6398;
    assign _383 = _6399;
    assign _1348 = ~ _452;
    assign _385 = host_pkt1_en;
    assign _1349 = _385 & _1348;
    assign _1350 = _944 & _1349;
    assign _1351 = _1350 & _383;
    assign _5136 = _944 & _942;
    assign _5135 = _920 | _952;
    assign _5137 = _5135 | _5136;
    assign _5138 = _5137 | _1351;
    assign _5140 = _5138 & _5139;
    assign _6410 = _5140 ? _6409 : g_ph;
    assign _6412 = _915 ? _2566 : _6410;
    assign _386 = _6412;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_ph <= _2566;
        else
            g_ph <= _386;
    end
    assign _1049 = g_ph < _1034;
    assign _979 = _705[7:7];
    assign _978 = _705[6:6];
    assign _977 = _705[5:5];
    assign _976 = _705[4:4];
    assign _975 = _705[3:3];
    assign _974 = _705[2:2];
    assign _973 = _705[1:1];
    assign _972 = _705[0:0];
    always @* begin
        case (_391)
        0:
            _980 = _972;
        1:
            _980 = _973;
        2:
            _980 = _974;
        3:
            _980 = _975;
        4:
            _980 = _976;
        5:
            _980 = _977;
        6:
            _980 = _978;
        default:
            _980 = _979;
        endcase
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _983 <= _592;
        else
            _983 <= _980;
    end
    assign _984 = _983 == _935;
    assign _1003 = ~ g_hoff;
    assign _1004 = _1003 & _984;
    assign _1052 = _1004 ? _1051 : _1049;
    assign _1043 = _1008[17:0];
    assign _1041 = _1008[18:18];
    assign _1042 = ~ _1041;
    assign _1044 = { _1042,
                     _1043 };
    assign _1039 = _1036[17:0];
    assign _1030 = _389[15:1];
    assign _1031 = { _592,
                     _1030 };
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1034 <= _2566;
        else
            _1034 <= _1031;
    end
    assign _1036 = { gnd,
                     _1034,
                     _2837 };
    assign _1037 = _1036[18:18];
    assign _1038 = ~ _1037;
    assign _1040 = { _1038,
                     _1039 };
    assign _1045 = _1040 < _1044;
    assign _6413 = _1045 | _1052;
    assign _6414 = _1028 & _6413;
    assign _6419 = _6414 ? _6418 : _6417;
    assign _6421 = _915 ? _592 : _6419;
    assign _387 = _6421;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_hoff <= _592;
        else
            g_hoff <= _387;
    end
    assign _986 = g_hoff & _985;
    assign _1002 = _986 ? _1001 : _1000;
    assign _1008 = { _1002,
                     _1007,
                     vdd };
    assign _1009 = _1008[18:18];
    assign _1010 = ~ _1009;
    assign _1012 = { _1010,
                     _1011 };
    assign _967 = _964[17:0];
    assign _960 = { _863,
                    _389 };
    assign _389 = host_lane1_div_int;
    assign _956 = _389[15:1];
    assign _958 = { _2888,
                    _956,
                    _2888 };
    assign _961 = _958 - _960;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _964 <= _754;
        else
            _964 <= _961;
    end
    assign _965 = _964[18:18];
    assign _966 = ~ _965;
    assign _968 = { _966,
                    _967 };
    assign _1013 = _968 < _1012;
    assign _1027 = _1013 & _1026;
    assign _952 = g_mode == _2809;
    assign _953 = _920 | _952;
    assign _950 = _942 & _946;
    assign _954 = _950 & _953;
    assign _1028 = _954 & _1027;
    assign _1046 = _1028 & _1045;
    assign _1048 = _1046 & _1047;
    assign _1074 = _1048 ? _1073 : _1072;
    assign _946 = _393 == _3458;
    assign _947 = ~ _946;
    assign _944 = g_mode == _2837;
    assign _948 = _944 | _947;
    assign _941 = ~ _923;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _938 <= _592;
        else
            _938 <= _935;
    end
    assign _931 = _564[7:7];
    assign _930 = _564[6:6];
    assign _929 = _564[5:5];
    assign _928 = _564[4:4];
    assign _927 = _564[3:3];
    assign _926 = _564[2:2];
    assign _925 = _564[1:1];
    assign _924 = _564[0:0];
    assign _391 = host_lane1_data_pin;
    always @* begin
        case (_391)
        0:
            _932 = _924;
        1:
            _932 = _925;
        2:
            _932 = _926;
        3:
            _932 = _927;
        4:
            _932 = _928;
        5:
            _932 = _929;
        6:
            _932 = _930;
        default:
            _932 = _931;
        endcase
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _935 <= _592;
        else
            _935 <= _932;
    end
    assign _939 = _935 ^ _938;
    assign _940 = _452 & _939;
    assign _942 = _940 & _941;
    assign _949 = _942 & _948;
    assign _1077 = _949 ? _1076 : _1074;
    assign _922 = _452 & _450;
    assign _923 = _395 | _922;
    assign _1108 = _923 ? _1107 : _1077;
    assign _393 = host_lane1_code;
    assign _1116 = _393 == _3458;
    assign _1117 = ~ _1116;
    assign _395 = host_lane1_clk_pin_en;
    assign _1113 = ~ _395;
    assign _397 = host_lane1_readback;
    assign _1110 = ~ _452;
    assign _1111 = _920 & _1110;
    assign _1112 = _1111 & _397;
    assign _1114 = _1112 & _1113;
    assign _1118 = _1114 & _1117;
    assign _1119 = _1118 & _1108;
    assign _1124 = _1119 & _1123;
    assign _6431 = _1124 ? _2888 : _6429;
    assign _6483 = _1109 ? _6482 : _6431;
    assign _1346 = f_lane_cmd == _3191;
    assign _6485 = _1346 ? _2888 : _6483;
    assign _6254 = f_lane_cmd == _3190;
    assign _6492 = _6254 ? _6491 : _6485;
    assign _915 = f_lane_cmd == _3192;
    assign _6499 = _915 ? _6498 : _6492;
    assign _912 = f_lane_cmd == _866;
    assign _913 = _912 | _515;
    assign _6501 = _913 ? _2888 : _6499;
    assign _398 = _6501;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_mode <= _2888;
        else
            g_mode <= _398;
    end
    assign _920 = g_mode == _3458;
    assign _921 = _920 & _452;
    assign _1109 = _921 & _1108;
    assign _1312 = _1109 & _1311;
    assign _1326 = _1312 & g_data_left;
    assign _1335 = _1326 & _1334;
    assign g_rx_push = _1335 & _1340;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_push_r <= _592;
        else
            g_push_r <= g_rx_push;
    end
    assign _1389 = g_push_r | _1388;
    assign _1392 = _1389 & _1391;
    assign _6131 = ~ _1310;
    assign _6132 = _6131 & _1392;
    assign _6503 = _6132 ? _594 : _1310;
    assign _6506 = _1396 ? _6505 : _6503;
    assign _399 = _6506;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1310 <= _592;
        else
            _1310 <= _399;
    end
    assign _1395 = _1310 | _1392;
    assign _1394 = ~ _1276;
    assign _1396 = _1394 & _1395;
    assign _1274 = _483 & _481;
    assign _1275 = ~ _1274;
    assign _1268 = ~ g_rx_push_0;
    assign _1262 = g_bitpos_0 + _904;
    assign _1257 = ~ _876;
    assign g_tx_bit_0 = _1247 & _1255;
    assign _1258 = g_tx_bit_0 & _1257;
    assign _1259 = _1258 & g_data_left_0;
    assign _1260 = _1219 | _1259;
    assign _1263 = _1260 ? _1262 : g_bitpos_0;
    assign _1265 = _1263 == _863;
    assign _1266 = ~ _1265;
    assign _1231 = _1230 & _481;
    assign _1267 = _1231 & _1266;
    assign _1269 = _1267 & _1268;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1272 <= _592;
        else
            _1272 <= _1269;
    end
    assign _1224 = g_bitpos_0 == _3190;
    assign g_rx_push_0 = _1219 & _1224;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_push_r_0 <= _592;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1273 = g_push_r_0 | _1272;
    assign _1276 = _1273 & _1275;
    assign _5805 = _1276 | _1396;
    assign _401 = host_rx_to_tx;
    assign _5806 = _401 & _5805;
    assign _402 = _5806;
    assign _4804 = _402 | _4803;
    assign _4806 = _4804 & _4805;
    assign _6507 = _4806 ^ _6220;
    assign _6513 = _6507 ? _6512 : _403;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6516 <= _1453;
        else
            _6516 <= _6513;
    end
    assign _403 = _6516;
    assign f_tx_empty = _403 == _1453;
    assign _3086 = ~ _481;
    assign _3087 = _483 & _3086;
    assign _3089 = _3087 ? _3088 : f_tx_empty;
    assign _5004 = _3089 ? _1299 : _5002;
    assign _6523 = g_byte_0[7:1];
    assign _6524 = { _894,
                     _6523 };
    assign _6521 = g_byte_0[6:0];
    assign _6522 = { _6521,
                     _894 };
    assign _6525 = _406 ? _6524 : _6522;
    assign _6526 = _1219 ? _6525 : _6520;
    assign _6527 = _1210 ? _6526 : _6520;
    assign _6528 = _1195 ? _6527 : _6520;
    assign _6529 = _903 ? _6520 : _6528;
    assign _6517 = g_data_left_0 ? _5005 : g_byte_0;
    assign _6518 = _876 ? g_byte_0 : _6517;
    assign _6519 = _1255 ? _6518 : g_byte_0;
    assign _6520 = _1247 ? _6519 : g_byte_0;
    assign _6530 = _846 ? _6529 : _6520;
    assign _404 = _6530;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_byte_0 <= _619;
        else
            g_byte_0 <= _404;
    end
    assign _3083 = g_bitpos_0 == _863;
    assign _3080 = ~ _876;
    assign _3081 = _3080 & g_data_left_0;
    assign _3084 = _3081 & _3083;
    assign _5005 = _3084 ? _5004 : g_byte_0;
    assign _5006 = _5005[0:0];
    assign _5014 = { _5006,
                     _5007,
                     _5008,
                     _5009,
                     _5010,
                     _5011,
                     _5012,
                     _5013 };
    assign _406 = host_lane0_lsb_first;
    assign _5015 = _406 ? _5005 : _5014;
    assign _5016 = _5015[0:0];
    assign _6538 = g_bitpos_0 + _904;
    assign _1215 = g_cnt_0[5:0];
    assign _1216 = _1215 < _425;
    assign _1217 = ~ _1216;
    assign _1211 = g_cnt_0[15:6];
    assign _1213 = _1211 == _3399;
    assign _1214 = ~ _1213;
    assign _1218 = _1214 | _1217;
    assign _1219 = _1210 & _1218;
    assign _6539 = _1219 ? _6538 : _6536;
    assign _6540 = _1210 ? _6539 : _6536;
    assign _6541 = _1195 ? _6540 : _6536;
    assign _6542 = _903 ? _6536 : _6541;
    assign _6532 = g_bitpos_0 + _904;
    assign _6533 = g_data_left_0 ? _6532 : g_bitpos_0;
    assign _6534 = _876 ? g_bitpos_0 : _6533;
    assign _6535 = _1255 ? _6534 : g_bitpos_0;
    assign _6536 = _1247 ? _6535 : g_bitpos_0;
    assign _6543 = _846 ? _6542 : _6536;
    assign _6545 = _646 ? _863 : _6543;
    assign _407 = _6545;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_bitpos_0 <= _863;
        else
            g_bitpos_0 <= _407;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5024 = _5016;
        1:
            _5024 = _5017;
        2:
            _5024 = _5018;
        3:
            _5024 = _5019;
        4:
            _5024 = _5020;
        5:
            _5024 = _5021;
        6:
            _5024 = _5022;
        default:
            _5024 = _5023;
        endcase
    end
    assign _409 = host_lane0_crc_inv;
    assign _411 = host_lane0_init;
    assign _6598 = g_crc_0[30:0];
    assign _6600 = { _6598,
                     _592 };
    assign _6591 = g_crc_0[31:31];
    assign _6592 = _894 ^ _6591;
    assign _6594 = _6592 ? _416 : _2882;
    assign _6588 = g_crc_0[30:0];
    assign _6590 = { _6588,
                     _592 };
    assign _6595 = _6590 ^ _6594;
    assign _6584 = g_cnt_0[5:0];
    assign _6585 = _6584 < _427;
    assign _6586 = ~ _6585;
    assign _6579 = g_cnt_0[15:6];
    assign _6581 = _6579 == _3399;
    assign _6582 = ~ _6581;
    assign _6578 = ~ _429;
    assign _6583 = _6578 | _6582;
    assign _6587 = _6583 | _6586;
    assign _6596 = _6587 ? _6595 : _6577;
    assign _6597 = _1210 ? _6596 : _6577;
    assign _413 = host_lane0_crc_width;
    assign _6555 = g_left_0 - _6826;
    assign _6556 = _5653 ? _6555 : _6553;
    assign _6557 = _1195 ? _6556 : _6553;
    assign _6558 = _903 ? _6553 : _6557;
    assign _6549 = g_left_0 - _6826;
    assign _6550 = g_data_left_0 ? g_left_0 : _6549;
    assign _6551 = _876 ? g_left_0 : _6550;
    assign _6552 = _1255 ? _6551 : g_left_0;
    assign _6553 = _1247 ? _6552 : g_left_0;
    assign _6559 = _846 ? _6558 : _6553;
    assign _6560 = _6547 ? _413 : _6559;
    assign _6562 = _646 ? _1453 : _6560;
    assign _414 = _6562;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_left_0 <= _1453;
        else
            g_left_0 <= _414;
    end
    assign _1253 = g_left_0 == _1453;
    assign _1254 = ~ _1253;
    assign _5651 = ~ g_data_left_0;
    assign _5650 = _846 & _1195;
    assign _5652 = _5650 & _5651;
    assign _5653 = _5652 & _1254;
    assign _6601 = _5653 ? _6600 : _6597;
    assign _6602 = _1195 ? _6601 : _6577;
    assign _6603 = _903 ? _6577 : _6602;
    assign _416 = host_lane0_poly;
    assign _6569 = g_crc_0[31:31];
    assign _6570 = _5026 ^ _6569;
    assign _6572 = _6570 ? _416 : _2882;
    assign _6566 = g_crc_0[30:0];
    assign _6568 = { _6566,
                     _592 };
    assign _6573 = _6568 ^ _6572;
    assign _6563 = g_crc_0[30:0];
    assign _6565 = { _6563,
                     _592 };
    assign _6574 = g_data_left_0 ? _6573 : _6565;
    assign _6575 = _876 ? g_crc_0 : _6574;
    assign _6576 = _1255 ? _6575 : g_crc_0;
    assign _6577 = _1247 ? _6576 : g_crc_0;
    assign _6604 = _846 ? _6603 : _6577;
    assign _6605 = _646 ? _411 : _6604;
    assign _6607 = _644 ? _2882 : _6605;
    assign _417 = _6607;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_crc_0 <= _2882;
        else
            g_crc_0 <= _417;
    end
    assign _4787 = g_crc_0[31:31];
    assign _4788 = _4787 ^ _409;
    assign _6623 = _6622 ? _6620 : g_lim_0;
    assign _6624 = g_len_cap_0 ? _6623 : g_lim_0;
    assign _418 = _6624;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_lim_0 <= _619;
        else
            g_lim_0 <= _418;
    end
    assign _1207 = { _619,
                     g_lim_0 };
    assign _420 = host_lane0_frame_bits;
    assign _5631 = g_sr_0[14:0];
    assign _5632 = { _5631,
                     _894 };
    assign _6625 = _1195 ? _5632 : g_sr_0;
    assign _6626 = _903 ? g_sr_0 : _6625;
    assign _6627 = _846 ? _6626 : g_sr_0;
    assign _6629 = _646 ? _2566 : _6627;
    assign _421 = _6629;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_sr_0 <= _2566;
        else
            g_sr_0 <= _421;
    end
    assign _6615 = g_sr_0[3:0];
    assign _423 = host_lane0_len_max;
    assign _6616 = _423 < _6615;
    assign _6617 = _6616 ? _423 : _6615;
    assign _6619 = { _592,
                     _6617,
                     _863 };
    assign _425 = host_lane0_skip;
    assign _6613 = { _2888,
                     _425 };
    assign _6620 = _6613 + _6619;
    assign _6621 = { _619,
                     _6620 };
    assign _6622 = _6621 < _420;
    assign _6650 = _6622 ? _594 : g_len_known_0;
    assign _427 = host_lane0_len_pos;
    assign _6636 = g_cnt_0[5:0];
    assign _6637 = _6636 == _427;
    assign _6632 = g_cnt_0[15:6];
    assign _6634 = _6632 == _3399;
    assign _429 = host_lane0_crc_resid;
    assign _6630 = ~ _429;
    assign _431 = host_lane0_len_en;
    assign _6631 = _431 & _6630;
    assign _6635 = _6631 & _6634;
    assign _6638 = _6635 & _6637;
    assign _6640 = _6638 ? _594 : g_len_cap_0;
    assign _6641 = _1210 ? _6640 : g_len_cap_0;
    assign _6642 = _1195 ? _6641 : g_len_cap_0;
    assign _6643 = _903 ? g_len_cap_0 : _6642;
    assign _6644 = _846 ? _6643 : g_len_cap_0;
    assign _6646 = g_len_cap_0 ? _592 : _6644;
    assign _6648 = _646 ? _592 : _6646;
    assign _432 = _6648;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_len_cap_0 <= _592;
        else
            g_len_cap_0 <= _432;
    end
    assign _6651 = g_len_cap_0 ? _6650 : g_len_known_0;
    assign _6653 = _646 ? _592 : _6651;
    assign _433 = _6653;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_len_known_0 <= _592;
        else
            g_len_known_0 <= _433;
    end
    assign _1208 = g_len_known_0 ? _1207 : _420;
    assign _6681 = g_cnt_0 + _6987;
    assign _1196 = _846 & _1195;
    assign _1210 = _1196 & g_data_left_0;
    assign _6682 = _1210 ? _6681 : _6679;
    assign _1195 = ~ _876;
    assign _6683 = _1195 ? _6682 : _6679;
    assign _6656 = _903 ? _6655 : _894;
    assign _6654 = _1255 ? _5026 : g_last_0;
    assign _6655 = _1247 ? _6654 : g_last_0;
    assign _6657 = _846 ? _6656 : _6655;
    assign _6659 = _646 ? _594 : _6657;
    assign _434 = _6659;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_last_0 <= vdd;
        else
            g_last_0 <= _434;
    end
    assign _899 = ~ g_last_0;
    assign _896 = _441 == _2837;
    assign _900 = _896 ? _899 : gnd;
    assign _6661 = _470 == _2837;
    assign _6662 = _6661 ? _666 : g_prev_0;
    assign _6663 = _846 ? _6662 : g_prev_0;
    assign _6665 = _646 ? _594 : _6663;
    assign _435 = _6665;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _435;
    end
    assign _893 = _666 == g_prev_0;
    assign _6666 = _762 ? _666 : _889;
    assign _6667 = _846 ? _889 : _6666;
    assign _436 = _6667;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _889 <= _592;
        else
            _889 <= _436;
    end
    assign _885 = ~ _762;
    assign _6669 = _762 ? _594 : _883;
    assign _6671 = _846 ? _592 : _6669;
    assign _6673 = _646 ? _592 : _6671;
    assign _437 = _6673;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _883 <= _592;
        else
            _883 <= _437;
    end
    assign _879 = ~ _654;
    assign _880 = _677 & _879;
    assign _884 = _880 & _883;
    assign _886 = _884 & _885;
    assign _890 = _886 ? _889 : _666;
    assign _878 = _470 == _2837;
    assign _894 = _878 ? _893 : _890;
    assign _901 = _894 == _900;
    assign _902 = ~ _901;
    assign _903 = _876 & _902;
    assign _6684 = _903 ? _6679 : _6683;
    assign _6675 = g_cnt_0 + _6987;
    assign _6676 = g_data_left_0 ? _6675 : g_cnt_0;
    assign _6677 = _876 ? g_cnt_0 : _6676;
    assign _6678 = _1255 ? _6677 : g_cnt_0;
    assign _6679 = _1247 ? _6678 : g_cnt_0;
    assign _6685 = _846 ? _6684 : _6679;
    assign _6687 = _646 ? _2566 : _6685;
    assign _438 = _6687;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_cnt_0 <= _2566;
        else
            g_cnt_0 <= _438;
    end
    assign g_data_left_0 = g_cnt_0 < _1208;
    assign _5025 = g_data_left_0 ? _5024 : _4788;
    assign _5026 = _876 ? _900 : _5025;
    assign _6693 = _5026 == g_last_0;
    assign _6691 = g_run_0 == _863;
    assign _6692 = ~ _6691;
    assign _6694 = _6692 & _6693;
    assign _6698 = _6694 ? _6697 : _904;
    assign _6689 = _441 == _3458;
    assign _6703 = _6689 ? _6702 : _6698;
    assign _6704 = _1255 ? _6703 : g_run_0;
    assign _6705 = _1247 ? _6704 : g_run_0;
    assign _6723 = _846 ? _6722 : _6705;
    assign _6725 = _646 ? _863 : _6723;
    assign _439 = _6725;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_run_0 <= _863;
        else
            g_run_0 <= _439;
    end
    assign _875 = g_run_0 == _197;
    assign _441 = host_lane0_stuff;
    assign _870 = _441 == _2888;
    assign _871 = ~ _870;
    assign _876 = _871 & _875;
    assign _1248 = _876 | g_data_left_0;
    assign _1255 = _1248 | _1254;
    assign _6739 = _1255 ? _6738 : _594;
    assign _6740 = _1247 ? _6739 : f_lane0_out;
    assign _6732 = ~ _1246;
    assign _6729 = _470 == _3458;
    assign _6726 = ~ _481;
    assign _6727 = _651 & _6726;
    assign _6730 = _6727 & _6729;
    assign _6731 = _6730 & _845;
    assign _6733 = _6731 & _6732;
    assign _6741 = _6733 ? _4783 : _6740;
    assign _6743 = _861 ? _594 : _6741;
    assign _6745 = _1230 ? _594 : _6743;
    assign _6747 = _646 ? _594 : _6745;
    assign _6749 = _644 ? _594 : _6747;
    assign _442 = _6749;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _442;
    end
    assign _859 = _666 == f_lane0_out;
    assign _860 = ~ _859;
    assign _853 = _470 == _3458;
    assign _854 = ~ _853;
    assign _850 = ~ _476;
    assign _444 = host_lane0_readback;
    assign _847 = ~ _481;
    assign _848 = _651 & _847;
    assign _849 = _848 & _444;
    assign _851 = _849 & _850;
    assign _855 = _851 & _854;
    assign _856 = _855 & _845;
    assign _861 = _856 & _860;
    assign _4382 = _861 | _1230;
    assign _4383 = _4382 | _646;
    assign _4384 = _4383 | _644;
    assign _6752 = _4384 ? _592 : _6750;
    assign _445 = _6752;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_ck_slot_0 <= _592;
        else
            g_ck_slot_0 <= _445;
    end
    assign _4387 = ~ _476;
    assign _447 = host_lane0_ck_en;
    assign _4385 = ~ _481;
    assign _4386 = _4385 & _447;
    assign _4388 = _4386 & _4387;
    assign _4390 = _4388 & _651;
    assign _4394 = _4390 & g_ck_slot_0;
    assign _4395 = _4394 & _845;
    assign f_strobe0 = _4395 & _4396;
    assign _6753 = f_strobe0 | f_strobe1;
    assign _448 = _6753;
    assign _6767 = f_strobes[6:0];
    assign _6768 = { _6767,
                     _448 };
    assign _450 = host_lane1_samp_lane;
    assign _452 = host_lane1_dir;
    assign _6762 = f_lane_cmd == _3192;
    assign _6763 = _6762 & _452;
    assign _6764 = _6763 & _450;
    assign _6758 = f_lane_cmd == _904;
    assign _6759 = _6758 & _481;
    assign _6760 = _6759 & _474;
    assign _6765 = _6760 | _6764;
    assign _6755 = f_lane_cmd == _866;
    assign _6756 = _6755 | _515;
    assign _6766 = _6756 | _6765;
    assign _453 = _6766;
    assign _6770 = _453 ? _619 : _6768;
    assign _454 = _6770;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_strobes <= _619;
        else
            f_strobes <= _454;
    end
    assign _835 = f_strobes[0:0];
    assign _456 = host_lane0_samp_dly;
    always @* begin
        case (_456)
        0:
            f_samp0 = _835;
        1:
            f_samp0 = _836;
        2:
            f_samp0 = _837;
        3:
            f_samp0 = _838;
        4:
            f_samp0 = _839;
        5:
            f_samp0 = _840;
        6:
            f_samp0 = _841;
        default:
            f_samp0 = _842;
        endcase
    end
    assign _829 = ~ _823;
    assign _830 = _826 & _829;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _826 <= _592;
        else
            _826 <= _823;
    end
    assign _827 = ~ _826;
    assign _819 = _564[7:7];
    assign _818 = _564[6:6];
    assign _817 = _564[5:5];
    assign _816 = _564[4:4];
    assign _815 = _564[3:3];
    assign _814 = _564[2:2];
    assign _813 = _564[1:1];
    assign _812 = _564[0:0];
    assign _458 = host_lane0_clk_pin;
    always @* begin
        case (_458)
        0:
            _820 = _812;
        1:
            _820 = _813;
        2:
            _820 = _814;
        3:
            _820 = _815;
        4:
            _820 = _816;
        5:
            _820 = _817;
        6:
            _820 = _818;
        default:
            _820 = _819;
        endcase
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _823 <= _592;
        else
            _823 <= _820;
    end
    assign _828 = _823 & _827;
    assign _460 = host_lane0_clk_edge;
    assign _831 = _460 ? _830 : _828;
    assign _844 = _653 ? f_samp0 : _831;
    assign _1243 = g_ph_0 == _2566;
    assign _787 = _762 & _786;
    assign _788 = _787 & g_hoff_0;
    assign _1240 = ~ _788;
    assign _1239 = ~ _782;
    assign _1241 = _1239 & _1240;
    assign _1244 = _1241 & _1243;
    assign _1245 = _680 ? vdd : _1244;
    assign _1246 = _654 ? _844 : _1245;
    assign _1237 = ~ _481;
    assign _1236 = _651 | _1235;
    assign _1238 = _1236 & _1237;
    assign _1247 = _1238 & _1246;
    assign _3112 = _1247 & _3084;
    assign _3114 = _3112 & _3113;
    assign _6771 = ~ _481;
    assign _6772 = _483 & _6771;
    assign _6773 = _6772 & _3114;
    assign _6777 = _6773 ? _592 : _6775;
    assign _6779 = _5036 ? _592 : _6777;
    assign _6781 = _5034 ? _592 : _6779;
    assign _461 = _6781;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5049 <= _592;
        else
            _5049 <= _461;
    end
    assign _6783 = _5049 | _6782;
    assign _462 = _6783;
    assign _1232 = ~ _481;
    assign _1233 = _483 & _1232;
    assign _1234 = _675 & _1233;
    assign _1235 = _1234 & _462;
    assign _4732 = _675 & _673;
    assign _4731 = _651 | _683;
    assign _4733 = _4731 | _4732;
    assign _4734 = _4733 | _1235;
    assign _4736 = _4734 & _4735;
    assign _6794 = _4736 ? _6793 : g_ph_0;
    assign _6796 = _646 ? _2566 : _6794;
    assign _463 = _6796;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_ph_0 <= _2566;
        else
            g_ph_0 <= _463;
    end
    assign _783 = g_ph_0 < _768;
    assign _713 = _705[7:7];
    assign _712 = _705[6:6];
    assign _711 = _705[5:5];
    assign _710 = _705[4:4];
    assign _709 = _705[3:3];
    assign _708 = _705[2:2];
    assign _707 = _705[1:1];
    assign _465 = pins_hn;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _705 <= _619;
        else
            _705 <= _465;
    end
    assign _706 = _705[0:0];
    always @* begin
        case (_472)
        0:
            _714 = _706;
        1:
            _714 = _707;
        2:
            _714 = _708;
        3:
            _714 = _709;
        4:
            _714 = _710;
        5:
            _714 = _711;
        6:
            _714 = _712;
        default:
            _714 = _713;
        endcase
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _717 <= _592;
        else
            _717 <= _714;
    end
    assign _718 = _717 == _666;
    assign _737 = ~ g_hoff_0;
    assign _738 = _737 & _718;
    assign _786 = _738 ? _785 : _783;
    assign _777 = _742[17:0];
    assign _775 = _742[18:18];
    assign _776 = ~ _775;
    assign _778 = { _776,
                    _777 };
    assign _773 = _770[17:0];
    assign _764 = _468[15:1];
    assign _765 = { _592,
                    _764 };
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _768 <= _2566;
        else
            _768 <= _765;
    end
    assign gnd = 1'b0;
    assign _770 = { gnd,
                    _768,
                    _2837 };
    assign _771 = _770[18:18];
    assign _772 = ~ _771;
    assign _774 = { _772,
                    _773 };
    assign _779 = _774 < _778;
    assign _6797 = _779 | _786;
    assign _6798 = _762 & _6797;
    assign _6803 = _6798 ? _6802 : _6801;
    assign _6805 = _646 ? _592 : _6803;
    assign _466 = _6805;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_hoff_0 <= _592;
        else
            g_hoff_0 <= _466;
    end
    assign _720 = g_hoff_0 & _719;
    assign _736 = _720 ? _735 : _734;
    assign _742 = { _736,
                    _741,
                    vdd };
    assign _743 = _742[18:18];
    assign _744 = ~ _743;
    assign _746 = { _744,
                    _745 };
    assign _698 = _695[17:0];
    assign _691 = { _863,
                    _468 };
    assign _468 = host_lane0_div_int;
    assign _687 = _468[15:1];
    assign _689 = { _2888,
                    _687,
                    _2888 };
    assign _692 = _689 - _691;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _695 <= _754;
        else
            _695 <= _692;
    end
    assign _696 = _695[18:18];
    assign _697 = ~ _696;
    assign _699 = { _697,
                    _698 };
    assign _747 = _699 < _746;
    assign _761 = _747 & _760;
    assign _683 = g_mode_0 == _2809;
    assign _684 = _651 | _683;
    assign _681 = _673 & _677;
    assign _685 = _681 & _684;
    assign _762 = _685 & _761;
    assign _780 = _762 & _779;
    assign _782 = _780 & _781;
    assign _808 = _782 ? _807 : _806;
    assign _470 = host_lane0_code;
    assign _677 = _470 == _3458;
    assign _678 = ~ _677;
    assign _679 = _675 | _678;
    assign _672 = ~ _654;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _669 <= _592;
        else
            _669 <= _666;
    end
    assign _662 = _564[7:7];
    assign _661 = _564[6:6];
    assign _660 = _564[5:5];
    assign _659 = _564[4:4];
    assign _658 = _564[3:3];
    assign _657 = _564[2:2];
    assign _656 = _564[1:1];
    assign _655 = _564[0:0];
    assign _472 = host_lane0_data_pin;
    always @* begin
        case (_472)
        0:
            _663 = _655;
        1:
            _663 = _656;
        2:
            _663 = _657;
        3:
            _663 = _658;
        4:
            _663 = _659;
        5:
            _663 = _660;
        6:
            _663 = _661;
        default:
            _663 = _662;
        endcase
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _666 <= _592;
        else
            _666 <= _663;
    end
    assign _670 = _666 ^ _669;
    assign _671 = _481 & _670;
    assign _673 = _671 & _672;
    assign _680 = _673 & _679;
    assign _811 = _680 ? _810 : _808;
    assign _474 = host_lane0_samp_lane;
    assign _653 = _481 & _474;
    assign _476 = host_lane0_clk_pin_en;
    assign _654 = _476 | _653;
    assign _845 = _654 ? _844 : _811;
    assign _651 = g_mode_0 == _3458;
    assign _652 = _651 & _481;
    assign _846 = _652 & _845;
    assign _6867 = _846 ? _6866 : _6815;
    assign _1230 = f_lane_cmd == _865;
    assign _6869 = _1230 ? _2888 : _6867;
    assign _6547 = f_lane_cmd == _3196;
    assign _6876 = _6547 ? _6875 : _6869;
    assign _646 = f_lane_cmd == _904;
    assign _6883 = _646 ? _6882 : _6876;
    assign _643 = f_lane_cmd == _866;
    assign _644 = _643 | _515;
    assign _6885 = _644 ? _2888 : _6883;
    assign _477 = _6885;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            g_mode_0 <= _2888;
        else
            g_mode_0 <= _477;
    end
    assign _675 = g_mode_0 == _2837;
    assign _3139 = _675 | _651;
    assign _5036 = f_lane_cmd == _904;
    assign _6891 = _5036 ? _594 : _5044;
    assign _5032 = f_lane_cmd == _866;
    assign _4323 = _2065[90:88];
    assign _4322 = _2059[90:88];
    assign _4321 = _2053[90:88];
    assign _4320 = _1485[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4320;
        1:
            f_w_tx_pin = _4321;
        2:
            f_w_tx_pin = _4322;
        default:
            f_w_tx_pin = _4323;
        endcase
    end
    assign _4316 = _2065[87:87];
    assign _4315 = _2059[87:87];
    assign _4314 = _2053[87:87];
    assign _4313 = _1485[87:87];
    always @* begin
        case (f_winner)
        0:
            _4317 = _4313;
        1:
            _4317 = _4314;
        2:
            _4317 = _4315;
        default:
            _4317 = _4316;
        endcase
    end
    assign _6886 = ~ _4317;
    assign _6887 = _2583 & _6886;
    assign _6889 = _6887 ? f_w_tx_pin : _863;
    assign f_lane_cmd = _6889;
    assign _5030 = f_lane_cmd == _865;
    assign _5033 = _5030 | _5032;
    assign _5034 = _5033 | _515;
    assign _6893 = _5034 ? _592 : _6891;
    assign _479 = _6893;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _5044 <= _592;
        else
            _5044 <= _479;
    end
    assign _481 = host_lane0_dir;
    assign _5040 = ~ _481;
    assign _483 = host_pkt0_en;
    assign _5041 = _483 & _5040;
    assign _5045 = _5041 & _5044;
    assign _5046 = _5045 & _3139;
    assign _5051 = _5046 & _5050;
    assign _5056 = _5051 & _5055;
    assign f_pkt_tx_req0 = _5056 & _3303;
    assign _5060 = f_pkt_tx_req0 | _5059;
    assign f_pkt_g0 = _5039 & _5060;
    assign _6894 = f_pkt_g0 & _5059;
    assign _6896 = _6894 | _6895;
    assign _6898 = _6896 | _6897;
    assign _485 = host_spec_locs_we;
    assign f_spec_we = _485 & _554;
    assign _6900 = f_spec_we ? _592 : _6898;
    assign _486 = _6900;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _3245 <= _592;
        else
            _3245 <= _486;
    end
    assign _5038 = ~ _3245;
    assign _3257 = ~ f_sweeping;
    assign _488 = host_rec_we;
    assign _3256 = _488 & _554;
    assign f_store_we = _3256 & _3257;
    assign _6904 = f_pf_n + _904;
    assign _6905 = _6902 ? _6904 : f_pf_n;
    assign _6907 = _4724 ? _863 : _6905;
    assign _6908 = _4676 ? _863 : _6907;
    assign _489 = _6908;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pf_n <= _863;
        else
            f_pf_n <= _489;
    end
    assign _3251 = f_pf_n[2:2];
    assign _3252 = ~ _3251;
    assign _3247 = f_beat_r < _866;
    assign _3253 = _1456 ? _3252 : _3247;
    assign f_fetch_rd = f_in_fetch & _3253;
    assign _3255 = f_fetch_rd | f_sweeping;
    assign _3259 = _3255 | f_store_we;
    assign _5037 = ~ _3259;
    assign _5039 = _5037 & _5038;
    assign _5866 = _5039 & _5865;
    assign _5889 = _5866 & _5888;
    assign _5894 = _5889 & _5893;
    assign _5895 = _5894 & f_in_eval;
    assign _5896 = _5895 & _510;
    assign _5897 = _5896 & f_pf_on;
    assign _5900 = _5897 & _5899;
    assign _6902 = _5900 | _6901;
    assign _6910 = _4724 ? _592 : _6902;
    assign _6911 = _4676 ? _592 : _6910;
    assign _490 = _6911;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pf_infl <= _592;
        else
            f_pf_infl <= _490;
    end
    assign _6915 = f_pf_infl & _6914;
    assign _6916 = _6915 ? _289 : f_shadow0;
    assign _491 = _6916;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_shadow0 <= _1473;
        else
            f_shadow0 <= _491;
    end
    assign _1566 = f_shadow0[63:0];
    assign _4557 = _1566[26:24];
    assign _4556 = _1559[26:24];
    assign _4558 = _1456 ? _4557 : _4556;
    assign _4554 = _2065[93:91];
    assign _4553 = _2059[93:91];
    assign _4552 = _2053[93:91];
    assign _4551 = _1485[93:91];
    always @* begin
        case (f_winner)
        0:
            _4555 = _4551;
        1:
            _4555 = _4552;
        2:
            _4555 = _4553;
        default:
            _4555 = _4554;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4558 : _4555;
    assign _6917 = f_a_rst[1:1];
    assign _6918 = f_act_en & _6917;
    assign _6934 = _6918 ? _6933 : _6931;
    assign _6936 = _546 ? _2566 : _6934;
    assign _492 = _6936;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1518 <= _2566;
        else
            _1518 <= _492;
    end
    assign _2097 = _2053[25:24];
    always @* begin
        case (_2097)
        0:
            _2098 = f_clk0;
        1:
            _2098 = _1518;
        2:
            _2098 = _1521;
        default:
            _2098 = _1521;
        endcase
    end
    assign _2100 = _2098 == _3384;
    assign _2191 = _2100 ? _2190 : _2187;
    assign _1501 = { f_in_eval,
                     f_in_eval };
    assign _1502 = { _1501,
                     _1501 };
    assign _1503 = { _1502,
                     _1502 };
    assign _2065 = f_rec[511:400];
    assign f_chgmask3 = _2065[23:16];
    assign _2059 = f_rec[399:288];
    assign f_chgmask2 = _2059[23:16];
    assign f_chgmask0 = _1485[23:16];
    always @* begin
        case (f_winner)
        0:
            _6942 = f_chgmask0;
        1:
            _6942 = f_chgmask1;
        2:
            _6942 = f_chgmask2;
        default:
            _6942 = f_chgmask3;
        endcase
    end
    assign _6943 = _2583 ? _6942 : _619;
    assign _6944 = ~ _6943;
    assign f_watch = _1559[57:50];
    assign _6939 = ~ f_watch;
    assign _6940 = f_changed_all & _6939;
    assign _6945 = _6940 & _6944;
    assign _494 = host_keep_chg;
    assign _6937 = f_in_eval & _494;
    assign _6946 = _6937 ? _6945 : _619;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6949 <= _619;
        else
            _6949 <= _6946;
    end
    assign f_kept = _6949;
    assign _1504 = f_kept & _1503;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _570 <= _619;
        else
            _570 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _570;
    assign _6951 = _552 == _3458;
    assign _6953 = _6951 ? _619 : f_changed;
    assign _6950 = _552 == _2837;
    assign _6954 = _6950 ? f_changed_all : _6953;
    assign _6956 = _546 ? _619 : _6954;
    assign _496 = _6956;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_changed <= _619;
        else
            f_changed <= _496;
    end
    assign _1500 = f_changed | f_chg_now;
    assign f_changed_all = _1500 | _1504;
    assign _2091 = f_changed_all & f_chgmask1;
    assign _2093 = _2091 == _619;
    assign _2094 = ~ _2093;
    assign f_chgmask1 = _2053[23:16];
    assign _2090 = f_chgmask1 == _619;
    assign _2095 = _2090 | _2094;
    assign _2084 = _2053[7:0];
    assign _2082 = _2053[15:8];
    assign _498 = pins_in;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _564 <= _619;
        else
            _564 <= _498;
    end
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pins_s <= _619;
        else
            f_pins_s <= _564;
    end
    assign _2083 = f_pins_s ^ _2082;
    assign _2085 = _2083 & _2084;
    assign _2087 = _2085 == _619;
    assign _2053 = f_rec[287:176];
    assign f_valid1 = _2053[111:111];
    assign _2088 = f_valid1 & _2087;
    assign _2096 = _2088 & _2095;
    assign _2192 = _2096 & _2191;
    assign _2202 = _2192 & _2201;
    assign _2241 = _2202 & _2240;
    assign _2242 = f_in_eval & _2241;
    assign _2246 = _2242 & _2245;
    assign f_fire1 = _2246 & _2080;
    assign _2589 = f_fire1 ? _2837 : _2587;
    assign f_winner = f_fire0 ? _2888 : _2589;
    always @* begin
        case (f_winner)
        0:
            _6966 = _4678;
        1:
            _6966 = _4682;
        2:
            _6966 = _4687;
        default:
            _6966 = _4692;
        endcase
    end
    assign _6967 = _6966 == _1454;
    assign _6968 = ~ _6967;
    assign _6969 = _6968 ? _6966 : _1454;
    assign _500 = host_recover_loc;
    assign _6960 = _546 ? _500 : _6959;
    assign _501 = _6960;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _6959 <= _1453;
        else
            _6959 <= _501;
    end
    assign f_policy = _1559[59:58];
    assign _6963 = f_policy == _3458;
    assign _6964 = _6963 ? _6959 : _1454;
    assign _6965 = f_viol_now ? _6964 : _1454;
    assign _6970 = _2583 ? _6969 : _6965;
    assign _6961 = _552 == _3458;
    assign _6971 = _6961 ? _6970 : _1454;
    assign _6972 = _546 ? _162 : _6971;
    assign _502 = _6972;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1454 <= _1453;
        else
            _1454 <= _502;
    end
    assign _4678 = _1485[110:105];
    assign _4679 = _4678 == _1454;
    assign _4680 = ~ _4679;
    assign _4681 = f_valid0 & _4680;
    assign _4686 = _4681 | _4685;
    assign _4691 = _4686 | _4690;
    assign _4696 = _4691 | _4695;
    assign _4677 = f_in_eval & _510;
    assign _4697 = _4677 & _4696;
    assign _4724 = _4697 & _4723;
    assign _6974 = _4724 ? _594 : f_pf_on;
    assign _4674 = ~ _1456;
    assign _4675 = f_in_fetch & _4674;
    assign _4673 = _546 | _1468;
    assign _4676 = _4673 | _4675;
    assign _6976 = _4676 ? _592 : _6974;
    assign _503 = _6976;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pf_on <= _592;
        else
            f_pf_on <= _503;
    end
    assign vdd = 1'b1;
    assign _505 = clear;
    assign _507 = clock;
    assign _6977 = ~ _1468;
    assign _6978 = _1456 & _6977;
    assign _508 = _6978;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1442 <= _592;
        else
            _1442 <= _508;
    end
    assign _510 = host_fetch_ahead;
    assign _1443 = _510 | _1442;
    assign _1438 = f_beat_r == _863;
    assign _1439 = f_in_fetch & _1438;
    assign _1444 = _1439 & _1443;
    assign _1448 = _1444 & f_pf_on;
    assign _1456 = _1448 & _1455;
    assign _1468 = _1456 & _1467;
    assign _1435 = f_beat_r == _866;
    assign _1436 = f_in_fetch & _1435;
    assign f_entry_now = _1436 | _1468;
    assign f_act_en = f_entry_now | _2583;
    assign _6980 = f_act_en & _6979;
    assign _6996 = _6980 ? _6995 : _6993;
    assign _6998 = _546 ? _2566 : _6996;
    assign _511 = _6998;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_clk0 <= _2566;
        else
            f_clk0 <= _511;
    end
    assign _2859 = _1559[33:32];
    always @* begin
        case (_2859)
        0:
            _2860 = f_clk0;
        1:
            _2860 = _1518;
        2:
            _2860 = _1521;
        default:
            _2860 = _1521;
        endcase
    end
    assign _2858 = _1559[49:34];
    assign _2861 = _2858 < _2860;
    assign _1559 = f_rec[63:0];
    assign _2856 = _1559[31:31];
    assign _2854 = ~ _2583;
    assign _2855 = f_in_eval & _2854;
    assign _2857 = _2855 & _2856;
    assign _2862 = _2857 & _2861;
    assign _2867 = _2862 & _2866;
    assign _2875 = _2867 | f_unexp_now;
    assign f_viol_now = _2875 | f_amb_now;
    assign _7004 = f_viol_now ? _7003 : f_beat_r;
    assign _7007 = _2583 ? _7006 : _7004;
    assign _7000 = _552 == _3458;
    assign _7008 = _7000 ? _7007 : f_beat_r;
    assign _6999 = _552 == _2837;
    assign _7013 = _6999 ? _7012 : _7008;
    assign _7015 = _546 ? _863 : _7013;
    assign _512 = _7015;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_beat_r <= _863;
        else
            f_beat_r <= _512;
    end
    assign _1527 = f_beat_r == _863;
    assign f_in_fetch = _552 == _2837;
    assign _1528 = f_in_fetch & _1527;
    assign _7020 = _1528 ? _2445 : _7019;
    assign _7016 = _552 == _2837;
    assign _7021 = _7016 ? _7020 : _1474;
    assign _513 = _7021;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _1474 <= _1473;
        else
            _1474 <= _513;
    end
    assign f_rec = { _1474,
                     _1477,
                     _1480,
                     _1483 };
    assign _1485 = f_rec[175:64];
    assign f_valid0 = _1485[111:111];
    assign _1493 = f_valid0 & _1492;
    assign _1511 = _1493 & _1510;
    assign _1897 = _1511 & _1896;
    assign _1991 = _1897 & _1990;
    assign _2038 = _1991 & _2037;
    assign f_in_eval = _552 == _3458;
    assign _2039 = f_in_eval & _2038;
    assign _2048 = _2039 & _2047;
    assign f_fire0 = _2048 & _2080;
    assign _2248 = f_fire0 | f_fire1;
    assign _2415 = _2248 | f_fire2;
    assign _2583 = _2415 | f_fire3;
    assign _7040 = _2583 ? _7039 : _7037;
    assign _7025 = _552 == _2809;
    assign _7027 = _7025 ? _2888 : _552;
    assign _7023 = _552 == _3458;
    assign _7041 = _7023 ? _7040 : _7027;
    assign _7022 = _552 == _2837;
    assign _7044 = _7022 ? _7043 : _7041;
    assign _515 = host_stop;
    assign _7046 = _515 ? _2888 : _7044;
    assign _7048 = _546 ? _2837 : _7046;
    assign _516 = _7048;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            _552 <= _2888;
        else
            _552 <= _516;
    end
    assign _554 = _552 == _2888;
    assign _518 = host_verify;
    assign _4404 = _518 & _554;
    assign _4406 = _4404 & _4405;
    assign _7050 = _4406 ? _594 : f_sweeping;
    assign _7060 = f_sweeping ? _7059 : _7050;
    assign _519 = _7060;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_sweeping <= _592;
        else
            f_sweeping <= _519;
    end
    assign _7073 = f_sweeping ? _7072 : _7066;
    assign _520 = _7073;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_image_valid <= _592;
        else
            f_image_valid <= _520;
    end
    assign _522 = host_start;
    assign _533 = _522 & f_image_valid;
    assign _543 = _533 & _542;
    assign _546 = _543 & _545;
    assign _7108 = _546 ? _619 : _7106;
    assign _523 = _7108;
    always @(posedge _507 or posedge _505) begin
        if (_505)
            f_pout <= _619;
        else
            f_pout <= _523;
    end
    assign _2696 = f_pout[7:7];
    assign _525 = host_pin_src;
    assign _2692 = _525[23:21];
    always @* begin
        case (_2692)
        0:
            _2703 = _2696;
        1:
            _2703 = f_lane0_out;
        2:
            _2703 = _2697;
        3:
            _2703 = _2698;
        4:
            _2703 = _2700;
        5:
            _2703 = f_lane1_out;
        6:
            _2703 = _2701;
        default:
            _2703 = _2702;
        endcase
    end
    assign _527 = host_pin_src_hi;
    assign _2691 = _527[7:7];
    assign _2713 = _2691 ? _2712 : _2703;
    assign _2798 = { _2713,
                     _2725,
                     _2737,
                     _2749,
                     _2761,
                     _2773,
                     _2785,
                     _2797 };
    assign _7110 = _2798 & _7109;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7110;
    assign pins_oe = _4359;
    assign st_running = _4285;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1454;
    assign st_accepting = _4284;
    assign st_taken = _2853;
    assign st_taken_edge = _2892;
    assign st_viol = _2879;
    assign st_viol_kind = _2889;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1280;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4280;
    assign st_rx_empty = _4066;
    assign st_vlog_data = _4064;
    assign st_vlog_empty = _3365;
    assign st_cov_rdata = _3516;
    assign st_irq = _3369;
    assign st_halted_viol = _3323;
    assign st_rx_overflow = _3316;
    assign st_vlog_overflow = _3232;
    assign st_cov_overrun = _3225;
    assign st_host_err = _3209;
    assign st_host_err_cause = _3214;
    assign st_lane_active = _3140;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3130;
    assign st_tx_underrun = _3106;
    assign st_digest = _2883;
    assign st_trip = trip_r;
    assign st_drops = _2690;
    assign st_lane_status = _1194;
    assign st_pkt_busy = _299;
    assign st_pkt_rdata = _620;
    assign st_pkt_cnt = _614;
    assign st_cnt = _607;
    assign st_crc = _604;
    assign st_spec_locs = _538;
    assign st_trace_ptr = _601;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _593;

endmodule
