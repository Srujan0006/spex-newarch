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
    host_lane0_stuff_len,
    host_tx_push,
    host_lane1_stuff_len,
    host_lane1_ck_en,
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_match_b,
    host_crc_cfg,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_poly,
    host_lane1_lsb_first,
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
    host_rx_inv,
    host_rx_group,
    host_rx_map,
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
    input [2:0] host_lane0_stuff_len;
    input host_tx_push;
    input [2:0] host_lane1_stuff_len;
    input host_lane1_ck_en;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input [7:0] host_match_b;
    input [2:0] host_crc_cfg;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [31:0] host_lane1_poly;
    input host_lane1_lsb_first;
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
    input host_rx_inv;
    input [4:0] host_rx_group;
    input [39:0] host_rx_map;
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
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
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

    wire _600;
    wire _602;
    wire _603;
    wire _604;
    wire _606;
    wire _1;
    reg _601;
    wire [23:0] _622;
    wire [7:0] _627;
    wire [7:0] _649;
    wire [7:0] _9;
    reg [7:0] _628;
    wire [2:0] _881;
    wire [2:0] _922;
    wire [2:0] _923;
    wire [2:0] _884;
    wire [2:0] _883;
    wire [2:0] _885;
    wire [2:0] _886;
    wire [2:0] _924;
    wire [2:0] _926;
    wire [2:0] _928;
    wire [2:0] _12;
    reg [2:0] _882;
    wire [7:0] _1221;
    wire [2:0] _1196;
    wire [2:0] _1158;
    wire [2:0] _1159;
    wire [2:0] _1197;
    wire [2:0] _1199;
    wire [2:0] _1201;
    wire [2:0] _13;
    reg [2:0] _1155;
    wire [7:0] _1211;
    wire [15:0] _1222;
    wire [7:0] _1343;
    wire [7:0] _1344;
    wire [7:0] _1339;
    wire _1340;
    wire _1341;
    wire _1332;
    wire _1329;
    wire _1330;
    wire _1326;
    wire _1323;
    wire _1324;
    wire _1325;
    wire _1327;
    wire _1331;
    wire _1333;
    wire _1322;
    wire _1334;
    wire _1335;
    wire _1342;
    wire [7:0] _1345;
    wire [7:0] _1347;
    wire [7:0] _15;
    reg [7:0] _1338;
    wire [7:0] _1474;
    wire _1470;
    wire _1471;
    wire _1462;
    wire _1459;
    wire _1460;
    wire _1456;
    wire _1453;
    wire _1454;
    wire _1455;
    wire _1457;
    wire _1461;
    wire _1463;
    wire _1321;
    wire _1451;
    wire _1452;
    wire _1464;
    wire _1465;
    wire _1472;
    wire [7:0] _1475;
    wire [7:0] _1477;
    wire [7:0] _16;
    reg [7:0] _1468;
    wire [7:0] _2693;
    wire _2689;
    wire _2690;
    wire _2683;
    wire _2684;
    wire _2691;
    wire [7:0] _2694;
    wire [7:0] _2696;
    wire [7:0] _17;
    reg [7:0] _2687;
    wire [7:0] _2708;
    wire _2704;
    wire _2705;
    wire _2706;
    wire [7:0] _2709;
    wire [7:0] _2711;
    wire [7:0] _18;
    reg [7:0] _2702;
    wire [7:0] _2738;
    wire _2734;
    wire _2735;
    wire _2729;
    wire _2736;
    wire [7:0] _2739;
    wire _20;
    wire [7:0] _2741;
    wire [7:0] _21;
    reg [7:0] _2732;
    wire [39:0] _2742;
    wire [3:0] _2852;
    wire _2892;
    wire _2893;
    wire [1:0] _2889;
    wire _2890;
    wire _2894;
    reg [7:0] _2884;
    wire [7:0] _2875;
    wire [7:0] _2876;
    wire [7:0] _2877;
    reg [7:0] _2880;
    wire [7:0] _2867;
    wire [7:0] _23;
    wire [7:0] _2868;
    reg [7:0] _2871;
    wire [7:0] _2881;
    wire [7:0] _2885;
    wire _2887;
    wire _2888;
    wire _2864;
    wire _2865;
    wire [1:0] _2861;
    wire _2862;
    wire _2866;
    wire _2858;
    wire [5:0] _2856;
    wire _2857;
    wire _2859;
    wire _2855;
    wire _2860;
    wire [3:0] f_trip_now;
    wire [3:0] _2896;
    wire [3:0] _2898;
    wire [3:0] _24;
    reg [3:0] trip_r;
    wire [31:0] _2934;
    wire [31:0] _3110;
    wire _3108;
    wire [31:0] _3111;
    wire _3100;
    wire [31:0] _3103;
    wire _3092;
    wire [31:0] _3095;
    wire _3084;
    wire [31:0] _3087;
    wire _3076;
    wire [31:0] _3079;
    wire _3068;
    wire [31:0] _3071;
    wire _3060;
    wire [31:0] _3063;
    wire _3052;
    wire [31:0] _3055;
    wire _3044;
    wire [31:0] _3047;
    wire _3036;
    wire [31:0] _3039;
    wire _3028;
    wire [31:0] _3031;
    wire _3020;
    wire [31:0] _3023;
    wire _3012;
    wire [31:0] _3015;
    wire _3004;
    wire [31:0] _3007;
    wire _2996;
    wire [31:0] _2999;
    wire _2988;
    wire [31:0] _2991;
    wire _2980;
    wire [31:0] _2983;
    wire _2972;
    wire [31:0] _2975;
    wire _2964;
    wire [31:0] _2967;
    wire _2956;
    wire [31:0] _2959;
    wire [11:0] _2950;
    wire [7:0] _2948;
    wire [5:0] _2947;
    wire [1:0] _2945;
    wire [1:0] _2946;
    wire [19:0] _2949;
    wire [31:0] _2951;
    wire [31:0] _2952;
    wire [30:0] _2953;
    wire [31:0] _2955;
    wire [31:0] _2960;
    wire [30:0] _2961;
    wire [31:0] _2963;
    wire [31:0] _2968;
    wire [30:0] _2969;
    wire [31:0] _2971;
    wire [31:0] _2976;
    wire [30:0] _2977;
    wire [31:0] _2979;
    wire [31:0] _2984;
    wire [30:0] _2985;
    wire [31:0] _2987;
    wire [31:0] _2992;
    wire [30:0] _2993;
    wire [31:0] _2995;
    wire [31:0] _3000;
    wire [30:0] _3001;
    wire [31:0] _3003;
    wire [31:0] _3008;
    wire [30:0] _3009;
    wire [31:0] _3011;
    wire [31:0] _3016;
    wire [30:0] _3017;
    wire [31:0] _3019;
    wire [31:0] _3024;
    wire [30:0] _3025;
    wire [31:0] _3027;
    wire [31:0] _3032;
    wire [30:0] _3033;
    wire [31:0] _3035;
    wire [31:0] _3040;
    wire [30:0] _3041;
    wire [31:0] _3043;
    wire [31:0] _3048;
    wire [30:0] _3049;
    wire [31:0] _3051;
    wire [31:0] _3056;
    wire [30:0] _3057;
    wire [31:0] _3059;
    wire [31:0] _3064;
    wire [30:0] _3065;
    wire [31:0] _3067;
    wire [31:0] _3072;
    wire [30:0] _3073;
    wire [31:0] _3075;
    wire [31:0] _3080;
    wire [30:0] _3081;
    wire [31:0] _3083;
    wire [31:0] _3088;
    wire [30:0] _3089;
    wire [31:0] _3091;
    wire [31:0] _3096;
    wire [30:0] _3097;
    wire [31:0] _3099;
    wire [31:0] _3104;
    wire [30:0] _3105;
    wire [31:0] _3107;
    wire [31:0] _3112;
    wire _2932;
    wire [31:0] _3113;
    reg _2901;
    wire _2902;
    wire [31:0] _3115;
    wire [31:0] _26;
    reg [31:0] _2935;
    wire _3148;
    wire _3153;
    wire _3137;
    wire _3142;
    wire _3154;
    wire _3130;
    wire _3131;
    wire _3155;
    wire _3160;
    wire _3162;
    wire _28;
    reg _3158;
    wire _3163;
    wire _3179;
    wire _3184;
    wire _3186;
    wire _30;
    reg _3182;
    wire [1:0] _3192;
    wire [2:0] _3267;
    wire [2:0] _3269;
    wire [2:0] _35;
    reg [2:0] _3266;
    wire _3262;
    wire [2:0] _3252;
    wire [2:0] _3248;
    wire [2:0] _3249;
    wire [2:0] _3253;
    wire [2:0] _3244;
    wire [2:0] _3243;
    wire [2:0] _3245;
    wire [2:0] _3242;
    wire [2:0] _3246;
    wire [2:0] _3254;
    wire _3230;
    wire _3226;
    wire _3227;
    wire _3228;
    wire _3229;
    wire _3231;
    wire _3239;
    wire _3219;
    wire _3220;
    wire _3218;
    wire _3221;
    wire _3222;
    wire _3223;
    wire _3215;
    wire _3216;
    wire [1:0] _38;
    wire _3213;
    wire _3214;
    wire _3217;
    wire _3224;
    wire _3206;
    wire _3210;
    wire _3203;
    wire _3199;
    wire _3204;
    wire _3197;
    wire _40;
    wire _3196;
    wire _3198;
    wire _3205;
    wire _3211;
    wire _3194;
    wire _3193;
    wire _3195;
    wire _3212;
    wire _3225;
    wire _3240;
    wire [2:0] _3255;
    wire _3257;
    wire _3258;
    wire _3263;
    wire _3271;
    wire _42;
    wire _3273;
    wire _43;
    reg _3261;
    wire _2727;
    wire _2726;
    wire _2728;
    wire _2723;
    wire _2724;
    wire _2718;
    wire _2725;
    wire _3274;
    wire _3279;
    wire _3281;
    wire _45;
    reg _3277;
    wire _2699;
    wire _3286;
    wire _3288;
    wire _47;
    reg _3284;
    wire _3333;
    wire f_pkt_drop1;
    wire _49;
    wire _3357;
    wire f_pkt_drop0;
    wire _50;
    wire _3364;
    wire _3362;
    wire _2681;
    wire _2674;
    wire _2682;
    wire _1449;
    wire _1445;
    wire _1450;
    wire _3359;
    wire _51;
    wire _3360;
    wire _3361;
    wire _3363;
    wire _3365;
    wire _3370;
    wire _3372;
    wire _52;
    reg _3368;
    wire _3377;
    wire _3376;
    wire _3378;
    wire _3379;
    wire _3384;
    wire _56;
    wire _3386;
    wire _3388;
    wire _57;
    reg _3382;
    wire _3394;
    wire _3396;
    wire _3392;
    wire _3398;
    wire _3399;
    wire _3400;
    wire _3390;
    wire _3401;
    wire _3403;
    wire _58;
    reg _3375;
    wire _3418;
    wire [4:0] _60;
    wire [5:0] _3411;
    wire _3412;
    wire _3413;
    wire _62;
    wire _3414;
    wire [4:0] _3406;
    wire [4:0] _3404;
    wire [4:0] _64;
    wire _3405;
    wire [4:0] _3407;
    wire [5:0] _3408;
    wire _3409;
    wire _3410;
    wire _3415;
    wire _3419;
    wire _3420;
    wire _3421;
    wire _3562;
    wire _3560;
    wire _3559;
    wire _3561;
    wire _3563;
    wire _3551;
    wire _3549;
    wire _3547;
    wire _3545;
    wire _67;
    wire _3544;
    wire _3546;
    wire _3548;
    wire _3550;
    wire f_host_cov_we;
    wire _3553;
    wire _3554;
    wire [23:0] _3423;
    wire [23:0] _3426;
    wire [23:0] _3427;
    wire [23:0] _68;
    reg [23:0] _3424;
    wire [31:0] _3542;
    wire [11:0] _3536;
    wire _3533;
    wire _3534;
    wire [11:0] _3535;
    wire _3537;
    wire [11:0] _3538;
    wire [11:0] _3539;
    wire [11:0] _3460;
    wire [11:0] _3457;
    wire [12:0] _3454;
    wire [9:0] _3451;
    wire [12:0] _3452;
    wire [12:0] _3453;
    reg [2:0] _3428;
    wire [2:0] _69;
    reg [2:0] _3448;
    wire [12:0] _3449;
    wire [12:0] _3434;
    wire [12:0] _3433;
    wire [15:0] _3429;
    wire _3432;
    wire [12:0] _3435;
    wire [12:0] _70;
    reg [12:0] _3444;
    wire _3450;
    wire [12:0] _3455;
    wire [12:0] _3441;
    wire _3456;
    wire [11:0] _3459;
    wire [15:0] _3436;
    wire _3437;
    wire _71;
    reg _3440;
    wire [11:0] _3461;
    wire [11:0] _72;
    reg [11:0] _3526;
    wire [11:0] _3464;
    reg [1:0] _3430;
    reg [15:0] _3431;
    wire [15:0] _3462;
    wire _3463;
    wire [11:0] _3466;
    wire [11:0] _73;
    reg [11:0] _3523;
    wire _3527;
    wire _3528;
    wire [11:0] _3529;
    wire [11:0] _3520;
    wire _3530;
    wire [11:0] _3531;
    wire _3519;
    wire [11:0] _3532;
    wire [7:0] _3515;
    wire [1:0] _3510;
    wire _3468;
    wire _3467;
    wire _3469;
    wire _74;
    reg _3508;
    wire [1:0] _3511;
    wire [6:0] _3505;
    wire [8:0] _3512;
    wire [7:0] _3503;
    wire [8:0] _3504;
    wire [8:0] _3513;
    wire _3514;
    wire [7:0] _3517;
    wire [31:0] _3540;
    wire [31:0] _76;
    wire [31:0] _3541;
    wire [31:0] _3543;
    reg [31:0] _3555[0:255];
    wire [7:0] _77;
    reg [7:0] _3501;
    wire [7:0] _78;
    reg [7:0] _3497;
    wire [7:0] _2719;
    wire [7:0] _79;
    reg [7:0] _2722;
    wire [7:0] _81;
    wire [7:0] _3494;
    wire _3470;
    wire _2713;
    wire _2712;
    wire _2714;
    wire _3471;
    wire _82;
    reg _2717;
    wire _83;
    reg _3202;
    wire [7:0] _3498;
    wire _85;
    wire [7:0] _3473;
    wire [7:0] _3474;
    wire [7:0] _3476;
    wire [7:0] _86;
    reg [7:0] _609;
    wire _3478;
    wire _3480;
    wire _3481;
    wire _3483;
    wire _87;
    reg tr_full;
    wire _596;
    wire _597;
    wire [23:0] _589;
    wire [23:0] _3486;
    wire [23:0] _3485;
    wire [23:0] _3487;
    wire [23:0] _3488;
    wire [23:0] _88;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _590;
    wire [7:0] _90;
    wire [7:0] _580;
    wire _582;
    wire _583;
    wire _568;
    wire _569;
    wire _584;
    wire _3490;
    wire _3492;
    wire _91;
    reg f_tr_first;
    wire _585;
    wire _591;
    wire _563;
    wire _3493;
    wire _92;
    reg f_tr_on;
    wire _564;
    wire _592;
    wire _598;
    wire _93;
    reg f_tw_v;
    wire [7:0] _3502;
    wire [31:0] _3556;
    reg [31:0] _3564;
    wire [31:0] _94;
    wire _3565;
    wire _3566;
    wire [31:0] _3568;
    wire _4113;
    wire _4114;
    wire [47:0] _4111;
    reg [47:0] _4115;
    wire _4107;
    wire _4108;
    reg [47:0] _4109;
    wire _4101;
    wire _4102;
    reg [47:0] _4103;
    wire _4095;
    wire _4096;
    reg [47:0] _4097;
    wire _4089;
    wire _4090;
    reg [47:0] _4091;
    wire _4083;
    wire _4084;
    reg [47:0] _4085;
    wire _4077;
    wire _4078;
    reg [47:0] _4079;
    wire [2:0] _3575;
    wire [2:0] _3576;
    wire [2:0] _97;
    reg [2:0] _3573;
    wire _4071;
    wire _4072;
    wire [2:0] _4044;
    wire [28:0] _3584;
    wire [28:0] _3586;
    wire [28:0] _3587;
    wire [2:0] _3580;
    wire _3582;
    wire [28:0] _3588;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4041;
    wire [2:0] _3606;
    wire _3602;
    wire _3603;
    wire _3600;
    wire _3604;
    wire [2:0] _3607;
    wire _3597;
    wire _3598;
    wire _3595;
    wire _3594;
    wire _3596;
    wire _3599;
    wire [2:0] _3609;
    wire _3590;
    wire [2:0] _3610;
    wire [2:0] _99;
    reg [2:0] _3593;
    wire _4032;
    wire [2:0] _4034;
    wire [2:0] _3627;
    wire _3623;
    wire _3624;
    wire _3621;
    wire _3625;
    wire [2:0] _3628;
    wire _3618;
    wire _3619;
    wire _3616;
    wire _3615;
    wire _3617;
    wire _3620;
    wire [2:0] _3630;
    wire _3611;
    wire [2:0] _3631;
    wire [2:0] _100;
    reg [2:0] _3614;
    wire _4029;
    wire [2:0] _4031;
    wire [2:0] _4035;
    wire [2:0] _3648;
    wire _3644;
    wire _3645;
    wire _3642;
    wire _3646;
    wire [2:0] _3649;
    wire _3639;
    wire _3640;
    wire _3637;
    wire _3636;
    wire _3638;
    wire _3641;
    wire [2:0] _3651;
    wire _3632;
    wire [2:0] _3652;
    wire [2:0] _101;
    reg [2:0] _3635;
    wire _4025;
    wire [2:0] _4027;
    wire [2:0] _3669;
    wire _3665;
    wire _3666;
    wire _3663;
    wire _3667;
    wire [2:0] _3670;
    wire _3660;
    wire _3661;
    wire _3658;
    wire _3657;
    wire _3659;
    wire _3662;
    wire [2:0] _3672;
    wire _3653;
    wire [2:0] _3673;
    wire [2:0] _102;
    reg [2:0] _3656;
    wire _4022;
    wire [2:0] _4024;
    wire [2:0] _4028;
    wire [2:0] _4036;
    wire [2:0] _3690;
    wire _3686;
    wire _3687;
    wire _3684;
    wire _3688;
    wire [2:0] _3691;
    wire _3681;
    wire _3682;
    wire _3679;
    wire _3678;
    wire _3680;
    wire _3683;
    wire [2:0] _3693;
    wire _3674;
    wire [2:0] _3694;
    wire [2:0] _103;
    reg [2:0] _3677;
    wire _4017;
    wire [2:0] _4019;
    wire [2:0] _3711;
    wire _3707;
    wire _3708;
    wire _3705;
    wire _3709;
    wire [2:0] _3712;
    wire _3702;
    wire _3703;
    wire _3700;
    wire _3699;
    wire _3701;
    wire _3704;
    wire [2:0] _3714;
    wire _3695;
    wire [2:0] _3715;
    wire [2:0] _104;
    reg [2:0] _3698;
    wire _4014;
    wire [2:0] _4016;
    wire [2:0] _4020;
    wire [2:0] _3732;
    wire _3728;
    wire _3729;
    wire _3726;
    wire _3730;
    wire [2:0] _3733;
    wire _3723;
    wire _3724;
    wire _3721;
    wire _3720;
    wire _3722;
    wire _3725;
    wire [2:0] _3735;
    wire _3716;
    wire [2:0] _3736;
    wire [2:0] _105;
    reg [2:0] _3719;
    wire _4010;
    wire [2:0] _4012;
    wire [2:0] _3753;
    wire _3749;
    wire _3750;
    wire _3747;
    wire _3751;
    wire [2:0] _3754;
    wire _3744;
    wire _3745;
    wire _3742;
    wire _3741;
    wire _3743;
    wire _3746;
    wire [2:0] _3756;
    wire _3737;
    wire [2:0] _3757;
    wire [2:0] _106;
    reg [2:0] _3740;
    wire _4007;
    wire [2:0] _4009;
    wire [2:0] _4013;
    wire [2:0] _4021;
    wire [2:0] _4037;
    wire _4002;
    wire _4001;
    wire _4003;
    wire _3999;
    wire _3998;
    wire _4000;
    wire _4004;
    wire _3995;
    wire _3994;
    wire _3996;
    wire _3992;
    wire _3991;
    wire _3993;
    wire _3997;
    wire _4005;
    wire [2:0] _4038;
    wire [2:0] _3775;
    wire _3771;
    wire _3772;
    wire _3769;
    wire _3773;
    wire [2:0] _3776;
    wire _3766;
    wire _3767;
    wire _3765;
    wire _3768;
    wire [2:0] _3778;
    wire _3759;
    wire [2:0] _3764;
    wire _3758;
    wire [2:0] _3779;
    wire [2:0] _107;
    reg [2:0] _3762;
    wire _3980;
    wire _3979;
    wire _3981;
    wire [2:0] _3983;
    wire [2:0] _3797;
    wire _3793;
    wire _3794;
    wire _3791;
    wire _3795;
    wire [2:0] _3798;
    wire _3788;
    wire _3789;
    wire _3787;
    wire _3790;
    wire [2:0] _3800;
    wire _3781;
    wire [2:0] _3786;
    wire _3780;
    wire [2:0] _3801;
    wire [2:0] _108;
    reg [2:0] _3784;
    wire _3975;
    wire _3974;
    wire _3976;
    wire [2:0] _3978;
    wire _3984;
    wire [2:0] _3985;
    wire [2:0] _3819;
    wire _3815;
    wire _3816;
    wire _3813;
    wire _3817;
    wire [2:0] _3820;
    wire _3810;
    wire _3811;
    wire _3809;
    wire _3812;
    wire [2:0] _3822;
    wire _3803;
    wire [2:0] _3808;
    wire _3802;
    wire [2:0] _3823;
    wire [2:0] _109;
    reg [2:0] _3806;
    wire _3968;
    wire _3967;
    wire _3969;
    wire [2:0] _3971;
    wire [2:0] _3841;
    wire _3837;
    wire _3838;
    wire _3835;
    wire _3839;
    wire [2:0] _3842;
    wire _3832;
    wire _3833;
    wire _3831;
    wire _3834;
    wire [2:0] _3844;
    wire _3825;
    wire [2:0] _3830;
    wire _3824;
    wire [2:0] _3845;
    wire [2:0] _110;
    reg [2:0] _3828;
    wire _3963;
    wire _3962;
    wire _3964;
    wire [2:0] _3966;
    wire _3972;
    wire [2:0] _3973;
    wire _3986;
    wire [2:0] _3987;
    wire [2:0] _3863;
    wire _3859;
    wire _3860;
    wire _3857;
    wire _3861;
    wire [2:0] _3864;
    wire _3854;
    wire _3855;
    wire _3853;
    wire _3856;
    wire [2:0] _3866;
    wire _3847;
    wire [2:0] _3852;
    wire _3846;
    wire [2:0] _3867;
    wire [2:0] _111;
    reg [2:0] _3850;
    wire _3954;
    wire _3953;
    wire _3955;
    wire [2:0] _3957;
    wire [2:0] _3885;
    wire _3881;
    wire _3882;
    wire _3879;
    wire _3883;
    wire [2:0] _3886;
    wire _3876;
    wire _3877;
    wire _3875;
    wire _3878;
    wire [2:0] _3888;
    wire _3869;
    wire [2:0] _3874;
    wire _3868;
    wire [2:0] _3889;
    wire [2:0] _112;
    reg [2:0] _3872;
    wire _3949;
    wire _3948;
    wire _3950;
    wire [2:0] _3952;
    wire _3958;
    wire [2:0] _3959;
    wire [2:0] _3907;
    wire _3903;
    wire _3904;
    wire _3901;
    wire _3905;
    wire [2:0] _3908;
    wire _3898;
    wire _3899;
    wire _3897;
    wire _3900;
    wire [2:0] _3910;
    wire _3891;
    wire [2:0] _3896;
    wire _3890;
    wire [2:0] _3911;
    wire [2:0] _113;
    reg [2:0] _3894;
    wire _3942;
    wire _3941;
    wire _3943;
    wire [2:0] _3945;
    wire [2:0] _3929;
    wire _3925;
    wire _3926;
    wire _3923;
    wire _3927;
    wire [2:0] _3930;
    wire _3920;
    wire _3921;
    wire _3919;
    wire _3922;
    wire [2:0] _3932;
    wire _3913;
    wire [2:0] _3918;
    wire _3912;
    wire [2:0] _3933;
    wire [2:0] _114;
    reg [2:0] _3916;
    wire _3937;
    wire _3936;
    wire _3938;
    wire [2:0] _3940;
    wire _3946;
    wire [2:0] _3947;
    wire _3960;
    wire [2:0] _3961;
    wire _3988;
    wire [2:0] _3989;
    wire [2:0] _3990;
    wire [2:0] _4039;
    wire [2:0] _3934;
    wire _4040;
    wire [28:0] _4043;
    wire [31:0] _4045;
    wire [47:0] _4046;
    reg [47:0] _4049;
    wire [47:0] _115;
    reg [47:0] _4073;
    wire [2:0] _4066;
    wire [3:0] _4055;
    wire [3:0] _4056;
    wire [3:0] _4054;
    wire [3:0] _4057;
    wire [3:0] _2697;
    wire _2698;
    wire _3569;
    wire _3570;
    wire _4052;
    wire [3:0] _4058;
    reg [3:0] _4061;
    wire [3:0] _116;
    wire _3417;
    wire _4050;
    wire _118;
    wire _4051;
    wire [2:0] _4067;
    wire [2:0] _119;
    reg [2:0] _4064;
    reg [47:0] _4116;
    wire [4:0] _4328;
    wire _4329;
    wire _4330;
    reg [7:0] _4331;
    wire [4:0] _4322;
    wire _4323;
    wire _4324;
    reg [7:0] _4325;
    wire [4:0] _4316;
    wire _4317;
    wire _4318;
    reg [7:0] _4319;
    wire [4:0] _4310;
    wire _4311;
    wire _4312;
    reg [7:0] _4313;
    wire [4:0] _4304;
    wire _4305;
    wire _4306;
    reg [7:0] _4307;
    wire [4:0] _4298;
    wire _4299;
    wire _4300;
    reg [7:0] _4301;
    wire [4:0] _4292;
    wire _4293;
    wire _4294;
    reg [7:0] _4295;
    wire [4:0] _4286;
    wire _4287;
    wire _4288;
    reg [7:0] _4289;
    wire [4:0] _4280;
    wire _4281;
    wire _4282;
    reg [7:0] _4283;
    wire [4:0] _4274;
    wire _4275;
    wire _4276;
    reg [7:0] _4277;
    wire [4:0] _4268;
    wire _4269;
    wire _4270;
    reg [7:0] _4271;
    wire [4:0] _4262;
    wire _4263;
    wire _4264;
    reg [7:0] _4265;
    wire [4:0] _4256;
    wire _4257;
    wire _4258;
    reg [7:0] _4259;
    wire [4:0] _4250;
    wire _4251;
    wire _4252;
    reg [7:0] _4253;
    wire [4:0] _4244;
    wire _4245;
    wire _4246;
    reg [7:0] _4247;
    wire [4:0] _4238;
    wire _4239;
    wire _4240;
    reg [7:0] _4241;
    wire [4:0] _4232;
    wire _4233;
    wire _4234;
    reg [7:0] _4235;
    wire [4:0] _4226;
    wire _4227;
    wire _4228;
    reg [7:0] _4229;
    wire [4:0] _4220;
    wire _4221;
    wire _4222;
    reg [7:0] _4223;
    wire [4:0] _4214;
    wire _4215;
    wire _4216;
    reg [7:0] _4217;
    wire [4:0] _4208;
    wire _4209;
    wire _4210;
    reg [7:0] _4211;
    wire [4:0] _4202;
    wire _4203;
    wire _4204;
    reg [7:0] _4205;
    wire [4:0] _4196;
    wire _4197;
    wire _4198;
    reg [7:0] _4199;
    wire [4:0] _4190;
    wire _4191;
    wire _4192;
    reg [7:0] _4193;
    wire [4:0] _4184;
    wire _4185;
    wire _4186;
    reg [7:0] _4187;
    wire [4:0] _4178;
    wire _4179;
    wire _4180;
    reg [7:0] _4181;
    wire [4:0] _4172;
    wire _4173;
    wire _4174;
    reg [7:0] _4175;
    wire [4:0] _4166;
    wire _4167;
    wire _4168;
    reg [7:0] _4169;
    wire [4:0] _4160;
    wire _4161;
    wire _4162;
    reg [7:0] _4163;
    wire [4:0] _4154;
    wire _4155;
    wire _4156;
    reg [7:0] _4157;
    wire _4149;
    wire _4150;
    reg [7:0] _4151;
    wire [4:0] _4129;
    wire [4:0] _4130;
    wire [4:0] _4124;
    wire [4:0] _4125;
    wire [4:0] _4131;
    reg [4:0] _4134;
    wire [4:0] _122;
    wire _4143;
    wire _4144;
    reg [7:0] _4145;
    wire [4:0] _4138;
    wire [4:0] _4139;
    wire [4:0] _123;
    reg [4:0] _4128;
    reg [7:0] _4332;
    wire [31:0] _4333;
    wire [31:0] _4334;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _2940;
    wire [1:0] _2936;
    wire [1:0] _2938;
    reg [1:0] _2941;
    reg _2931;
    reg [1:0] _2944;
    reg _2905;
    wire _4335;
    wire _4336;
    wire _4337;
    wire [7:0] _4409;
    wire [7:0] _4410;
    wire [7:0] _4359;
    wire [7:0] _4358;
    wire [7:0] _4360;
    wire [7:0] _4356;
    wire [7:0] _4355;
    wire [7:0] _4354;
    wire [7:0] _4353;
    reg [7:0] _4357;
    wire [7:0] _4361;
    wire [7:0] _4362;
    wire [7:0] _4351;
    wire [7:0] _4352;
    wire [7:0] _4363;
    wire [7:0] _4403;
    wire [7:0] _4404;
    wire [7:0] _4406;
    wire [7:0] _4408;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _4411;
    wire [7:0] _140;
    wire [7:0] _7233;
    reg _2848;
    wire _2846;
    wire _2845;
    wire _2843;
    wire _2844;
    wire _2842;
    wire _2841;
    wire _2840;
    wire [2:0] _2839;
    reg _2847;
    wire _2838;
    wire _2849;
    reg _2836;
    wire _2834;
    wire _2833;
    wire _2831;
    wire _2832;
    wire _2830;
    wire _2829;
    wire _2828;
    wire [2:0] _2827;
    reg _2835;
    wire _2826;
    wire _2837;
    reg _2824;
    wire _2822;
    wire _2821;
    wire _2819;
    wire _2820;
    wire _2818;
    wire _2817;
    wire _2816;
    wire [2:0] _2815;
    reg _2823;
    wire _2814;
    wire _2825;
    reg _2812;
    wire _2810;
    wire _2809;
    wire _2807;
    wire _2808;
    wire _2806;
    wire _2805;
    wire _2804;
    wire [2:0] _2803;
    reg _2811;
    wire _2802;
    wire _2813;
    reg _2800;
    wire _2798;
    wire _2797;
    wire _2795;
    wire _2796;
    wire _2794;
    wire _2793;
    wire _2792;
    wire [2:0] _2791;
    reg _2799;
    wire _2790;
    wire _2801;
    reg _2788;
    wire _2786;
    wire _2785;
    wire _2783;
    wire _2784;
    wire _2782;
    wire _2781;
    wire _2780;
    wire [2:0] _2779;
    reg _2787;
    wire _2778;
    wire _2789;
    reg _2776;
    wire _2774;
    wire _2773;
    wire _2771;
    wire _2772;
    wire _2770;
    wire _2769;
    wire _2768;
    wire [2:0] _2767;
    reg _2775;
    wire _2766;
    wire _2777;
    wire _4430;
    wire _142;
    wire _4428;
    wire _4429;
    wire _4431;
    wire _4433;
    wire _143;
    reg _2762;
    wire _145;
    wire f_lane1_ck;
    wire _4452;
    wire _147;
    wire _4450;
    wire _4451;
    wire _4453;
    wire _4455;
    wire _148;
    reg _2758;
    wire _150;
    wire f_lane0_ck;
    reg _2764;
    wire _2754;
    wire _2753;
    wire _2751;
    wire _2752;
    wire _2750;
    wire _2749;
    wire [3:0] _7224;
    wire [7:0] _7226;
    wire [5:0] _7220;
    wire [7:0] _7222;
    wire [6:0] _7216;
    wire [7:0] _7218;
    wire _7215;
    wire [7:0] _7219;
    wire _7214;
    wire [7:0] _7223;
    wire _7213;
    wire [7:0] _7227;
    wire [7:0] _7228;
    wire [3:0] _4398;
    wire [7:0] _4400;
    wire [5:0] _4394;
    wire [7:0] _4396;
    wire [6:0] _4390;
    wire [7:0] _4392;
    wire [7:0] _4387;
    wire [7:0] _4386;
    reg [7:0] _4389;
    wire _4379;
    wire [7:0] _4393;
    wire _4378;
    wire [7:0] _4397;
    wire _4377;
    wire [7:0] _4401;
    wire _4364;
    wire f_a_tx_en;
    wire [7:0] _4402;
    wire [7:0] _7211;
    wire [7:0] _7206;
    wire [7:0] _7205;
    wire [7:0] _7207;
    wire [7:0] _7203;
    wire [7:0] _7202;
    wire [7:0] _7201;
    wire [7:0] _7200;
    reg [7:0] _7204;
    wire [7:0] _7208;
    wire [7:0] _7209;
    wire [7:0] _4348;
    wire [7:0] _4347;
    wire [7:0] _4349;
    wire [7:0] _4345;
    wire [7:0] _4344;
    wire [7:0] _4343;
    wire [7:0] _4342;
    reg [7:0] _4346;
    wire [7:0] f_a_mask;
    wire [7:0] _7198;
    wire [7:0] _7199;
    wire [7:0] _7210;
    wire [7:0] _7212;
    wire [7:0] _7229;
    wire _4339;
    wire f_drive;
    wire _4341;
    wire [7:0] _7230;
    wire _152;
    wire _154;
    wire _552;
    wire _553;
    wire [6:0] _548;
    wire _549;
    wire [6:0] _543;
    wire _547;
    wire _550;
    wire [31:0] _156;
    wire [31:0] _7191;
    wire [31:0] _4570;
    wire [30:0] _4568;
    wire [31:0] _4569;
    wire [31:0] _4571;
    wire [30:0] _4565;
    wire [31:0] _4566;
    wire [30:0] _4558;
    wire [31:0] _4559;
    wire [31:0] _4561;
    wire [30:0] _4555;
    wire [31:0] _4556;
    wire [30:0] _4548;
    wire [31:0] _4549;
    wire [31:0] _4551;
    wire [30:0] _4545;
    wire [31:0] _4546;
    wire [30:0] _4538;
    wire [31:0] _4539;
    wire [31:0] _4541;
    wire [30:0] _4535;
    wire [31:0] _4536;
    wire [30:0] _4528;
    wire [31:0] _4529;
    wire [31:0] _4531;
    wire [30:0] _4525;
    wire [31:0] _4526;
    wire [30:0] _4518;
    wire [31:0] _4519;
    wire [31:0] _4521;
    wire [30:0] _4515;
    wire [31:0] _4516;
    wire [30:0] _4508;
    wire [31:0] _4509;
    wire [31:0] _4511;
    wire [30:0] _4505;
    wire [31:0] _4506;
    wire [30:0] _4498;
    wire [31:0] _4499;
    wire [31:0] _4501;
    wire [30:0] _4495;
    wire [31:0] _4496;
    wire [7:0] _4489;
    wire [7:0] _4488;
    wire [7:0] _4487;
    wire [7:0] _4486;
    wire [7:0] _4485;
    wire [7:0] _4484;
    wire [7:0] _4483;
    wire [7:0] _4482;
    wire [7:0] _4481;
    wire [7:0] _4480;
    wire [7:0] _4479;
    wire [7:0] _4478;
    wire [7:0] _4477;
    wire [7:0] _4476;
    wire [7:0] _4475;
    wire [7:0] _4474;
    wire [3:0] _4471;
    wire [3:0] _4473;
    reg [7:0] _4490;
    wire [31:0] _4491;
    wire _4468;
    wire _4469;
    wire [31:0] _4573;
    wire [31:0] _4463;
    wire [31:0] _4574;
    wire [31:0] _157;
    reg [31:0] _4461;
    wire [31:0] _4492;
    wire _4493;
    wire [31:0] _4502;
    wire _4503;
    wire [31:0] _4512;
    wire _4513;
    wire [31:0] _4522;
    wire _4523;
    wire [31:0] _4532;
    wire _4533;
    wire [31:0] _4542;
    wire _4543;
    wire [31:0] _4552;
    wire _4553;
    wire [31:0] _4562;
    wire _4563;
    wire [31:0] _4572;
    wire [31:0] _7192;
    wire f_sw_match;
    wire _7194;
    wire _7196;
    wire _7185;
    wire _7186;
    wire _7188;
    wire _7190;
    wire f_sw_last;
    wire _7181;
    wire _159;
    wire _7175;
    wire _7176;
    wire _7177;
    wire _7178;
    wire _7183;
    wire _4457;
    wire [1:0] _7167;
    wire [1:0] _7163;
    wire _7154;
    wire [1:0] _7156;
    wire _7153;
    wire [1:0] _7158;
    wire _7152;
    wire [1:0] _7160;
    wire [1:0] _7161;
    wire [7:0] _2630;
    wire _2632;
    wire _2623;
    wire [15:0] _2618;
    wire _2619;
    wire _2620;
    wire _2617;
    wire _2621;
    wire _2624;
    wire [3:0] _2614;
    wire _2616;
    wire _2625;
    wire _2612;
    wire _2608;
    wire _2609;
    wire _2606;
    wire _2610;
    wire _2613;
    wire _2604;
    wire [15:0] _2599;
    wire _2600;
    wire _2594;
    wire _2601;
    wire _2592;
    wire _2602;
    wire _2605;
    wire [1:0] _2591;
    reg _2626;
    wire _2590;
    wire _2627;
    wire [15:0] _2575;
    wire _2577;
    wire [16:0] _2570;
    wire [15:0] _2565;
    wire [15:0] _2563;
    wire [15:0] _2562;
    wire _2560;
    wire _2561;
    wire [15:0] _2564;
    wire [15:0] _2566;
    wire [16:0] _2567;
    wire [16:0] _2568;
    reg [16:0] _2571;
    wire _2572;
    wire _2573;
    wire [15:0] _2555;
    wire _2557;
    wire [13:0] _2501;
    wire [16:0] _2548;
    wire [15:0] _2498;
    wire [15:0] _2492;
    wire [15:0] _2491;
    wire _2489;
    wire _2490;
    wire [15:0] _2493;
    wire [15:0] _2499;
    wire [16:0] _2500;
    wire [16:0] _2549;
    reg [16:0] _2552;
    wire [16:0] _2487;
    wire _2553;
    wire _2554;
    wire _2558;
    wire _2574;
    wire [1:0] _2483;
    reg [15:0] _2484;
    wire _2486;
    wire _2578;
    wire [7:0] _2477;
    wire _2479;
    wire _2480;
    wire _2476;
    wire _2481;
    wire [7:0] _2470;
    wire [7:0] _2468;
    wire [7:0] _2469;
    wire [7:0] _2471;
    wire _2473;
    wire _2474;
    wire _2482;
    wire _2579;
    wire _2589;
    wire _2628;
    wire _2629;
    wire _2633;
    wire f_fire3;
    wire [7:0] _2097;
    wire _2099;
    wire _2085;
    wire _2081;
    wire _2082;
    wire _2079;
    wire _2083;
    wire _2086;
    wire [3:0] _2076;
    wire _2078;
    wire _2087;
    wire _2071;
    wire _2067;
    wire _2068;
    wire _2065;
    wire _2069;
    wire _2072;
    wire _2063;
    wire [15:0] _2058;
    wire _2059;
    wire _2053;
    wire _2060;
    wire _2051;
    wire _2061;
    wire _2064;
    wire [1:0] _2050;
    reg _2088;
    wire _2049;
    wire _2089;
    wire [15:0] _1945;
    wire _1947;
    wire [15:0] _1935;
    wire [15:0] _1933;
    wire [15:0] _1932;
    wire _1930;
    wire _1931;
    wire [15:0] _1934;
    wire [15:0] _1936;
    wire [16:0] _1937;
    wire [16:0] _1938;
    reg [16:0] _1941;
    wire _1942;
    wire _1943;
    wire [15:0] _1925;
    wire _1927;
    wire [16:0] _1918;
    wire [15:0] _1590;
    wire [15:0] _1585;
    wire [15:0] _1584;
    wire _1582;
    wire _1583;
    wire [15:0] _1586;
    wire [15:0] _1591;
    wire [16:0] _1592;
    wire [16:0] _1919;
    reg [16:0] _1922;
    wire [16:0] _1577;
    wire _1923;
    wire _1924;
    wire _1928;
    wire _1944;
    wire [1:0] _1564;
    reg [15:0] _1574;
    wire _1576;
    wire _1948;
    wire [7:0] _1558;
    wire _1560;
    wire _1561;
    wire _1548;
    wire _1562;
    wire [7:0] _1541;
    wire [7:0] _1539;
    wire [7:0] _1540;
    wire [7:0] _1542;
    wire _1544;
    wire [127:0] _1525;
    wire _7142;
    wire [127:0] _7143;
    wire [2:0] _7134;
    wire [2:0] _7136;
    wire [2:0] _7130;
    wire _7125;
    wire [2:0] _7127;
    wire [7:0] _2922;
    wire _2924;
    wire _2925;
    wire _2920;
    wire _2921;
    wire f_unexp_now;
    wire _4578;
    wire _4579;
    wire _4581;
    wire _4582;
    wire _4577;
    wire _4575;
    wire _4583;
    wire _160;
    reg _2917;
    wire _2918;
    wire [15:0] _7119;
    wire _7115;
    wire [14:0] _7114;
    wire [15:0] _7116;
    wire [15:0] _7111;
    wire [15:0] _7112;
    wire _7108;
    wire _7109;
    wire _7110;
    wire [15:0] _7113;
    wire _7105;
    wire _7106;
    wire [15:0] _7117;
    wire _7103;
    wire _1514;
    wire _1518;
    wire _1512;
    wire _1519;
    wire _1507;
    wire _4773;
    wire _4774;
    wire _4750;
    wire _4775;
    wire [5:0] _1505;
    wire [5:0] _162;
    wire [7:0] _2462;
    wire _2464;
    wire _2455;
    wire _2451;
    wire _2452;
    wire _2449;
    wire _2453;
    wire _2456;
    wire [3:0] _2446;
    wire _2448;
    wire _2457;
    wire _2444;
    wire _2440;
    wire _2441;
    wire _2438;
    wire _2442;
    wire _2445;
    wire _2436;
    wire [15:0] _2431;
    wire _2432;
    wire _2426;
    wire _2433;
    wire _2424;
    wire _2434;
    wire _2437;
    wire [1:0] _2423;
    reg _2458;
    wire _2422;
    wire _2459;
    wire [15:0] _2407;
    wire _2409;
    wire [15:0] _2397;
    wire [15:0] _2395;
    wire [15:0] _2394;
    wire _2392;
    wire _2393;
    wire [15:0] _2396;
    wire [15:0] _2398;
    wire [16:0] _2399;
    wire [16:0] _2400;
    reg [16:0] _2403;
    wire _2404;
    wire _2405;
    wire [15:0] _2387;
    wire _2389;
    wire [16:0] _2380;
    wire [15:0] _2330;
    wire [15:0] _2325;
    wire [15:0] _2324;
    wire _2322;
    wire _2323;
    wire [15:0] _2326;
    wire [15:0] _2331;
    wire [16:0] _2332;
    wire [16:0] _2381;
    reg [16:0] _2384;
    wire [16:0] _2320;
    wire _2385;
    wire _2386;
    wire _2390;
    wire _2406;
    wire [1:0] _2316;
    reg [15:0] _2317;
    wire _2319;
    wire _2410;
    wire [7:0] _2310;
    wire _2312;
    wire _2313;
    wire _2309;
    wire _2314;
    wire [7:0] _2303;
    wire [7:0] _2301;
    wire [7:0] _2302;
    wire [7:0] _2304;
    wire _2306;
    wire _2307;
    wire _2315;
    wire _2411;
    wire _2421;
    wire _2460;
    wire _2461;
    wire _2465;
    wire f_fire2;
    wire [1:0] _2639;
    wire _2131;
    wire [7:0] _2121;
    wire [7:0] _2115;
    wire [7:0] _2109;
    wire [7:0] _2103;
    wire [7:0] _2104;
    wire [7:0] _2110;
    wire [7:0] _2116;
    wire [7:0] f_relevant;
    wire [7:0] _2123;
    wire _2125;
    wire _2126;
    wire f_amb_now;
    wire _2128;
    wire _2132;
    wire [7:0] _2095;
    wire [7:0] _4588;
    wire [7:0] _4589;
    wire _4585;
    wire [7:0] _4587;
    wire _4584;
    wire [7:0] _4590;
    wire [7:0] _4592;
    wire [7:0] _163;
    reg [7:0] _2094;
    wire [7:0] f_multi_eff;
    wire [7:0] _2295;
    wire _2297;
    wire _2288;
    wire _2284;
    wire _2285;
    wire _2282;
    wire _2286;
    wire _2289;
    wire [15:0] _2073;
    wire _4597;
    wire _4596;
    wire _4598;
    wire _4595;
    wire _4599;
    wire _4594;
    wire _4600;
    wire [14:0] _4593;
    wire [15:0] _4601;
    wire [15:0] _164;
    reg [15:0] _2075;
    wire [3:0] _2279;
    wire _2281;
    wire _2290;
    wire _2277;
    wire _2273;
    wire _2274;
    wire _2271;
    wire _2275;
    wire _2278;
    wire _2269;
    wire [15:0] _2264;
    wire _2265;
    wire _2259;
    wire _2266;
    wire _2257;
    wire _2267;
    wire _2270;
    wire [1:0] _2256;
    reg _2291;
    wire [1:0] _166;
    wire [1:0] _4602;
    wire [1:0] _167;
    reg [1:0] _2046;
    wire _2048;
    wire _2255;
    wire _2292;
    wire [15:0] _2240;
    wire _2242;
    wire [15:0] _2230;
    wire [15:0] _2228;
    wire [15:0] _2227;
    wire _2225;
    wire _2226;
    wire [15:0] _2229;
    wire [15:0] _2231;
    wire [16:0] _2232;
    wire [16:0] _2233;
    reg [16:0] _2236;
    wire _2237;
    wire _2238;
    wire [15:0] _2220;
    wire _2222;
    wire [16:0] _2213;
    wire [15:0] _2163;
    wire [15:0] _2158;
    wire [15:0] _2157;
    wire _2155;
    wire _2156;
    wire [15:0] _2159;
    wire [15:0] _2164;
    wire [16:0] _2165;
    wire [16:0] _2214;
    reg [16:0] _2217;
    wire [16:0] _2153;
    wire _2218;
    wire _2219;
    wire _2223;
    wire _2239;
    wire [15:0] _4634;
    wire _4627;
    wire [15:0] _4628;
    wire [15:0] _4624;
    wire _4620;
    wire _4621;
    wire _4622;
    wire [15:0] _4625;
    wire _4617;
    wire _4618;
    wire [15:0] _4629;
    wire _4612;
    wire _4613;
    wire [15:0] _4635;
    wire [15:0] _4637;
    wire [15:0] _168;
    reg [15:0] _1573;
    wire _2539;
    wire [2:0] _2541;
    wire _2536;
    wire [2:0] _2538;
    wire _2542;
    wire [2:0] _2543;
    wire _2531;
    wire [2:0] _2533;
    wire _2528;
    wire [2:0] _2530;
    wire _2534;
    wire [2:0] _2535;
    wire _2544;
    wire [2:0] _2545;
    wire _2521;
    wire [2:0] _2523;
    wire _2518;
    wire [2:0] _2520;
    wire _2524;
    wire [2:0] _2525;
    wire _2513;
    wire [2:0] _2515;
    wire [1:0] _4638;
    wire _4640;
    wire _4641;
    wire [127:0] _4642;
    wire [127:0] _169;
    reg [127:0] f_shadow3;
    wire [127:0] _2497;
    wire [7:0] _2508;
    wire [7:0] _2506;
    wire [7:0] _2505;
    wire _2503;
    wire _2504;
    wire [7:0] _2507;
    wire [7:0] _2509;
    wire _2510;
    wire [2:0] _2512;
    wire _2516;
    wire [2:0] _2517;
    wire _2526;
    wire [2:0] _2527;
    wire _2546;
    wire [2:0] _2547;
    reg [2:0] f_adjage3;
    wire _2371;
    wire [2:0] _2373;
    wire _2368;
    wire [2:0] _2370;
    wire _2374;
    wire [2:0] _2375;
    wire _2363;
    wire [2:0] _2365;
    wire _2360;
    wire [2:0] _2362;
    wire _2366;
    wire [2:0] _2367;
    wire _2376;
    wire [2:0] _2377;
    wire _2353;
    wire [2:0] _2355;
    wire _2350;
    wire [2:0] _2352;
    wire _2356;
    wire [2:0] _2357;
    wire _2345;
    wire [2:0] _2347;
    wire [7:0] _2340;
    wire [7:0] _2338;
    wire [1:0] _4643;
    wire _4645;
    wire _4646;
    wire [127:0] _4647;
    wire [127:0] _170;
    reg [127:0] f_shadow2;
    wire _4650;
    wire [127:0] _4651;
    wire [127:0] _4652;
    wire _4648;
    wire [127:0] _4653;
    wire [127:0] _171;
    reg [127:0] _1529;
    wire [7:0] _2337;
    wire _2335;
    wire _2336;
    wire [7:0] _2339;
    wire [7:0] _2341;
    wire _2342;
    wire [2:0] _2344;
    wire _2348;
    wire [2:0] _2349;
    wire _2358;
    wire [2:0] _2359;
    wire _2378;
    wire [2:0] _2379;
    reg [2:0] f_adjage2;
    wire _2204;
    wire [2:0] _2206;
    wire _2201;
    wire [2:0] _2203;
    wire _2207;
    wire [2:0] _2208;
    wire _2196;
    wire [2:0] _2198;
    wire _2193;
    wire [2:0] _2195;
    wire _2199;
    wire [2:0] _2200;
    wire _2209;
    wire [2:0] _2210;
    wire _2186;
    wire [2:0] _2188;
    wire _2183;
    wire [2:0] _2185;
    wire _2189;
    wire [2:0] _2190;
    wire _2178;
    wire [2:0] _2180;
    wire [7:0] _2173;
    wire [7:0] _2171;
    wire [1:0] _4654;
    wire _4656;
    wire _4657;
    wire [127:0] _4658;
    wire [127:0] _172;
    reg [127:0] f_shadow1;
    wire _4661;
    wire [127:0] _4662;
    wire [127:0] _4663;
    wire _4659;
    wire [127:0] _4664;
    wire [127:0] _173;
    reg [127:0] _1532;
    wire [7:0] _2170;
    wire _2168;
    wire _2169;
    wire [7:0] _2172;
    wire [7:0] _2174;
    wire _2175;
    wire [2:0] _2177;
    wire _2181;
    wire [2:0] _2182;
    wire _2191;
    wire [2:0] _2192;
    wire _2211;
    wire [2:0] _2212;
    reg [2:0] f_adjage1;
    wire _1907;
    wire [2:0] _1908;
    wire [2:0] _1904;
    wire [2:0] _1901;
    wire _4666;
    wire [2:0] _4668;
    wire _4665;
    wire [2:0] _4669;
    wire [2:0] _174;
    reg [2:0] f_tage0;
    wire _1896;
    wire _1897;
    wire _1891;
    wire _1898;
    wire _1899;
    wire [2:0] _1902;
    wire _1888;
    wire _1889;
    wire _1887;
    wire _1890;
    wire [2:0] _1905;
    wire _1884;
    wire _1883;
    wire _1885;
    wire _1886;
    wire [2:0] _1909;
    wire _1880;
    wire _1881;
    wire [2:0] _1910;
    wire _1878;
    wire [2:0] _1911;
    wire _1873;
    wire [2:0] _1874;
    wire [2:0] _1870;
    wire [2:0] _1867;
    wire _4671;
    wire [2:0] _4673;
    wire _4670;
    wire [2:0] _4674;
    wire [2:0] _175;
    reg [2:0] f_tage1;
    wire _1862;
    wire _1863;
    wire _1857;
    wire _1864;
    wire _1865;
    wire [2:0] _1868;
    wire _1854;
    wire _1855;
    wire _1853;
    wire _1856;
    wire [2:0] _1871;
    wire _1850;
    wire _1849;
    wire _1851;
    wire _1852;
    wire [2:0] _1875;
    wire _1846;
    wire _1847;
    wire [2:0] _1876;
    wire _1844;
    wire [2:0] _1877;
    wire _1912;
    wire [2:0] _1913;
    wire _1837;
    wire [2:0] _1838;
    wire [2:0] _1834;
    wire [2:0] _1831;
    wire _4676;
    wire [2:0] _4678;
    wire _4675;
    wire [2:0] _4679;
    wire [2:0] _176;
    reg [2:0] f_tage2;
    wire _1826;
    wire _1827;
    wire _1821;
    wire _1828;
    wire _1829;
    wire [2:0] _1832;
    wire _1818;
    wire _1819;
    wire _1817;
    wire _1820;
    wire [2:0] _1835;
    wire _1814;
    wire _1813;
    wire _1815;
    wire _1816;
    wire [2:0] _1839;
    wire _1810;
    wire _1811;
    wire [2:0] _1840;
    wire _1808;
    wire [2:0] _1841;
    wire _1803;
    wire [2:0] _1804;
    wire [2:0] _1800;
    wire [2:0] _1797;
    wire _4681;
    wire [2:0] _4683;
    wire _4680;
    wire [2:0] _4684;
    wire [2:0] _177;
    reg [2:0] f_tage3;
    wire _1792;
    wire _1793;
    wire _1787;
    wire _1794;
    wire _1795;
    wire [2:0] _1798;
    wire _1784;
    wire _1785;
    wire _1783;
    wire _1786;
    wire [2:0] _1801;
    wire _1780;
    wire _1779;
    wire _1781;
    wire _1782;
    wire [2:0] _1805;
    wire _1776;
    wire _1777;
    wire [2:0] _1806;
    wire _1774;
    wire [2:0] _1807;
    wire _1842;
    wire [2:0] _1843;
    wire _1914;
    wire [2:0] _1915;
    wire _1765;
    wire [2:0] _1766;
    wire [2:0] _1762;
    wire [2:0] _1759;
    wire _4686;
    wire [2:0] _4688;
    wire _4685;
    wire [2:0] _4689;
    wire [2:0] _178;
    reg [2:0] f_tage4;
    wire _1754;
    wire _1755;
    wire _1749;
    wire _1756;
    wire _1757;
    wire [2:0] _1760;
    wire _1746;
    wire _1747;
    wire _1745;
    wire _1748;
    wire [2:0] _1763;
    wire _1742;
    wire _1741;
    wire _1743;
    wire _1744;
    wire [2:0] _1767;
    wire _1738;
    wire _1739;
    wire [2:0] _1768;
    wire _1736;
    wire [2:0] _1769;
    wire _1731;
    wire [2:0] _1732;
    wire [2:0] _1728;
    wire [2:0] _1725;
    wire _4691;
    wire [2:0] _4693;
    wire _4690;
    wire [2:0] _4694;
    wire [2:0] _179;
    reg [2:0] f_tage5;
    wire _1720;
    wire _1721;
    wire _1715;
    wire _1722;
    wire _1723;
    wire [2:0] _1726;
    wire _1712;
    wire _1713;
    wire _1711;
    wire _1714;
    wire [2:0] _1729;
    wire _1708;
    wire _1707;
    wire _1709;
    wire _1710;
    wire [2:0] _1733;
    wire _1704;
    wire _1705;
    wire [2:0] _1734;
    wire _1702;
    wire [2:0] _1735;
    wire _1770;
    wire [2:0] _1771;
    wire _1695;
    wire [2:0] _1696;
    wire [2:0] _1692;
    wire [2:0] _1689;
    wire _4696;
    wire [2:0] _4698;
    wire _4695;
    wire [2:0] _4699;
    wire [2:0] _180;
    reg [2:0] f_tage6;
    wire _1684;
    wire _1685;
    wire _1679;
    wire _1686;
    wire _1687;
    wire [2:0] _1690;
    wire _1676;
    wire _1677;
    wire _1675;
    wire _1678;
    wire [2:0] _1693;
    wire _1672;
    wire _1671;
    wire _1673;
    wire _1674;
    wire [2:0] _1697;
    wire _1668;
    wire _1669;
    wire [2:0] _1698;
    wire _1666;
    wire [2:0] _1699;
    wire _1661;
    wire [2:0] _1662;
    wire [2:0] _1658;
    wire [2:0] _1655;
    wire _4701;
    wire [2:0] _4703;
    wire _4700;
    wire [2:0] _4704;
    wire [2:0] _181;
    reg [2:0] f_tage7;
    wire _1638;
    wire _1639;
    wire _1633;
    wire _1640;
    wire _1653;
    wire [2:0] _1656;
    wire _1630;
    wire _1631;
    wire _1629;
    wire _1632;
    wire [2:0] _1659;
    wire _1626;
    wire _1625;
    wire _1627;
    wire _1628;
    wire [2:0] _1663;
    wire _1604;
    wire _1605;
    wire [2:0] _1664;
    wire [7:0] _1600;
    wire [7:0] _1598;
    wire [63:0] _4711;
    wire [63:0] _4710;
    wire [63:0] _4712;
    wire [63:0] _4709;
    wire [127:0] _4713;
    wire _4707;
    wire [127:0] _4708;
    wire [127:0] _4714;
    wire _4705;
    wire [127:0] _4715;
    wire [127:0] _182;
    reg [127:0] _1535;
    wire [7:0] _1597;
    wire _1595;
    wire _1596;
    wire [7:0] _1599;
    wire [7:0] _1601;
    wire _1602;
    wire [2:0] _1665;
    wire _1700;
    wire [2:0] _1701;
    wire _1772;
    wire [2:0] _1773;
    wire _1916;
    wire [2:0] _1917;
    reg [2:0] f_adjage0;
    reg [2:0] _4631;
    wire [2:0] _4633;
    wire [15:0] _7057;
    wire _7053;
    wire [15:0] _7054;
    wire [15:0] _7050;
    wire _7046;
    wire _7047;
    wire [8:0] _1650;
    wire _1651;
    wire [5:0] _1648;
    wire [5:0] _1647;
    wire _1649;
    wire [8:0] _1642;
    wire [8:0] _4716;
    wire [8:0] _4717;
    wire [8:0] _4719;
    wire [8:0] _183;
    reg [8:0] _1643;
    wire [2:0] _1644;
    wire _1646;
    reg f_tick;
    wire _7048;
    wire [15:0] _7051;
    wire [2:0] _4721;
    wire [2:0] _4722;
    wire [2:0] _4724;
    wire [2:0] _184;
    reg [2:0] f_ent_rst;
    wire _7043;
    wire [1:0] _1619;
    wire _1621;
    wire _1622;
    wire _1617;
    wire _1623;
    wire [1:0] _1612;
    wire _1614;
    wire _1615;
    wire _1609;
    wire _186;
    wire _1607;
    wire _1610;
    wire _1616;
    wire f_pre_fix;
    wire _7044;
    wire [15:0] _7055;
    wire [2:0] _4778;
    wire [2:0] _4779;
    wire [2:0] _4781;
    wire [2:0] _4782;
    wire [2:0] _187;
    reg [2:0] f_pf_got;
    wire [1:0] _7036;
    wire _7038;
    wire _7025;
    wire _5891;
    wire _5892;
    wire _5886;
    wire _5880;
    wire _5881;
    wire _5857;
    wire _5858;
    wire _7021;
    wire _7019;
    wire _5130;
    wire _5125;
    wire _7001;
    wire _7002;
    wire _7003;
    wire [1:0] _7006;
    wire _6994;
    wire _6995;
    wire _6996;
    wire _6997;
    wire [1:0] _6999;
    wire [2:0] _6980;
    wire [2:0] _6977;
    wire _6973;
    wire _6971;
    wire _6972;
    wire _6974;
    wire [2:0] _6978;
    wire _6969;
    wire [2:0] _6981;
    wire _6982;
    wire [2:0] _6963;
    wire _6959;
    wire _6957;
    wire _6958;
    wire _6960;
    wire [2:0] _6964;
    wire _6955;
    wire [2:0] _6966;
    wire _6967;
    wire _6983;
    wire _6984;
    wire _6985;
    wire [5:0] _6950;
    wire _6951;
    wire _6949;
    wire _6952;
    wire [15:0] _6944;
    wire _6945;
    wire _6942;
    wire _6946;
    wire _6940;
    wire _6938;
    wire _6939;
    wire _6941;
    wire _6947;
    wire _6953;
    wire _6986;
    wire [1:0] _6988;
    wire [1:0] _6990;
    wire [1:0] _6934;
    wire _6928;
    wire [1:0] _6930;
    wire [1:0] _6932;
    wire [1:0] _6935;
    wire [1:0] _6937;
    wire _827;
    wire _824;
    wire [13:0] _815;
    wire [15:0] _816;
    wire [14:0] _812;
    wire [15:0] _813;
    wire [15:0] _817;
    wire [14:0] _809;
    wire [15:0] _810;
    wire _807;
    wire [15:0] _818;
    reg [15:0] _821;
    wire _822;
    wire _806;
    wire _823;
    wire _825;
    wire _828;
    wire _6920;
    wire _6918;
    wire _6916;
    wire _6917;
    wire _6919;
    wire _6921;
    wire _6914;
    wire _6915;
    wire _6922;
    wire _6923;
    wire _919;
    wire _920;
    wire [2:0] _189;
    wire [2:0] _6905;
    wire [2:0] _6906;
    wire [2:0] _6901;
    wire _6897;
    wire _6895;
    wire _6896;
    wire _6898;
    wire [2:0] _6902;
    wire _6893;
    wire [2:0] _6907;
    wire [2:0] _6908;
    wire [2:0] _6887;
    wire [2:0] _6888;
    wire [2:0] _6883;
    wire _6879;
    wire _6877;
    wire _6878;
    wire _6880;
    wire [2:0] _6884;
    wire _6875;
    wire [2:0] _6889;
    wire [2:0] _6890;
    wire _1275;
    wire _6872;
    wire _6865;
    wire _190;
    wire _3140;
    wire [5:0] _6668;
    wire [5:0] _6666;
    wire [5:0] _6669;
    wire _1320;
    wire _4810;
    wire _4807;
    wire _192;
    wire _4808;
    wire _6662;
    wire _1442;
    wire _1443;
    wire _1436;
    wire [2:0] _1430;
    wire _1425;
    wire g_tx_bit;
    wire _1426;
    wire _1427;
    wire _1428;
    wire [2:0] _1431;
    wire _1433;
    wire _1434;
    wire _1396;
    wire _1395;
    wire _1397;
    wire _1435;
    wire _1437;
    reg _1440;
    wire _1387;
    wire _1388;
    wire _1385;
    wire [5:0] _1376;
    wire _1377;
    wire _1378;
    wire [9:0] _1372;
    wire _1374;
    wire _1375;
    wire _1379;
    wire _1356;
    wire _6650;
    wire _6651;
    wire _6652;
    wire [1:0] _6655;
    wire _6643;
    wire _6644;
    wire _6645;
    wire _6646;
    wire [1:0] _6648;
    wire [2:0] _6629;
    wire [2:0] _6626;
    wire _6622;
    wire _6620;
    wire _6621;
    wire _6623;
    wire [2:0] _6627;
    wire _6618;
    wire [2:0] _6630;
    wire _6631;
    wire [2:0] _6612;
    wire _6608;
    wire _6606;
    wire _6607;
    wire _6609;
    wire [2:0] _6613;
    wire _6604;
    wire [2:0] _6615;
    wire _6616;
    wire _6632;
    wire _6633;
    wire _6634;
    wire _6600;
    wire _6598;
    wire _6601;
    wire [15:0] _6593;
    wire _6594;
    wire _6591;
    wire _6595;
    wire _6589;
    wire _6587;
    wire _6588;
    wire _6590;
    wire _6596;
    wire _6602;
    wire _6635;
    wire [1:0] _6637;
    wire [1:0] _6639;
    wire [1:0] _6583;
    wire _6577;
    wire [1:0] _6579;
    wire [1:0] _6581;
    wire [1:0] _6584;
    wire _5032;
    wire _5033;
    wire _193;
    reg _4788;
    wire _5045;
    wire _5043;
    wire _5044;
    reg _5046;
    wire _5047;
    wire _5048;
    wire _5040;
    wire _5037;
    wire _5034;
    wire _5035;
    wire _5038;
    wire _5039;
    wire _5041;
    wire _5049;
    wire _5051;
    wire _5053;
    wire _5055;
    wire _5057;
    wire _194;
    reg f_lane1_out;
    wire _1150;
    wire _1151;
    wire _1103;
    wire _1100;
    wire [13:0] _1091;
    wire [15:0] _1092;
    wire [14:0] _1088;
    wire [15:0] _1089;
    wire [15:0] _1093;
    wire [14:0] _1085;
    wire [15:0] _1086;
    wire _1083;
    wire [15:0] _1094;
    reg [15:0] _1097;
    wire _1098;
    wire _1082;
    wire _1099;
    wire _1101;
    wire _1104;
    wire _6569;
    wire _6567;
    wire _6565;
    wire _6566;
    wire _6568;
    wire _6570;
    wire _6563;
    wire _6564;
    wire _6571;
    wire _6572;
    wire _1192;
    wire _1193;
    wire [2:0] _196;
    wire [2:0] _6554;
    wire [2:0] _6555;
    wire [2:0] _6550;
    wire _6546;
    wire _6544;
    wire _6545;
    wire _6547;
    wire [2:0] _6551;
    wire _6542;
    wire [2:0] _6556;
    wire [2:0] _6557;
    wire [2:0] _6536;
    wire [2:0] _6537;
    wire [2:0] _6532;
    wire _6528;
    wire _6526;
    wire _6527;
    wire _6529;
    wire [2:0] _6533;
    wire _6524;
    wire [2:0] _6538;
    wire [2:0] _6539;
    wire _1133;
    wire _1132;
    wire _1131;
    wire _1130;
    wire _1129;
    wire _1128;
    wire _1127;
    wire _4426;
    wire _4419;
    wire _5058;
    wire _4412;
    wire _4413;
    wire _4414;
    wire _5060;
    wire _197;
    reg g_ck_slot;
    wire _4417;
    wire _199;
    wire _4415;
    wire _4416;
    wire _4418;
    wire _4420;
    wire _4424;
    wire _4425;
    wire f_strobe1;
    wire _4448;
    wire _4441;
    wire _6242;
    wire _5099;
    wire _5100;
    wire _200;
    reg _5063;
    wire _6229;
    wire _6227;
    wire _6228;
    wire _5103;
    wire _5101;
    wire _5102;
    wire _5104;
    wire _5106;
    wire _201;
    reg g_last;
    wire _917;
    wire _914;
    wire _918;
    wire _5095;
    wire _5094;
    wire _5093;
    wire _5092;
    wire _5091;
    wire _5090;
    wire _5089;
    wire _5085;
    wire _5084;
    wire _5083;
    wire _5082;
    wire _5081;
    wire _5080;
    wire _5079;
    wire _5137;
    wire _5139;
    wire _5141;
    wire _202;
    reg _5129;
    wire [7:0] _5145;
    wire [7:0] _203;
    reg [7:0] _5144;
    wire [7:0] _204;
    wire _5002;
    wire _5003;
    reg [8:0] _5004;
    wire _4996;
    wire _4997;
    reg [8:0] _4998;
    wire _4990;
    wire _4991;
    reg [8:0] _4992;
    wire _4984;
    wire _4985;
    reg [8:0] _4986;
    wire _4978;
    wire _4979;
    reg [8:0] _4980;
    wire _4972;
    wire _4973;
    reg [8:0] _4974;
    wire _4966;
    wire _4967;
    reg [8:0] _4968;
    wire _4960;
    wire _4961;
    reg [8:0] _4962;
    wire _4954;
    wire _4955;
    reg [8:0] _4956;
    wire _4948;
    wire _4949;
    reg [8:0] _4950;
    wire _4942;
    wire _4943;
    reg [8:0] _4944;
    wire _4936;
    wire _4937;
    reg [8:0] _4938;
    wire _4930;
    wire _4931;
    reg [8:0] _4932;
    wire _4924;
    wire _4925;
    reg [8:0] _4926;
    wire _4918;
    wire _4919;
    reg [8:0] _4920;
    wire _4912;
    wire _4913;
    reg [8:0] _4914;
    wire _4906;
    wire _4907;
    reg [8:0] _4908;
    wire _4900;
    wire _4901;
    reg [8:0] _4902;
    wire _4894;
    wire _4895;
    reg [8:0] _4896;
    wire _4888;
    wire _4889;
    reg [8:0] _4890;
    wire _4882;
    wire _4883;
    reg [8:0] _4884;
    wire _4876;
    wire _4877;
    reg [8:0] _4878;
    wire _4870;
    wire _4871;
    reg [8:0] _4872;
    wire _4864;
    wire _4865;
    reg [8:0] _4866;
    wire _4858;
    wire _4859;
    reg [8:0] _4860;
    wire _4852;
    wire _4853;
    reg [8:0] _4854;
    wire _4846;
    wire _4847;
    reg [8:0] _4848;
    wire _4840;
    wire _4841;
    reg [8:0] _4842;
    wire _4834;
    wire _4835;
    reg [8:0] _4836;
    wire _4828;
    wire _4829;
    reg [8:0] _4830;
    wire _4822;
    wire _4823;
    reg [8:0] _4824;
    wire [4:0] _5147;
    wire [4:0] _5148;
    wire [4:0] _205;
    reg [4:0] _4814;
    wire _4816;
    wire _4817;
    wire _5155;
    wire [7:0] _5156;
    wire [7:0] _5154;
    wire [7:0] _5157;
    wire [7:0] _206;
    reg [7:0] _5153;
    wire [6:0] _6067;
    wire [7:0] _6068;
    wire [6:0] _6065;
    wire [7:0] _6066;
    wire [7:0] _6069;
    wire [7:0] _6070;
    wire [7:0] _6071;
    wire [7:0] _6072;
    wire [7:0] _6073;
    wire [7:0] _647;
    wire [7:0] _646;
    wire [7:0] _645;
    wire [7:0] _644;
    wire [7:0] _643;
    wire [7:0] _642;
    wire [7:0] _641;
    wire [7:0] _640;
    wire [7:0] _639;
    wire [7:0] _638;
    wire [7:0] _637;
    wire [7:0] _636;
    wire [7:0] _635;
    wire [7:0] _634;
    wire [7:0] _633;
    wire _6019;
    wire _6027;
    wire _6018;
    wire _6028;
    wire _6029;
    wire _6013;
    wire [127:0] _208;
    wire [7:0] _6009;
    wire [3:0] _6006;
    wire _6008;
    wire [7:0] _6010;
    wire [7:0] _6004;
    wire [3:0] _6001;
    wire _6003;
    wire [7:0] _6005;
    wire [7:0] _5999;
    wire [3:0] _5997;
    wire [3:0] _5996;
    wire _5998;
    wire [7:0] _6000;
    wire [7:0] _5994;
    wire [3:0] _5992;
    wire [3:0] _5991;
    wire _5993;
    wire [7:0] _5995;
    wire [7:0] _5989;
    wire [3:0] _5987;
    wire [3:0] _5986;
    wire _5988;
    wire [7:0] _5990;
    wire [7:0] _5984;
    wire [3:0] _5982;
    wire [3:0] _5981;
    wire _5983;
    wire [7:0] _5985;
    wire [7:0] _5979;
    wire [3:0] _5977;
    wire [3:0] _5976;
    wire _5978;
    wire [7:0] _5980;
    wire [7:0] _5974;
    wire [3:0] _5972;
    wire [3:0] _5971;
    wire _5973;
    wire [7:0] _5975;
    wire [7:0] _5969;
    wire [3:0] _5966;
    wire _5968;
    wire [7:0] _5970;
    wire [7:0] _5964;
    wire [3:0] _5962;
    wire [3:0] _5961;
    wire _5963;
    wire [7:0] _5965;
    wire [7:0] _5959;
    wire [3:0] _5957;
    wire [3:0] _5956;
    wire _5958;
    wire [7:0] _5960;
    wire [7:0] _5954;
    wire [3:0] _5952;
    wire [3:0] _5951;
    wire _5953;
    wire [7:0] _5955;
    wire [7:0] _5949;
    wire [3:0] _5947;
    wire [3:0] _5946;
    wire _5948;
    wire [7:0] _5950;
    wire [7:0] _5944;
    wire [3:0] _5942;
    wire [3:0] _5941;
    wire _5943;
    wire [7:0] _5945;
    wire [7:0] _5939;
    wire [3:0] _5937;
    wire [3:0] _5936;
    wire _5938;
    wire [7:0] _5940;
    wire [7:0] _210;
    wire [7:0] _5165;
    wire [7:0] _211;
    reg [7:0] _5164;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5169;
    wire [7:0] _213;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5173;
    wire [7:0] _215;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5934;
    wire [7:0] _5933;
    wire [3:0] _5931;
    wire [3:0] _5930;
    wire _5932;
    wire [7:0] _5935;
    wire [127:0] _6011;
    wire [127:0] _6012;
    reg [127:0] _6014[0:255];
    wire [1:0] _5924;
    wire [1:0] _5923;
    wire [1:0] _5925;
    wire [2:0] f_beat;
    wire [1:0] _5927;
    wire [7:0] _5928;
    wire [12:0] _5176;
    wire [12:0] _5177;
    wire [12:0] _5175;
    wire [12:0] _5178;
    wire [12:0] _216;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5921;
    wire [7:0] _218;
    wire [1:0] _5917;
    wire [5:0] _4769;
    wire [5:0] _4768;
    wire [5:0] _4770;
    wire _4766;
    wire _4765;
    wire _4767;
    wire [5:0] _4771;
    wire [5:0] _4762;
    wire [5:0] _4761;
    wire [5:0] _4763;
    wire _4759;
    wire _4758;
    wire _4760;
    wire [5:0] _4764;
    wire _2583;
    wire _2582;
    wire _2584;
    wire _2585;
    wire _2586;
    wire [3:0] _2580;
    reg _2587;
    wire _2588;
    wire [5:0] _4744;
    wire _4745;
    wire _4746;
    wire f_valid3;
    wire _4747;
    wire _4756;
    wire _2415;
    wire _2414;
    wire _2416;
    wire _2417;
    wire _2418;
    wire [3:0] _2412;
    reg _2419;
    wire _2420;
    wire [5:0] _4739;
    wire _4740;
    wire _4741;
    wire f_valid2;
    wire _4742;
    wire _4754;
    wire _2248;
    wire _2247;
    wire _2249;
    wire _2250;
    wire _2251;
    wire [3:0] _2245;
    reg _2252;
    wire _2253;
    wire [5:0] _4734;
    wire _4735;
    wire _4736;
    wire _4737;
    wire _4752;
    wire [7:0] _220;
    wire [7:0] _2036;
    wire [7:0] _2037;
    wire _2039;
    wire _5182;
    wire _5180;
    wire _5183;
    wire _5185;
    wire _5187;
    wire _221;
    reg _1210;
    wire f_flag15;
    wire [7:0] _5477;
    wire _5478;
    wire [7:0] _5443;
    wire [7:0] _5444;
    wire [15:0] _5445;
    wire [15:0] _5439;
    wire [14:0] _5437;
    wire [15:0] _5438;
    wire [15:0] _5440;
    wire [14:0] _5434;
    wire [15:0] _5435;
    wire [14:0] _5427;
    wire [15:0] _5428;
    wire [15:0] _5430;
    wire [14:0] _5424;
    wire [15:0] _5425;
    wire [14:0] _5417;
    wire [15:0] _5418;
    wire [15:0] _5420;
    wire [14:0] _5414;
    wire [15:0] _5415;
    wire [14:0] _5407;
    wire [15:0] _5408;
    wire [15:0] _5410;
    wire [14:0] _5404;
    wire [15:0] _5405;
    wire [14:0] _5397;
    wire [15:0] _5398;
    wire [15:0] _5400;
    wire [14:0] _5394;
    wire [15:0] _5395;
    wire [14:0] _5387;
    wire [15:0] _5388;
    wire [15:0] _5390;
    wire [14:0] _5384;
    wire [15:0] _5385;
    wire [14:0] _5377;
    wire [15:0] _5378;
    wire [15:0] _5380;
    wire [14:0] _5374;
    wire [15:0] _5375;
    wire [14:0] _5367;
    wire [15:0] _5368;
    wire [15:0] _5370;
    wire [14:0] _5364;
    wire [15:0] _5365;
    wire [15:0] _5360;
    wire [15:0] _5361;
    wire _5362;
    wire [15:0] _5371;
    wire _5372;
    wire [15:0] _5381;
    wire _5382;
    wire [15:0] _5391;
    wire _5392;
    wire [15:0] _5401;
    wire _5402;
    wire [15:0] _5411;
    wire _5412;
    wire [15:0] _5421;
    wire _5422;
    wire [15:0] _5431;
    wire _5432;
    wire [15:0] _5441;
    wire [7:0] _5355;
    wire [6:0] _5352;
    wire [7:0] _5354;
    wire [7:0] _5356;
    wire [6:0] _5349;
    wire [7:0] _5351;
    wire [6:0] _5342;
    wire [7:0] _5344;
    wire [7:0] _5346;
    wire [6:0] _5339;
    wire [7:0] _5341;
    wire [6:0] _5332;
    wire [7:0] _5334;
    wire [7:0] _5336;
    wire [6:0] _5329;
    wire [7:0] _5331;
    wire [6:0] _5322;
    wire [7:0] _5324;
    wire [7:0] _5326;
    wire [6:0] _5319;
    wire [7:0] _5321;
    wire [6:0] _5312;
    wire [7:0] _5314;
    wire [7:0] _5316;
    wire [6:0] _5309;
    wire [7:0] _5311;
    wire [6:0] _5302;
    wire [7:0] _5304;
    wire [7:0] _5306;
    wire [6:0] _5299;
    wire [7:0] _5301;
    wire [6:0] _5292;
    wire [7:0] _5294;
    wire [7:0] _5296;
    wire [6:0] _5289;
    wire [7:0] _5291;
    wire [6:0] _5282;
    wire [7:0] _5284;
    wire [7:0] _5286;
    wire [6:0] _5279;
    wire [7:0] _5281;
    reg [7:0] _5275;
    wire _5209;
    wire [7:0] _5276;
    wire [7:0] _5208;
    wire [7:0] _5277;
    wire _5278;
    wire [7:0] _5287;
    wire _5288;
    wire [7:0] _5297;
    wire _5298;
    wire [7:0] _5307;
    wire _5308;
    wire [7:0] _5317;
    wire _5318;
    wire [7:0] _5327;
    wire _5328;
    wire [7:0] _5337;
    wire _5338;
    wire [7:0] _5347;
    wire _5348;
    wire [7:0] _5357;
    wire [15:0] _5358;
    wire _5202;
    wire [15:0] _5205;
    wire _5449;
    wire [15:0] _5451;
    wire [15:0] _5447;
    wire [15:0] _5452;
    wire [15:0] _222;
    reg [15:0] _612;
    wire _5468;
    wire _5464;
    wire _5462;
    wire _5463;
    wire _5465;
    wire _5460;
    wire _5466;
    wire _5470;
    wire _5472;
    wire _223;
    reg _5200;
    wire [15:0] _5206;
    reg [15:0] _5446;
    wire _5476;
    wire _5474;
    wire _5479;
    wire _5193;
    reg _5196;
    wire _5192;
    wire _5197;
    wire _5480;
    wire [1:0] _5188;
    wire _5190;
    wire _5191;
    wire _5482;
    wire _224;
    reg _2034;
    wire _5496;
    wire _5497;
    wire _5498;
    wire _5499;
    wire _5501;
    wire _5503;
    wire _225;
    reg _1207;
    wire [2:0] _227;
    wire [1:0] _2028;
    wire _2030;
    wire _2031;
    wire _2035;
    wire [7:0] _5504;
    wire [7:0] _5506;
    wire [7:0] _228;
    reg [7:0] f_prev_rx;
    wire [7:0] _2022;
    wire [7:0] _2023;
    wire [7:0] _2024;
    wire _2026;
    wire [31:0] _5597;
    wire _5598;
    wire [15:0] _5592;
    wire [15:0] _5593;
    wire [15:0] _5594;
    wire _5596;
    wire _5599;
    wire _230;
    wire [31:0] _232;
    wire [30:0] _5554;
    wire [31:0] _5556;
    wire _5547;
    wire _5548;
    wire [31:0] _5550;
    wire [30:0] _5544;
    wire [31:0] _5546;
    wire [31:0] _5551;
    wire [5:0] _5540;
    wire _5541;
    wire _5542;
    wire [9:0] _5535;
    wire _5537;
    wire _5538;
    wire _5534;
    wire _5539;
    wire _5543;
    wire [31:0] _5552;
    wire [31:0] _5553;
    wire [31:0] _5557;
    wire [31:0] _5558;
    wire [31:0] _5559;
    wire [31:0] _234;
    wire _5519;
    wire _5509;
    wire _5507;
    wire _5508;
    wire _5510;
    wire _5512;
    wire _235;
    reg g_last_0;
    wire _1190;
    wire _1187;
    wire _1191;
    wire _5028;
    wire _5027;
    wire _5026;
    wire _5025;
    wire _5024;
    wire _5023;
    wire _5022;
    wire _5018;
    wire _5017;
    wire _5016;
    wire _5015;
    wire _5014;
    wire _5013;
    wire _5012;
    wire _5011;
    wire [7:0] _5019;
    wire _237;
    wire [7:0] _5020;
    wire _5021;
    reg _5029;
    wire _5030;
    wire _5031;
    wire _5520;
    wire [31:0] _5522;
    wire [30:0] _5516;
    wire [31:0] _5518;
    wire [31:0] _5523;
    wire [30:0] _5513;
    wire [31:0] _5515;
    wire [31:0] _5524;
    wire [31:0] _5525;
    wire [31:0] _5526;
    wire [31:0] _5527;
    wire [31:0] _5560;
    wire [31:0] _5561;
    wire [31:0] _5563;
    wire [31:0] _238;
    reg [31:0] g_crc;
    wire _4792;
    wire _4793;
    wire _5567;
    wire _5568;
    wire _5570;
    wire _5571;
    wire _5572;
    wire _5573;
    wire _5575;
    wire _239;
    reg g_crc_bad;
    wire _5569;
    wire _5586;
    wire _5585;
    wire _5587;
    wire _5588;
    wire _5589;
    wire _5590;
    wire _5591;
    wire _5579;
    wire _5577;
    wire _5576;
    wire _5578;
    wire _5580;
    wire _240;
    reg g_resid_chk;
    wire _5600;
    wire _5602;
    wire _5604;
    wire _241;
    reg _1204;
    wire f_flag13;
    wire _5608;
    wire _5606;
    wire _5609;
    wire _5611;
    wire _5613;
    wire _242;
    reg _1220;
    wire _5627;
    wire _5628;
    wire _5629;
    wire _5630;
    wire _5632;
    wire _5634;
    wire _243;
    reg _1217;
    wire _5675;
    wire [15:0] _5669;
    wire [15:0] _5670;
    wire [15:0] _5671;
    wire _5673;
    wire _5676;
    wire _5644;
    wire _5645;
    wire _5647;
    wire _5648;
    wire _5649;
    wire _5650;
    wire _5652;
    wire _244;
    reg g_crc_bad_0;
    wire _5646;
    wire _5663;
    wire _5662;
    wire _5664;
    wire _5665;
    wire _5666;
    wire _5667;
    wire _5668;
    wire _5656;
    wire _5654;
    wire _5653;
    wire _5655;
    wire _5657;
    wire _245;
    reg g_resid_chk_0;
    wire _5677;
    wire _5679;
    wire _5681;
    wire _246;
    reg _1214;
    wire [7:0] _248;
    wire [7:0] _2014;
    wire [7:0] _2015;
    wire [7:0] _250;
    wire [6:0] _2010;
    wire [7:0] _2011;
    wire _252;
    wire [7:0] _2012;
    wire [7:0] _2013;
    wire [7:0] _2016;
    wire f_match_a;
    wire _2006;
    wire _2004;
    wire _2002;
    wire _2000;
    wire _1998;
    wire _1996;
    wire _1994;
    wire _5696;
    wire _5694;
    wire _5697;
    wire _5698;
    wire [7:0] _5745;
    wire [7:0] _5747;
    wire [7:0] _253;
    reg [7:0] _1992;
    wire _1993;
    wire _1995;
    wire _1997;
    wire _1999;
    wire _2001;
    wire _2003;
    wire _2005;
    wire _2007;
    wire _5688;
    wire _5687;
    wire _5689;
    wire _5684;
    wire _5683;
    wire _5685;
    wire _5690;
    wire _5691;
    wire _5692;
    wire _5749;
    wire _254;
    reg _1989;
    wire _2008;
    wire _1985;
    wire _1983;
    wire _1981;
    wire _1979;
    wire _1977;
    wire _1975;
    wire _1973;
    wire _1972;
    wire _1974;
    wire _1976;
    wire _1978;
    wire _1980;
    wire _1982;
    wire _1984;
    wire _1986;
    wire _256;
    wire f_flag6;
    wire [5:0] _5787;
    wire [5:0] _5785;
    wire [5:0] _5788;
    wire [5:0] _5781;
    wire [5:0] _5782;
    wire _5777;
    wire _5771;
    wire _5772;
    wire _5760;
    wire _5759;
    wire _5761;
    wire _5754;
    wire _5755;
    wire _5762;
    wire _5751;
    wire _5750;
    wire _5752;
    wire _5753;
    wire _5764;
    wire _257;
    reg _5758;
    wire _5773;
    wire _5770;
    wire _5774;
    wire _5767;
    wire _5768;
    wire _5455;
    wire _5453;
    wire _5454;
    wire _5456;
    reg _5459;
    wire _5765;
    wire _5766;
    wire _5769;
    wire _5775;
    wire _258;
    wire _5778;
    wire _5776;
    wire _5779;
    wire [5:0] _5790;
    reg [5:0] _5793;
    wire [5:0] f_rx_rc;
    wire _4118;
    wire _4135;
    wire _261;
    wire _4136;
    wire _4121;
    wire _4119;
    wire _5800;
    wire _5796;
    wire _5794;
    wire _5795;
    wire _5797;
    wire _5801;
    wire f_rx_push;
    wire _4120;
    wire _4122;
    wire _5783;
    wire [5:0] _5789;
    wire [5:0] _5802;
    reg [5:0] _5805;
    wire [5:0] f_rx_used;
    wire _1318;
    wire _1969;
    wire [6:0] _5825;
    wire [7:0] _5826;
    wire [3:0] _5821;
    wire [7:0] _5822;
    wire [5:0] _5818;
    wire [7:0] _5819;
    wire [6:0] _5815;
    wire [7:0] _5816;
    wire [1:0] _4383;
    wire _4381;
    wire [1:0] _4384;
    reg [7:0] _5824;
    wire [7:0] _5827;
    wire _5813;
    wire _5812;
    wire _5811;
    wire _5810;
    wire _5809;
    wire _5808;
    wire _5807;
    wire _5806;
    wire [7:0] _5814;
    wire [7:0] _5272;
    reg [7:0] _5828;
    wire [7:0] _5829;
    wire [7:0] _264;
    reg [7:0] f_tx_sr;
    wire _1965;
    wire [7:0] _266;
    wire [7:0] _5842;
    wire [7:0] _268;
    wire _270;
    wire [7:0] _5843;
    wire [7:0] _5840;
    wire [1:0] _5836;
    wire [1:0] _5835;
    wire [1:0] _5837;
    wire [1:0] _5833;
    wire [1:0] _5832;
    wire [1:0] _5831;
    wire [1:0] _5830;
    reg [1:0] _5834;
    wire [1:0] _5838;
    reg [7:0] _5844;
    wire [7:0] _5845;
    wire [7:0] _271;
    reg [7:0] _615;
    wire _1961;
    wire f_tx_head_mark;
    wire _5852;
    wire _5854;
    wire _5849;
    wire _5847;
    wire _5850;
    wire _5851;
    wire _5855;
    wire _272;
    reg f_tx_last;
    wire _1953;
    wire _1952;
    wire _1954;
    wire _1958;
    wire _1959;
    wire [3:0] _1950;
    reg _2041;
    wire _2042;
    wire _4751;
    wire _4753;
    wire _4755;
    wire _4757;
    wire [5:0] _4772;
    wire [5:0] _5856;
    wire [5:0] _273;
    reg [5:0] f_pf_loc;
    wire [7:0] _5918;
    wire [7:0] _5916;
    wire [7:0] _5919;
    wire [7:0] _5920;
    wire [7:0] _5922;
    wire [7:0] _5929;
    wire [127:0] _6015;
    reg [127:0] _6030;
    wire [127:0] _274;
    wire [7:0] _632;
    reg [11:0] _5914;
    wire [11:0] _5911;
    wire [11:0] _6031;
    wire [11:0] _6032;
    wire [11:0] _275;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5912;
    wire [11:0] _5905;
    wire [11:0] _6033;
    wire [11:0] _6034;
    wire [11:0] _276;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5906;
    wire _5160;
    wire [11:0] _278;
    wire [12:0] _3232;
    wire _3235;
    wire _3236;
    wire _6038;
    wire _6039;
    wire _279;
    reg _625;
    wire _6045;
    wire _6046;
    wire _281;
    wire _6040;
    wire _282;
    reg _6037;
    wire _6042;
    wire _6023;
    wire _6024;
    wire _6020;
    wire _6021;
    wire _6022;
    wire _6025;
    wire f_pkt_gh;
    wire _6043;
    wire _6047;
    wire _6049;
    wire _6051;
    wire _6053;
    wire _283;
    reg _5885;
    wire _6054;
    wire _284;
    wire _3237;
    wire _3238;
    wire _5158;
    wire _286;
    wire _5159;
    wire _5161;
    wire [11:0] _6055;
    wire [11:0] _287;
    reg [11:0] _5901;
    wire [11:0] _5907;
    wire [11:0] _5913;
    wire [11:0] _5915;
    wire [3:0] _6056;
    wire [3:0] _288;
    reg [3:0] _631;
    reg [7:0] _648;
    wire [7:0] _6060;
    wire [7:0] _289;
    reg [7:0] _6059;
    wire [7:0] _290;
    wire _4797;
    wire _4798;
    wire [7:0] _5007;
    wire [7:0] _5009;
    wire [7:0] _5010;
    wire [7:0] _6061;
    wire [7:0] _6062;
    wire [7:0] _6063;
    wire [7:0] _6064;
    wire [7:0] _6074;
    wire [7:0] _291;
    reg [7:0] g_byte;
    wire [7:0] _6149;
    wire [7:0] _6082;
    wire [7:0] _6080;
    wire [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _292;
    reg [7:0] _6079;
    wire _5262;
    wire [7:0] _5264;
    wire _5260;
    wire [7:0] _5261;
    wire [7:0] _5265;
    wire [1:0] _5255;
    wire [7:0] _5257;
    wire [1:0] _5253;
    wire [7:0] _5254;
    wire [7:0] _5258;
    wire [2:0] _5248;
    wire [7:0] _5250;
    wire [2:0] _5246;
    wire [7:0] _5247;
    wire [7:0] _5251;
    wire [3:0] _5241;
    wire [7:0] _5243;
    wire [3:0] _5239;
    wire [7:0] _5240;
    wire [7:0] _5244;
    wire [4:0] _5234;
    wire [7:0] _5236;
    wire [4:0] _5232;
    wire [7:0] _5233;
    wire [7:0] _5237;
    wire [5:0] _5227;
    wire [7:0] _5229;
    wire [5:0] _5225;
    wire [7:0] _5226;
    wire [7:0] _5230;
    wire [6:0] _5220;
    wire [7:0] _5222;
    wire [6:0] _5218;
    wire [7:0] _5219;
    wire [7:0] _5223;
    wire _6088;
    wire _6090;
    wire _6086;
    wire _6092;
    wire _6093;
    wire _293;
    reg f_rx_msb;
    wire [7:0] _5216;
    wire [2:0] _5211;
    wire [2:0] _5212;
    reg [7:0] _5266;
    wire [3:0] _6111;
    wire [3:0] _6110;
    wire [7:0] _6112;
    wire [1:0] _6108;
    wire [5:0] _6107;
    wire [7:0] _6109;
    wire _6105;
    wire [6:0] _6104;
    wire [7:0] _6106;
    reg [7:0] _6113;
    wire [3:0] _6101;
    wire [3:0] _6100;
    wire [7:0] _6102;
    wire [5:0] _6098;
    wire [1:0] _6097;
    wire [7:0] _6099;
    wire [6:0] _6095;
    reg [7:0] _5743;
    wire [3:0] _5726;
    wire [7:0] _5727;
    wire [5:0] _5722;
    wire [7:0] _5723;
    wire [6:0] _5718;
    wire [7:0] _5719;
    wire _295;
    wire [1:0] _5713;
    wire [3:0] _5714;
    wire [7:0] _5715;
    wire [7:0] _5716;
    wire _5712;
    wire [7:0] _5720;
    wire _5711;
    wire [7:0] _5724;
    wire _5710;
    wire [7:0] _5728;
    wire [7:0] _5744;
    wire _6094;
    wire [7:0] _6096;
    reg [7:0] _6103;
    reg [7:0] _6114;
    wire [7:0] _6115;
    wire [7:0] _296;
    reg [7:0] f_rx_sr;
    wire [7:0] _5267;
    reg [7:0] f_eng_d;
    wire _6081;
    wire _6144;
    wire _6075;
    wire _6076;
    wire _6142;
    wire [3:0] _6131;
    wire [1:0] _5736;
    wire [4:0] _298;
    wire [2:0] _5733;
    wire [2:0] _5709;
    wire _5734;
    wire [1:0] _5737;
    wire [4:0] _5707;
    wire [4:0] _5706;
    wire [4:0] _5705;
    wire [4:0] _5704;
    wire [4:0] _5703;
    wire [4:0] _5702;
    wire [4:0] _5701;
    wire [39:0] _300;
    wire [4:0] _5700;
    reg [4:0] _5708;
    wire [1:0] _5729;
    wire _5731;
    wire _5732;
    wire [1:0] _5738;
    reg [4:0] _6128;
    wire [4:0] _6123;
    wire [4:0] _6129;
    wire _6130;
    wire [3:0] _6133;
    wire _6119;
    wire [3:0] _6121;
    wire _6117;
    wire [3:0] _6134;
    wire _6116;
    wire [3:0] _6135;
    wire [3:0] _6136;
    wire [3:0] _301;
    reg [3:0] f_rx_n;
    wire _2667;
    wire _2668;
    wire [2:0] _2658;
    wire [2:0] _2657;
    wire [2:0] _2656;
    wire [2:0] _2655;
    reg [2:0] f_w_rx_pin;
    wire _2660;
    wire _2654;
    wire f_partial;
    wire _2662;
    wire _2669;
    wire [1:0] _2647;
    wire [1:0] _2646;
    wire [1:0] _2645;
    wire [1:0] _2644;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2652;
    wire _2653;
    wire _2670;
    reg f_eng_push;
    wire _2679;
    wire _2676;
    wire _2677;
    wire _2675;
    wire _2678;
    wire _2680;
    wire _6145;
    wire _303;
    reg _6139;
    wire _304;
    wire _6140;
    wire _305;
    wire _6147;
    wire _306;
    reg f_eng_wait;
    wire [7:0] _6148;
    wire [7:0] _6150;
    wire [7:0] _6151;
    wire [7:0] _307;
    wire [7:0] _308;
    wire [8:0] _4803;
    wire [7:0] _310;
    wire _312;
    wire [8:0] _4802;
    wire [8:0] _4804;
    reg [8:0] _4818;
    wire [4:0] _6157;
    wire _6154;
    wire _3174;
    wire _3175;
    wire _3176;
    wire _3177;
    wire _3167;
    wire _3168;
    wire _3169;
    wire _3170;
    wire _3178;
    wire _3128;
    wire [1:0] _3122;
    wire [1:0] _3121;
    wire [1:0] _3123;
    wire [1:0] _3119;
    wire [1:0] _3118;
    wire [1:0] _3117;
    wire [1:0] _3116;
    reg [1:0] _3120;
    wire [1:0] f_a_tx_op;
    wire _3126;
    wire _3129;
    wire _6152;
    wire _6153;
    wire _313;
    wire _6155;
    wire [4:0] _6158;
    wire [4:0] _314;
    reg [4:0] _4801;
    reg [8:0] _5005;
    wire [7:0] _5006;
    wire _5072;
    wire _5073;
    wire [7:0] _5074;
    wire [7:0] _5076;
    wire [6:0] _6165;
    wire [7:0] _6166;
    wire [6:0] _6163;
    wire [7:0] _6164;
    wire [7:0] _6167;
    wire [7:0] _6168;
    wire [7:0] _6169;
    wire [7:0] _6170;
    wire [7:0] _6171;
    wire [7:0] _6159;
    wire [7:0] _6160;
    wire [7:0] _6161;
    wire [7:0] _6162;
    wire [7:0] _6172;
    wire [7:0] _315;
    reg [7:0] g_byte_0;
    wire [7:0] _5077;
    wire _5078;
    wire [7:0] _5086;
    wire _317;
    wire [7:0] _5087;
    wire _5088;
    reg _5096;
    wire _319;
    wire [31:0] _321;
    wire [30:0] _6208;
    wire [31:0] _6210;
    wire _6201;
    wire _6202;
    wire [31:0] _6204;
    wire [30:0] _6198;
    wire [31:0] _6200;
    wire [31:0] _6205;
    wire [5:0] _6194;
    wire _6195;
    wire _6196;
    wire [9:0] _6189;
    wire _6191;
    wire _6192;
    wire _6188;
    wire _6193;
    wire _6197;
    wire [31:0] _6206;
    wire [31:0] _6207;
    wire [31:0] _6211;
    wire [31:0] _6212;
    wire [31:0] _6213;
    wire [31:0] _323;
    wire _6179;
    wire _6180;
    wire [31:0] _6182;
    wire [30:0] _6176;
    wire [31:0] _6178;
    wire [31:0] _6183;
    wire [30:0] _6173;
    wire [31:0] _6175;
    wire [31:0] _6184;
    wire [31:0] _6185;
    wire [31:0] _6186;
    wire [31:0] _6187;
    wire [31:0] _6214;
    wire [31:0] _6215;
    wire [31:0] _6217;
    wire [31:0] _324;
    reg [31:0] g_crc_0;
    wire _5067;
    wire _5068;
    wire _5097;
    wire _5098;
    reg _6230;
    wire _6231;
    wire _6232;
    wire _860;
    wire _859;
    wire _858;
    wire _857;
    wire _856;
    wire _855;
    wire _854;
    wire _853;
    wire [2:0] _326;
    reg f_samp0;
    wire _847;
    wire _848;
    reg _844;
    wire _845;
    wire _837;
    wire _836;
    wire _835;
    wire _834;
    wire _833;
    wire _832;
    wire _831;
    wire _830;
    wire [2:0] _328;
    reg _838;
    reg _841;
    wire _846;
    wire _330;
    wire _849;
    wire _862;
    wire _1282;
    wire _1279;
    wire _1278;
    wire _1280;
    wire _1283;
    wire _1284;
    wire _1277;
    wire _1285;
    wire _1286;
    wire _6224;
    wire _6221;
    wire _6218;
    wire _6219;
    wire _6222;
    wire _6223;
    wire _6225;
    wire _6233;
    wire _6235;
    wire _6237;
    wire _6239;
    wire _6241;
    wire _331;
    reg f_lane0_out;
    wire _877;
    wire _878;
    wire _871;
    wire _872;
    wire _868;
    wire _333;
    wire _865;
    wire _866;
    wire _867;
    wire _869;
    wire _873;
    wire _874;
    wire _879;
    wire _4434;
    wire _4435;
    wire _4436;
    wire _6244;
    wire _334;
    reg g_ck_slot_0;
    wire _4439;
    wire _336;
    wire _4437;
    wire _4438;
    wire _4440;
    wire _4442;
    wire _4446;
    wire _4447;
    wire f_strobe0;
    wire _6245;
    wire _337;
    wire [6:0] _6259;
    wire [7:0] _6260;
    wire _6254;
    wire _6255;
    wire _6256;
    wire _6250;
    wire _6251;
    wire _6252;
    wire _6257;
    wire _6247;
    wire _6248;
    wire _6258;
    wire _338;
    wire [7:0] _6262;
    wire [7:0] _339;
    reg [7:0] f_strobes;
    wire _1126;
    wire [2:0] _341;
    reg f_samp1;
    wire _1123;
    wire _1124;
    reg _1120;
    wire _1121;
    wire _1113;
    wire _1112;
    wire _1111;
    wire _1110;
    wire _1109;
    wire _1108;
    wire _1107;
    wire _1106;
    wire [2:0] _343;
    reg _1114;
    reg _1117;
    wire _1122;
    wire _345;
    wire _1125;
    wire _1135;
    wire _1410;
    wire _1407;
    wire _1406;
    wire _1408;
    wire _1411;
    wire _1412;
    wire _1405;
    wire _1413;
    wire _1414;
    wire _1403;
    wire _6521;
    wire _5878;
    wire _5879;
    wire _3329;
    wire _3330;
    wire [12:0] _3324;
    wire [11:0] _347;
    wire [12:0] _3323;
    wire [12:0] f_pkt_addr1;
    wire _3326;
    wire _3327;
    wire [11:0] _349;
    wire [11:0] _6275;
    wire [11:0] _6276;
    wire [11:0] _6273;
    wire _6271;
    wire [11:0] _6274;
    wire _3318;
    wire f_pkt_wr1;
    wire _6264;
    wire _6266;
    wire _6268;
    wire _350;
    reg f_pkt_wv1;
    wire _3294;
    wire _3320;
    wire _3289;
    wire f_pkt_push1;
    wire _3321;
    wire f_pkt_acc1;
    wire [11:0] _6277;
    wire [11:0] _6279;
    wire [11:0] _351;
    reg [11:0] _618;
    wire _3322;
    wire _3328;
    wire _3331;
    wire _5875;
    wire _5870;
    wire _3190;
    wire _6287;
    wire _6289;
    wire _352;
    reg _5864;
    wire _5860;
    wire _5861;
    wire _5865;
    wire _5866;
    wire _5871;
    wire _5876;
    wire f_pkt_tx_req1;
    wire _5897;
    wire _6313;
    wire [6:0] _544;
    wire _6293;
    wire [6:0] _354;
    wire _6291;
    wire _6294;
    wire [6:0] _6296;
    wire [6:0] _6297;
    wire [6:0] _355;
    reg [6:0] _546;
    wire [12:0] _3234;
    wire _3353;
    wire _3354;
    wire [12:0] _3348;
    wire [11:0] _357;
    wire [12:0] _3347;
    wire [12:0] f_pkt_addr0;
    wire _3350;
    wire _3351;
    wire [11:0] _359;
    wire [11:0] _6303;
    wire [11:0] _6300;
    wire _6298;
    wire [11:0] _6301;
    wire [11:0] _6304;
    wire [11:0] _6306;
    wire [11:0] _360;
    reg [11:0] _621;
    wire _3346;
    wire _3352;
    wire _3355;
    wire [1:0] _6309;
    wire [1:0] _6311;
    wire [1:0] _361;
    reg [1:0] _3316;
    wire _3342;
    wire _3312;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _3340;
    wire _3344;
    wire _3335;
    wire f_pkt_push0;
    wire _3345;
    wire f_pkt_acc0;
    wire _6315;
    wire _6317;
    wire _362;
    reg f_pkt_wv0;
    wire _5133;
    wire _5134;
    wire _5894;
    wire _5895;
    wire _5896;
    wire f_pkt_g1;
    wire _6318;
    wire _6320;
    wire _6322;
    wire _363;
    reg _5874;
    wire _6514;
    wire _364;
    wire _3151;
    wire _3149;
    wire _3150;
    wire _3152;
    wire _3172;
    wire [2:0] _6330;
    wire [2:0] _6331;
    wire [2:0] _6332;
    wire [2:0] _6333;
    wire [2:0] _6334;
    wire [2:0] _6324;
    wire [2:0] _6325;
    wire [2:0] _6326;
    wire [2:0] _6327;
    wire [2:0] _6328;
    wire [2:0] _6335;
    wire [2:0] _6337;
    wire [2:0] _365;
    reg [2:0] g_bitpos;
    wire _3146;
    wire [7:0] _6353;
    wire [7:0] _6354;
    wire [7:0] _366;
    reg [7:0] g_lim;
    wire [15:0] _1368;
    wire [15:0] _368;
    wire [3:0] _6345;
    wire [3:0] _370;
    wire _6346;
    wire [3:0] _6347;
    wire [7:0] _6349;
    wire [5:0] _372;
    wire [7:0] _6343;
    wire [7:0] _6350;
    wire [15:0] _6351;
    wire _6352;
    wire _6375;
    wire [5:0] _374;
    wire [5:0] _6361;
    wire _6362;
    wire [9:0] _6357;
    wire _6359;
    wire _6355;
    wire _376;
    wire _6356;
    wire _6360;
    wire _6363;
    wire _6365;
    wire _6366;
    wire _6367;
    wire _6368;
    wire _6369;
    wire _6371;
    wire _6373;
    wire _377;
    reg g_len_cap;
    wire _6376;
    wire _6378;
    wire _378;
    reg g_len_known;
    wire [15:0] _1369;
    wire [15:0] _6503;
    wire [15:0] _6504;
    wire [15:0] _6505;
    wire [15:0] _6506;
    wire [15:0] _6497;
    wire [15:0] _6498;
    wire [15:0] _6499;
    wire [5:0] _380;
    wire [5:0] _6488;
    wire _5531;
    wire _382;
    wire _6477;
    wire [15:0] _384;
    wire [15:0] _386;
    wire _6380;
    wire _6381;
    wire _6382;
    wire _6384;
    wire _387;
    reg g_prev;
    wire _1184;
    wire _6386;
    wire _6387;
    wire _388;
    reg _1180;
    wire _1176;
    wire _1054;
    wire [17:0] _1049;
    wire [18:0] _1045;
    wire [18:0] _1043;
    reg [18:0] _1046;
    wire _1047;
    wire _1048;
    wire [18:0] _1050;
    wire [17:0] _1041;
    wire _1039;
    wire _1040;
    wire [18:0] _1042;
    wire _1051;
    wire [17:0] _1036;
    wire _1031;
    wire _1030;
    wire _1032;
    wire [16:0] _1026;
    wire _1019;
    wire [1:0] _1020;
    wire [3:0] _1021;
    wire [7:0] _1022;
    wire [15:0] _1023;
    wire [16:0] _1024;
    wire [16:0] _1017;
    wire [16:0] _1025;
    wire _1010;
    wire _6456;
    wire _6453;
    wire _6454;
    wire _6455;
    wire _1077;
    wire _1078;
    wire [15:0] _1016;
    wire [15:0] _6438;
    wire [15:0] _6439;
    wire [15:0] _6440;
    wire [15:0] _6442;
    wire [15:0] _6443;
    wire [15:0] _6445;
    wire _6421;
    wire [16:0] _6413;
    reg [16:0] _6416;
    wire [16:0] _6408;
    wire [16:0] _6407;
    wire [16:0] _6409;
    reg [16:0] _6412;
    wire [7:0] _390;
    wire [8:0] _6425;
    wire [7:0] _6427;
    wire [7:0] _6428;
    wire [7:0] _6429;
    wire [7:0] _6431;
    wire [7:0] _391;
    reg [7:0] _6396;
    wire [8:0] _6424;
    wire [8:0] _6426;
    wire _6432;
    wire _6433;
    wire _6434;
    wire _6436;
    wire _392;
    reg g_extra;
    wire [16:0] _6417;
    wire [16:0] _6403;
    wire _6418;
    wire _1080;
    wire _1081;
    wire _6401;
    wire _1074;
    wire _1073;
    wire _1075;
    wire _6400;
    wire _6402;
    wire _6419;
    wire _972;
    wire _973;
    wire _974;
    wire _6422;
    wire _6398;
    wire _6397;
    wire _6399;
    wire _6423;
    wire [15:0] _6447;
    wire _6392;
    wire _6389;
    wire _6388;
    wire _6390;
    wire _6391;
    wire _6393;
    wire [15:0] _6448;
    wire [15:0] _6450;
    wire [15:0] _393;
    reg [15:0] g_ph;
    wire _1076;
    wire _1004;
    wire _1003;
    wire _1002;
    wire _1001;
    wire _1000;
    wire _999;
    wire _998;
    wire _997;
    reg _1005;
    reg _1008;
    wire _1009;
    wire _1028;
    wire _1029;
    wire _1079;
    wire [17:0] _1070;
    wire _1068;
    wire _1069;
    wire [18:0] _1071;
    wire [17:0] _1066;
    wire [14:0] _1057;
    wire [15:0] _1058;
    reg [15:0] _1061;
    wire [18:0] _1063;
    wire _1064;
    wire _1065;
    wire [18:0] _1067;
    wire _1072;
    wire _6451;
    wire _6452;
    wire _6457;
    wire _6458;
    wire _6460;
    wire _394;
    reg g_hoff;
    wire _1011;
    wire [16:0] _1027;
    wire [18:0] _1033;
    wire _1034;
    wire _1035;
    wire [18:0] _1037;
    wire [17:0] _992;
    wire [18:0] _985;
    wire [15:0] _396;
    wire [14:0] _981;
    wire [18:0] _983;
    wire [18:0] _986;
    reg [18:0] _989;
    wire _990;
    wire _991;
    wire [18:0] _993;
    wire _1038;
    wire _1052;
    wire _977;
    wire _978;
    wire _975;
    wire _979;
    wire _1053;
    wire _1055;
    wire _6385;
    wire _6462;
    wire _6464;
    wire _6466;
    wire _397;
    reg _1174;
    wire _1170;
    wire _1171;
    wire _1175;
    wire _1177;
    wire _1181;
    wire _1169;
    wire _1185;
    wire [15:0] _6467;
    wire [15:0] _6468;
    wire [15:0] _6469;
    wire [15:0] _6471;
    wire [15:0] _398;
    reg [15:0] g_sr;
    wire [14:0] _5488;
    wire [15:0] _5489;
    wire [15:0] _5490;
    wire [15:0] _5491;
    wire _5493;
    wire _400;
    wire _5483;
    wire _5484;
    wire _5494;
    wire _6473;
    wire _6474;
    wire _6475;
    wire _6476;
    wire _6478;
    wire _401;
    reg g_hunt;
    wire _5529;
    wire _5528;
    wire _5530;
    wire _5532;
    wire _5533;
    wire [5:0] _6489;
    wire _1351;
    wire [5:0] _6490;
    wire [5:0] _6491;
    wire [5:0] _6482;
    wire [5:0] _6483;
    wire [5:0] _6484;
    wire [5:0] _6485;
    wire [5:0] _6486;
    wire [5:0] _6492;
    wire [5:0] _6493;
    wire [5:0] _6495;
    wire [5:0] _402;
    reg [5:0] g_left;
    wire _1421;
    wire _1422;
    wire _1416;
    wire _1423;
    wire [15:0] _6500;
    wire [15:0] _6501;
    wire [15:0] _6507;
    wire [15:0] _6509;
    wire [15:0] _403;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3143;
    wire _3144;
    wire _3147;
    wire _3171;
    wire _3173;
    wire _6510;
    wire _6511;
    wire _6512;
    wire _6516;
    wire _6270;
    wire _6518;
    wire _6283;
    wire _6281;
    wire _6284;
    wire _6285;
    wire _6520;
    wire _404;
    reg _5869;
    wire _6522;
    wire _405;
    wire _1398;
    wire _407;
    wire _1399;
    wire _971;
    wire _1400;
    wire _1401;
    wire _1402;
    wire _1404;
    wire _1415;
    wire [2:0] _6540;
    wire [2:0] _6558;
    wire [2:0] _6560;
    wire [2:0] _408;
    reg [2:0] g_run;
    wire _1166;
    wire [1:0] _410;
    wire _1161;
    wire _1162;
    wire _1167;
    wire _1194;
    wire _6573;
    wire _6562;
    wire _6574;
    wire _6576;
    wire _411;
    reg g_slip;
    wire _962;
    wire _959;
    reg _956;
    wire _949;
    wire _948;
    wire _947;
    wire _946;
    wire _945;
    wire _944;
    wire _943;
    wire _942;
    wire [2:0] _413;
    reg _950;
    reg _953;
    wire _957;
    wire _958;
    wire _960;
    wire _963;
    wire _964;
    wire _968;
    wire _969;
    wire _1105;
    wire _415;
    wire _940;
    wire _941;
    wire _1136;
    wire [1:0] _417;
    wire _1144;
    wire _1145;
    wire _419;
    wire _1141;
    wire _421;
    wire _423;
    wire _1138;
    wire _1139;
    wire _1140;
    wire _1142;
    wire _1146;
    wire _1147;
    wire _1152;
    wire [1:0] _6586;
    wire [1:0] _6640;
    wire _1394;
    wire [1:0] _6642;
    wire _6480;
    wire [1:0] _6649;
    wire _933;
    wire [1:0] _6656;
    wire _930;
    wire _931;
    wire [1:0] _6658;
    wire [1:0] _424;
    reg [1:0] g_mode;
    wire _938;
    wire _939;
    wire _1137;
    wire _1352;
    wire _1357;
    wire _1371;
    wire _1380;
    wire g_rx_push;
    wire _1389;
    reg g_push_r;
    wire _1441;
    wire _1444;
    wire _5149;
    wire _5150;
    wire _6660;
    wire _6663;
    wire _425;
    reg _1350;
    wire _1447;
    wire _1446;
    wire _1448;
    wire _1314;
    wire _1315;
    wire _1308;
    wire [2:0] _1302;
    wire _1297;
    wire g_tx_bit_0;
    wire _1298;
    wire _1299;
    wire _1300;
    wire [2:0] _1303;
    wire _1305;
    wire _1306;
    wire _1268;
    wire _1267;
    wire _1269;
    wire _1307;
    wire _1309;
    reg _1312;
    wire _1259;
    wire _1260;
    wire _1257;
    wire g_rx_push_0;
    wire _1261;
    reg g_push_r_0;
    wire _1313;
    wire _1316;
    wire _5798;
    wire _427;
    wire _5799;
    wire _428;
    wire _4809;
    wire _4811;
    wire _6664;
    wire [5:0] _6670;
    reg [5:0] _6673;
    wire [5:0] _429;
    wire f_tx_empty;
    wire _3138;
    wire _3139;
    wire _3141;
    wire _3165;
    wire [2:0] _6681;
    wire [5:0] _1248;
    wire _1249;
    wire _1250;
    wire [9:0] _1244;
    wire _1246;
    wire _1247;
    wire _1251;
    wire _1252;
    wire [2:0] _6682;
    wire [2:0] _6683;
    wire [2:0] _6684;
    wire [2:0] _6685;
    wire [2:0] _6675;
    wire [2:0] _6676;
    wire [2:0] _6677;
    wire [2:0] _6678;
    wire [2:0] _6679;
    wire [2:0] _6686;
    wire [2:0] _6688;
    wire [2:0] _430;
    reg [2:0] g_bitpos_0;
    wire _3135;
    wire [7:0] _6704;
    wire [7:0] _6705;
    wire [7:0] _431;
    reg [7:0] g_lim_0;
    wire [15:0] _1240;
    wire [15:0] _433;
    wire [3:0] _6696;
    wire [3:0] _435;
    wire _6697;
    wire [3:0] _6698;
    wire [7:0] _6700;
    wire [5:0] _437;
    wire [7:0] _6694;
    wire [7:0] _6701;
    wire [15:0] _6702;
    wire _6703;
    wire _6726;
    wire [5:0] _439;
    wire [5:0] _6712;
    wire _6713;
    wire [9:0] _6708;
    wire _6710;
    wire _6706;
    wire _441;
    wire _6707;
    wire _6711;
    wire _6714;
    wire _6716;
    wire _6717;
    wire _6718;
    wire _6719;
    wire _6720;
    wire _6722;
    wire _6724;
    wire _442;
    reg g_len_cap_0;
    wire _6727;
    wire _6729;
    wire _443;
    reg g_len_known_0;
    wire [15:0] _1241;
    wire [15:0] _6854;
    wire _1228;
    wire _1224;
    wire _1229;
    wire _1243;
    wire [15:0] _6855;
    wire [15:0] _6856;
    wire [15:0] _6857;
    wire [15:0] _6848;
    wire [15:0] _6849;
    wire [15:0] _6850;
    wire [5:0] _445;
    wire [5:0] _6839;
    wire _5641;
    wire _447;
    wire _6828;
    wire [15:0] _449;
    wire [15:0] _451;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6735;
    wire _452;
    reg g_prev_0;
    wire _911;
    wire _6737;
    wire _6738;
    wire _453;
    reg _907;
    wire _903;
    wire _778;
    wire [17:0] _773;
    wire [18:0] _767;
    reg [18:0] _770;
    wire _771;
    wire _772;
    wire [18:0] _774;
    wire [17:0] _765;
    wire _763;
    wire _764;
    wire [18:0] _766;
    wire _775;
    wire [17:0] _760;
    wire _755;
    wire _754;
    wire _756;
    wire [16:0] _750;
    wire _743;
    wire [1:0] _744;
    wire [3:0] _745;
    wire [7:0] _746;
    wire [15:0] _747;
    wire [16:0] _748;
    wire [16:0] _741;
    wire [16:0] _749;
    wire _734;
    wire _6807;
    wire _6804;
    wire _6805;
    wire _6806;
    wire _801;
    wire _802;
    wire [15:0] _740;
    wire [15:0] _6789;
    wire [15:0] _6790;
    wire [15:0] _6791;
    wire [15:0] _6793;
    wire [15:0] _6794;
    wire [15:0] _6796;
    wire _6772;
    wire [16:0] _6764;
    reg [16:0] _6767;
    wire [16:0] _6758;
    wire [16:0] _6760;
    reg [16:0] _6763;
    wire [7:0] _455;
    wire [8:0] _6776;
    wire [7:0] _6778;
    wire [7:0] _6779;
    wire [7:0] _6780;
    wire [7:0] _6782;
    wire [7:0] _456;
    reg [7:0] _6747;
    wire [8:0] _6775;
    wire [8:0] _6777;
    wire _6783;
    wire _6784;
    wire _6785;
    wire _6787;
    wire _457;
    reg g_extra_0;
    wire [16:0] _6768;
    wire [16:0] _6754;
    wire _6769;
    wire _804;
    wire _805;
    wire _6752;
    wire _798;
    wire _797;
    wire _799;
    wire _6751;
    wire _6753;
    wire _6770;
    wire _693;
    wire _694;
    wire _695;
    wire _6773;
    wire _6749;
    wire _6748;
    wire _6750;
    wire _6774;
    wire [15:0] _6798;
    wire _6743;
    wire _6740;
    wire _6739;
    wire _6741;
    wire _6742;
    wire _6744;
    wire [15:0] _6799;
    wire [15:0] _6801;
    wire [15:0] _458;
    reg [15:0] g_ph_0;
    wire _800;
    wire _728;
    wire _727;
    wire _726;
    wire _725;
    wire _724;
    wire _723;
    wire _722;
    wire [7:0] _460;
    reg [7:0] _720;
    wire _721;
    reg _729;
    reg _732;
    wire _733;
    wire _752;
    wire _753;
    wire _803;
    wire [17:0] _794;
    wire _792;
    wire _793;
    wire [18:0] _795;
    wire [17:0] _790;
    wire [14:0] _781;
    wire [15:0] _782;
    reg [15:0] _785;
    wire gnd;
    wire [18:0] _787;
    wire _788;
    wire _789;
    wire [18:0] _791;
    wire _796;
    wire _6802;
    wire _6803;
    wire _6808;
    wire _6809;
    wire _6811;
    wire _461;
    reg g_hoff_0;
    wire _735;
    wire [16:0] _751;
    wire [18:0] _757;
    wire _758;
    wire _759;
    wire [18:0] _761;
    wire [17:0] _713;
    wire [18:0] _706;
    wire [15:0] _463;
    wire [14:0] _702;
    wire [18:0] _704;
    wire [18:0] _707;
    reg [18:0] _710;
    wire _711;
    wire _712;
    wire [18:0] _714;
    wire _762;
    wire _776;
    wire _698;
    wire _699;
    wire _696;
    wire _700;
    wire _777;
    wire _779;
    wire _6736;
    wire _6813;
    wire _6815;
    wire _6817;
    wire _464;
    reg _901;
    wire _897;
    wire _898;
    wire _902;
    wire _904;
    wire _908;
    wire _896;
    wire _912;
    wire [15:0] _6818;
    wire [15:0] _6819;
    wire [15:0] _6820;
    wire [15:0] _6822;
    wire [15:0] _465;
    reg [15:0] g_sr_0;
    wire [14:0] _5619;
    wire [15:0] _5620;
    wire [15:0] _5621;
    wire [15:0] _5622;
    wire _5624;
    wire _467;
    wire _5614;
    wire _5615;
    wire _5625;
    wire _6824;
    wire _6825;
    wire _6826;
    wire _6827;
    wire _6829;
    wire _468;
    reg g_hunt_0;
    wire _5639;
    wire _5638;
    wire _5640;
    wire _5642;
    wire _5643;
    wire [5:0] _6840;
    wire _1223;
    wire [5:0] _6841;
    wire [5:0] _6842;
    wire [5:0] _6833;
    wire [5:0] _6834;
    wire [5:0] _6835;
    wire [5:0] _6836;
    wire [5:0] _6837;
    wire [5:0] _6843;
    wire [5:0] _6844;
    wire [5:0] _6846;
    wire [5:0] _469;
    reg [5:0] g_left_0;
    wire _1293;
    wire _1294;
    wire _1288;
    wire _1295;
    wire [15:0] _6851;
    wire [15:0] _6852;
    wire [15:0] _6858;
    wire [15:0] _6860;
    wire [15:0] _470;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3132;
    wire _3133;
    wire _3136;
    wire _3164;
    wire _3166;
    wire _6861;
    wire _6862;
    wire _6863;
    wire _6867;
    wire _6869;
    wire _6871;
    wire _471;
    reg _4785;
    wire _6873;
    wire _472;
    wire _1270;
    wire _1271;
    wire _1272;
    wire _1273;
    wire _1274;
    wire _1276;
    wire _1287;
    wire [2:0] _6891;
    wire [2:0] _6909;
    wire [2:0] _6911;
    wire [2:0] _473;
    reg [2:0] g_run_0;
    wire _893;
    wire [1:0] _475;
    wire _888;
    wire _889;
    wire _894;
    wire _921;
    wire _6924;
    wire _6913;
    wire _6925;
    wire _6927;
    wire _476;
    reg g_slip_0;
    wire [1:0] _478;
    wire _683;
    wire _680;
    reg _677;
    wire _670;
    wire _669;
    wire _668;
    wire _667;
    wire _666;
    wire _665;
    wire _664;
    wire _663;
    wire [2:0] _480;
    reg _671;
    reg _674;
    wire _678;
    wire _679;
    wire _681;
    wire _684;
    wire _685;
    wire _689;
    wire _690;
    wire _829;
    wire _482;
    wire _661;
    wire _484;
    wire _662;
    wire _863;
    wire _659;
    wire _660;
    wire _864;
    wire [1:0] _6991;
    wire _1266;
    wire [1:0] _6993;
    wire _6831;
    wire [1:0] _7000;
    wire _654;
    wire [1:0] _7007;
    wire _651;
    wire _652;
    wire [1:0] _7009;
    wire [1:0] _485;
    reg [1:0] g_mode_0;
    wire _692;
    wire _3191;
    wire _5114;
    wire _7015;
    wire _5110;
    wire [2:0] _4375;
    wire [2:0] _4374;
    wire [2:0] _4373;
    wire [2:0] _4372;
    reg [2:0] f_w_tx_pin;
    wire _4368;
    wire _4367;
    wire _4366;
    wire _4365;
    reg _4369;
    wire _7010;
    wire _7011;
    wire [2:0] _7013;
    wire [2:0] f_lane_cmd;
    wire _5108;
    wire _5111;
    wire _5112;
    wire _7017;
    wire _487;
    reg _5122;
    wire _489;
    wire _5118;
    wire _491;
    wire _5119;
    wire _5123;
    wire _5124;
    wire _5126;
    wire _5131;
    wire f_pkt_tx_req0;
    wire _5135;
    wire f_pkt_g0;
    wire _7018;
    wire _7020;
    wire _7022;
    wire _493;
    wire f_spec_we;
    wire _7024;
    wire _494;
    reg _3297;
    wire _5116;
    wire _3309;
    wire _496;
    wire _3308;
    wire f_store_we;
    wire [2:0] _7028;
    wire [2:0] _7029;
    wire [2:0] _7031;
    wire [2:0] _7032;
    wire [2:0] _497;
    reg [2:0] f_pf_n;
    wire _3303;
    wire _3304;
    wire _3299;
    wire _3305;
    wire f_fetch_rd;
    wire _3307;
    wire _3311;
    wire _5115;
    wire _5117;
    wire _5859;
    wire _5882;
    wire _5887;
    wire _5888;
    wire _5889;
    wire _5890;
    wire _5893;
    wire _7026;
    wire _7034;
    wire _7035;
    wire _498;
    reg f_pf_infl;
    wire _7039;
    wire [127:0] _7040;
    wire [127:0] _499;
    reg [127:0] f_shadow0;
    wire [63:0] _1618;
    wire [2:0] _4609;
    wire [2:0] _4608;
    wire [2:0] _4610;
    wire [2:0] _4606;
    wire [2:0] _4605;
    wire [2:0] _4604;
    wire [2:0] _4603;
    reg [2:0] _4607;
    wire [2:0] f_a_rst;
    wire _7041;
    wire _7042;
    wire [15:0] _7058;
    wire [15:0] _7060;
    wire [15:0] _500;
    reg [15:0] _1570;
    wire [1:0] _2149;
    reg [15:0] _2150;
    wire _2152;
    wire _2243;
    wire [1:0] _1553;
    wire [3:0] _1554;
    wire [7:0] _1555;
    wire [111:0] _2117;
    wire [7:0] f_chgmask3;
    wire [111:0] _2111;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7066;
    wire [7:0] _7067;
    wire [7:0] _7068;
    wire [7:0] f_watch;
    wire [7:0] _7063;
    wire [7:0] _7064;
    wire [7:0] _7069;
    wire _502;
    wire _7061;
    wire [7:0] _7070;
    reg [7:0] _7073;
    wire [7:0] f_kept;
    wire [7:0] _1556;
    reg [7:0] _578;
    wire [7:0] f_chg_now;
    wire _7075;
    wire [7:0] _7077;
    wire _7074;
    wire [7:0] _7078;
    wire [7:0] _7080;
    wire [7:0] _504;
    reg [7:0] f_changed;
    wire [7:0] _1552;
    wire [7:0] f_changed_all;
    wire [7:0] _2143;
    wire _2145;
    wire _2146;
    wire [7:0] f_chgmask1;
    wire _2142;
    wire _2147;
    wire [7:0] _2136;
    wire [7:0] _2134;
    wire [7:0] _506;
    reg [7:0] _572;
    reg [7:0] f_pins_s;
    wire [7:0] _2135;
    wire [7:0] _2137;
    wire _2139;
    wire [111:0] _2105;
    wire f_valid1;
    wire _2140;
    wire _2148;
    wire _2244;
    wire _2254;
    wire _2293;
    wire _2294;
    wire _2298;
    wire f_fire1;
    wire [1:0] _2641;
    wire [1:0] f_winner;
    reg [5:0] _7090;
    wire _7091;
    wire _7092;
    wire [5:0] _7093;
    wire [5:0] _508;
    wire [5:0] _7084;
    wire [5:0] _509;
    reg [5:0] _7083;
    wire [1:0] f_policy;
    wire _7087;
    wire [5:0] _7088;
    wire [5:0] _7089;
    wire [5:0] _7094;
    wire _7085;
    wire [5:0] _7095;
    wire [5:0] _7096;
    wire [5:0] _510;
    reg [5:0] _1506;
    wire [5:0] _4730;
    wire _4731;
    wire _4732;
    wire _4733;
    wire _4738;
    wire _4743;
    wire _4748;
    wire _4729;
    wire _4749;
    wire _4776;
    wire _7098;
    wire _4726;
    wire _4727;
    wire _4725;
    wire _4728;
    wire _7100;
    wire _511;
    reg f_pf_on;
    wire vdd;
    wire _513;
    wire _515;
    wire _7101;
    wire _7102;
    wire _516;
    reg _1494;
    wire _518;
    wire _1495;
    wire _1490;
    wire _1491;
    wire _1496;
    wire _1500;
    wire _1508;
    wire _1520;
    wire _1487;
    wire _1488;
    wire f_entry_now;
    wire f_act_en;
    wire _7104;
    wire [15:0] _7120;
    wire [15:0] _7122;
    wire [15:0] _519;
    reg [15:0] f_clk0;
    wire [1:0] _2911;
    reg [15:0] _2912;
    wire [15:0] _2910;
    wire _2913;
    wire [63:0] _1611;
    wire _2908;
    wire _2906;
    wire _2907;
    wire _2909;
    wire _2914;
    wire _2919;
    wire _2927;
    wire f_viol_now;
    wire [2:0] _7128;
    wire [2:0] _7131;
    wire _7124;
    wire [2:0] _7132;
    wire _7123;
    wire [2:0] _7137;
    wire [2:0] _7139;
    wire [2:0] _520;
    reg [2:0] f_beat_r;
    wire _1579;
    wire f_in_fetch;
    wire _1580;
    wire [127:0] _7144;
    wire _7140;
    wire [127:0] _7145;
    wire [127:0] _521;
    reg [127:0] _1526;
    wire [511:0] f_rec;
    wire [111:0] _1537;
    wire f_valid0;
    wire _1545;
    wire _1563;
    wire _1949;
    wire _2043;
    wire _2090;
    wire f_in_eval;
    wire _2091;
    wire _2100;
    wire f_fire0;
    wire _2300;
    wire _2467;
    wire _2635;
    wire [1:0] _7164;
    wire _7149;
    wire [1:0] _7151;
    wire _7147;
    wire [1:0] _7165;
    wire _7146;
    wire [1:0] _7168;
    wire _523;
    wire [1:0] _7170;
    wire [1:0] _7172;
    wire [1:0] _524;
    reg [1:0] _560;
    wire _562;
    wire _526;
    wire _4456;
    wire _4458;
    wire _7174;
    wire _7184;
    wire _527;
    reg f_sweeping;
    wire _7197;
    wire _528;
    reg f_image_valid;
    wire _530;
    wire _541;
    wire _551;
    wire _554;
    wire [7:0] _7232;
    wire [7:0] _531;
    reg [7:0] f_pout;
    wire _2748;
    wire [23:0] _533;
    wire [2:0] _2744;
    reg _2755;
    wire [7:0] _535;
    wire _2743;
    wire _2765;
    wire [7:0] _2850;
    wire [7:0] _7234;
    assign _600 = 1'b0;
    assign _602 = 1'b1;
    assign _603 = tr_full ? _602 : _601;
    assign _604 = _598 ? _603 : _601;
    assign _606 = _554 ? _600 : _604;
    assign _1 = _606;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _601 <= _600;
        else
            _601 <= _1;
    end
    assign _622 = { _618,
                    _621 };
    assign _627 = 8'b00000000;
    assign _649 = _625 ? _648 : _628;
    assign _9 = _649;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _628 <= _627;
        else
            _628 <= _9;
    end
    assign _881 = 3'b000;
    assign _922 = 3'b001;
    assign _923 = _921 ? _922 : _886;
    assign _884 = 3'b100;
    assign _883 = 3'b010;
    assign _885 = f_lane0_out ? _884 : _883;
    assign _886 = _879 ? _885 : _882;
    assign _924 = _864 ? _923 : _886;
    assign _926 = _654 ? _881 : _924;
    assign _928 = _652 ? _881 : _926;
    assign _12 = _928;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _882 <= _881;
        else
            _882 <= _12;
    end
    assign _1221 = { _698,
                     _1214,
                     _1217,
                     _1220,
                     gnd,
                     _882 };
    assign _1196 = _1194 ? _922 : _1159;
    assign _1158 = f_lane1_out ? _884 : _883;
    assign _1159 = _1152 ? _1158 : _1155;
    assign _1197 = _1137 ? _1196 : _1159;
    assign _1199 = _933 ? _881 : _1197;
    assign _1201 = _931 ? _881 : _1199;
    assign _13 = _1201;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1155 <= _881;
        else
            _1155 <= _13;
    end
    assign _1211 = { _977,
                     _1204,
                     _1207,
                     _1210,
                     gnd,
                     _1155 };
    assign _1222 = { _1211,
                     _1221 };
    assign _1343 = 8'b00000001;
    assign _1344 = _1338 + _1343;
    assign _1339 = 8'b11111111;
    assign _1340 = _1338 == _1339;
    assign _1341 = ~ _1340;
    assign _1332 = ~ g_rx_push_0;
    assign _1329 = _1303 == _881;
    assign _1330 = ~ _1329;
    assign _1326 = _659 | _698;
    assign _1323 = ~ _1266;
    assign _1324 = _652 & _1323;
    assign _1325 = _1324 & _489;
    assign _1327 = _1325 & _1326;
    assign _1331 = _1327 & _1330;
    assign _1333 = _1331 & _1332;
    assign _1322 = _1316 & _1321;
    assign _1334 = _1322 | _1333;
    assign _1335 = _1334 | _50;
    assign _1342 = _1335 & _1341;
    assign _1345 = _1342 ? _1344 : _1338;
    assign _1347 = _20 ? _627 : _1345;
    assign _15 = _1347;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1338 <= _627;
        else
            _1338 <= _15;
    end
    assign _1474 = _1468 + _1343;
    assign _1470 = _1468 == _1339;
    assign _1471 = ~ _1470;
    assign _1462 = ~ g_rx_push;
    assign _1459 = _1431 == _881;
    assign _1460 = ~ _1459;
    assign _1456 = _938 | _977;
    assign _1453 = ~ _1394;
    assign _1454 = _931 & _1453;
    assign _1455 = _1454 & _423;
    assign _1457 = _1455 & _1456;
    assign _1461 = _1457 & _1460;
    assign _1463 = _1461 & _1462;
    assign _1321 = _427 ? _1320 : _1318;
    assign _1451 = _1448 & _1321;
    assign _1452 = _1450 | _1451;
    assign _1464 = _1452 | _1463;
    assign _1465 = _1464 | _49;
    assign _1472 = _1465 & _1471;
    assign _1475 = _1472 ? _1474 : _1468;
    assign _1477 = _20 ? _627 : _1475;
    assign _16 = _1477;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1468 <= _627;
        else
            _1468 <= _16;
    end
    assign _2693 = _2687 + _1343;
    assign _2689 = _2687 == _1339;
    assign _2690 = ~ _2689;
    assign _2683 = _2680 & _1318;
    assign _2684 = _2682 | _2683;
    assign _2691 = _2684 & _2690;
    assign _2694 = _2691 ? _2693 : _2687;
    assign _2696 = _20 ? _627 : _2694;
    assign _17 = _2696;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2687 <= _627;
        else
            _2687 <= _17;
    end
    assign _2708 = _2702 + _1343;
    assign _2704 = _2702 == _1339;
    assign _2705 = ~ _2704;
    assign _2706 = _2699 & _2705;
    assign _2709 = _2706 ? _2708 : _2702;
    assign _2711 = _20 ? _627 : _2709;
    assign _18 = _2711;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2702 <= _627;
        else
            _2702 <= _18;
    end
    assign _2738 = _2732 + _1343;
    assign _2734 = _2732 == _1339;
    assign _2735 = ~ _2734;
    assign _2729 = _2725 | _2728;
    assign _2736 = _2729 & _2735;
    assign _2739 = _2736 ? _2738 : _2732;
    assign _20 = host_drop_clear;
    assign _2741 = _20 ? _627 : _2739;
    assign _21 = _2741;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2732 <= _627;
        else
            _2732 <= _21;
    end
    assign _2742 = { _2732,
                     _2702,
                     _2687,
                     _1468,
                     _1338 };
    assign _2852 = 4'b0000;
    assign _2892 = f_poe == _627;
    assign _2893 = ~ _2892;
    assign _2889 = 2'b01;
    assign _2890 = _2046 == _2889;
    assign _2894 = _2890 & _2893;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2884 <= _627;
        else
            _2884 <= _140;
    end
    assign _2875 = _140 & _23;
    assign _2876 = ~ _2875;
    assign _2877 = f_poe & _2876;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2880 <= _627;
        else
            _2880 <= _2877;
    end
    assign _2867 = ~ _140;
    assign _23 = _2850;
    assign _2868 = _23 & _2867;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2871 <= _627;
        else
            _2871 <= _2868;
    end
    assign _2881 = _2871 & _2880;
    assign _2885 = _2881 & _2884;
    assign _2887 = _2885 == _627;
    assign _2888 = ~ _2887;
    assign _2864 = _884 < f_beat_r;
    assign _2865 = f_in_fetch & _2864;
    assign _2861 = 2'b11;
    assign _2862 = _560 == _2861;
    assign _2866 = _2862 | _2865;
    assign _2858 = f_rx_used < f_rx_rc;
    assign _2856 = 6'b100000;
    assign _2857 = _2856 < f_rx_used;
    assign _2859 = _2857 | _2858;
    assign _2855 = _2856 < _429;
    assign _2860 = _2855 | _2859;
    assign f_trip_now = { _2860,
                          _2866,
                          _2888,
                          _2894 };
    assign _2896 = trip_r | f_trip_now;
    assign _2898 = _42 ? _2852 : _2896;
    assign _24 = _2898;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            trip_r <= _2852;
        else
            trip_r <= _24;
    end
    assign _2934 = 32'b00000000000000000000000000000000;
    assign _3110 = 32'b00000000010000000000000000000111;
    assign _3108 = _3104[31:31];
    assign _3111 = _3108 ? _3110 : _2934;
    assign _3100 = _3096[31:31];
    assign _3103 = _3100 ? _3110 : _2934;
    assign _3092 = _3088[31:31];
    assign _3095 = _3092 ? _3110 : _2934;
    assign _3084 = _3080[31:31];
    assign _3087 = _3084 ? _3110 : _2934;
    assign _3076 = _3072[31:31];
    assign _3079 = _3076 ? _3110 : _2934;
    assign _3068 = _3064[31:31];
    assign _3071 = _3068 ? _3110 : _2934;
    assign _3060 = _3056[31:31];
    assign _3063 = _3060 ? _3110 : _2934;
    assign _3052 = _3048[31:31];
    assign _3055 = _3052 ? _3110 : _2934;
    assign _3044 = _3040[31:31];
    assign _3047 = _3044 ? _3110 : _2934;
    assign _3036 = _3032[31:31];
    assign _3039 = _3036 ? _3110 : _2934;
    assign _3028 = _3024[31:31];
    assign _3031 = _3028 ? _3110 : _2934;
    assign _3020 = _3016[31:31];
    assign _3023 = _3020 ? _3110 : _2934;
    assign _3012 = _3008[31:31];
    assign _3015 = _3012 ? _3110 : _2934;
    assign _3004 = _3000[31:31];
    assign _3007 = _3004 ? _3110 : _2934;
    assign _2996 = _2992[31:31];
    assign _2999 = _2996 ? _3110 : _2934;
    assign _2988 = _2984[31:31];
    assign _2991 = _2988 ? _3110 : _2934;
    assign _2980 = _2976[31:31];
    assign _2983 = _2980 ? _3110 : _2934;
    assign _2972 = _2968[31:31];
    assign _2975 = _2972 ? _3110 : _2934;
    assign _2964 = _2960[31:31];
    assign _2967 = _2964 ? _3110 : _2934;
    assign _2956 = _2952[31:31];
    assign _2959 = _2956 ? _3110 : _2934;
    assign _2950 = 12'b000000000000;
    assign _2948 = _115[7:0];
    assign _2947 = _115[15:10];
    assign _2945 = { _2905,
                     _2905 };
    assign _2946 = _2944 & _2945;
    assign _2949 = { _2905,
                     _2931,
                     _2941,
                     _2946,
                     _2947,
                     _2948 };
    assign _2951 = { _2949,
                     _2950 };
    assign _2952 = _2935 ^ _2951;
    assign _2953 = _2952[30:0];
    assign _2955 = { _2953,
                     _600 };
    assign _2960 = _2955 ^ _2959;
    assign _2961 = _2960[30:0];
    assign _2963 = { _2961,
                     _600 };
    assign _2968 = _2963 ^ _2967;
    assign _2969 = _2968[30:0];
    assign _2971 = { _2969,
                     _600 };
    assign _2976 = _2971 ^ _2975;
    assign _2977 = _2976[30:0];
    assign _2979 = { _2977,
                     _600 };
    assign _2984 = _2979 ^ _2983;
    assign _2985 = _2984[30:0];
    assign _2987 = { _2985,
                     _600 };
    assign _2992 = _2987 ^ _2991;
    assign _2993 = _2992[30:0];
    assign _2995 = { _2993,
                     _600 };
    assign _3000 = _2995 ^ _2999;
    assign _3001 = _3000[30:0];
    assign _3003 = { _3001,
                     _600 };
    assign _3008 = _3003 ^ _3007;
    assign _3009 = _3008[30:0];
    assign _3011 = { _3009,
                     _600 };
    assign _3016 = _3011 ^ _3015;
    assign _3017 = _3016[30:0];
    assign _3019 = { _3017,
                     _600 };
    assign _3024 = _3019 ^ _3023;
    assign _3025 = _3024[30:0];
    assign _3027 = { _3025,
                     _600 };
    assign _3032 = _3027 ^ _3031;
    assign _3033 = _3032[30:0];
    assign _3035 = { _3033,
                     _600 };
    assign _3040 = _3035 ^ _3039;
    assign _3041 = _3040[30:0];
    assign _3043 = { _3041,
                     _600 };
    assign _3048 = _3043 ^ _3047;
    assign _3049 = _3048[30:0];
    assign _3051 = { _3049,
                     _600 };
    assign _3056 = _3051 ^ _3055;
    assign _3057 = _3056[30:0];
    assign _3059 = { _3057,
                     _600 };
    assign _3064 = _3059 ^ _3063;
    assign _3065 = _3064[30:0];
    assign _3067 = { _3065,
                     _600 };
    assign _3072 = _3067 ^ _3071;
    assign _3073 = _3072[30:0];
    assign _3075 = { _3073,
                     _600 };
    assign _3080 = _3075 ^ _3079;
    assign _3081 = _3080[30:0];
    assign _3083 = { _3081,
                     _600 };
    assign _3088 = _3083 ^ _3087;
    assign _3089 = _3088[30:0];
    assign _3091 = { _3089,
                     _600 };
    assign _3096 = _3091 ^ _3095;
    assign _3097 = _3096[30:0];
    assign _3099 = { _3097,
                     _600 };
    assign _3104 = _3099 ^ _3103;
    assign _3105 = _3104[30:0];
    assign _3107 = { _3105,
                     _600 };
    assign _3112 = _3107 ^ _3111;
    assign _2932 = _2905 | _2931;
    assign _3113 = _2932 ? _3112 : _2935;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2901 <= _600;
        else
            _2901 <= _554;
    end
    assign _2902 = _554 | _2901;
    assign _3115 = _2902 ? _2934 : _3113;
    assign _26 = _3115;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2935 <= _2934;
        else
            _2935 <= _26;
    end
    assign _3148 = _1415 & _3147;
    assign _3153 = _3148 & _3152;
    assign _3137 = _1287 & _3136;
    assign _3142 = _3137 & _3141;
    assign _3154 = _3142 | _3153;
    assign _3130 = f_act_en & _3129;
    assign _3131 = _3130 & f_tx_empty;
    assign _3155 = _3131 | _3154;
    assign _3160 = _3155 ? _602 : _3158;
    assign _3162 = _42 ? _600 : _3160;
    assign _28 = _3162;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3158 <= _600;
        else
            _3158 <= _28;
    end
    assign _3163 = f_act_en & _3129;
    assign _3179 = _3163 & _3178;
    assign _3184 = _3179 ? _602 : _3182;
    assign _3186 = _42 ? _600 : _3184;
    assign _30 = _3186;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3182 <= _600;
        else
            _3182 <= _30;
    end
    assign _3192 = { _3190,
                     _3191 };
    assign _3267 = _3263 ? _3255 : _3266;
    assign _3269 = _42 ? _881 : _3267;
    assign _35 = _3269;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3266 <= _881;
        else
            _3266 <= _35;
    end
    assign _3262 = ~ _3261;
    assign _3252 = _3195 ? _922 : _883;
    assign _3248 = 3'b011;
    assign _3249 = _3217 ? _3248 : _884;
    assign _3253 = _3212 ? _3252 : _3249;
    assign _3244 = 3'b101;
    assign _3243 = 3'b110;
    assign _3245 = _3229 ? _3244 : _3243;
    assign _3242 = 3'b111;
    assign _3246 = _3231 ? _3245 : _3242;
    assign _3254 = _3225 ? _3253 : _3246;
    assign _3230 = _192 & _427;
    assign _3226 = _496 | _67;
    assign _3227 = _3226 | _40;
    assign _3228 = _3227 | _286;
    assign _3229 = f_sweeping & _3228;
    assign _3231 = _3229 | _3230;
    assign _3239 = _3231 | _3238;
    assign _3219 = _154 & _152;
    assign _3220 = ~ _3219;
    assign _3218 = f_image_valid & _550;
    assign _3221 = _3218 & _3220;
    assign _3222 = ~ _3221;
    assign _3223 = _530 & _3222;
    assign _3215 = _38[1:1];
    assign _3216 = _3215 & _3190;
    assign _38 = host_lane_we;
    assign _3213 = _38[0:0];
    assign _3214 = _3213 & _3191;
    assign _3217 = _3214 | _3216;
    assign _3224 = _3217 | _3223;
    assign _3206 = _67 | _40;
    assign _3210 = _3206 & f_tw_v;
    assign _3203 = _2717 | _3202;
    assign _3199 = _67 & _562;
    assign _3204 = _3199 & _3203;
    assign _3197 = ~ _562;
    assign _40 = host_cov_re;
    assign _3196 = _67 | _40;
    assign _3198 = _3196 & _3197;
    assign _3205 = _3198 | _3204;
    assign _3211 = _3205 | _3210;
    assign _3194 = ~ _562;
    assign _3193 = _496 | _493;
    assign _3195 = _3193 & _3194;
    assign _3212 = _3195 | _3211;
    assign _3225 = _3212 | _3224;
    assign _3240 = _3225 | _3239;
    assign _3255 = _3240 ? _3254 : _881;
    assign _3257 = _3255 == _881;
    assign _3258 = ~ _3257;
    assign _3263 = _3258 & _3262;
    assign _3271 = _3263 ? _602 : _3261;
    assign _42 = host_err_clear;
    assign _3273 = _42 ? _600 : _3271;
    assign _43 = _3273;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3261 <= _600;
        else
            _3261 <= _43;
    end
    assign _2727 = ~ _85;
    assign _2726 = _584 & tr_full;
    assign _2728 = _2726 & _2727;
    assign _2723 = _2719 == _2722;
    assign _2724 = ~ _2723;
    assign _2718 = _2714 & _2717;
    assign _2725 = _2718 & _2724;
    assign _3274 = _2725 | _2728;
    assign _3279 = _3274 ? _602 : _3277;
    assign _3281 = _554 ? _600 : _3279;
    assign _45 = _3281;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3277 <= _600;
        else
            _3277 <= _45;
    end
    assign _2699 = _304 & _2698;
    assign _3286 = _2699 ? _602 : _3284;
    assign _3288 = _554 ? _600 : _3286;
    assign _47 = _3288;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3284 <= _600;
        else
            _3284 <= _47;
    end
    assign _3333 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3333;
    assign _49 = f_pkt_drop1;
    assign _3357 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3357;
    assign _50 = f_pkt_drop0;
    assign _3364 = _50 | _49;
    assign _3362 = _428 & _1320;
    assign _2681 = ~ _2680;
    assign _2674 = f_eng_wait & f_eng_push;
    assign _2682 = _2674 & _2681;
    assign _1449 = ~ _1448;
    assign _1445 = _1350 & _1444;
    assign _1450 = _1445 & _1449;
    assign _3359 = _1450 | _2682;
    assign _51 = _3359;
    assign _3360 = f_rx_push & _1318;
    assign _3361 = _3360 | _51;
    assign _3363 = _3361 | _3362;
    assign _3365 = _3363 | _3364;
    assign _3370 = _3365 ? _602 : _3368;
    assign _3372 = _554 ? _600 : _3370;
    assign _52 = _3372;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3368 <= _600;
        else
            _3368 <= _52;
    end
    assign _3377 = _1618[61:61];
    assign _3376 = _1611[61:61];
    assign _3378 = _1508 ? _3377 : _3376;
    assign _3379 = f_entry_now & _3378;
    assign _3384 = _3379 ? _602 : _3382;
    assign _56 = host_irq_ack;
    assign _3386 = _56 ? _600 : _3384;
    assign _3388 = _554 ? _600 : _3386;
    assign _57 = _3388;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3382 <= _600;
        else
            _3382 <= _57;
    end
    assign _3394 = f_policy == _2861;
    assign _3396 = _3394 ? _602 : _3375;
    assign _3392 = f_policy == _2940;
    assign _3398 = _3392 ? _602 : _3396;
    assign _3399 = f_viol_now ? _3398 : _3375;
    assign _3400 = _2635 ? _3375 : _3399;
    assign _3390 = _560 == _3510;
    assign _3401 = _3390 ? _3400 : _3375;
    assign _3403 = _554 ? _600 : _3401;
    assign _58 = _3403;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3375 <= _600;
        else
            _3375 <= _58;
    end
    assign _3418 = ~ _3417;
    assign _60 = host_tx_wm;
    assign _3411 = { gnd,
                     _60 };
    assign _3412 = _3411 < _429;
    assign _3413 = ~ _3412;
    assign _62 = host_tx_wm_en;
    assign _3414 = _62 & _3413;
    assign _3406 = 5'b00001;
    assign _3404 = 5'b00000;
    assign _64 = host_rx_wm;
    assign _3405 = _64 == _3404;
    assign _3407 = _3405 ? _3406 : _64;
    assign _3408 = { gnd,
                     _3407 };
    assign _3409 = f_rx_rc < _3408;
    assign _3410 = ~ _3409;
    assign _3415 = _3410 | _3414;
    assign _3419 = _3415 | _3418;
    assign _3420 = _3419 | _3375;
    assign _3421 = _3420 | _3382;
    assign _3562 = ~ f_tw_v;
    assign _3560 = ~ f_host_cov_we;
    assign _3559 = ~ _3202;
    assign _3561 = _3559 & _3560;
    assign _3563 = _3561 & _3562;
    assign _3551 = ~ f_sweeping;
    assign _3549 = ~ f_tw_v;
    assign _3547 = ~ _2717;
    assign _3545 = ~ _3202;
    assign _67 = host_cov_we;
    assign _3544 = _67 & _562;
    assign _3546 = _3544 & _3545;
    assign _3548 = _3546 & _3547;
    assign _3550 = _3548 & _3549;
    assign f_host_cov_we = _3550 & _3551;
    assign _3553 = _3202 | f_host_cov_we;
    assign _3554 = _3553 | f_tw_v;
    assign _3423 = 24'b000000000000000000000000;
    assign _3426 = f_tr_first ? _3423 : f_tr_gap;
    assign _3427 = _598 ? _3426 : _3424;
    assign _68 = _3427;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3424 <= _3423;
        else
            _3424 <= _68;
    end
    assign _3542 = { _3424,
                     _578 };
    assign _3536 = _94[11:0];
    assign _3533 = _3526 < _3523;
    assign _3534 = _3508 & _3533;
    assign _3535 = _3534 ? _3523 : _3526;
    assign _3537 = _3535 < _3536;
    assign _3538 = _3537 ? _3536 : _3535;
    assign _3539 = _3519 ? _3535 : _3538;
    assign _3460 = 12'b111111111111;
    assign _3457 = _3455[11:0];
    assign _3454 = 13'b0000000000000;
    assign _3451 = 10'b0000000000;
    assign _3452 = { _3451,
                     _3448 };
    assign _3453 = _3444 - _3452;
    always @* begin
        case (f_winner)
        0:
            _3428 = f_adjage0;
        1:
            _3428 = f_adjage1;
        2:
            _3428 = f_adjage2;
        default:
            _3428 = f_adjage3;
        endcase
    end
    assign _69 = _3428;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3448 <= _881;
        else
            _3448 <= _69;
    end
    assign _3449 = { _3451,
                     _3448 };
    assign _3434 = 13'b1111111111111;
    assign _3433 = _3431[12:0];
    assign _3429 = 16'b0001111111111111;
    assign _3432 = _3429 < _3431;
    assign _3435 = _3432 ? _3434 : _3433;
    assign _70 = _3435;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3444 <= _3454;
        else
            _3444 <= _70;
    end
    assign _3450 = _3444 < _3449;
    assign _3455 = _3450 ? _3454 : _3453;
    assign _3441 = 13'b0111111111111;
    assign _3456 = _3441 < _3455;
    assign _3459 = _3456 ? _3460 : _3457;
    assign _3436 = 16'b1111111111111111;
    assign _3437 = _3431 == _3436;
    assign _71 = _3437;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3440 <= _600;
        else
            _3440 <= _71;
    end
    assign _3461 = _3440 ? _3460 : _3459;
    assign _72 = _3461;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3526 <= _2950;
        else
            _3526 <= _72;
    end
    assign _3464 = _3431[11:0];
    always @* begin
        case (f_winner)
        0:
            _3430 = _1564;
        1:
            _3430 = _2149;
        2:
            _3430 = _2316;
        default:
            _3430 = _2483;
        endcase
    end
    always @* begin
        case (_3430)
        0:
            _3431 = f_clk0;
        1:
            _3431 = _1570;
        2:
            _3431 = _1573;
        default:
            _3431 = _1573;
        endcase
    end
    assign _3462 = 16'b0000111111111111;
    assign _3463 = _3462 < _3431;
    assign _3466 = _3463 ? _3460 : _3464;
    assign _73 = _3466;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3523 <= _2950;
        else
            _3523 <= _73;
    end
    assign _3527 = _3523 < _3526;
    assign _3528 = _3508 & _3527;
    assign _3529 = _3528 ? _3523 : _3526;
    assign _3520 = _94[23:12];
    assign _3530 = _3520 < _3529;
    assign _3531 = _3530 ? _3520 : _3529;
    assign _3519 = _3503 == _627;
    assign _3532 = _3519 ? _3529 : _3531;
    assign _3515 = _3513[7:0];
    assign _3510 = 2'b10;
    assign _3468 = _2719 == _2722;
    assign _3467 = _2714 & _2717;
    assign _3469 = _3467 & _3468;
    assign _74 = _3469;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3508 <= _600;
        else
            _3508 <= _74;
    end
    assign _3511 = _3508 ? _3510 : _2889;
    assign _3505 = 7'b0000000;
    assign _3512 = { _3505,
                     _3511 };
    assign _3503 = _94[31:24];
    assign _3504 = { gnd,
                     _3503 };
    assign _3513 = _3504 + _3512;
    assign _3514 = _3513[8:8];
    assign _3517 = _3514 ? _1339 : _3515;
    assign _3540 = { _3517,
                     _3532,
                     _3539 };
    assign _76 = host_cov_wdata;
    assign _3541 = _3202 ? _3540 : _76;
    assign _3543 = f_tw_v ? _3542 : _3541;
    always @(posedge _515) begin
        if (_3554)
            _3555[_3502] <= _3543;
    end
    assign _77 = _609;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3501 <= _627;
        else
            _3501 <= _77;
    end
    assign _78 = _2722;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3497 <= _627;
        else
            _3497 <= _78;
    end
    assign _2719 = { _1506,
                     f_winner };
    assign _79 = _2719;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2722 <= _627;
        else
            _2722 <= _79;
    end
    assign _81 = host_cov_addr;
    assign _3494 = _2717 ? _2722 : _81;
    assign _3470 = ~ _2717;
    assign _2713 = ~ f_tr_on;
    assign _2712 = _2635 & _152;
    assign _2714 = _2712 & _2713;
    assign _3471 = _2714 & _3470;
    assign _82 = _3471;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2717 <= _600;
        else
            _2717 <= _82;
    end
    assign _83 = _2717;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3202 <= _600;
        else
            _3202 <= _83;
    end
    assign _3498 = _3202 ? _3497 : _3494;
    assign _85 = host_trace_wrap;
    assign _3473 = _609 + _1343;
    assign _3474 = _598 ? _3473 : _609;
    assign _3476 = _554 ? _627 : _3474;
    assign _86 = _3476;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _609 <= _627;
        else
            _609 <= _86;
    end
    assign _3478 = _609 == _1339;
    assign _3480 = _3478 ? _602 : tr_full;
    assign _3481 = _598 ? _3480 : tr_full;
    assign _3483 = _554 ? _600 : _3481;
    assign _87 = _3483;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            tr_full <= _600;
        else
            tr_full <= _87;
    end
    assign _596 = ~ tr_full;
    assign _597 = _596 | _85;
    assign _589 = 24'b111111111111111111111111;
    assign _3486 = 24'b000000000000000000000001;
    assign _3485 = f_tr_gap + _3486;
    assign _3487 = _592 ? _3486 : _3485;
    assign _3488 = _564 ? _3487 : f_tr_gap;
    assign _88 = _3488;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tr_gap <= _3423;
        else
            f_tr_gap <= _88;
    end
    assign _590 = f_tr_gap == _589;
    assign _90 = host_trace_mask;
    assign _580 = f_chg_now & _90;
    assign _582 = _580 == _627;
    assign _583 = ~ _582;
    assign _568 = ~ f_tr_first;
    assign _569 = _564 & _568;
    assign _584 = _569 & _583;
    assign _3490 = _564 ? _600 : f_tr_first;
    assign _3492 = _554 ? _602 : _3490;
    assign _91 = _3492;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tr_first <= _600;
        else
            f_tr_first <= _91;
    end
    assign _585 = f_tr_first | _584;
    assign _591 = _585 | _590;
    assign _563 = ~ _562;
    assign _3493 = _554 ? _154 : f_tr_on;
    assign _92 = _3493;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tr_on <= _600;
        else
            f_tr_on <= _92;
    end
    assign _564 = f_tr_on & _563;
    assign _592 = _564 & _591;
    assign _598 = _592 & _597;
    assign _93 = _598;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tw_v <= _600;
        else
            f_tw_v <= _93;
    end
    assign _3502 = f_tw_v ? _3501 : _3498;
    assign _3556 = _3555[_3502];
    always @(posedge _515) begin
        if (_3563)
            _3564 <= _3556;
    end
    assign _94 = _3564;
    assign _3565 = ~ f_sweeping;
    assign _3566 = _562 & _3565;
    assign _3568 = _3566 ? _94 : _2934;
    assign _4113 = _3573 == _3242;
    assign _4114 = _3570 & _4113;
    assign _4111 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4115 <= _4111;
        else
            if (_4114)
                _4115 <= _115;
    end
    assign _4107 = _3573 == _3243;
    assign _4108 = _3570 & _4107;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4109 <= _4111;
        else
            if (_4108)
                _4109 <= _115;
    end
    assign _4101 = _3573 == _3244;
    assign _4102 = _3570 & _4101;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4103 <= _4111;
        else
            if (_4102)
                _4103 <= _115;
    end
    assign _4095 = _3573 == _884;
    assign _4096 = _3570 & _4095;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4097 <= _4111;
        else
            if (_4096)
                _4097 <= _115;
    end
    assign _4089 = _3573 == _3248;
    assign _4090 = _3570 & _4089;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4091 <= _4111;
        else
            if (_4090)
                _4091 <= _115;
    end
    assign _4083 = _3573 == _883;
    assign _4084 = _3570 & _4083;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4085 <= _4111;
        else
            if (_4084)
                _4085 <= _115;
    end
    assign _4077 = _3573 == _922;
    assign _4078 = _3570 & _4077;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4079 <= _4111;
        else
            if (_4078)
                _4079 <= _115;
    end
    assign _3575 = _3573 + _922;
    assign _3576 = _3570 ? _3575 : _3573;
    assign _97 = _3576;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3573 <= _881;
        else
            _3573 <= _97;
    end
    assign _4071 = _3573 == _881;
    assign _4072 = _3570 & _4071;
    assign _4044 = _3934 - _4039;
    assign _3584 = 29'b00000000000000000000000000000;
    assign _3586 = 29'b00000000000000000000000000001;
    assign _3587 = ts_hi_m1_n - _3586;
    assign _3580 = ts_reg[2:0];
    assign _3582 = _3580 == _3242;
    assign _3588 = _3582 ? _3587 : ts_hi_m1_n;
    assign _98 = _3588;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            ts_hi_m1_n <= _3584;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4041 = ts_reg[31:3];
    assign _3606 = _3593 + _922;
    assign _3602 = _3593 == _3242;
    assign _3603 = ~ _3602;
    assign _3600 = _2094[0:0];
    assign _3604 = _3600 & _3603;
    assign _3607 = _3604 ? _3606 : _3593;
    assign _3597 = _2094[0:0];
    assign _3598 = ~ _3597;
    assign _3595 = f_changed[0:0];
    assign _3594 = f_chg_now[0:0];
    assign _3596 = _3594 & _3595;
    assign _3599 = _3596 & _3598;
    assign _3609 = _3599 ? _922 : _3607;
    assign _3590 = _560 == _2889;
    assign _3610 = _3590 ? _3609 : _3593;
    assign _99 = _3610;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3593 <= _881;
        else
            _3593 <= _99;
    end
    assign _4032 = _2094[0:0];
    assign _4034 = _4032 ? _3593 : _881;
    assign _3627 = _3614 + _922;
    assign _3623 = _3614 == _3242;
    assign _3624 = ~ _3623;
    assign _3621 = _2094[1:1];
    assign _3625 = _3621 & _3624;
    assign _3628 = _3625 ? _3627 : _3614;
    assign _3618 = _2094[1:1];
    assign _3619 = ~ _3618;
    assign _3616 = f_changed[1:1];
    assign _3615 = f_chg_now[1:1];
    assign _3617 = _3615 & _3616;
    assign _3620 = _3617 & _3619;
    assign _3630 = _3620 ? _922 : _3628;
    assign _3611 = _560 == _2889;
    assign _3631 = _3611 ? _3630 : _3614;
    assign _100 = _3631;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3614 <= _881;
        else
            _3614 <= _100;
    end
    assign _4029 = _2094[1:1];
    assign _4031 = _4029 ? _3614 : _881;
    assign _4035 = _3991 ? _4034 : _4031;
    assign _3648 = _3635 + _922;
    assign _3644 = _3635 == _3242;
    assign _3645 = ~ _3644;
    assign _3642 = _2094[2:2];
    assign _3646 = _3642 & _3645;
    assign _3649 = _3646 ? _3648 : _3635;
    assign _3639 = _2094[2:2];
    assign _3640 = ~ _3639;
    assign _3637 = f_changed[2:2];
    assign _3636 = f_chg_now[2:2];
    assign _3638 = _3636 & _3637;
    assign _3641 = _3638 & _3640;
    assign _3651 = _3641 ? _922 : _3649;
    assign _3632 = _560 == _2889;
    assign _3652 = _3632 ? _3651 : _3635;
    assign _101 = _3652;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3635 <= _881;
        else
            _3635 <= _101;
    end
    assign _4025 = _2094[2:2];
    assign _4027 = _4025 ? _3635 : _881;
    assign _3669 = _3656 + _922;
    assign _3665 = _3656 == _3242;
    assign _3666 = ~ _3665;
    assign _3663 = _2094[3:3];
    assign _3667 = _3663 & _3666;
    assign _3670 = _3667 ? _3669 : _3656;
    assign _3660 = _2094[3:3];
    assign _3661 = ~ _3660;
    assign _3658 = f_changed[3:3];
    assign _3657 = f_chg_now[3:3];
    assign _3659 = _3657 & _3658;
    assign _3662 = _3659 & _3661;
    assign _3672 = _3662 ? _922 : _3670;
    assign _3653 = _560 == _2889;
    assign _3673 = _3653 ? _3672 : _3656;
    assign _102 = _3673;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3656 <= _881;
        else
            _3656 <= _102;
    end
    assign _4022 = _2094[3:3];
    assign _4024 = _4022 ? _3656 : _881;
    assign _4028 = _3994 ? _4027 : _4024;
    assign _4036 = _3993 ? _4035 : _4028;
    assign _3690 = _3677 + _922;
    assign _3686 = _3677 == _3242;
    assign _3687 = ~ _3686;
    assign _3684 = _2094[4:4];
    assign _3688 = _3684 & _3687;
    assign _3691 = _3688 ? _3690 : _3677;
    assign _3681 = _2094[4:4];
    assign _3682 = ~ _3681;
    assign _3679 = f_changed[4:4];
    assign _3678 = f_chg_now[4:4];
    assign _3680 = _3678 & _3679;
    assign _3683 = _3680 & _3682;
    assign _3693 = _3683 ? _922 : _3691;
    assign _3674 = _560 == _2889;
    assign _3694 = _3674 ? _3693 : _3677;
    assign _103 = _3694;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3677 <= _881;
        else
            _3677 <= _103;
    end
    assign _4017 = _2094[4:4];
    assign _4019 = _4017 ? _3677 : _881;
    assign _3711 = _3698 + _922;
    assign _3707 = _3698 == _3242;
    assign _3708 = ~ _3707;
    assign _3705 = _2094[5:5];
    assign _3709 = _3705 & _3708;
    assign _3712 = _3709 ? _3711 : _3698;
    assign _3702 = _2094[5:5];
    assign _3703 = ~ _3702;
    assign _3700 = f_changed[5:5];
    assign _3699 = f_chg_now[5:5];
    assign _3701 = _3699 & _3700;
    assign _3704 = _3701 & _3703;
    assign _3714 = _3704 ? _922 : _3712;
    assign _3695 = _560 == _2889;
    assign _3715 = _3695 ? _3714 : _3698;
    assign _104 = _3715;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3698 <= _881;
        else
            _3698 <= _104;
    end
    assign _4014 = _2094[5:5];
    assign _4016 = _4014 ? _3698 : _881;
    assign _4020 = _3998 ? _4019 : _4016;
    assign _3732 = _3719 + _922;
    assign _3728 = _3719 == _3242;
    assign _3729 = ~ _3728;
    assign _3726 = _2094[6:6];
    assign _3730 = _3726 & _3729;
    assign _3733 = _3730 ? _3732 : _3719;
    assign _3723 = _2094[6:6];
    assign _3724 = ~ _3723;
    assign _3721 = f_changed[6:6];
    assign _3720 = f_chg_now[6:6];
    assign _3722 = _3720 & _3721;
    assign _3725 = _3722 & _3724;
    assign _3735 = _3725 ? _922 : _3733;
    assign _3716 = _560 == _2889;
    assign _3736 = _3716 ? _3735 : _3719;
    assign _105 = _3736;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3719 <= _881;
        else
            _3719 <= _105;
    end
    assign _4010 = _2094[6:6];
    assign _4012 = _4010 ? _3719 : _881;
    assign _3753 = _3740 + _922;
    assign _3749 = _3740 == _3242;
    assign _3750 = ~ _3749;
    assign _3747 = _2094[7:7];
    assign _3751 = _3747 & _3750;
    assign _3754 = _3751 ? _3753 : _3740;
    assign _3744 = _2094[7:7];
    assign _3745 = ~ _3744;
    assign _3742 = f_changed[7:7];
    assign _3741 = f_chg_now[7:7];
    assign _3743 = _3741 & _3742;
    assign _3746 = _3743 & _3745;
    assign _3756 = _3746 ? _922 : _3754;
    assign _3737 = _560 == _2889;
    assign _3757 = _3737 ? _3756 : _3740;
    assign _106 = _3757;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3740 <= _881;
        else
            _3740 <= _106;
    end
    assign _4007 = _2094[7:7];
    assign _4009 = _4007 ? _3740 : _881;
    assign _4013 = _4001 ? _4012 : _4009;
    assign _4021 = _4000 ? _4020 : _4013;
    assign _4037 = _3997 ? _4036 : _4021;
    assign _4002 = _2123[7:7];
    assign _4001 = _2123[6:6];
    assign _4003 = _4001 | _4002;
    assign _3999 = _2123[5:5];
    assign _3998 = _2123[4:4];
    assign _4000 = _3998 | _3999;
    assign _4004 = _4000 | _4003;
    assign _3995 = _2123[3:3];
    assign _3994 = _2123[2:2];
    assign _3996 = _3994 | _3995;
    assign _3992 = _2123[1:1];
    assign _3991 = _2123[0:0];
    assign _3993 = _3991 | _3992;
    assign _3997 = _3993 | _3996;
    assign _4005 = _3997 | _4004;
    assign _4038 = _4005 ? _4037 : _881;
    assign _3775 = _3762 + _922;
    assign _3771 = _3762 == _3242;
    assign _3772 = ~ _3771;
    assign _3769 = f_changed[0:0];
    assign _3773 = _3769 & _3772;
    assign _3776 = _3773 ? _3775 : _3762;
    assign _3766 = f_changed[0:0];
    assign _3767 = ~ _3766;
    assign _3765 = f_chg_now[0:0];
    assign _3768 = _3765 & _3767;
    assign _3778 = _3768 ? _922 : _3776;
    assign _3759 = _560 == _3510;
    assign _3764 = _3759 ? _881 : _3762;
    assign _3758 = _560 == _2889;
    assign _3779 = _3758 ? _3778 : _3764;
    assign _107 = _3779;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3762 <= _881;
        else
            _3762 <= _107;
    end
    assign _3980 = f_watch[0:0];
    assign _3979 = f_changed[0:0];
    assign _3981 = _3979 & _3980;
    assign _3983 = _3981 ? _3762 : _881;
    assign _3797 = _3784 + _922;
    assign _3793 = _3784 == _3242;
    assign _3794 = ~ _3793;
    assign _3791 = f_changed[1:1];
    assign _3795 = _3791 & _3794;
    assign _3798 = _3795 ? _3797 : _3784;
    assign _3788 = f_changed[1:1];
    assign _3789 = ~ _3788;
    assign _3787 = f_chg_now[1:1];
    assign _3790 = _3787 & _3789;
    assign _3800 = _3790 ? _922 : _3798;
    assign _3781 = _560 == _3510;
    assign _3786 = _3781 ? _881 : _3784;
    assign _3780 = _560 == _2889;
    assign _3801 = _3780 ? _3800 : _3786;
    assign _108 = _3801;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3784 <= _881;
        else
            _3784 <= _108;
    end
    assign _3975 = f_watch[1:1];
    assign _3974 = f_changed[1:1];
    assign _3976 = _3974 & _3975;
    assign _3978 = _3976 ? _3784 : _881;
    assign _3984 = _3978 < _3983;
    assign _3985 = _3984 ? _3983 : _3978;
    assign _3819 = _3806 + _922;
    assign _3815 = _3806 == _3242;
    assign _3816 = ~ _3815;
    assign _3813 = f_changed[2:2];
    assign _3817 = _3813 & _3816;
    assign _3820 = _3817 ? _3819 : _3806;
    assign _3810 = f_changed[2:2];
    assign _3811 = ~ _3810;
    assign _3809 = f_chg_now[2:2];
    assign _3812 = _3809 & _3811;
    assign _3822 = _3812 ? _922 : _3820;
    assign _3803 = _560 == _3510;
    assign _3808 = _3803 ? _881 : _3806;
    assign _3802 = _560 == _2889;
    assign _3823 = _3802 ? _3822 : _3808;
    assign _109 = _3823;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3806 <= _881;
        else
            _3806 <= _109;
    end
    assign _3968 = f_watch[2:2];
    assign _3967 = f_changed[2:2];
    assign _3969 = _3967 & _3968;
    assign _3971 = _3969 ? _3806 : _881;
    assign _3841 = _3828 + _922;
    assign _3837 = _3828 == _3242;
    assign _3838 = ~ _3837;
    assign _3835 = f_changed[3:3];
    assign _3839 = _3835 & _3838;
    assign _3842 = _3839 ? _3841 : _3828;
    assign _3832 = f_changed[3:3];
    assign _3833 = ~ _3832;
    assign _3831 = f_chg_now[3:3];
    assign _3834 = _3831 & _3833;
    assign _3844 = _3834 ? _922 : _3842;
    assign _3825 = _560 == _3510;
    assign _3830 = _3825 ? _881 : _3828;
    assign _3824 = _560 == _2889;
    assign _3845 = _3824 ? _3844 : _3830;
    assign _110 = _3845;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3828 <= _881;
        else
            _3828 <= _110;
    end
    assign _3963 = f_watch[3:3];
    assign _3962 = f_changed[3:3];
    assign _3964 = _3962 & _3963;
    assign _3966 = _3964 ? _3828 : _881;
    assign _3972 = _3966 < _3971;
    assign _3973 = _3972 ? _3971 : _3966;
    assign _3986 = _3973 < _3985;
    assign _3987 = _3986 ? _3985 : _3973;
    assign _3863 = _3850 + _922;
    assign _3859 = _3850 == _3242;
    assign _3860 = ~ _3859;
    assign _3857 = f_changed[4:4];
    assign _3861 = _3857 & _3860;
    assign _3864 = _3861 ? _3863 : _3850;
    assign _3854 = f_changed[4:4];
    assign _3855 = ~ _3854;
    assign _3853 = f_chg_now[4:4];
    assign _3856 = _3853 & _3855;
    assign _3866 = _3856 ? _922 : _3864;
    assign _3847 = _560 == _3510;
    assign _3852 = _3847 ? _881 : _3850;
    assign _3846 = _560 == _2889;
    assign _3867 = _3846 ? _3866 : _3852;
    assign _111 = _3867;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3850 <= _881;
        else
            _3850 <= _111;
    end
    assign _3954 = f_watch[4:4];
    assign _3953 = f_changed[4:4];
    assign _3955 = _3953 & _3954;
    assign _3957 = _3955 ? _3850 : _881;
    assign _3885 = _3872 + _922;
    assign _3881 = _3872 == _3242;
    assign _3882 = ~ _3881;
    assign _3879 = f_changed[5:5];
    assign _3883 = _3879 & _3882;
    assign _3886 = _3883 ? _3885 : _3872;
    assign _3876 = f_changed[5:5];
    assign _3877 = ~ _3876;
    assign _3875 = f_chg_now[5:5];
    assign _3878 = _3875 & _3877;
    assign _3888 = _3878 ? _922 : _3886;
    assign _3869 = _560 == _3510;
    assign _3874 = _3869 ? _881 : _3872;
    assign _3868 = _560 == _2889;
    assign _3889 = _3868 ? _3888 : _3874;
    assign _112 = _3889;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3872 <= _881;
        else
            _3872 <= _112;
    end
    assign _3949 = f_watch[5:5];
    assign _3948 = f_changed[5:5];
    assign _3950 = _3948 & _3949;
    assign _3952 = _3950 ? _3872 : _881;
    assign _3958 = _3952 < _3957;
    assign _3959 = _3958 ? _3957 : _3952;
    assign _3907 = _3894 + _922;
    assign _3903 = _3894 == _3242;
    assign _3904 = ~ _3903;
    assign _3901 = f_changed[6:6];
    assign _3905 = _3901 & _3904;
    assign _3908 = _3905 ? _3907 : _3894;
    assign _3898 = f_changed[6:6];
    assign _3899 = ~ _3898;
    assign _3897 = f_chg_now[6:6];
    assign _3900 = _3897 & _3899;
    assign _3910 = _3900 ? _922 : _3908;
    assign _3891 = _560 == _3510;
    assign _3896 = _3891 ? _881 : _3894;
    assign _3890 = _560 == _2889;
    assign _3911 = _3890 ? _3910 : _3896;
    assign _113 = _3911;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3894 <= _881;
        else
            _3894 <= _113;
    end
    assign _3942 = f_watch[6:6];
    assign _3941 = f_changed[6:6];
    assign _3943 = _3941 & _3942;
    assign _3945 = _3943 ? _3894 : _881;
    assign _3929 = _3916 + _922;
    assign _3925 = _3916 == _3242;
    assign _3926 = ~ _3925;
    assign _3923 = f_changed[7:7];
    assign _3927 = _3923 & _3926;
    assign _3930 = _3927 ? _3929 : _3916;
    assign _3920 = f_changed[7:7];
    assign _3921 = ~ _3920;
    assign _3919 = f_chg_now[7:7];
    assign _3922 = _3919 & _3921;
    assign _3932 = _3922 ? _922 : _3930;
    assign _3913 = _560 == _3510;
    assign _3918 = _3913 ? _881 : _3916;
    assign _3912 = _560 == _2889;
    assign _3933 = _3912 ? _3932 : _3918;
    assign _114 = _3933;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3916 <= _881;
        else
            _3916 <= _114;
    end
    assign _3937 = f_watch[7:7];
    assign _3936 = f_changed[7:7];
    assign _3938 = _3936 & _3937;
    assign _3940 = _3938 ? _3916 : _881;
    assign _3946 = _3940 < _3945;
    assign _3947 = _3946 ? _3945 : _3940;
    assign _3960 = _3947 < _3959;
    assign _3961 = _3960 ? _3959 : _3947;
    assign _3988 = _3961 < _3987;
    assign _3989 = _3988 ? _3987 : _3961;
    assign _3990 = f_unexp_now ? _3989 : _881;
    assign _4039 = f_amb_now ? _4038 : _3990;
    assign _3934 = ts_reg[2:0];
    assign _4040 = _3934 < _4039;
    assign _4043 = _4040 ? ts_hi_m1 : _4041;
    assign _4045 = { _4043,
                     _4044 };
    assign _4046 = { _4045,
                     _1506,
                     _2938,
                     f_pins_s };
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4049 <= _4111;
        else
            _4049 <= _4046;
    end
    assign _115 = _4049;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4073 <= _4111;
        else
            if (_4072)
                _4073 <= _115;
    end
    assign _4066 = _4064 + _922;
    assign _4055 = 4'b0001;
    assign _4056 = _116 + _4055;
    assign _4054 = _116 - _4055;
    assign _4057 = _3570 ? _4056 : _4054;
    assign _2697 = 4'b1000;
    assign _2698 = _116 == _2697;
    assign _3569 = ~ _2698;
    assign _3570 = _304 & _3569;
    assign _4052 = _3570 ^ _4051;
    assign _4058 = _4052 ? _4057 : _116;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4061 <= _2852;
        else
            _4061 <= _4058;
    end
    assign _116 = _4061;
    assign _3417 = _116 == _2852;
    assign _4050 = ~ _3417;
    assign _118 = host_vlog_pop;
    assign _4051 = _118 & _4050;
    assign _4067 = _4051 ? _4066 : _4064;
    assign _119 = _4067;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4064 <= _881;
        else
            _4064 <= _119;
    end
    always @* begin
        case (_4064)
        0:
            _4116 = _4073;
        1:
            _4116 = _4079;
        2:
            _4116 = _4085;
        3:
            _4116 = _4091;
        4:
            _4116 = _4097;
        5:
            _4116 = _4103;
        6:
            _4116 = _4109;
        default:
            _4116 = _4115;
        endcase
    end
    assign _4328 = 5'b11111;
    assign _4329 = _122 == _4328;
    assign _4330 = _4122 & _4329;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4331 <= _627;
        else
            if (_4330)
                _4331 <= _307;
    end
    assign _4322 = 5'b11110;
    assign _4323 = _122 == _4322;
    assign _4324 = _4122 & _4323;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4325 <= _627;
        else
            if (_4324)
                _4325 <= _307;
    end
    assign _4316 = 5'b11101;
    assign _4317 = _122 == _4316;
    assign _4318 = _4122 & _4317;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4319 <= _627;
        else
            if (_4318)
                _4319 <= _307;
    end
    assign _4310 = 5'b11100;
    assign _4311 = _122 == _4310;
    assign _4312 = _4122 & _4311;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4313 <= _627;
        else
            if (_4312)
                _4313 <= _307;
    end
    assign _4304 = 5'b11011;
    assign _4305 = _122 == _4304;
    assign _4306 = _4122 & _4305;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4307 <= _627;
        else
            if (_4306)
                _4307 <= _307;
    end
    assign _4298 = 5'b11010;
    assign _4299 = _122 == _4298;
    assign _4300 = _4122 & _4299;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4301 <= _627;
        else
            if (_4300)
                _4301 <= _307;
    end
    assign _4292 = 5'b11001;
    assign _4293 = _122 == _4292;
    assign _4294 = _4122 & _4293;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4295 <= _627;
        else
            if (_4294)
                _4295 <= _307;
    end
    assign _4286 = 5'b11000;
    assign _4287 = _122 == _4286;
    assign _4288 = _4122 & _4287;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4289 <= _627;
        else
            if (_4288)
                _4289 <= _307;
    end
    assign _4280 = 5'b10111;
    assign _4281 = _122 == _4280;
    assign _4282 = _4122 & _4281;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4283 <= _627;
        else
            if (_4282)
                _4283 <= _307;
    end
    assign _4274 = 5'b10110;
    assign _4275 = _122 == _4274;
    assign _4276 = _4122 & _4275;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4277 <= _627;
        else
            if (_4276)
                _4277 <= _307;
    end
    assign _4268 = 5'b10101;
    assign _4269 = _122 == _4268;
    assign _4270 = _4122 & _4269;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4271 <= _627;
        else
            if (_4270)
                _4271 <= _307;
    end
    assign _4262 = 5'b10100;
    assign _4263 = _122 == _4262;
    assign _4264 = _4122 & _4263;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4265 <= _627;
        else
            if (_4264)
                _4265 <= _307;
    end
    assign _4256 = 5'b10011;
    assign _4257 = _122 == _4256;
    assign _4258 = _4122 & _4257;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4259 <= _627;
        else
            if (_4258)
                _4259 <= _307;
    end
    assign _4250 = 5'b10010;
    assign _4251 = _122 == _4250;
    assign _4252 = _4122 & _4251;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4253 <= _627;
        else
            if (_4252)
                _4253 <= _307;
    end
    assign _4244 = 5'b10001;
    assign _4245 = _122 == _4244;
    assign _4246 = _4122 & _4245;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4247 <= _627;
        else
            if (_4246)
                _4247 <= _307;
    end
    assign _4238 = 5'b10000;
    assign _4239 = _122 == _4238;
    assign _4240 = _4122 & _4239;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4241 <= _627;
        else
            if (_4240)
                _4241 <= _307;
    end
    assign _4232 = 5'b01111;
    assign _4233 = _122 == _4232;
    assign _4234 = _4122 & _4233;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4235 <= _627;
        else
            if (_4234)
                _4235 <= _307;
    end
    assign _4226 = 5'b01110;
    assign _4227 = _122 == _4226;
    assign _4228 = _4122 & _4227;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4229 <= _627;
        else
            if (_4228)
                _4229 <= _307;
    end
    assign _4220 = 5'b01101;
    assign _4221 = _122 == _4220;
    assign _4222 = _4122 & _4221;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4223 <= _627;
        else
            if (_4222)
                _4223 <= _307;
    end
    assign _4214 = 5'b01100;
    assign _4215 = _122 == _4214;
    assign _4216 = _4122 & _4215;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4217 <= _627;
        else
            if (_4216)
                _4217 <= _307;
    end
    assign _4208 = 5'b01011;
    assign _4209 = _122 == _4208;
    assign _4210 = _4122 & _4209;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4211 <= _627;
        else
            if (_4210)
                _4211 <= _307;
    end
    assign _4202 = 5'b01010;
    assign _4203 = _122 == _4202;
    assign _4204 = _4122 & _4203;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4205 <= _627;
        else
            if (_4204)
                _4205 <= _307;
    end
    assign _4196 = 5'b01001;
    assign _4197 = _122 == _4196;
    assign _4198 = _4122 & _4197;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4199 <= _627;
        else
            if (_4198)
                _4199 <= _307;
    end
    assign _4190 = 5'b01000;
    assign _4191 = _122 == _4190;
    assign _4192 = _4122 & _4191;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4193 <= _627;
        else
            if (_4192)
                _4193 <= _307;
    end
    assign _4184 = 5'b00111;
    assign _4185 = _122 == _4184;
    assign _4186 = _4122 & _4185;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4187 <= _627;
        else
            if (_4186)
                _4187 <= _307;
    end
    assign _4178 = 5'b00110;
    assign _4179 = _122 == _4178;
    assign _4180 = _4122 & _4179;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4181 <= _627;
        else
            if (_4180)
                _4181 <= _307;
    end
    assign _4172 = 5'b00101;
    assign _4173 = _122 == _4172;
    assign _4174 = _4122 & _4173;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4175 <= _627;
        else
            if (_4174)
                _4175 <= _307;
    end
    assign _4166 = 5'b00100;
    assign _4167 = _122 == _4166;
    assign _4168 = _4122 & _4167;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4169 <= _627;
        else
            if (_4168)
                _4169 <= _307;
    end
    assign _4160 = 5'b00011;
    assign _4161 = _122 == _4160;
    assign _4162 = _4122 & _4161;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4163 <= _627;
        else
            if (_4162)
                _4163 <= _307;
    end
    assign _4154 = 5'b00010;
    assign _4155 = _122 == _4154;
    assign _4156 = _4122 & _4155;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4157 <= _627;
        else
            if (_4156)
                _4157 <= _307;
    end
    assign _4149 = _122 == _3406;
    assign _4150 = _4122 & _4149;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4151 <= _627;
        else
            if (_4150)
                _4151 <= _307;
    end
    assign _4129 = f_rx_rc[4:0];
    assign _4130 = _4128 + _4129;
    assign _4124 = _122 + _3406;
    assign _4125 = _4122 ? _4124 : _122;
    assign _4131 = _305 ? _4130 : _4125;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4134 <= _3404;
        else
            _4134 <= _4131;
    end
    assign _122 = _4134;
    assign _4143 = _122 == _3404;
    assign _4144 = _4122 & _4143;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4145 <= _627;
        else
            if (_4144)
                _4145 <= _307;
    end
    assign _4138 = _4128 + _3406;
    assign _4139 = _4136 ? _4138 : _4128;
    assign _123 = _4139;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4128 <= _3404;
        else
            _4128 <= _123;
    end
    always @* begin
        case (_4128)
        0:
            _4332 = _4145;
        1:
            _4332 = _4151;
        2:
            _4332 = _4157;
        3:
            _4332 = _4163;
        4:
            _4332 = _4169;
        5:
            _4332 = _4175;
        6:
            _4332 = _4181;
        7:
            _4332 = _4187;
        8:
            _4332 = _4193;
        9:
            _4332 = _4199;
        10:
            _4332 = _4205;
        11:
            _4332 = _4211;
        12:
            _4332 = _4217;
        13:
            _4332 = _4223;
        14:
            _4332 = _4229;
        15:
            _4332 = _4235;
        16:
            _4332 = _4241;
        17:
            _4332 = _4247;
        18:
            _4332 = _4253;
        19:
            _4332 = _4259;
        20:
            _4332 = _4265;
        21:
            _4332 = _4271;
        22:
            _4332 = _4277;
        23:
            _4332 = _4283;
        24:
            _4332 = _4289;
        25:
            _4332 = _4295;
        26:
            _4332 = _4301;
        27:
            _4332 = _4307;
        28:
            _4332 = _4313;
        29:
            _4332 = _4319;
        30:
            _4332 = _4325;
        default:
            _4332 = _4331;
        endcase
    end
    assign _4333 = 32'b00000000000000000000000000000001;
    assign _4334 = ts_reg + _4333;
    assign _127 = _4334;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            ts_reg <= _2934;
        else
            ts_reg <= _127;
    end
    assign _2940 = 2'b00;
    assign _2936 = { _2919,
                     f_unexp_now };
    assign _2938 = f_amb_now ? _2940 : _2936;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2941 <= _2940;
        else
            _2941 <= _2938;
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2931 <= _600;
        else
            _2931 <= f_viol_now;
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2944 <= _2940;
        else
            _2944 <= f_winner;
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2905 <= _600;
        else
            _2905 <= _2635;
    end
    assign _4335 = _1611[60:60];
    assign _4336 = f_in_eval & _4335;
    assign _4337 = ~ _562;
    assign _4409 = _140 & _2850;
    assign _4410 = ~ _4409;
    assign _4359 = _1618[23:16];
    assign _4358 = _1611[23:16];
    assign _4360 = _1508 ? _4359 : _4358;
    assign _4356 = _2117[86:79];
    assign _4355 = _2111[86:79];
    assign _4354 = _2105[86:79];
    assign _4353 = _1537[86:79];
    always @* begin
        case (f_winner)
        0:
            _4357 = _4353;
        1:
            _4357 = _4354;
        2:
            _4357 = _4355;
        default:
            _4357 = _4356;
        endcase
    end
    assign _4361 = f_entry_now ? _4360 : _4357;
    assign _4362 = _4361 & f_a_mask;
    assign _4351 = ~ f_a_mask;
    assign _4352 = f_poe & _4351;
    assign _4363 = _4352 | _4362;
    assign _4403 = _4363 | _4402;
    assign _4404 = _4341 ? _4403 : f_poe;
    assign _4406 = _523 ? _627 : _4404;
    assign _4408 = _554 ? _627 : _4406;
    assign _137 = _4408;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_poe <= _627;
        else
            f_poe <= _137;
    end
    assign _4411 = f_poe & _4410;
    assign _140 = host_open_drain;
    assign _7233 = ~ _140;
    always @* begin
        case (_2839)
        0:
            _2848 = f_lane0_ck;
        1:
            _2848 = f_lane1_ck;
        default:
            _2848 = _2840;
        endcase
    end
    assign _2846 = f_lane1_out & _2840;
    assign _2845 = ~ f_lane1_out;
    assign _2843 = ~ f_lane0_out;
    assign _2844 = _2843 & _2840;
    assign _2842 = f_lane0_out & _2840;
    assign _2841 = ~ f_lane0_out;
    assign _2840 = f_pout[0:0];
    assign _2839 = _533[2:0];
    always @* begin
        case (_2839)
        0:
            _2847 = _2840;
        1:
            _2847 = f_lane0_out;
        2:
            _2847 = _2841;
        3:
            _2847 = _2842;
        4:
            _2847 = _2844;
        5:
            _2847 = f_lane1_out;
        6:
            _2847 = _2845;
        default:
            _2847 = _2846;
        endcase
    end
    assign _2838 = _535[0:0];
    assign _2849 = _2838 ? _2848 : _2847;
    always @* begin
        case (_2827)
        0:
            _2836 = f_lane0_ck;
        1:
            _2836 = f_lane1_ck;
        default:
            _2836 = _2828;
        endcase
    end
    assign _2834 = f_lane1_out & _2828;
    assign _2833 = ~ f_lane1_out;
    assign _2831 = ~ f_lane0_out;
    assign _2832 = _2831 & _2828;
    assign _2830 = f_lane0_out & _2828;
    assign _2829 = ~ f_lane0_out;
    assign _2828 = f_pout[1:1];
    assign _2827 = _533[5:3];
    always @* begin
        case (_2827)
        0:
            _2835 = _2828;
        1:
            _2835 = f_lane0_out;
        2:
            _2835 = _2829;
        3:
            _2835 = _2830;
        4:
            _2835 = _2832;
        5:
            _2835 = f_lane1_out;
        6:
            _2835 = _2833;
        default:
            _2835 = _2834;
        endcase
    end
    assign _2826 = _535[1:1];
    assign _2837 = _2826 ? _2836 : _2835;
    always @* begin
        case (_2815)
        0:
            _2824 = f_lane0_ck;
        1:
            _2824 = f_lane1_ck;
        default:
            _2824 = _2816;
        endcase
    end
    assign _2822 = f_lane1_out & _2816;
    assign _2821 = ~ f_lane1_out;
    assign _2819 = ~ f_lane0_out;
    assign _2820 = _2819 & _2816;
    assign _2818 = f_lane0_out & _2816;
    assign _2817 = ~ f_lane0_out;
    assign _2816 = f_pout[2:2];
    assign _2815 = _533[8:6];
    always @* begin
        case (_2815)
        0:
            _2823 = _2816;
        1:
            _2823 = f_lane0_out;
        2:
            _2823 = _2817;
        3:
            _2823 = _2818;
        4:
            _2823 = _2820;
        5:
            _2823 = f_lane1_out;
        6:
            _2823 = _2821;
        default:
            _2823 = _2822;
        endcase
    end
    assign _2814 = _535[2:2];
    assign _2825 = _2814 ? _2824 : _2823;
    always @* begin
        case (_2803)
        0:
            _2812 = f_lane0_ck;
        1:
            _2812 = f_lane1_ck;
        default:
            _2812 = _2804;
        endcase
    end
    assign _2810 = f_lane1_out & _2804;
    assign _2809 = ~ f_lane1_out;
    assign _2807 = ~ f_lane0_out;
    assign _2808 = _2807 & _2804;
    assign _2806 = f_lane0_out & _2804;
    assign _2805 = ~ f_lane0_out;
    assign _2804 = f_pout[3:3];
    assign _2803 = _533[11:9];
    always @* begin
        case (_2803)
        0:
            _2811 = _2804;
        1:
            _2811 = f_lane0_out;
        2:
            _2811 = _2805;
        3:
            _2811 = _2806;
        4:
            _2811 = _2808;
        5:
            _2811 = f_lane1_out;
        6:
            _2811 = _2809;
        default:
            _2811 = _2810;
        endcase
    end
    assign _2802 = _535[3:3];
    assign _2813 = _2802 ? _2812 : _2811;
    always @* begin
        case (_2791)
        0:
            _2800 = f_lane0_ck;
        1:
            _2800 = f_lane1_ck;
        default:
            _2800 = _2792;
        endcase
    end
    assign _2798 = f_lane1_out & _2792;
    assign _2797 = ~ f_lane1_out;
    assign _2795 = ~ f_lane0_out;
    assign _2796 = _2795 & _2792;
    assign _2794 = f_lane0_out & _2792;
    assign _2793 = ~ f_lane0_out;
    assign _2792 = f_pout[4:4];
    assign _2791 = _533[14:12];
    always @* begin
        case (_2791)
        0:
            _2799 = _2792;
        1:
            _2799 = f_lane0_out;
        2:
            _2799 = _2793;
        3:
            _2799 = _2794;
        4:
            _2799 = _2796;
        5:
            _2799 = f_lane1_out;
        6:
            _2799 = _2797;
        default:
            _2799 = _2798;
        endcase
    end
    assign _2790 = _535[4:4];
    assign _2801 = _2790 ? _2800 : _2799;
    always @* begin
        case (_2779)
        0:
            _2788 = f_lane0_ck;
        1:
            _2788 = f_lane1_ck;
        default:
            _2788 = _2780;
        endcase
    end
    assign _2786 = f_lane1_out & _2780;
    assign _2785 = ~ f_lane1_out;
    assign _2783 = ~ f_lane0_out;
    assign _2784 = _2783 & _2780;
    assign _2782 = f_lane0_out & _2780;
    assign _2781 = ~ f_lane0_out;
    assign _2780 = f_pout[5:5];
    assign _2779 = _533[17:15];
    always @* begin
        case (_2779)
        0:
            _2787 = _2780;
        1:
            _2787 = f_lane0_out;
        2:
            _2787 = _2781;
        3:
            _2787 = _2782;
        4:
            _2787 = _2784;
        5:
            _2787 = f_lane1_out;
        6:
            _2787 = _2785;
        default:
            _2787 = _2786;
        endcase
    end
    assign _2778 = _535[5:5];
    assign _2789 = _2778 ? _2788 : _2787;
    always @* begin
        case (_2767)
        0:
            _2776 = f_lane0_ck;
        1:
            _2776 = f_lane1_ck;
        default:
            _2776 = _2768;
        endcase
    end
    assign _2774 = f_lane1_out & _2768;
    assign _2773 = ~ f_lane1_out;
    assign _2771 = ~ f_lane0_out;
    assign _2772 = _2771 & _2768;
    assign _2770 = f_lane0_out & _2768;
    assign _2769 = ~ f_lane0_out;
    assign _2768 = f_pout[6:6];
    assign _2767 = _533[20:18];
    always @* begin
        case (_2767)
        0:
            _2775 = _2768;
        1:
            _2775 = f_lane0_out;
        2:
            _2775 = _2769;
        3:
            _2775 = _2770;
        4:
            _2775 = _2772;
        5:
            _2775 = f_lane1_out;
        6:
            _2775 = _2773;
        default:
            _2775 = _2774;
        endcase
    end
    assign _2766 = _535[6:6];
    assign _2777 = _2766 ? _2776 : _2775;
    assign _4430 = _1423 & _142;
    assign _142 = host_lane1_cpha;
    assign _4428 = ~ _142;
    assign _4429 = f_strobe1 ? _4428 : _2762;
    assign _4431 = _4419 ? _4430 : _4429;
    assign _4433 = _4414 ? _600 : _4431;
    assign _143 = _4433;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2762 <= _600;
        else
            _2762 <= _143;
    end
    assign _145 = host_lane1_cpol;
    assign f_lane1_ck = _145 ^ _2762;
    assign _4452 = _1295 & _147;
    assign _147 = host_lane0_cpha;
    assign _4450 = ~ _147;
    assign _4451 = f_strobe0 ? _4450 : _2758;
    assign _4453 = _4441 ? _4452 : _4451;
    assign _4455 = _4436 ? _600 : _4453;
    assign _148 = _4455;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2758 <= _600;
        else
            _2758 <= _148;
    end
    assign _150 = host_lane0_cpol;
    assign f_lane0_ck = _150 ^ _2758;
    always @* begin
        case (_2744)
        0:
            _2764 = f_lane0_ck;
        1:
            _2764 = f_lane1_ck;
        default:
            _2764 = _2748;
        endcase
    end
    assign _2754 = f_lane1_out & _2748;
    assign _2753 = ~ f_lane1_out;
    assign _2751 = ~ f_lane0_out;
    assign _2752 = _2751 & _2748;
    assign _2750 = f_lane0_out & _2748;
    assign _2749 = ~ f_lane0_out;
    assign _7224 = _7223[3:0];
    assign _7226 = { _7224,
                     _2852 };
    assign _7220 = _7219[5:0];
    assign _7222 = { _7220,
                     _2940 };
    assign _7216 = f_tx_sr[6:0];
    assign _7218 = { _7216,
                     _600 };
    assign _7215 = f_w_tx_pin[0:0];
    assign _7219 = _7215 ? _7218 : f_tx_sr;
    assign _7214 = f_w_tx_pin[1:1];
    assign _7223 = _7214 ? _7222 : _7219;
    assign _7213 = f_w_tx_pin[2:2];
    assign _7227 = _7213 ? _7226 : _7223;
    assign _7228 = _7227 & _4402;
    assign _4398 = _4397[3:0];
    assign _4400 = { _4398,
                     _2852 };
    assign _4394 = _4393[5:0];
    assign _4396 = { _4394,
                     _2940 };
    assign _4390 = _4389[6:0];
    assign _4392 = { _4390,
                     _600 };
    assign _4387 = 8'b00001111;
    assign _4386 = 8'b00000011;
    always @* begin
        case (_4384)
        0:
            _4389 = _1343;
        1:
            _4389 = _4386;
        2:
            _4389 = _4387;
        default:
            _4389 = _1339;
        endcase
    end
    assign _4379 = f_w_tx_pin[0:0];
    assign _4393 = _4379 ? _4392 : _4389;
    assign _4378 = f_w_tx_pin[1:1];
    assign _4397 = _4378 ? _4396 : _4393;
    assign _4377 = f_w_tx_pin[2:2];
    assign _4401 = _4377 ? _4400 : _4397;
    assign _4364 = ~ f_entry_now;
    assign f_a_tx_en = _4364 & _4369;
    assign _4402 = f_a_tx_en ? _4401 : _627;
    assign _7211 = ~ _4402;
    assign _7206 = _1618[15:8];
    assign _7205 = _1611[15:8];
    assign _7207 = _1508 ? _7206 : _7205;
    assign _7203 = _2117[78:71];
    assign _7202 = _2111[78:71];
    assign _7201 = _2105[78:71];
    assign _7200 = _1537[78:71];
    always @* begin
        case (f_winner)
        0:
            _7204 = _7200;
        1:
            _7204 = _7201;
        2:
            _7204 = _7202;
        default:
            _7204 = _7203;
        endcase
    end
    assign _7208 = f_entry_now ? _7207 : _7204;
    assign _7209 = _7208 & f_a_mask;
    assign _4348 = _1618[7:0];
    assign _4347 = _1611[7:0];
    assign _4349 = _1508 ? _4348 : _4347;
    assign _4345 = _2117[70:63];
    assign _4344 = _2111[70:63];
    assign _4343 = _2105[70:63];
    assign _4342 = _1537[70:63];
    always @* begin
        case (f_winner)
        0:
            _4346 = _4342;
        1:
            _4346 = _4343;
        2:
            _4346 = _4344;
        default:
            _4346 = _4345;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4349 : _4346;
    assign _7198 = ~ f_a_mask;
    assign _7199 = f_pout & _7198;
    assign _7210 = _7199 | _7209;
    assign _7212 = _7210 & _7211;
    assign _7229 = _7212 | _7228;
    assign _4339 = _2046 == _2940;
    assign f_drive = _4339 | _2048;
    assign _4341 = f_act_en & f_drive;
    assign _7230 = _4341 ? _7229 : f_pout;
    assign _152 = host_cover_en;
    assign _154 = host_trace_en;
    assign _552 = _154 & _152;
    assign _553 = ~ _552;
    assign _548 = { gnd,
                    _508 };
    assign _549 = _548 < _546;
    assign _543 = { gnd,
                    _162 };
    assign _547 = _543 < _546;
    assign _550 = _547 & _549;
    assign _156 = host_crc_expect;
    assign _7191 = 32'b11111111111111111111111111111111;
    assign _4570 = 32'b11101101101110001000001100100000;
    assign _4568 = _4562[31:1];
    assign _4569 = { _600,
                     _4568 };
    assign _4571 = _4569 ^ _4570;
    assign _4565 = _4562[31:1];
    assign _4566 = { _600,
                     _4565 };
    assign _4558 = _4552[31:1];
    assign _4559 = { _600,
                     _4558 };
    assign _4561 = _4559 ^ _4570;
    assign _4555 = _4552[31:1];
    assign _4556 = { _600,
                     _4555 };
    assign _4548 = _4542[31:1];
    assign _4549 = { _600,
                     _4548 };
    assign _4551 = _4549 ^ _4570;
    assign _4545 = _4542[31:1];
    assign _4546 = { _600,
                     _4545 };
    assign _4538 = _4532[31:1];
    assign _4539 = { _600,
                     _4538 };
    assign _4541 = _4539 ^ _4570;
    assign _4535 = _4532[31:1];
    assign _4536 = { _600,
                     _4535 };
    assign _4528 = _4522[31:1];
    assign _4529 = { _600,
                     _4528 };
    assign _4531 = _4529 ^ _4570;
    assign _4525 = _4522[31:1];
    assign _4526 = { _600,
                     _4525 };
    assign _4518 = _4512[31:1];
    assign _4519 = { _600,
                     _4518 };
    assign _4521 = _4519 ^ _4570;
    assign _4515 = _4512[31:1];
    assign _4516 = { _600,
                     _4515 };
    assign _4508 = _4502[31:1];
    assign _4509 = { _600,
                     _4508 };
    assign _4511 = _4509 ^ _4570;
    assign _4505 = _4502[31:1];
    assign _4506 = { _600,
                     _4505 };
    assign _4498 = _4492[31:1];
    assign _4499 = { _600,
                     _4498 };
    assign _4501 = _4499 ^ _4570;
    assign _4495 = _4492[31:1];
    assign _4496 = { _600,
                     _4495 };
    assign _4489 = _274[127:120];
    assign _4488 = _274[119:112];
    assign _4487 = _274[111:104];
    assign _4486 = _274[103:96];
    assign _4485 = _274[95:88];
    assign _4484 = _274[87:80];
    assign _4483 = _274[79:72];
    assign _4482 = _274[71:64];
    assign _4481 = _274[63:56];
    assign _4480 = _274[55:48];
    assign _4479 = _274[47:40];
    assign _4478 = _274[39:32];
    assign _4477 = _274[31:24];
    assign _4476 = _274[23:16];
    assign _4475 = _274[15:8];
    assign _4474 = _274[7:0];
    assign _4471 = f_sw_cnt[3:0];
    assign _4473 = _4471 - _4055;
    always @* begin
        case (_4473)
        0:
            _4490 = _4474;
        1:
            _4490 = _4475;
        2:
            _4490 = _4476;
        3:
            _4490 = _4477;
        4:
            _4490 = _4478;
        5:
            _4490 = _4479;
        6:
            _4490 = _4480;
        7:
            _4490 = _4481;
        8:
            _4490 = _4482;
        9:
            _4490 = _4483;
        10:
            _4490 = _4484;
        11:
            _4490 = _4485;
        12:
            _4490 = _4486;
        13:
            _4490 = _4487;
        14:
            _4490 = _4488;
        default:
            _4490 = _4489;
        endcase
    end
    assign _4491 = { _3423,
                     _4490 };
    assign _4468 = f_sw_cnt == _3454;
    assign _4469 = ~ _4468;
    assign _4573 = _4469 ? _4572 : _4463;
    assign _4463 = _4458 ? _7191 : _4461;
    assign _4574 = f_sweeping ? _4573 : _4463;
    assign _157 = _4574;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4461 <= _7191;
        else
            _4461 <= _157;
    end
    assign _4492 = _4461 ^ _4491;
    assign _4493 = _4492[0:0];
    assign _4502 = _4493 ? _4501 : _4496;
    assign _4503 = _4502[0:0];
    assign _4512 = _4503 ? _4511 : _4506;
    assign _4513 = _4512[0:0];
    assign _4522 = _4513 ? _4521 : _4516;
    assign _4523 = _4522[0:0];
    assign _4532 = _4523 ? _4531 : _4526;
    assign _4533 = _4532[0:0];
    assign _4542 = _4533 ? _4541 : _4536;
    assign _4543 = _4542[0:0];
    assign _4552 = _4543 ? _4551 : _4546;
    assign _4553 = _4552[0:0];
    assign _4562 = _4553 ? _4561 : _4556;
    assign _4563 = _4562[0:0];
    assign _4572 = _4563 ? _4571 : _4566;
    assign _7192 = _4572 ^ _7191;
    assign f_sw_match = _7192 == _156;
    assign _7194 = f_sw_last ? f_sw_match : _7190;
    assign _7196 = _7178 ? _600 : _7194;
    assign _7185 = f_store_we | _159;
    assign _7186 = _7185 | f_spec_we;
    assign _7188 = _7186 ? _600 : f_image_valid;
    assign _7190 = _4458 ? _600 : _7188;
    assign f_sw_last = f_sw_cnt == _3234;
    assign _7181 = f_sw_last ? _600 : _7174;
    assign _159 = host_crc_expect_we;
    assign _7175 = _530 | _496;
    assign _7176 = _7175 | _159;
    assign _7177 = _7176 | f_spec_we;
    assign _7178 = f_sweeping & _7177;
    assign _7183 = _7178 ? _600 : _7181;
    assign _4457 = ~ f_sweeping;
    assign _7167 = f_entry_now ? _3510 : _560;
    assign _7163 = _7092 ? _2889 : _560;
    assign _7154 = f_policy == _2861;
    assign _7156 = _7154 ? _2940 : _560;
    assign _7153 = f_policy == _3510;
    assign _7158 = _7153 ? _2889 : _7156;
    assign _7152 = f_policy == _2940;
    assign _7160 = _7152 ? _2940 : _7158;
    assign _7161 = f_viol_now ? _7160 : _560;
    assign _2630 = f_chgmask3 & f_multi_eff;
    assign _2632 = _2630 == _627;
    assign _2623 = _2575 == _3436;
    assign _2618 = 16'b0000000000000000;
    assign _2619 = _2575 == _2618;
    assign _2620 = _2619 & _2600;
    assign _2617 = _2487 == _2571;
    assign _2621 = _2617 | _2620;
    assign _2624 = _2486 ? _2623 : _2621;
    assign _2614 = _2075[3:0];
    assign _2616 = _2614 == _2852;
    assign _2625 = _2616 | _2624;
    assign _2612 = _2575 == _3436;
    assign _2608 = _2575 == _2618;
    assign _2609 = _2608 & _2600;
    assign _2606 = _2487 == _2571;
    assign _2610 = _2606 | _2609;
    assign _2613 = _2486 ? _2612 : _2610;
    assign _2604 = _2555 == _3436;
    assign _2599 = { _3454,
                     f_adjage3 };
    assign _2600 = _2484 < _2599;
    assign _2594 = _2555 == _2618;
    assign _2601 = _2594 & _2600;
    assign _2592 = _2487 == _2552;
    assign _2602 = _2592 | _2601;
    assign _2605 = _2486 ? _2604 : _2602;
    assign _2591 = _2117[104:103];
    always @* begin
        case (_2591)
        0:
            _2626 = vdd;
        1:
            _2626 = _2605;
        2:
            _2626 = _2613;
        default:
            _2626 = _2625;
        endcase
    end
    assign _2590 = ~ _2048;
    assign _2627 = _2590 | _2626;
    assign _2575 = _2117[57:42];
    assign _2577 = _2575 == _3436;
    assign _2570 = 17'b00000000000000000;
    assign _2565 = _2497[73:58];
    assign _2563 = _274[73:58];
    assign _2562 = _1526[73:58];
    assign _2560 = f_beat_r == _884;
    assign _2561 = f_in_fetch & _2560;
    assign _2564 = _2561 ? _2563 : _2562;
    assign _2566 = _1580 ? _2565 : _2564;
    assign _2567 = { gnd,
                     _2566 };
    assign _2568 = _2567 + _2548;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2571 <= _2570;
        else
            _2571 <= _2568;
    end
    assign _2572 = _2571 < _2487;
    assign _2573 = ~ _2572;
    assign _2555 = _2117[41:26];
    assign _2557 = _2555 == _2618;
    assign _2501 = 14'b00000000000000;
    assign _2548 = { _2501,
                     _2547 };
    assign _2498 = _2497[57:42];
    assign _2492 = _274[57:42];
    assign _2491 = _1526[57:42];
    assign _2489 = f_beat_r == _884;
    assign _2490 = f_in_fetch & _2489;
    assign _2493 = _2490 ? _2492 : _2491;
    assign _2499 = _1580 ? _2498 : _2493;
    assign _2500 = { gnd,
                     _2499 };
    assign _2549 = _2500 + _2548;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2552 <= _2570;
        else
            _2552 <= _2549;
    end
    assign _2487 = { gnd,
                     _2484 };
    assign _2553 = _2487 < _2552;
    assign _2554 = ~ _2553;
    assign _2558 = _2554 | _2557;
    assign _2574 = _2558 & _2573;
    assign _2483 = _2117[25:24];
    always @* begin
        case (_2483)
        0:
            _2484 = f_clk0;
        1:
            _2484 = _1570;
        2:
            _2484 = _1573;
        default:
            _2484 = _1573;
        endcase
    end
    assign _2486 = _2484 == _3436;
    assign _2578 = _2486 ? _2577 : _2574;
    assign _2477 = f_changed_all & f_chgmask3;
    assign _2479 = _2477 == _627;
    assign _2480 = ~ _2479;
    assign _2476 = f_chgmask3 == _627;
    assign _2481 = _2476 | _2480;
    assign _2470 = _2117[7:0];
    assign _2468 = _2117[15:8];
    assign _2469 = f_pins_s ^ _2468;
    assign _2471 = _2469 & _2470;
    assign _2473 = _2471 == _627;
    assign _2474 = f_valid3 & _2473;
    assign _2482 = _2474 & _2481;
    assign _2579 = _2482 & _2578;
    assign _2589 = _2579 & _2588;
    assign _2628 = _2589 & _2627;
    assign _2629 = f_in_eval & _2628;
    assign _2633 = _2629 & _2632;
    assign f_fire3 = _2633 & _2132;
    assign _2097 = f_chgmask0 & f_multi_eff;
    assign _2099 = _2097 == _627;
    assign _2085 = _1945 == _3436;
    assign _2081 = _1945 == _2618;
    assign _2082 = _2081 & _2059;
    assign _2079 = _1577 == _1941;
    assign _2083 = _2079 | _2082;
    assign _2086 = _1576 ? _2085 : _2083;
    assign _2076 = _2075[3:0];
    assign _2078 = _2076 == _2852;
    assign _2087 = _2078 | _2086;
    assign _2071 = _1945 == _3436;
    assign _2067 = _1945 == _2618;
    assign _2068 = _2067 & _2059;
    assign _2065 = _1577 == _1941;
    assign _2069 = _2065 | _2068;
    assign _2072 = _1576 ? _2071 : _2069;
    assign _2063 = _1925 == _3436;
    assign _2058 = { _3454,
                     f_adjage0 };
    assign _2059 = _1574 < _2058;
    assign _2053 = _1925 == _2618;
    assign _2060 = _2053 & _2059;
    assign _2051 = _1577 == _1922;
    assign _2061 = _2051 | _2060;
    assign _2064 = _1576 ? _2063 : _2061;
    assign _2050 = _1537[104:103];
    always @* begin
        case (_2050)
        0:
            _2088 = vdd;
        1:
            _2088 = _2064;
        2:
            _2088 = _2072;
        default:
            _2088 = _2087;
        endcase
    end
    assign _2049 = ~ _2048;
    assign _2089 = _2049 | _2088;
    assign _1945 = _1537[57:42];
    assign _1947 = _1945 == _3436;
    assign _1935 = f_shadow0[121:106];
    assign _1933 = _274[121:106];
    assign _1932 = _1535[121:106];
    assign _1930 = f_beat_r == _922;
    assign _1931 = f_in_fetch & _1930;
    assign _1934 = _1931 ? _1933 : _1932;
    assign _1936 = _1580 ? _1935 : _1934;
    assign _1937 = { gnd,
                     _1936 };
    assign _1938 = _1937 + _1918;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1941 <= _2570;
        else
            _1941 <= _1938;
    end
    assign _1942 = _1941 < _1577;
    assign _1943 = ~ _1942;
    assign _1925 = _1537[41:26];
    assign _1927 = _1925 == _2618;
    assign _1918 = { _2501,
                     _1917 };
    assign _1590 = f_shadow0[105:90];
    assign _1585 = _274[105:90];
    assign _1584 = _1535[105:90];
    assign _1582 = f_beat_r == _922;
    assign _1583 = f_in_fetch & _1582;
    assign _1586 = _1583 ? _1585 : _1584;
    assign _1591 = _1580 ? _1590 : _1586;
    assign _1592 = { gnd,
                     _1591 };
    assign _1919 = _1592 + _1918;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1922 <= _2570;
        else
            _1922 <= _1919;
    end
    assign _1577 = { gnd,
                     _1574 };
    assign _1923 = _1577 < _1922;
    assign _1924 = ~ _1923;
    assign _1928 = _1924 | _1927;
    assign _1944 = _1928 & _1943;
    assign _1564 = _1537[25:24];
    always @* begin
        case (_1564)
        0:
            _1574 = f_clk0;
        1:
            _1574 = _1570;
        2:
            _1574 = _1573;
        default:
            _1574 = _1573;
        endcase
    end
    assign _1576 = _1574 == _3436;
    assign _1948 = _1576 ? _1947 : _1944;
    assign _1558 = f_changed_all & f_chgmask0;
    assign _1560 = _1558 == _627;
    assign _1561 = ~ _1560;
    assign _1548 = f_chgmask0 == _627;
    assign _1562 = _1548 | _1561;
    assign _1541 = _1537[7:0];
    assign _1539 = _1537[15:8];
    assign _1540 = f_pins_s ^ _1539;
    assign _1542 = _1540 & _1541;
    assign _1544 = _1542 == _627;
    assign _1525 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _7142 = f_beat_r == _884;
    assign _7143 = _7142 ? _274 : _1526;
    assign _7134 = f_beat_r + _922;
    assign _7136 = _1508 ? _881 : _7134;
    assign _7130 = _7092 ? _881 : f_beat_r;
    assign _7125 = f_policy == _3510;
    assign _7127 = _7125 ? _881 : f_beat_r;
    assign _2922 = f_changed_all & f_watch;
    assign _2924 = _2922 == _627;
    assign _2925 = ~ _2924;
    assign _2920 = ~ _2635;
    assign _2921 = f_in_eval & _2920;
    assign f_unexp_now = _2921 & _2925;
    assign _4578 = ~ f_amb_now;
    assign _4579 = _2919 & _4578;
    assign _4581 = _4579 ? _602 : _4577;
    assign _4582 = _2635 ? _4577 : _4581;
    assign _4577 = f_act_en ? _600 : _2917;
    assign _4575 = _560 == _3510;
    assign _4583 = _4575 ? _4582 : _4577;
    assign _160 = _4583;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2917 <= _600;
        else
            _2917 <= _160;
    end
    assign _2918 = ~ _2917;
    assign _7119 = { _3454,
                     _4633 };
    assign _7115 = _1616 & f_tick;
    assign _7114 = 15'b000000000000000;
    assign _7116 = { _7114,
                     _7115 };
    assign _7111 = 16'b0000000000000001;
    assign _7112 = f_clk0 + _7111;
    assign _7108 = f_clk0 == _3436;
    assign _7109 = ~ _7108;
    assign _7110 = f_tick & _7109;
    assign _7113 = _7110 ? _7112 : f_clk0;
    assign _7105 = f_ent_rst[0:0];
    assign _7106 = f_pre_fix & _7105;
    assign _7117 = _7106 ? _7116 : _7113;
    assign _7103 = f_a_rst[0:0];
    assign _1514 = f_pf_got == _3248;
    assign _1518 = _1514 & f_pf_infl;
    assign _1512 = f_pf_got[2:2];
    assign _1519 = _1512 | _1518;
    assign _1507 = f_pf_loc == _1506;
    assign _4773 = _4772 == f_pf_loc;
    assign _4774 = ~ _4773;
    assign _4750 = ~ f_pf_on;
    assign _4775 = _4750 | _4774;
    assign _1505 = 6'b000000;
    assign _162 = host_start_loc;
    assign _2462 = f_chgmask2 & f_multi_eff;
    assign _2464 = _2462 == _627;
    assign _2455 = _2407 == _3436;
    assign _2451 = _2407 == _2618;
    assign _2452 = _2451 & _2432;
    assign _2449 = _2320 == _2403;
    assign _2453 = _2449 | _2452;
    assign _2456 = _2319 ? _2455 : _2453;
    assign _2446 = _2075[3:0];
    assign _2448 = _2446 == _2852;
    assign _2457 = _2448 | _2456;
    assign _2444 = _2407 == _3436;
    assign _2440 = _2407 == _2618;
    assign _2441 = _2440 & _2432;
    assign _2438 = _2320 == _2403;
    assign _2442 = _2438 | _2441;
    assign _2445 = _2319 ? _2444 : _2442;
    assign _2436 = _2387 == _3436;
    assign _2431 = { _3454,
                     f_adjage2 };
    assign _2432 = _2317 < _2431;
    assign _2426 = _2387 == _2618;
    assign _2433 = _2426 & _2432;
    assign _2424 = _2320 == _2384;
    assign _2434 = _2424 | _2433;
    assign _2437 = _2319 ? _2436 : _2434;
    assign _2423 = _2111[104:103];
    always @* begin
        case (_2423)
        0:
            _2458 = vdd;
        1:
            _2458 = _2437;
        2:
            _2458 = _2445;
        default:
            _2458 = _2457;
        endcase
    end
    assign _2422 = ~ _2048;
    assign _2459 = _2422 | _2458;
    assign _2407 = _2111[57:42];
    assign _2409 = _2407 == _3436;
    assign _2397 = f_shadow2[89:74];
    assign _2395 = _274[89:74];
    assign _2394 = _1529[89:74];
    assign _2392 = f_beat_r == _3248;
    assign _2393 = f_in_fetch & _2392;
    assign _2396 = _2393 ? _2395 : _2394;
    assign _2398 = _1580 ? _2397 : _2396;
    assign _2399 = { gnd,
                     _2398 };
    assign _2400 = _2399 + _2380;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2403 <= _2570;
        else
            _2403 <= _2400;
    end
    assign _2404 = _2403 < _2320;
    assign _2405 = ~ _2404;
    assign _2387 = _2111[41:26];
    assign _2389 = _2387 == _2618;
    assign _2380 = { _2501,
                     _2379 };
    assign _2330 = f_shadow2[73:58];
    assign _2325 = _274[73:58];
    assign _2324 = _1529[73:58];
    assign _2322 = f_beat_r == _3248;
    assign _2323 = f_in_fetch & _2322;
    assign _2326 = _2323 ? _2325 : _2324;
    assign _2331 = _1580 ? _2330 : _2326;
    assign _2332 = { gnd,
                     _2331 };
    assign _2381 = _2332 + _2380;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2384 <= _2570;
        else
            _2384 <= _2381;
    end
    assign _2320 = { gnd,
                     _2317 };
    assign _2385 = _2320 < _2384;
    assign _2386 = ~ _2385;
    assign _2390 = _2386 | _2389;
    assign _2406 = _2390 & _2405;
    assign _2316 = _2111[25:24];
    always @* begin
        case (_2316)
        0:
            _2317 = f_clk0;
        1:
            _2317 = _1570;
        2:
            _2317 = _1573;
        default:
            _2317 = _1573;
        endcase
    end
    assign _2319 = _2317 == _3436;
    assign _2410 = _2319 ? _2409 : _2406;
    assign _2310 = f_changed_all & f_chgmask2;
    assign _2312 = _2310 == _627;
    assign _2313 = ~ _2312;
    assign _2309 = f_chgmask2 == _627;
    assign _2314 = _2309 | _2313;
    assign _2303 = _2111[7:0];
    assign _2301 = _2111[15:8];
    assign _2302 = f_pins_s ^ _2301;
    assign _2304 = _2302 & _2303;
    assign _2306 = _2304 == _627;
    assign _2307 = f_valid2 & _2306;
    assign _2315 = _2307 & _2314;
    assign _2411 = _2315 & _2410;
    assign _2421 = _2411 & _2420;
    assign _2460 = _2421 & _2459;
    assign _2461 = f_in_eval & _2460;
    assign _2465 = _2461 & _2464;
    assign f_fire2 = _2465 & _2132;
    assign _2639 = f_fire2 ? _3510 : _2861;
    assign _2131 = f_policy == _2889;
    assign _2121 = f_valid3 ? f_chgmask3 : _627;
    assign _2115 = f_valid2 ? f_chgmask2 : _627;
    assign _2109 = f_valid1 ? f_chgmask1 : _627;
    assign _2103 = f_valid0 ? f_chgmask0 : _627;
    assign _2104 = f_watch | _2103;
    assign _2110 = _2104 | _2109;
    assign _2116 = _2110 | _2115;
    assign f_relevant = _2116 | _2121;
    assign _2123 = f_multi_eff & f_relevant;
    assign _2125 = _2123 == _627;
    assign _2126 = ~ _2125;
    assign f_amb_now = f_in_eval & _2126;
    assign _2128 = ~ f_amb_now;
    assign _2132 = _2128 | _2131;
    assign _2095 = f_changed & f_chg_now;
    assign _4588 = f_changed & f_chg_now;
    assign _4589 = _2094 | _4588;
    assign _4585 = _560 == _3510;
    assign _4587 = _4585 ? _627 : _2094;
    assign _4584 = _560 == _2889;
    assign _4590 = _4584 ? _4589 : _4587;
    assign _4592 = _554 ? _627 : _4590;
    assign _163 = _4592;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2094 <= _627;
        else
            _2094 <= _163;
    end
    assign f_multi_eff = _2094 | _2095;
    assign _2295 = f_chgmask1 & f_multi_eff;
    assign _2297 = _2295 == _627;
    assign _2288 = _2240 == _3436;
    assign _2284 = _2240 == _2618;
    assign _2285 = _2284 & _2265;
    assign _2282 = _2153 == _2236;
    assign _2286 = _2282 | _2285;
    assign _2289 = _2152 ? _2288 : _2286;
    assign _2073 = 16'b1010110011100001;
    assign _4597 = _2075[10:10];
    assign _4596 = _2075[12:12];
    assign _4598 = _4596 ^ _4597;
    assign _4595 = _2075[13:13];
    assign _4599 = _4595 ^ _4598;
    assign _4594 = _2075[15:15];
    assign _4600 = _4594 ^ _4599;
    assign _4593 = _2075[14:0];
    assign _4601 = { _4593,
                     _4600 };
    assign _164 = _4601;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2075 <= _2073;
        else
            _2075 <= _164;
    end
    assign _2279 = _2075[3:0];
    assign _2281 = _2279 == _2852;
    assign _2290 = _2281 | _2289;
    assign _2277 = _2240 == _3436;
    assign _2273 = _2240 == _2618;
    assign _2274 = _2273 & _2265;
    assign _2271 = _2153 == _2236;
    assign _2275 = _2271 | _2274;
    assign _2278 = _2152 ? _2277 : _2275;
    assign _2269 = _2220 == _3436;
    assign _2264 = { _3454,
                     f_adjage1 };
    assign _2265 = _2150 < _2264;
    assign _2259 = _2220 == _2618;
    assign _2266 = _2259 & _2265;
    assign _2257 = _2153 == _2217;
    assign _2267 = _2257 | _2266;
    assign _2270 = _2152 ? _2269 : _2267;
    assign _2256 = _2105[104:103];
    always @* begin
        case (_2256)
        0:
            _2291 = vdd;
        1:
            _2291 = _2270;
        2:
            _2291 = _2278;
        default:
            _2291 = _2290;
        endcase
    end
    assign _166 = host_role;
    assign _4602 = _554 ? _166 : _2046;
    assign _167 = _4602;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2046 <= _2940;
        else
            _2046 <= _167;
    end
    assign _2048 = _2046 == _3510;
    assign _2255 = ~ _2048;
    assign _2292 = _2255 | _2291;
    assign _2240 = _2105[57:42];
    assign _2242 = _2240 == _3436;
    assign _2230 = f_shadow1[105:90];
    assign _2228 = _274[105:90];
    assign _2227 = _1532[105:90];
    assign _2225 = f_beat_r == _883;
    assign _2226 = f_in_fetch & _2225;
    assign _2229 = _2226 ? _2228 : _2227;
    assign _2231 = _1580 ? _2230 : _2229;
    assign _2232 = { gnd,
                     _2231 };
    assign _2233 = _2232 + _2213;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2236 <= _2570;
        else
            _2236 <= _2233;
    end
    assign _2237 = _2236 < _2153;
    assign _2238 = ~ _2237;
    assign _2220 = _2105[41:26];
    assign _2222 = _2220 == _2618;
    assign _2213 = { _2501,
                     _2212 };
    assign _2163 = f_shadow1[89:74];
    assign _2158 = _274[89:74];
    assign _2157 = _1532[89:74];
    assign _2155 = f_beat_r == _883;
    assign _2156 = f_in_fetch & _2155;
    assign _2159 = _2156 ? _2158 : _2157;
    assign _2164 = _1580 ? _2163 : _2159;
    assign _2165 = { gnd,
                     _2164 };
    assign _2214 = _2165 + _2213;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2217 <= _2570;
        else
            _2217 <= _2214;
    end
    assign _2153 = { gnd,
                     _2150 };
    assign _2218 = _2153 < _2217;
    assign _2219 = ~ _2218;
    assign _2223 = _2219 | _2222;
    assign _2239 = _2223 & _2238;
    assign _4634 = { _3454,
                     _4633 };
    assign _4627 = _1616 & f_tick;
    assign _4628 = { _7114,
                     _4627 };
    assign _4624 = _1573 + _7111;
    assign _4620 = _1573 == _3436;
    assign _4621 = ~ _4620;
    assign _4622 = f_tick & _4621;
    assign _4625 = _4622 ? _4624 : _1573;
    assign _4617 = f_ent_rst[2:2];
    assign _4618 = f_pre_fix & _4617;
    assign _4629 = _4618 ? _4628 : _4625;
    assign _4612 = f_a_rst[2:2];
    assign _4613 = f_act_en & _4612;
    assign _4635 = _4613 ? _4634 : _4629;
    assign _4637 = _554 ? _2618 : _4635;
    assign _168 = _4637;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1573 <= _2618;
        else
            _1573 <= _168;
    end
    assign _2539 = _2509[0:0];
    assign _2541 = _2539 ? _1910 : _881;
    assign _2536 = _2509[1:1];
    assign _2538 = _2536 ? _1876 : _881;
    assign _2542 = _2538 < _2541;
    assign _2543 = _2542 ? _2541 : _2538;
    assign _2531 = _2509[2:2];
    assign _2533 = _2531 ? _1840 : _881;
    assign _2528 = _2509[3:3];
    assign _2530 = _2528 ? _1806 : _881;
    assign _2534 = _2530 < _2533;
    assign _2535 = _2534 ? _2533 : _2530;
    assign _2544 = _2535 < _2543;
    assign _2545 = _2544 ? _2543 : _2535;
    assign _2521 = _2509[4:4];
    assign _2523 = _2521 ? _1768 : _881;
    assign _2518 = _2509[5:5];
    assign _2520 = _2518 ? _1734 : _881;
    assign _2524 = _2520 < _2523;
    assign _2525 = _2524 ? _2523 : _2520;
    assign _2513 = _2509[6:6];
    assign _2515 = _2513 ? _1698 : _881;
    assign _4638 = f_pf_got[1:0];
    assign _4640 = _4638 == _2861;
    assign _4641 = f_pf_infl & _4640;
    assign _4642 = _4641 ? _274 : f_shadow3;
    assign _169 = _4642;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_shadow3 <= _1525;
        else
            f_shadow3 <= _169;
    end
    assign _2497 = f_pf_infl ? _274 : f_shadow3;
    assign _2508 = _2497[39:32];
    assign _2506 = _274[39:32];
    assign _2505 = _1526[39:32];
    assign _2503 = f_beat_r == _884;
    assign _2504 = f_in_fetch & _2503;
    assign _2507 = _2504 ? _2506 : _2505;
    assign _2509 = _1580 ? _2508 : _2507;
    assign _2510 = _2509[7:7];
    assign _2512 = _2510 ? _1664 : _881;
    assign _2516 = _2512 < _2515;
    assign _2517 = _2516 ? _2515 : _2512;
    assign _2526 = _2517 < _2525;
    assign _2527 = _2526 ? _2525 : _2517;
    assign _2546 = _2527 < _2545;
    assign _2547 = _2546 ? _2545 : _2527;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_adjage3 <= _881;
        else
            f_adjage3 <= _2547;
    end
    assign _2371 = _2341[0:0];
    assign _2373 = _2371 ? _1910 : _881;
    assign _2368 = _2341[1:1];
    assign _2370 = _2368 ? _1876 : _881;
    assign _2374 = _2370 < _2373;
    assign _2375 = _2374 ? _2373 : _2370;
    assign _2363 = _2341[2:2];
    assign _2365 = _2363 ? _1840 : _881;
    assign _2360 = _2341[3:3];
    assign _2362 = _2360 ? _1806 : _881;
    assign _2366 = _2362 < _2365;
    assign _2367 = _2366 ? _2365 : _2362;
    assign _2376 = _2367 < _2375;
    assign _2377 = _2376 ? _2375 : _2367;
    assign _2353 = _2341[4:4];
    assign _2355 = _2353 ? _1768 : _881;
    assign _2350 = _2341[5:5];
    assign _2352 = _2350 ? _1734 : _881;
    assign _2356 = _2352 < _2355;
    assign _2357 = _2356 ? _2355 : _2352;
    assign _2345 = _2341[6:6];
    assign _2347 = _2345 ? _1698 : _881;
    assign _2340 = f_shadow2[55:48];
    assign _2338 = _274[55:48];
    assign _4643 = f_pf_got[1:0];
    assign _4645 = _4643 == _3510;
    assign _4646 = f_pf_infl & _4645;
    assign _4647 = _4646 ? _274 : f_shadow2;
    assign _170 = _4647;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_shadow2 <= _1525;
        else
            f_shadow2 <= _170;
    end
    assign _4650 = f_beat_r == _3248;
    assign _4651 = _4650 ? _274 : _1529;
    assign _4652 = _1580 ? f_shadow2 : _4651;
    assign _4648 = _560 == _2889;
    assign _4653 = _4648 ? _4652 : _1529;
    assign _171 = _4653;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1529 <= _1525;
        else
            _1529 <= _171;
    end
    assign _2337 = _1529[55:48];
    assign _2335 = f_beat_r == _3248;
    assign _2336 = f_in_fetch & _2335;
    assign _2339 = _2336 ? _2338 : _2337;
    assign _2341 = _1580 ? _2340 : _2339;
    assign _2342 = _2341[7:7];
    assign _2344 = _2342 ? _1664 : _881;
    assign _2348 = _2344 < _2347;
    assign _2349 = _2348 ? _2347 : _2344;
    assign _2358 = _2349 < _2357;
    assign _2359 = _2358 ? _2357 : _2349;
    assign _2378 = _2359 < _2377;
    assign _2379 = _2378 ? _2377 : _2359;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_adjage2 <= _881;
        else
            f_adjage2 <= _2379;
    end
    assign _2204 = _2174[0:0];
    assign _2206 = _2204 ? _1910 : _881;
    assign _2201 = _2174[1:1];
    assign _2203 = _2201 ? _1876 : _881;
    assign _2207 = _2203 < _2206;
    assign _2208 = _2207 ? _2206 : _2203;
    assign _2196 = _2174[2:2];
    assign _2198 = _2196 ? _1840 : _881;
    assign _2193 = _2174[3:3];
    assign _2195 = _2193 ? _1806 : _881;
    assign _2199 = _2195 < _2198;
    assign _2200 = _2199 ? _2198 : _2195;
    assign _2209 = _2200 < _2208;
    assign _2210 = _2209 ? _2208 : _2200;
    assign _2186 = _2174[4:4];
    assign _2188 = _2186 ? _1768 : _881;
    assign _2183 = _2174[5:5];
    assign _2185 = _2183 ? _1734 : _881;
    assign _2189 = _2185 < _2188;
    assign _2190 = _2189 ? _2188 : _2185;
    assign _2178 = _2174[6:6];
    assign _2180 = _2178 ? _1698 : _881;
    assign _2173 = f_shadow1[71:64];
    assign _2171 = _274[71:64];
    assign _4654 = f_pf_got[1:0];
    assign _4656 = _4654 == _2889;
    assign _4657 = f_pf_infl & _4656;
    assign _4658 = _4657 ? _274 : f_shadow1;
    assign _172 = _4658;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_shadow1 <= _1525;
        else
            f_shadow1 <= _172;
    end
    assign _4661 = f_beat_r == _883;
    assign _4662 = _4661 ? _274 : _1532;
    assign _4663 = _1580 ? f_shadow1 : _4662;
    assign _4659 = _560 == _2889;
    assign _4664 = _4659 ? _4663 : _1532;
    assign _173 = _4664;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1532 <= _1525;
        else
            _1532 <= _173;
    end
    assign _2170 = _1532[71:64];
    assign _2168 = f_beat_r == _883;
    assign _2169 = f_in_fetch & _2168;
    assign _2172 = _2169 ? _2171 : _2170;
    assign _2174 = _1580 ? _2173 : _2172;
    assign _2175 = _2174[7:7];
    assign _2177 = _2175 ? _1664 : _881;
    assign _2181 = _2177 < _2180;
    assign _2182 = _2181 ? _2180 : _2177;
    assign _2191 = _2182 < _2190;
    assign _2192 = _2191 ? _2190 : _2182;
    assign _2211 = _2192 < _2210;
    assign _2212 = _2211 ? _2210 : _2192;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_adjage1 <= _881;
        else
            f_adjage1 <= _2212;
    end
    assign _1907 = _1616 & f_tick;
    assign _1908 = { _2940,
                     _1907 };
    assign _1904 = { _2940,
                     f_tick };
    assign _1901 = f_tage0 + _922;
    assign _4666 = _560 == _3510;
    assign _4668 = _4666 ? _881 : f_tage0;
    assign _4665 = _560 == _2889;
    assign _4669 = _4665 ? _1909 : _4668;
    assign _174 = _4669;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage0 <= _881;
        else
            f_tage0 <= _174;
    end
    assign _1896 = f_tage0 == _3242;
    assign _1897 = ~ _1896;
    assign _1891 = f_changed[0:0];
    assign _1898 = _1891 & _1897;
    assign _1899 = _1898 & f_tick;
    assign _1902 = _1899 ? _1901 : f_tage0;
    assign _1888 = f_changed[0:0];
    assign _1889 = ~ _1888;
    assign _1887 = f_chg_now[0:0];
    assign _1890 = _1887 & _1889;
    assign _1905 = _1890 ? _1904 : _1902;
    assign _1884 = f_changed[0:0];
    assign _1883 = f_chg_now[0:0];
    assign _1885 = _1883 | _1884;
    assign _1886 = f_pre_fix & _1885;
    assign _1909 = _1886 ? _1908 : _1905;
    assign _1880 = f_changed_all[0:0];
    assign _1881 = f_in_fetch & _1880;
    assign _1910 = _1881 ? _1909 : _881;
    assign _1878 = _1601[0:0];
    assign _1911 = _1878 ? _1910 : _881;
    assign _1873 = _1616 & f_tick;
    assign _1874 = { _2940,
                     _1873 };
    assign _1870 = { _2940,
                     f_tick };
    assign _1867 = f_tage1 + _922;
    assign _4671 = _560 == _3510;
    assign _4673 = _4671 ? _881 : f_tage1;
    assign _4670 = _560 == _2889;
    assign _4674 = _4670 ? _1875 : _4673;
    assign _175 = _4674;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage1 <= _881;
        else
            f_tage1 <= _175;
    end
    assign _1862 = f_tage1 == _3242;
    assign _1863 = ~ _1862;
    assign _1857 = f_changed[1:1];
    assign _1864 = _1857 & _1863;
    assign _1865 = _1864 & f_tick;
    assign _1868 = _1865 ? _1867 : f_tage1;
    assign _1854 = f_changed[1:1];
    assign _1855 = ~ _1854;
    assign _1853 = f_chg_now[1:1];
    assign _1856 = _1853 & _1855;
    assign _1871 = _1856 ? _1870 : _1868;
    assign _1850 = f_changed[1:1];
    assign _1849 = f_chg_now[1:1];
    assign _1851 = _1849 | _1850;
    assign _1852 = f_pre_fix & _1851;
    assign _1875 = _1852 ? _1874 : _1871;
    assign _1846 = f_changed_all[1:1];
    assign _1847 = f_in_fetch & _1846;
    assign _1876 = _1847 ? _1875 : _881;
    assign _1844 = _1601[1:1];
    assign _1877 = _1844 ? _1876 : _881;
    assign _1912 = _1877 < _1911;
    assign _1913 = _1912 ? _1911 : _1877;
    assign _1837 = _1616 & f_tick;
    assign _1838 = { _2940,
                     _1837 };
    assign _1834 = { _2940,
                     f_tick };
    assign _1831 = f_tage2 + _922;
    assign _4676 = _560 == _3510;
    assign _4678 = _4676 ? _881 : f_tage2;
    assign _4675 = _560 == _2889;
    assign _4679 = _4675 ? _1839 : _4678;
    assign _176 = _4679;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage2 <= _881;
        else
            f_tage2 <= _176;
    end
    assign _1826 = f_tage2 == _3242;
    assign _1827 = ~ _1826;
    assign _1821 = f_changed[2:2];
    assign _1828 = _1821 & _1827;
    assign _1829 = _1828 & f_tick;
    assign _1832 = _1829 ? _1831 : f_tage2;
    assign _1818 = f_changed[2:2];
    assign _1819 = ~ _1818;
    assign _1817 = f_chg_now[2:2];
    assign _1820 = _1817 & _1819;
    assign _1835 = _1820 ? _1834 : _1832;
    assign _1814 = f_changed[2:2];
    assign _1813 = f_chg_now[2:2];
    assign _1815 = _1813 | _1814;
    assign _1816 = f_pre_fix & _1815;
    assign _1839 = _1816 ? _1838 : _1835;
    assign _1810 = f_changed_all[2:2];
    assign _1811 = f_in_fetch & _1810;
    assign _1840 = _1811 ? _1839 : _881;
    assign _1808 = _1601[2:2];
    assign _1841 = _1808 ? _1840 : _881;
    assign _1803 = _1616 & f_tick;
    assign _1804 = { _2940,
                     _1803 };
    assign _1800 = { _2940,
                     f_tick };
    assign _1797 = f_tage3 + _922;
    assign _4681 = _560 == _3510;
    assign _4683 = _4681 ? _881 : f_tage3;
    assign _4680 = _560 == _2889;
    assign _4684 = _4680 ? _1805 : _4683;
    assign _177 = _4684;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage3 <= _881;
        else
            f_tage3 <= _177;
    end
    assign _1792 = f_tage3 == _3242;
    assign _1793 = ~ _1792;
    assign _1787 = f_changed[3:3];
    assign _1794 = _1787 & _1793;
    assign _1795 = _1794 & f_tick;
    assign _1798 = _1795 ? _1797 : f_tage3;
    assign _1784 = f_changed[3:3];
    assign _1785 = ~ _1784;
    assign _1783 = f_chg_now[3:3];
    assign _1786 = _1783 & _1785;
    assign _1801 = _1786 ? _1800 : _1798;
    assign _1780 = f_changed[3:3];
    assign _1779 = f_chg_now[3:3];
    assign _1781 = _1779 | _1780;
    assign _1782 = f_pre_fix & _1781;
    assign _1805 = _1782 ? _1804 : _1801;
    assign _1776 = f_changed_all[3:3];
    assign _1777 = f_in_fetch & _1776;
    assign _1806 = _1777 ? _1805 : _881;
    assign _1774 = _1601[3:3];
    assign _1807 = _1774 ? _1806 : _881;
    assign _1842 = _1807 < _1841;
    assign _1843 = _1842 ? _1841 : _1807;
    assign _1914 = _1843 < _1913;
    assign _1915 = _1914 ? _1913 : _1843;
    assign _1765 = _1616 & f_tick;
    assign _1766 = { _2940,
                     _1765 };
    assign _1762 = { _2940,
                     f_tick };
    assign _1759 = f_tage4 + _922;
    assign _4686 = _560 == _3510;
    assign _4688 = _4686 ? _881 : f_tage4;
    assign _4685 = _560 == _2889;
    assign _4689 = _4685 ? _1767 : _4688;
    assign _178 = _4689;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage4 <= _881;
        else
            f_tage4 <= _178;
    end
    assign _1754 = f_tage4 == _3242;
    assign _1755 = ~ _1754;
    assign _1749 = f_changed[4:4];
    assign _1756 = _1749 & _1755;
    assign _1757 = _1756 & f_tick;
    assign _1760 = _1757 ? _1759 : f_tage4;
    assign _1746 = f_changed[4:4];
    assign _1747 = ~ _1746;
    assign _1745 = f_chg_now[4:4];
    assign _1748 = _1745 & _1747;
    assign _1763 = _1748 ? _1762 : _1760;
    assign _1742 = f_changed[4:4];
    assign _1741 = f_chg_now[4:4];
    assign _1743 = _1741 | _1742;
    assign _1744 = f_pre_fix & _1743;
    assign _1767 = _1744 ? _1766 : _1763;
    assign _1738 = f_changed_all[4:4];
    assign _1739 = f_in_fetch & _1738;
    assign _1768 = _1739 ? _1767 : _881;
    assign _1736 = _1601[4:4];
    assign _1769 = _1736 ? _1768 : _881;
    assign _1731 = _1616 & f_tick;
    assign _1732 = { _2940,
                     _1731 };
    assign _1728 = { _2940,
                     f_tick };
    assign _1725 = f_tage5 + _922;
    assign _4691 = _560 == _3510;
    assign _4693 = _4691 ? _881 : f_tage5;
    assign _4690 = _560 == _2889;
    assign _4694 = _4690 ? _1733 : _4693;
    assign _179 = _4694;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage5 <= _881;
        else
            f_tage5 <= _179;
    end
    assign _1720 = f_tage5 == _3242;
    assign _1721 = ~ _1720;
    assign _1715 = f_changed[5:5];
    assign _1722 = _1715 & _1721;
    assign _1723 = _1722 & f_tick;
    assign _1726 = _1723 ? _1725 : f_tage5;
    assign _1712 = f_changed[5:5];
    assign _1713 = ~ _1712;
    assign _1711 = f_chg_now[5:5];
    assign _1714 = _1711 & _1713;
    assign _1729 = _1714 ? _1728 : _1726;
    assign _1708 = f_changed[5:5];
    assign _1707 = f_chg_now[5:5];
    assign _1709 = _1707 | _1708;
    assign _1710 = f_pre_fix & _1709;
    assign _1733 = _1710 ? _1732 : _1729;
    assign _1704 = f_changed_all[5:5];
    assign _1705 = f_in_fetch & _1704;
    assign _1734 = _1705 ? _1733 : _881;
    assign _1702 = _1601[5:5];
    assign _1735 = _1702 ? _1734 : _881;
    assign _1770 = _1735 < _1769;
    assign _1771 = _1770 ? _1769 : _1735;
    assign _1695 = _1616 & f_tick;
    assign _1696 = { _2940,
                     _1695 };
    assign _1692 = { _2940,
                     f_tick };
    assign _1689 = f_tage6 + _922;
    assign _4696 = _560 == _3510;
    assign _4698 = _4696 ? _881 : f_tage6;
    assign _4695 = _560 == _2889;
    assign _4699 = _4695 ? _1697 : _4698;
    assign _180 = _4699;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage6 <= _881;
        else
            f_tage6 <= _180;
    end
    assign _1684 = f_tage6 == _3242;
    assign _1685 = ~ _1684;
    assign _1679 = f_changed[6:6];
    assign _1686 = _1679 & _1685;
    assign _1687 = _1686 & f_tick;
    assign _1690 = _1687 ? _1689 : f_tage6;
    assign _1676 = f_changed[6:6];
    assign _1677 = ~ _1676;
    assign _1675 = f_chg_now[6:6];
    assign _1678 = _1675 & _1677;
    assign _1693 = _1678 ? _1692 : _1690;
    assign _1672 = f_changed[6:6];
    assign _1671 = f_chg_now[6:6];
    assign _1673 = _1671 | _1672;
    assign _1674 = f_pre_fix & _1673;
    assign _1697 = _1674 ? _1696 : _1693;
    assign _1668 = f_changed_all[6:6];
    assign _1669 = f_in_fetch & _1668;
    assign _1698 = _1669 ? _1697 : _881;
    assign _1666 = _1601[6:6];
    assign _1699 = _1666 ? _1698 : _881;
    assign _1661 = _1616 & f_tick;
    assign _1662 = { _2940,
                     _1661 };
    assign _1658 = { _2940,
                     f_tick };
    assign _1655 = f_tage7 + _922;
    assign _4701 = _560 == _3510;
    assign _4703 = _4701 ? _881 : f_tage7;
    assign _4700 = _560 == _2889;
    assign _4704 = _4700 ? _1663 : _4703;
    assign _181 = _4704;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tage7 <= _881;
        else
            f_tage7 <= _181;
    end
    assign _1638 = f_tage7 == _3242;
    assign _1639 = ~ _1638;
    assign _1633 = f_changed[7:7];
    assign _1640 = _1633 & _1639;
    assign _1653 = _1640 & f_tick;
    assign _1656 = _1653 ? _1655 : f_tage7;
    assign _1630 = f_changed[7:7];
    assign _1631 = ~ _1630;
    assign _1629 = f_chg_now[7:7];
    assign _1632 = _1629 & _1631;
    assign _1659 = _1632 ? _1658 : _1656;
    assign _1626 = f_changed[7:7];
    assign _1625 = f_chg_now[7:7];
    assign _1627 = _1625 | _1626;
    assign _1628 = f_pre_fix & _1627;
    assign _1663 = _1628 ? _1662 : _1659;
    assign _1604 = f_changed_all[7:7];
    assign _1605 = f_in_fetch & _1604;
    assign _1664 = _1605 ? _1663 : _881;
    assign _1600 = f_shadow0[87:80];
    assign _1598 = _274[87:80];
    assign _4711 = f_shadow0[63:0];
    assign _4710 = _1535[63:0];
    assign _4712 = _1520 ? _4711 : _4710;
    assign _4709 = f_shadow0[127:64];
    assign _4713 = { _4709,
                     _4712 };
    assign _4707 = f_beat_r == _922;
    assign _4708 = _4707 ? _274 : _1535;
    assign _4714 = _1580 ? _4713 : _4708;
    assign _4705 = _560 == _2889;
    assign _4715 = _4705 ? _4714 : _1535;
    assign _182 = _4715;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1535 <= _1525;
        else
            _1535 <= _182;
    end
    assign _1597 = _1535[87:80];
    assign _1595 = f_beat_r == _922;
    assign _1596 = f_in_fetch & _1595;
    assign _1599 = _1596 ? _1598 : _1597;
    assign _1601 = _1580 ? _1600 : _1599;
    assign _1602 = _1601[7:7];
    assign _1665 = _1602 ? _1664 : _881;
    assign _1700 = _1665 < _1699;
    assign _1701 = _1700 ? _1699 : _1665;
    assign _1772 = _1701 < _1771;
    assign _1773 = _1772 ? _1771 : _1701;
    assign _1916 = _1773 < _1915;
    assign _1917 = _1916 ? _1915 : _1773;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_adjage0 <= _881;
        else
            f_adjage0 <= _1917;
    end
    always @* begin
        case (f_winner)
        0:
            _4631 = f_adjage0;
        1:
            _4631 = f_adjage1;
        2:
            _4631 = f_adjage2;
        default:
            _4631 = f_adjage3;
        endcase
    end
    assign _4633 = f_entry_now ? _881 : _4631;
    assign _7057 = { _3454,
                     _4633 };
    assign _7053 = _1616 & f_tick;
    assign _7054 = { _7114,
                     _7053 };
    assign _7050 = _1570 + _7111;
    assign _7046 = _1570 == _3436;
    assign _7047 = ~ _7046;
    assign _1650 = 9'b111111111;
    assign _1651 = _1643 == _1650;
    assign _1648 = 6'b111111;
    assign _1647 = _1643[5:0];
    assign _1649 = _1647 == _1648;
    assign _1642 = 9'b000000000;
    assign _4716 = 9'b000000001;
    assign _4717 = _1643 + _4716;
    assign _4719 = _554 ? _1642 : _4717;
    assign _183 = _4719;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1643 <= _1642;
        else
            _1643 <= _183;
    end
    assign _1644 = _1643[2:0];
    assign _1646 = _1644 == _3242;
    always @* begin
        case (_1612)
        0:
            f_tick = vdd;
        1:
            f_tick = _1646;
        2:
            f_tick = _1649;
        default:
            f_tick = _1651;
        endcase
    end
    assign _7048 = f_tick & _7047;
    assign _7051 = _7048 ? _7050 : _1570;
    assign _4721 = _2635 ? _4607 : _881;
    assign _4722 = f_in_eval ? _4721 : f_ent_rst;
    assign _4724 = _554 ? _3242 : _4722;
    assign _184 = _4724;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_ent_rst <= _881;
        else
            f_ent_rst <= _184;
    end
    assign _7043 = f_ent_rst[1:1];
    assign _1619 = _1618[63:62];
    assign _1621 = _1619 == _2940;
    assign _1622 = ~ _1621;
    assign _1617 = _186 & _1520;
    assign _1623 = _1617 & _1622;
    assign _1612 = _1611[63:62];
    assign _1614 = _1612 == _2940;
    assign _1615 = ~ _1614;
    assign _1609 = f_beat_r == _883;
    assign _186 = host_pre_entry;
    assign _1607 = _186 & f_in_fetch;
    assign _1610 = _1607 & _1609;
    assign _1616 = _1610 & _1615;
    assign f_pre_fix = _1616 | _1623;
    assign _7044 = f_pre_fix & _7043;
    assign _7055 = _7044 ? _7054 : _7051;
    assign _4778 = f_pf_got + _922;
    assign _4779 = f_pf_infl ? _4778 : f_pf_got;
    assign _4781 = _4776 ? _881 : _4779;
    assign _4782 = _4728 ? _881 : _4781;
    assign _187 = _4782;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pf_got <= _881;
        else
            f_pf_got <= _187;
    end
    assign _7036 = f_pf_got[1:0];
    assign _7038 = _7036 == _2940;
    assign _7025 = _1508 & f_fetch_rd;
    assign _5891 = f_pf_n[2:2];
    assign _5892 = ~ _5891;
    assign _5886 = ~ _5885;
    assign _5880 = f_pkt_tx_req1 | _5879;
    assign _5881 = ~ _5880;
    assign _5857 = f_pkt_tx_req0 | _5134;
    assign _5858 = ~ _5857;
    assign _7021 = f_pkt_gh & _6037;
    assign _7019 = f_pkt_g1 & _5879;
    assign _5130 = ~ _5129;
    assign _5125 = ~ _4785;
    assign _7001 = ~ _662;
    assign _7002 = _489 & _7001;
    assign _7003 = _7002 | _1271;
    assign _7006 = _7003 ? _2889 : _3510;
    assign _6994 = ~ _1295;
    assign _6995 = _1287 & _6994;
    assign _6996 = _698 | _6995;
    assign _6997 = _6996 | _6986;
    assign _6999 = _6997 ? _3510 : _6993;
    assign _6980 = g_run_0 + _922;
    assign _6977 = g_run_0 + _922;
    assign _6973 = vdd == g_last;
    assign _6971 = g_run_0 == _881;
    assign _6972 = ~ _6971;
    assign _6974 = _6972 & _6973;
    assign _6978 = _6974 ? _6977 : _922;
    assign _6969 = _475 == _3510;
    assign _6981 = _6969 ? _6980 : _6978;
    assign _6982 = _6981 == _189;
    assign _6963 = g_run_0 + _922;
    assign _6959 = gnd == g_last;
    assign _6957 = g_run_0 == _881;
    assign _6958 = ~ _6957;
    assign _6960 = _6958 & _6959;
    assign _6964 = _6960 ? _6963 : _922;
    assign _6955 = _475 == _3510;
    assign _6966 = _6955 ? _881 : _6964;
    assign _6967 = _6966 == _189;
    assign _6983 = _912 ? _6982 : _6967;
    assign _6984 = _889 & _6983;
    assign _6985 = ~ _6984;
    assign _6950 = 6'b000001;
    assign _6951 = g_left_0 == _6950;
    assign _6949 = g_left_0 == _1505;
    assign _6952 = _5643 ? _6951 : _6949;
    assign _6944 = g_cnt_0 + _7111;
    assign _6945 = _6944 == _1241;
    assign _6942 = g_cnt_0 == _1241;
    assign _6946 = _1243 ? _6945 : _6942;
    assign _6940 = ~ _921;
    assign _6938 = ~ g_hunt_0;
    assign _6939 = _864 & _6938;
    assign _6941 = _6939 & _6940;
    assign _6947 = _6941 & _6946;
    assign _6953 = _6947 & _6952;
    assign _6986 = _6953 & _6985;
    assign _6988 = _6986 ? _2861 : _6937;
    assign _6990 = _921 ? _2940 : _6988;
    assign _6934 = _1295 ? _6932 : _2861;
    assign _6928 = _692 & _681;
    assign _6930 = _6928 ? _3510 : g_mode_0;
    assign _6932 = _1273 ? _3510 : _6930;
    assign _6935 = _1287 ? _6934 : _6932;
    assign _6937 = _879 ? _2940 : _6935;
    assign _827 = _821 == _2618;
    assign _824 = _740 == _821;
    assign _815 = _463[15:2];
    assign _816 = { _2940,
                    _815 };
    assign _812 = _463[15:1];
    assign _813 = { _600,
                    _812 };
    assign _817 = _813 + _816;
    assign _809 = _463[15:1];
    assign _810 = { _600,
                    _809 };
    assign _807 = _489 & _683;
    assign _818 = _807 ? _817 : _810;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _821 <= _2618;
        else
            _821 <= _818;
    end
    assign _822 = g_ph_0 == _821;
    assign _806 = ~ _805;
    assign _823 = _806 & _822;
    assign _825 = _799 ? _824 : _823;
    assign _828 = _695 ? _827 : _825;
    assign _6920 = ~ _779;
    assign _6918 = ~ _901;
    assign _6916 = ~ _662;
    assign _6917 = _683 & _6916;
    assign _6919 = _6917 & _6918;
    assign _6921 = _6919 & _6920;
    assign _6914 = ~ _5624;
    assign _6915 = g_hunt_0 & _6914;
    assign _6922 = _6915 & _6921;
    assign _6923 = _1223 ? _6922 : _6913;
    assign _919 = _912 == _918;
    assign _920 = ~ _919;
    assign _189 = host_lane0_stuff_len;
    assign _6905 = g_run_0 + _922;
    assign _6906 = _912 ? _6905 : _881;
    assign _6901 = g_run_0 + _922;
    assign _6897 = _912 == g_last;
    assign _6895 = g_run_0 == _881;
    assign _6896 = ~ _6895;
    assign _6898 = _6896 & _6897;
    assign _6902 = _6898 ? _6901 : _922;
    assign _6893 = _475 == _3510;
    assign _6907 = _6893 ? _6906 : _6902;
    assign _6908 = _921 ? _6891 : _6907;
    assign _6887 = g_run_0 + _922;
    assign _6888 = _5098 ? _6887 : _881;
    assign _6883 = g_run_0 + _922;
    assign _6879 = _5098 == g_last;
    assign _6877 = g_run_0 == _881;
    assign _6878 = ~ _6877;
    assign _6880 = _6878 & _6879;
    assign _6884 = _6880 ? _6883 : _922;
    assign _6875 = _475 == _3510;
    assign _6889 = _6875 ? _6888 : _6884;
    assign _6890 = _1295 ? _6889 : g_run_0;
    assign _1275 = ~ _489;
    assign _6872 = ~ _3355;
    assign _6865 = _5129 ? _602 : _4785;
    assign _190 = _4785;
    assign _3140 = ~ _190;
    assign _6668 = _429 + _6950;
    assign _6666 = _429 - _6950;
    assign _6669 = _4811 ? _6668 : _6666;
    assign _1320 = _429 == _2856;
    assign _4810 = ~ _1320;
    assign _4807 = ~ _427;
    assign _192 = host_tx_push;
    assign _4808 = _192 & _4807;
    assign _6662 = _5155 ? _1350 : _600;
    assign _1442 = _407 & _423;
    assign _1443 = ~ _1442;
    assign _1436 = ~ g_rx_push;
    assign _1430 = g_bitpos + _922;
    assign _1425 = ~ _1167;
    assign g_tx_bit = _1415 & _1423;
    assign _1426 = g_tx_bit & _1425;
    assign _1427 = _1426 & g_data_left;
    assign _1428 = _1380 | _1427;
    assign _1431 = _1428 ? _1430 : g_bitpos;
    assign _1433 = _1431 == _881;
    assign _1434 = ~ _1433;
    assign _1396 = ~ _382;
    assign _1395 = _1394 & _423;
    assign _1397 = _1395 & _1396;
    assign _1435 = _1397 & _1434;
    assign _1437 = _1435 & _1436;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1440 <= _600;
        else
            _1440 <= _1437;
    end
    assign _1387 = _933 & _382;
    assign _1388 = ~ _1387;
    assign _1385 = g_bitpos == _3242;
    assign _1376 = g_cnt[5:0];
    assign _1377 = _1376 < _372;
    assign _1378 = ~ _1377;
    assign _1372 = g_cnt[15:6];
    assign _1374 = _1372 == _3451;
    assign _1375 = ~ _1374;
    assign _1379 = _1375 | _1378;
    assign _1356 = ~ g_hunt;
    assign _6650 = ~ _941;
    assign _6651 = _423 & _6650;
    assign _6652 = _6651 | _1399;
    assign _6655 = _6652 ? _2889 : _3510;
    assign _6643 = ~ _1423;
    assign _6644 = _1415 & _6643;
    assign _6645 = _977 | _6644;
    assign _6646 = _6645 | _6635;
    assign _6648 = _6646 ? _3510 : _6642;
    assign _6629 = g_run + _922;
    assign _6626 = g_run + _922;
    assign _6622 = vdd == g_last_0;
    assign _6620 = g_run == _881;
    assign _6621 = ~ _6620;
    assign _6623 = _6621 & _6622;
    assign _6627 = _6623 ? _6626 : _922;
    assign _6618 = _410 == _3510;
    assign _6630 = _6618 ? _6629 : _6627;
    assign _6631 = _6630 == _196;
    assign _6612 = g_run + _922;
    assign _6608 = gnd == g_last_0;
    assign _6606 = g_run == _881;
    assign _6607 = ~ _6606;
    assign _6609 = _6607 & _6608;
    assign _6613 = _6609 ? _6612 : _922;
    assign _6604 = _410 == _3510;
    assign _6615 = _6604 ? _881 : _6613;
    assign _6616 = _6615 == _196;
    assign _6632 = _1185 ? _6631 : _6616;
    assign _6633 = _1162 & _6632;
    assign _6634 = ~ _6633;
    assign _6600 = g_left == _6950;
    assign _6598 = g_left == _1505;
    assign _6601 = _5533 ? _6600 : _6598;
    assign _6593 = g_cnt + _7111;
    assign _6594 = _6593 == _1369;
    assign _6591 = g_cnt == _1369;
    assign _6595 = _1371 ? _6594 : _6591;
    assign _6589 = ~ _1194;
    assign _6587 = ~ g_hunt;
    assign _6588 = _1137 & _6587;
    assign _6590 = _6588 & _6589;
    assign _6596 = _6590 & _6595;
    assign _6602 = _6596 & _6601;
    assign _6635 = _6602 & _6634;
    assign _6637 = _6635 ? _2861 : _6586;
    assign _6639 = _1194 ? _2940 : _6637;
    assign _6583 = _1423 ? _6581 : _2861;
    assign _6577 = _971 & _960;
    assign _6579 = _6577 ? _3510 : g_mode;
    assign _6581 = _1401 ? _3510 : _6579;
    assign _6584 = _1415 ? _6583 : _6581;
    assign _5032 = _1423 ? _5031 : _4788;
    assign _5033 = _1415 ? _5032 : _4788;
    assign _193 = _5033;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4788 <= _600;
        else
            _4788 <= _193;
    end
    assign _5045 = ~ _5031;
    assign _5043 = ~ f_lane1_out;
    assign _5044 = _5031 ? f_lane1_out : _5043;
    always @* begin
        case (_417)
        0:
            _5046 = _5031;
        1:
            _5046 = _5044;
        2:
            _5046 = _5045;
        default:
            _5046 = _5031;
        endcase
    end
    assign _5047 = _1423 ? _5046 : _602;
    assign _5048 = _1415 ? _5047 : f_lane1_out;
    assign _5040 = ~ _1414;
    assign _5037 = _417 == _3510;
    assign _5034 = ~ _423;
    assign _5035 = _938 & _5034;
    assign _5038 = _5035 & _5037;
    assign _5039 = _5038 & _1136;
    assign _5041 = _5039 & _5040;
    assign _5049 = _5041 ? _4788 : _5048;
    assign _5051 = _1152 ? _602 : _5049;
    assign _5053 = _1394 ? _602 : _5051;
    assign _5055 = _933 ? _602 : _5053;
    assign _5057 = _931 ? _602 : _5055;
    assign _194 = _5057;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _194;
    end
    assign _1150 = _953 == f_lane1_out;
    assign _1151 = ~ _1150;
    assign _1103 = _1097 == _2618;
    assign _1100 = _1016 == _1097;
    assign _1091 = _396[15:2];
    assign _1092 = { _2940,
                     _1091 };
    assign _1088 = _396[15:1];
    assign _1089 = { _600,
                     _1088 };
    assign _1093 = _1089 + _1092;
    assign _1085 = _396[15:1];
    assign _1086 = { _600,
                     _1085 };
    assign _1083 = _423 & _962;
    assign _1094 = _1083 ? _1093 : _1086;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1097 <= _2618;
        else
            _1097 <= _1094;
    end
    assign _1098 = g_ph == _1097;
    assign _1082 = ~ _1081;
    assign _1099 = _1082 & _1098;
    assign _1101 = _1075 ? _1100 : _1099;
    assign _1104 = _974 ? _1103 : _1101;
    assign _6569 = ~ _1055;
    assign _6567 = ~ _1174;
    assign _6565 = ~ _941;
    assign _6566 = _962 & _6565;
    assign _6568 = _6566 & _6567;
    assign _6570 = _6568 & _6569;
    assign _6563 = ~ _5493;
    assign _6564 = g_hunt & _6563;
    assign _6571 = _6564 & _6570;
    assign _6572 = _1351 ? _6571 : _6562;
    assign _1192 = _1185 == _1191;
    assign _1193 = ~ _1192;
    assign _196 = host_lane1_stuff_len;
    assign _6554 = g_run + _922;
    assign _6555 = _1185 ? _6554 : _881;
    assign _6550 = g_run + _922;
    assign _6546 = _1185 == g_last_0;
    assign _6544 = g_run == _881;
    assign _6545 = ~ _6544;
    assign _6547 = _6545 & _6546;
    assign _6551 = _6547 ? _6550 : _922;
    assign _6542 = _410 == _3510;
    assign _6556 = _6542 ? _6555 : _6551;
    assign _6557 = _1194 ? _6540 : _6556;
    assign _6536 = g_run + _922;
    assign _6537 = _5031 ? _6536 : _881;
    assign _6532 = g_run + _922;
    assign _6528 = _5031 == g_last_0;
    assign _6526 = g_run == _881;
    assign _6527 = ~ _6526;
    assign _6529 = _6527 & _6528;
    assign _6533 = _6529 ? _6532 : _922;
    assign _6524 = _410 == _3510;
    assign _6538 = _6524 ? _6537 : _6533;
    assign _6539 = _1423 ? _6538 : g_run;
    assign _1133 = f_strobes[7:7];
    assign _1132 = f_strobes[6:6];
    assign _1131 = f_strobes[5:5];
    assign _1130 = f_strobes[4:4];
    assign _1129 = f_strobes[3:3];
    assign _1128 = f_strobes[2:2];
    assign _1127 = f_strobes[1:1];
    assign _4426 = ~ _1414;
    assign _4419 = _1415 & _4418;
    assign _5058 = _4419 ? _1423 : g_ck_slot;
    assign _4412 = _1152 | _1394;
    assign _4413 = _4412 | _933;
    assign _4414 = _4413 | _931;
    assign _5060 = _4414 ? _600 : _5058;
    assign _197 = _5060;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_ck_slot <= _600;
        else
            g_ck_slot <= _197;
    end
    assign _4417 = ~ _419;
    assign _199 = host_lane1_ck_en;
    assign _4415 = ~ _423;
    assign _4416 = _4415 & _199;
    assign _4418 = _4416 & _4417;
    assign _4420 = _4418 & _938;
    assign _4424 = _4420 & g_ck_slot;
    assign _4425 = _4424 & _1136;
    assign f_strobe1 = _4425 & _4426;
    assign _4448 = ~ _1286;
    assign _4441 = _1287 & _4440;
    assign _6242 = _4441 ? _1295 : g_ck_slot_0;
    assign _5099 = _1295 ? _5098 : _5063;
    assign _5100 = _1287 ? _5099 : _5063;
    assign _200 = _5100;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5063 <= _600;
        else
            _5063 <= _200;
    end
    assign _6229 = ~ _5098;
    assign _6227 = ~ f_lane0_out;
    assign _6228 = _5098 ? f_lane0_out : _6227;
    assign _5103 = _921 ? _5102 : _912;
    assign _5101 = _1295 ? _5098 : g_last;
    assign _5102 = _1287 ? _5101 : g_last;
    assign _5104 = _864 ? _5103 : _5102;
    assign _5106 = _654 ? _602 : _5104;
    assign _201 = _5106;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_last <= vdd;
        else
            g_last <= _201;
    end
    assign _917 = ~ g_last;
    assign _914 = _475 == _2889;
    assign _918 = _914 ? _917 : gnd;
    assign _5095 = _5087[7:7];
    assign _5094 = _5087[6:6];
    assign _5093 = _5087[5:5];
    assign _5092 = _5087[4:4];
    assign _5091 = _5087[3:3];
    assign _5090 = _5087[2:2];
    assign _5089 = _5087[1:1];
    assign _5085 = _5077[7:7];
    assign _5084 = _5077[6:6];
    assign _5083 = _5077[5:5];
    assign _5082 = _5077[4:4];
    assign _5081 = _5077[3:3];
    assign _5080 = _5077[2:2];
    assign _5079 = _5077[1:1];
    assign _5137 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5139 = _5114 ? _600 : _5137;
    assign _5141 = _5112 ? _600 : _5139;
    assign _202 = _5141;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5129 <= _600;
        else
            _5129 <= _202;
    end
    assign _5145 = _5129 ? _648 : _5144;
    assign _203 = _5145;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5144 <= _627;
        else
            _5144 <= _203;
    end
    assign _204 = _5144;
    assign _5002 = _4814 == _4328;
    assign _5003 = _4811 & _5002;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5004 <= _1642;
        else
            if (_5003)
                _5004 <= _4804;
    end
    assign _4996 = _4814 == _4322;
    assign _4997 = _4811 & _4996;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4998 <= _1642;
        else
            if (_4997)
                _4998 <= _4804;
    end
    assign _4990 = _4814 == _4316;
    assign _4991 = _4811 & _4990;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4992 <= _1642;
        else
            if (_4991)
                _4992 <= _4804;
    end
    assign _4984 = _4814 == _4310;
    assign _4985 = _4811 & _4984;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4986 <= _1642;
        else
            if (_4985)
                _4986 <= _4804;
    end
    assign _4978 = _4814 == _4304;
    assign _4979 = _4811 & _4978;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4980 <= _1642;
        else
            if (_4979)
                _4980 <= _4804;
    end
    assign _4972 = _4814 == _4298;
    assign _4973 = _4811 & _4972;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4974 <= _1642;
        else
            if (_4973)
                _4974 <= _4804;
    end
    assign _4966 = _4814 == _4292;
    assign _4967 = _4811 & _4966;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4968 <= _1642;
        else
            if (_4967)
                _4968 <= _4804;
    end
    assign _4960 = _4814 == _4286;
    assign _4961 = _4811 & _4960;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4962 <= _1642;
        else
            if (_4961)
                _4962 <= _4804;
    end
    assign _4954 = _4814 == _4280;
    assign _4955 = _4811 & _4954;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4956 <= _1642;
        else
            if (_4955)
                _4956 <= _4804;
    end
    assign _4948 = _4814 == _4274;
    assign _4949 = _4811 & _4948;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4950 <= _1642;
        else
            if (_4949)
                _4950 <= _4804;
    end
    assign _4942 = _4814 == _4268;
    assign _4943 = _4811 & _4942;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4944 <= _1642;
        else
            if (_4943)
                _4944 <= _4804;
    end
    assign _4936 = _4814 == _4262;
    assign _4937 = _4811 & _4936;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4938 <= _1642;
        else
            if (_4937)
                _4938 <= _4804;
    end
    assign _4930 = _4814 == _4256;
    assign _4931 = _4811 & _4930;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4932 <= _1642;
        else
            if (_4931)
                _4932 <= _4804;
    end
    assign _4924 = _4814 == _4250;
    assign _4925 = _4811 & _4924;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4926 <= _1642;
        else
            if (_4925)
                _4926 <= _4804;
    end
    assign _4918 = _4814 == _4244;
    assign _4919 = _4811 & _4918;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4920 <= _1642;
        else
            if (_4919)
                _4920 <= _4804;
    end
    assign _4912 = _4814 == _4238;
    assign _4913 = _4811 & _4912;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4914 <= _1642;
        else
            if (_4913)
                _4914 <= _4804;
    end
    assign _4906 = _4814 == _4232;
    assign _4907 = _4811 & _4906;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4908 <= _1642;
        else
            if (_4907)
                _4908 <= _4804;
    end
    assign _4900 = _4814 == _4226;
    assign _4901 = _4811 & _4900;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4902 <= _1642;
        else
            if (_4901)
                _4902 <= _4804;
    end
    assign _4894 = _4814 == _4220;
    assign _4895 = _4811 & _4894;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4896 <= _1642;
        else
            if (_4895)
                _4896 <= _4804;
    end
    assign _4888 = _4814 == _4214;
    assign _4889 = _4811 & _4888;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4890 <= _1642;
        else
            if (_4889)
                _4890 <= _4804;
    end
    assign _4882 = _4814 == _4208;
    assign _4883 = _4811 & _4882;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4884 <= _1642;
        else
            if (_4883)
                _4884 <= _4804;
    end
    assign _4876 = _4814 == _4202;
    assign _4877 = _4811 & _4876;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4878 <= _1642;
        else
            if (_4877)
                _4878 <= _4804;
    end
    assign _4870 = _4814 == _4196;
    assign _4871 = _4811 & _4870;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4872 <= _1642;
        else
            if (_4871)
                _4872 <= _4804;
    end
    assign _4864 = _4814 == _4190;
    assign _4865 = _4811 & _4864;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4866 <= _1642;
        else
            if (_4865)
                _4866 <= _4804;
    end
    assign _4858 = _4814 == _4184;
    assign _4859 = _4811 & _4858;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4860 <= _1642;
        else
            if (_4859)
                _4860 <= _4804;
    end
    assign _4852 = _4814 == _4178;
    assign _4853 = _4811 & _4852;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4854 <= _1642;
        else
            if (_4853)
                _4854 <= _4804;
    end
    assign _4846 = _4814 == _4172;
    assign _4847 = _4811 & _4846;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4848 <= _1642;
        else
            if (_4847)
                _4848 <= _4804;
    end
    assign _4840 = _4814 == _4166;
    assign _4841 = _4811 & _4840;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4842 <= _1642;
        else
            if (_4841)
                _4842 <= _4804;
    end
    assign _4834 = _4814 == _4160;
    assign _4835 = _4811 & _4834;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4836 <= _1642;
        else
            if (_4835)
                _4836 <= _4804;
    end
    assign _4828 = _4814 == _4154;
    assign _4829 = _4811 & _4828;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4830 <= _1642;
        else
            if (_4829)
                _4830 <= _4804;
    end
    assign _4822 = _4814 == _3406;
    assign _4823 = _4811 & _4822;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4824 <= _1642;
        else
            if (_4823)
                _4824 <= _4804;
    end
    assign _5147 = _4814 + _3406;
    assign _5148 = _4811 ? _5147 : _4814;
    assign _205 = _5148;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4814 <= _3404;
        else
            _4814 <= _205;
    end
    assign _4816 = _4814 == _3404;
    assign _4817 = _4811 & _4816;
    assign _5155 = _1350 & _1444;
    assign _5156 = _5155 ? g_byte : _5153;
    assign _5154 = _5150 ? g_byte : _5153;
    assign _5157 = _1448 ? _5156 : _5154;
    assign _206 = _5157;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5153 <= _627;
        else
            _5153 <= _206;
    end
    assign _6067 = g_byte[7:1];
    assign _6068 = { _1185,
                     _6067 };
    assign _6065 = g_byte[6:0];
    assign _6066 = { _6065,
                     _1185 };
    assign _6069 = _237 ? _6068 : _6066;
    assign _6070 = _1380 ? _6069 : _6064;
    assign _6071 = _1371 ? _6070 : _6064;
    assign _6072 = _1351 ? _6071 : _6064;
    assign _6073 = _1194 ? _6064 : _6072;
    assign _647 = _274[127:120];
    assign _646 = _274[119:112];
    assign _645 = _274[111:104];
    assign _644 = _274[103:96];
    assign _643 = _274[95:88];
    assign _642 = _274[87:80];
    assign _641 = _274[79:72];
    assign _640 = _274[71:64];
    assign _639 = _274[63:56];
    assign _638 = _274[55:48];
    assign _637 = _274[47:40];
    assign _636 = _274[39:32];
    assign _635 = _274[31:24];
    assign _634 = _274[23:16];
    assign _633 = _274[15:8];
    assign _6019 = f_pkt_g0 | f_pkt_g1;
    assign _6027 = _6019 | f_pkt_gh;
    assign _6018 = f_fetch_rd | f_sweeping;
    assign _6028 = _6018 | _6027;
    assign _6029 = _6028 | _5893;
    assign _6013 = f_store_we | f_rmw_go;
    assign _208 = host_rec_wdata;
    assign _6009 = _274[7:0];
    assign _6006 = _5914[3:0];
    assign _6008 = _6006 == _2852;
    assign _6010 = _6008 ? _5934 : _6009;
    assign _6004 = _274[15:8];
    assign _6001 = _5914[3:0];
    assign _6003 = _6001 == _4055;
    assign _6005 = _6003 ? _5934 : _6004;
    assign _5999 = _274[23:16];
    assign _5997 = 4'b0010;
    assign _5996 = _5914[3:0];
    assign _5998 = _5996 == _5997;
    assign _6000 = _5998 ? _5934 : _5999;
    assign _5994 = _274[31:24];
    assign _5992 = 4'b0011;
    assign _5991 = _5914[3:0];
    assign _5993 = _5991 == _5992;
    assign _5995 = _5993 ? _5934 : _5994;
    assign _5989 = _274[39:32];
    assign _5987 = 4'b0100;
    assign _5986 = _5914[3:0];
    assign _5988 = _5986 == _5987;
    assign _5990 = _5988 ? _5934 : _5989;
    assign _5984 = _274[47:40];
    assign _5982 = 4'b0101;
    assign _5981 = _5914[3:0];
    assign _5983 = _5981 == _5982;
    assign _5985 = _5983 ? _5934 : _5984;
    assign _5979 = _274[55:48];
    assign _5977 = 4'b0110;
    assign _5976 = _5914[3:0];
    assign _5978 = _5976 == _5977;
    assign _5980 = _5978 ? _5934 : _5979;
    assign _5974 = _274[63:56];
    assign _5972 = 4'b0111;
    assign _5971 = _5914[3:0];
    assign _5973 = _5971 == _5972;
    assign _5975 = _5973 ? _5934 : _5974;
    assign _5969 = _274[71:64];
    assign _5966 = _5914[3:0];
    assign _5968 = _5966 == _2697;
    assign _5970 = _5968 ? _5934 : _5969;
    assign _5964 = _274[79:72];
    assign _5962 = 4'b1001;
    assign _5961 = _5914[3:0];
    assign _5963 = _5961 == _5962;
    assign _5965 = _5963 ? _5934 : _5964;
    assign _5959 = _274[87:80];
    assign _5957 = 4'b1010;
    assign _5956 = _5914[3:0];
    assign _5958 = _5956 == _5957;
    assign _5960 = _5958 ? _5934 : _5959;
    assign _5954 = _274[95:88];
    assign _5952 = 4'b1011;
    assign _5951 = _5914[3:0];
    assign _5953 = _5951 == _5952;
    assign _5955 = _5953 ? _5934 : _5954;
    assign _5949 = _274[103:96];
    assign _5947 = 4'b1100;
    assign _5946 = _5914[3:0];
    assign _5948 = _5946 == _5947;
    assign _5950 = _5948 ? _5934 : _5949;
    assign _5944 = _274[111:104];
    assign _5942 = 4'b1101;
    assign _5941 = _5914[3:0];
    assign _5943 = _5941 == _5942;
    assign _5945 = _5943 ? _5934 : _5944;
    assign _5939 = _274[119:112];
    assign _5937 = 4'b1110;
    assign _5936 = _5914[3:0];
    assign _5938 = _5936 == _5937;
    assign _5940 = _5938 ? _5934 : _5939;
    assign _210 = host_pkt_wdata;
    assign _5165 = _5161 ? _210 : _5164;
    assign _211 = _5165;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5164 <= _627;
        else
            _5164 <= _211;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5169 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _213 = _5169;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pkt_wd1 <= _627;
        else
            f_pkt_wd1 <= _213;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _5173 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _215 = _5173;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pkt_wd0 <= _627;
        else
            f_pkt_wd0 <= _215;
    end
    always @* begin
        case (_3316)
        0:
            _5934 = f_pkt_wd0;
        1:
            _5934 = f_pkt_wd1;
        2:
            _5934 = _5164;
        default:
            _5934 = _5164;
        endcase
    end
    assign _5933 = _274[127:120];
    assign _5931 = 4'b1111;
    assign _5930 = _5914[3:0];
    assign _5932 = _5930 == _5931;
    assign _5935 = _5932 ? _5934 : _5933;
    assign _6011 = { _5935,
                     _5940,
                     _5945,
                     _5950,
                     _5955,
                     _5960,
                     _5965,
                     _5970,
                     _5975,
                     _5980,
                     _5985,
                     _5990,
                     _5995,
                     _6000,
                     _6005,
                     _6010 };
    assign _6012 = f_store_we ? _208 : _6011;
    always @(posedge _515) begin
        if (_6013)
            _6014[_5929] <= _6012;
    end
    assign _5924 = f_pf_n[1:0];
    assign _5923 = f_beat_r[1:0];
    assign _5925 = _1508 ? _5924 : _5923;
    assign f_beat = { gnd,
                      _5925 };
    assign _5927 = f_beat[1:0];
    assign _5928 = { _1506,
                     _5927 };
    assign _5176 = 13'b0000000000001;
    assign _5177 = f_sw_cnt + _5176;
    assign _5175 = _4458 ? _3454 : f_sw_cnt;
    assign _5178 = f_sweeping ? _5177 : _5175;
    assign _216 = _5178;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_sw_cnt <= _3454;
        else
            f_sw_cnt <= _216;
    end
    assign _5921 = f_sw_cnt[11:4];
    assign _218 = host_rec_waddr;
    assign _5917 = f_pf_n[1:0];
    assign _4769 = _4751 ? _4730 : _4734;
    assign _4768 = _4754 ? _4739 : _4744;
    assign _4770 = _4765 ? _4769 : _4768;
    assign _4766 = _4754 | _4756;
    assign _4765 = _4751 | _4752;
    assign _4767 = _4765 | _4766;
    assign _4771 = _4767 ? _4770 : _4744;
    assign _4762 = _4733 ? _4730 : _4734;
    assign _4761 = _4742 ? _4739 : _4744;
    assign _4763 = _4758 ? _4762 : _4761;
    assign _4759 = _4742 | _4747;
    assign _4758 = _4733 | _4737;
    assign _4760 = _4758 | _4759;
    assign _4764 = _4760 ? _4763 : _4744;
    assign _2583 = _2117[62:62];
    assign _2582 = _2580 == _2852;
    assign _2584 = _2582 & _2583;
    assign _2585 = _2584 & f_tx_last;
    assign _2586 = ~ _2585;
    assign _2580 = _2117[61:58];
    always @* begin
        case (_2580)
        0:
            _2587 = _2586;
        1:
            _2587 = _1961;
        2:
            _2587 = _1965;
        3:
            _2587 = _1969;
        4:
            _2587 = f_tx_empty;
        5:
            _2587 = _1318;
        6:
            _2587 = f_flag6;
        7:
            _2587 = f_match_a;
        8:
            _2587 = _698;
        9:
            _2587 = _1214;
        10:
            _2587 = _1217;
        11:
            _2587 = _1220;
        12:
            _2587 = _977;
        13:
            _2587 = f_flag13;
        14:
            _2587 = _2035;
        default:
            _2587 = f_flag15;
        endcase
    end
    assign _2588 = _2587 ^ _2583;
    assign _4744 = _2117[110:105];
    assign _4745 = _4744 == _1506;
    assign _4746 = ~ _4745;
    assign f_valid3 = _2117[111:111];
    assign _4747 = f_valid3 & _4746;
    assign _4756 = _4747 & _2588;
    assign _2415 = _2111[62:62];
    assign _2414 = _2412 == _2852;
    assign _2416 = _2414 & _2415;
    assign _2417 = _2416 & f_tx_last;
    assign _2418 = ~ _2417;
    assign _2412 = _2111[61:58];
    always @* begin
        case (_2412)
        0:
            _2419 = _2418;
        1:
            _2419 = _1961;
        2:
            _2419 = _1965;
        3:
            _2419 = _1969;
        4:
            _2419 = f_tx_empty;
        5:
            _2419 = _1318;
        6:
            _2419 = f_flag6;
        7:
            _2419 = f_match_a;
        8:
            _2419 = _698;
        9:
            _2419 = _1214;
        10:
            _2419 = _1217;
        11:
            _2419 = _1220;
        12:
            _2419 = _977;
        13:
            _2419 = f_flag13;
        14:
            _2419 = _2035;
        default:
            _2419 = f_flag15;
        endcase
    end
    assign _2420 = _2419 ^ _2415;
    assign _4739 = _2111[110:105];
    assign _4740 = _4739 == _1506;
    assign _4741 = ~ _4740;
    assign f_valid2 = _2111[111:111];
    assign _4742 = f_valid2 & _4741;
    assign _4754 = _4742 & _2420;
    assign _2248 = _2105[62:62];
    assign _2247 = _2245 == _2852;
    assign _2249 = _2247 & _2248;
    assign _2250 = _2249 & f_tx_last;
    assign _2251 = ~ _2250;
    assign _2245 = _2105[61:58];
    always @* begin
        case (_2245)
        0:
            _2252 = _2251;
        1:
            _2252 = _1961;
        2:
            _2252 = _1965;
        3:
            _2252 = _1969;
        4:
            _2252 = f_tx_empty;
        5:
            _2252 = _1318;
        6:
            _2252 = f_flag6;
        7:
            _2252 = f_match_a;
        8:
            _2252 = _698;
        9:
            _2252 = _1214;
        10:
            _2252 = _1217;
        11:
            _2252 = _1220;
        12:
            _2252 = _977;
        13:
            _2252 = f_flag13;
        14:
            _2252 = _2035;
        default:
            _2252 = f_flag15;
        endcase
    end
    assign _2253 = _2252 ^ _2248;
    assign _4734 = _2105[110:105];
    assign _4735 = _4734 == _1506;
    assign _4736 = ~ _4735;
    assign _4737 = f_valid1 & _4736;
    assign _4752 = _4737 & _2253;
    assign _220 = host_match_b;
    assign _2036 = f_rx_sr ^ _220;
    assign _2037 = _2036 & _248;
    assign _2039 = _2037 == _627;
    assign _5182 = _1194 ? _602 : _5180;
    assign _5180 = _1152 ? _602 : _1210;
    assign _5183 = _1137 ? _5182 : _5180;
    assign _5185 = _933 ? _600 : _5183;
    assign _5187 = _931 ? _600 : _5185;
    assign _221 = _5187;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1210 <= _600;
        else
            _1210 <= _221;
    end
    assign f_flag15 = _252 ? _2039 : _1210;
    assign _5477 = _5206[7:0];
    assign _5478 = _5477 == _5276;
    assign _5443 = _5206[7:0];
    assign _5444 = _5443 + _5276;
    assign _5445 = { _627,
                     _5444 };
    assign _5439 = 16'b1010000000000001;
    assign _5437 = _5431[15:1];
    assign _5438 = { _600,
                     _5437 };
    assign _5440 = _5438 ^ _5439;
    assign _5434 = _5431[15:1];
    assign _5435 = { _600,
                     _5434 };
    assign _5427 = _5421[15:1];
    assign _5428 = { _600,
                     _5427 };
    assign _5430 = _5428 ^ _5439;
    assign _5424 = _5421[15:1];
    assign _5425 = { _600,
                     _5424 };
    assign _5417 = _5411[15:1];
    assign _5418 = { _600,
                     _5417 };
    assign _5420 = _5418 ^ _5439;
    assign _5414 = _5411[15:1];
    assign _5415 = { _600,
                     _5414 };
    assign _5407 = _5401[15:1];
    assign _5408 = { _600,
                     _5407 };
    assign _5410 = _5408 ^ _5439;
    assign _5404 = _5401[15:1];
    assign _5405 = { _600,
                     _5404 };
    assign _5397 = _5391[15:1];
    assign _5398 = { _600,
                     _5397 };
    assign _5400 = _5398 ^ _5439;
    assign _5394 = _5391[15:1];
    assign _5395 = { _600,
                     _5394 };
    assign _5387 = _5381[15:1];
    assign _5388 = { _600,
                     _5387 };
    assign _5390 = _5388 ^ _5439;
    assign _5384 = _5381[15:1];
    assign _5385 = { _600,
                     _5384 };
    assign _5377 = _5371[15:1];
    assign _5378 = { _600,
                     _5377 };
    assign _5380 = _5378 ^ _5439;
    assign _5374 = _5371[15:1];
    assign _5375 = { _600,
                     _5374 };
    assign _5367 = _5361[15:1];
    assign _5368 = { _600,
                     _5367 };
    assign _5370 = _5368 ^ _5439;
    assign _5364 = _5361[15:1];
    assign _5365 = { _600,
                     _5364 };
    assign _5360 = { _627,
                     _5276 };
    assign _5361 = _5206 ^ _5360;
    assign _5362 = _5361[0:0];
    assign _5371 = _5362 ? _5370 : _5365;
    assign _5372 = _5371[0:0];
    assign _5381 = _5372 ? _5380 : _5375;
    assign _5382 = _5381[0:0];
    assign _5391 = _5382 ? _5390 : _5385;
    assign _5392 = _5391[0:0];
    assign _5401 = _5392 ? _5400 : _5395;
    assign _5402 = _5401[0:0];
    assign _5411 = _5402 ? _5410 : _5405;
    assign _5412 = _5411[0:0];
    assign _5421 = _5412 ? _5420 : _5415;
    assign _5422 = _5421[0:0];
    assign _5431 = _5422 ? _5430 : _5425;
    assign _5432 = _5431[0:0];
    assign _5441 = _5432 ? _5440 : _5435;
    assign _5355 = 8'b00000111;
    assign _5352 = _5347[6:0];
    assign _5354 = { _5352,
                     _600 };
    assign _5356 = _5354 ^ _5355;
    assign _5349 = _5347[6:0];
    assign _5351 = { _5349,
                     _600 };
    assign _5342 = _5337[6:0];
    assign _5344 = { _5342,
                     _600 };
    assign _5346 = _5344 ^ _5355;
    assign _5339 = _5337[6:0];
    assign _5341 = { _5339,
                     _600 };
    assign _5332 = _5327[6:0];
    assign _5334 = { _5332,
                     _600 };
    assign _5336 = _5334 ^ _5355;
    assign _5329 = _5327[6:0];
    assign _5331 = { _5329,
                     _600 };
    assign _5322 = _5317[6:0];
    assign _5324 = { _5322,
                     _600 };
    assign _5326 = _5324 ^ _5355;
    assign _5319 = _5317[6:0];
    assign _5321 = { _5319,
                     _600 };
    assign _5312 = _5307[6:0];
    assign _5314 = { _5312,
                     _600 };
    assign _5316 = _5314 ^ _5355;
    assign _5309 = _5307[6:0];
    assign _5311 = { _5309,
                     _600 };
    assign _5302 = _5297[6:0];
    assign _5304 = { _5302,
                     _600 };
    assign _5306 = _5304 ^ _5355;
    assign _5299 = _5297[6:0];
    assign _5301 = { _5299,
                     _600 };
    assign _5292 = _5287[6:0];
    assign _5294 = { _5292,
                     _600 };
    assign _5296 = _5294 ^ _5355;
    assign _5289 = _5287[6:0];
    assign _5291 = { _5289,
                     _600 };
    assign _5282 = _5277[6:0];
    assign _5284 = { _5282,
                     _600 };
    assign _5286 = _5284 ^ _5355;
    assign _5279 = _5277[6:0];
    assign _5281 = { _5279,
                     _600 };
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5275 <= _627;
        else
            _5275 <= _5272;
    end
    assign _5209 = _227[2:2];
    assign _5276 = _5209 ? _5275 : f_eng_d;
    assign _5208 = _5206[7:0];
    assign _5277 = _5208 ^ _5276;
    assign _5278 = _5277[7:7];
    assign _5287 = _5278 ? _5286 : _5281;
    assign _5288 = _5287[7:7];
    assign _5297 = _5288 ? _5296 : _5291;
    assign _5298 = _5297[7:7];
    assign _5307 = _5298 ? _5306 : _5301;
    assign _5308 = _5307[7:7];
    assign _5317 = _5308 ? _5316 : _5311;
    assign _5318 = _5317[7:7];
    assign _5327 = _5318 ? _5326 : _5321;
    assign _5328 = _5327[7:7];
    assign _5337 = _5328 ? _5336 : _5331;
    assign _5338 = _5337[7:7];
    assign _5347 = _5338 ? _5346 : _5341;
    assign _5348 = _5347[7:7];
    assign _5357 = _5348 ? _5356 : _5351;
    assign _5358 = { _627,
                     _5357 };
    assign _5202 = _5188 == _3510;
    assign _5205 = _5202 ? _3436 : _2618;
    assign _5449 = _5188 == _2940;
    assign _5451 = _5449 ? _2618 : _5205;
    assign _5447 = _5197 ? _5446 : _612;
    assign _5452 = _5191 ? _5451 : _5447;
    assign _222 = _5452;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _612 <= _2618;
        else
            _612 <= _222;
    end
    assign _5468 = _5197 ? _600 : _5200;
    assign _5464 = f_w_rx_pin[2:2];
    assign _5462 = f_w_rx_op == _2940;
    assign _5463 = _2635 & _5462;
    assign _5465 = _5463 & _5464;
    assign _5460 = _5459 | _305;
    assign _5466 = _5460 | _5465;
    assign _5470 = _5466 ? _602 : _5468;
    assign _5472 = _5191 ? _600 : _5470;
    assign _223 = _5472;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5200 <= _600;
        else
            _5200 <= _223;
    end
    assign _5206 = _5200 ? _5205 : _612;
    always @* begin
        case (_5188)
        0:
            _5446 = _5206;
        1:
            _5446 = _5358;
        2:
            _5446 = _5441;
        default:
            _5446 = _5445;
        endcase
    end
    assign _5476 = _5446 == _2618;
    assign _5474 = _5188 == _2861;
    assign _5479 = _5474 ? _5478 : _5476;
    assign _5193 = f_act_en & _3129;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5196 <= _600;
        else
            _5196 <= _5193;
    end
    assign _5192 = _227[2:2];
    assign _5197 = _5192 ? _5196 : f_eng_push;
    assign _5480 = _5197 ? _5479 : _2034;
    assign _5188 = _227[1:0];
    assign _5190 = _5188 == _2940;
    assign _5191 = _554 | _5190;
    assign _5482 = _5191 ? _600 : _5480;
    assign _224 = _5482;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _2034 <= _600;
        else
            _2034 <= _224;
    end
    assign _5496 = _5494 ? _602 : _1207;
    assign _5497 = _1351 ? _5496 : _1207;
    assign _5498 = _1194 ? _1207 : _5497;
    assign _5499 = _1137 ? _5498 : _1207;
    assign _5501 = _933 ? _600 : _5499;
    assign _5503 = _931 ? _600 : _5501;
    assign _225 = _5503;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1207 <= _600;
        else
            _1207 <= _225;
    end
    assign _227 = host_crc_cfg;
    assign _2028 = _227[1:0];
    assign _2030 = _2028 == _2940;
    assign _2031 = ~ _2030;
    assign _2035 = _2031 ? _2034 : _1207;
    assign _5504 = _2670 ? _5267 : f_prev_rx;
    assign _5506 = _554 ? _627 : _5504;
    assign _228 = _5506;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_prev_rx <= _627;
        else
            f_prev_rx <= _228;
    end
    assign _2022 = ~ f_prev_rx;
    assign _2023 = f_rx_sr ^ _2022;
    assign _2024 = _2023 & _248;
    assign _2026 = _2024 == _627;
    assign _5597 = 32'b11000111000001001101110101111011;
    assign _5598 = g_crc == _5597;
    assign _5592 = g_crc[31:16];
    assign _5593 = _5592 ^ _386;
    assign _5594 = _5593 & _384;
    assign _5596 = _5594 == _2618;
    assign _5599 = _382 ? _5598 : _5596;
    assign _230 = host_lane1_crc_inv;
    assign _232 = host_lane1_init;
    assign _5554 = g_crc[30:0];
    assign _5556 = { _5554,
                     _600 };
    assign _5547 = g_crc[31:31];
    assign _5548 = _1185 ^ _5547;
    assign _5550 = _5548 ? _234 : _2934;
    assign _5544 = g_crc[30:0];
    assign _5546 = { _5544,
                     _600 };
    assign _5551 = _5546 ^ _5550;
    assign _5540 = g_cnt[5:0];
    assign _5541 = _5540 < _374;
    assign _5542 = ~ _5541;
    assign _5535 = g_cnt[15:6];
    assign _5537 = _5535 == _3451;
    assign _5538 = ~ _5537;
    assign _5534 = ~ _400;
    assign _5539 = _5534 | _5538;
    assign _5543 = _5539 | _5542;
    assign _5552 = _5543 ? _5551 : _5527;
    assign _5553 = _1371 ? _5552 : _5527;
    assign _5557 = _5533 ? _5556 : _5553;
    assign _5558 = _1351 ? _5557 : _5527;
    assign _5559 = _1194 ? _5527 : _5558;
    assign _234 = host_lane1_poly;
    assign _5519 = g_crc[31:31];
    assign _5509 = _1194 ? _5508 : _1185;
    assign _5507 = _1423 ? _5031 : g_last_0;
    assign _5508 = _1415 ? _5507 : g_last_0;
    assign _5510 = _1137 ? _5509 : _5508;
    assign _5512 = _933 ? _602 : _5510;
    assign _235 = _5512;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_last_0 <= vdd;
        else
            g_last_0 <= _235;
    end
    assign _1190 = ~ g_last_0;
    assign _1187 = _410 == _2889;
    assign _1191 = _1187 ? _1190 : gnd;
    assign _5028 = _5020[7:7];
    assign _5027 = _5020[6:6];
    assign _5026 = _5020[5:5];
    assign _5025 = _5020[4:4];
    assign _5024 = _5020[3:3];
    assign _5023 = _5020[2:2];
    assign _5022 = _5020[1:1];
    assign _5018 = _5010[7:7];
    assign _5017 = _5010[6:6];
    assign _5016 = _5010[5:5];
    assign _5015 = _5010[4:4];
    assign _5014 = _5010[3:3];
    assign _5013 = _5010[2:2];
    assign _5012 = _5010[1:1];
    assign _5011 = _5010[0:0];
    assign _5019 = { _5011,
                     _5012,
                     _5013,
                     _5014,
                     _5015,
                     _5016,
                     _5017,
                     _5018 };
    assign _237 = host_lane1_lsb_first;
    assign _5020 = _237 ? _5010 : _5019;
    assign _5021 = _5020[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5029 = _5021;
        1:
            _5029 = _5022;
        2:
            _5029 = _5023;
        3:
            _5029 = _5024;
        4:
            _5029 = _5025;
        5:
            _5029 = _5026;
        6:
            _5029 = _5027;
        default:
            _5029 = _5028;
        endcase
    end
    assign _5030 = g_data_left ? _5029 : _4793;
    assign _5031 = _1167 ? _1191 : _5030;
    assign _5520 = _5031 ^ _5519;
    assign _5522 = _5520 ? _234 : _2934;
    assign _5516 = g_crc[30:0];
    assign _5518 = { _5516,
                     _600 };
    assign _5523 = _5518 ^ _5522;
    assign _5513 = g_crc[30:0];
    assign _5515 = { _5513,
                     _600 };
    assign _5524 = g_data_left ? _5523 : _5515;
    assign _5525 = _1167 ? g_crc : _5524;
    assign _5526 = _1423 ? _5525 : g_crc;
    assign _5527 = _1415 ? _5526 : g_crc;
    assign _5560 = _1137 ? _5559 : _5527;
    assign _5561 = _933 ? _232 : _5560;
    assign _5563 = _931 ? _2934 : _5561;
    assign _238 = _5563;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_crc <= _2934;
        else
            g_crc <= _238;
    end
    assign _4792 = g_crc[31:31];
    assign _4793 = _4792 ^ _230;
    assign _5567 = _1185 == _4793;
    assign _5568 = ~ _5567;
    assign _5570 = _5533 ? _5569 : g_crc_bad;
    assign _5571 = _1351 ? _5570 : g_crc_bad;
    assign _5572 = _1194 ? g_crc_bad : _5571;
    assign _5573 = _1137 ? _5572 : g_crc_bad;
    assign _5575 = _933 ? _600 : _5573;
    assign _239 = _5575;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_crc_bad <= _600;
        else
            g_crc_bad <= _239;
    end
    assign _5569 = g_crc_bad | _5568;
    assign _5586 = ~ _5569;
    assign _5585 = g_left == _6950;
    assign _5587 = _5585 ? _5586 : _1204;
    assign _5588 = _5533 ? _5587 : _1204;
    assign _5589 = _1351 ? _5588 : _1204;
    assign _5590 = _1194 ? _1204 : _5589;
    assign _5591 = _1137 ? _5590 : _1204;
    assign _5579 = ~ _931;
    assign _5577 = ~ _933;
    assign _5576 = g_rx_push & _400;
    assign _5578 = _5576 & _5577;
    assign _5580 = _5578 & _5579;
    assign _240 = _5580;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_resid_chk <= _600;
        else
            g_resid_chk <= _240;
    end
    assign _5600 = g_resid_chk ? _5599 : _5591;
    assign _5602 = _933 ? _600 : _5600;
    assign _5604 = _931 ? _600 : _5602;
    assign _241 = _5604;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1204 <= _600;
        else
            _1204 <= _241;
    end
    assign f_flag13 = _252 ? _2026 : _1204;
    assign _5608 = _921 ? _602 : _5606;
    assign _5606 = _879 ? _602 : _1220;
    assign _5609 = _864 ? _5608 : _5606;
    assign _5611 = _654 ? _600 : _5609;
    assign _5613 = _652 ? _600 : _5611;
    assign _242 = _5613;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1220 <= _600;
        else
            _1220 <= _242;
    end
    assign _5627 = _5625 ? _602 : _1217;
    assign _5628 = _1223 ? _5627 : _1217;
    assign _5629 = _921 ? _1217 : _5628;
    assign _5630 = _864 ? _5629 : _1217;
    assign _5632 = _654 ? _600 : _5630;
    assign _5634 = _652 ? _600 : _5632;
    assign _243 = _5634;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1217 <= _600;
        else
            _1217 <= _243;
    end
    assign _5675 = g_crc_0 == _5597;
    assign _5669 = g_crc_0[31:16];
    assign _5670 = _5669 ^ _451;
    assign _5671 = _5670 & _449;
    assign _5673 = _5671 == _2618;
    assign _5676 = _447 ? _5675 : _5673;
    assign _5644 = _912 == _5068;
    assign _5645 = ~ _5644;
    assign _5647 = _5643 ? _5646 : g_crc_bad_0;
    assign _5648 = _1223 ? _5647 : g_crc_bad_0;
    assign _5649 = _921 ? g_crc_bad_0 : _5648;
    assign _5650 = _864 ? _5649 : g_crc_bad_0;
    assign _5652 = _654 ? _600 : _5650;
    assign _244 = _5652;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_crc_bad_0 <= _600;
        else
            g_crc_bad_0 <= _244;
    end
    assign _5646 = g_crc_bad_0 | _5645;
    assign _5663 = ~ _5646;
    assign _5662 = g_left_0 == _6950;
    assign _5664 = _5662 ? _5663 : _1214;
    assign _5665 = _5643 ? _5664 : _1214;
    assign _5666 = _1223 ? _5665 : _1214;
    assign _5667 = _921 ? _1214 : _5666;
    assign _5668 = _864 ? _5667 : _1214;
    assign _5656 = ~ _652;
    assign _5654 = ~ _654;
    assign _5653 = g_rx_push_0 & _467;
    assign _5655 = _5653 & _5654;
    assign _5657 = _5655 & _5656;
    assign _245 = _5657;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_resid_chk_0 <= _600;
        else
            g_resid_chk_0 <= _245;
    end
    assign _5677 = g_resid_chk_0 ? _5676 : _5668;
    assign _5679 = _654 ? _600 : _5677;
    assign _5681 = _652 ? _600 : _5679;
    assign _246 = _5681;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1214 <= _600;
        else
            _1214 <= _246;
    end
    assign _248 = host_match_mask;
    assign _2014 = 8'b11111110;
    assign _2015 = _252 ? _248 : _2014;
    assign _250 = host_match_addr;
    assign _2010 = _250[6:0];
    assign _2011 = { _2010,
                     gnd };
    assign _252 = host_match8;
    assign _2012 = _252 ? _250 : _2011;
    assign _2013 = f_rx_sr ^ _2012;
    assign _2016 = _2013 & _2015;
    assign f_match_a = _2016 == _627;
    assign _2006 = _1992[7:7];
    assign _2004 = _1992[6:6];
    assign _2002 = _1992[5:5];
    assign _2000 = _1992[4:4];
    assign _1998 = _1992[3:3];
    assign _1996 = _1992[2:2];
    assign _1994 = _1992[1:1];
    assign _5696 = f_w_rx_op == _3510;
    assign _5694 = f_w_rx_op == _2889;
    assign _5697 = _5694 | _5696;
    assign _5698 = _2635 & _5697;
    assign _5745 = _5698 ? _5744 : _627;
    assign _5747 = _5692 ? _627 : _5745;
    assign _253 = _5747;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1992 <= _627;
        else
            _1992 <= _253;
    end
    assign _1993 = _1992[0:0];
    assign _1995 = _1993 ^ _1994;
    assign _1997 = _1995 ^ _1996;
    assign _1999 = _1997 ^ _1998;
    assign _2001 = _1999 ^ _2000;
    assign _2003 = _2001 ^ _2002;
    assign _2005 = _2003 ^ _2004;
    assign _2007 = _2005 ^ _2006;
    assign _5688 = f_w_rx_pin[1:1];
    assign _5687 = f_w_rx_op == _2861;
    assign _5689 = _5687 & _5688;
    assign _5684 = f_w_rx_pin[2:2];
    assign _5683 = f_w_rx_op == _2940;
    assign _5685 = _5683 & _5684;
    assign _5690 = _5685 | _5689;
    assign _5691 = _2635 & _5690;
    assign _5692 = _554 | _5691;
    assign _5749 = _5692 ? _600 : _2008;
    assign _254 = _5749;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1989 <= _600;
        else
            _1989 <= _254;
    end
    assign _2008 = _1989 ^ _2007;
    assign _1985 = f_rx_sr[7:7];
    assign _1983 = f_rx_sr[6:6];
    assign _1981 = f_rx_sr[5:5];
    assign _1979 = f_rx_sr[4:4];
    assign _1977 = f_rx_sr[3:3];
    assign _1975 = f_rx_sr[2:2];
    assign _1973 = f_rx_sr[1:1];
    assign _1972 = f_rx_sr[0:0];
    assign _1974 = _1972 ^ _1973;
    assign _1976 = _1974 ^ _1975;
    assign _1978 = _1976 ^ _1977;
    assign _1980 = _1978 ^ _1979;
    assign _1982 = _1980 ^ _1981;
    assign _1984 = _1982 ^ _1983;
    assign _1986 = _1984 ^ _1985;
    assign _256 = host_par_run;
    assign f_flag6 = _256 ? _2008 : _1986;
    assign _5787 = f_rx_used + _6950;
    assign _5785 = f_rx_used - _6950;
    assign _5788 = _4122 ? _5787 : _5785;
    assign _5781 = f_rx_rc - _6950;
    assign _5782 = _4136 ? _5781 : f_rx_rc;
    assign _5777 = ~ _305;
    assign _5771 = ~ f_eng_push;
    assign _5772 = _5459 & _5771;
    assign _5760 = _5459 & f_eng_push;
    assign _5759 = _5758 | _5459;
    assign _5761 = _2680 ? _5760 : _5759;
    assign _5754 = ~ _2680;
    assign _5755 = _5754 & _5459;
    assign _5762 = f_eng_wait ? _5761 : _5755;
    assign _5751 = ~ f_eng_push;
    assign _5750 = ~ f_eng_wait;
    assign _5752 = _5750 & _5751;
    assign _5753 = _305 | _5752;
    assign _5764 = _5753 ? _600 : _5762;
    assign _257 = _5764;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5758 <= _600;
        else
            _5758 <= _257;
    end
    assign _5773 = _5758 | _5772;
    assign _5770 = f_eng_wait & _2680;
    assign _5774 = _5770 & _5773;
    assign _5767 = ~ f_eng_push;
    assign _5768 = _5767 | _2680;
    assign _5455 = f_w_rx_pin[1:1];
    assign _5453 = ~ f_entry_now;
    assign _5454 = _2653 & _5453;
    assign _5456 = _5454 & _5455;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5459 <= _600;
        else
            _5459 <= _5456;
    end
    assign _5765 = ~ f_eng_wait;
    assign _5766 = _5765 & _5459;
    assign _5769 = _5766 & _5768;
    assign _5775 = _5769 | _5774;
    assign _258 = _5775;
    assign _5778 = _258 & _5777;
    assign _5776 = ~ _303;
    assign _5779 = _5776 | _5778;
    assign _5790 = _5779 ? _5789 : _5782;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5793 <= _1505;
        else
            _5793 <= _5790;
    end
    assign f_rx_rc = _5793;
    assign _4118 = f_rx_rc == _1505;
    assign _4135 = ~ _4118;
    assign _261 = host_rx_pop;
    assign _4136 = _261 & _4135;
    assign _4121 = ~ _305;
    assign _4119 = ~ _1318;
    assign _5800 = ~ _5799;
    assign _5796 = f_eng_wait | f_eng_push;
    assign _5794 = _1350 | _1444;
    assign _5795 = _1316 | _5794;
    assign _5797 = _5795 | _5796;
    assign _5801 = _5797 & _5800;
    assign f_rx_push = _5801;
    assign _4120 = f_rx_push & _4119;
    assign _4122 = _4120 & _4121;
    assign _5783 = _4122 ^ _4136;
    assign _5789 = _5783 ? _5788 : f_rx_used;
    assign _5802 = _305 ? _5782 : _5789;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5805 <= _1505;
        else
            _5805 <= _5802;
    end
    assign f_rx_used = _5805;
    assign _1318 = f_rx_used == _2856;
    assign _1969 = f_rx_sr[0:0];
    assign _5825 = f_tx_sr[7:1];
    assign _5826 = { vdd,
                     _5825 };
    assign _5821 = f_tx_sr[7:4];
    assign _5822 = { _5931,
                     _5821 };
    assign _5818 = f_tx_sr[7:2];
    assign _5819 = { _2861,
                     _5818 };
    assign _5815 = f_tx_sr[7:1];
    assign _5816 = { vdd,
                     _5815 };
    assign _4383 = f_w_rx_pin[1:0];
    assign _4381 = f_w_rx_op == _2940;
    assign _4384 = _4381 ? _4383 : _2940;
    always @* begin
        case (_4384)
        0:
            _5824 = _5816;
        1:
            _5824 = _5819;
        2:
            _5824 = _5822;
        default:
            _5824 = _1339;
        endcase
    end
    assign _5827 = f_entry_now ? _5826 : _5824;
    assign _5813 = _5272[7:7];
    assign _5812 = _5272[6:6];
    assign _5811 = _5272[5:5];
    assign _5810 = _5272[4:4];
    assign _5809 = _5272[3:3];
    assign _5808 = _5272[2:2];
    assign _5807 = _5272[1:1];
    assign _5806 = _5272[0:0];
    assign _5814 = { _5806,
                     _5807,
                     _5808,
                     _5809,
                     _5810,
                     _5811,
                     _5812,
                     _5813 };
    assign _5272 = f_tx_empty ? _1339 : _5006;
    always @* begin
        case (f_a_tx_op)
        0:
            _5828 = f_tx_sr;
        1:
            _5828 = _5272;
        2:
            _5828 = _5814;
        default:
            _5828 = _5827;
        endcase
    end
    assign _5829 = f_act_en ? _5828 : f_tx_sr;
    assign _264 = _5829;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tx_sr <= _627;
        else
            f_tx_sr <= _264;
    end
    assign _1965 = f_tx_sr[0:0];
    assign _266 = host_cnt_b;
    assign _5842 = _615 + _1343;
    assign _268 = host_cnt_a;
    assign _270 = host_cnt_updown;
    assign _5843 = _270 ? _5842 : _268;
    assign _5840 = _615 - _1343;
    assign _5836 = _1618[30:29];
    assign _5835 = _1611[30:29];
    assign _5837 = _1508 ? _5836 : _5835;
    assign _5833 = _2117[99:98];
    assign _5832 = _2111[99:98];
    assign _5831 = _2105[99:98];
    assign _5830 = _1537[99:98];
    always @* begin
        case (f_winner)
        0:
            _5834 = _5830;
        1:
            _5834 = _5831;
        2:
            _5834 = _5832;
        default:
            _5834 = _5833;
        endcase
    end
    assign _5838 = f_entry_now ? _5837 : _5834;
    always @* begin
        case (_5838)
        0:
            _5844 = _615;
        1:
            _5844 = _5840;
        2:
            _5844 = _5843;
        default:
            _5844 = _266;
        endcase
    end
    assign _5845 = f_act_en ? _5844 : _615;
    assign _271 = _5845;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _615 <= _627;
        else
            _615 <= _271;
    end
    assign _1961 = _615 == _627;
    assign f_tx_head_mark = _5005[8:8];
    assign _5852 = ~ f_tx_empty;
    assign _5854 = _5852 & f_tx_head_mark;
    assign _5849 = f_a_tx_op == _3510;
    assign _5847 = f_a_tx_op == _2889;
    assign _5850 = _5847 | _5849;
    assign _5851 = f_act_en & _5850;
    assign _5855 = _5851 ? _5854 : f_tx_last;
    assign _272 = _5855;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_tx_last <= _600;
        else
            f_tx_last <= _272;
    end
    assign _1953 = _1537[62:62];
    assign _1952 = _1950 == _2852;
    assign _1954 = _1952 & _1953;
    assign _1958 = _1954 & f_tx_last;
    assign _1959 = ~ _1958;
    assign _1950 = _1537[61:58];
    always @* begin
        case (_1950)
        0:
            _2041 = _1959;
        1:
            _2041 = _1961;
        2:
            _2041 = _1965;
        3:
            _2041 = _1969;
        4:
            _2041 = f_tx_empty;
        5:
            _2041 = _1318;
        6:
            _2041 = f_flag6;
        7:
            _2041 = f_match_a;
        8:
            _2041 = _698;
        9:
            _2041 = _1214;
        10:
            _2041 = _1217;
        11:
            _2041 = _1220;
        12:
            _2041 = _977;
        13:
            _2041 = f_flag13;
        14:
            _2041 = _2035;
        default:
            _2041 = f_flag15;
        endcase
    end
    assign _2042 = _2041 ^ _1953;
    assign _4751 = _4733 & _2042;
    assign _4753 = _4751 | _4752;
    assign _4755 = _4753 | _4754;
    assign _4757 = _4755 | _4756;
    assign _4772 = _4757 ? _4771 : _4764;
    assign _5856 = _4776 ? _4772 : f_pf_loc;
    assign _273 = _5856;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pf_loc <= _1505;
        else
            f_pf_loc <= _273;
    end
    assign _5918 = { f_pf_loc,
                     _5917 };
    assign _5916 = _5915[11:4];
    assign _5919 = _5893 ? _5918 : _5916;
    assign _5920 = f_store_we ? _218 : _5919;
    assign _5922 = f_sweeping ? _5921 : _5920;
    assign _5929 = f_fetch_rd ? _5928 : _5922;
    assign _6015 = _6014[_5929];
    always @(posedge _515) begin
        if (_6029)
            _6030 <= _6015;
    end
    assign _274 = _6030;
    assign _632 = _274[7:0];
    always @* begin
        case (_3316)
        0:
            _5914 = f_pkt_wa0;
        1:
            _5914 = f_pkt_wa1;
        2:
            _5914 = _5901;
        default:
            _5914 = _5901;
        endcase
    end
    assign _5911 = f_pkt_addr0[11:0];
    assign _6031 = f_pkt_addr0[11:0];
    assign _6032 = f_pkt_acc0 ? _6031 : f_pkt_wa0;
    assign _275 = _6032;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pkt_wa0 <= _2950;
        else
            f_pkt_wa0 <= _275;
    end
    assign _5912 = f_pkt_tx_req0 ? _5911 : f_pkt_wa0;
    assign _5905 = f_pkt_addr1[11:0];
    assign _6033 = f_pkt_addr1[11:0];
    assign _6034 = f_pkt_acc1 ? _6033 : f_pkt_wa1;
    assign _276 = _6034;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pkt_wa1 <= _2950;
        else
            f_pkt_wa1 <= _276;
    end
    assign _5906 = f_pkt_tx_req1 ? _5905 : f_pkt_wa1;
    assign _5160 = ~ f_sweeping;
    assign _278 = host_pkt_addr;
    assign _3232 = { gnd,
                     _278 };
    assign _3235 = _3232 < _3234;
    assign _3236 = _281 & _3235;
    assign _6038 = ~ _6037;
    assign _6039 = f_pkt_gh & _6038;
    assign _279 = _6039;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _625 <= _600;
        else
            _625 <= _279;
    end
    assign _6045 = _3316 == _3510;
    assign _6046 = f_rmw_go & _6045;
    assign _281 = host_pkt_we;
    assign _6040 = _5161 ? _281 : _6037;
    assign _282 = _6040;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6037 <= _600;
        else
            _6037 <= _282;
    end
    assign _6042 = ~ _6037;
    assign _6023 = f_pkt_tx_req1 | _5879;
    assign _6024 = ~ _6023;
    assign _6020 = f_pkt_tx_req0 | _5134;
    assign _6021 = ~ _6020;
    assign _6022 = _5117 & _6021;
    assign _6025 = _6022 & _6024;
    assign f_pkt_gh = _6025 & _5885;
    assign _6043 = f_pkt_gh & _6042;
    assign _6047 = _6043 | _6046;
    assign _6049 = _6047 ? _600 : _5885;
    assign _6051 = _5161 ? _602 : _6049;
    assign _6053 = f_spec_we ? _600 : _6051;
    assign _283 = _6053;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5885 <= _600;
        else
            _5885 <= _283;
    end
    assign _6054 = _5885 | _625;
    assign _284 = _6054;
    assign _3237 = _284 | _3236;
    assign _3238 = _286 & _3237;
    assign _5158 = ~ _3238;
    assign _286 = host_pkt_req;
    assign _5159 = _286 & _5158;
    assign _5161 = _5159 & _5160;
    assign _6055 = _5161 ? _278 : _5901;
    assign _287 = _6055;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5901 <= _2950;
        else
            _5901 <= _287;
    end
    assign _5907 = f_pkt_g1 ? _5906 : _5901;
    assign _5913 = f_pkt_g0 ? _5912 : _5907;
    assign _5915 = f_rmw_go ? _5914 : _5913;
    assign _6056 = _5915[3:0];
    assign _288 = _6056;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _631 <= _2852;
        else
            _631 <= _288;
    end
    always @* begin
        case (_631)
        0:
            _648 = _632;
        1:
            _648 = _633;
        2:
            _648 = _634;
        3:
            _648 = _635;
        4:
            _648 = _636;
        5:
            _648 = _637;
        6:
            _648 = _638;
        7:
            _648 = _639;
        8:
            _648 = _640;
        9:
            _648 = _641;
        10:
            _648 = _642;
        11:
            _648 = _643;
        12:
            _648 = _644;
        13:
            _648 = _645;
        14:
            _648 = _646;
        default:
            _648 = _647;
        endcase
    end
    assign _6060 = _5874 ? _648 : _6059;
    assign _289 = _6060;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6059 <= _627;
        else
            _6059 <= _289;
    end
    assign _290 = _6059;
    assign _4797 = ~ _423;
    assign _4798 = _407 & _4797;
    assign _5007 = _4798 ? _290 : _5006;
    assign _5009 = _3152 ? _1339 : _5007;
    assign _5010 = _3147 ? _5009 : g_byte;
    assign _6061 = g_data_left ? _5010 : g_byte;
    assign _6062 = _1167 ? g_byte : _6061;
    assign _6063 = _1423 ? _6062 : g_byte;
    assign _6064 = _1415 ? _6063 : g_byte;
    assign _6074 = _1137 ? _6073 : _6064;
    assign _291 = _6074;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_byte <= _627;
        else
            g_byte <= _291;
    end
    assign _6149 = _1350 ? _5153 : g_byte;
    assign _6082 = _6081 ? f_eng_d : _6079;
    assign _6080 = _6076 ? f_eng_d : _6079;
    assign _6083 = _2680 ? _6082 : _6080;
    assign _6084 = _305 ? _6079 : _6083;
    assign _292 = _6084;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6079 <= _627;
        else
            _6079 <= _292;
    end
    assign _5262 = f_rx_sr[0:0];
    assign _5264 = { _5262,
                     _3505 };
    assign _5260 = f_rx_sr[7:7];
    assign _5261 = { _3505,
                     _5260 };
    assign _5265 = f_rx_msb ? _5264 : _5261;
    assign _5255 = f_rx_sr[1:0];
    assign _5257 = { _5255,
                     _1505 };
    assign _5253 = f_rx_sr[7:6];
    assign _5254 = { _1505,
                     _5253 };
    assign _5258 = f_rx_msb ? _5257 : _5254;
    assign _5248 = f_rx_sr[2:0];
    assign _5250 = { _5248,
                     _3404 };
    assign _5246 = f_rx_sr[7:5];
    assign _5247 = { _3404,
                     _5246 };
    assign _5251 = f_rx_msb ? _5250 : _5247;
    assign _5241 = f_rx_sr[3:0];
    assign _5243 = { _5241,
                     _2852 };
    assign _5239 = f_rx_sr[7:4];
    assign _5240 = { _2852,
                     _5239 };
    assign _5244 = f_rx_msb ? _5243 : _5240;
    assign _5234 = f_rx_sr[4:0];
    assign _5236 = { _5234,
                     _881 };
    assign _5232 = f_rx_sr[7:3];
    assign _5233 = { _881,
                     _5232 };
    assign _5237 = f_rx_msb ? _5236 : _5233;
    assign _5227 = f_rx_sr[5:0];
    assign _5229 = { _5227,
                     _2940 };
    assign _5225 = f_rx_sr[7:2];
    assign _5226 = { _2940,
                     _5225 };
    assign _5230 = f_rx_msb ? _5229 : _5226;
    assign _5220 = f_rx_sr[6:0];
    assign _5222 = { _5220,
                     _600 };
    assign _5218 = f_rx_sr[7:1];
    assign _5219 = { _600,
                     _5218 };
    assign _5223 = f_rx_msb ? _5222 : _5219;
    assign _6088 = f_a_rx_op == _3510;
    assign _6090 = _6088 ? _602 : f_rx_msb;
    assign _6086 = f_a_rx_op == _2889;
    assign _6092 = _6086 ? _600 : _6090;
    assign _6093 = f_act_en ? _6092 : f_rx_msb;
    assign _293 = _6093;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_rx_msb <= _600;
        else
            f_rx_msb <= _293;
    end
    assign _5216 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5211 = f_rx_n[2:0];
    assign _5212 = _881 - _5211;
    always @* begin
        case (_5212)
        0:
            _5266 = _5216;
        1:
            _5266 = _5223;
        2:
            _5266 = _5230;
        3:
            _5266 = _5237;
        4:
            _5266 = _5244;
        5:
            _5266 = _5251;
        6:
            _5266 = _5258;
        default:
            _5266 = _5265;
        endcase
    end
    assign _6111 = _5744[3:0];
    assign _6110 = f_rx_sr[3:0];
    assign _6112 = { _6110,
                     _6111 };
    assign _6108 = _5744[1:0];
    assign _6107 = f_rx_sr[5:0];
    assign _6109 = { _6107,
                     _6108 };
    assign _6105 = _5744[0:0];
    assign _6104 = f_rx_sr[6:0];
    assign _6106 = { _6104,
                     _6105 };
    always @* begin
        case (_5738)
        0:
            _6113 = _6106;
        1:
            _6113 = _6109;
        2:
            _6113 = _6112;
        default:
            _6113 = _5744;
        endcase
    end
    assign _6101 = f_rx_sr[7:4];
    assign _6100 = _5744[3:0];
    assign _6102 = { _6100,
                     _6101 };
    assign _6098 = f_rx_sr[7:2];
    assign _6097 = _5744[1:0];
    assign _6099 = { _6097,
                     _6098 };
    assign _6095 = f_rx_sr[7:1];
    always @* begin
        case (_5738)
        0:
            _5743 = _1343;
        1:
            _5743 = _4386;
        2:
            _5743 = _4387;
        default:
            _5743 = _1339;
        endcase
    end
    assign _5726 = _5724[7:4];
    assign _5727 = { _2852,
                     _5726 };
    assign _5722 = _5720[7:2];
    assign _5723 = { _2940,
                     _5722 };
    assign _5718 = _5716[7:1];
    assign _5719 = { _600,
                     _5718 };
    assign _295 = host_rx_inv;
    assign _5713 = { _295,
                     _295 };
    assign _5714 = { _5713,
                     _5713 };
    assign _5715 = { _5714,
                     _5714 };
    assign _5716 = f_pins_s ^ _5715;
    assign _5712 = _5709[0:0];
    assign _5720 = _5712 ? _5719 : _5716;
    assign _5711 = _5709[1:1];
    assign _5724 = _5711 ? _5723 : _5720;
    assign _5710 = _5709[2:2];
    assign _5728 = _5710 ? _5727 : _5724;
    assign _5744 = _5728 & _5743;
    assign _6094 = _5744[0:0];
    assign _6096 = { _6094,
                     _6095 };
    always @* begin
        case (_5738)
        0:
            _6103 = _6096;
        1:
            _6103 = _6099;
        2:
            _6103 = _6102;
        default:
            _6103 = _5744;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6114 = f_rx_sr;
        1:
            _6114 = _6103;
        2:
            _6114 = _6113;
        default:
            _6114 = f_rx_sr;
        endcase
    end
    assign _6115 = f_act_en ? _6114 : f_rx_sr;
    assign _296 = _6115;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_rx_sr <= _627;
        else
            f_rx_sr <= _296;
    end
    assign _5267 = f_partial ? _5266 : f_rx_sr;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_eng_d <= _627;
        else
            f_eng_d <= _5267;
    end
    assign _6081 = f_eng_wait & f_eng_push;
    assign _6144 = _6081 ? f_eng_wait : _600;
    assign _6075 = ~ f_eng_wait;
    assign _6076 = _6075 & f_eng_push;
    assign _6142 = _6076 ? _602 : f_eng_wait;
    assign _6131 = _6129[3:0];
    assign _5736 = _298[4:3];
    assign _298 = host_rx_group;
    assign _5733 = _298[2:0];
    assign _5709 = _5708[2:0];
    assign _5734 = _5709 == _5733;
    assign _5737 = _5734 ? _5736 : _2940;
    assign _5707 = _300[39:35];
    assign _5706 = _300[34:30];
    assign _5705 = _300[29:25];
    assign _5704 = _300[24:20];
    assign _5703 = _300[19:15];
    assign _5702 = _300[14:10];
    assign _5701 = _300[9:5];
    assign _300 = host_rx_map;
    assign _5700 = _300[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5708 = _5700;
        1:
            _5708 = _5701;
        2:
            _5708 = _5702;
        3:
            _5708 = _5703;
        4:
            _5708 = _5704;
        5:
            _5708 = _5705;
        6:
            _5708 = _5706;
        default:
            _5708 = _5707;
        endcase
    end
    assign _5729 = _5708[4:3];
    assign _5731 = _5729 == _2940;
    assign _5732 = ~ _5731;
    assign _5738 = _5732 ? _5729 : _5737;
    always @* begin
        case (_5738)
        0:
            _6128 = _3406;
        1:
            _6128 = _4154;
        2:
            _6128 = _4166;
        default:
            _6128 = _4190;
        endcase
    end
    assign _6123 = { gnd,
                     f_rx_n };
    assign _6129 = _6123 + _6128;
    assign _6130 = _4190 < _6129;
    assign _6133 = _6130 ? _2697 : _6131;
    assign _6119 = f_a_rx_op == _2861;
    assign _6121 = _6119 ? _2852 : f_rx_n;
    assign _6117 = f_a_rx_op == _3510;
    assign _6134 = _6117 ? _6133 : _6121;
    assign _6116 = f_a_rx_op == _2889;
    assign _6135 = _6116 ? _6133 : _6134;
    assign _6136 = f_act_en ? _6135 : f_rx_n;
    assign _301 = _6136;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_rx_n <= _2852;
        else
            f_rx_n <= _301;
    end
    assign _2667 = f_rx_n == _2852;
    assign _2668 = ~ _2667;
    assign _2658 = _2117[102:100];
    assign _2657 = _2111[102:100];
    assign _2656 = _2105[102:100];
    assign _2655 = _1537[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2655;
        1:
            f_w_rx_pin = _2656;
        2:
            f_w_rx_pin = _2657;
        default:
            f_w_rx_pin = _2658;
        endcase
    end
    assign _2660 = f_w_rx_pin[0:0];
    assign _2654 = ~ f_entry_now;
    assign f_partial = _2654 & _2660;
    assign _2662 = ~ f_partial;
    assign _2669 = _2662 | _2668;
    assign _2647 = _2117[97:96];
    assign _2646 = _2111[97:96];
    assign _2645 = _2105[97:96];
    assign _2644 = _1537[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2644;
        1:
            f_w_rx_op = _2645;
        2:
            f_w_rx_op = _2646;
        default:
            f_w_rx_op = _2647;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2940 : f_w_rx_op;
    assign _2652 = f_a_rx_op == _2861;
    assign _2653 = f_act_en & _2652;
    assign _2670 = _2653 & _2669;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_eng_push <= _600;
        else
            f_eng_push <= _2670;
    end
    assign _2679 = f_eng_wait | f_eng_push;
    assign _2676 = _1350 | _1444;
    assign _2677 = ~ _2676;
    assign _2675 = ~ _1316;
    assign _2678 = _2675 & _2677;
    assign _2680 = _2678 & _2679;
    assign _6145 = _2680 ? _6144 : _6142;
    assign _303 = host_rx_commit;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6139 <= _600;
        else
            _6139 <= f_viol_now;
    end
    assign _304 = _6139;
    assign _6140 = _304 & _303;
    assign _305 = _6140;
    assign _6147 = _305 ? _600 : _6145;
    assign _306 = _6147;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_eng_wait <= _600;
        else
            f_eng_wait <= _306;
    end
    assign _6148 = f_eng_wait ? _6079 : f_eng_d;
    assign _6150 = _1448 ? _6149 : _6148;
    assign _6151 = _1316 ? g_byte_0 : _6150;
    assign _307 = _6151;
    assign _308 = _307;
    assign _4803 = { gnd,
                     _308 };
    assign _310 = host_tx_data;
    assign _312 = host_tx_mark;
    assign _4802 = { _312,
                     _310 };
    assign _4804 = _428 ? _4803 : _4802;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4818 <= _1642;
        else
            if (_4817)
                _4818 <= _4804;
    end
    assign _6157 = _4801 + _3406;
    assign _6154 = ~ f_tx_empty;
    assign _3174 = ~ _423;
    assign _3175 = _407 & _3174;
    assign _3176 = ~ _3175;
    assign _3177 = _3173 & _3176;
    assign _3167 = ~ _489;
    assign _3168 = _491 & _3167;
    assign _3169 = ~ _3168;
    assign _3170 = _3166 & _3169;
    assign _3178 = _3170 | _3177;
    assign _3128 = f_a_tx_op == _3510;
    assign _3122 = _1618[28:27];
    assign _3121 = _1611[28:27];
    assign _3123 = _1508 ? _3122 : _3121;
    assign _3119 = _2117[95:94];
    assign _3118 = _2111[95:94];
    assign _3117 = _2105[95:94];
    assign _3116 = _1537[95:94];
    always @* begin
        case (f_winner)
        0:
            _3120 = _3116;
        1:
            _3120 = _3117;
        2:
            _3120 = _3118;
        default:
            _3120 = _3119;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3123 : _3120;
    assign _3126 = f_a_tx_op == _2889;
    assign _3129 = _3126 | _3128;
    assign _6152 = f_act_en & _3129;
    assign _6153 = _6152 | _3178;
    assign _313 = _6153;
    assign _6155 = _313 & _6154;
    assign _6158 = _6155 ? _6157 : _4801;
    assign _314 = _6158;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4801 <= _3404;
        else
            _4801 <= _314;
    end
    always @* begin
        case (_4801)
        0:
            _5005 = _4818;
        1:
            _5005 = _4824;
        2:
            _5005 = _4830;
        3:
            _5005 = _4836;
        4:
            _5005 = _4842;
        5:
            _5005 = _4848;
        6:
            _5005 = _4854;
        7:
            _5005 = _4860;
        8:
            _5005 = _4866;
        9:
            _5005 = _4872;
        10:
            _5005 = _4878;
        11:
            _5005 = _4884;
        12:
            _5005 = _4890;
        13:
            _5005 = _4896;
        14:
            _5005 = _4902;
        15:
            _5005 = _4908;
        16:
            _5005 = _4914;
        17:
            _5005 = _4920;
        18:
            _5005 = _4926;
        19:
            _5005 = _4932;
        20:
            _5005 = _4938;
        21:
            _5005 = _4944;
        22:
            _5005 = _4950;
        23:
            _5005 = _4956;
        24:
            _5005 = _4962;
        25:
            _5005 = _4968;
        26:
            _5005 = _4974;
        27:
            _5005 = _4980;
        28:
            _5005 = _4986;
        29:
            _5005 = _4992;
        30:
            _5005 = _4998;
        default:
            _5005 = _5004;
        endcase
    end
    assign _5006 = _5005[7:0];
    assign _5072 = ~ _489;
    assign _5073 = _491 & _5072;
    assign _5074 = _5073 ? _204 : _5006;
    assign _5076 = _3141 ? _1339 : _5074;
    assign _6165 = g_byte_0[7:1];
    assign _6166 = { _912,
                     _6165 };
    assign _6163 = g_byte_0[6:0];
    assign _6164 = { _6163,
                     _912 };
    assign _6167 = _317 ? _6166 : _6164;
    assign _6168 = _1252 ? _6167 : _6162;
    assign _6169 = _1243 ? _6168 : _6162;
    assign _6170 = _1223 ? _6169 : _6162;
    assign _6171 = _921 ? _6162 : _6170;
    assign _6159 = g_data_left_0 ? _5077 : g_byte_0;
    assign _6160 = _894 ? g_byte_0 : _6159;
    assign _6161 = _1295 ? _6160 : g_byte_0;
    assign _6162 = _1287 ? _6161 : g_byte_0;
    assign _6172 = _864 ? _6171 : _6162;
    assign _315 = _6172;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_byte_0 <= _627;
        else
            g_byte_0 <= _315;
    end
    assign _5077 = _3136 ? _5076 : g_byte_0;
    assign _5078 = _5077[0:0];
    assign _5086 = { _5078,
                     _5079,
                     _5080,
                     _5081,
                     _5082,
                     _5083,
                     _5084,
                     _5085 };
    assign _317 = host_lane0_lsb_first;
    assign _5087 = _317 ? _5077 : _5086;
    assign _5088 = _5087[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5096 = _5088;
        1:
            _5096 = _5089;
        2:
            _5096 = _5090;
        3:
            _5096 = _5091;
        4:
            _5096 = _5092;
        5:
            _5096 = _5093;
        6:
            _5096 = _5094;
        default:
            _5096 = _5095;
        endcase
    end
    assign _319 = host_lane0_crc_inv;
    assign _321 = host_lane0_init;
    assign _6208 = g_crc_0[30:0];
    assign _6210 = { _6208,
                     _600 };
    assign _6201 = g_crc_0[31:31];
    assign _6202 = _912 ^ _6201;
    assign _6204 = _6202 ? _323 : _2934;
    assign _6198 = g_crc_0[30:0];
    assign _6200 = { _6198,
                     _600 };
    assign _6205 = _6200 ^ _6204;
    assign _6194 = g_cnt_0[5:0];
    assign _6195 = _6194 < _439;
    assign _6196 = ~ _6195;
    assign _6189 = g_cnt_0[15:6];
    assign _6191 = _6189 == _3451;
    assign _6192 = ~ _6191;
    assign _6188 = ~ _467;
    assign _6193 = _6188 | _6192;
    assign _6197 = _6193 | _6196;
    assign _6206 = _6197 ? _6205 : _6187;
    assign _6207 = _1243 ? _6206 : _6187;
    assign _6211 = _5643 ? _6210 : _6207;
    assign _6212 = _1223 ? _6211 : _6187;
    assign _6213 = _921 ? _6187 : _6212;
    assign _323 = host_lane0_poly;
    assign _6179 = g_crc_0[31:31];
    assign _6180 = _5098 ^ _6179;
    assign _6182 = _6180 ? _323 : _2934;
    assign _6176 = g_crc_0[30:0];
    assign _6178 = { _6176,
                     _600 };
    assign _6183 = _6178 ^ _6182;
    assign _6173 = g_crc_0[30:0];
    assign _6175 = { _6173,
                     _600 };
    assign _6184 = g_data_left_0 ? _6183 : _6175;
    assign _6185 = _894 ? g_crc_0 : _6184;
    assign _6186 = _1295 ? _6185 : g_crc_0;
    assign _6187 = _1287 ? _6186 : g_crc_0;
    assign _6214 = _864 ? _6213 : _6187;
    assign _6215 = _654 ? _321 : _6214;
    assign _6217 = _652 ? _2934 : _6215;
    assign _324 = _6217;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_crc_0 <= _2934;
        else
            g_crc_0 <= _324;
    end
    assign _5067 = g_crc_0[31:31];
    assign _5068 = _5067 ^ _319;
    assign _5097 = g_data_left_0 ? _5096 : _5068;
    assign _5098 = _894 ? _918 : _5097;
    always @* begin
        case (_478)
        0:
            _6230 = _5098;
        1:
            _6230 = _6228;
        2:
            _6230 = _6229;
        default:
            _6230 = _5098;
        endcase
    end
    assign _6231 = _1295 ? _6230 : _602;
    assign _6232 = _1287 ? _6231 : f_lane0_out;
    assign _860 = f_strobes[7:7];
    assign _859 = f_strobes[6:6];
    assign _858 = f_strobes[5:5];
    assign _857 = f_strobes[4:4];
    assign _856 = f_strobes[3:3];
    assign _855 = f_strobes[2:2];
    assign _854 = f_strobes[1:1];
    assign _853 = f_strobes[0:0];
    assign _326 = host_lane0_samp_dly;
    always @* begin
        case (_326)
        0:
            f_samp0 = _853;
        1:
            f_samp0 = _854;
        2:
            f_samp0 = _855;
        3:
            f_samp0 = _856;
        4:
            f_samp0 = _857;
        5:
            f_samp0 = _858;
        6:
            f_samp0 = _859;
        default:
            f_samp0 = _860;
        endcase
    end
    assign _847 = ~ _841;
    assign _848 = _844 & _847;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _844 <= _600;
        else
            _844 <= _841;
    end
    assign _845 = ~ _844;
    assign _837 = _572[7:7];
    assign _836 = _572[6:6];
    assign _835 = _572[5:5];
    assign _834 = _572[4:4];
    assign _833 = _572[3:3];
    assign _832 = _572[2:2];
    assign _831 = _572[1:1];
    assign _830 = _572[0:0];
    assign _328 = host_lane0_clk_pin;
    always @* begin
        case (_328)
        0:
            _838 = _830;
        1:
            _838 = _831;
        2:
            _838 = _832;
        3:
            _838 = _833;
        4:
            _838 = _834;
        5:
            _838 = _835;
        6:
            _838 = _836;
        default:
            _838 = _837;
        endcase
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _841 <= _600;
        else
            _841 <= _838;
    end
    assign _846 = _841 & _845;
    assign _330 = host_lane0_clk_edge;
    assign _849 = _330 ? _848 : _846;
    assign _862 = _661 ? f_samp0 : _849;
    assign _1282 = g_ph_0 == _2618;
    assign _1279 = ~ _805;
    assign _1278 = ~ _799;
    assign _1280 = _1278 & _1279;
    assign _1283 = _1280 & _1282;
    assign _1284 = _695 ? vdd : _1283;
    assign _1277 = ~ _689;
    assign _1285 = _1277 & _1284;
    assign _1286 = _662 ? _862 : _1285;
    assign _6224 = ~ _1286;
    assign _6221 = _478 == _3510;
    assign _6218 = ~ _489;
    assign _6219 = _659 & _6218;
    assign _6222 = _6219 & _6221;
    assign _6223 = _6222 & _863;
    assign _6225 = _6223 & _6224;
    assign _6233 = _6225 ? _5063 : _6232;
    assign _6235 = _879 ? _602 : _6233;
    assign _6237 = _1266 ? _602 : _6235;
    assign _6239 = _654 ? _602 : _6237;
    assign _6241 = _652 ? _602 : _6239;
    assign _331 = _6241;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _331;
    end
    assign _877 = _674 == f_lane0_out;
    assign _878 = ~ _877;
    assign _871 = _478 == _3510;
    assign _872 = ~ _871;
    assign _868 = ~ _484;
    assign _333 = host_lane0_readback;
    assign _865 = ~ _489;
    assign _866 = _659 & _865;
    assign _867 = _866 & _333;
    assign _869 = _867 & _868;
    assign _873 = _869 & _872;
    assign _874 = _873 & _863;
    assign _879 = _874 & _878;
    assign _4434 = _879 | _1266;
    assign _4435 = _4434 | _654;
    assign _4436 = _4435 | _652;
    assign _6244 = _4436 ? _600 : _6242;
    assign _334 = _6244;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_ck_slot_0 <= _600;
        else
            g_ck_slot_0 <= _334;
    end
    assign _4439 = ~ _484;
    assign _336 = host_lane0_ck_en;
    assign _4437 = ~ _489;
    assign _4438 = _4437 & _336;
    assign _4440 = _4438 & _4439;
    assign _4442 = _4440 & _659;
    assign _4446 = _4442 & g_ck_slot_0;
    assign _4447 = _4446 & _863;
    assign f_strobe0 = _4447 & _4448;
    assign _6245 = f_strobe0 | f_strobe1;
    assign _337 = _6245;
    assign _6259 = f_strobes[6:0];
    assign _6260 = { _6259,
                     _337 };
    assign _6254 = f_lane_cmd == _3244;
    assign _6255 = _6254 & _423;
    assign _6256 = _6255 & _415;
    assign _6250 = f_lane_cmd == _922;
    assign _6251 = _6250 & _489;
    assign _6252 = _6251 & _482;
    assign _6257 = _6252 | _6256;
    assign _6247 = f_lane_cmd == _884;
    assign _6248 = _6247 | _523;
    assign _6258 = _6248 | _6257;
    assign _338 = _6258;
    assign _6262 = _338 ? _627 : _6260;
    assign _339 = _6262;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_strobes <= _627;
        else
            f_strobes <= _339;
    end
    assign _1126 = f_strobes[0:0];
    assign _341 = host_lane1_samp_dly;
    always @* begin
        case (_341)
        0:
            f_samp1 = _1126;
        1:
            f_samp1 = _1127;
        2:
            f_samp1 = _1128;
        3:
            f_samp1 = _1129;
        4:
            f_samp1 = _1130;
        5:
            f_samp1 = _1131;
        6:
            f_samp1 = _1132;
        default:
            f_samp1 = _1133;
        endcase
    end
    assign _1123 = ~ _1117;
    assign _1124 = _1120 & _1123;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1120 <= _600;
        else
            _1120 <= _1117;
    end
    assign _1121 = ~ _1120;
    assign _1113 = _572[7:7];
    assign _1112 = _572[6:6];
    assign _1111 = _572[5:5];
    assign _1110 = _572[4:4];
    assign _1109 = _572[3:3];
    assign _1108 = _572[2:2];
    assign _1107 = _572[1:1];
    assign _1106 = _572[0:0];
    assign _343 = host_lane1_clk_pin;
    always @* begin
        case (_343)
        0:
            _1114 = _1106;
        1:
            _1114 = _1107;
        2:
            _1114 = _1108;
        3:
            _1114 = _1109;
        4:
            _1114 = _1110;
        5:
            _1114 = _1111;
        6:
            _1114 = _1112;
        default:
            _1114 = _1113;
        endcase
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1117 <= _600;
        else
            _1117 <= _1114;
    end
    assign _1122 = _1117 & _1121;
    assign _345 = host_lane1_clk_edge;
    assign _1125 = _345 ? _1124 : _1122;
    assign _1135 = _940 ? f_samp1 : _1125;
    assign _1410 = g_ph == _2618;
    assign _1407 = ~ _1081;
    assign _1406 = ~ _1075;
    assign _1408 = _1406 & _1407;
    assign _1411 = _1408 & _1410;
    assign _1412 = _974 ? vdd : _1411;
    assign _1405 = ~ _968;
    assign _1413 = _1405 & _1412;
    assign _1414 = _941 ? _1135 : _1413;
    assign _1403 = ~ _423;
    assign _6521 = ~ _3331;
    assign _5878 = _407 & _423;
    assign _5879 = _5878 & f_pkt_wv1;
    assign _3329 = f_pkt_addr1 < _3234;
    assign _3330 = ~ _3329;
    assign _3324 = { gnd,
                     _618 };
    assign _347 = host_pkt1_start;
    assign _3323 = { gnd,
                     _347 };
    assign f_pkt_addr1 = _3323 + _3324;
    assign _3326 = f_pkt_addr1[12:12];
    assign _3327 = ~ _3326;
    assign _349 = host_pkt1_len;
    assign _6275 = 12'b000000000001;
    assign _6276 = _618 + _6275;
    assign _6273 = _618 + _6275;
    assign _6271 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6274 = _6271 ? _6273 : _618;
    assign _3318 = _3316 == _2889;
    assign f_pkt_wr1 = f_rmw_go & _3318;
    assign _6264 = f_pkt_wr1 ? _600 : f_pkt_wv1;
    assign _6266 = f_pkt_acc1 ? _602 : _6264;
    assign _6268 = f_spec_we ? _600 : _6266;
    assign _350 = _6268;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pkt_wv1 <= _600;
        else
            f_pkt_wv1 <= _350;
    end
    assign _3294 = ~ f_pkt_wv1;
    assign _3320 = _3294 | f_pkt_wr1;
    assign _3289 = _407 & _423;
    assign f_pkt_push1 = _1441 & _3289;
    assign _3321 = f_pkt_push1 & _3320;
    assign f_pkt_acc1 = _3321 & _3331;
    assign _6277 = f_pkt_acc1 ? _6276 : _6274;
    assign _6279 = _6270 ? _2950 : _6277;
    assign _351 = _6279;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _618 <= _2950;
        else
            _618 <= _351;
    end
    assign _3322 = _618 < _349;
    assign _3328 = _3322 & _3327;
    assign _3331 = _3328 & _3330;
    assign _5875 = ~ _5874;
    assign _5870 = ~ _5869;
    assign _3190 = _971 | _938;
    assign _6287 = _6270 ? _602 : _5864;
    assign _6289 = _6285 ? _600 : _6287;
    assign _352 = _6289;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5864 <= _600;
        else
            _5864 <= _352;
    end
    assign _5860 = ~ _423;
    assign _5861 = _407 & _5860;
    assign _5865 = _5861 & _5864;
    assign _5866 = _5865 & _3190;
    assign _5871 = _5866 & _5870;
    assign _5876 = _5871 & _5875;
    assign f_pkt_tx_req1 = _5876 & _3331;
    assign _5897 = f_pkt_tx_req1 | _5879;
    assign _6313 = f_pkt_wr0 ? _600 : f_pkt_wv0;
    assign _544 = 7'b1000000;
    assign _6293 = _544 < _354;
    assign _354 = host_spec_locs;
    assign _6291 = _354 == _3505;
    assign _6294 = _6291 | _6293;
    assign _6296 = _6294 ? _544 : _354;
    assign _6297 = f_spec_we ? _6296 : _546;
    assign _355 = _6297;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _546 <= _544;
        else
            _546 <= _355;
    end
    assign _3234 = { _546,
                     _1505 };
    assign _3353 = f_pkt_addr0 < _3234;
    assign _3354 = ~ _3353;
    assign _3348 = { gnd,
                     _621 };
    assign _357 = host_pkt0_start;
    assign _3347 = { gnd,
                     _357 };
    assign f_pkt_addr0 = _3347 + _3348;
    assign _3350 = f_pkt_addr0[12:12];
    assign _3351 = ~ _3350;
    assign _359 = host_pkt0_len;
    assign _6303 = _621 + _6275;
    assign _6300 = _621 + _6275;
    assign _6298 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6301 = _6298 ? _6300 : _621;
    assign _6304 = f_pkt_acc0 ? _6303 : _6301;
    assign _6306 = _5114 ? _2950 : _6304;
    assign _360 = _6306;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _621 <= _2950;
        else
            _621 <= _360;
    end
    assign _3346 = _621 < _359;
    assign _3352 = _3346 & _3351;
    assign _3355 = _3352 & _3354;
    assign _6309 = f_pkt_g1 ? _2889 : _3510;
    assign _6311 = f_pkt_g0 ? _2940 : _6309;
    assign _361 = _6311;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3316 <= _2940;
        else
            _3316 <= _361;
    end
    assign _3342 = _3316 == _2940;
    assign _3312 = ~ _3311;
    assign f_rmw_go = _3297 & _3312;
    assign f_pkt_wr0 = f_rmw_go & _3342;
    assign _3340 = ~ f_pkt_wv0;
    assign _3344 = _3340 | f_pkt_wr0;
    assign _3335 = _491 & _489;
    assign f_pkt_push0 = _1313 & _3335;
    assign _3345 = f_pkt_push0 & _3344;
    assign f_pkt_acc0 = _3345 & _3355;
    assign _6315 = f_pkt_acc0 ? _602 : _6313;
    assign _6317 = f_spec_we ? _600 : _6315;
    assign _362 = _6317;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pkt_wv0 <= _600;
        else
            f_pkt_wv0 <= _362;
    end
    assign _5133 = _491 & _489;
    assign _5134 = _5133 & f_pkt_wv0;
    assign _5894 = f_pkt_tx_req0 | _5134;
    assign _5895 = ~ _5894;
    assign _5896 = _5117 & _5895;
    assign f_pkt_g1 = _5896 & _5897;
    assign _6318 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6320 = _6270 ? _600 : _6318;
    assign _6322 = _6285 ? _600 : _6320;
    assign _363 = _6322;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5874 <= _600;
        else
            _5874 <= _363;
    end
    assign _6514 = _5874 ? _602 : _5869;
    assign _364 = _5869;
    assign _3151 = ~ _364;
    assign _3149 = ~ _423;
    assign _3150 = _407 & _3149;
    assign _3152 = _3150 ? _3151 : f_tx_empty;
    assign _3172 = ~ _3152;
    assign _6330 = g_bitpos + _922;
    assign _6331 = _1380 ? _6330 : _6328;
    assign _6332 = _1371 ? _6331 : _6328;
    assign _6333 = _1351 ? _6332 : _6328;
    assign _6334 = _1194 ? _6328 : _6333;
    assign _6324 = g_bitpos + _922;
    assign _6325 = g_data_left ? _6324 : g_bitpos;
    assign _6326 = _1167 ? g_bitpos : _6325;
    assign _6327 = _1423 ? _6326 : g_bitpos;
    assign _6328 = _1415 ? _6327 : g_bitpos;
    assign _6335 = _1137 ? _6334 : _6328;
    assign _6337 = _933 ? _881 : _6335;
    assign _365 = _6337;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_bitpos <= _881;
        else
            g_bitpos <= _365;
    end
    assign _3146 = g_bitpos == _881;
    assign _6353 = _6352 ? _6350 : g_lim;
    assign _6354 = g_len_cap ? _6353 : g_lim;
    assign _366 = _6354;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_lim <= _627;
        else
            g_lim <= _366;
    end
    assign _1368 = { _627,
                     g_lim };
    assign _368 = host_lane1_frame_bits;
    assign _6345 = g_sr[3:0];
    assign _370 = host_lane1_len_max;
    assign _6346 = _370 < _6345;
    assign _6347 = _6346 ? _370 : _6345;
    assign _6349 = { _600,
                     _6347,
                     _881 };
    assign _372 = host_lane1_skip;
    assign _6343 = { _2940,
                     _372 };
    assign _6350 = _6343 + _6349;
    assign _6351 = { _627,
                     _6350 };
    assign _6352 = _6351 < _368;
    assign _6375 = _6352 ? _602 : g_len_known;
    assign _374 = host_lane1_len_pos;
    assign _6361 = g_cnt[5:0];
    assign _6362 = _6361 == _374;
    assign _6357 = g_cnt[15:6];
    assign _6359 = _6357 == _3451;
    assign _6355 = ~ _400;
    assign _376 = host_lane1_len_en;
    assign _6356 = _376 & _6355;
    assign _6360 = _6356 & _6359;
    assign _6363 = _6360 & _6362;
    assign _6365 = _6363 ? _602 : g_len_cap;
    assign _6366 = _1371 ? _6365 : g_len_cap;
    assign _6367 = _1351 ? _6366 : g_len_cap;
    assign _6368 = _1194 ? g_len_cap : _6367;
    assign _6369 = _1137 ? _6368 : g_len_cap;
    assign _6371 = g_len_cap ? _600 : _6369;
    assign _6373 = _933 ? _600 : _6371;
    assign _377 = _6373;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_len_cap <= _600;
        else
            g_len_cap <= _377;
    end
    assign _6376 = g_len_cap ? _6375 : g_len_known;
    assign _6378 = _933 ? _600 : _6376;
    assign _378 = _6378;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_len_known <= _600;
        else
            g_len_known <= _378;
    end
    assign _1369 = g_len_known ? _1368 : _368;
    assign _6503 = g_cnt + _7111;
    assign _6504 = _1371 ? _6503 : _6501;
    assign _6505 = _1351 ? _6504 : _6501;
    assign _6506 = _1194 ? _6501 : _6505;
    assign _6497 = g_cnt + _7111;
    assign _6498 = g_data_left ? _6497 : g_cnt;
    assign _6499 = _1167 ? g_cnt : _6498;
    assign _380 = host_lane1_crc_width;
    assign _6488 = g_left - _6950;
    assign _5531 = ~ g_data_left;
    assign _382 = host_lane1_align;
    assign _6477 = _423 & _382;
    assign _384 = host_lane1_sync_mask;
    assign _386 = host_lane1_sync;
    assign _6380 = _417 == _2889;
    assign _6381 = _6380 ? _953 : g_prev;
    assign _6382 = _1137 ? _6381 : g_prev;
    assign _6384 = _933 ? _602 : _6382;
    assign _387 = _6384;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_prev <= vdd;
        else
            g_prev <= _387;
    end
    assign _1184 = _953 == g_prev;
    assign _6386 = _6385 ? _953 : _1180;
    assign _6387 = _1137 ? _1180 : _6386;
    assign _388 = _6387;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1180 <= _600;
        else
            _1180 <= _388;
    end
    assign _1176 = ~ _1055;
    assign _1054 = ~ g_slip;
    assign _1049 = _1046[17:0];
    assign _1045 = 19'b0000000000000000000;
    assign _1043 = _983 + _985;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1046 <= _1045;
        else
            _1046 <= _1043;
    end
    assign _1047 = _1046[18:18];
    assign _1048 = ~ _1047;
    assign _1050 = { _1048,
                     _1049 };
    assign _1041 = _1033[17:0];
    assign _1039 = _1033[18:18];
    assign _1040 = ~ _1039;
    assign _1042 = { _1040,
                     _1041 };
    assign _1051 = _1042 < _1050;
    assign _1036 = _1033[17:0];
    assign _1031 = ~ _1011;
    assign _1030 = ~ _1029;
    assign _1032 = _1030 & _1031;
    assign _1026 = { gnd,
                     g_ph };
    assign _1019 = g_ph == _2618;
    assign _1020 = { _1019,
                     _1019 };
    assign _1021 = { _1020,
                     _1020 };
    assign _1022 = { _1021,
                     _1021 };
    assign _1023 = { _1022,
                     _1022 };
    assign _1024 = { _1023,
                     _1019 };
    assign _1017 = { gnd,
                     _1016 };
    assign _1025 = _1017 | _1024;
    assign _1010 = ~ _1009;
    assign _6456 = ~ g_hoff;
    assign _6453 = _971 & _960;
    assign _6454 = _6453 & _962;
    assign _6455 = _6454 ? _1009 : g_hoff;
    assign _1077 = _1061 < g_ph;
    assign _1078 = ~ _1077;
    assign _1016 = g_ph - _7111;
    assign _6438 = g_ph + _7111;
    assign _6439 = _1081 ? _6438 : g_ph;
    assign _6440 = _1075 ? _1016 : _6439;
    assign _6442 = _974 ? _2618 : _6440;
    assign _6443 = _968 ? _1061 : _6442;
    assign _6445 = _6443 + _7111;
    assign _6421 = _6417 == _2570;
    assign _6413 = { gnd,
                     _396 };
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6416 <= _2570;
        else
            _6416 <= _6413;
    end
    assign _6408 = 17'b00000000000000001;
    assign _6407 = { gnd,
                     _396 };
    assign _6409 = _6407 - _6408;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6412 <= _2570;
        else
            _6412 <= _6409;
    end
    assign _390 = host_lane1_div_frac;
    assign _6425 = { gnd,
                     _390 };
    assign _6427 = _6426[7:0];
    assign _6428 = _6423 ? _6427 : _6396;
    assign _6429 = _6393 ? _6428 : _6396;
    assign _6431 = _933 ? _627 : _6429;
    assign _391 = _6431;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6396 <= _627;
        else
            _6396 <= _391;
    end
    assign _6424 = { gnd,
                     _6396 };
    assign _6426 = _6424 + _6425;
    assign _6432 = _6426[8:8];
    assign _6433 = _6423 ? _6432 : g_extra;
    assign _6434 = _6393 ? _6433 : g_extra;
    assign _6436 = _933 ? _600 : _6434;
    assign _392 = _6436;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_extra <= _600;
        else
            g_extra <= _392;
    end
    assign _6417 = g_extra ? _6416 : _6412;
    assign _6403 = { gnd,
                     g_ph };
    assign _6418 = _6403 == _6417;
    assign _1080 = _1055 & _1079;
    assign _1081 = _1080 & g_hoff;
    assign _6401 = ~ _1081;
    assign _1074 = ~ g_hoff;
    assign _1073 = _1055 & _1072;
    assign _1075 = _1073 & _1074;
    assign _6400 = ~ _1075;
    assign _6402 = _6400 & _6401;
    assign _6419 = _6402 & _6418;
    assign _972 = ~ _962;
    assign _973 = _971 | _972;
    assign _974 = _960 & _973;
    assign _6422 = _974 ? _6421 : _6419;
    assign _6398 = ~ _968;
    assign _6397 = ~ _941;
    assign _6399 = _6397 & _6398;
    assign _6423 = _6399 & _6422;
    assign _6447 = _6423 ? _2618 : _6445;
    assign _6392 = ~ _941;
    assign _6389 = _971 & _960;
    assign _6388 = _938 | _977;
    assign _6390 = _6388 | _6389;
    assign _6391 = _6390 | _1401;
    assign _6393 = _6391 & _6392;
    assign _6448 = _6393 ? _6447 : g_ph;
    assign _6450 = _933 ? _2618 : _6448;
    assign _393 = _6450;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_ph <= _2618;
        else
            g_ph <= _393;
    end
    assign _1076 = g_ph < _1061;
    assign _1004 = _720[7:7];
    assign _1003 = _720[6:6];
    assign _1002 = _720[5:5];
    assign _1001 = _720[4:4];
    assign _1000 = _720[3:3];
    assign _999 = _720[2:2];
    assign _998 = _720[1:1];
    assign _997 = _720[0:0];
    always @* begin
        case (_413)
        0:
            _1005 = _997;
        1:
            _1005 = _998;
        2:
            _1005 = _999;
        3:
            _1005 = _1000;
        4:
            _1005 = _1001;
        5:
            _1005 = _1002;
        6:
            _1005 = _1003;
        default:
            _1005 = _1004;
        endcase
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1008 <= _600;
        else
            _1008 <= _1005;
    end
    assign _1009 = _1008 == _953;
    assign _1028 = ~ g_hoff;
    assign _1029 = _1028 & _1009;
    assign _1079 = _1029 ? _1078 : _1076;
    assign _1070 = _1033[17:0];
    assign _1068 = _1033[18:18];
    assign _1069 = ~ _1068;
    assign _1071 = { _1069,
                     _1070 };
    assign _1066 = _1063[17:0];
    assign _1057 = _396[15:1];
    assign _1058 = { _600,
                     _1057 };
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1061 <= _2618;
        else
            _1061 <= _1058;
    end
    assign _1063 = { gnd,
                     _1061,
                     _2889 };
    assign _1064 = _1063[18:18];
    assign _1065 = ~ _1064;
    assign _1067 = { _1065,
                     _1066 };
    assign _1072 = _1067 < _1071;
    assign _6451 = _1072 | _1079;
    assign _6452 = _1055 & _6451;
    assign _6457 = _6452 ? _6456 : _6455;
    assign _6458 = _968 ? _1009 : _6457;
    assign _6460 = _933 ? _600 : _6458;
    assign _394 = _6460;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_hoff <= _600;
        else
            g_hoff <= _394;
    end
    assign _1011 = g_hoff & _1010;
    assign _1027 = _1011 ? _1026 : _1025;
    assign _1033 = { _1027,
                     _1032,
                     vdd };
    assign _1034 = _1033[18:18];
    assign _1035 = ~ _1034;
    assign _1037 = { _1035,
                     _1036 };
    assign _992 = _989[17:0];
    assign _985 = { _881,
                    _396 };
    assign _396 = host_lane1_div_int;
    assign _981 = _396[15:1];
    assign _983 = { _2940,
                    _981,
                    _2940 };
    assign _986 = _983 - _985;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _989 <= _1045;
        else
            _989 <= _986;
    end
    assign _990 = _989[18:18];
    assign _991 = ~ _990;
    assign _993 = { _991,
                    _992 };
    assign _1038 = _993 < _1037;
    assign _1052 = _1038 & _1051;
    assign _977 = g_mode == _2861;
    assign _978 = _938 | _977;
    assign _975 = _960 & _962;
    assign _979 = _975 & _978;
    assign _1053 = _979 & _1052;
    assign _1055 = _1053 & _1054;
    assign _6385 = _1055 | _968;
    assign _6462 = _6385 ? _602 : _1174;
    assign _6464 = _1137 ? _600 : _6462;
    assign _6466 = _933 ? _600 : _6464;
    assign _397 = _6466;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1174 <= _600;
        else
            _1174 <= _397;
    end
    assign _1170 = ~ _941;
    assign _1171 = _962 & _1170;
    assign _1175 = _1171 & _1174;
    assign _1177 = _1175 & _1176;
    assign _1181 = _1177 ? _1180 : _953;
    assign _1169 = _417 == _2889;
    assign _1185 = _1169 ? _1184 : _1181;
    assign _6467 = _1351 ? _5489 : g_sr;
    assign _6468 = _1194 ? g_sr : _6467;
    assign _6469 = _1137 ? _6468 : g_sr;
    assign _6471 = _933 ? _2618 : _6469;
    assign _398 = _6471;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_sr <= _2618;
        else
            g_sr <= _398;
    end
    assign _5488 = g_sr[14:0];
    assign _5489 = { _5488,
                     _1185 };
    assign _5490 = _5489 ^ _386;
    assign _5491 = _5490 & _384;
    assign _5493 = _5491 == _2618;
    assign _400 = host_lane1_crc_resid;
    assign _5483 = ~ _400;
    assign _5484 = _5483 | g_hunt;
    assign _5494 = _5484 & _5493;
    assign _6473 = _5494 ? _600 : g_hunt;
    assign _6474 = _1351 ? _6473 : g_hunt;
    assign _6475 = _1194 ? g_hunt : _6474;
    assign _6476 = _1137 ? _6475 : g_hunt;
    assign _6478 = _933 ? _6477 : _6476;
    assign _401 = _6478;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_hunt <= _600;
        else
            g_hunt <= _401;
    end
    assign _5529 = ~ g_hunt;
    assign _5528 = _1137 & _1351;
    assign _5530 = _5528 & _5529;
    assign _5532 = _5530 & _5531;
    assign _5533 = _5532 & _1422;
    assign _6489 = _5533 ? _6488 : _6486;
    assign _1351 = ~ _1167;
    assign _6490 = _1351 ? _6489 : _6486;
    assign _6491 = _1194 ? _6486 : _6490;
    assign _6482 = g_left - _6950;
    assign _6483 = g_data_left ? g_left : _6482;
    assign _6484 = _1167 ? g_left : _6483;
    assign _6485 = _1423 ? _6484 : g_left;
    assign _6486 = _1415 ? _6485 : g_left;
    assign _6492 = _1137 ? _6491 : _6486;
    assign _6493 = _6480 ? _380 : _6492;
    assign _6495 = _933 ? _1505 : _6493;
    assign _402 = _6495;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_left <= _1505;
        else
            g_left <= _402;
    end
    assign _1421 = g_left == _1505;
    assign _1422 = ~ _1421;
    assign _1416 = _1167 | g_data_left;
    assign _1423 = _1416 | _1422;
    assign _6500 = _1423 ? _6499 : g_cnt;
    assign _6501 = _1415 ? _6500 : g_cnt;
    assign _6507 = _1137 ? _6506 : _6501;
    assign _6509 = _933 ? _2618 : _6507;
    assign _403 = _6509;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_cnt <= _2618;
        else
            g_cnt <= _403;
    end
    assign g_data_left = g_cnt < _1369;
    assign _3143 = ~ _1167;
    assign _3144 = _3143 & g_data_left;
    assign _3147 = _3144 & _3146;
    assign _3171 = _1415 & _3147;
    assign _3173 = _3171 & _3172;
    assign _6510 = ~ _423;
    assign _6511 = _407 & _6510;
    assign _6512 = _6511 & _3173;
    assign _6516 = _6512 ? _600 : _6514;
    assign _6270 = f_lane_cmd == _3244;
    assign _6518 = _6270 ? _600 : _6516;
    assign _6283 = f_lane_cmd == _884;
    assign _6281 = f_lane_cmd == _3243;
    assign _6284 = _6281 | _6283;
    assign _6285 = _6284 | _523;
    assign _6520 = _6285 ? _600 : _6518;
    assign _404 = _6520;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5869 <= _600;
        else
            _5869 <= _404;
    end
    assign _6522 = _5869 | _6521;
    assign _405 = _6522;
    assign _1398 = ~ _423;
    assign _407 = host_pkt1_en;
    assign _1399 = _407 & _1398;
    assign _971 = g_mode == _2889;
    assign _1400 = _971 & _1399;
    assign _1401 = _1400 & _405;
    assign _1402 = _938 | _1401;
    assign _1404 = _1402 & _1403;
    assign _1415 = _1404 & _1414;
    assign _6540 = _1415 ? _6539 : g_run;
    assign _6558 = _1137 ? _6557 : _6540;
    assign _6560 = _933 ? _881 : _6558;
    assign _408 = _6560;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_run <= _881;
        else
            g_run <= _408;
    end
    assign _1166 = g_run == _196;
    assign _410 = host_lane1_stuff;
    assign _1161 = _410 == _2940;
    assign _1162 = ~ _1161;
    assign _1167 = _1162 & _1166;
    assign _1194 = _1167 & _1193;
    assign _6573 = _1194 ? _6562 : _6572;
    assign _6562 = _968 ? _600 : g_slip;
    assign _6574 = _1137 ? _6573 : _6562;
    assign _6576 = _933 ? _600 : _6574;
    assign _411 = _6576;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_slip <= _600;
        else
            g_slip <= _411;
    end
    assign _962 = _417 == _3510;
    assign _959 = ~ _941;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _956 <= _600;
        else
            _956 <= _953;
    end
    assign _949 = _572[7:7];
    assign _948 = _572[6:6];
    assign _947 = _572[5:5];
    assign _946 = _572[4:4];
    assign _945 = _572[3:3];
    assign _944 = _572[2:2];
    assign _943 = _572[1:1];
    assign _942 = _572[0:0];
    assign _413 = host_lane1_data_pin;
    always @* begin
        case (_413)
        0:
            _950 = _942;
        1:
            _950 = _943;
        2:
            _950 = _944;
        3:
            _950 = _945;
        4:
            _950 = _946;
        5:
            _950 = _947;
        6:
            _950 = _948;
        default:
            _950 = _949;
        endcase
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _953 <= _600;
        else
            _953 <= _950;
    end
    assign _957 = _953 ^ _956;
    assign _958 = _423 & _957;
    assign _960 = _958 & _959;
    assign _963 = _960 & _962;
    assign _964 = _963 & _938;
    assign _968 = _964 & g_slip;
    assign _969 = ~ _968;
    assign _1105 = _969 & _1104;
    assign _415 = host_lane1_samp_lane;
    assign _940 = _423 & _415;
    assign _941 = _419 | _940;
    assign _1136 = _941 ? _1135 : _1105;
    assign _417 = host_lane1_code;
    assign _1144 = _417 == _3510;
    assign _1145 = ~ _1144;
    assign _419 = host_lane1_clk_pin_en;
    assign _1141 = ~ _419;
    assign _421 = host_lane1_readback;
    assign _423 = host_lane1_dir;
    assign _1138 = ~ _423;
    assign _1139 = _938 & _1138;
    assign _1140 = _1139 & _421;
    assign _1142 = _1140 & _1141;
    assign _1146 = _1142 & _1145;
    assign _1147 = _1146 & _1136;
    assign _1152 = _1147 & _1151;
    assign _6586 = _1152 ? _2940 : _6584;
    assign _6640 = _1137 ? _6639 : _6586;
    assign _1394 = f_lane_cmd == _3243;
    assign _6642 = _1394 ? _2940 : _6640;
    assign _6480 = f_lane_cmd == _3242;
    assign _6649 = _6480 ? _6648 : _6642;
    assign _933 = f_lane_cmd == _3244;
    assign _6656 = _933 ? _6655 : _6649;
    assign _930 = f_lane_cmd == _884;
    assign _931 = _930 | _523;
    assign _6658 = _931 ? _2940 : _6656;
    assign _424 = _6658;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_mode <= _2940;
        else
            g_mode <= _424;
    end
    assign _938 = g_mode == _3510;
    assign _939 = _938 & _423;
    assign _1137 = _939 & _1136;
    assign _1352 = _1137 & _1351;
    assign _1357 = _1352 & _1356;
    assign _1371 = _1357 & g_data_left;
    assign _1380 = _1371 & _1379;
    assign g_rx_push = _1380 & _1385;
    assign _1389 = g_rx_push & _1388;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_push_r <= _600;
        else
            g_push_r <= _1389;
    end
    assign _1441 = g_push_r | _1440;
    assign _1444 = _1441 & _1443;
    assign _5149 = ~ _1350;
    assign _5150 = _5149 & _1444;
    assign _6660 = _5150 ? _602 : _1350;
    assign _6663 = _1448 ? _6662 : _6660;
    assign _425 = _6663;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1350 <= _600;
        else
            _1350 <= _425;
    end
    assign _1447 = _1350 | _1444;
    assign _1446 = ~ _1316;
    assign _1448 = _1446 & _1447;
    assign _1314 = _491 & _489;
    assign _1315 = ~ _1314;
    assign _1308 = ~ g_rx_push_0;
    assign _1302 = g_bitpos_0 + _922;
    assign _1297 = ~ _894;
    assign g_tx_bit_0 = _1287 & _1295;
    assign _1298 = g_tx_bit_0 & _1297;
    assign _1299 = _1298 & g_data_left_0;
    assign _1300 = _1252 | _1299;
    assign _1303 = _1300 ? _1302 : g_bitpos_0;
    assign _1305 = _1303 == _881;
    assign _1306 = ~ _1305;
    assign _1268 = ~ _447;
    assign _1267 = _1266 & _489;
    assign _1269 = _1267 & _1268;
    assign _1307 = _1269 & _1306;
    assign _1309 = _1307 & _1308;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1312 <= _600;
        else
            _1312 <= _1309;
    end
    assign _1259 = _654 & _447;
    assign _1260 = ~ _1259;
    assign _1257 = g_bitpos_0 == _3242;
    assign g_rx_push_0 = _1252 & _1257;
    assign _1261 = g_rx_push_0 & _1260;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_push_r_0 <= _600;
        else
            g_push_r_0 <= _1261;
    end
    assign _1313 = g_push_r_0 | _1312;
    assign _1316 = _1313 & _1315;
    assign _5798 = _1316 | _1448;
    assign _427 = host_rx_to_tx;
    assign _5799 = _427 & _5798;
    assign _428 = _5799;
    assign _4809 = _428 | _4808;
    assign _4811 = _4809 & _4810;
    assign _6664 = _4811 ^ _6155;
    assign _6670 = _6664 ? _6669 : _429;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6673 <= _1505;
        else
            _6673 <= _6670;
    end
    assign _429 = _6673;
    assign f_tx_empty = _429 == _1505;
    assign _3138 = ~ _489;
    assign _3139 = _491 & _3138;
    assign _3141 = _3139 ? _3140 : f_tx_empty;
    assign _3165 = ~ _3141;
    assign _6681 = g_bitpos_0 + _922;
    assign _1248 = g_cnt_0[5:0];
    assign _1249 = _1248 < _437;
    assign _1250 = ~ _1249;
    assign _1244 = g_cnt_0[15:6];
    assign _1246 = _1244 == _3451;
    assign _1247 = ~ _1246;
    assign _1251 = _1247 | _1250;
    assign _1252 = _1243 & _1251;
    assign _6682 = _1252 ? _6681 : _6679;
    assign _6683 = _1243 ? _6682 : _6679;
    assign _6684 = _1223 ? _6683 : _6679;
    assign _6685 = _921 ? _6679 : _6684;
    assign _6675 = g_bitpos_0 + _922;
    assign _6676 = g_data_left_0 ? _6675 : g_bitpos_0;
    assign _6677 = _894 ? g_bitpos_0 : _6676;
    assign _6678 = _1295 ? _6677 : g_bitpos_0;
    assign _6679 = _1287 ? _6678 : g_bitpos_0;
    assign _6686 = _864 ? _6685 : _6679;
    assign _6688 = _654 ? _881 : _6686;
    assign _430 = _6688;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_bitpos_0 <= _881;
        else
            g_bitpos_0 <= _430;
    end
    assign _3135 = g_bitpos_0 == _881;
    assign _6704 = _6703 ? _6701 : g_lim_0;
    assign _6705 = g_len_cap_0 ? _6704 : g_lim_0;
    assign _431 = _6705;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_lim_0 <= _627;
        else
            g_lim_0 <= _431;
    end
    assign _1240 = { _627,
                     g_lim_0 };
    assign _433 = host_lane0_frame_bits;
    assign _6696 = g_sr_0[3:0];
    assign _435 = host_lane0_len_max;
    assign _6697 = _435 < _6696;
    assign _6698 = _6697 ? _435 : _6696;
    assign _6700 = { _600,
                     _6698,
                     _881 };
    assign _437 = host_lane0_skip;
    assign _6694 = { _2940,
                     _437 };
    assign _6701 = _6694 + _6700;
    assign _6702 = { _627,
                     _6701 };
    assign _6703 = _6702 < _433;
    assign _6726 = _6703 ? _602 : g_len_known_0;
    assign _439 = host_lane0_len_pos;
    assign _6712 = g_cnt_0[5:0];
    assign _6713 = _6712 == _439;
    assign _6708 = g_cnt_0[15:6];
    assign _6710 = _6708 == _3451;
    assign _6706 = ~ _467;
    assign _441 = host_lane0_len_en;
    assign _6707 = _441 & _6706;
    assign _6711 = _6707 & _6710;
    assign _6714 = _6711 & _6713;
    assign _6716 = _6714 ? _602 : g_len_cap_0;
    assign _6717 = _1243 ? _6716 : g_len_cap_0;
    assign _6718 = _1223 ? _6717 : g_len_cap_0;
    assign _6719 = _921 ? g_len_cap_0 : _6718;
    assign _6720 = _864 ? _6719 : g_len_cap_0;
    assign _6722 = g_len_cap_0 ? _600 : _6720;
    assign _6724 = _654 ? _600 : _6722;
    assign _442 = _6724;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_len_cap_0 <= _600;
        else
            g_len_cap_0 <= _442;
    end
    assign _6727 = g_len_cap_0 ? _6726 : g_len_known_0;
    assign _6729 = _654 ? _600 : _6727;
    assign _443 = _6729;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_len_known_0 <= _600;
        else
            g_len_known_0 <= _443;
    end
    assign _1241 = g_len_known_0 ? _1240 : _433;
    assign _6854 = g_cnt_0 + _7111;
    assign _1228 = ~ g_hunt_0;
    assign _1224 = _864 & _1223;
    assign _1229 = _1224 & _1228;
    assign _1243 = _1229 & g_data_left_0;
    assign _6855 = _1243 ? _6854 : _6852;
    assign _6856 = _1223 ? _6855 : _6852;
    assign _6857 = _921 ? _6852 : _6856;
    assign _6848 = g_cnt_0 + _7111;
    assign _6849 = g_data_left_0 ? _6848 : g_cnt_0;
    assign _6850 = _894 ? g_cnt_0 : _6849;
    assign _445 = host_lane0_crc_width;
    assign _6839 = g_left_0 - _6950;
    assign _5641 = ~ g_data_left_0;
    assign _447 = host_lane0_align;
    assign _6828 = _489 & _447;
    assign _449 = host_lane0_sync_mask;
    assign _451 = host_lane0_sync;
    assign _6731 = _478 == _2889;
    assign _6732 = _6731 ? _674 : g_prev_0;
    assign _6733 = _864 ? _6732 : g_prev_0;
    assign _6735 = _654 ? _602 : _6733;
    assign _452 = _6735;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _452;
    end
    assign _911 = _674 == g_prev_0;
    assign _6737 = _6736 ? _674 : _907;
    assign _6738 = _864 ? _907 : _6737;
    assign _453 = _6738;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _907 <= _600;
        else
            _907 <= _453;
    end
    assign _903 = ~ _779;
    assign _778 = ~ g_slip_0;
    assign _773 = _770[17:0];
    assign _767 = _704 + _706;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _770 <= _1045;
        else
            _770 <= _767;
    end
    assign _771 = _770[18:18];
    assign _772 = ~ _771;
    assign _774 = { _772,
                    _773 };
    assign _765 = _757[17:0];
    assign _763 = _757[18:18];
    assign _764 = ~ _763;
    assign _766 = { _764,
                    _765 };
    assign _775 = _766 < _774;
    assign _760 = _757[17:0];
    assign _755 = ~ _735;
    assign _754 = ~ _753;
    assign _756 = _754 & _755;
    assign _750 = { gnd,
                    g_ph_0 };
    assign _743 = g_ph_0 == _2618;
    assign _744 = { _743,
                    _743 };
    assign _745 = { _744,
                    _744 };
    assign _746 = { _745,
                    _745 };
    assign _747 = { _746,
                    _746 };
    assign _748 = { _747,
                    _743 };
    assign _741 = { gnd,
                    _740 };
    assign _749 = _741 | _748;
    assign _734 = ~ _733;
    assign _6807 = ~ g_hoff_0;
    assign _6804 = _692 & _681;
    assign _6805 = _6804 & _683;
    assign _6806 = _6805 ? _733 : g_hoff_0;
    assign _801 = _785 < g_ph_0;
    assign _802 = ~ _801;
    assign _740 = g_ph_0 - _7111;
    assign _6789 = g_ph_0 + _7111;
    assign _6790 = _805 ? _6789 : g_ph_0;
    assign _6791 = _799 ? _740 : _6790;
    assign _6793 = _695 ? _2618 : _6791;
    assign _6794 = _689 ? _785 : _6793;
    assign _6796 = _6794 + _7111;
    assign _6772 = _6768 == _2570;
    assign _6764 = { gnd,
                     _463 };
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6767 <= _2570;
        else
            _6767 <= _6764;
    end
    assign _6758 = { gnd,
                     _463 };
    assign _6760 = _6758 - _6408;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6763 <= _2570;
        else
            _6763 <= _6760;
    end
    assign _455 = host_lane0_div_frac;
    assign _6776 = { gnd,
                     _455 };
    assign _6778 = _6777[7:0];
    assign _6779 = _6774 ? _6778 : _6747;
    assign _6780 = _6744 ? _6779 : _6747;
    assign _6782 = _654 ? _627 : _6780;
    assign _456 = _6782;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _6747 <= _627;
        else
            _6747 <= _456;
    end
    assign _6775 = { gnd,
                     _6747 };
    assign _6777 = _6775 + _6776;
    assign _6783 = _6777[8:8];
    assign _6784 = _6774 ? _6783 : g_extra_0;
    assign _6785 = _6744 ? _6784 : g_extra_0;
    assign _6787 = _654 ? _600 : _6785;
    assign _457 = _6787;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_extra_0 <= _600;
        else
            g_extra_0 <= _457;
    end
    assign _6768 = g_extra_0 ? _6767 : _6763;
    assign _6754 = { gnd,
                     g_ph_0 };
    assign _6769 = _6754 == _6768;
    assign _804 = _779 & _803;
    assign _805 = _804 & g_hoff_0;
    assign _6752 = ~ _805;
    assign _798 = ~ g_hoff_0;
    assign _797 = _779 & _796;
    assign _799 = _797 & _798;
    assign _6751 = ~ _799;
    assign _6753 = _6751 & _6752;
    assign _6770 = _6753 & _6769;
    assign _693 = ~ _683;
    assign _694 = _692 | _693;
    assign _695 = _681 & _694;
    assign _6773 = _695 ? _6772 : _6770;
    assign _6749 = ~ _689;
    assign _6748 = ~ _662;
    assign _6750 = _6748 & _6749;
    assign _6774 = _6750 & _6773;
    assign _6798 = _6774 ? _2618 : _6796;
    assign _6743 = ~ _662;
    assign _6740 = _692 & _681;
    assign _6739 = _659 | _698;
    assign _6741 = _6739 | _6740;
    assign _6742 = _6741 | _1273;
    assign _6744 = _6742 & _6743;
    assign _6799 = _6744 ? _6798 : g_ph_0;
    assign _6801 = _654 ? _2618 : _6799;
    assign _458 = _6801;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_ph_0 <= _2618;
        else
            g_ph_0 <= _458;
    end
    assign _800 = g_ph_0 < _785;
    assign _728 = _720[7:7];
    assign _727 = _720[6:6];
    assign _726 = _720[5:5];
    assign _725 = _720[4:4];
    assign _724 = _720[3:3];
    assign _723 = _720[2:2];
    assign _722 = _720[1:1];
    assign _460 = pins_hn;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _720 <= _627;
        else
            _720 <= _460;
    end
    assign _721 = _720[0:0];
    always @* begin
        case (_480)
        0:
            _729 = _721;
        1:
            _729 = _722;
        2:
            _729 = _723;
        3:
            _729 = _724;
        4:
            _729 = _725;
        5:
            _729 = _726;
        6:
            _729 = _727;
        default:
            _729 = _728;
        endcase
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _732 <= _600;
        else
            _732 <= _729;
    end
    assign _733 = _732 == _674;
    assign _752 = ~ g_hoff_0;
    assign _753 = _752 & _733;
    assign _803 = _753 ? _802 : _800;
    assign _794 = _757[17:0];
    assign _792 = _757[18:18];
    assign _793 = ~ _792;
    assign _795 = { _793,
                    _794 };
    assign _790 = _787[17:0];
    assign _781 = _463[15:1];
    assign _782 = { _600,
                    _781 };
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _785 <= _2618;
        else
            _785 <= _782;
    end
    assign gnd = 1'b0;
    assign _787 = { gnd,
                    _785,
                    _2889 };
    assign _788 = _787[18:18];
    assign _789 = ~ _788;
    assign _791 = { _789,
                    _790 };
    assign _796 = _791 < _795;
    assign _6802 = _796 | _803;
    assign _6803 = _779 & _6802;
    assign _6808 = _6803 ? _6807 : _6806;
    assign _6809 = _689 ? _733 : _6808;
    assign _6811 = _654 ? _600 : _6809;
    assign _461 = _6811;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_hoff_0 <= _600;
        else
            g_hoff_0 <= _461;
    end
    assign _735 = g_hoff_0 & _734;
    assign _751 = _735 ? _750 : _749;
    assign _757 = { _751,
                    _756,
                    vdd };
    assign _758 = _757[18:18];
    assign _759 = ~ _758;
    assign _761 = { _759,
                    _760 };
    assign _713 = _710[17:0];
    assign _706 = { _881,
                    _463 };
    assign _463 = host_lane0_div_int;
    assign _702 = _463[15:1];
    assign _704 = { _2940,
                    _702,
                    _2940 };
    assign _707 = _704 - _706;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _710 <= _1045;
        else
            _710 <= _707;
    end
    assign _711 = _710[18:18];
    assign _712 = ~ _711;
    assign _714 = { _712,
                    _713 };
    assign _762 = _714 < _761;
    assign _776 = _762 & _775;
    assign _698 = g_mode_0 == _2861;
    assign _699 = _659 | _698;
    assign _696 = _681 & _683;
    assign _700 = _696 & _699;
    assign _777 = _700 & _776;
    assign _779 = _777 & _778;
    assign _6736 = _779 | _689;
    assign _6813 = _6736 ? _602 : _901;
    assign _6815 = _864 ? _600 : _6813;
    assign _6817 = _654 ? _600 : _6815;
    assign _464 = _6817;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _901 <= _600;
        else
            _901 <= _464;
    end
    assign _897 = ~ _662;
    assign _898 = _683 & _897;
    assign _902 = _898 & _901;
    assign _904 = _902 & _903;
    assign _908 = _904 ? _907 : _674;
    assign _896 = _478 == _2889;
    assign _912 = _896 ? _911 : _908;
    assign _6818 = _1223 ? _5620 : g_sr_0;
    assign _6819 = _921 ? g_sr_0 : _6818;
    assign _6820 = _864 ? _6819 : g_sr_0;
    assign _6822 = _654 ? _2618 : _6820;
    assign _465 = _6822;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_sr_0 <= _2618;
        else
            g_sr_0 <= _465;
    end
    assign _5619 = g_sr_0[14:0];
    assign _5620 = { _5619,
                     _912 };
    assign _5621 = _5620 ^ _451;
    assign _5622 = _5621 & _449;
    assign _5624 = _5622 == _2618;
    assign _467 = host_lane0_crc_resid;
    assign _5614 = ~ _467;
    assign _5615 = _5614 | g_hunt_0;
    assign _5625 = _5615 & _5624;
    assign _6824 = _5625 ? _600 : g_hunt_0;
    assign _6825 = _1223 ? _6824 : g_hunt_0;
    assign _6826 = _921 ? g_hunt_0 : _6825;
    assign _6827 = _864 ? _6826 : g_hunt_0;
    assign _6829 = _654 ? _6828 : _6827;
    assign _468 = _6829;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_hunt_0 <= _600;
        else
            g_hunt_0 <= _468;
    end
    assign _5639 = ~ g_hunt_0;
    assign _5638 = _864 & _1223;
    assign _5640 = _5638 & _5639;
    assign _5642 = _5640 & _5641;
    assign _5643 = _5642 & _1294;
    assign _6840 = _5643 ? _6839 : _6837;
    assign _1223 = ~ _894;
    assign _6841 = _1223 ? _6840 : _6837;
    assign _6842 = _921 ? _6837 : _6841;
    assign _6833 = g_left_0 - _6950;
    assign _6834 = g_data_left_0 ? g_left_0 : _6833;
    assign _6835 = _894 ? g_left_0 : _6834;
    assign _6836 = _1295 ? _6835 : g_left_0;
    assign _6837 = _1287 ? _6836 : g_left_0;
    assign _6843 = _864 ? _6842 : _6837;
    assign _6844 = _6831 ? _445 : _6843;
    assign _6846 = _654 ? _1505 : _6844;
    assign _469 = _6846;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_left_0 <= _1505;
        else
            g_left_0 <= _469;
    end
    assign _1293 = g_left_0 == _1505;
    assign _1294 = ~ _1293;
    assign _1288 = _894 | g_data_left_0;
    assign _1295 = _1288 | _1294;
    assign _6851 = _1295 ? _6850 : g_cnt_0;
    assign _6852 = _1287 ? _6851 : g_cnt_0;
    assign _6858 = _864 ? _6857 : _6852;
    assign _6860 = _654 ? _2618 : _6858;
    assign _470 = _6860;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_cnt_0 <= _2618;
        else
            g_cnt_0 <= _470;
    end
    assign g_data_left_0 = g_cnt_0 < _1241;
    assign _3132 = ~ _894;
    assign _3133 = _3132 & g_data_left_0;
    assign _3136 = _3133 & _3135;
    assign _3164 = _1287 & _3136;
    assign _3166 = _3164 & _3165;
    assign _6861 = ~ _489;
    assign _6862 = _491 & _6861;
    assign _6863 = _6862 & _3166;
    assign _6867 = _6863 ? _600 : _6865;
    assign _6869 = _5114 ? _600 : _6867;
    assign _6871 = _5112 ? _600 : _6869;
    assign _471 = _6871;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _4785 <= _600;
        else
            _4785 <= _471;
    end
    assign _6873 = _4785 | _6872;
    assign _472 = _6873;
    assign _1270 = ~ _489;
    assign _1271 = _491 & _1270;
    assign _1272 = _692 & _1271;
    assign _1273 = _1272 & _472;
    assign _1274 = _659 | _1273;
    assign _1276 = _1274 & _1275;
    assign _1287 = _1276 & _1286;
    assign _6891 = _1287 ? _6890 : g_run_0;
    assign _6909 = _864 ? _6908 : _6891;
    assign _6911 = _654 ? _881 : _6909;
    assign _473 = _6911;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_run_0 <= _881;
        else
            g_run_0 <= _473;
    end
    assign _893 = g_run_0 == _189;
    assign _475 = host_lane0_stuff;
    assign _888 = _475 == _2940;
    assign _889 = ~ _888;
    assign _894 = _889 & _893;
    assign _921 = _894 & _920;
    assign _6924 = _921 ? _6913 : _6923;
    assign _6913 = _689 ? _600 : g_slip_0;
    assign _6925 = _864 ? _6924 : _6913;
    assign _6927 = _654 ? _600 : _6925;
    assign _476 = _6927;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_slip_0 <= _600;
        else
            g_slip_0 <= _476;
    end
    assign _478 = host_lane0_code;
    assign _683 = _478 == _3510;
    assign _680 = ~ _662;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _677 <= _600;
        else
            _677 <= _674;
    end
    assign _670 = _572[7:7];
    assign _669 = _572[6:6];
    assign _668 = _572[5:5];
    assign _667 = _572[4:4];
    assign _666 = _572[3:3];
    assign _665 = _572[2:2];
    assign _664 = _572[1:1];
    assign _663 = _572[0:0];
    assign _480 = host_lane0_data_pin;
    always @* begin
        case (_480)
        0:
            _671 = _663;
        1:
            _671 = _664;
        2:
            _671 = _665;
        3:
            _671 = _666;
        4:
            _671 = _667;
        5:
            _671 = _668;
        6:
            _671 = _669;
        default:
            _671 = _670;
        endcase
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _674 <= _600;
        else
            _674 <= _671;
    end
    assign _678 = _674 ^ _677;
    assign _679 = _489 & _678;
    assign _681 = _679 & _680;
    assign _684 = _681 & _683;
    assign _685 = _684 & _659;
    assign _689 = _685 & g_slip_0;
    assign _690 = ~ _689;
    assign _829 = _690 & _828;
    assign _482 = host_lane0_samp_lane;
    assign _661 = _489 & _482;
    assign _484 = host_lane0_clk_pin_en;
    assign _662 = _484 | _661;
    assign _863 = _662 ? _862 : _829;
    assign _659 = g_mode_0 == _3510;
    assign _660 = _659 & _489;
    assign _864 = _660 & _863;
    assign _6991 = _864 ? _6990 : _6937;
    assign _1266 = f_lane_cmd == _883;
    assign _6993 = _1266 ? _2940 : _6991;
    assign _6831 = f_lane_cmd == _3248;
    assign _7000 = _6831 ? _6999 : _6993;
    assign _654 = f_lane_cmd == _922;
    assign _7007 = _654 ? _7006 : _7000;
    assign _651 = f_lane_cmd == _884;
    assign _652 = _651 | _523;
    assign _7009 = _652 ? _2940 : _7007;
    assign _485 = _7009;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            g_mode_0 <= _2940;
        else
            g_mode_0 <= _485;
    end
    assign _692 = g_mode_0 == _2889;
    assign _3191 = _692 | _659;
    assign _5114 = f_lane_cmd == _922;
    assign _7015 = _5114 ? _602 : _5122;
    assign _5110 = f_lane_cmd == _884;
    assign _4375 = _2117[90:88];
    assign _4374 = _2111[90:88];
    assign _4373 = _2105[90:88];
    assign _4372 = _1537[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4372;
        1:
            f_w_tx_pin = _4373;
        2:
            f_w_tx_pin = _4374;
        default:
            f_w_tx_pin = _4375;
        endcase
    end
    assign _4368 = _2117[87:87];
    assign _4367 = _2111[87:87];
    assign _4366 = _2105[87:87];
    assign _4365 = _1537[87:87];
    always @* begin
        case (f_winner)
        0:
            _4369 = _4365;
        1:
            _4369 = _4366;
        2:
            _4369 = _4367;
        default:
            _4369 = _4368;
        endcase
    end
    assign _7010 = ~ _4369;
    assign _7011 = _2635 & _7010;
    assign _7013 = _7011 ? f_w_tx_pin : _881;
    assign f_lane_cmd = _7013;
    assign _5108 = f_lane_cmd == _883;
    assign _5111 = _5108 | _5110;
    assign _5112 = _5111 | _523;
    assign _7017 = _5112 ? _600 : _7015;
    assign _487 = _7017;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _5122 <= _600;
        else
            _5122 <= _487;
    end
    assign _489 = host_lane0_dir;
    assign _5118 = ~ _489;
    assign _491 = host_pkt0_en;
    assign _5119 = _491 & _5118;
    assign _5123 = _5119 & _5122;
    assign _5124 = _5123 & _3191;
    assign _5126 = _5124 & _5125;
    assign _5131 = _5126 & _5130;
    assign f_pkt_tx_req0 = _5131 & _3355;
    assign _5135 = f_pkt_tx_req0 | _5134;
    assign f_pkt_g0 = _5117 & _5135;
    assign _7018 = f_pkt_g0 & _5134;
    assign _7020 = _7018 | _7019;
    assign _7022 = _7020 | _7021;
    assign _493 = host_spec_locs_we;
    assign f_spec_we = _493 & _562;
    assign _7024 = f_spec_we ? _600 : _7022;
    assign _494 = _7024;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _3297 <= _600;
        else
            _3297 <= _494;
    end
    assign _5116 = ~ _3297;
    assign _3309 = ~ f_sweeping;
    assign _496 = host_rec_we;
    assign _3308 = _496 & _562;
    assign f_store_we = _3308 & _3309;
    assign _7028 = f_pf_n + _922;
    assign _7029 = _7026 ? _7028 : f_pf_n;
    assign _7031 = _4776 ? _881 : _7029;
    assign _7032 = _4728 ? _881 : _7031;
    assign _497 = _7032;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pf_n <= _881;
        else
            f_pf_n <= _497;
    end
    assign _3303 = f_pf_n[2:2];
    assign _3304 = ~ _3303;
    assign _3299 = f_beat_r < _884;
    assign _3305 = _1508 ? _3304 : _3299;
    assign f_fetch_rd = f_in_fetch & _3305;
    assign _3307 = f_fetch_rd | f_sweeping;
    assign _3311 = _3307 | f_store_we;
    assign _5115 = ~ _3311;
    assign _5117 = _5115 & _5116;
    assign _5859 = _5117 & _5858;
    assign _5882 = _5859 & _5881;
    assign _5887 = _5882 & _5886;
    assign _5888 = _5887 & f_in_eval;
    assign _5889 = _5888 & _518;
    assign _5890 = _5889 & f_pf_on;
    assign _5893 = _5890 & _5892;
    assign _7026 = _5893 | _7025;
    assign _7034 = _4776 ? _600 : _7026;
    assign _7035 = _4728 ? _600 : _7034;
    assign _498 = _7035;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pf_infl <= _600;
        else
            f_pf_infl <= _498;
    end
    assign _7039 = f_pf_infl & _7038;
    assign _7040 = _7039 ? _274 : f_shadow0;
    assign _499 = _7040;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_shadow0 <= _1525;
        else
            f_shadow0 <= _499;
    end
    assign _1618 = f_shadow0[63:0];
    assign _4609 = _1618[26:24];
    assign _4608 = _1611[26:24];
    assign _4610 = _1508 ? _4609 : _4608;
    assign _4606 = _2117[93:91];
    assign _4605 = _2111[93:91];
    assign _4604 = _2105[93:91];
    assign _4603 = _1537[93:91];
    always @* begin
        case (f_winner)
        0:
            _4607 = _4603;
        1:
            _4607 = _4604;
        2:
            _4607 = _4605;
        default:
            _4607 = _4606;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4610 : _4607;
    assign _7041 = f_a_rst[1:1];
    assign _7042 = f_act_en & _7041;
    assign _7058 = _7042 ? _7057 : _7055;
    assign _7060 = _554 ? _2618 : _7058;
    assign _500 = _7060;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1570 <= _2618;
        else
            _1570 <= _500;
    end
    assign _2149 = _2105[25:24];
    always @* begin
        case (_2149)
        0:
            _2150 = f_clk0;
        1:
            _2150 = _1570;
        2:
            _2150 = _1573;
        default:
            _2150 = _1573;
        endcase
    end
    assign _2152 = _2150 == _3436;
    assign _2243 = _2152 ? _2242 : _2239;
    assign _1553 = { f_in_eval,
                     f_in_eval };
    assign _1554 = { _1553,
                     _1553 };
    assign _1555 = { _1554,
                     _1554 };
    assign _2117 = f_rec[511:400];
    assign f_chgmask3 = _2117[23:16];
    assign _2111 = f_rec[399:288];
    assign f_chgmask2 = _2111[23:16];
    assign f_chgmask0 = _1537[23:16];
    always @* begin
        case (f_winner)
        0:
            _7066 = f_chgmask0;
        1:
            _7066 = f_chgmask1;
        2:
            _7066 = f_chgmask2;
        default:
            _7066 = f_chgmask3;
        endcase
    end
    assign _7067 = _2635 ? _7066 : _627;
    assign _7068 = ~ _7067;
    assign f_watch = _1611[57:50];
    assign _7063 = ~ f_watch;
    assign _7064 = f_changed_all & _7063;
    assign _7069 = _7064 & _7068;
    assign _502 = host_keep_chg;
    assign _7061 = f_in_eval & _502;
    assign _7070 = _7061 ? _7069 : _627;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _7073 <= _627;
        else
            _7073 <= _7070;
    end
    assign f_kept = _7073;
    assign _1556 = f_kept & _1555;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _578 <= _627;
        else
            _578 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _578;
    assign _7075 = _560 == _3510;
    assign _7077 = _7075 ? _627 : f_changed;
    assign _7074 = _560 == _2889;
    assign _7078 = _7074 ? f_changed_all : _7077;
    assign _7080 = _554 ? _627 : _7078;
    assign _504 = _7080;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_changed <= _627;
        else
            f_changed <= _504;
    end
    assign _1552 = f_changed | f_chg_now;
    assign f_changed_all = _1552 | _1556;
    assign _2143 = f_changed_all & f_chgmask1;
    assign _2145 = _2143 == _627;
    assign _2146 = ~ _2145;
    assign f_chgmask1 = _2105[23:16];
    assign _2142 = f_chgmask1 == _627;
    assign _2147 = _2142 | _2146;
    assign _2136 = _2105[7:0];
    assign _2134 = _2105[15:8];
    assign _506 = pins_in;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _572 <= _627;
        else
            _572 <= _506;
    end
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pins_s <= _627;
        else
            f_pins_s <= _572;
    end
    assign _2135 = f_pins_s ^ _2134;
    assign _2137 = _2135 & _2136;
    assign _2139 = _2137 == _627;
    assign _2105 = f_rec[287:176];
    assign f_valid1 = _2105[111:111];
    assign _2140 = f_valid1 & _2139;
    assign _2148 = _2140 & _2147;
    assign _2244 = _2148 & _2243;
    assign _2254 = _2244 & _2253;
    assign _2293 = _2254 & _2292;
    assign _2294 = f_in_eval & _2293;
    assign _2298 = _2294 & _2297;
    assign f_fire1 = _2298 & _2132;
    assign _2641 = f_fire1 ? _2889 : _2639;
    assign f_winner = f_fire0 ? _2940 : _2641;
    always @* begin
        case (f_winner)
        0:
            _7090 = _4730;
        1:
            _7090 = _4734;
        2:
            _7090 = _4739;
        default:
            _7090 = _4744;
        endcase
    end
    assign _7091 = _7090 == _1506;
    assign _7092 = ~ _7091;
    assign _7093 = _7092 ? _7090 : _1506;
    assign _508 = host_recover_loc;
    assign _7084 = _554 ? _508 : _7083;
    assign _509 = _7084;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _7083 <= _1505;
        else
            _7083 <= _509;
    end
    assign f_policy = _1611[59:58];
    assign _7087 = f_policy == _3510;
    assign _7088 = _7087 ? _7083 : _1506;
    assign _7089 = f_viol_now ? _7088 : _1506;
    assign _7094 = _2635 ? _7093 : _7089;
    assign _7085 = _560 == _3510;
    assign _7095 = _7085 ? _7094 : _1506;
    assign _7096 = _554 ? _162 : _7095;
    assign _510 = _7096;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1506 <= _1505;
        else
            _1506 <= _510;
    end
    assign _4730 = _1537[110:105];
    assign _4731 = _4730 == _1506;
    assign _4732 = ~ _4731;
    assign _4733 = f_valid0 & _4732;
    assign _4738 = _4733 | _4737;
    assign _4743 = _4738 | _4742;
    assign _4748 = _4743 | _4747;
    assign _4729 = f_in_eval & _518;
    assign _4749 = _4729 & _4748;
    assign _4776 = _4749 & _4775;
    assign _7098 = _4776 ? _602 : f_pf_on;
    assign _4726 = ~ _1508;
    assign _4727 = f_in_fetch & _4726;
    assign _4725 = _554 | _1520;
    assign _4728 = _4725 | _4727;
    assign _7100 = _4728 ? _600 : _7098;
    assign _511 = _7100;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pf_on <= _600;
        else
            f_pf_on <= _511;
    end
    assign vdd = 1'b1;
    assign _513 = clear;
    assign _515 = clock;
    assign _7101 = ~ _1520;
    assign _7102 = _1508 & _7101;
    assign _516 = _7102;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1494 <= _600;
        else
            _1494 <= _516;
    end
    assign _518 = host_fetch_ahead;
    assign _1495 = _518 | _1494;
    assign _1490 = f_beat_r == _881;
    assign _1491 = f_in_fetch & _1490;
    assign _1496 = _1491 & _1495;
    assign _1500 = _1496 & f_pf_on;
    assign _1508 = _1500 & _1507;
    assign _1520 = _1508 & _1519;
    assign _1487 = f_beat_r == _884;
    assign _1488 = f_in_fetch & _1487;
    assign f_entry_now = _1488 | _1520;
    assign f_act_en = f_entry_now | _2635;
    assign _7104 = f_act_en & _7103;
    assign _7120 = _7104 ? _7119 : _7117;
    assign _7122 = _554 ? _2618 : _7120;
    assign _519 = _7122;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_clk0 <= _2618;
        else
            f_clk0 <= _519;
    end
    assign _2911 = _1611[33:32];
    always @* begin
        case (_2911)
        0:
            _2912 = f_clk0;
        1:
            _2912 = _1570;
        2:
            _2912 = _1573;
        default:
            _2912 = _1573;
        endcase
    end
    assign _2910 = _1611[49:34];
    assign _2913 = _2910 < _2912;
    assign _1611 = f_rec[63:0];
    assign _2908 = _1611[31:31];
    assign _2906 = ~ _2635;
    assign _2907 = f_in_eval & _2906;
    assign _2909 = _2907 & _2908;
    assign _2914 = _2909 & _2913;
    assign _2919 = _2914 & _2918;
    assign _2927 = _2919 | f_unexp_now;
    assign f_viol_now = _2927 | f_amb_now;
    assign _7128 = f_viol_now ? _7127 : f_beat_r;
    assign _7131 = _2635 ? _7130 : _7128;
    assign _7124 = _560 == _3510;
    assign _7132 = _7124 ? _7131 : f_beat_r;
    assign _7123 = _560 == _2889;
    assign _7137 = _7123 ? _7136 : _7132;
    assign _7139 = _554 ? _881 : _7137;
    assign _520 = _7139;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_beat_r <= _881;
        else
            f_beat_r <= _520;
    end
    assign _1579 = f_beat_r == _881;
    assign f_in_fetch = _560 == _2889;
    assign _1580 = f_in_fetch & _1579;
    assign _7144 = _1580 ? _2497 : _7143;
    assign _7140 = _560 == _2889;
    assign _7145 = _7140 ? _7144 : _1526;
    assign _521 = _7145;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _1526 <= _1525;
        else
            _1526 <= _521;
    end
    assign f_rec = { _1526,
                     _1529,
                     _1532,
                     _1535 };
    assign _1537 = f_rec[175:64];
    assign f_valid0 = _1537[111:111];
    assign _1545 = f_valid0 & _1544;
    assign _1563 = _1545 & _1562;
    assign _1949 = _1563 & _1948;
    assign _2043 = _1949 & _2042;
    assign _2090 = _2043 & _2089;
    assign f_in_eval = _560 == _3510;
    assign _2091 = f_in_eval & _2090;
    assign _2100 = _2091 & _2099;
    assign f_fire0 = _2100 & _2132;
    assign _2300 = f_fire0 | f_fire1;
    assign _2467 = _2300 | f_fire2;
    assign _2635 = _2467 | f_fire3;
    assign _7164 = _2635 ? _7163 : _7161;
    assign _7149 = _560 == _2861;
    assign _7151 = _7149 ? _2940 : _560;
    assign _7147 = _560 == _3510;
    assign _7165 = _7147 ? _7164 : _7151;
    assign _7146 = _560 == _2889;
    assign _7168 = _7146 ? _7167 : _7165;
    assign _523 = host_stop;
    assign _7170 = _523 ? _2940 : _7168;
    assign _7172 = _554 ? _2889 : _7170;
    assign _524 = _7172;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            _560 <= _2940;
        else
            _560 <= _524;
    end
    assign _562 = _560 == _2940;
    assign _526 = host_verify;
    assign _4456 = _526 & _562;
    assign _4458 = _4456 & _4457;
    assign _7174 = _4458 ? _602 : f_sweeping;
    assign _7184 = f_sweeping ? _7183 : _7174;
    assign _527 = _7184;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_sweeping <= _600;
        else
            f_sweeping <= _527;
    end
    assign _7197 = f_sweeping ? _7196 : _7190;
    assign _528 = _7197;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_image_valid <= _600;
        else
            f_image_valid <= _528;
    end
    assign _530 = host_start;
    assign _541 = _530 & f_image_valid;
    assign _551 = _541 & _550;
    assign _554 = _551 & _553;
    assign _7232 = _554 ? _627 : _7230;
    assign _531 = _7232;
    always @(posedge _515 or posedge _513) begin
        if (_513)
            f_pout <= _627;
        else
            f_pout <= _531;
    end
    assign _2748 = f_pout[7:7];
    assign _533 = host_pin_src;
    assign _2744 = _533[23:21];
    always @* begin
        case (_2744)
        0:
            _2755 = _2748;
        1:
            _2755 = f_lane0_out;
        2:
            _2755 = _2749;
        3:
            _2755 = _2750;
        4:
            _2755 = _2752;
        5:
            _2755 = f_lane1_out;
        6:
            _2755 = _2753;
        default:
            _2755 = _2754;
        endcase
    end
    assign _535 = host_pin_src_hi;
    assign _2743 = _535[7:7];
    assign _2765 = _2743 ? _2764 : _2755;
    assign _2850 = { _2765,
                     _2777,
                     _2789,
                     _2801,
                     _2813,
                     _2825,
                     _2837,
                     _2849 };
    assign _7234 = _2850 & _7233;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7234;
    assign pins_oe = _4411;
    assign st_running = _4337;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1506;
    assign st_accepting = _4336;
    assign st_taken = _2905;
    assign st_taken_edge = _2944;
    assign st_viol = _2931;
    assign st_viol_kind = _2941;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1320;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4332;
    assign st_rx_empty = _4118;
    assign st_vlog_data = _4116;
    assign st_vlog_empty = _3417;
    assign st_cov_rdata = _3568;
    assign st_irq = _3421;
    assign st_halted_viol = _3375;
    assign st_rx_overflow = _3368;
    assign st_vlog_overflow = _3284;
    assign st_cov_overrun = _3277;
    assign st_host_err = _3261;
    assign st_host_err_cause = _3266;
    assign st_lane_active = _3192;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3182;
    assign st_tx_underrun = _3158;
    assign st_digest = _2935;
    assign st_trip = trip_r;
    assign st_drops = _2742;
    assign st_lane_status = _1222;
    assign st_pkt_busy = _284;
    assign st_pkt_rdata = _628;
    assign st_pkt_cnt = _622;
    assign st_cnt = _615;
    assign st_crc = _612;
    assign st_spec_locs = _546;
    assign st_trace_ptr = _609;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _601;

endmodule
