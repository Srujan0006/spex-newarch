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
    host_start_loc,
    host_recover_loc,
    host_rec_waddr,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    host_lane0_dir,
    host_pkt0_en,
    host_rec_we,
    host_pre_entry,
    host_keep_chg,
    clear,
    clock,
    pins_in,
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
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [11:0] host_rec_waddr;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input host_lane0_dir;
    input host_pkt0_en;
    input host_rec_we;
    input host_pre_entry;
    input host_keep_chg;
    input clear;
    input clock;
    input [7:0] pins_in;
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

    wire _586;
    wire _588;
    wire _589;
    wire _590;
    wire _592;
    wire _1;
    reg _587;
    wire [23:0] _608;
    wire [7:0] _613;
    wire [7:0] _635;
    wire [7:0] _9;
    reg [7:0] _614;
    wire [2:0] _867;
    wire [2:0] _908;
    wire [2:0] _909;
    wire [2:0] _870;
    wire [2:0] _869;
    wire [2:0] _871;
    wire [2:0] _872;
    wire [2:0] _910;
    wire [2:0] _912;
    wire [2:0] _914;
    wire [2:0] _12;
    reg [2:0] _868;
    wire [7:0] _1207;
    wire [2:0] _1182;
    wire [2:0] _1144;
    wire [2:0] _1145;
    wire [2:0] _1183;
    wire [2:0] _1185;
    wire [2:0] _1187;
    wire [2:0] _13;
    reg [2:0] _1141;
    wire [7:0] _1197;
    wire [15:0] _1208;
    wire [7:0] _1329;
    wire [7:0] _1330;
    wire [7:0] _1325;
    wire _1326;
    wire _1327;
    wire _1318;
    wire _1315;
    wire _1316;
    wire _1312;
    wire _1309;
    wire _1310;
    wire _1311;
    wire _1313;
    wire _1317;
    wire _1319;
    wire _1308;
    wire _1320;
    wire _1321;
    wire _1328;
    wire [7:0] _1331;
    wire [7:0] _1333;
    wire [7:0] _15;
    reg [7:0] _1324;
    wire [7:0] _1460;
    wire _1456;
    wire _1457;
    wire _1448;
    wire _1445;
    wire _1446;
    wire _1442;
    wire _1439;
    wire _1440;
    wire _1441;
    wire _1443;
    wire _1447;
    wire _1449;
    wire _1307;
    wire _1437;
    wire _1438;
    wire _1450;
    wire _1451;
    wire _1458;
    wire [7:0] _1461;
    wire [7:0] _1463;
    wire [7:0] _16;
    reg [7:0] _1454;
    wire [7:0] _2590;
    wire _2586;
    wire _2587;
    wire _2580;
    wire _2581;
    wire _2588;
    wire [7:0] _2591;
    wire [7:0] _2593;
    wire [7:0] _17;
    reg [7:0] _2584;
    wire [7:0] _2605;
    wire _2601;
    wire _2602;
    wire _2603;
    wire [7:0] _2606;
    wire [7:0] _2608;
    wire [7:0] _18;
    reg [7:0] _2599;
    wire [7:0] _2638;
    wire _2634;
    wire _2635;
    wire _2629;
    wire _2636;
    wire [7:0] _2639;
    wire _20;
    wire [7:0] _2641;
    wire [7:0] _21;
    reg [7:0] _2632;
    wire [39:0] _2642;
    wire [3:0] _2752;
    wire _2792;
    wire _2793;
    wire [1:0] _2789;
    wire _2790;
    wire _2794;
    reg [7:0] _2784;
    wire [7:0] _2775;
    wire [7:0] _2776;
    wire [7:0] _2777;
    reg [7:0] _2780;
    wire [7:0] _2767;
    wire [7:0] _23;
    wire [7:0] _2768;
    reg [7:0] _2771;
    wire [7:0] _2781;
    wire [7:0] _2785;
    wire _2787;
    wire _2788;
    wire _2764;
    wire _2765;
    wire [1:0] _2761;
    wire _2762;
    wire _2766;
    wire _2758;
    wire [5:0] _2756;
    wire _2757;
    wire _2759;
    wire _2755;
    wire _2760;
    wire [3:0] f_trip_now;
    wire [3:0] _2796;
    wire [3:0] _2798;
    wire [3:0] _24;
    reg [3:0] trip_r;
    wire [31:0] _2834;
    wire [31:0] _3010;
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
    wire _2896;
    wire [31:0] _2899;
    wire _2888;
    wire [31:0] _2891;
    wire _2880;
    wire [31:0] _2883;
    wire _2872;
    wire [31:0] _2875;
    wire _2864;
    wire [31:0] _2867;
    wire _2856;
    wire [31:0] _2859;
    wire [11:0] _2850;
    wire [7:0] _2848;
    wire [5:0] _2847;
    wire [1:0] _2845;
    wire [1:0] _2846;
    wire [19:0] _2849;
    wire [31:0] _2851;
    wire [31:0] _2852;
    wire [30:0] _2853;
    wire [31:0] _2855;
    wire [31:0] _2860;
    wire [30:0] _2861;
    wire [31:0] _2863;
    wire [31:0] _2868;
    wire [30:0] _2869;
    wire [31:0] _2871;
    wire [31:0] _2876;
    wire [30:0] _2877;
    wire [31:0] _2879;
    wire [31:0] _2884;
    wire [30:0] _2885;
    wire [31:0] _2887;
    wire [31:0] _2892;
    wire [30:0] _2893;
    wire [31:0] _2895;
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
    wire _2832;
    wire [31:0] _3013;
    reg _2801;
    wire _2802;
    wire [31:0] _3015;
    wire [31:0] _26;
    reg [31:0] _2835;
    wire _3046;
    wire _3051;
    wire _3035;
    wire _3040;
    wire _3052;
    wire _3028;
    wire _3029;
    wire _3053;
    wire _3058;
    wire _3060;
    wire _28;
    reg _3056;
    wire _3061;
    wire _3077;
    wire _3082;
    wire _3084;
    wire _30;
    reg _3080;
    wire [1:0] _3090;
    wire [2:0] _3165;
    wire [2:0] _3167;
    wire [2:0] _35;
    reg [2:0] _3164;
    wire _3160;
    wire [2:0] _3150;
    wire [2:0] _3146;
    wire [2:0] _3147;
    wire [2:0] _3151;
    wire [2:0] _3142;
    wire [2:0] _3141;
    wire [2:0] _3143;
    wire [2:0] _3140;
    wire [2:0] _3144;
    wire [2:0] _3152;
    wire _3128;
    wire _3124;
    wire _3125;
    wire _3126;
    wire _3127;
    wire _3129;
    wire _3137;
    wire _3117;
    wire _3118;
    wire _3116;
    wire _3119;
    wire _3120;
    wire _3121;
    wire _3113;
    wire _3114;
    wire [1:0] _38;
    wire _3111;
    wire _3112;
    wire _3115;
    wire _3122;
    wire _3104;
    wire _3108;
    wire _3101;
    wire _3097;
    wire _3102;
    wire _3095;
    wire _40;
    wire _3094;
    wire _3096;
    wire _3103;
    wire _3109;
    wire _3092;
    wire _3091;
    wire _3093;
    wire _3110;
    wire _3123;
    wire _3138;
    wire [2:0] _3153;
    wire _3155;
    wire _3156;
    wire _3161;
    wire _3169;
    wire _42;
    wire _3171;
    wire _43;
    reg _3159;
    wire _2627;
    wire _2626;
    wire _2628;
    wire _2623;
    wire _2624;
    wire _2615;
    wire _2625;
    wire _3172;
    wire _3177;
    wire _3179;
    wire _45;
    reg _3175;
    wire _2596;
    wire _3184;
    wire _3186;
    wire _47;
    reg _3182;
    wire _3274;
    wire f_pkt_drop1;
    wire _49;
    wire _3285;
    wire f_pkt_drop0;
    wire _50;
    wire _3292;
    wire _3290;
    wire _2578;
    wire _2571;
    wire _2579;
    wire _1435;
    wire _1431;
    wire _1436;
    wire _3287;
    wire _51;
    wire _3288;
    wire _3289;
    wire _3291;
    wire _3293;
    wire _3298;
    wire _3300;
    wire _52;
    reg _3296;
    wire _3304;
    wire _3305;
    wire _3310;
    wire _56;
    wire _3312;
    wire _3314;
    wire _57;
    reg _3308;
    wire _3320;
    wire _3322;
    wire _3318;
    wire _3324;
    wire _3325;
    wire _3326;
    wire _3316;
    wire _3327;
    wire _3329;
    wire _58;
    reg _3303;
    wire _3344;
    wire [4:0] _60;
    wire [5:0] _3337;
    wire _3338;
    wire _3339;
    wire _62;
    wire _3340;
    wire [4:0] _3332;
    wire [4:0] _3330;
    wire [4:0] _64;
    wire _3331;
    wire [4:0] _3333;
    wire [5:0] _3334;
    wire _3335;
    wire _3336;
    wire _3341;
    wire _3345;
    wire _3346;
    wire _3347;
    wire _3488;
    wire _3486;
    wire _3485;
    wire _3487;
    wire _3489;
    wire _3477;
    wire _3475;
    wire _3473;
    wire _3471;
    wire _67;
    wire _3470;
    wire _3472;
    wire _3474;
    wire _3476;
    wire f_host_cov_we;
    wire _3479;
    wire _3480;
    wire [23:0] _3349;
    wire [23:0] _3352;
    wire [23:0] _3353;
    wire [23:0] _68;
    reg [23:0] _3350;
    wire [31:0] _3468;
    wire [11:0] _3462;
    wire _3459;
    wire _3460;
    wire [11:0] _3461;
    wire _3463;
    wire [11:0] _3464;
    wire [11:0] _3465;
    wire [11:0] _3386;
    wire [11:0] _3383;
    wire [12:0] _3380;
    wire [9:0] _3377;
    wire [12:0] _3378;
    wire [12:0] _3379;
    reg [2:0] _3354;
    wire [2:0] _69;
    reg [2:0] _3374;
    wire [12:0] _3375;
    wire [12:0] _3360;
    wire [12:0] _3359;
    wire [15:0] _3355;
    wire _3358;
    wire [12:0] _3361;
    wire [12:0] _70;
    reg [12:0] _3370;
    wire _3376;
    wire [12:0] _3381;
    wire [12:0] _3367;
    wire _3382;
    wire [11:0] _3385;
    wire [15:0] _3362;
    wire _3363;
    wire _71;
    reg _3366;
    wire [11:0] _3387;
    wire [11:0] _72;
    reg [11:0] _3452;
    wire [11:0] _3390;
    reg [1:0] _3356;
    reg [15:0] _3357;
    wire [15:0] _3388;
    wire _3389;
    wire [11:0] _3392;
    wire [11:0] _73;
    reg [11:0] _3449;
    wire _3453;
    wire _3454;
    wire [11:0] _3455;
    wire [11:0] _3446;
    wire _3456;
    wire [11:0] _3457;
    wire _3445;
    wire [11:0] _3458;
    wire [7:0] _3441;
    wire [1:0] _3436;
    wire _3394;
    wire _3393;
    wire _3395;
    wire _74;
    reg _3434;
    wire [1:0] _3437;
    wire [6:0] _3431;
    wire [8:0] _3438;
    wire [7:0] _3429;
    wire [8:0] _3430;
    wire [8:0] _3439;
    wire _3440;
    wire [7:0] _3443;
    wire [31:0] _3466;
    wire [31:0] _76;
    wire [31:0] _3467;
    wire [31:0] _3469;
    reg [31:0] _3481[0:255];
    wire [7:0] _77;
    reg [7:0] _3427;
    wire [7:0] _78;
    reg [7:0] _3423;
    wire [7:0] _2619;
    wire [7:0] _79;
    reg [7:0] _2622;
    wire [7:0] _81;
    wire [7:0] _3420;
    wire _3396;
    wire _2610;
    wire _2609;
    wire _2611;
    wire _3397;
    wire _82;
    reg _2614;
    wire _83;
    reg _3100;
    wire [7:0] _3424;
    wire _85;
    wire [7:0] _3399;
    wire [7:0] _3400;
    wire [7:0] _3402;
    wire [7:0] _86;
    reg [7:0] _595;
    wire _3404;
    wire _3406;
    wire _3407;
    wire _3409;
    wire _87;
    reg tr_full;
    wire _582;
    wire _583;
    wire [23:0] _575;
    wire [23:0] _3412;
    wire [23:0] _3411;
    wire [23:0] _3413;
    wire [23:0] _3414;
    wire [23:0] _88;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _576;
    wire [7:0] _90;
    wire [7:0] _566;
    wire _568;
    wire _569;
    wire _554;
    wire _555;
    wire _570;
    wire _3416;
    wire _3418;
    wire _91;
    reg f_tr_first;
    wire _571;
    wire _577;
    wire _549;
    wire _3419;
    wire _92;
    reg f_tr_on;
    wire _550;
    wire _578;
    wire _584;
    wire _93;
    reg f_tw_v;
    wire [7:0] _3428;
    wire [31:0] _3482;
    reg [31:0] _3490;
    wire [31:0] _94;
    wire _3491;
    wire _3492;
    wire [31:0] _3494;
    wire _4015;
    wire _4016;
    wire [47:0] _4013;
    reg [47:0] _4017;
    wire _4009;
    wire _4010;
    reg [47:0] _4011;
    wire _4003;
    wire _4004;
    reg [47:0] _4005;
    wire [1:0] _3996;
    wire [1:0] _3501;
    wire [1:0] _3502;
    wire [1:0] _97;
    reg [1:0] _3499;
    wire _3997;
    wire _3998;
    wire [2:0] _3970;
    wire [28:0] _3510;
    wire [28:0] _3512;
    wire [28:0] _3513;
    wire [2:0] _3506;
    wire _3508;
    wire [28:0] _3514;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3967;
    wire [2:0] _3532;
    wire _3528;
    wire _3529;
    wire _3526;
    wire _3530;
    wire [2:0] _3533;
    wire _3523;
    wire _3524;
    wire _3521;
    wire _3520;
    wire _3522;
    wire _3525;
    wire [2:0] _3535;
    wire _3516;
    wire [2:0] _3536;
    wire [2:0] _99;
    reg [2:0] _3519;
    wire _3958;
    wire [2:0] _3960;
    wire [2:0] _3553;
    wire _3549;
    wire _3550;
    wire _3547;
    wire _3551;
    wire [2:0] _3554;
    wire _3544;
    wire _3545;
    wire _3542;
    wire _3541;
    wire _3543;
    wire _3546;
    wire [2:0] _3556;
    wire _3537;
    wire [2:0] _3557;
    wire [2:0] _100;
    reg [2:0] _3540;
    wire _3955;
    wire [2:0] _3957;
    wire [2:0] _3961;
    wire [2:0] _3574;
    wire _3570;
    wire _3571;
    wire _3568;
    wire _3572;
    wire [2:0] _3575;
    wire _3565;
    wire _3566;
    wire _3563;
    wire _3562;
    wire _3564;
    wire _3567;
    wire [2:0] _3577;
    wire _3558;
    wire [2:0] _3578;
    wire [2:0] _101;
    reg [2:0] _3561;
    wire _3951;
    wire [2:0] _3953;
    wire [2:0] _3595;
    wire _3591;
    wire _3592;
    wire _3589;
    wire _3593;
    wire [2:0] _3596;
    wire _3586;
    wire _3587;
    wire _3584;
    wire _3583;
    wire _3585;
    wire _3588;
    wire [2:0] _3598;
    wire _3579;
    wire [2:0] _3599;
    wire [2:0] _102;
    reg [2:0] _3582;
    wire _3948;
    wire [2:0] _3950;
    wire [2:0] _3954;
    wire [2:0] _3962;
    wire [2:0] _3616;
    wire _3612;
    wire _3613;
    wire _3610;
    wire _3614;
    wire [2:0] _3617;
    wire _3607;
    wire _3608;
    wire _3605;
    wire _3604;
    wire _3606;
    wire _3609;
    wire [2:0] _3619;
    wire _3600;
    wire [2:0] _3620;
    wire [2:0] _103;
    reg [2:0] _3603;
    wire _3943;
    wire [2:0] _3945;
    wire [2:0] _3637;
    wire _3633;
    wire _3634;
    wire _3631;
    wire _3635;
    wire [2:0] _3638;
    wire _3628;
    wire _3629;
    wire _3626;
    wire _3625;
    wire _3627;
    wire _3630;
    wire [2:0] _3640;
    wire _3621;
    wire [2:0] _3641;
    wire [2:0] _104;
    reg [2:0] _3624;
    wire _3940;
    wire [2:0] _3942;
    wire [2:0] _3946;
    wire [2:0] _3658;
    wire _3654;
    wire _3655;
    wire _3652;
    wire _3656;
    wire [2:0] _3659;
    wire _3649;
    wire _3650;
    wire _3647;
    wire _3646;
    wire _3648;
    wire _3651;
    wire [2:0] _3661;
    wire _3642;
    wire [2:0] _3662;
    wire [2:0] _105;
    reg [2:0] _3645;
    wire _3936;
    wire [2:0] _3938;
    wire [2:0] _3679;
    wire _3675;
    wire _3676;
    wire _3673;
    wire _3677;
    wire [2:0] _3680;
    wire _3670;
    wire _3671;
    wire _3668;
    wire _3667;
    wire _3669;
    wire _3672;
    wire [2:0] _3682;
    wire _3663;
    wire [2:0] _3683;
    wire [2:0] _106;
    reg [2:0] _3666;
    wire _3933;
    wire [2:0] _3935;
    wire [2:0] _3939;
    wire [2:0] _3947;
    wire [2:0] _3963;
    wire _3928;
    wire _3927;
    wire _3929;
    wire _3925;
    wire _3924;
    wire _3926;
    wire _3930;
    wire _3921;
    wire _3920;
    wire _3922;
    wire _3918;
    wire _3917;
    wire _3919;
    wire _3923;
    wire _3931;
    wire [2:0] _3964;
    wire [2:0] _3701;
    wire _3697;
    wire _3698;
    wire _3695;
    wire _3699;
    wire [2:0] _3702;
    wire _3692;
    wire _3693;
    wire _3691;
    wire _3694;
    wire [2:0] _3704;
    wire _3685;
    wire [2:0] _3690;
    wire _3684;
    wire [2:0] _3705;
    wire [2:0] _107;
    reg [2:0] _3688;
    wire _3906;
    wire _3905;
    wire _3907;
    wire [2:0] _3909;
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
    wire [2:0] _108;
    reg [2:0] _3710;
    wire _3901;
    wire _3900;
    wire _3902;
    wire [2:0] _3904;
    wire _3910;
    wire [2:0] _3911;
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
    wire [2:0] _109;
    reg [2:0] _3732;
    wire _3894;
    wire _3893;
    wire _3895;
    wire [2:0] _3897;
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
    wire [2:0] _110;
    reg [2:0] _3754;
    wire _3889;
    wire _3888;
    wire _3890;
    wire [2:0] _3892;
    wire _3898;
    wire [2:0] _3899;
    wire _3912;
    wire [2:0] _3913;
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
    wire [2:0] _111;
    reg [2:0] _3776;
    wire _3880;
    wire _3879;
    wire _3881;
    wire [2:0] _3883;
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
    wire [2:0] _112;
    reg [2:0] _3798;
    wire _3875;
    wire _3874;
    wire _3876;
    wire [2:0] _3878;
    wire _3884;
    wire [2:0] _3885;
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
    wire [2:0] _113;
    reg [2:0] _3820;
    wire _3868;
    wire _3867;
    wire _3869;
    wire [2:0] _3871;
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
    wire [2:0] _114;
    reg [2:0] _3842;
    wire _3863;
    wire _3862;
    wire _3864;
    wire [2:0] _3866;
    wire _3872;
    wire [2:0] _3873;
    wire _3886;
    wire [2:0] _3887;
    wire _3914;
    wire [2:0] _3915;
    wire [2:0] _3916;
    wire [2:0] _3965;
    wire [2:0] _3860;
    wire _3966;
    wire [28:0] _3969;
    wire [31:0] _3971;
    wire [47:0] _3972;
    reg [47:0] _3975;
    wire [47:0] _115;
    reg [47:0] _3999;
    wire [1:0] _3992;
    wire [2:0] _3982;
    wire [2:0] _3980;
    wire [2:0] _3983;
    wire _2595;
    wire _3495;
    wire _3496;
    wire _3978;
    wire [2:0] _3984;
    reg [2:0] _3987;
    wire [2:0] _116;
    wire _3343;
    wire _3976;
    wire _118;
    wire _3977;
    wire [1:0] _3993;
    wire [1:0] _119;
    reg [1:0] _3990;
    reg [47:0] _4018;
    wire [4:0] _4230;
    wire _4231;
    wire _4232;
    reg [7:0] _4233;
    wire [4:0] _4224;
    wire _4225;
    wire _4226;
    reg [7:0] _4227;
    wire [4:0] _4218;
    wire _4219;
    wire _4220;
    reg [7:0] _4221;
    wire [4:0] _4212;
    wire _4213;
    wire _4214;
    reg [7:0] _4215;
    wire [4:0] _4206;
    wire _4207;
    wire _4208;
    reg [7:0] _4209;
    wire [4:0] _4200;
    wire _4201;
    wire _4202;
    reg [7:0] _4203;
    wire [4:0] _4194;
    wire _4195;
    wire _4196;
    reg [7:0] _4197;
    wire [4:0] _4188;
    wire _4189;
    wire _4190;
    reg [7:0] _4191;
    wire [4:0] _4182;
    wire _4183;
    wire _4184;
    reg [7:0] _4185;
    wire [4:0] _4176;
    wire _4177;
    wire _4178;
    reg [7:0] _4179;
    wire [4:0] _4170;
    wire _4171;
    wire _4172;
    reg [7:0] _4173;
    wire [4:0] _4164;
    wire _4165;
    wire _4166;
    reg [7:0] _4167;
    wire [4:0] _4158;
    wire _4159;
    wire _4160;
    reg [7:0] _4161;
    wire [4:0] _4152;
    wire _4153;
    wire _4154;
    reg [7:0] _4155;
    wire [4:0] _4146;
    wire _4147;
    wire _4148;
    reg [7:0] _4149;
    wire [4:0] _4140;
    wire _4141;
    wire _4142;
    reg [7:0] _4143;
    wire [4:0] _4134;
    wire _4135;
    wire _4136;
    reg [7:0] _4137;
    wire [4:0] _4128;
    wire _4129;
    wire _4130;
    reg [7:0] _4131;
    wire [4:0] _4122;
    wire _4123;
    wire _4124;
    reg [7:0] _4125;
    wire [4:0] _4116;
    wire _4117;
    wire _4118;
    reg [7:0] _4119;
    wire [4:0] _4110;
    wire _4111;
    wire _4112;
    reg [7:0] _4113;
    wire [4:0] _4104;
    wire _4105;
    wire _4106;
    reg [7:0] _4107;
    wire [4:0] _4098;
    wire _4099;
    wire _4100;
    reg [7:0] _4101;
    wire [4:0] _4092;
    wire _4093;
    wire _4094;
    reg [7:0] _4095;
    wire [4:0] _4086;
    wire _4087;
    wire _4088;
    reg [7:0] _4089;
    wire [4:0] _4080;
    wire _4081;
    wire _4082;
    reg [7:0] _4083;
    wire [4:0] _4074;
    wire _4075;
    wire _4076;
    reg [7:0] _4077;
    wire [4:0] _4068;
    wire _4069;
    wire _4070;
    reg [7:0] _4071;
    wire [4:0] _4062;
    wire _4063;
    wire _4064;
    reg [7:0] _4065;
    wire [4:0] _4056;
    wire _4057;
    wire _4058;
    reg [7:0] _4059;
    wire _4051;
    wire _4052;
    reg [7:0] _4053;
    wire [4:0] _4031;
    wire [4:0] _4032;
    wire [4:0] _4026;
    wire [4:0] _4027;
    wire [4:0] _4033;
    reg [4:0] _4036;
    wire [4:0] _122;
    wire _4045;
    wire _4046;
    reg [7:0] _4047;
    wire [4:0] _4040;
    wire [4:0] _4041;
    wire [4:0] _123;
    reg [4:0] _4030;
    reg [7:0] _4234;
    wire [31:0] _4235;
    wire [31:0] _4236;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _2836;
    wire [1:0] _2838;
    reg [1:0] _2841;
    reg _2831;
    reg [1:0] _2844;
    reg _2805;
    wire _4237;
    wire _4238;
    wire _4239;
    wire [7:0] _4307;
    wire [7:0] _4308;
    wire [7:0] _4258;
    wire [7:0] _4256;
    wire [7:0] _4255;
    wire [7:0] _4254;
    wire [7:0] _4253;
    reg [7:0] _4257;
    wire [7:0] _4259;
    wire [7:0] _4260;
    wire [7:0] _4251;
    wire [7:0] _4252;
    wire [7:0] _4261;
    wire [7:0] _4301;
    wire [7:0] _4302;
    wire [7:0] _4304;
    wire [7:0] _4306;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _4309;
    wire [7:0] _140;
    wire [7:0] _7026;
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
    reg _2712;
    wire _2710;
    wire _2709;
    wire _2707;
    wire _2708;
    wire _2706;
    wire _2705;
    wire _2704;
    wire [2:0] _2703;
    reg _2711;
    wire _2702;
    wire _2713;
    reg _2700;
    wire _2698;
    wire _2697;
    wire _2695;
    wire _2696;
    wire _2694;
    wire _2693;
    wire _2692;
    wire [2:0] _2691;
    reg _2699;
    wire _2690;
    wire _2701;
    reg _2688;
    wire _2686;
    wire _2685;
    wire _2683;
    wire _2684;
    wire _2682;
    wire _2681;
    wire _2680;
    wire [2:0] _2679;
    reg _2687;
    wire _2678;
    wire _2689;
    reg _2676;
    wire _2674;
    wire _2673;
    wire _2671;
    wire _2672;
    wire _2670;
    wire _2669;
    wire _2668;
    wire [2:0] _2667;
    reg _2675;
    wire _2666;
    wire _2677;
    wire _4328;
    wire _142;
    wire _4326;
    wire _4327;
    wire _4329;
    wire _4331;
    wire _143;
    reg _2662;
    wire _145;
    wire f_lane1_ck;
    wire _4350;
    wire _147;
    wire _4348;
    wire _4349;
    wire _4351;
    wire _4353;
    wire _148;
    reg _2658;
    wire _150;
    wire f_lane0_ck;
    reg _2664;
    wire _2654;
    wire _2653;
    wire _2651;
    wire _2652;
    wire _2650;
    wire _2649;
    wire [3:0] _7017;
    wire [7:0] _7019;
    wire [5:0] _7013;
    wire [7:0] _7015;
    wire [6:0] _7009;
    wire [7:0] _7011;
    wire _7008;
    wire [7:0] _7012;
    wire _7007;
    wire [7:0] _7016;
    wire _7006;
    wire [7:0] _7020;
    wire [7:0] _7021;
    wire [3:0] _4296;
    wire [7:0] _4298;
    wire [5:0] _4292;
    wire [7:0] _4294;
    wire [6:0] _4288;
    wire [7:0] _4290;
    wire [7:0] _4285;
    wire [7:0] _4284;
    reg [7:0] _4287;
    wire _4277;
    wire [7:0] _4291;
    wire _4276;
    wire [7:0] _4295;
    wire _4275;
    wire [7:0] _4299;
    wire _4262;
    wire f_a_tx_en;
    wire [7:0] _4300;
    wire [7:0] _7004;
    wire [7:0] _7000;
    wire [7:0] _6998;
    wire [7:0] _6997;
    wire [7:0] _6996;
    wire [7:0] _6995;
    reg [7:0] _6999;
    wire [7:0] _7001;
    wire [7:0] _7002;
    wire [7:0] _4249;
    wire [7:0] _4247;
    wire [7:0] _4246;
    wire [7:0] _4245;
    wire [7:0] _4244;
    reg [7:0] _4248;
    wire [7:0] f_a_mask;
    wire [7:0] _6993;
    wire [7:0] _6994;
    wire [7:0] _7003;
    wire [7:0] _7005;
    wire [7:0] _7022;
    wire _4241;
    wire f_drive;
    wire _4243;
    wire [7:0] _7023;
    wire _152;
    wire _154;
    wire _538;
    wire _539;
    wire [6:0] _534;
    wire _535;
    wire [6:0] _529;
    wire _533;
    wire _536;
    wire [31:0] _156;
    wire [31:0] _6986;
    wire [31:0] _4468;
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
    wire [30:0] _4436;
    wire [31:0] _4437;
    wire [31:0] _4439;
    wire [30:0] _4433;
    wire [31:0] _4434;
    wire [30:0] _4426;
    wire [31:0] _4427;
    wire [31:0] _4429;
    wire [30:0] _4423;
    wire [31:0] _4424;
    wire [30:0] _4416;
    wire [31:0] _4417;
    wire [31:0] _4419;
    wire [30:0] _4413;
    wire [31:0] _4414;
    wire [30:0] _4406;
    wire [31:0] _4407;
    wire [31:0] _4409;
    wire [30:0] _4403;
    wire [31:0] _4404;
    wire [30:0] _4396;
    wire [31:0] _4397;
    wire [31:0] _4399;
    wire [30:0] _4393;
    wire [31:0] _4394;
    wire [7:0] _4387;
    wire [7:0] _4386;
    wire [7:0] _4385;
    wire [7:0] _4384;
    wire [7:0] _4383;
    wire [7:0] _4382;
    wire [7:0] _4381;
    wire [7:0] _4380;
    wire [7:0] _4379;
    wire [7:0] _4378;
    wire [7:0] _4377;
    wire [7:0] _4376;
    wire [7:0] _4375;
    wire [7:0] _4374;
    wire [7:0] _4373;
    wire [7:0] _4372;
    wire [3:0] _4370;
    wire [3:0] _4369;
    wire [3:0] _4371;
    reg [7:0] _4388;
    wire [31:0] _4389;
    wire _4366;
    wire _4367;
    wire [31:0] _4471;
    wire [31:0] _4361;
    wire [31:0] _4472;
    wire [31:0] _157;
    reg [31:0] _4359;
    wire [31:0] _4390;
    wire _4391;
    wire [31:0] _4400;
    wire _4401;
    wire [31:0] _4410;
    wire _4411;
    wire [31:0] _4420;
    wire _4421;
    wire [31:0] _4430;
    wire _4431;
    wire [31:0] _4440;
    wire _4441;
    wire [31:0] _4450;
    wire _4451;
    wire [31:0] _4460;
    wire _4461;
    wire [31:0] _4470;
    wire [31:0] _6987;
    wire f_sw_match;
    wire _6989;
    wire _6991;
    wire _6980;
    wire _6981;
    wire _6983;
    wire _6985;
    wire f_sw_last;
    wire _6976;
    wire _159;
    wire _6970;
    wire _6971;
    wire _6972;
    wire _6973;
    wire _6978;
    wire _4355;
    wire [1:0] _6962;
    wire [1:0] _6958;
    wire _6949;
    wire [1:0] _6951;
    wire _6948;
    wire [1:0] _6953;
    wire _6947;
    wire [1:0] _6955;
    wire [1:0] _6956;
    wire [7:0] _2527;
    wire _2529;
    wire _2520;
    wire [15:0] _2515;
    wire _2516;
    wire _2517;
    wire _2514;
    wire _2518;
    wire _2521;
    wire [3:0] _2511;
    wire _2513;
    wire _2522;
    wire _2509;
    wire _2505;
    wire _2506;
    wire _2503;
    wire _2507;
    wire _2510;
    wire _2501;
    wire [15:0] _2496;
    wire _2497;
    wire _2491;
    wire _2498;
    wire _2489;
    wire _2499;
    wire _2502;
    wire [1:0] _2488;
    reg _2523;
    wire _2487;
    wire _2524;
    wire _2480;
    wire _2479;
    wire _2481;
    wire _2482;
    wire _2483;
    wire [3:0] _2477;
    reg _2484;
    wire _2485;
    wire [15:0] _2472;
    wire _2474;
    wire [16:0] _2467;
    wire [15:0] _2462;
    wire [15:0] _2461;
    wire _2459;
    wire _2460;
    wire [15:0] _2463;
    wire [16:0] _2464;
    wire [16:0] _2465;
    reg [16:0] _2468;
    wire _2469;
    wire _2470;
    wire [15:0] _2454;
    wire _2456;
    wire [13:0] _2402;
    wire [16:0] _2447;
    wire [15:0] _2399;
    wire [15:0] _2398;
    wire _2396;
    wire _2397;
    wire [15:0] _2400;
    wire [16:0] _2401;
    wire [16:0] _2448;
    reg [16:0] _2451;
    wire [16:0] _2394;
    wire _2452;
    wire _2453;
    wire _2457;
    wire _2471;
    wire [1:0] _2390;
    reg [15:0] _2391;
    wire _2393;
    wire _2475;
    wire [7:0] _2384;
    wire _2386;
    wire _2387;
    wire _2383;
    wire _2388;
    wire [7:0] _2377;
    wire [7:0] _2375;
    wire [7:0] _2376;
    wire [7:0] _2378;
    wire _2380;
    wire _2381;
    wire _2389;
    wire _2476;
    wire _2486;
    wire _2525;
    wire _2526;
    wire _2530;
    wire f_fire3;
    wire [7:0] _2022;
    wire _2024;
    wire _2010;
    wire _2006;
    wire _2007;
    wire _2004;
    wire _2008;
    wire _2011;
    wire [3:0] _2001;
    wire _2003;
    wire _2012;
    wire _1996;
    wire _1992;
    wire _1993;
    wire _1990;
    wire _1994;
    wire _1997;
    wire _1988;
    wire [15:0] _1983;
    wire _1984;
    wire _1978;
    wire _1985;
    wire _1976;
    wire _1986;
    wire _1989;
    wire [1:0] _1975;
    reg _2013;
    wire _1974;
    wire _2014;
    wire _1878;
    wire _1877;
    wire _1879;
    wire _1883;
    wire _1884;
    wire [3:0] _1875;
    reg _1966;
    wire _1967;
    wire [15:0] _1870;
    wire _1872;
    wire [15:0] _1860;
    wire [15:0] _1859;
    wire _1857;
    wire _1858;
    wire [15:0] _1861;
    wire [16:0] _1862;
    wire [16:0] _1863;
    reg [16:0] _1866;
    wire _1867;
    wire _1868;
    wire [15:0] _1852;
    wire _1854;
    wire [16:0] _1845;
    wire [15:0] _1535;
    wire [15:0] _1534;
    wire _1532;
    wire _1533;
    wire [15:0] _1536;
    wire [16:0] _1537;
    wire [16:0] _1846;
    reg [16:0] _1849;
    wire [16:0] _1530;
    wire _1850;
    wire _1851;
    wire _1855;
    wire _1869;
    wire [1:0] _1517;
    reg [15:0] _1527;
    wire _1529;
    wire _1873;
    wire [7:0] _1511;
    wire _1513;
    wire _1514;
    wire _1501;
    wire _1515;
    wire [7:0] _1494;
    wire [7:0] _1492;
    wire [7:0] _1493;
    wire [7:0] _1495;
    wire _1497;
    wire [127:0] _1478;
    wire [2:0] _6932;
    wire [2:0] _6928;
    wire _6923;
    wire [2:0] _6925;
    wire [7:0] _2822;
    wire _2824;
    wire _2825;
    wire _2820;
    wire _2821;
    wire f_unexp_now;
    wire _4476;
    wire _4477;
    wire _4479;
    wire _4480;
    wire _4475;
    wire _4473;
    wire _4481;
    wire _160;
    reg _2817;
    wire _2818;
    wire [15:0] _6917;
    wire _6913;
    wire [14:0] _6912;
    wire [15:0] _6914;
    wire [15:0] _6909;
    wire [15:0] _6910;
    wire _6906;
    wire _6907;
    wire _6908;
    wire [15:0] _6911;
    wire _6903;
    wire _6904;
    wire [15:0] _6915;
    wire [2:0] _5348;
    wire [2:0] _5346;
    wire [2:0] _5345;
    wire [2:0] _5344;
    wire [2:0] _5343;
    wire [7:0] _2369;
    wire _2371;
    wire _2362;
    wire _2358;
    wire _2359;
    wire _2356;
    wire _2360;
    wire _2363;
    wire [3:0] _2353;
    wire _2355;
    wire _2364;
    wire _2351;
    wire _2347;
    wire _2348;
    wire _2345;
    wire _2349;
    wire _2352;
    wire _2343;
    wire [15:0] _2338;
    wire _2339;
    wire _2333;
    wire _2340;
    wire _2331;
    wire _2341;
    wire _2344;
    wire [1:0] _2330;
    reg _2365;
    wire _2329;
    wire _2366;
    wire _2322;
    wire _2321;
    wire _2323;
    wire _2324;
    wire _2325;
    wire [3:0] _2319;
    reg _2326;
    wire _2327;
    wire [15:0] _2314;
    wire _2316;
    wire [15:0] _2304;
    wire [15:0] _2303;
    wire _2301;
    wire _2302;
    wire [15:0] _2305;
    wire [16:0] _2306;
    wire [16:0] _2307;
    reg [16:0] _2310;
    wire _2311;
    wire _2312;
    wire [15:0] _2296;
    wire _2298;
    wire [16:0] _2289;
    wire [15:0] _2241;
    wire [15:0] _2240;
    wire _2238;
    wire _2239;
    wire [15:0] _2242;
    wire [16:0] _2243;
    wire [16:0] _2290;
    reg [16:0] _2293;
    wire [16:0] _2236;
    wire _2294;
    wire _2295;
    wire _2299;
    wire _2313;
    wire [1:0] _2232;
    reg [15:0] _2233;
    wire _2235;
    wire _2317;
    wire [7:0] _2226;
    wire _2228;
    wire _2229;
    wire _2225;
    wire _2230;
    wire [7:0] _2219;
    wire [7:0] _2217;
    wire [7:0] _2218;
    wire [7:0] _2220;
    wire _2222;
    wire _2223;
    wire _2231;
    wire _2318;
    wire _2328;
    wire _2367;
    wire _2368;
    wire _2372;
    wire f_fire2;
    wire [1:0] _2536;
    wire _2056;
    wire f_valid3;
    wire [7:0] _2046;
    wire f_valid2;
    wire [7:0] _2040;
    wire [7:0] _2034;
    wire [7:0] _2028;
    wire [7:0] _2029;
    wire [7:0] _2035;
    wire [7:0] _2041;
    wire [7:0] f_relevant;
    wire [7:0] _2048;
    wire _2050;
    wire _2051;
    wire f_amb_now;
    wire _2053;
    wire _2057;
    wire [7:0] _2020;
    wire [7:0] _4486;
    wire [7:0] _4487;
    wire _4483;
    wire [7:0] _4485;
    wire _4482;
    wire [7:0] _4488;
    wire [7:0] _4490;
    wire [7:0] _161;
    reg [7:0] _2019;
    wire [7:0] f_multi_eff;
    wire [7:0] _2211;
    wire _2213;
    wire _2204;
    wire _2200;
    wire _2201;
    wire _2198;
    wire _2202;
    wire _2205;
    wire [15:0] _1998;
    wire _4495;
    wire _4494;
    wire _4496;
    wire _4493;
    wire _4497;
    wire _4492;
    wire _4498;
    wire [14:0] _4491;
    wire [15:0] _4499;
    wire [15:0] _162;
    reg [15:0] _2000;
    wire [3:0] _2195;
    wire _2197;
    wire _2206;
    wire _2193;
    wire _2189;
    wire _2190;
    wire _2187;
    wire _2191;
    wire _2194;
    wire _2185;
    wire [15:0] _2180;
    wire _2181;
    wire _2175;
    wire _2182;
    wire _2173;
    wire _2183;
    wire _2186;
    wire [1:0] _2172;
    reg _2207;
    wire [1:0] _164;
    wire [1:0] _4500;
    wire [1:0] _165;
    reg [1:0] _1971;
    wire _1973;
    wire _2171;
    wire _2208;
    wire [7:0] _167;
    wire [7:0] _1961;
    wire [7:0] _1962;
    wire _1964;
    wire _4504;
    wire _4502;
    wire _4505;
    wire _4507;
    wire _4509;
    wire _168;
    reg _1196;
    wire f_flag15;
    wire [7:0] _5007;
    wire _5008;
    wire [7:0] _4973;
    wire [7:0] _4974;
    wire [15:0] _4975;
    wire [15:0] _4969;
    wire [14:0] _4967;
    wire [15:0] _4968;
    wire [15:0] _4970;
    wire [14:0] _4964;
    wire [15:0] _4965;
    wire [14:0] _4957;
    wire [15:0] _4958;
    wire [15:0] _4960;
    wire [14:0] _4954;
    wire [15:0] _4955;
    wire [14:0] _4947;
    wire [15:0] _4948;
    wire [15:0] _4950;
    wire [14:0] _4944;
    wire [15:0] _4945;
    wire [14:0] _4937;
    wire [15:0] _4938;
    wire [15:0] _4940;
    wire [14:0] _4934;
    wire [15:0] _4935;
    wire [14:0] _4927;
    wire [15:0] _4928;
    wire [15:0] _4930;
    wire [14:0] _4924;
    wire [15:0] _4925;
    wire [14:0] _4917;
    wire [15:0] _4918;
    wire [15:0] _4920;
    wire [14:0] _4914;
    wire [15:0] _4915;
    wire [14:0] _4907;
    wire [15:0] _4908;
    wire [15:0] _4910;
    wire [14:0] _4904;
    wire [15:0] _4905;
    wire [14:0] _4897;
    wire [15:0] _4898;
    wire [15:0] _4900;
    wire [14:0] _4894;
    wire [15:0] _4895;
    wire [15:0] _4890;
    wire [15:0] _4891;
    wire _4892;
    wire [15:0] _4901;
    wire _4902;
    wire [15:0] _4911;
    wire _4912;
    wire [15:0] _4921;
    wire _4922;
    wire [15:0] _4931;
    wire _4932;
    wire [15:0] _4941;
    wire _4942;
    wire [15:0] _4951;
    wire _4952;
    wire [15:0] _4961;
    wire _4962;
    wire [15:0] _4971;
    wire [7:0] _4885;
    wire [6:0] _4882;
    wire [7:0] _4884;
    wire [7:0] _4886;
    wire [6:0] _4879;
    wire [7:0] _4881;
    wire [6:0] _4872;
    wire [7:0] _4874;
    wire [7:0] _4876;
    wire [6:0] _4869;
    wire [7:0] _4871;
    wire [6:0] _4862;
    wire [7:0] _4864;
    wire [7:0] _4866;
    wire [6:0] _4859;
    wire [7:0] _4861;
    wire [6:0] _4852;
    wire [7:0] _4854;
    wire [7:0] _4856;
    wire [6:0] _4849;
    wire [7:0] _4851;
    wire [6:0] _4842;
    wire [7:0] _4844;
    wire [7:0] _4846;
    wire [6:0] _4839;
    wire [7:0] _4841;
    wire [6:0] _4832;
    wire [7:0] _4834;
    wire [7:0] _4836;
    wire [6:0] _4829;
    wire [7:0] _4831;
    wire [6:0] _4822;
    wire [7:0] _4824;
    wire [7:0] _4826;
    wire [6:0] _4819;
    wire [7:0] _4821;
    wire [6:0] _4812;
    wire [7:0] _4814;
    wire [7:0] _4816;
    wire [6:0] _4809;
    wire [7:0] _4811;
    reg [7:0] _4805;
    wire _4531;
    wire [7:0] _4806;
    wire [7:0] _4530;
    wire [7:0] _4807;
    wire _4808;
    wire [7:0] _4817;
    wire _4818;
    wire [7:0] _4827;
    wire _4828;
    wire [7:0] _4837;
    wire _4838;
    wire [7:0] _4847;
    wire _4848;
    wire [7:0] _4857;
    wire _4858;
    wire [7:0] _4867;
    wire _4868;
    wire [7:0] _4877;
    wire _4878;
    wire [7:0] _4887;
    wire [15:0] _4888;
    wire _4524;
    wire [15:0] _4527;
    wire _4979;
    wire [15:0] _4981;
    wire [15:0] _4977;
    wire [15:0] _4982;
    wire [15:0] _169;
    reg [15:0] _598;
    wire _4998;
    wire _4994;
    wire _4992;
    wire _4993;
    wire _4995;
    wire _4990;
    wire _4996;
    wire _5000;
    wire _5002;
    wire _170;
    reg _4522;
    wire [15:0] _4528;
    reg [15:0] _4976;
    wire _5006;
    wire _5004;
    wire _5009;
    wire _4515;
    reg _4518;
    wire _4514;
    wire _4519;
    wire _5010;
    wire [1:0] _4510;
    wire _4512;
    wire _4513;
    wire _5012;
    wire _171;
    reg _1959;
    wire _5026;
    wire _5027;
    wire _5028;
    wire _5029;
    wire _5031;
    wire _5033;
    wire _172;
    reg _1193;
    wire [2:0] _174;
    wire [1:0] _1953;
    wire _1955;
    wire _1956;
    wire _1960;
    wire [7:0] _5034;
    wire [7:0] _5036;
    wire [7:0] _175;
    reg [7:0] f_prev_rx;
    wire [7:0] _1947;
    wire [7:0] _1948;
    wire [7:0] _1949;
    wire _1951;
    wire [31:0] _5081;
    wire _5082;
    wire [15:0] _5076;
    wire [15:0] _5077;
    wire [15:0] _5078;
    wire _5080;
    wire _5083;
    wire _5051;
    wire _5052;
    wire _5054;
    wire _5055;
    wire _5056;
    wire _5057;
    wire _5059;
    wire _176;
    reg g_crc_bad;
    wire _5053;
    wire _5070;
    wire [5:0] _5068;
    wire _5069;
    wire _5071;
    wire _5072;
    wire _5073;
    wire _5074;
    wire _5075;
    wire _5063;
    wire _5061;
    wire _5060;
    wire _5062;
    wire _5064;
    wire _177;
    reg g_resid_chk;
    wire _5084;
    wire _5086;
    wire _5088;
    wire _178;
    reg _1190;
    wire f_flag13;
    wire _5092;
    wire _5090;
    wire _5093;
    wire _5095;
    wire _5097;
    wire _179;
    reg _1206;
    wire _5111;
    wire _5112;
    wire _5113;
    wire _5114;
    wire _5116;
    wire _5118;
    wire _180;
    reg _1203;
    wire _5164;
    wire [15:0] _5158;
    wire [15:0] _5159;
    wire [15:0] _5160;
    wire _5162;
    wire _5165;
    wire _5133;
    wire _5134;
    wire _5136;
    wire _5137;
    wire _5138;
    wire _5139;
    wire _5141;
    wire _181;
    reg g_crc_bad_0;
    wire _5135;
    wire _5152;
    wire _5151;
    wire _5153;
    wire _5154;
    wire _5155;
    wire _5156;
    wire _5157;
    wire _5145;
    wire _5143;
    wire _5142;
    wire _5144;
    wire _5146;
    wire _182;
    reg g_resid_chk_0;
    wire _5166;
    wire _5168;
    wire _5170;
    wire _183;
    reg _1200;
    wire [7:0] _185;
    wire [7:0] _1939;
    wire [7:0] _1940;
    wire [7:0] _187;
    wire [6:0] _1935;
    wire [7:0] _1936;
    wire _189;
    wire [7:0] _1937;
    wire [7:0] _1938;
    wire [7:0] _1941;
    wire f_match_a;
    wire _1931;
    wire _1929;
    wire _1927;
    wire _1925;
    wire _1923;
    wire _1921;
    wire _1919;
    wire _5185;
    wire _5183;
    wire _5186;
    wire _5187;
    wire [7:0] _5234;
    wire [7:0] _5236;
    wire [7:0] _190;
    reg [7:0] _1917;
    wire _1918;
    wire _1920;
    wire _1922;
    wire _1924;
    wire _1926;
    wire _1928;
    wire _1930;
    wire _1932;
    wire _5177;
    wire _5176;
    wire _5178;
    wire _5173;
    wire _5172;
    wire _5174;
    wire _5179;
    wire _5180;
    wire _5181;
    wire _5238;
    wire _191;
    reg _1914;
    wire _1933;
    wire _1910;
    wire _1908;
    wire _1906;
    wire _1904;
    wire _1902;
    wire _1900;
    wire _1898;
    wire _1897;
    wire _1899;
    wire _1901;
    wire _1903;
    wire _1905;
    wire _1907;
    wire _1909;
    wire _1911;
    wire _193;
    wire f_flag6;
    wire [5:0] _5293;
    wire [5:0] _5276;
    wire [5:0] _5274;
    wire [5:0] _5277;
    wire [5:0] _5270;
    wire [5:0] _5271;
    wire _5266;
    wire _5260;
    wire _5261;
    wire _5249;
    wire _5248;
    wire _5250;
    wire _5243;
    wire _5244;
    wire _5251;
    wire _5240;
    wire _5239;
    wire _5241;
    wire _5242;
    wire _5253;
    wire _194;
    reg _5247;
    wire _5262;
    wire _5259;
    wire _5263;
    wire _5256;
    wire _5257;
    wire _4985;
    wire _4983;
    wire _4984;
    wire _4986;
    reg _4989;
    wire _5254;
    wire _5255;
    wire _5258;
    wire _5264;
    wire _195;
    wire _5267;
    wire _5265;
    wire _5268;
    wire [5:0] _5279;
    reg [5:0] _5282;
    wire [5:0] f_rx_rc;
    wire _4020;
    wire _4037;
    wire _198;
    wire _4038;
    wire _4023;
    wire _4021;
    wire _5289;
    wire _5285;
    wire _5283;
    wire _5284;
    wire _5286;
    wire _5290;
    wire f_rx_push;
    wire _4022;
    wire _4024;
    wire _5272;
    wire [5:0] _5278;
    wire [5:0] _5291;
    reg [5:0] _5294;
    wire [5:0] f_rx_used;
    wire _1304;
    wire _1894;
    wire [6:0] _5314;
    wire [7:0] _5315;
    wire [3:0] _5310;
    wire [3:0] _5309;
    wire [7:0] _5311;
    wire [5:0] _5307;
    wire [7:0] _5308;
    wire [6:0] _5304;
    wire [7:0] _5305;
    wire [1:0] _4281;
    wire _4279;
    wire [1:0] _4282;
    reg [7:0] _5313;
    wire [7:0] _5316;
    wire _5302;
    wire _5301;
    wire _5300;
    wire _5299;
    wire _5298;
    wire _5297;
    wire _5296;
    wire _5295;
    wire [7:0] _5303;
    wire [7:0] _4802;
    reg [7:0] _5317;
    wire [7:0] _5318;
    wire [7:0] _201;
    reg [7:0] f_tx_sr;
    wire _1890;
    wire [7:0] _203;
    wire [7:0] _5329;
    wire [7:0] _205;
    wire _207;
    wire [7:0] _5330;
    wire [7:0] _5327;
    wire [1:0] _5324;
    wire [1:0] _5322;
    wire [1:0] _5321;
    wire [1:0] _5320;
    wire [1:0] _5319;
    reg [1:0] _5323;
    wire [1:0] _5325;
    reg [7:0] _5331;
    wire [7:0] _5332;
    wire [7:0] _208;
    reg [7:0] _601;
    wire _1886;
    wire f_tx_head_mark;
    wire _5339;
    wire _5341;
    wire _5336;
    wire _5334;
    wire _5337;
    wire _5338;
    wire _5342;
    wire _209;
    reg f_tx_last;
    wire _2164;
    wire _2163;
    wire _2165;
    wire _2166;
    wire _2167;
    wire [3:0] _2161;
    reg _2168;
    wire _2169;
    wire [15:0] _2156;
    wire _2158;
    wire [15:0] _2146;
    wire [15:0] _2145;
    wire _2143;
    wire _2144;
    wire [15:0] _2147;
    wire [16:0] _2148;
    wire [16:0] _2149;
    reg [16:0] _2152;
    wire _2153;
    wire _2154;
    wire [15:0] _2138;
    wire _2140;
    wire [16:0] _2131;
    wire [15:0] _2083;
    wire [15:0] _2082;
    wire _2080;
    wire _2081;
    wire [15:0] _2084;
    wire [16:0] _2085;
    wire [16:0] _2132;
    reg [16:0] _2135;
    wire [16:0] _2078;
    wire _2136;
    wire _2137;
    wire _2141;
    wire _2155;
    wire [15:0] _5372;
    wire _5365;
    wire [15:0] _5366;
    wire [15:0] _5362;
    wire _5358;
    wire _5359;
    wire _5360;
    wire [15:0] _5363;
    wire _5355;
    wire _5356;
    wire [15:0] _5367;
    wire _5350;
    wire _5351;
    wire [15:0] _5373;
    wire [15:0] _5375;
    wire [15:0] _210;
    reg [15:0] _1526;
    wire _2438;
    wire [2:0] _2440;
    wire _2435;
    wire [2:0] _2437;
    wire _2441;
    wire [2:0] _2442;
    wire _2430;
    wire [2:0] _2432;
    wire _2427;
    wire [2:0] _2429;
    wire _2433;
    wire [2:0] _2434;
    wire _2443;
    wire [2:0] _2444;
    wire _2420;
    wire [2:0] _2422;
    wire _2417;
    wire [2:0] _2419;
    wire _2423;
    wire [2:0] _2424;
    wire _2412;
    wire [2:0] _2414;
    wire [7:0] _2407;
    wire [7:0] _2406;
    wire _2404;
    wire _2405;
    wire [7:0] _2408;
    wire _2409;
    wire [2:0] _2411;
    wire _2415;
    wire [2:0] _2416;
    wire _2425;
    wire [2:0] _2426;
    wire _2445;
    wire [2:0] _2446;
    reg [2:0] f_adjage3;
    wire _2280;
    wire [2:0] _2282;
    wire _2277;
    wire [2:0] _2279;
    wire _2283;
    wire [2:0] _2284;
    wire _2272;
    wire [2:0] _2274;
    wire _2269;
    wire [2:0] _2271;
    wire _2275;
    wire [2:0] _2276;
    wire _2285;
    wire [2:0] _2286;
    wire _2262;
    wire [2:0] _2264;
    wire _2259;
    wire [2:0] _2261;
    wire _2265;
    wire [2:0] _2266;
    wire _2254;
    wire [2:0] _2256;
    wire [7:0] _2249;
    wire _5378;
    wire [127:0] _5379;
    wire _5376;
    wire [127:0] _5380;
    wire [127:0] _211;
    reg [127:0] _1482;
    wire [7:0] _2248;
    wire _2246;
    wire _2247;
    wire [7:0] _2250;
    wire _2251;
    wire [2:0] _2253;
    wire _2257;
    wire [2:0] _2258;
    wire _2267;
    wire [2:0] _2268;
    wire _2287;
    wire [2:0] _2288;
    reg [2:0] f_adjage2;
    wire _2122;
    wire [2:0] _2124;
    wire _2119;
    wire [2:0] _2121;
    wire _2125;
    wire [2:0] _2126;
    wire _2114;
    wire [2:0] _2116;
    wire _2111;
    wire [2:0] _2113;
    wire _2117;
    wire [2:0] _2118;
    wire _2127;
    wire [2:0] _2128;
    wire _2104;
    wire [2:0] _2106;
    wire _2101;
    wire [2:0] _2103;
    wire _2107;
    wire [2:0] _2108;
    wire _2096;
    wire [2:0] _2098;
    wire [7:0] _2091;
    wire _5383;
    wire [127:0] _5384;
    wire _5381;
    wire [127:0] _5385;
    wire [127:0] _212;
    reg [127:0] _1485;
    wire [7:0] _2090;
    wire _2088;
    wire _2089;
    wire [7:0] _2092;
    wire _2093;
    wire [2:0] _2095;
    wire _2099;
    wire [2:0] _2100;
    wire _2109;
    wire [2:0] _2110;
    wire _2129;
    wire [2:0] _2130;
    reg [2:0] f_adjage1;
    wire [2:0] _1835;
    wire [2:0] _1832;
    wire [2:0] _1829;
    wire _5387;
    wire [2:0] _5389;
    wire _5386;
    wire [2:0] _5390;
    wire [2:0] _213;
    reg [2:0] f_tage0;
    wire _1824;
    wire _1825;
    wire _1819;
    wire _1826;
    wire _1827;
    wire [2:0] _1830;
    wire _1816;
    wire _1817;
    wire _1815;
    wire _1818;
    wire [2:0] _1833;
    wire _1812;
    wire _1811;
    wire _1813;
    wire _1814;
    wire [2:0] _1836;
    wire _1808;
    wire _1809;
    wire [2:0] _1837;
    wire _1806;
    wire [2:0] _1838;
    wire [2:0] _1802;
    wire [2:0] _1799;
    wire [2:0] _1796;
    wire _5392;
    wire [2:0] _5394;
    wire _5391;
    wire [2:0] _5395;
    wire [2:0] _214;
    reg [2:0] f_tage1;
    wire _1791;
    wire _1792;
    wire _1786;
    wire _1793;
    wire _1794;
    wire [2:0] _1797;
    wire _1783;
    wire _1784;
    wire _1782;
    wire _1785;
    wire [2:0] _1800;
    wire _1779;
    wire _1778;
    wire _1780;
    wire _1781;
    wire [2:0] _1803;
    wire _1775;
    wire _1776;
    wire [2:0] _1804;
    wire _1773;
    wire [2:0] _1805;
    wire _1839;
    wire [2:0] _1840;
    wire [2:0] _1767;
    wire [2:0] _1764;
    wire [2:0] _1761;
    wire _5397;
    wire [2:0] _5399;
    wire _5396;
    wire [2:0] _5400;
    wire [2:0] _215;
    reg [2:0] f_tage2;
    wire _1756;
    wire _1757;
    wire _1751;
    wire _1758;
    wire _1759;
    wire [2:0] _1762;
    wire _1748;
    wire _1749;
    wire _1747;
    wire _1750;
    wire [2:0] _1765;
    wire _1744;
    wire _1743;
    wire _1745;
    wire _1746;
    wire [2:0] _1768;
    wire _1740;
    wire _1741;
    wire [2:0] _1769;
    wire _1738;
    wire [2:0] _1770;
    wire [2:0] _1734;
    wire [2:0] _1731;
    wire [2:0] _1728;
    wire _5402;
    wire [2:0] _5404;
    wire _5401;
    wire [2:0] _5405;
    wire [2:0] _216;
    reg [2:0] f_tage3;
    wire _1723;
    wire _1724;
    wire _1718;
    wire _1725;
    wire _1726;
    wire [2:0] _1729;
    wire _1715;
    wire _1716;
    wire _1714;
    wire _1717;
    wire [2:0] _1732;
    wire _1711;
    wire _1710;
    wire _1712;
    wire _1713;
    wire [2:0] _1735;
    wire _1707;
    wire _1708;
    wire [2:0] _1736;
    wire _1705;
    wire [2:0] _1737;
    wire _1771;
    wire [2:0] _1772;
    wire _1841;
    wire [2:0] _1842;
    wire [2:0] _1697;
    wire [2:0] _1694;
    wire [2:0] _1691;
    wire _5407;
    wire [2:0] _5409;
    wire _5406;
    wire [2:0] _5410;
    wire [2:0] _217;
    reg [2:0] f_tage4;
    wire _1686;
    wire _1687;
    wire _1681;
    wire _1688;
    wire _1689;
    wire [2:0] _1692;
    wire _1678;
    wire _1679;
    wire _1677;
    wire _1680;
    wire [2:0] _1695;
    wire _1674;
    wire _1673;
    wire _1675;
    wire _1676;
    wire [2:0] _1698;
    wire _1670;
    wire _1671;
    wire [2:0] _1699;
    wire _1668;
    wire [2:0] _1700;
    wire [2:0] _1664;
    wire [2:0] _1661;
    wire [2:0] _1658;
    wire _5412;
    wire [2:0] _5414;
    wire _5411;
    wire [2:0] _5415;
    wire [2:0] _218;
    reg [2:0] f_tage5;
    wire _1653;
    wire _1654;
    wire _1648;
    wire _1655;
    wire _1656;
    wire [2:0] _1659;
    wire _1645;
    wire _1646;
    wire _1644;
    wire _1647;
    wire [2:0] _1662;
    wire _1641;
    wire _1640;
    wire _1642;
    wire _1643;
    wire [2:0] _1665;
    wire _1637;
    wire _1638;
    wire [2:0] _1666;
    wire _1635;
    wire [2:0] _1667;
    wire _1701;
    wire [2:0] _1702;
    wire [2:0] _1629;
    wire [2:0] _1626;
    wire [2:0] _1623;
    wire _5417;
    wire [2:0] _5419;
    wire _5416;
    wire [2:0] _5420;
    wire [2:0] _219;
    reg [2:0] f_tage6;
    wire _1618;
    wire _1619;
    wire _1613;
    wire _1620;
    wire _1621;
    wire [2:0] _1624;
    wire _1610;
    wire _1611;
    wire _1609;
    wire _1612;
    wire [2:0] _1627;
    wire _1606;
    wire _1605;
    wire _1607;
    wire _1608;
    wire [2:0] _1630;
    wire _1602;
    wire _1603;
    wire [2:0] _1631;
    wire _1600;
    wire [2:0] _1632;
    wire [2:0] _1596;
    wire [2:0] _1593;
    wire [2:0] _1590;
    wire _5422;
    wire [2:0] _5424;
    wire _5421;
    wire [2:0] _5425;
    wire [2:0] _220;
    reg [2:0] f_tage7;
    wire _1573;
    wire _1574;
    wire _1568;
    wire _1575;
    wire _1588;
    wire [2:0] _1591;
    wire _1565;
    wire _1566;
    wire _1564;
    wire _1567;
    wire [2:0] _1594;
    wire _1561;
    wire _1560;
    wire _1562;
    wire _1563;
    wire [2:0] _1597;
    wire _1547;
    wire _1548;
    wire [2:0] _1598;
    wire [7:0] _1543;
    wire _6839;
    wire _6840;
    wire [7:0] _6838;
    reg [7:0] _6841[0:255];
    wire [7:0] _6842;
    reg [7:0] _6845;
    wire _6831;
    wire _6832;
    wire [7:0] _6830;
    reg [7:0] _6833[0:255];
    wire [7:0] _6834;
    reg [7:0] _6837;
    wire _6823;
    wire _6824;
    wire [7:0] _6822;
    reg [7:0] _6825[0:255];
    wire [7:0] _6826;
    reg [7:0] _6829;
    wire _6815;
    wire _6816;
    wire [7:0] _6814;
    reg [7:0] _6817[0:255];
    wire [7:0] _6818;
    reg [7:0] _6821;
    wire _6807;
    wire _6808;
    wire [7:0] _6806;
    reg [7:0] _6809[0:255];
    wire [7:0] _6810;
    reg [7:0] _6813;
    wire _6799;
    wire _6800;
    wire [7:0] _6798;
    reg [7:0] _6801[0:255];
    wire [7:0] _6802;
    reg [7:0] _6805;
    wire _6791;
    wire _6792;
    wire [7:0] _6790;
    reg [7:0] _6793[0:255];
    wire [7:0] _6794;
    reg [7:0] _6797;
    wire _6783;
    wire _6784;
    wire [7:0] _6782;
    reg [7:0] _6785[0:255];
    wire [7:0] _6786;
    reg [7:0] _6789;
    wire _6775;
    wire _6776;
    wire [7:0] _6774;
    reg [7:0] _6777[0:255];
    wire [7:0] _6778;
    reg [7:0] _6781;
    wire _6767;
    wire _6768;
    wire [7:0] _6766;
    reg [7:0] _6769[0:255];
    wire [7:0] _6770;
    reg [7:0] _6773;
    wire _6759;
    wire _6760;
    wire [7:0] _6758;
    reg [7:0] _6761[0:255];
    wire [7:0] _6762;
    reg [7:0] _6765;
    wire _6751;
    wire _6752;
    wire [7:0] _6750;
    reg [7:0] _6753[0:255];
    wire [7:0] _6754;
    reg [7:0] _6757;
    wire _6743;
    wire _6744;
    wire [7:0] _6742;
    reg [7:0] _6745[0:255];
    wire [7:0] _6746;
    reg [7:0] _6749;
    wire _6735;
    wire _6736;
    wire [7:0] _6734;
    reg [7:0] _6737[0:255];
    wire [7:0] _6738;
    reg [7:0] _6741;
    wire _6727;
    wire _6728;
    wire [7:0] _6726;
    reg [7:0] _6729[0:255];
    wire [7:0] _6730;
    reg [7:0] _6733;
    wire _6722;
    wire _6720;
    wire _6721;
    wire _6723;
    wire _6719;
    wire _6724;
    wire _6711;
    wire _6710;
    wire _6709;
    wire _6708;
    wire _6707;
    wire _6706;
    wire _6705;
    wire _6703;
    wire _6704;
    wire _6701;
    wire _6702;
    wire _6699;
    wire _6700;
    wire _6697;
    wire _6698;
    wire _6694;
    wire _6695;
    wire _6696;
    wire _6691;
    wire _6692;
    wire _6693;
    wire _6687;
    wire _6688;
    wire _6689;
    wire _6690;
    wire _6683;
    wire _6684;
    wire _6685;
    wire _6686;
    wire _6679;
    wire _6678;
    wire _6680;
    wire _6677;
    wire _6681;
    wire [3:0] _6674;
    wire [3:0] _6673;
    wire [3:0] _6675;
    wire _6676;
    wire _6682;
    wire [15:0] _6712;
    wire _6713;
    wire _6670;
    wire _6668;
    wire _6667;
    wire _6669;
    wire _6671;
    wire _6672;
    wire _6714;
    wire [7:0] _222;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5432;
    wire [7:0] _224;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5439;
    wire [7:0] _226;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _228;
    wire [7:0] _5447;
    wire [7:0] _229;
    reg [7:0] _5446;
    wire [7:0] _6659;
    wire [7:0] _6660;
    wire [7:0] _6661;
    wire [15:0] _6662;
    wire [31:0] _6663;
    wire [63:0] _6664;
    wire [127:0] _6665;
    wire [7:0] _6666;
    reg [7:0] _6715[0:255];
    wire [1:0] _6656;
    wire [5:0] _231;
    wire [5:0] _5460;
    wire [5:0] _5459;
    wire [5:0] _5458;
    wire [5:0] _5457;
    reg [5:0] _5461;
    wire _5462;
    wire _5463;
    wire [5:0] _5464;
    wire [5:0] _233;
    wire [5:0] _5451;
    wire [5:0] _234;
    reg [5:0] _5450;
    wire [1:0] f_policy;
    wire _5454;
    wire [5:0] _5455;
    wire [5:0] _5456;
    wire [5:0] _5465;
    wire _5452;
    wire [5:0] _5466;
    wire [5:0] _5467;
    wire [5:0] _235;
    reg [5:0] _2618;
    wire [7:0] _6657;
    wire [12:0] _5470;
    wire [12:0] _5471;
    wire [12:0] _5469;
    wire [12:0] _5472;
    wire [12:0] _236;
    reg [12:0] f_sw_cnt;
    wire [7:0] _6654;
    wire [11:0] _238;
    wire [7:0] _6652;
    wire [11:0] _5691;
    wire [11:0] _5476;
    wire [11:0] _5477;
    wire [11:0] _239;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5692;
    wire [11:0] _5688;
    wire [11:0] _5481;
    wire [11:0] _5482;
    wire [11:0] _240;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5689;
    wire _5442;
    wire [11:0] _242;
    wire [12:0] _3130;
    wire _3133;
    wire _3134;
    wire _244;
    wire _5486;
    wire _245;
    reg _5485;
    wire _5497;
    wire _5498;
    wire _246;
    reg _611;
    wire _5490;
    wire _5491;
    wire _5487;
    wire _5488;
    wire _5489;
    wire _5492;
    wire f_pkt_gh;
    wire _5501;
    wire _5503;
    wire _5505;
    wire _247;
    reg f_pkt_host_v;
    wire _5506;
    wire _248;
    wire _3135;
    wire _3136;
    wire _5440;
    wire _250;
    wire _5441;
    wire _5443;
    wire [11:0] _5510;
    wire [11:0] _251;
    reg [11:0] _5509;
    wire [11:0] _5690;
    wire _3217;
    wire _3212;
    wire _6634;
    wire _6635;
    wire _6636;
    wire [1:0] _6639;
    wire _6627;
    wire _6628;
    wire _6629;
    wire _6630;
    wire [1:0] _6632;
    wire [2:0] _6613;
    wire [2:0] _6610;
    wire _6606;
    wire _6604;
    wire _6605;
    wire _6607;
    wire [2:0] _6611;
    wire _6602;
    wire [2:0] _6614;
    wire _6615;
    wire [2:0] _6596;
    wire _6592;
    wire _6590;
    wire _6591;
    wire _6593;
    wire [2:0] _6597;
    wire _6588;
    wire [2:0] _6599;
    wire _6600;
    wire _6616;
    wire _6617;
    wire _6618;
    wire _6584;
    wire _6582;
    wire _6585;
    wire [15:0] _6577;
    wire _6578;
    wire _6575;
    wire _6579;
    wire _6573;
    wire _6571;
    wire _6572;
    wire _6574;
    wire _6580;
    wire _6586;
    wire _6619;
    wire [1:0] _6621;
    wire [1:0] _6623;
    wire [1:0] _6567;
    wire _6561;
    wire [1:0] _6563;
    wire [1:0] _6565;
    wire [1:0] _6568;
    wire [1:0] _6570;
    wire _813;
    wire _810;
    wire [13:0] _801;
    wire [15:0] _802;
    wire [14:0] _798;
    wire [15:0] _799;
    wire [15:0] _803;
    wire [14:0] _795;
    wire [15:0] _796;
    wire _793;
    wire [15:0] _804;
    reg [15:0] _807;
    wire _808;
    wire _792;
    wire _809;
    wire _811;
    wire _814;
    wire _6553;
    wire _6551;
    wire _6549;
    wire _6550;
    wire _6552;
    wire _6554;
    wire _6547;
    wire _6548;
    wire _6555;
    wire _6556;
    wire _905;
    wire _906;
    wire [2:0] _253;
    wire [2:0] _6538;
    wire [2:0] _6539;
    wire [2:0] _6534;
    wire _6530;
    wire _6528;
    wire _6529;
    wire _6531;
    wire [2:0] _6535;
    wire _6526;
    wire [2:0] _6540;
    wire [2:0] _6541;
    wire [2:0] _6520;
    wire [2:0] _6521;
    wire [2:0] _6516;
    wire _6512;
    wire _6510;
    wire _6511;
    wire _6513;
    wire [2:0] _6517;
    wire _6508;
    wire [2:0] _6522;
    wire [2:0] _6523;
    wire _1261;
    wire _6505;
    wire _6498;
    wire _254;
    wire _3038;
    wire [5:0] _6301;
    wire [5:0] _6299;
    wire [5:0] _6302;
    wire _1306;
    wire _4604;
    wire _4601;
    wire _256;
    wire _4602;
    wire _6295;
    wire _1428;
    wire _1429;
    wire _1422;
    wire [2:0] _1416;
    wire _1411;
    wire g_tx_bit;
    wire _1412;
    wire _1413;
    wire _1414;
    wire [2:0] _1417;
    wire _1419;
    wire _1420;
    wire _1382;
    wire _1381;
    wire _1383;
    wire _1421;
    wire _1423;
    reg _1426;
    wire _1373;
    wire _1374;
    wire _1371;
    wire [5:0] _1362;
    wire _1363;
    wire _1364;
    wire [9:0] _1358;
    wire _1360;
    wire _1361;
    wire _1365;
    wire _1342;
    wire _6283;
    wire _6284;
    wire _6285;
    wire [1:0] _6288;
    wire _6276;
    wire _6277;
    wire _6278;
    wire _6279;
    wire [1:0] _6281;
    wire [2:0] _6262;
    wire [2:0] _6259;
    wire _6255;
    wire _6253;
    wire _6254;
    wire _6256;
    wire [2:0] _6260;
    wire _6251;
    wire [2:0] _6263;
    wire _6264;
    wire [2:0] _6245;
    wire _6241;
    wire _6239;
    wire _6240;
    wire _6242;
    wire [2:0] _6246;
    wire _6237;
    wire [2:0] _6248;
    wire _6249;
    wire _6265;
    wire _6266;
    wire _6267;
    wire _6233;
    wire _6231;
    wire _6234;
    wire [15:0] _6226;
    wire _6227;
    wire _6224;
    wire _6228;
    wire _6222;
    wire _6220;
    wire _6221;
    wire _6223;
    wire _6229;
    wire _6235;
    wire _6268;
    wire [1:0] _6270;
    wire [1:0] _6272;
    wire [1:0] _6216;
    wire _6210;
    wire [1:0] _6212;
    wire [1:0] _6214;
    wire [1:0] _6217;
    wire _5541;
    wire _5542;
    wire _257;
    reg _5513;
    wire _5554;
    wire _5552;
    wire _5553;
    reg _5555;
    wire _5556;
    wire _5557;
    wire _5549;
    wire _5546;
    wire _5543;
    wire _5544;
    wire _5547;
    wire _5548;
    wire _5550;
    wire _5558;
    wire _5560;
    wire _5562;
    wire _5564;
    wire _5566;
    wire _258;
    reg f_lane1_out;
    wire _1136;
    wire _1137;
    wire _1089;
    wire _1086;
    wire [13:0] _1077;
    wire [15:0] _1078;
    wire [14:0] _1074;
    wire [15:0] _1075;
    wire [15:0] _1079;
    wire [14:0] _1071;
    wire [15:0] _1072;
    wire _1069;
    wire [15:0] _1080;
    reg [15:0] _1083;
    wire _1084;
    wire _1068;
    wire _1085;
    wire _1087;
    wire _1090;
    wire _6202;
    wire _6200;
    wire _6198;
    wire _6199;
    wire _6201;
    wire _6203;
    wire _6196;
    wire _6197;
    wire _6204;
    wire _6205;
    wire _1178;
    wire _1179;
    wire [2:0] _260;
    wire [2:0] _6187;
    wire [2:0] _6188;
    wire [2:0] _6183;
    wire _6179;
    wire _6177;
    wire _6178;
    wire _6180;
    wire [2:0] _6184;
    wire _6175;
    wire [2:0] _6189;
    wire [2:0] _6190;
    wire [2:0] _6169;
    wire [2:0] _6170;
    wire [2:0] _6165;
    wire _5569;
    wire _5567;
    wire _5568;
    wire _5570;
    wire _5572;
    wire _261;
    reg g_last;
    wire _1176;
    wire _1173;
    wire _1177;
    wire _5537;
    wire _5536;
    wire _5535;
    wire _5534;
    wire _5533;
    wire _5532;
    wire _5531;
    wire _5527;
    wire _5526;
    wire _5525;
    wire _5524;
    wire _5523;
    wire _5522;
    wire _5521;
    wire _5520;
    wire [7:0] _5528;
    wire [7:0] _5529;
    wire _5530;
    reg _5538;
    wire _263;
    wire [31:0] _265;
    wire [30:0] _5608;
    wire [31:0] _5610;
    wire _5601;
    wire _5602;
    wire [31:0] _5604;
    wire [30:0] _5598;
    wire [31:0] _5600;
    wire [31:0] _5605;
    wire [5:0] _5594;
    wire _5595;
    wire _5596;
    wire [9:0] _5589;
    wire _5591;
    wire _5592;
    wire _5588;
    wire _5593;
    wire _5597;
    wire [31:0] _5606;
    wire [31:0] _5607;
    wire [31:0] _5611;
    wire [31:0] _5612;
    wire [31:0] _5613;
    wire [31:0] _267;
    wire _5579;
    wire _5580;
    wire [31:0] _5582;
    wire [30:0] _5576;
    wire [31:0] _5578;
    wire [31:0] _5583;
    wire [30:0] _5573;
    wire [31:0] _5575;
    wire [31:0] _5584;
    wire [31:0] _5585;
    wire [31:0] _5586;
    wire [31:0] _5587;
    wire [31:0] _5614;
    wire [31:0] _5615;
    wire [31:0] _5617;
    wire [31:0] _268;
    reg [31:0] g_crc;
    wire _5049;
    wire _5050;
    wire _5539;
    wire _5540;
    wire _6161;
    wire _6159;
    wire _6160;
    wire _6162;
    wire [2:0] _6166;
    wire _6157;
    wire [2:0] _6171;
    wire [2:0] _6172;
    wire _1119;
    wire _1118;
    wire _1117;
    wire _1116;
    wire _1115;
    wire _1114;
    wire _1113;
    wire _4324;
    wire _4317;
    wire _5618;
    wire _4310;
    wire _4311;
    wire _4312;
    wire _5620;
    wire _269;
    reg g_ck_slot;
    wire _4315;
    wire _271;
    wire _4313;
    wire _4314;
    wire _4316;
    wire _4318;
    wire _4322;
    wire _4323;
    wire f_strobe1;
    wire _4346;
    wire _4339;
    wire _5880;
    wire _5651;
    wire _5652;
    wire _272;
    reg _5623;
    wire _5867;
    wire _5865;
    wire _5866;
    wire _5655;
    wire _5653;
    wire _5654;
    wire _5656;
    wire _5658;
    wire _273;
    reg g_last_0;
    wire _903;
    wire _900;
    wire _904;
    wire _5647;
    wire _5646;
    wire _5645;
    wire _5644;
    wire _5643;
    wire _5642;
    wire _5641;
    wire _5637;
    wire _5636;
    wire _5635;
    wire _5634;
    wire _5633;
    wire _5632;
    wire _5631;
    wire _5667;
    wire _5669;
    wire _5671;
    wire _274;
    reg _3216;
    wire [7:0] _5675;
    wire [7:0] _275;
    reg [7:0] _5674;
    wire [7:0] _276;
    wire _4796;
    wire _4797;
    wire [8:0] _4794;
    reg [8:0] _4798;
    wire _4790;
    wire _4791;
    reg [8:0] _4792;
    wire _4784;
    wire _4785;
    reg [8:0] _4786;
    wire _4778;
    wire _4779;
    reg [8:0] _4780;
    wire _4772;
    wire _4773;
    reg [8:0] _4774;
    wire _4766;
    wire _4767;
    reg [8:0] _4768;
    wire _4760;
    wire _4761;
    reg [8:0] _4762;
    wire _4754;
    wire _4755;
    reg [8:0] _4756;
    wire _4748;
    wire _4749;
    reg [8:0] _4750;
    wire _4742;
    wire _4743;
    reg [8:0] _4744;
    wire _4736;
    wire _4737;
    reg [8:0] _4738;
    wire _4730;
    wire _4731;
    reg [8:0] _4732;
    wire _4724;
    wire _4725;
    reg [8:0] _4726;
    wire _4718;
    wire _4719;
    reg [8:0] _4720;
    wire _4712;
    wire _4713;
    reg [8:0] _4714;
    wire _4706;
    wire _4707;
    reg [8:0] _4708;
    wire _4700;
    wire _4701;
    reg [8:0] _4702;
    wire _4694;
    wire _4695;
    reg [8:0] _4696;
    wire _4688;
    wire _4689;
    reg [8:0] _4690;
    wire _4682;
    wire _4683;
    reg [8:0] _4684;
    wire _4676;
    wire _4677;
    reg [8:0] _4678;
    wire _4670;
    wire _4671;
    reg [8:0] _4672;
    wire _4664;
    wire _4665;
    reg [8:0] _4666;
    wire _4658;
    wire _4659;
    reg [8:0] _4660;
    wire _4652;
    wire _4653;
    reg [8:0] _4654;
    wire _4646;
    wire _4647;
    reg [8:0] _4648;
    wire _4640;
    wire _4641;
    reg [8:0] _4642;
    wire _4634;
    wire _4635;
    reg [8:0] _4636;
    wire _4628;
    wire _4629;
    reg [8:0] _4630;
    wire _4622;
    wire _4623;
    reg [8:0] _4624;
    wire _4616;
    wire _4617;
    reg [8:0] _4618;
    wire [4:0] _5677;
    wire [4:0] _5678;
    wire [4:0] _277;
    reg [4:0] _4608;
    wire _4610;
    wire _4611;
    wire _5685;
    wire [7:0] _5686;
    wire [7:0] _5684;
    wire [7:0] _5687;
    wire [7:0] _278;
    reg [7:0] _5683;
    wire [6:0] _5705;
    wire [7:0] _5706;
    wire [6:0] _5703;
    wire [7:0] _5704;
    wire _280;
    wire [7:0] _5707;
    wire [7:0] _5708;
    wire [7:0] _5709;
    wire [7:0] _5710;
    wire [7:0] _5711;
    wire [7:0] _633;
    wire [7:0] _632;
    wire [7:0] _631;
    wire [7:0] _630;
    wire [7:0] _629;
    wire [7:0] _628;
    wire [7:0] _627;
    wire [7:0] _626;
    wire [7:0] _625;
    wire [7:0] _624;
    wire [7:0] _623;
    wire [7:0] _622;
    wire [7:0] _621;
    wire [7:0] _620;
    wire [7:0] _619;
    wire [7:0] _618;
    wire [3:0] _5694;
    wire [3:0] _281;
    reg [3:0] _617;
    reg [7:0] _634;
    wire [7:0] _5698;
    wire [7:0] _282;
    reg [7:0] _5697;
    wire [7:0] _283;
    wire _5514;
    wire _5515;
    wire [7:0] _5516;
    wire [7:0] _5518;
    wire [7:0] _5519;
    wire [7:0] _5699;
    wire [7:0] _5700;
    wire [7:0] _5701;
    wire [7:0] _5702;
    wire [7:0] _5712;
    wire [7:0] _284;
    reg [7:0] g_byte;
    wire [7:0] _5787;
    wire [7:0] _5720;
    wire [7:0] _5718;
    wire [7:0] _5721;
    wire [7:0] _5722;
    wire [7:0] _285;
    reg [7:0] _5717;
    wire _4584;
    wire [7:0] _4586;
    wire _4582;
    wire [7:0] _4583;
    wire [7:0] _4587;
    wire [1:0] _4577;
    wire [7:0] _4579;
    wire [1:0] _4575;
    wire [7:0] _4576;
    wire [7:0] _4580;
    wire [2:0] _4570;
    wire [7:0] _4572;
    wire [2:0] _4568;
    wire [7:0] _4569;
    wire [7:0] _4573;
    wire [3:0] _4563;
    wire [7:0] _4565;
    wire [3:0] _4561;
    wire [7:0] _4562;
    wire [7:0] _4566;
    wire [4:0] _4556;
    wire [7:0] _4558;
    wire [4:0] _4554;
    wire [7:0] _4555;
    wire [7:0] _4559;
    wire [5:0] _4549;
    wire [7:0] _4551;
    wire [5:0] _4547;
    wire [7:0] _4548;
    wire [7:0] _4552;
    wire [6:0] _4542;
    wire [7:0] _4544;
    wire [6:0] _4540;
    wire [7:0] _4541;
    wire [7:0] _4545;
    wire _5726;
    wire _5728;
    wire _5724;
    wire _5730;
    wire _5731;
    wire _286;
    reg f_rx_msb;
    wire [7:0] _4538;
    wire [2:0] _4533;
    wire [2:0] _4534;
    reg [7:0] _4588;
    wire [3:0] _5749;
    wire [3:0] _5748;
    wire [7:0] _5750;
    wire [1:0] _5746;
    wire [5:0] _5745;
    wire [7:0] _5747;
    wire _5743;
    wire [6:0] _5742;
    wire [7:0] _5744;
    reg [7:0] _5751;
    wire [3:0] _5739;
    wire [3:0] _5738;
    wire [7:0] _5740;
    wire [5:0] _5736;
    wire [1:0] _5735;
    wire [7:0] _5737;
    wire [6:0] _5733;
    reg [7:0] _5232;
    wire [3:0] _5215;
    wire [7:0] _5216;
    wire [5:0] _5211;
    wire [7:0] _5212;
    wire [6:0] _5207;
    wire [7:0] _5208;
    wire _288;
    wire [1:0] _5202;
    wire [3:0] _5203;
    wire [7:0] _5204;
    wire [7:0] _5205;
    wire _5201;
    wire [7:0] _5209;
    wire _5200;
    wire [7:0] _5213;
    wire _5199;
    wire [7:0] _5217;
    wire [7:0] _5233;
    wire _5732;
    wire [7:0] _5734;
    reg [7:0] _5741;
    reg [7:0] _5752;
    wire [7:0] _5753;
    wire [7:0] _289;
    reg [7:0] f_rx_sr;
    wire [7:0] _4589;
    reg [7:0] f_eng_d;
    wire _5719;
    wire _5782;
    wire _5713;
    wire _5714;
    wire _5780;
    wire [3:0] _5770;
    wire [3:0] _5769;
    wire [1:0] _5225;
    wire [4:0] _291;
    wire [2:0] _5222;
    wire [2:0] _5198;
    wire _5223;
    wire [1:0] _5226;
    wire [4:0] _5196;
    wire [4:0] _5195;
    wire [4:0] _5194;
    wire [4:0] _5193;
    wire [4:0] _5192;
    wire [4:0] _5191;
    wire [4:0] _5190;
    wire [39:0] _293;
    wire [4:0] _5189;
    reg [4:0] _5197;
    wire [1:0] _5218;
    wire _5220;
    wire _5221;
    wire [1:0] _5227;
    reg [4:0] _5766;
    wire [4:0] _5761;
    wire [4:0] _5767;
    wire _5768;
    wire [3:0] _5771;
    wire _5757;
    wire [3:0] _5759;
    wire _5755;
    wire [3:0] _5772;
    wire _5754;
    wire [3:0] _5773;
    wire [3:0] _5774;
    wire [3:0] _294;
    reg [3:0] f_rx_n;
    wire _2564;
    wire _2565;
    wire [2:0] _2555;
    wire [2:0] _2554;
    wire [2:0] _2553;
    wire [2:0] _2552;
    reg [2:0] f_w_rx_pin;
    wire _2557;
    wire _2551;
    wire f_partial;
    wire _2559;
    wire _2566;
    wire [1:0] _2544;
    wire [1:0] _2543;
    wire [1:0] _2542;
    wire [1:0] _2541;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2549;
    wire _2550;
    wire _2567;
    reg f_eng_push;
    wire _2576;
    wire _2573;
    wire _2574;
    wire _2572;
    wire _2575;
    wire _2577;
    wire _5783;
    wire _296;
    reg _5777;
    wire _297;
    wire _5778;
    wire _298;
    wire _5785;
    wire _299;
    reg f_eng_wait;
    wire [7:0] _5786;
    wire [7:0] _5788;
    wire [7:0] _5789;
    wire [7:0] _300;
    wire [7:0] _301;
    wire [8:0] _4597;
    wire [7:0] _303;
    wire _305;
    wire [8:0] _4596;
    wire [8:0] _4598;
    reg [8:0] _4612;
    wire [4:0] _5795;
    wire _5792;
    wire _3072;
    wire _3073;
    wire _3074;
    wire _3075;
    wire _3065;
    wire _3066;
    wire _3067;
    wire _3068;
    wire _3076;
    wire _3026;
    wire [1:0] _3021;
    wire [1:0] _3019;
    wire [1:0] _3018;
    wire [1:0] _3017;
    wire [1:0] _3016;
    reg [1:0] _3020;
    wire [1:0] f_a_tx_op;
    wire _3024;
    wire _3027;
    wire _5790;
    wire _5791;
    wire _306;
    wire _5793;
    wire [4:0] _5796;
    wire [4:0] _307;
    reg [4:0] _4595;
    reg [8:0] _4799;
    wire [7:0] _4800;
    wire _5624;
    wire _5625;
    wire [7:0] _5626;
    wire [7:0] _5628;
    wire [6:0] _5803;
    wire [7:0] _5804;
    wire [6:0] _5801;
    wire [7:0] _5802;
    wire [7:0] _5805;
    wire [7:0] _5806;
    wire [7:0] _5807;
    wire [7:0] _5808;
    wire [7:0] _5809;
    wire [7:0] _5797;
    wire [7:0] _5798;
    wire [7:0] _5799;
    wire [7:0] _5800;
    wire [7:0] _5810;
    wire [7:0] _308;
    reg [7:0] g_byte_0;
    wire [7:0] _5629;
    wire _5630;
    wire [7:0] _5638;
    wire _310;
    wire [7:0] _5639;
    wire _5640;
    reg _5648;
    wire _312;
    wire [31:0] _314;
    wire [30:0] _5846;
    wire [31:0] _5848;
    wire _5839;
    wire _5840;
    wire [31:0] _5842;
    wire [30:0] _5836;
    wire [31:0] _5838;
    wire [31:0] _5843;
    wire [5:0] _5832;
    wire _5833;
    wire _5834;
    wire [9:0] _5827;
    wire _5829;
    wire _5830;
    wire _5826;
    wire _5831;
    wire _5835;
    wire [31:0] _5844;
    wire [31:0] _5845;
    wire [31:0] _5849;
    wire [31:0] _5850;
    wire [31:0] _5851;
    wire [31:0] _316;
    wire _5817;
    wire _5818;
    wire [31:0] _5820;
    wire [30:0] _5814;
    wire [31:0] _5816;
    wire [31:0] _5821;
    wire [30:0] _5811;
    wire [31:0] _5813;
    wire [31:0] _5822;
    wire [31:0] _5823;
    wire [31:0] _5824;
    wire [31:0] _5825;
    wire [31:0] _5852;
    wire [31:0] _5853;
    wire [31:0] _5855;
    wire [31:0] _317;
    reg [31:0] g_crc_0;
    wire _5131;
    wire _5132;
    wire _5649;
    wire _5650;
    reg _5868;
    wire _5869;
    wire _5870;
    wire _846;
    wire _845;
    wire _844;
    wire _843;
    wire _842;
    wire _841;
    wire _840;
    wire _839;
    wire [2:0] _319;
    reg f_samp0;
    wire _833;
    wire _834;
    reg _830;
    wire _831;
    wire _823;
    wire _822;
    wire _821;
    wire _820;
    wire _819;
    wire _818;
    wire _817;
    wire _816;
    wire [2:0] _321;
    reg _824;
    reg _827;
    wire _832;
    wire _323;
    wire _835;
    wire _848;
    wire _1268;
    wire _1265;
    wire _1264;
    wire _1266;
    wire _1269;
    wire _1270;
    wire _1263;
    wire _1271;
    wire _1272;
    wire _5862;
    wire _5859;
    wire _5856;
    wire _5857;
    wire _5860;
    wire _5861;
    wire _5863;
    wire _5871;
    wire _5873;
    wire _5875;
    wire _5877;
    wire _5879;
    wire _324;
    reg f_lane0_out;
    wire _863;
    wire _864;
    wire _857;
    wire _858;
    wire _854;
    wire _326;
    wire _851;
    wire _852;
    wire _853;
    wire _855;
    wire _859;
    wire _860;
    wire _865;
    wire _4332;
    wire _4333;
    wire _4334;
    wire _5882;
    wire _327;
    reg g_ck_slot_0;
    wire _4337;
    wire _329;
    wire _4335;
    wire _4336;
    wire _4338;
    wire _4340;
    wire _4344;
    wire _4345;
    wire f_strobe0;
    wire _5883;
    wire _330;
    wire [6:0] _5897;
    wire [7:0] _5898;
    wire _5892;
    wire _5893;
    wire _5894;
    wire _5888;
    wire _5889;
    wire _5890;
    wire _5895;
    wire _5885;
    wire _5886;
    wire _5896;
    wire _331;
    wire [7:0] _5900;
    wire [7:0] _332;
    reg [7:0] f_strobes;
    wire _1112;
    wire [2:0] _334;
    reg f_samp1;
    wire _1109;
    wire _1110;
    reg _1106;
    wire _1107;
    wire _1099;
    wire _1098;
    wire _1097;
    wire _1096;
    wire _1095;
    wire _1094;
    wire _1093;
    wire _1092;
    wire [2:0] _336;
    reg _1100;
    reg _1103;
    wire _1108;
    wire _338;
    wire _1111;
    wire _1121;
    wire _1396;
    wire _1393;
    wire _1392;
    wire _1394;
    wire _1397;
    wire _1398;
    wire _1391;
    wire _1399;
    wire _1400;
    wire _1389;
    wire _6154;
    wire _3262;
    wire _3263;
    wire [12:0] _3257;
    wire [11:0] _340;
    wire [12:0] _3256;
    wire [12:0] f_pkt_addr1;
    wire _3259;
    wire _3260;
    wire [11:0] _342;
    wire [11:0] _5913;
    wire [11:0] _5914;
    wire [11:0] _5911;
    wire _5909;
    wire [11:0] _5912;
    wire _3266;
    wire _3267;
    wire f_pkt_wr1;
    wire _5902;
    wire _5904;
    wire _5906;
    wire _343;
    reg f_pkt_wv1;
    wire _3192;
    wire _3271;
    wire _3187;
    wire f_pkt_push1;
    wire _3272;
    wire f_pkt_acc1;
    wire [11:0] _5915;
    wire [11:0] _5917;
    wire [11:0] _344;
    reg [11:0] _604;
    wire _3255;
    wire _3261;
    wire _3264;
    wire _3253;
    wire _3248;
    wire _3088;
    wire _5925;
    wire _5927;
    wire _345;
    reg _3242;
    wire _3238;
    wire _3239;
    wire _3243;
    wire _3244;
    wire _3249;
    wire _3254;
    wire f_pkt_tx_req1;
    wire _3268;
    wire _5946;
    wire [6:0] _530;
    wire _5931;
    wire [6:0] _347;
    wire _5929;
    wire _5932;
    wire [6:0] _5934;
    wire [6:0] _5935;
    wire [6:0] _348;
    reg [6:0] _532;
    wire [12:0] _3132;
    wire _3226;
    wire _3227;
    wire [12:0] _3221;
    wire [11:0] _350;
    wire [12:0] _3220;
    wire [12:0] f_pkt_addr0;
    wire _3223;
    wire _3224;
    wire [11:0] _352;
    wire [11:0] _5941;
    wire [11:0] _5938;
    wire _5936;
    wire [11:0] _5939;
    wire [11:0] _5942;
    wire [11:0] _5944;
    wire [11:0] _353;
    reg [11:0] _607;
    wire _3219;
    wire _3225;
    wire _3228;
    wire f_pkt_wr0;
    wire _3278;
    wire _3282;
    wire _3276;
    wire f_pkt_push0;
    wire _3283;
    wire f_pkt_acc0;
    wire _5948;
    wire _355;
    wire f_spec_we;
    wire _5950;
    wire _356;
    reg f_pkt_wv0;
    wire _3230;
    wire _3234;
    wire _3235;
    wire _3236;
    wire _3237;
    wire f_pkt_g1;
    wire _5951;
    wire _5953;
    wire _5955;
    wire _357;
    reg _3252;
    wire _6147;
    wire _358;
    wire _3049;
    wire _3047;
    wire _3048;
    wire _3050;
    wire _3070;
    wire [2:0] _5963;
    wire [2:0] _5964;
    wire [2:0] _5965;
    wire [2:0] _5966;
    wire [2:0] _5967;
    wire [2:0] _5957;
    wire [2:0] _5958;
    wire [2:0] _5959;
    wire [2:0] _5960;
    wire [2:0] _5961;
    wire [2:0] _5968;
    wire [2:0] _5970;
    wire [2:0] _359;
    reg [2:0] g_bitpos;
    wire _3044;
    wire [7:0] _5986;
    wire [7:0] _5987;
    wire [7:0] _360;
    reg [7:0] g_lim;
    wire [15:0] _1354;
    wire [15:0] _362;
    wire [3:0] _5978;
    wire [3:0] _364;
    wire _5979;
    wire [3:0] _5980;
    wire [7:0] _5982;
    wire [5:0] _366;
    wire [7:0] _5976;
    wire [7:0] _5983;
    wire [15:0] _5984;
    wire _5985;
    wire _6008;
    wire [5:0] _368;
    wire [5:0] _5994;
    wire _5995;
    wire [9:0] _5990;
    wire _5992;
    wire _5988;
    wire _370;
    wire _5989;
    wire _5993;
    wire _5996;
    wire _5998;
    wire _5999;
    wire _6000;
    wire _6001;
    wire _6002;
    wire _6004;
    wire _6006;
    wire _371;
    reg g_len_cap;
    wire _6009;
    wire _6011;
    wire _372;
    reg g_len_known;
    wire [15:0] _1355;
    wire [15:0] _6136;
    wire [15:0] _6137;
    wire [15:0] _6138;
    wire [15:0] _6139;
    wire [15:0] _6130;
    wire [15:0] _6131;
    wire [15:0] _6132;
    wire [5:0] _374;
    wire [5:0] _6121;
    wire _5043;
    wire _376;
    wire _6110;
    wire [15:0] _378;
    wire [15:0] _380;
    wire _6013;
    wire _6014;
    wire _6015;
    wire _6017;
    wire _381;
    reg g_prev;
    wire _1170;
    wire _6019;
    wire _6020;
    wire _382;
    reg _1166;
    wire _1162;
    wire _1040;
    wire [17:0] _1035;
    wire [18:0] _1031;
    wire [18:0] _1029;
    reg [18:0] _1032;
    wire _1033;
    wire _1034;
    wire [18:0] _1036;
    wire [17:0] _1027;
    wire _1025;
    wire _1026;
    wire [18:0] _1028;
    wire _1037;
    wire [17:0] _1022;
    wire _1017;
    wire _1016;
    wire _1018;
    wire [16:0] _1012;
    wire _1005;
    wire [1:0] _1006;
    wire [3:0] _1007;
    wire [7:0] _1008;
    wire [15:0] _1009;
    wire [16:0] _1010;
    wire [16:0] _1003;
    wire [16:0] _1011;
    wire _996;
    wire _6089;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _1063;
    wire _1064;
    wire [15:0] _1002;
    wire [15:0] _6071;
    wire [15:0] _6072;
    wire [15:0] _6073;
    wire [15:0] _6075;
    wire [15:0] _6076;
    wire [15:0] _6078;
    wire _6054;
    wire [16:0] _6046;
    reg [16:0] _6049;
    wire [16:0] _6041;
    wire [16:0] _6040;
    wire [16:0] _6042;
    reg [16:0] _6045;
    wire [7:0] _384;
    wire [8:0] _6058;
    wire [7:0] _6060;
    wire [7:0] _6061;
    wire [7:0] _6062;
    wire [7:0] _6064;
    wire [7:0] _385;
    reg [7:0] _6029;
    wire [8:0] _6057;
    wire [8:0] _6059;
    wire _6065;
    wire _6066;
    wire _6067;
    wire _6069;
    wire _386;
    reg g_extra;
    wire [16:0] _6050;
    wire [16:0] _6036;
    wire _6051;
    wire _1066;
    wire _1067;
    wire _6034;
    wire _1060;
    wire _1059;
    wire _1061;
    wire _6033;
    wire _6035;
    wire _6052;
    wire _958;
    wire _959;
    wire _960;
    wire _6055;
    wire _6031;
    wire _6030;
    wire _6032;
    wire _6056;
    wire [15:0] _6080;
    wire _6025;
    wire _6022;
    wire _6021;
    wire _6023;
    wire _6024;
    wire _6026;
    wire [15:0] _6081;
    wire [15:0] _6083;
    wire [15:0] _387;
    reg [15:0] g_ph;
    wire _1062;
    wire _990;
    wire _989;
    wire _988;
    wire _987;
    wire _986;
    wire _985;
    wire _984;
    wire _983;
    reg _991;
    reg _994;
    wire _995;
    wire _1014;
    wire _1015;
    wire _1065;
    wire [17:0] _1056;
    wire _1054;
    wire _1055;
    wire [18:0] _1057;
    wire [17:0] _1052;
    wire [14:0] _1043;
    wire [15:0] _1044;
    reg [15:0] _1047;
    wire [18:0] _1049;
    wire _1050;
    wire _1051;
    wire [18:0] _1053;
    wire _1058;
    wire _6084;
    wire _6085;
    wire _6090;
    wire _6091;
    wire _6093;
    wire _388;
    reg g_hoff;
    wire _997;
    wire [16:0] _1013;
    wire [18:0] _1019;
    wire _1020;
    wire _1021;
    wire [18:0] _1023;
    wire [17:0] _978;
    wire [18:0] _971;
    wire [15:0] _390;
    wire [14:0] _967;
    wire [18:0] _969;
    wire [18:0] _972;
    reg [18:0] _975;
    wire _976;
    wire _977;
    wire [18:0] _979;
    wire _1024;
    wire _1038;
    wire _963;
    wire _964;
    wire _961;
    wire _965;
    wire _1039;
    wire _1041;
    wire _6018;
    wire _6095;
    wire _6097;
    wire _6099;
    wire _391;
    reg _1160;
    wire _1156;
    wire _1157;
    wire _1161;
    wire _1163;
    wire _1167;
    wire _1155;
    wire _1171;
    wire [15:0] _6100;
    wire [15:0] _6101;
    wire [15:0] _6102;
    wire [15:0] _6104;
    wire [15:0] _392;
    reg [15:0] g_sr;
    wire [14:0] _5018;
    wire [15:0] _5019;
    wire [15:0] _5020;
    wire [15:0] _5021;
    wire _5023;
    wire _394;
    wire _5013;
    wire _5014;
    wire _5024;
    wire _6106;
    wire _6107;
    wire _6108;
    wire _6109;
    wire _6111;
    wire _395;
    reg g_hunt;
    wire _5041;
    wire _5040;
    wire _5042;
    wire _5044;
    wire _5045;
    wire [5:0] _6122;
    wire _1337;
    wire [5:0] _6123;
    wire [5:0] _6124;
    wire [5:0] _6115;
    wire [5:0] _6116;
    wire [5:0] _6117;
    wire [5:0] _6118;
    wire [5:0] _6119;
    wire [5:0] _6125;
    wire [5:0] _6126;
    wire [5:0] _6128;
    wire [5:0] _396;
    reg [5:0] g_left;
    wire _1407;
    wire _1408;
    wire _1402;
    wire _1409;
    wire [15:0] _6133;
    wire [15:0] _6134;
    wire [15:0] _6140;
    wire [15:0] _6142;
    wire [15:0] _397;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3041;
    wire _3042;
    wire _3045;
    wire _3069;
    wire _3071;
    wire _6143;
    wire _6144;
    wire _6145;
    wire _6149;
    wire _5908;
    wire _6151;
    wire _5921;
    wire _5919;
    wire _5922;
    wire _5923;
    wire _6153;
    wire _398;
    reg _3247;
    wire _6155;
    wire _399;
    wire _1384;
    wire _401;
    wire _1385;
    wire _957;
    wire _1386;
    wire _1387;
    wire _1388;
    wire _1390;
    wire _1401;
    wire [2:0] _6173;
    wire [2:0] _6191;
    wire [2:0] _6193;
    wire [2:0] _402;
    reg [2:0] g_run;
    wire _1152;
    wire [1:0] _404;
    wire _1147;
    wire _1148;
    wire _1153;
    wire _1180;
    wire _6206;
    wire _6195;
    wire _6207;
    wire _6209;
    wire _405;
    reg g_slip;
    wire _948;
    wire _945;
    reg _942;
    wire _935;
    wire _934;
    wire _933;
    wire _932;
    wire _931;
    wire _930;
    wire _929;
    wire _928;
    wire [2:0] _407;
    reg _936;
    reg _939;
    wire _943;
    wire _944;
    wire _946;
    wire _949;
    wire _950;
    wire _954;
    wire _955;
    wire _1091;
    wire _409;
    wire _926;
    wire _927;
    wire _1122;
    wire [1:0] _411;
    wire _1130;
    wire _1131;
    wire _413;
    wire _1127;
    wire _415;
    wire _417;
    wire _1124;
    wire _1125;
    wire _1126;
    wire _1128;
    wire _1132;
    wire _1133;
    wire _1138;
    wire [1:0] _6219;
    wire [1:0] _6273;
    wire _1380;
    wire [1:0] _6275;
    wire _6113;
    wire [1:0] _6282;
    wire _919;
    wire [1:0] _6289;
    wire _916;
    wire _917;
    wire [1:0] _6291;
    wire [1:0] _418;
    reg [1:0] g_mode;
    wire _924;
    wire _925;
    wire _1123;
    wire _1338;
    wire _1343;
    wire _1357;
    wire _1366;
    wire g_rx_push;
    wire _1375;
    reg g_push_r;
    wire _1427;
    wire _1430;
    wire _5679;
    wire _5680;
    wire _6293;
    wire _6296;
    wire _419;
    reg _1336;
    wire _1433;
    wire _1432;
    wire _1434;
    wire _1300;
    wire _1301;
    wire _1294;
    wire [2:0] _1288;
    wire _1283;
    wire g_tx_bit_0;
    wire _1284;
    wire _1285;
    wire _1286;
    wire [2:0] _1289;
    wire _1291;
    wire _1292;
    wire _1254;
    wire _1253;
    wire _1255;
    wire _1293;
    wire _1295;
    reg _1298;
    wire _1245;
    wire _1246;
    wire _1243;
    wire g_rx_push_0;
    wire _1247;
    reg g_push_r_0;
    wire _1299;
    wire _1302;
    wire _5287;
    wire _421;
    wire _5288;
    wire _422;
    wire _4603;
    wire _4605;
    wire _6297;
    wire [5:0] _6303;
    reg [5:0] _6306;
    wire [5:0] _423;
    wire f_tx_empty;
    wire _3036;
    wire _3037;
    wire _3039;
    wire _3063;
    wire [2:0] _6314;
    wire [5:0] _1234;
    wire _1235;
    wire _1236;
    wire [9:0] _1230;
    wire _1232;
    wire _1233;
    wire _1237;
    wire _1238;
    wire [2:0] _6315;
    wire [2:0] _6316;
    wire [2:0] _6317;
    wire [2:0] _6318;
    wire [2:0] _6308;
    wire [2:0] _6309;
    wire [2:0] _6310;
    wire [2:0] _6311;
    wire [2:0] _6312;
    wire [2:0] _6319;
    wire [2:0] _6321;
    wire [2:0] _424;
    reg [2:0] g_bitpos_0;
    wire _3033;
    wire [7:0] _6337;
    wire [7:0] _6338;
    wire [7:0] _425;
    reg [7:0] g_lim_0;
    wire [15:0] _1226;
    wire [15:0] _427;
    wire [3:0] _6329;
    wire [3:0] _429;
    wire _6330;
    wire [3:0] _6331;
    wire [7:0] _6333;
    wire [5:0] _431;
    wire [7:0] _6327;
    wire [7:0] _6334;
    wire [15:0] _6335;
    wire _6336;
    wire _6359;
    wire [5:0] _433;
    wire [5:0] _6345;
    wire _6346;
    wire [9:0] _6341;
    wire _6343;
    wire _6339;
    wire _435;
    wire _6340;
    wire _6344;
    wire _6347;
    wire _6349;
    wire _6350;
    wire _6351;
    wire _6352;
    wire _6353;
    wire _6355;
    wire _6357;
    wire _436;
    reg g_len_cap_0;
    wire _6360;
    wire _6362;
    wire _437;
    reg g_len_known_0;
    wire [15:0] _1227;
    wire [15:0] _6487;
    wire _1214;
    wire _1210;
    wire _1215;
    wire _1229;
    wire [15:0] _6488;
    wire [15:0] _6489;
    wire [15:0] _6490;
    wire [15:0] _6481;
    wire [15:0] _6482;
    wire [15:0] _6483;
    wire [5:0] _439;
    wire [5:0] _6472;
    wire _5125;
    wire _441;
    wire _6461;
    wire [15:0] _443;
    wire [15:0] _445;
    wire _6364;
    wire _6365;
    wire _6366;
    wire _6368;
    wire _446;
    reg g_prev_0;
    wire _897;
    wire _6370;
    wire _6371;
    wire _447;
    reg _893;
    wire _889;
    wire _764;
    wire [17:0] _759;
    wire [18:0] _753;
    reg [18:0] _756;
    wire _757;
    wire _758;
    wire [18:0] _760;
    wire [17:0] _751;
    wire _749;
    wire _750;
    wire [18:0] _752;
    wire _761;
    wire [17:0] _746;
    wire _741;
    wire _740;
    wire _742;
    wire [16:0] _736;
    wire _729;
    wire [1:0] _730;
    wire [3:0] _731;
    wire [7:0] _732;
    wire [15:0] _733;
    wire [16:0] _734;
    wire [16:0] _727;
    wire [16:0] _735;
    wire _720;
    wire _6440;
    wire _6437;
    wire _6438;
    wire _6439;
    wire _787;
    wire _788;
    wire [15:0] _726;
    wire [15:0] _6422;
    wire [15:0] _6423;
    wire [15:0] _6424;
    wire [15:0] _6426;
    wire [15:0] _6427;
    wire [15:0] _6429;
    wire _6405;
    wire [16:0] _6397;
    reg [16:0] _6400;
    wire [16:0] _6391;
    wire [16:0] _6393;
    reg [16:0] _6396;
    wire [7:0] _449;
    wire [8:0] _6409;
    wire [7:0] _6411;
    wire [7:0] _6412;
    wire [7:0] _6413;
    wire [7:0] _6415;
    wire [7:0] _450;
    reg [7:0] _6380;
    wire [8:0] _6408;
    wire [8:0] _6410;
    wire _6416;
    wire _6417;
    wire _6418;
    wire _6420;
    wire _451;
    reg g_extra_0;
    wire [16:0] _6401;
    wire [16:0] _6387;
    wire _6402;
    wire _790;
    wire _791;
    wire _6385;
    wire _784;
    wire _783;
    wire _785;
    wire _6384;
    wire _6386;
    wire _6403;
    wire _679;
    wire _680;
    wire _681;
    wire _6406;
    wire _6382;
    wire _6381;
    wire _6383;
    wire _6407;
    wire [15:0] _6431;
    wire _6376;
    wire _6373;
    wire _6372;
    wire _6374;
    wire _6375;
    wire _6377;
    wire [15:0] _6432;
    wire [15:0] _6434;
    wire [15:0] _452;
    reg [15:0] g_ph_0;
    wire _786;
    wire _714;
    wire _713;
    wire _712;
    wire _711;
    wire _710;
    wire _709;
    wire _708;
    wire [7:0] _454;
    reg [7:0] _706;
    wire _707;
    reg _715;
    reg _718;
    wire _719;
    wire _738;
    wire _739;
    wire _789;
    wire [17:0] _780;
    wire _778;
    wire _779;
    wire [18:0] _781;
    wire [17:0] _776;
    wire [14:0] _767;
    wire [15:0] _768;
    reg [15:0] _771;
    wire gnd;
    wire [18:0] _773;
    wire _774;
    wire _775;
    wire [18:0] _777;
    wire _782;
    wire _6435;
    wire _6436;
    wire _6441;
    wire _6442;
    wire _6444;
    wire _455;
    reg g_hoff_0;
    wire _721;
    wire [16:0] _737;
    wire [18:0] _743;
    wire _744;
    wire _745;
    wire [18:0] _747;
    wire [17:0] _699;
    wire [18:0] _692;
    wire [15:0] _457;
    wire [14:0] _688;
    wire [18:0] _690;
    wire [18:0] _693;
    reg [18:0] _696;
    wire _697;
    wire _698;
    wire [18:0] _700;
    wire _748;
    wire _762;
    wire _684;
    wire _685;
    wire _682;
    wire _686;
    wire _763;
    wire _765;
    wire _6369;
    wire _6446;
    wire _6448;
    wire _6450;
    wire _458;
    reg _887;
    wire _883;
    wire _884;
    wire _888;
    wire _890;
    wire _894;
    wire _882;
    wire _898;
    wire [15:0] _6451;
    wire [15:0] _6452;
    wire [15:0] _6453;
    wire [15:0] _6455;
    wire [15:0] _459;
    reg [15:0] g_sr_0;
    wire [14:0] _5103;
    wire [15:0] _5104;
    wire [15:0] _5105;
    wire [15:0] _5106;
    wire _5108;
    wire _461;
    wire _5098;
    wire _5099;
    wire _5109;
    wire _6457;
    wire _6458;
    wire _6459;
    wire _6460;
    wire _6462;
    wire _462;
    reg g_hunt_0;
    wire _5123;
    wire _5122;
    wire _5124;
    wire _5126;
    wire _5127;
    wire [5:0] _6473;
    wire _1209;
    wire [5:0] _6474;
    wire [5:0] _6475;
    wire [5:0] _6466;
    wire [5:0] _6467;
    wire [5:0] _6468;
    wire [5:0] _6469;
    wire [5:0] _6470;
    wire [5:0] _6476;
    wire [5:0] _6477;
    wire [5:0] _6479;
    wire [5:0] _463;
    reg [5:0] g_left_0;
    wire _1279;
    wire _1280;
    wire _1274;
    wire _1281;
    wire [15:0] _6484;
    wire [15:0] _6485;
    wire [15:0] _6491;
    wire [15:0] _6493;
    wire [15:0] _464;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3030;
    wire _3031;
    wire _3034;
    wire _3062;
    wire _3064;
    wire _6494;
    wire _6495;
    wire _6496;
    wire _6500;
    wire _6502;
    wire _6504;
    wire _465;
    reg _3211;
    wire _6506;
    wire _466;
    wire _1256;
    wire _1257;
    wire _1258;
    wire _1259;
    wire _1260;
    wire _1262;
    wire _1273;
    wire [2:0] _6524;
    wire [2:0] _6542;
    wire [2:0] _6544;
    wire [2:0] _467;
    reg [2:0] g_run_0;
    wire _879;
    wire [1:0] _469;
    wire _874;
    wire _875;
    wire _880;
    wire _907;
    wire _6557;
    wire _6546;
    wire _6558;
    wire _6560;
    wire _470;
    reg g_slip_0;
    wire [1:0] _472;
    wire _669;
    wire _666;
    reg _663;
    wire _656;
    wire _655;
    wire _654;
    wire _653;
    wire _652;
    wire _651;
    wire _650;
    wire _649;
    wire [2:0] _474;
    reg _657;
    reg _660;
    wire _664;
    wire _665;
    wire _667;
    wire _670;
    wire _671;
    wire _675;
    wire _676;
    wire _815;
    wire _476;
    wire _647;
    wire _478;
    wire _648;
    wire _849;
    wire _645;
    wire _646;
    wire _850;
    wire [1:0] _6624;
    wire _1252;
    wire [1:0] _6626;
    wire _6464;
    wire [1:0] _6633;
    wire _640;
    wire [1:0] _6640;
    wire _637;
    wire _638;
    wire [1:0] _6642;
    wire [1:0] _479;
    reg [1:0] g_mode_0;
    wire _678;
    wire _3089;
    wire _5666;
    wire _6648;
    wire _5662;
    wire [2:0] _4273;
    wire [2:0] _4272;
    wire [2:0] _4271;
    wire [2:0] _4270;
    reg [2:0] f_w_tx_pin;
    wire _4266;
    wire _4265;
    wire _4264;
    wire _4263;
    reg _4267;
    wire _6643;
    wire _6644;
    wire [2:0] _6646;
    wire [2:0] f_lane_cmd;
    wire _5660;
    wire _5663;
    wire _5664;
    wire _6650;
    wire _481;
    reg _3206;
    wire _483;
    wire _3202;
    wire _485;
    wire _3203;
    wire _3207;
    wire _3208;
    wire _3213;
    wire _3218;
    wire f_pkt_tx_req0;
    wire _3279;
    wire _3196;
    wire _3200;
    wire _3201;
    wire f_pkt_g0;
    wire [11:0] _5693;
    wire [7:0] _6651;
    wire _3198;
    wire _487;
    wire _3197;
    wire f_store_we;
    wire [7:0] _6653;
    wire [7:0] _6655;
    wire _3194;
    wire f_fetch_rd;
    wire [7:0] _6658;
    wire [7:0] _6716;
    reg [7:0] _6725;
    wire [127:0] _6846;
    wire [127:0] _488;
    wire _6849;
    wire [127:0] _6850;
    wire _6847;
    wire [127:0] _6851;
    wire [127:0] _489;
    reg [127:0] _1488;
    wire [7:0] _1542;
    wire _1540;
    wire _1541;
    wire [7:0] _1544;
    wire _1545;
    wire [2:0] _1599;
    wire _1633;
    wire [2:0] _1634;
    wire _1703;
    wire [2:0] _1704;
    wire _1843;
    wire [2:0] _1844;
    reg [2:0] f_adjage0;
    reg [2:0] _5369;
    wire [2:0] _5371;
    wire [15:0] _6877;
    wire _6873;
    wire [15:0] _6874;
    wire [15:0] _6870;
    wire _6866;
    wire _6867;
    wire [8:0] _1585;
    wire _1586;
    wire [5:0] _1583;
    wire [5:0] _1582;
    wire _1584;
    wire [8:0] _6852;
    wire [8:0] _6853;
    wire [8:0] _6855;
    wire [8:0] _490;
    reg [8:0] _1578;
    wire [2:0] _1579;
    wire _1581;
    reg f_tick;
    wire _6868;
    wire [15:0] _6871;
    wire [2:0] _6857;
    wire [2:0] _6858;
    wire [2:0] _6860;
    wire [2:0] _491;
    reg [2:0] f_ent_rst;
    wire _6863;
    wire [1:0] _1555;
    wire _1557;
    wire _1558;
    wire _1552;
    wire _493;
    wire _1550;
    wire _1553;
    wire f_pre_fix;
    wire _6864;
    wire [15:0] _6875;
    wire _6861;
    wire _6862;
    wire [15:0] _6878;
    wire [15:0] _6880;
    wire [15:0] _494;
    reg [15:0] _1523;
    wire [1:0] _2074;
    reg [15:0] _2075;
    wire _2077;
    wire _2159;
    wire [1:0] _1506;
    wire [3:0] _1507;
    wire [7:0] _1508;
    wire [111:0] _2042;
    wire [7:0] f_chgmask3;
    wire [111:0] _2036;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6886;
    wire [7:0] _6887;
    wire [7:0] _6888;
    wire [7:0] f_watch;
    wire [7:0] _6883;
    wire [7:0] _6884;
    wire [7:0] _6889;
    wire _496;
    wire _6881;
    wire [7:0] _6890;
    reg [7:0] _6893;
    wire [7:0] f_kept;
    wire [7:0] _1509;
    reg [7:0] _564;
    wire [7:0] f_chg_now;
    wire _6895;
    wire [7:0] _6897;
    wire _6894;
    wire [7:0] _6898;
    wire [7:0] _6900;
    wire [7:0] _498;
    reg [7:0] f_changed;
    wire [7:0] _1505;
    wire [7:0] f_changed_all;
    wire [7:0] _2068;
    wire _2070;
    wire _2071;
    wire [7:0] f_chgmask1;
    wire _2067;
    wire _2072;
    wire [7:0] _2061;
    wire [7:0] _2059;
    wire vdd;
    wire _500;
    wire _502;
    wire [7:0] _504;
    reg [7:0] _558;
    reg [7:0] f_pins_s;
    wire [7:0] _2060;
    wire [7:0] _2062;
    wire _2064;
    wire [111:0] _2030;
    wire f_valid1;
    wire _2065;
    wire _2073;
    wire _2160;
    wire _2170;
    wire _2209;
    wire _2210;
    wire _2214;
    wire f_fire1;
    wire [1:0] _2538;
    wire [1:0] f_winner;
    reg [2:0] _5347;
    wire [2:0] f_a_rst;
    wire _6901;
    wire _1473;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6902;
    wire [15:0] _6918;
    wire [15:0] _6920;
    wire [15:0] _505;
    reg [15:0] f_clk0;
    wire [1:0] _2811;
    reg [15:0] _2812;
    wire [15:0] _2810;
    wire _2813;
    wire [63:0] _1554;
    wire _2808;
    wire _2806;
    wire _2807;
    wire _2809;
    wire _2814;
    wire _2819;
    wire _2827;
    wire f_viol_now;
    wire [2:0] _6926;
    wire [2:0] _6929;
    wire _6922;
    wire [2:0] _6930;
    wire _6921;
    wire [2:0] _6933;
    wire [2:0] _6935;
    wire [2:0] _506;
    reg [2:0] f_beat;
    wire _6938;
    wire [127:0] _6939;
    wire _6936;
    wire [127:0] _6940;
    wire [127:0] _507;
    reg [127:0] _1479;
    wire [511:0] f_rec;
    wire [111:0] _1490;
    wire f_valid0;
    wire _1498;
    wire _1516;
    wire _1874;
    wire _1968;
    wire _2015;
    wire f_in_eval;
    wire _2016;
    wire _2025;
    wire f_fire0;
    wire _2216;
    wire _2374;
    wire _2532;
    wire [1:0] _6959;
    wire _6944;
    wire [1:0] _6946;
    wire _6942;
    wire [1:0] _6960;
    wire _6941;
    wire [1:0] _6963;
    wire _509;
    wire [1:0] _6965;
    wire [1:0] _6967;
    wire [1:0] _510;
    reg [1:0] _546;
    wire _548;
    wire _512;
    wire _4354;
    wire _4356;
    wire _6969;
    wire _6979;
    wire _513;
    reg f_sweeping;
    wire _6992;
    wire _514;
    reg f_image_valid;
    wire _516;
    wire _527;
    wire _537;
    wire _540;
    wire [7:0] _7025;
    wire [7:0] _517;
    reg [7:0] f_pout;
    wire _2648;
    wire [23:0] _519;
    wire [2:0] _2644;
    reg _2655;
    wire [7:0] _521;
    wire _2643;
    wire _2665;
    wire [7:0] _2750;
    wire [7:0] _7027;
    assign _586 = 1'b0;
    assign _588 = 1'b1;
    assign _589 = tr_full ? _588 : _587;
    assign _590 = _584 ? _589 : _587;
    assign _592 = _540 ? _586 : _590;
    assign _1 = _592;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _587 <= _586;
        else
            _587 <= _1;
    end
    assign _608 = { _604,
                    _607 };
    assign _613 = 8'b00000000;
    assign _635 = _611 ? _634 : _614;
    assign _9 = _635;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _614 <= _613;
        else
            _614 <= _9;
    end
    assign _867 = 3'b000;
    assign _908 = 3'b001;
    assign _909 = _907 ? _908 : _872;
    assign _870 = 3'b100;
    assign _869 = 3'b010;
    assign _871 = f_lane0_out ? _870 : _869;
    assign _872 = _865 ? _871 : _868;
    assign _910 = _850 ? _909 : _872;
    assign _912 = _640 ? _867 : _910;
    assign _914 = _638 ? _867 : _912;
    assign _12 = _914;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _868 <= _867;
        else
            _868 <= _12;
    end
    assign _1207 = { _684,
                     _1200,
                     _1203,
                     _1206,
                     gnd,
                     _868 };
    assign _1182 = _1180 ? _908 : _1145;
    assign _1144 = f_lane1_out ? _870 : _869;
    assign _1145 = _1138 ? _1144 : _1141;
    assign _1183 = _1123 ? _1182 : _1145;
    assign _1185 = _919 ? _867 : _1183;
    assign _1187 = _917 ? _867 : _1185;
    assign _13 = _1187;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1141 <= _867;
        else
            _1141 <= _13;
    end
    assign _1197 = { _963,
                     _1190,
                     _1193,
                     _1196,
                     gnd,
                     _1141 };
    assign _1208 = { _1197,
                     _1207 };
    assign _1329 = 8'b00000001;
    assign _1330 = _1324 + _1329;
    assign _1325 = 8'b11111111;
    assign _1326 = _1324 == _1325;
    assign _1327 = ~ _1326;
    assign _1318 = ~ g_rx_push_0;
    assign _1315 = _1289 == _867;
    assign _1316 = ~ _1315;
    assign _1312 = _645 | _684;
    assign _1309 = ~ _1252;
    assign _1310 = _638 & _1309;
    assign _1311 = _1310 & _483;
    assign _1313 = _1311 & _1312;
    assign _1317 = _1313 & _1316;
    assign _1319 = _1317 & _1318;
    assign _1308 = _1302 & _1307;
    assign _1320 = _1308 | _1319;
    assign _1321 = _1320 | _50;
    assign _1328 = _1321 & _1327;
    assign _1331 = _1328 ? _1330 : _1324;
    assign _1333 = _20 ? _613 : _1331;
    assign _15 = _1333;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1324 <= _613;
        else
            _1324 <= _15;
    end
    assign _1460 = _1454 + _1329;
    assign _1456 = _1454 == _1325;
    assign _1457 = ~ _1456;
    assign _1448 = ~ g_rx_push;
    assign _1445 = _1417 == _867;
    assign _1446 = ~ _1445;
    assign _1442 = _924 | _963;
    assign _1439 = ~ _1380;
    assign _1440 = _917 & _1439;
    assign _1441 = _1440 & _417;
    assign _1443 = _1441 & _1442;
    assign _1447 = _1443 & _1446;
    assign _1449 = _1447 & _1448;
    assign _1307 = _421 ? _1306 : _1304;
    assign _1437 = _1434 & _1307;
    assign _1438 = _1436 | _1437;
    assign _1450 = _1438 | _1449;
    assign _1451 = _1450 | _49;
    assign _1458 = _1451 & _1457;
    assign _1461 = _1458 ? _1460 : _1454;
    assign _1463 = _20 ? _613 : _1461;
    assign _16 = _1463;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1454 <= _613;
        else
            _1454 <= _16;
    end
    assign _2590 = _2584 + _1329;
    assign _2586 = _2584 == _1325;
    assign _2587 = ~ _2586;
    assign _2580 = _2577 & _1304;
    assign _2581 = _2579 | _2580;
    assign _2588 = _2581 & _2587;
    assign _2591 = _2588 ? _2590 : _2584;
    assign _2593 = _20 ? _613 : _2591;
    assign _17 = _2593;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2584 <= _613;
        else
            _2584 <= _17;
    end
    assign _2605 = _2599 + _1329;
    assign _2601 = _2599 == _1325;
    assign _2602 = ~ _2601;
    assign _2603 = _2596 & _2602;
    assign _2606 = _2603 ? _2605 : _2599;
    assign _2608 = _20 ? _613 : _2606;
    assign _18 = _2608;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2599 <= _613;
        else
            _2599 <= _18;
    end
    assign _2638 = _2632 + _1329;
    assign _2634 = _2632 == _1325;
    assign _2635 = ~ _2634;
    assign _2629 = _2625 | _2628;
    assign _2636 = _2629 & _2635;
    assign _2639 = _2636 ? _2638 : _2632;
    assign _20 = host_drop_clear;
    assign _2641 = _20 ? _613 : _2639;
    assign _21 = _2641;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2632 <= _613;
        else
            _2632 <= _21;
    end
    assign _2642 = { _2632,
                     _2599,
                     _2584,
                     _1454,
                     _1324 };
    assign _2752 = 4'b0000;
    assign _2792 = f_poe == _613;
    assign _2793 = ~ _2792;
    assign _2789 = 2'b01;
    assign _2790 = _1971 == _2789;
    assign _2794 = _2790 & _2793;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2784 <= _613;
        else
            _2784 <= _140;
    end
    assign _2775 = _140 & _23;
    assign _2776 = ~ _2775;
    assign _2777 = f_poe & _2776;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2780 <= _613;
        else
            _2780 <= _2777;
    end
    assign _2767 = ~ _140;
    assign _23 = _2750;
    assign _2768 = _23 & _2767;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2771 <= _613;
        else
            _2771 <= _2768;
    end
    assign _2781 = _2771 & _2780;
    assign _2785 = _2781 & _2784;
    assign _2787 = _2785 == _613;
    assign _2788 = ~ _2787;
    assign _2764 = _870 < f_beat;
    assign _2765 = f_in_fetch & _2764;
    assign _2761 = 2'b11;
    assign _2762 = _546 == _2761;
    assign _2766 = _2762 | _2765;
    assign _2758 = f_rx_used < f_rx_rc;
    assign _2756 = 6'b100000;
    assign _2757 = _2756 < f_rx_used;
    assign _2759 = _2757 | _2758;
    assign _2755 = _2756 < _423;
    assign _2760 = _2755 | _2759;
    assign f_trip_now = { _2760,
                          _2766,
                          _2788,
                          _2794 };
    assign _2796 = trip_r | f_trip_now;
    assign _2798 = _42 ? _2752 : _2796;
    assign _24 = _2798;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            trip_r <= _2752;
        else
            trip_r <= _24;
    end
    assign _2834 = 32'b00000000000000000000000000000000;
    assign _3010 = 32'b00000000010000000000000000000111;
    assign _3008 = _3004[31:31];
    assign _3011 = _3008 ? _3010 : _2834;
    assign _3000 = _2996[31:31];
    assign _3003 = _3000 ? _3010 : _2834;
    assign _2992 = _2988[31:31];
    assign _2995 = _2992 ? _3010 : _2834;
    assign _2984 = _2980[31:31];
    assign _2987 = _2984 ? _3010 : _2834;
    assign _2976 = _2972[31:31];
    assign _2979 = _2976 ? _3010 : _2834;
    assign _2968 = _2964[31:31];
    assign _2971 = _2968 ? _3010 : _2834;
    assign _2960 = _2956[31:31];
    assign _2963 = _2960 ? _3010 : _2834;
    assign _2952 = _2948[31:31];
    assign _2955 = _2952 ? _3010 : _2834;
    assign _2944 = _2940[31:31];
    assign _2947 = _2944 ? _3010 : _2834;
    assign _2936 = _2932[31:31];
    assign _2939 = _2936 ? _3010 : _2834;
    assign _2928 = _2924[31:31];
    assign _2931 = _2928 ? _3010 : _2834;
    assign _2920 = _2916[31:31];
    assign _2923 = _2920 ? _3010 : _2834;
    assign _2912 = _2908[31:31];
    assign _2915 = _2912 ? _3010 : _2834;
    assign _2904 = _2900[31:31];
    assign _2907 = _2904 ? _3010 : _2834;
    assign _2896 = _2892[31:31];
    assign _2899 = _2896 ? _3010 : _2834;
    assign _2888 = _2884[31:31];
    assign _2891 = _2888 ? _3010 : _2834;
    assign _2880 = _2876[31:31];
    assign _2883 = _2880 ? _3010 : _2834;
    assign _2872 = _2868[31:31];
    assign _2875 = _2872 ? _3010 : _2834;
    assign _2864 = _2860[31:31];
    assign _2867 = _2864 ? _3010 : _2834;
    assign _2856 = _2852[31:31];
    assign _2859 = _2856 ? _3010 : _2834;
    assign _2850 = 12'b000000000000;
    assign _2848 = _115[7:0];
    assign _2847 = _115[15:10];
    assign _2845 = { _2805,
                     _2805 };
    assign _2846 = _2844 & _2845;
    assign _2849 = { _2805,
                     _2831,
                     _2841,
                     _2846,
                     _2847,
                     _2848 };
    assign _2851 = { _2849,
                     _2850 };
    assign _2852 = _2835 ^ _2851;
    assign _2853 = _2852[30:0];
    assign _2855 = { _2853,
                     _586 };
    assign _2860 = _2855 ^ _2859;
    assign _2861 = _2860[30:0];
    assign _2863 = { _2861,
                     _586 };
    assign _2868 = _2863 ^ _2867;
    assign _2869 = _2868[30:0];
    assign _2871 = { _2869,
                     _586 };
    assign _2876 = _2871 ^ _2875;
    assign _2877 = _2876[30:0];
    assign _2879 = { _2877,
                     _586 };
    assign _2884 = _2879 ^ _2883;
    assign _2885 = _2884[30:0];
    assign _2887 = { _2885,
                     _586 };
    assign _2892 = _2887 ^ _2891;
    assign _2893 = _2892[30:0];
    assign _2895 = { _2893,
                     _586 };
    assign _2900 = _2895 ^ _2899;
    assign _2901 = _2900[30:0];
    assign _2903 = { _2901,
                     _586 };
    assign _2908 = _2903 ^ _2907;
    assign _2909 = _2908[30:0];
    assign _2911 = { _2909,
                     _586 };
    assign _2916 = _2911 ^ _2915;
    assign _2917 = _2916[30:0];
    assign _2919 = { _2917,
                     _586 };
    assign _2924 = _2919 ^ _2923;
    assign _2925 = _2924[30:0];
    assign _2927 = { _2925,
                     _586 };
    assign _2932 = _2927 ^ _2931;
    assign _2933 = _2932[30:0];
    assign _2935 = { _2933,
                     _586 };
    assign _2940 = _2935 ^ _2939;
    assign _2941 = _2940[30:0];
    assign _2943 = { _2941,
                     _586 };
    assign _2948 = _2943 ^ _2947;
    assign _2949 = _2948[30:0];
    assign _2951 = { _2949,
                     _586 };
    assign _2956 = _2951 ^ _2955;
    assign _2957 = _2956[30:0];
    assign _2959 = { _2957,
                     _586 };
    assign _2964 = _2959 ^ _2963;
    assign _2965 = _2964[30:0];
    assign _2967 = { _2965,
                     _586 };
    assign _2972 = _2967 ^ _2971;
    assign _2973 = _2972[30:0];
    assign _2975 = { _2973,
                     _586 };
    assign _2980 = _2975 ^ _2979;
    assign _2981 = _2980[30:0];
    assign _2983 = { _2981,
                     _586 };
    assign _2988 = _2983 ^ _2987;
    assign _2989 = _2988[30:0];
    assign _2991 = { _2989,
                     _586 };
    assign _2996 = _2991 ^ _2995;
    assign _2997 = _2996[30:0];
    assign _2999 = { _2997,
                     _586 };
    assign _3004 = _2999 ^ _3003;
    assign _3005 = _3004[30:0];
    assign _3007 = { _3005,
                     _586 };
    assign _3012 = _3007 ^ _3011;
    assign _2832 = _2805 | _2831;
    assign _3013 = _2832 ? _3012 : _2835;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2801 <= _586;
        else
            _2801 <= _540;
    end
    assign _2802 = _540 | _2801;
    assign _3015 = _2802 ? _2834 : _3013;
    assign _26 = _3015;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2835 <= _2834;
        else
            _2835 <= _26;
    end
    assign _3046 = _1401 & _3045;
    assign _3051 = _3046 & _3050;
    assign _3035 = _1273 & _3034;
    assign _3040 = _3035 & _3039;
    assign _3052 = _3040 | _3051;
    assign _3028 = f_act_en & _3027;
    assign _3029 = _3028 & f_tx_empty;
    assign _3053 = _3029 | _3052;
    assign _3058 = _3053 ? _588 : _3056;
    assign _3060 = _42 ? _586 : _3058;
    assign _28 = _3060;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3056 <= _586;
        else
            _3056 <= _28;
    end
    assign _3061 = f_act_en & _3027;
    assign _3077 = _3061 & _3076;
    assign _3082 = _3077 ? _588 : _3080;
    assign _3084 = _42 ? _586 : _3082;
    assign _30 = _3084;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3080 <= _586;
        else
            _3080 <= _30;
    end
    assign _3090 = { _3088,
                     _3089 };
    assign _3165 = _3161 ? _3153 : _3164;
    assign _3167 = _42 ? _867 : _3165;
    assign _35 = _3167;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3164 <= _867;
        else
            _3164 <= _35;
    end
    assign _3160 = ~ _3159;
    assign _3150 = _3093 ? _908 : _869;
    assign _3146 = 3'b011;
    assign _3147 = _3115 ? _3146 : _870;
    assign _3151 = _3110 ? _3150 : _3147;
    assign _3142 = 3'b101;
    assign _3141 = 3'b110;
    assign _3143 = _3127 ? _3142 : _3141;
    assign _3140 = 3'b111;
    assign _3144 = _3129 ? _3143 : _3140;
    assign _3152 = _3123 ? _3151 : _3144;
    assign _3128 = _256 & _421;
    assign _3124 = _487 | _67;
    assign _3125 = _3124 | _40;
    assign _3126 = _3125 | _250;
    assign _3127 = f_sweeping & _3126;
    assign _3129 = _3127 | _3128;
    assign _3137 = _3129 | _3136;
    assign _3117 = _154 & _152;
    assign _3118 = ~ _3117;
    assign _3116 = f_image_valid & _536;
    assign _3119 = _3116 & _3118;
    assign _3120 = ~ _3119;
    assign _3121 = _516 & _3120;
    assign _3113 = _38[1:1];
    assign _3114 = _3113 & _3088;
    assign _38 = host_lane_we;
    assign _3111 = _38[0:0];
    assign _3112 = _3111 & _3089;
    assign _3115 = _3112 | _3114;
    assign _3122 = _3115 | _3121;
    assign _3104 = _67 | _40;
    assign _3108 = _3104 & f_tw_v;
    assign _3101 = _2614 | _3100;
    assign _3097 = _67 & _548;
    assign _3102 = _3097 & _3101;
    assign _3095 = ~ _548;
    assign _40 = host_cov_re;
    assign _3094 = _67 | _40;
    assign _3096 = _3094 & _3095;
    assign _3103 = _3096 | _3102;
    assign _3109 = _3103 | _3108;
    assign _3092 = ~ _548;
    assign _3091 = _487 | _355;
    assign _3093 = _3091 & _3092;
    assign _3110 = _3093 | _3109;
    assign _3123 = _3110 | _3122;
    assign _3138 = _3123 | _3137;
    assign _3153 = _3138 ? _3152 : _867;
    assign _3155 = _3153 == _867;
    assign _3156 = ~ _3155;
    assign _3161 = _3156 & _3160;
    assign _3169 = _3161 ? _588 : _3159;
    assign _42 = host_err_clear;
    assign _3171 = _42 ? _586 : _3169;
    assign _43 = _3171;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3159 <= _586;
        else
            _3159 <= _43;
    end
    assign _2627 = ~ _85;
    assign _2626 = _570 & tr_full;
    assign _2628 = _2626 & _2627;
    assign _2623 = _2619 == _2622;
    assign _2624 = ~ _2623;
    assign _2615 = _2611 & _2614;
    assign _2625 = _2615 & _2624;
    assign _3172 = _2625 | _2628;
    assign _3177 = _3172 ? _588 : _3175;
    assign _3179 = _540 ? _586 : _3177;
    assign _45 = _3179;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3175 <= _586;
        else
            _3175 <= _45;
    end
    assign _2596 = _297 & _2595;
    assign _3184 = _2596 ? _588 : _3182;
    assign _3186 = _540 ? _586 : _3184;
    assign _47 = _3186;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3182 <= _586;
        else
            _3182 <= _47;
    end
    assign _3274 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3274;
    assign _49 = f_pkt_drop1;
    assign _3285 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3285;
    assign _50 = f_pkt_drop0;
    assign _3292 = _50 | _49;
    assign _3290 = _422 & _1306;
    assign _2578 = ~ _2577;
    assign _2571 = f_eng_wait & f_eng_push;
    assign _2579 = _2571 & _2578;
    assign _1435 = ~ _1434;
    assign _1431 = _1336 & _1430;
    assign _1436 = _1431 & _1435;
    assign _3287 = _1436 | _2579;
    assign _51 = _3287;
    assign _3288 = f_rx_push & _1304;
    assign _3289 = _3288 | _51;
    assign _3291 = _3289 | _3290;
    assign _3293 = _3291 | _3292;
    assign _3298 = _3293 ? _588 : _3296;
    assign _3300 = _540 ? _586 : _3298;
    assign _52 = _3300;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3296 <= _586;
        else
            _3296 <= _52;
    end
    assign _3304 = _1554[61:61];
    assign _3305 = f_entry_now & _3304;
    assign _3310 = _3305 ? _588 : _3308;
    assign _56 = host_irq_ack;
    assign _3312 = _56 ? _586 : _3310;
    assign _3314 = _540 ? _586 : _3312;
    assign _57 = _3314;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3308 <= _586;
        else
            _3308 <= _57;
    end
    assign _3320 = f_policy == _2761;
    assign _3322 = _3320 ? _588 : _3303;
    assign _3318 = f_policy == _3996;
    assign _3324 = _3318 ? _588 : _3322;
    assign _3325 = f_viol_now ? _3324 : _3303;
    assign _3326 = _2532 ? _3303 : _3325;
    assign _3316 = _546 == _3436;
    assign _3327 = _3316 ? _3326 : _3303;
    assign _3329 = _540 ? _586 : _3327;
    assign _58 = _3329;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3303 <= _586;
        else
            _3303 <= _58;
    end
    assign _3344 = ~ _3343;
    assign _60 = host_tx_wm;
    assign _3337 = { gnd,
                     _60 };
    assign _3338 = _3337 < _423;
    assign _3339 = ~ _3338;
    assign _62 = host_tx_wm_en;
    assign _3340 = _62 & _3339;
    assign _3332 = 5'b00001;
    assign _3330 = 5'b00000;
    assign _64 = host_rx_wm;
    assign _3331 = _64 == _3330;
    assign _3333 = _3331 ? _3332 : _64;
    assign _3334 = { gnd,
                     _3333 };
    assign _3335 = f_rx_rc < _3334;
    assign _3336 = ~ _3335;
    assign _3341 = _3336 | _3340;
    assign _3345 = _3341 | _3344;
    assign _3346 = _3345 | _3303;
    assign _3347 = _3346 | _3308;
    assign _3488 = ~ f_tw_v;
    assign _3486 = ~ f_host_cov_we;
    assign _3485 = ~ _3100;
    assign _3487 = _3485 & _3486;
    assign _3489 = _3487 & _3488;
    assign _3477 = ~ f_sweeping;
    assign _3475 = ~ f_tw_v;
    assign _3473 = ~ _2614;
    assign _3471 = ~ _3100;
    assign _67 = host_cov_we;
    assign _3470 = _67 & _548;
    assign _3472 = _3470 & _3471;
    assign _3474 = _3472 & _3473;
    assign _3476 = _3474 & _3475;
    assign f_host_cov_we = _3476 & _3477;
    assign _3479 = _3100 | f_host_cov_we;
    assign _3480 = _3479 | f_tw_v;
    assign _3349 = 24'b000000000000000000000000;
    assign _3352 = f_tr_first ? _3349 : f_tr_gap;
    assign _3353 = _584 ? _3352 : _3350;
    assign _68 = _3353;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3350 <= _3349;
        else
            _3350 <= _68;
    end
    assign _3468 = { _3350,
                     _564 };
    assign _3462 = _94[11:0];
    assign _3459 = _3452 < _3449;
    assign _3460 = _3434 & _3459;
    assign _3461 = _3460 ? _3449 : _3452;
    assign _3463 = _3461 < _3462;
    assign _3464 = _3463 ? _3462 : _3461;
    assign _3465 = _3445 ? _3461 : _3464;
    assign _3386 = 12'b111111111111;
    assign _3383 = _3381[11:0];
    assign _3380 = 13'b0000000000000;
    assign _3377 = 10'b0000000000;
    assign _3378 = { _3377,
                     _3374 };
    assign _3379 = _3370 - _3378;
    always @* begin
        case (f_winner)
        0:
            _3354 = f_adjage0;
        1:
            _3354 = f_adjage1;
        2:
            _3354 = f_adjage2;
        default:
            _3354 = f_adjage3;
        endcase
    end
    assign _69 = _3354;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3374 <= _867;
        else
            _3374 <= _69;
    end
    assign _3375 = { _3377,
                     _3374 };
    assign _3360 = 13'b1111111111111;
    assign _3359 = _3357[12:0];
    assign _3355 = 16'b0001111111111111;
    assign _3358 = _3355 < _3357;
    assign _3361 = _3358 ? _3360 : _3359;
    assign _70 = _3361;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3370 <= _3380;
        else
            _3370 <= _70;
    end
    assign _3376 = _3370 < _3375;
    assign _3381 = _3376 ? _3380 : _3379;
    assign _3367 = 13'b0111111111111;
    assign _3382 = _3367 < _3381;
    assign _3385 = _3382 ? _3386 : _3383;
    assign _3362 = 16'b1111111111111111;
    assign _3363 = _3357 == _3362;
    assign _71 = _3363;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3366 <= _586;
        else
            _3366 <= _71;
    end
    assign _3387 = _3366 ? _3386 : _3385;
    assign _72 = _3387;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3452 <= _2850;
        else
            _3452 <= _72;
    end
    assign _3390 = _3357[11:0];
    always @* begin
        case (f_winner)
        0:
            _3356 = _1517;
        1:
            _3356 = _2074;
        2:
            _3356 = _2232;
        default:
            _3356 = _2390;
        endcase
    end
    always @* begin
        case (_3356)
        0:
            _3357 = f_clk0;
        1:
            _3357 = _1523;
        2:
            _3357 = _1526;
        default:
            _3357 = _1526;
        endcase
    end
    assign _3388 = 16'b0000111111111111;
    assign _3389 = _3388 < _3357;
    assign _3392 = _3389 ? _3386 : _3390;
    assign _73 = _3392;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3449 <= _2850;
        else
            _3449 <= _73;
    end
    assign _3453 = _3449 < _3452;
    assign _3454 = _3434 & _3453;
    assign _3455 = _3454 ? _3449 : _3452;
    assign _3446 = _94[23:12];
    assign _3456 = _3446 < _3455;
    assign _3457 = _3456 ? _3446 : _3455;
    assign _3445 = _3429 == _613;
    assign _3458 = _3445 ? _3455 : _3457;
    assign _3441 = _3439[7:0];
    assign _3436 = 2'b10;
    assign _3394 = _2619 == _2622;
    assign _3393 = _2611 & _2614;
    assign _3395 = _3393 & _3394;
    assign _74 = _3395;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3434 <= _586;
        else
            _3434 <= _74;
    end
    assign _3437 = _3434 ? _3436 : _2789;
    assign _3431 = 7'b0000000;
    assign _3438 = { _3431,
                     _3437 };
    assign _3429 = _94[31:24];
    assign _3430 = { gnd,
                     _3429 };
    assign _3439 = _3430 + _3438;
    assign _3440 = _3439[8:8];
    assign _3443 = _3440 ? _1325 : _3441;
    assign _3466 = { _3443,
                     _3458,
                     _3465 };
    assign _76 = host_cov_wdata;
    assign _3467 = _3100 ? _3466 : _76;
    assign _3469 = f_tw_v ? _3468 : _3467;
    always @(posedge _502) begin
        if (_3480)
            _3481[_3428] <= _3469;
    end
    assign _77 = _595;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3427 <= _613;
        else
            _3427 <= _77;
    end
    assign _78 = _2622;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3423 <= _613;
        else
            _3423 <= _78;
    end
    assign _2619 = { _2618,
                     f_winner };
    assign _79 = _2619;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2622 <= _613;
        else
            _2622 <= _79;
    end
    assign _81 = host_cov_addr;
    assign _3420 = _2614 ? _2622 : _81;
    assign _3396 = ~ _2614;
    assign _2610 = ~ f_tr_on;
    assign _2609 = _2532 & _152;
    assign _2611 = _2609 & _2610;
    assign _3397 = _2611 & _3396;
    assign _82 = _3397;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2614 <= _586;
        else
            _2614 <= _82;
    end
    assign _83 = _2614;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3100 <= _586;
        else
            _3100 <= _83;
    end
    assign _3424 = _3100 ? _3423 : _3420;
    assign _85 = host_trace_wrap;
    assign _3399 = _595 + _1329;
    assign _3400 = _584 ? _3399 : _595;
    assign _3402 = _540 ? _613 : _3400;
    assign _86 = _3402;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _595 <= _613;
        else
            _595 <= _86;
    end
    assign _3404 = _595 == _1325;
    assign _3406 = _3404 ? _588 : tr_full;
    assign _3407 = _584 ? _3406 : tr_full;
    assign _3409 = _540 ? _586 : _3407;
    assign _87 = _3409;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            tr_full <= _586;
        else
            tr_full <= _87;
    end
    assign _582 = ~ tr_full;
    assign _583 = _582 | _85;
    assign _575 = 24'b111111111111111111111111;
    assign _3412 = 24'b000000000000000000000001;
    assign _3411 = f_tr_gap + _3412;
    assign _3413 = _578 ? _3412 : _3411;
    assign _3414 = _550 ? _3413 : f_tr_gap;
    assign _88 = _3414;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tr_gap <= _3349;
        else
            f_tr_gap <= _88;
    end
    assign _576 = f_tr_gap == _575;
    assign _90 = host_trace_mask;
    assign _566 = f_chg_now & _90;
    assign _568 = _566 == _613;
    assign _569 = ~ _568;
    assign _554 = ~ f_tr_first;
    assign _555 = _550 & _554;
    assign _570 = _555 & _569;
    assign _3416 = _550 ? _586 : f_tr_first;
    assign _3418 = _540 ? _588 : _3416;
    assign _91 = _3418;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tr_first <= _586;
        else
            f_tr_first <= _91;
    end
    assign _571 = f_tr_first | _570;
    assign _577 = _571 | _576;
    assign _549 = ~ _548;
    assign _3419 = _540 ? _154 : f_tr_on;
    assign _92 = _3419;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tr_on <= _586;
        else
            f_tr_on <= _92;
    end
    assign _550 = f_tr_on & _549;
    assign _578 = _550 & _577;
    assign _584 = _578 & _583;
    assign _93 = _584;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tw_v <= _586;
        else
            f_tw_v <= _93;
    end
    assign _3428 = f_tw_v ? _3427 : _3424;
    assign _3482 = _3481[_3428];
    always @(posedge _502) begin
        if (_3489)
            _3490 <= _3482;
    end
    assign _94 = _3490;
    assign _3491 = ~ f_sweeping;
    assign _3492 = _548 & _3491;
    assign _3494 = _3492 ? _94 : _2834;
    assign _4015 = _3499 == _2761;
    assign _4016 = _3496 & _4015;
    assign _4013 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4017 <= _4013;
        else
            if (_4016)
                _4017 <= _115;
    end
    assign _4009 = _3499 == _3436;
    assign _4010 = _3496 & _4009;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4011 <= _4013;
        else
            if (_4010)
                _4011 <= _115;
    end
    assign _4003 = _3499 == _2789;
    assign _4004 = _3496 & _4003;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4005 <= _4013;
        else
            if (_4004)
                _4005 <= _115;
    end
    assign _3996 = 2'b00;
    assign _3501 = _3499 + _2789;
    assign _3502 = _3496 ? _3501 : _3499;
    assign _97 = _3502;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3499 <= _3996;
        else
            _3499 <= _97;
    end
    assign _3997 = _3499 == _3996;
    assign _3998 = _3496 & _3997;
    assign _3970 = _3860 - _3965;
    assign _3510 = 29'b00000000000000000000000000000;
    assign _3512 = 29'b00000000000000000000000000001;
    assign _3513 = ts_hi_m1_n - _3512;
    assign _3506 = ts_reg[2:0];
    assign _3508 = _3506 == _3140;
    assign _3514 = _3508 ? _3513 : ts_hi_m1_n;
    assign _98 = _3514;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            ts_hi_m1_n <= _3510;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3967 = ts_reg[31:3];
    assign _3532 = _3519 + _908;
    assign _3528 = _3519 == _3140;
    assign _3529 = ~ _3528;
    assign _3526 = _2019[0:0];
    assign _3530 = _3526 & _3529;
    assign _3533 = _3530 ? _3532 : _3519;
    assign _3523 = _2019[0:0];
    assign _3524 = ~ _3523;
    assign _3521 = f_changed[0:0];
    assign _3520 = f_chg_now[0:0];
    assign _3522 = _3520 & _3521;
    assign _3525 = _3522 & _3524;
    assign _3535 = _3525 ? _908 : _3533;
    assign _3516 = _546 == _2789;
    assign _3536 = _3516 ? _3535 : _3519;
    assign _99 = _3536;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3519 <= _867;
        else
            _3519 <= _99;
    end
    assign _3958 = _2019[0:0];
    assign _3960 = _3958 ? _3519 : _867;
    assign _3553 = _3540 + _908;
    assign _3549 = _3540 == _3140;
    assign _3550 = ~ _3549;
    assign _3547 = _2019[1:1];
    assign _3551 = _3547 & _3550;
    assign _3554 = _3551 ? _3553 : _3540;
    assign _3544 = _2019[1:1];
    assign _3545 = ~ _3544;
    assign _3542 = f_changed[1:1];
    assign _3541 = f_chg_now[1:1];
    assign _3543 = _3541 & _3542;
    assign _3546 = _3543 & _3545;
    assign _3556 = _3546 ? _908 : _3554;
    assign _3537 = _546 == _2789;
    assign _3557 = _3537 ? _3556 : _3540;
    assign _100 = _3557;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3540 <= _867;
        else
            _3540 <= _100;
    end
    assign _3955 = _2019[1:1];
    assign _3957 = _3955 ? _3540 : _867;
    assign _3961 = _3917 ? _3960 : _3957;
    assign _3574 = _3561 + _908;
    assign _3570 = _3561 == _3140;
    assign _3571 = ~ _3570;
    assign _3568 = _2019[2:2];
    assign _3572 = _3568 & _3571;
    assign _3575 = _3572 ? _3574 : _3561;
    assign _3565 = _2019[2:2];
    assign _3566 = ~ _3565;
    assign _3563 = f_changed[2:2];
    assign _3562 = f_chg_now[2:2];
    assign _3564 = _3562 & _3563;
    assign _3567 = _3564 & _3566;
    assign _3577 = _3567 ? _908 : _3575;
    assign _3558 = _546 == _2789;
    assign _3578 = _3558 ? _3577 : _3561;
    assign _101 = _3578;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3561 <= _867;
        else
            _3561 <= _101;
    end
    assign _3951 = _2019[2:2];
    assign _3953 = _3951 ? _3561 : _867;
    assign _3595 = _3582 + _908;
    assign _3591 = _3582 == _3140;
    assign _3592 = ~ _3591;
    assign _3589 = _2019[3:3];
    assign _3593 = _3589 & _3592;
    assign _3596 = _3593 ? _3595 : _3582;
    assign _3586 = _2019[3:3];
    assign _3587 = ~ _3586;
    assign _3584 = f_changed[3:3];
    assign _3583 = f_chg_now[3:3];
    assign _3585 = _3583 & _3584;
    assign _3588 = _3585 & _3587;
    assign _3598 = _3588 ? _908 : _3596;
    assign _3579 = _546 == _2789;
    assign _3599 = _3579 ? _3598 : _3582;
    assign _102 = _3599;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3582 <= _867;
        else
            _3582 <= _102;
    end
    assign _3948 = _2019[3:3];
    assign _3950 = _3948 ? _3582 : _867;
    assign _3954 = _3920 ? _3953 : _3950;
    assign _3962 = _3919 ? _3961 : _3954;
    assign _3616 = _3603 + _908;
    assign _3612 = _3603 == _3140;
    assign _3613 = ~ _3612;
    assign _3610 = _2019[4:4];
    assign _3614 = _3610 & _3613;
    assign _3617 = _3614 ? _3616 : _3603;
    assign _3607 = _2019[4:4];
    assign _3608 = ~ _3607;
    assign _3605 = f_changed[4:4];
    assign _3604 = f_chg_now[4:4];
    assign _3606 = _3604 & _3605;
    assign _3609 = _3606 & _3608;
    assign _3619 = _3609 ? _908 : _3617;
    assign _3600 = _546 == _2789;
    assign _3620 = _3600 ? _3619 : _3603;
    assign _103 = _3620;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3603 <= _867;
        else
            _3603 <= _103;
    end
    assign _3943 = _2019[4:4];
    assign _3945 = _3943 ? _3603 : _867;
    assign _3637 = _3624 + _908;
    assign _3633 = _3624 == _3140;
    assign _3634 = ~ _3633;
    assign _3631 = _2019[5:5];
    assign _3635 = _3631 & _3634;
    assign _3638 = _3635 ? _3637 : _3624;
    assign _3628 = _2019[5:5];
    assign _3629 = ~ _3628;
    assign _3626 = f_changed[5:5];
    assign _3625 = f_chg_now[5:5];
    assign _3627 = _3625 & _3626;
    assign _3630 = _3627 & _3629;
    assign _3640 = _3630 ? _908 : _3638;
    assign _3621 = _546 == _2789;
    assign _3641 = _3621 ? _3640 : _3624;
    assign _104 = _3641;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3624 <= _867;
        else
            _3624 <= _104;
    end
    assign _3940 = _2019[5:5];
    assign _3942 = _3940 ? _3624 : _867;
    assign _3946 = _3924 ? _3945 : _3942;
    assign _3658 = _3645 + _908;
    assign _3654 = _3645 == _3140;
    assign _3655 = ~ _3654;
    assign _3652 = _2019[6:6];
    assign _3656 = _3652 & _3655;
    assign _3659 = _3656 ? _3658 : _3645;
    assign _3649 = _2019[6:6];
    assign _3650 = ~ _3649;
    assign _3647 = f_changed[6:6];
    assign _3646 = f_chg_now[6:6];
    assign _3648 = _3646 & _3647;
    assign _3651 = _3648 & _3650;
    assign _3661 = _3651 ? _908 : _3659;
    assign _3642 = _546 == _2789;
    assign _3662 = _3642 ? _3661 : _3645;
    assign _105 = _3662;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3645 <= _867;
        else
            _3645 <= _105;
    end
    assign _3936 = _2019[6:6];
    assign _3938 = _3936 ? _3645 : _867;
    assign _3679 = _3666 + _908;
    assign _3675 = _3666 == _3140;
    assign _3676 = ~ _3675;
    assign _3673 = _2019[7:7];
    assign _3677 = _3673 & _3676;
    assign _3680 = _3677 ? _3679 : _3666;
    assign _3670 = _2019[7:7];
    assign _3671 = ~ _3670;
    assign _3668 = f_changed[7:7];
    assign _3667 = f_chg_now[7:7];
    assign _3669 = _3667 & _3668;
    assign _3672 = _3669 & _3671;
    assign _3682 = _3672 ? _908 : _3680;
    assign _3663 = _546 == _2789;
    assign _3683 = _3663 ? _3682 : _3666;
    assign _106 = _3683;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3666 <= _867;
        else
            _3666 <= _106;
    end
    assign _3933 = _2019[7:7];
    assign _3935 = _3933 ? _3666 : _867;
    assign _3939 = _3927 ? _3938 : _3935;
    assign _3947 = _3926 ? _3946 : _3939;
    assign _3963 = _3923 ? _3962 : _3947;
    assign _3928 = _2048[7:7];
    assign _3927 = _2048[6:6];
    assign _3929 = _3927 | _3928;
    assign _3925 = _2048[5:5];
    assign _3924 = _2048[4:4];
    assign _3926 = _3924 | _3925;
    assign _3930 = _3926 | _3929;
    assign _3921 = _2048[3:3];
    assign _3920 = _2048[2:2];
    assign _3922 = _3920 | _3921;
    assign _3918 = _2048[1:1];
    assign _3917 = _2048[0:0];
    assign _3919 = _3917 | _3918;
    assign _3923 = _3919 | _3922;
    assign _3931 = _3923 | _3930;
    assign _3964 = _3931 ? _3963 : _867;
    assign _3701 = _3688 + _908;
    assign _3697 = _3688 == _3140;
    assign _3698 = ~ _3697;
    assign _3695 = f_changed[0:0];
    assign _3699 = _3695 & _3698;
    assign _3702 = _3699 ? _3701 : _3688;
    assign _3692 = f_changed[0:0];
    assign _3693 = ~ _3692;
    assign _3691 = f_chg_now[0:0];
    assign _3694 = _3691 & _3693;
    assign _3704 = _3694 ? _908 : _3702;
    assign _3685 = _546 == _3436;
    assign _3690 = _3685 ? _867 : _3688;
    assign _3684 = _546 == _2789;
    assign _3705 = _3684 ? _3704 : _3690;
    assign _107 = _3705;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3688 <= _867;
        else
            _3688 <= _107;
    end
    assign _3906 = f_watch[0:0];
    assign _3905 = f_changed[0:0];
    assign _3907 = _3905 & _3906;
    assign _3909 = _3907 ? _3688 : _867;
    assign _3723 = _3710 + _908;
    assign _3719 = _3710 == _3140;
    assign _3720 = ~ _3719;
    assign _3717 = f_changed[1:1];
    assign _3721 = _3717 & _3720;
    assign _3724 = _3721 ? _3723 : _3710;
    assign _3714 = f_changed[1:1];
    assign _3715 = ~ _3714;
    assign _3713 = f_chg_now[1:1];
    assign _3716 = _3713 & _3715;
    assign _3726 = _3716 ? _908 : _3724;
    assign _3707 = _546 == _3436;
    assign _3712 = _3707 ? _867 : _3710;
    assign _3706 = _546 == _2789;
    assign _3727 = _3706 ? _3726 : _3712;
    assign _108 = _3727;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3710 <= _867;
        else
            _3710 <= _108;
    end
    assign _3901 = f_watch[1:1];
    assign _3900 = f_changed[1:1];
    assign _3902 = _3900 & _3901;
    assign _3904 = _3902 ? _3710 : _867;
    assign _3910 = _3904 < _3909;
    assign _3911 = _3910 ? _3909 : _3904;
    assign _3745 = _3732 + _908;
    assign _3741 = _3732 == _3140;
    assign _3742 = ~ _3741;
    assign _3739 = f_changed[2:2];
    assign _3743 = _3739 & _3742;
    assign _3746 = _3743 ? _3745 : _3732;
    assign _3736 = f_changed[2:2];
    assign _3737 = ~ _3736;
    assign _3735 = f_chg_now[2:2];
    assign _3738 = _3735 & _3737;
    assign _3748 = _3738 ? _908 : _3746;
    assign _3729 = _546 == _3436;
    assign _3734 = _3729 ? _867 : _3732;
    assign _3728 = _546 == _2789;
    assign _3749 = _3728 ? _3748 : _3734;
    assign _109 = _3749;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3732 <= _867;
        else
            _3732 <= _109;
    end
    assign _3894 = f_watch[2:2];
    assign _3893 = f_changed[2:2];
    assign _3895 = _3893 & _3894;
    assign _3897 = _3895 ? _3732 : _867;
    assign _3767 = _3754 + _908;
    assign _3763 = _3754 == _3140;
    assign _3764 = ~ _3763;
    assign _3761 = f_changed[3:3];
    assign _3765 = _3761 & _3764;
    assign _3768 = _3765 ? _3767 : _3754;
    assign _3758 = f_changed[3:3];
    assign _3759 = ~ _3758;
    assign _3757 = f_chg_now[3:3];
    assign _3760 = _3757 & _3759;
    assign _3770 = _3760 ? _908 : _3768;
    assign _3751 = _546 == _3436;
    assign _3756 = _3751 ? _867 : _3754;
    assign _3750 = _546 == _2789;
    assign _3771 = _3750 ? _3770 : _3756;
    assign _110 = _3771;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3754 <= _867;
        else
            _3754 <= _110;
    end
    assign _3889 = f_watch[3:3];
    assign _3888 = f_changed[3:3];
    assign _3890 = _3888 & _3889;
    assign _3892 = _3890 ? _3754 : _867;
    assign _3898 = _3892 < _3897;
    assign _3899 = _3898 ? _3897 : _3892;
    assign _3912 = _3899 < _3911;
    assign _3913 = _3912 ? _3911 : _3899;
    assign _3789 = _3776 + _908;
    assign _3785 = _3776 == _3140;
    assign _3786 = ~ _3785;
    assign _3783 = f_changed[4:4];
    assign _3787 = _3783 & _3786;
    assign _3790 = _3787 ? _3789 : _3776;
    assign _3780 = f_changed[4:4];
    assign _3781 = ~ _3780;
    assign _3779 = f_chg_now[4:4];
    assign _3782 = _3779 & _3781;
    assign _3792 = _3782 ? _908 : _3790;
    assign _3773 = _546 == _3436;
    assign _3778 = _3773 ? _867 : _3776;
    assign _3772 = _546 == _2789;
    assign _3793 = _3772 ? _3792 : _3778;
    assign _111 = _3793;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3776 <= _867;
        else
            _3776 <= _111;
    end
    assign _3880 = f_watch[4:4];
    assign _3879 = f_changed[4:4];
    assign _3881 = _3879 & _3880;
    assign _3883 = _3881 ? _3776 : _867;
    assign _3811 = _3798 + _908;
    assign _3807 = _3798 == _3140;
    assign _3808 = ~ _3807;
    assign _3805 = f_changed[5:5];
    assign _3809 = _3805 & _3808;
    assign _3812 = _3809 ? _3811 : _3798;
    assign _3802 = f_changed[5:5];
    assign _3803 = ~ _3802;
    assign _3801 = f_chg_now[5:5];
    assign _3804 = _3801 & _3803;
    assign _3814 = _3804 ? _908 : _3812;
    assign _3795 = _546 == _3436;
    assign _3800 = _3795 ? _867 : _3798;
    assign _3794 = _546 == _2789;
    assign _3815 = _3794 ? _3814 : _3800;
    assign _112 = _3815;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3798 <= _867;
        else
            _3798 <= _112;
    end
    assign _3875 = f_watch[5:5];
    assign _3874 = f_changed[5:5];
    assign _3876 = _3874 & _3875;
    assign _3878 = _3876 ? _3798 : _867;
    assign _3884 = _3878 < _3883;
    assign _3885 = _3884 ? _3883 : _3878;
    assign _3833 = _3820 + _908;
    assign _3829 = _3820 == _3140;
    assign _3830 = ~ _3829;
    assign _3827 = f_changed[6:6];
    assign _3831 = _3827 & _3830;
    assign _3834 = _3831 ? _3833 : _3820;
    assign _3824 = f_changed[6:6];
    assign _3825 = ~ _3824;
    assign _3823 = f_chg_now[6:6];
    assign _3826 = _3823 & _3825;
    assign _3836 = _3826 ? _908 : _3834;
    assign _3817 = _546 == _3436;
    assign _3822 = _3817 ? _867 : _3820;
    assign _3816 = _546 == _2789;
    assign _3837 = _3816 ? _3836 : _3822;
    assign _113 = _3837;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3820 <= _867;
        else
            _3820 <= _113;
    end
    assign _3868 = f_watch[6:6];
    assign _3867 = f_changed[6:6];
    assign _3869 = _3867 & _3868;
    assign _3871 = _3869 ? _3820 : _867;
    assign _3855 = _3842 + _908;
    assign _3851 = _3842 == _3140;
    assign _3852 = ~ _3851;
    assign _3849 = f_changed[7:7];
    assign _3853 = _3849 & _3852;
    assign _3856 = _3853 ? _3855 : _3842;
    assign _3846 = f_changed[7:7];
    assign _3847 = ~ _3846;
    assign _3845 = f_chg_now[7:7];
    assign _3848 = _3845 & _3847;
    assign _3858 = _3848 ? _908 : _3856;
    assign _3839 = _546 == _3436;
    assign _3844 = _3839 ? _867 : _3842;
    assign _3838 = _546 == _2789;
    assign _3859 = _3838 ? _3858 : _3844;
    assign _114 = _3859;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3842 <= _867;
        else
            _3842 <= _114;
    end
    assign _3863 = f_watch[7:7];
    assign _3862 = f_changed[7:7];
    assign _3864 = _3862 & _3863;
    assign _3866 = _3864 ? _3842 : _867;
    assign _3872 = _3866 < _3871;
    assign _3873 = _3872 ? _3871 : _3866;
    assign _3886 = _3873 < _3885;
    assign _3887 = _3886 ? _3885 : _3873;
    assign _3914 = _3887 < _3913;
    assign _3915 = _3914 ? _3913 : _3887;
    assign _3916 = f_unexp_now ? _3915 : _867;
    assign _3965 = f_amb_now ? _3964 : _3916;
    assign _3860 = ts_reg[2:0];
    assign _3966 = _3860 < _3965;
    assign _3969 = _3966 ? ts_hi_m1 : _3967;
    assign _3971 = { _3969,
                     _3970 };
    assign _3972 = { _3971,
                     _2618,
                     _2838,
                     f_pins_s };
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3975 <= _4013;
        else
            _3975 <= _3972;
    end
    assign _115 = _3975;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3999 <= _4013;
        else
            if (_3998)
                _3999 <= _115;
    end
    assign _3992 = _3990 + _2789;
    assign _3982 = _116 + _908;
    assign _3980 = _116 - _908;
    assign _3983 = _3496 ? _3982 : _3980;
    assign _2595 = _116 == _870;
    assign _3495 = ~ _2595;
    assign _3496 = _297 & _3495;
    assign _3978 = _3496 ^ _3977;
    assign _3984 = _3978 ? _3983 : _116;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3987 <= _867;
        else
            _3987 <= _3984;
    end
    assign _116 = _3987;
    assign _3343 = _116 == _867;
    assign _3976 = ~ _3343;
    assign _118 = host_vlog_pop;
    assign _3977 = _118 & _3976;
    assign _3993 = _3977 ? _3992 : _3990;
    assign _119 = _3993;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3990 <= _3996;
        else
            _3990 <= _119;
    end
    always @* begin
        case (_3990)
        0:
            _4018 = _3999;
        1:
            _4018 = _4005;
        2:
            _4018 = _4011;
        default:
            _4018 = _4017;
        endcase
    end
    assign _4230 = 5'b11111;
    assign _4231 = _122 == _4230;
    assign _4232 = _4024 & _4231;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4233 <= _613;
        else
            if (_4232)
                _4233 <= _300;
    end
    assign _4224 = 5'b11110;
    assign _4225 = _122 == _4224;
    assign _4226 = _4024 & _4225;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4227 <= _613;
        else
            if (_4226)
                _4227 <= _300;
    end
    assign _4218 = 5'b11101;
    assign _4219 = _122 == _4218;
    assign _4220 = _4024 & _4219;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4221 <= _613;
        else
            if (_4220)
                _4221 <= _300;
    end
    assign _4212 = 5'b11100;
    assign _4213 = _122 == _4212;
    assign _4214 = _4024 & _4213;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4215 <= _613;
        else
            if (_4214)
                _4215 <= _300;
    end
    assign _4206 = 5'b11011;
    assign _4207 = _122 == _4206;
    assign _4208 = _4024 & _4207;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4209 <= _613;
        else
            if (_4208)
                _4209 <= _300;
    end
    assign _4200 = 5'b11010;
    assign _4201 = _122 == _4200;
    assign _4202 = _4024 & _4201;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4203 <= _613;
        else
            if (_4202)
                _4203 <= _300;
    end
    assign _4194 = 5'b11001;
    assign _4195 = _122 == _4194;
    assign _4196 = _4024 & _4195;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4197 <= _613;
        else
            if (_4196)
                _4197 <= _300;
    end
    assign _4188 = 5'b11000;
    assign _4189 = _122 == _4188;
    assign _4190 = _4024 & _4189;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4191 <= _613;
        else
            if (_4190)
                _4191 <= _300;
    end
    assign _4182 = 5'b10111;
    assign _4183 = _122 == _4182;
    assign _4184 = _4024 & _4183;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4185 <= _613;
        else
            if (_4184)
                _4185 <= _300;
    end
    assign _4176 = 5'b10110;
    assign _4177 = _122 == _4176;
    assign _4178 = _4024 & _4177;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4179 <= _613;
        else
            if (_4178)
                _4179 <= _300;
    end
    assign _4170 = 5'b10101;
    assign _4171 = _122 == _4170;
    assign _4172 = _4024 & _4171;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4173 <= _613;
        else
            if (_4172)
                _4173 <= _300;
    end
    assign _4164 = 5'b10100;
    assign _4165 = _122 == _4164;
    assign _4166 = _4024 & _4165;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4167 <= _613;
        else
            if (_4166)
                _4167 <= _300;
    end
    assign _4158 = 5'b10011;
    assign _4159 = _122 == _4158;
    assign _4160 = _4024 & _4159;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4161 <= _613;
        else
            if (_4160)
                _4161 <= _300;
    end
    assign _4152 = 5'b10010;
    assign _4153 = _122 == _4152;
    assign _4154 = _4024 & _4153;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4155 <= _613;
        else
            if (_4154)
                _4155 <= _300;
    end
    assign _4146 = 5'b10001;
    assign _4147 = _122 == _4146;
    assign _4148 = _4024 & _4147;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4149 <= _613;
        else
            if (_4148)
                _4149 <= _300;
    end
    assign _4140 = 5'b10000;
    assign _4141 = _122 == _4140;
    assign _4142 = _4024 & _4141;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4143 <= _613;
        else
            if (_4142)
                _4143 <= _300;
    end
    assign _4134 = 5'b01111;
    assign _4135 = _122 == _4134;
    assign _4136 = _4024 & _4135;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4137 <= _613;
        else
            if (_4136)
                _4137 <= _300;
    end
    assign _4128 = 5'b01110;
    assign _4129 = _122 == _4128;
    assign _4130 = _4024 & _4129;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4131 <= _613;
        else
            if (_4130)
                _4131 <= _300;
    end
    assign _4122 = 5'b01101;
    assign _4123 = _122 == _4122;
    assign _4124 = _4024 & _4123;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4125 <= _613;
        else
            if (_4124)
                _4125 <= _300;
    end
    assign _4116 = 5'b01100;
    assign _4117 = _122 == _4116;
    assign _4118 = _4024 & _4117;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4119 <= _613;
        else
            if (_4118)
                _4119 <= _300;
    end
    assign _4110 = 5'b01011;
    assign _4111 = _122 == _4110;
    assign _4112 = _4024 & _4111;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4113 <= _613;
        else
            if (_4112)
                _4113 <= _300;
    end
    assign _4104 = 5'b01010;
    assign _4105 = _122 == _4104;
    assign _4106 = _4024 & _4105;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4107 <= _613;
        else
            if (_4106)
                _4107 <= _300;
    end
    assign _4098 = 5'b01001;
    assign _4099 = _122 == _4098;
    assign _4100 = _4024 & _4099;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4101 <= _613;
        else
            if (_4100)
                _4101 <= _300;
    end
    assign _4092 = 5'b01000;
    assign _4093 = _122 == _4092;
    assign _4094 = _4024 & _4093;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4095 <= _613;
        else
            if (_4094)
                _4095 <= _300;
    end
    assign _4086 = 5'b00111;
    assign _4087 = _122 == _4086;
    assign _4088 = _4024 & _4087;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4089 <= _613;
        else
            if (_4088)
                _4089 <= _300;
    end
    assign _4080 = 5'b00110;
    assign _4081 = _122 == _4080;
    assign _4082 = _4024 & _4081;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4083 <= _613;
        else
            if (_4082)
                _4083 <= _300;
    end
    assign _4074 = 5'b00101;
    assign _4075 = _122 == _4074;
    assign _4076 = _4024 & _4075;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4077 <= _613;
        else
            if (_4076)
                _4077 <= _300;
    end
    assign _4068 = 5'b00100;
    assign _4069 = _122 == _4068;
    assign _4070 = _4024 & _4069;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4071 <= _613;
        else
            if (_4070)
                _4071 <= _300;
    end
    assign _4062 = 5'b00011;
    assign _4063 = _122 == _4062;
    assign _4064 = _4024 & _4063;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4065 <= _613;
        else
            if (_4064)
                _4065 <= _300;
    end
    assign _4056 = 5'b00010;
    assign _4057 = _122 == _4056;
    assign _4058 = _4024 & _4057;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4059 <= _613;
        else
            if (_4058)
                _4059 <= _300;
    end
    assign _4051 = _122 == _3332;
    assign _4052 = _4024 & _4051;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4053 <= _613;
        else
            if (_4052)
                _4053 <= _300;
    end
    assign _4031 = f_rx_rc[4:0];
    assign _4032 = _4030 + _4031;
    assign _4026 = _122 + _3332;
    assign _4027 = _4024 ? _4026 : _122;
    assign _4033 = _298 ? _4032 : _4027;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4036 <= _3330;
        else
            _4036 <= _4033;
    end
    assign _122 = _4036;
    assign _4045 = _122 == _3330;
    assign _4046 = _4024 & _4045;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4047 <= _613;
        else
            if (_4046)
                _4047 <= _300;
    end
    assign _4040 = _4030 + _3332;
    assign _4041 = _4038 ? _4040 : _4030;
    assign _123 = _4041;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4030 <= _3330;
        else
            _4030 <= _123;
    end
    always @* begin
        case (_4030)
        0:
            _4234 = _4047;
        1:
            _4234 = _4053;
        2:
            _4234 = _4059;
        3:
            _4234 = _4065;
        4:
            _4234 = _4071;
        5:
            _4234 = _4077;
        6:
            _4234 = _4083;
        7:
            _4234 = _4089;
        8:
            _4234 = _4095;
        9:
            _4234 = _4101;
        10:
            _4234 = _4107;
        11:
            _4234 = _4113;
        12:
            _4234 = _4119;
        13:
            _4234 = _4125;
        14:
            _4234 = _4131;
        15:
            _4234 = _4137;
        16:
            _4234 = _4143;
        17:
            _4234 = _4149;
        18:
            _4234 = _4155;
        19:
            _4234 = _4161;
        20:
            _4234 = _4167;
        21:
            _4234 = _4173;
        22:
            _4234 = _4179;
        23:
            _4234 = _4185;
        24:
            _4234 = _4191;
        25:
            _4234 = _4197;
        26:
            _4234 = _4203;
        27:
            _4234 = _4209;
        28:
            _4234 = _4215;
        29:
            _4234 = _4221;
        30:
            _4234 = _4227;
        default:
            _4234 = _4233;
        endcase
    end
    assign _4235 = 32'b00000000000000000000000000000001;
    assign _4236 = ts_reg + _4235;
    assign _127 = _4236;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            ts_reg <= _2834;
        else
            ts_reg <= _127;
    end
    assign _2836 = { _2819,
                     f_unexp_now };
    assign _2838 = f_amb_now ? _3996 : _2836;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2841 <= _3996;
        else
            _2841 <= _2838;
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2831 <= _586;
        else
            _2831 <= f_viol_now;
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2844 <= _3996;
        else
            _2844 <= f_winner;
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2805 <= _586;
        else
            _2805 <= _2532;
    end
    assign _4237 = _1554[60:60];
    assign _4238 = f_in_eval & _4237;
    assign _4239 = ~ _548;
    assign _4307 = _140 & _2750;
    assign _4308 = ~ _4307;
    assign _4258 = _1554[23:16];
    assign _4256 = _2042[86:79];
    assign _4255 = _2036[86:79];
    assign _4254 = _2030[86:79];
    assign _4253 = _1490[86:79];
    always @* begin
        case (f_winner)
        0:
            _4257 = _4253;
        1:
            _4257 = _4254;
        2:
            _4257 = _4255;
        default:
            _4257 = _4256;
        endcase
    end
    assign _4259 = f_entry_now ? _4258 : _4257;
    assign _4260 = _4259 & f_a_mask;
    assign _4251 = ~ f_a_mask;
    assign _4252 = f_poe & _4251;
    assign _4261 = _4252 | _4260;
    assign _4301 = _4261 | _4300;
    assign _4302 = _4243 ? _4301 : f_poe;
    assign _4304 = _509 ? _613 : _4302;
    assign _4306 = _540 ? _613 : _4304;
    assign _137 = _4306;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_poe <= _613;
        else
            f_poe <= _137;
    end
    assign _4309 = f_poe & _4308;
    assign _140 = host_open_drain;
    assign _7026 = ~ _140;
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
    assign _2740 = f_pout[0:0];
    assign _2739 = _519[2:0];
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
    assign _2738 = _521[0:0];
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
    assign _2728 = f_pout[1:1];
    assign _2727 = _519[5:3];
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
    assign _2726 = _521[1:1];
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
    assign _2716 = f_pout[2:2];
    assign _2715 = _519[8:6];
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
    assign _2714 = _521[2:2];
    assign _2725 = _2714 ? _2724 : _2723;
    always @* begin
        case (_2703)
        0:
            _2712 = f_lane0_ck;
        1:
            _2712 = f_lane1_ck;
        default:
            _2712 = _2704;
        endcase
    end
    assign _2710 = f_lane1_out & _2704;
    assign _2709 = ~ f_lane1_out;
    assign _2707 = ~ f_lane0_out;
    assign _2708 = _2707 & _2704;
    assign _2706 = f_lane0_out & _2704;
    assign _2705 = ~ f_lane0_out;
    assign _2704 = f_pout[3:3];
    assign _2703 = _519[11:9];
    always @* begin
        case (_2703)
        0:
            _2711 = _2704;
        1:
            _2711 = f_lane0_out;
        2:
            _2711 = _2705;
        3:
            _2711 = _2706;
        4:
            _2711 = _2708;
        5:
            _2711 = f_lane1_out;
        6:
            _2711 = _2709;
        default:
            _2711 = _2710;
        endcase
    end
    assign _2702 = _521[3:3];
    assign _2713 = _2702 ? _2712 : _2711;
    always @* begin
        case (_2691)
        0:
            _2700 = f_lane0_ck;
        1:
            _2700 = f_lane1_ck;
        default:
            _2700 = _2692;
        endcase
    end
    assign _2698 = f_lane1_out & _2692;
    assign _2697 = ~ f_lane1_out;
    assign _2695 = ~ f_lane0_out;
    assign _2696 = _2695 & _2692;
    assign _2694 = f_lane0_out & _2692;
    assign _2693 = ~ f_lane0_out;
    assign _2692 = f_pout[4:4];
    assign _2691 = _519[14:12];
    always @* begin
        case (_2691)
        0:
            _2699 = _2692;
        1:
            _2699 = f_lane0_out;
        2:
            _2699 = _2693;
        3:
            _2699 = _2694;
        4:
            _2699 = _2696;
        5:
            _2699 = f_lane1_out;
        6:
            _2699 = _2697;
        default:
            _2699 = _2698;
        endcase
    end
    assign _2690 = _521[4:4];
    assign _2701 = _2690 ? _2700 : _2699;
    always @* begin
        case (_2679)
        0:
            _2688 = f_lane0_ck;
        1:
            _2688 = f_lane1_ck;
        default:
            _2688 = _2680;
        endcase
    end
    assign _2686 = f_lane1_out & _2680;
    assign _2685 = ~ f_lane1_out;
    assign _2683 = ~ f_lane0_out;
    assign _2684 = _2683 & _2680;
    assign _2682 = f_lane0_out & _2680;
    assign _2681 = ~ f_lane0_out;
    assign _2680 = f_pout[5:5];
    assign _2679 = _519[17:15];
    always @* begin
        case (_2679)
        0:
            _2687 = _2680;
        1:
            _2687 = f_lane0_out;
        2:
            _2687 = _2681;
        3:
            _2687 = _2682;
        4:
            _2687 = _2684;
        5:
            _2687 = f_lane1_out;
        6:
            _2687 = _2685;
        default:
            _2687 = _2686;
        endcase
    end
    assign _2678 = _521[5:5];
    assign _2689 = _2678 ? _2688 : _2687;
    always @* begin
        case (_2667)
        0:
            _2676 = f_lane0_ck;
        1:
            _2676 = f_lane1_ck;
        default:
            _2676 = _2668;
        endcase
    end
    assign _2674 = f_lane1_out & _2668;
    assign _2673 = ~ f_lane1_out;
    assign _2671 = ~ f_lane0_out;
    assign _2672 = _2671 & _2668;
    assign _2670 = f_lane0_out & _2668;
    assign _2669 = ~ f_lane0_out;
    assign _2668 = f_pout[6:6];
    assign _2667 = _519[20:18];
    always @* begin
        case (_2667)
        0:
            _2675 = _2668;
        1:
            _2675 = f_lane0_out;
        2:
            _2675 = _2669;
        3:
            _2675 = _2670;
        4:
            _2675 = _2672;
        5:
            _2675 = f_lane1_out;
        6:
            _2675 = _2673;
        default:
            _2675 = _2674;
        endcase
    end
    assign _2666 = _521[6:6];
    assign _2677 = _2666 ? _2676 : _2675;
    assign _4328 = _1409 & _142;
    assign _142 = host_lane1_cpha;
    assign _4326 = ~ _142;
    assign _4327 = f_strobe1 ? _4326 : _2662;
    assign _4329 = _4317 ? _4328 : _4327;
    assign _4331 = _4312 ? _586 : _4329;
    assign _143 = _4331;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2662 <= _586;
        else
            _2662 <= _143;
    end
    assign _145 = host_lane1_cpol;
    assign f_lane1_ck = _145 ^ _2662;
    assign _4350 = _1281 & _147;
    assign _147 = host_lane0_cpha;
    assign _4348 = ~ _147;
    assign _4349 = f_strobe0 ? _4348 : _2658;
    assign _4351 = _4339 ? _4350 : _4349;
    assign _4353 = _4334 ? _586 : _4351;
    assign _148 = _4353;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2658 <= _586;
        else
            _2658 <= _148;
    end
    assign _150 = host_lane0_cpol;
    assign f_lane0_ck = _150 ^ _2658;
    always @* begin
        case (_2644)
        0:
            _2664 = f_lane0_ck;
        1:
            _2664 = f_lane1_ck;
        default:
            _2664 = _2648;
        endcase
    end
    assign _2654 = f_lane1_out & _2648;
    assign _2653 = ~ f_lane1_out;
    assign _2651 = ~ f_lane0_out;
    assign _2652 = _2651 & _2648;
    assign _2650 = f_lane0_out & _2648;
    assign _2649 = ~ f_lane0_out;
    assign _7017 = _7016[3:0];
    assign _7019 = { _7017,
                     _2752 };
    assign _7013 = _7012[5:0];
    assign _7015 = { _7013,
                     _3996 };
    assign _7009 = f_tx_sr[6:0];
    assign _7011 = { _7009,
                     _586 };
    assign _7008 = f_w_tx_pin[0:0];
    assign _7012 = _7008 ? _7011 : f_tx_sr;
    assign _7007 = f_w_tx_pin[1:1];
    assign _7016 = _7007 ? _7015 : _7012;
    assign _7006 = f_w_tx_pin[2:2];
    assign _7020 = _7006 ? _7019 : _7016;
    assign _7021 = _7020 & _4300;
    assign _4296 = _4295[3:0];
    assign _4298 = { _4296,
                     _2752 };
    assign _4292 = _4291[5:0];
    assign _4294 = { _4292,
                     _3996 };
    assign _4288 = _4287[6:0];
    assign _4290 = { _4288,
                     _586 };
    assign _4285 = 8'b00001111;
    assign _4284 = 8'b00000011;
    always @* begin
        case (_4282)
        0:
            _4287 = _1329;
        1:
            _4287 = _4284;
        2:
            _4287 = _4285;
        default:
            _4287 = _1325;
        endcase
    end
    assign _4277 = f_w_tx_pin[0:0];
    assign _4291 = _4277 ? _4290 : _4287;
    assign _4276 = f_w_tx_pin[1:1];
    assign _4295 = _4276 ? _4294 : _4291;
    assign _4275 = f_w_tx_pin[2:2];
    assign _4299 = _4275 ? _4298 : _4295;
    assign _4262 = ~ f_entry_now;
    assign f_a_tx_en = _4262 & _4267;
    assign _4300 = f_a_tx_en ? _4299 : _613;
    assign _7004 = ~ _4300;
    assign _7000 = _1554[15:8];
    assign _6998 = _2042[78:71];
    assign _6997 = _2036[78:71];
    assign _6996 = _2030[78:71];
    assign _6995 = _1490[78:71];
    always @* begin
        case (f_winner)
        0:
            _6999 = _6995;
        1:
            _6999 = _6996;
        2:
            _6999 = _6997;
        default:
            _6999 = _6998;
        endcase
    end
    assign _7001 = f_entry_now ? _7000 : _6999;
    assign _7002 = _7001 & f_a_mask;
    assign _4249 = _1554[7:0];
    assign _4247 = _2042[70:63];
    assign _4246 = _2036[70:63];
    assign _4245 = _2030[70:63];
    assign _4244 = _1490[70:63];
    always @* begin
        case (f_winner)
        0:
            _4248 = _4244;
        1:
            _4248 = _4245;
        2:
            _4248 = _4246;
        default:
            _4248 = _4247;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4249 : _4248;
    assign _6993 = ~ f_a_mask;
    assign _6994 = f_pout & _6993;
    assign _7003 = _6994 | _7002;
    assign _7005 = _7003 & _7004;
    assign _7022 = _7005 | _7021;
    assign _4241 = _1971 == _3996;
    assign f_drive = _4241 | _1973;
    assign _4243 = f_act_en & f_drive;
    assign _7023 = _4243 ? _7022 : f_pout;
    assign _152 = host_cover_en;
    assign _154 = host_trace_en;
    assign _538 = _154 & _152;
    assign _539 = ~ _538;
    assign _534 = { gnd,
                    _233 };
    assign _535 = _534 < _532;
    assign _529 = { gnd,
                    _231 };
    assign _533 = _529 < _532;
    assign _536 = _533 & _535;
    assign _156 = host_crc_expect;
    assign _6986 = 32'b11111111111111111111111111111111;
    assign _4468 = 32'b11101101101110001000001100100000;
    assign _4466 = _4460[31:1];
    assign _4467 = { _586,
                     _4466 };
    assign _4469 = _4467 ^ _4468;
    assign _4463 = _4460[31:1];
    assign _4464 = { _586,
                     _4463 };
    assign _4456 = _4450[31:1];
    assign _4457 = { _586,
                     _4456 };
    assign _4459 = _4457 ^ _4468;
    assign _4453 = _4450[31:1];
    assign _4454 = { _586,
                     _4453 };
    assign _4446 = _4440[31:1];
    assign _4447 = { _586,
                     _4446 };
    assign _4449 = _4447 ^ _4468;
    assign _4443 = _4440[31:1];
    assign _4444 = { _586,
                     _4443 };
    assign _4436 = _4430[31:1];
    assign _4437 = { _586,
                     _4436 };
    assign _4439 = _4437 ^ _4468;
    assign _4433 = _4430[31:1];
    assign _4434 = { _586,
                     _4433 };
    assign _4426 = _4420[31:1];
    assign _4427 = { _586,
                     _4426 };
    assign _4429 = _4427 ^ _4468;
    assign _4423 = _4420[31:1];
    assign _4424 = { _586,
                     _4423 };
    assign _4416 = _4410[31:1];
    assign _4417 = { _586,
                     _4416 };
    assign _4419 = _4417 ^ _4468;
    assign _4413 = _4410[31:1];
    assign _4414 = { _586,
                     _4413 };
    assign _4406 = _4400[31:1];
    assign _4407 = { _586,
                     _4406 };
    assign _4409 = _4407 ^ _4468;
    assign _4403 = _4400[31:1];
    assign _4404 = { _586,
                     _4403 };
    assign _4396 = _4390[31:1];
    assign _4397 = { _586,
                     _4396 };
    assign _4399 = _4397 ^ _4468;
    assign _4393 = _4390[31:1];
    assign _4394 = { _586,
                     _4393 };
    assign _4387 = _488[127:120];
    assign _4386 = _488[119:112];
    assign _4385 = _488[111:104];
    assign _4384 = _488[103:96];
    assign _4383 = _488[95:88];
    assign _4382 = _488[87:80];
    assign _4381 = _488[79:72];
    assign _4380 = _488[71:64];
    assign _4379 = _488[63:56];
    assign _4378 = _488[55:48];
    assign _4377 = _488[47:40];
    assign _4376 = _488[39:32];
    assign _4375 = _488[31:24];
    assign _4374 = _488[23:16];
    assign _4373 = _488[15:8];
    assign _4372 = _488[7:0];
    assign _4370 = 4'b0001;
    assign _4369 = f_sw_cnt[3:0];
    assign _4371 = _4369 - _4370;
    always @* begin
        case (_4371)
        0:
            _4388 = _4372;
        1:
            _4388 = _4373;
        2:
            _4388 = _4374;
        3:
            _4388 = _4375;
        4:
            _4388 = _4376;
        5:
            _4388 = _4377;
        6:
            _4388 = _4378;
        7:
            _4388 = _4379;
        8:
            _4388 = _4380;
        9:
            _4388 = _4381;
        10:
            _4388 = _4382;
        11:
            _4388 = _4383;
        12:
            _4388 = _4384;
        13:
            _4388 = _4385;
        14:
            _4388 = _4386;
        default:
            _4388 = _4387;
        endcase
    end
    assign _4389 = { _3349,
                     _4388 };
    assign _4366 = f_sw_cnt == _3380;
    assign _4367 = ~ _4366;
    assign _4471 = _4367 ? _4470 : _4361;
    assign _4361 = _4356 ? _6986 : _4359;
    assign _4472 = f_sweeping ? _4471 : _4361;
    assign _157 = _4472;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4359 <= _6986;
        else
            _4359 <= _157;
    end
    assign _4390 = _4359 ^ _4389;
    assign _4391 = _4390[0:0];
    assign _4400 = _4391 ? _4399 : _4394;
    assign _4401 = _4400[0:0];
    assign _4410 = _4401 ? _4409 : _4404;
    assign _4411 = _4410[0:0];
    assign _4420 = _4411 ? _4419 : _4414;
    assign _4421 = _4420[0:0];
    assign _4430 = _4421 ? _4429 : _4424;
    assign _4431 = _4430[0:0];
    assign _4440 = _4431 ? _4439 : _4434;
    assign _4441 = _4440[0:0];
    assign _4450 = _4441 ? _4449 : _4444;
    assign _4451 = _4450[0:0];
    assign _4460 = _4451 ? _4459 : _4454;
    assign _4461 = _4460[0:0];
    assign _4470 = _4461 ? _4469 : _4464;
    assign _6987 = _4470 ^ _6986;
    assign f_sw_match = _6987 == _156;
    assign _6989 = f_sw_last ? f_sw_match : _6985;
    assign _6991 = _6973 ? _586 : _6989;
    assign _6980 = f_store_we | _159;
    assign _6981 = _6980 | f_spec_we;
    assign _6983 = _6981 ? _586 : f_image_valid;
    assign _6985 = _4356 ? _586 : _6983;
    assign f_sw_last = f_sw_cnt == _3132;
    assign _6976 = f_sw_last ? _586 : _6969;
    assign _159 = host_crc_expect_we;
    assign _6970 = _516 | _487;
    assign _6971 = _6970 | _159;
    assign _6972 = _6971 | f_spec_we;
    assign _6973 = f_sweeping & _6972;
    assign _6978 = _6973 ? _586 : _6976;
    assign _4355 = ~ f_sweeping;
    assign _6962 = f_entry_now ? _3436 : _546;
    assign _6958 = _5463 ? _2789 : _546;
    assign _6949 = f_policy == _2761;
    assign _6951 = _6949 ? _3996 : _546;
    assign _6948 = f_policy == _3436;
    assign _6953 = _6948 ? _2789 : _6951;
    assign _6947 = f_policy == _3996;
    assign _6955 = _6947 ? _3996 : _6953;
    assign _6956 = f_viol_now ? _6955 : _546;
    assign _2527 = f_chgmask3 & f_multi_eff;
    assign _2529 = _2527 == _613;
    assign _2520 = _2472 == _3362;
    assign _2515 = 16'b0000000000000000;
    assign _2516 = _2472 == _2515;
    assign _2517 = _2516 & _2497;
    assign _2514 = _2394 == _2468;
    assign _2518 = _2514 | _2517;
    assign _2521 = _2393 ? _2520 : _2518;
    assign _2511 = _2000[3:0];
    assign _2513 = _2511 == _2752;
    assign _2522 = _2513 | _2521;
    assign _2509 = _2472 == _3362;
    assign _2505 = _2472 == _2515;
    assign _2506 = _2505 & _2497;
    assign _2503 = _2394 == _2468;
    assign _2507 = _2503 | _2506;
    assign _2510 = _2393 ? _2509 : _2507;
    assign _2501 = _2454 == _3362;
    assign _2496 = { _3380,
                     f_adjage3 };
    assign _2497 = _2391 < _2496;
    assign _2491 = _2454 == _2515;
    assign _2498 = _2491 & _2497;
    assign _2489 = _2394 == _2451;
    assign _2499 = _2489 | _2498;
    assign _2502 = _2393 ? _2501 : _2499;
    assign _2488 = _2042[104:103];
    always @* begin
        case (_2488)
        0:
            _2523 = vdd;
        1:
            _2523 = _2502;
        2:
            _2523 = _2510;
        default:
            _2523 = _2522;
        endcase
    end
    assign _2487 = ~ _1973;
    assign _2524 = _2487 | _2523;
    assign _2480 = _2042[62:62];
    assign _2479 = _2477 == _2752;
    assign _2481 = _2479 & _2480;
    assign _2482 = _2481 & f_tx_last;
    assign _2483 = ~ _2482;
    assign _2477 = _2042[61:58];
    always @* begin
        case (_2477)
        0:
            _2484 = _2483;
        1:
            _2484 = _1886;
        2:
            _2484 = _1890;
        3:
            _2484 = _1894;
        4:
            _2484 = f_tx_empty;
        5:
            _2484 = _1304;
        6:
            _2484 = f_flag6;
        7:
            _2484 = f_match_a;
        8:
            _2484 = _684;
        9:
            _2484 = _1200;
        10:
            _2484 = _1203;
        11:
            _2484 = _1206;
        12:
            _2484 = _963;
        13:
            _2484 = f_flag13;
        14:
            _2484 = _1960;
        default:
            _2484 = f_flag15;
        endcase
    end
    assign _2485 = _2484 ^ _2480;
    assign _2472 = _2042[57:42];
    assign _2474 = _2472 == _3362;
    assign _2467 = 17'b00000000000000000;
    assign _2462 = _488[73:58];
    assign _2461 = _1479[73:58];
    assign _2459 = f_beat == _870;
    assign _2460 = f_in_fetch & _2459;
    assign _2463 = _2460 ? _2462 : _2461;
    assign _2464 = { gnd,
                     _2463 };
    assign _2465 = _2464 + _2447;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2468 <= _2467;
        else
            _2468 <= _2465;
    end
    assign _2469 = _2468 < _2394;
    assign _2470 = ~ _2469;
    assign _2454 = _2042[41:26];
    assign _2456 = _2454 == _2515;
    assign _2402 = 14'b00000000000000;
    assign _2447 = { _2402,
                     _2446 };
    assign _2399 = _488[57:42];
    assign _2398 = _1479[57:42];
    assign _2396 = f_beat == _870;
    assign _2397 = f_in_fetch & _2396;
    assign _2400 = _2397 ? _2399 : _2398;
    assign _2401 = { gnd,
                     _2400 };
    assign _2448 = _2401 + _2447;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2451 <= _2467;
        else
            _2451 <= _2448;
    end
    assign _2394 = { gnd,
                     _2391 };
    assign _2452 = _2394 < _2451;
    assign _2453 = ~ _2452;
    assign _2457 = _2453 | _2456;
    assign _2471 = _2457 & _2470;
    assign _2390 = _2042[25:24];
    always @* begin
        case (_2390)
        0:
            _2391 = f_clk0;
        1:
            _2391 = _1523;
        2:
            _2391 = _1526;
        default:
            _2391 = _1526;
        endcase
    end
    assign _2393 = _2391 == _3362;
    assign _2475 = _2393 ? _2474 : _2471;
    assign _2384 = f_changed_all & f_chgmask3;
    assign _2386 = _2384 == _613;
    assign _2387 = ~ _2386;
    assign _2383 = f_chgmask3 == _613;
    assign _2388 = _2383 | _2387;
    assign _2377 = _2042[7:0];
    assign _2375 = _2042[15:8];
    assign _2376 = f_pins_s ^ _2375;
    assign _2378 = _2376 & _2377;
    assign _2380 = _2378 == _613;
    assign _2381 = f_valid3 & _2380;
    assign _2389 = _2381 & _2388;
    assign _2476 = _2389 & _2475;
    assign _2486 = _2476 & _2485;
    assign _2525 = _2486 & _2524;
    assign _2526 = f_in_eval & _2525;
    assign _2530 = _2526 & _2529;
    assign f_fire3 = _2530 & _2057;
    assign _2022 = f_chgmask0 & f_multi_eff;
    assign _2024 = _2022 == _613;
    assign _2010 = _1870 == _3362;
    assign _2006 = _1870 == _2515;
    assign _2007 = _2006 & _1984;
    assign _2004 = _1530 == _1866;
    assign _2008 = _2004 | _2007;
    assign _2011 = _1529 ? _2010 : _2008;
    assign _2001 = _2000[3:0];
    assign _2003 = _2001 == _2752;
    assign _2012 = _2003 | _2011;
    assign _1996 = _1870 == _3362;
    assign _1992 = _1870 == _2515;
    assign _1993 = _1992 & _1984;
    assign _1990 = _1530 == _1866;
    assign _1994 = _1990 | _1993;
    assign _1997 = _1529 ? _1996 : _1994;
    assign _1988 = _1852 == _3362;
    assign _1983 = { _3380,
                     f_adjage0 };
    assign _1984 = _1527 < _1983;
    assign _1978 = _1852 == _2515;
    assign _1985 = _1978 & _1984;
    assign _1976 = _1530 == _1849;
    assign _1986 = _1976 | _1985;
    assign _1989 = _1529 ? _1988 : _1986;
    assign _1975 = _1490[104:103];
    always @* begin
        case (_1975)
        0:
            _2013 = vdd;
        1:
            _2013 = _1989;
        2:
            _2013 = _1997;
        default:
            _2013 = _2012;
        endcase
    end
    assign _1974 = ~ _1973;
    assign _2014 = _1974 | _2013;
    assign _1878 = _1490[62:62];
    assign _1877 = _1875 == _2752;
    assign _1879 = _1877 & _1878;
    assign _1883 = _1879 & f_tx_last;
    assign _1884 = ~ _1883;
    assign _1875 = _1490[61:58];
    always @* begin
        case (_1875)
        0:
            _1966 = _1884;
        1:
            _1966 = _1886;
        2:
            _1966 = _1890;
        3:
            _1966 = _1894;
        4:
            _1966 = f_tx_empty;
        5:
            _1966 = _1304;
        6:
            _1966 = f_flag6;
        7:
            _1966 = f_match_a;
        8:
            _1966 = _684;
        9:
            _1966 = _1200;
        10:
            _1966 = _1203;
        11:
            _1966 = _1206;
        12:
            _1966 = _963;
        13:
            _1966 = f_flag13;
        14:
            _1966 = _1960;
        default:
            _1966 = f_flag15;
        endcase
    end
    assign _1967 = _1966 ^ _1878;
    assign _1870 = _1490[57:42];
    assign _1872 = _1870 == _3362;
    assign _1860 = _488[121:106];
    assign _1859 = _1488[121:106];
    assign _1857 = f_beat == _908;
    assign _1858 = f_in_fetch & _1857;
    assign _1861 = _1858 ? _1860 : _1859;
    assign _1862 = { gnd,
                     _1861 };
    assign _1863 = _1862 + _1845;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1866 <= _2467;
        else
            _1866 <= _1863;
    end
    assign _1867 = _1866 < _1530;
    assign _1868 = ~ _1867;
    assign _1852 = _1490[41:26];
    assign _1854 = _1852 == _2515;
    assign _1845 = { _2402,
                     _1844 };
    assign _1535 = _488[105:90];
    assign _1534 = _1488[105:90];
    assign _1532 = f_beat == _908;
    assign _1533 = f_in_fetch & _1532;
    assign _1536 = _1533 ? _1535 : _1534;
    assign _1537 = { gnd,
                     _1536 };
    assign _1846 = _1537 + _1845;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1849 <= _2467;
        else
            _1849 <= _1846;
    end
    assign _1530 = { gnd,
                     _1527 };
    assign _1850 = _1530 < _1849;
    assign _1851 = ~ _1850;
    assign _1855 = _1851 | _1854;
    assign _1869 = _1855 & _1868;
    assign _1517 = _1490[25:24];
    always @* begin
        case (_1517)
        0:
            _1527 = f_clk0;
        1:
            _1527 = _1523;
        2:
            _1527 = _1526;
        default:
            _1527 = _1526;
        endcase
    end
    assign _1529 = _1527 == _3362;
    assign _1873 = _1529 ? _1872 : _1869;
    assign _1511 = f_changed_all & f_chgmask0;
    assign _1513 = _1511 == _613;
    assign _1514 = ~ _1513;
    assign _1501 = f_chgmask0 == _613;
    assign _1515 = _1501 | _1514;
    assign _1494 = _1490[7:0];
    assign _1492 = _1490[15:8];
    assign _1493 = f_pins_s ^ _1492;
    assign _1495 = _1493 & _1494;
    assign _1497 = _1495 == _613;
    assign _1478 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6932 = f_beat + _908;
    assign _6928 = _5463 ? _867 : f_beat;
    assign _6923 = f_policy == _3436;
    assign _6925 = _6923 ? _867 : f_beat;
    assign _2822 = f_changed_all & f_watch;
    assign _2824 = _2822 == _613;
    assign _2825 = ~ _2824;
    assign _2820 = ~ _2532;
    assign _2821 = f_in_eval & _2820;
    assign f_unexp_now = _2821 & _2825;
    assign _4476 = ~ f_amb_now;
    assign _4477 = _2819 & _4476;
    assign _4479 = _4477 ? _588 : _4475;
    assign _4480 = _2532 ? _4475 : _4479;
    assign _4475 = f_act_en ? _586 : _2817;
    assign _4473 = _546 == _3436;
    assign _4481 = _4473 ? _4480 : _4475;
    assign _160 = _4481;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2817 <= _586;
        else
            _2817 <= _160;
    end
    assign _2818 = ~ _2817;
    assign _6917 = { _3380,
                     _5371 };
    assign _6913 = f_pre_fix & f_tick;
    assign _6912 = 15'b000000000000000;
    assign _6914 = { _6912,
                     _6913 };
    assign _6909 = 16'b0000000000000001;
    assign _6910 = f_clk0 + _6909;
    assign _6906 = f_clk0 == _3362;
    assign _6907 = ~ _6906;
    assign _6908 = f_tick & _6907;
    assign _6911 = _6908 ? _6910 : f_clk0;
    assign _6903 = f_ent_rst[0:0];
    assign _6904 = f_pre_fix & _6903;
    assign _6915 = _6904 ? _6914 : _6911;
    assign _5348 = _1554[26:24];
    assign _5346 = _2042[93:91];
    assign _5345 = _2036[93:91];
    assign _5344 = _2030[93:91];
    assign _5343 = _1490[93:91];
    assign _2369 = f_chgmask2 & f_multi_eff;
    assign _2371 = _2369 == _613;
    assign _2362 = _2314 == _3362;
    assign _2358 = _2314 == _2515;
    assign _2359 = _2358 & _2339;
    assign _2356 = _2236 == _2310;
    assign _2360 = _2356 | _2359;
    assign _2363 = _2235 ? _2362 : _2360;
    assign _2353 = _2000[3:0];
    assign _2355 = _2353 == _2752;
    assign _2364 = _2355 | _2363;
    assign _2351 = _2314 == _3362;
    assign _2347 = _2314 == _2515;
    assign _2348 = _2347 & _2339;
    assign _2345 = _2236 == _2310;
    assign _2349 = _2345 | _2348;
    assign _2352 = _2235 ? _2351 : _2349;
    assign _2343 = _2296 == _3362;
    assign _2338 = { _3380,
                     f_adjage2 };
    assign _2339 = _2233 < _2338;
    assign _2333 = _2296 == _2515;
    assign _2340 = _2333 & _2339;
    assign _2331 = _2236 == _2293;
    assign _2341 = _2331 | _2340;
    assign _2344 = _2235 ? _2343 : _2341;
    assign _2330 = _2036[104:103];
    always @* begin
        case (_2330)
        0:
            _2365 = vdd;
        1:
            _2365 = _2344;
        2:
            _2365 = _2352;
        default:
            _2365 = _2364;
        endcase
    end
    assign _2329 = ~ _1973;
    assign _2366 = _2329 | _2365;
    assign _2322 = _2036[62:62];
    assign _2321 = _2319 == _2752;
    assign _2323 = _2321 & _2322;
    assign _2324 = _2323 & f_tx_last;
    assign _2325 = ~ _2324;
    assign _2319 = _2036[61:58];
    always @* begin
        case (_2319)
        0:
            _2326 = _2325;
        1:
            _2326 = _1886;
        2:
            _2326 = _1890;
        3:
            _2326 = _1894;
        4:
            _2326 = f_tx_empty;
        5:
            _2326 = _1304;
        6:
            _2326 = f_flag6;
        7:
            _2326 = f_match_a;
        8:
            _2326 = _684;
        9:
            _2326 = _1200;
        10:
            _2326 = _1203;
        11:
            _2326 = _1206;
        12:
            _2326 = _963;
        13:
            _2326 = f_flag13;
        14:
            _2326 = _1960;
        default:
            _2326 = f_flag15;
        endcase
    end
    assign _2327 = _2326 ^ _2322;
    assign _2314 = _2036[57:42];
    assign _2316 = _2314 == _3362;
    assign _2304 = _488[89:74];
    assign _2303 = _1482[89:74];
    assign _2301 = f_beat == _3146;
    assign _2302 = f_in_fetch & _2301;
    assign _2305 = _2302 ? _2304 : _2303;
    assign _2306 = { gnd,
                     _2305 };
    assign _2307 = _2306 + _2289;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2310 <= _2467;
        else
            _2310 <= _2307;
    end
    assign _2311 = _2310 < _2236;
    assign _2312 = ~ _2311;
    assign _2296 = _2036[41:26];
    assign _2298 = _2296 == _2515;
    assign _2289 = { _2402,
                     _2288 };
    assign _2241 = _488[73:58];
    assign _2240 = _1482[73:58];
    assign _2238 = f_beat == _3146;
    assign _2239 = f_in_fetch & _2238;
    assign _2242 = _2239 ? _2241 : _2240;
    assign _2243 = { gnd,
                     _2242 };
    assign _2290 = _2243 + _2289;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2293 <= _2467;
        else
            _2293 <= _2290;
    end
    assign _2236 = { gnd,
                     _2233 };
    assign _2294 = _2236 < _2293;
    assign _2295 = ~ _2294;
    assign _2299 = _2295 | _2298;
    assign _2313 = _2299 & _2312;
    assign _2232 = _2036[25:24];
    always @* begin
        case (_2232)
        0:
            _2233 = f_clk0;
        1:
            _2233 = _1523;
        2:
            _2233 = _1526;
        default:
            _2233 = _1526;
        endcase
    end
    assign _2235 = _2233 == _3362;
    assign _2317 = _2235 ? _2316 : _2313;
    assign _2226 = f_changed_all & f_chgmask2;
    assign _2228 = _2226 == _613;
    assign _2229 = ~ _2228;
    assign _2225 = f_chgmask2 == _613;
    assign _2230 = _2225 | _2229;
    assign _2219 = _2036[7:0];
    assign _2217 = _2036[15:8];
    assign _2218 = f_pins_s ^ _2217;
    assign _2220 = _2218 & _2219;
    assign _2222 = _2220 == _613;
    assign _2223 = f_valid2 & _2222;
    assign _2231 = _2223 & _2230;
    assign _2318 = _2231 & _2317;
    assign _2328 = _2318 & _2327;
    assign _2367 = _2328 & _2366;
    assign _2368 = f_in_eval & _2367;
    assign _2372 = _2368 & _2371;
    assign f_fire2 = _2372 & _2057;
    assign _2536 = f_fire2 ? _3436 : _2761;
    assign _2056 = f_policy == _2789;
    assign f_valid3 = _2042[111:111];
    assign _2046 = f_valid3 ? f_chgmask3 : _613;
    assign f_valid2 = _2036[111:111];
    assign _2040 = f_valid2 ? f_chgmask2 : _613;
    assign _2034 = f_valid1 ? f_chgmask1 : _613;
    assign _2028 = f_valid0 ? f_chgmask0 : _613;
    assign _2029 = f_watch | _2028;
    assign _2035 = _2029 | _2034;
    assign _2041 = _2035 | _2040;
    assign f_relevant = _2041 | _2046;
    assign _2048 = f_multi_eff & f_relevant;
    assign _2050 = _2048 == _613;
    assign _2051 = ~ _2050;
    assign f_amb_now = f_in_eval & _2051;
    assign _2053 = ~ f_amb_now;
    assign _2057 = _2053 | _2056;
    assign _2020 = f_changed & f_chg_now;
    assign _4486 = f_changed & f_chg_now;
    assign _4487 = _2019 | _4486;
    assign _4483 = _546 == _3436;
    assign _4485 = _4483 ? _613 : _2019;
    assign _4482 = _546 == _2789;
    assign _4488 = _4482 ? _4487 : _4485;
    assign _4490 = _540 ? _613 : _4488;
    assign _161 = _4490;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2019 <= _613;
        else
            _2019 <= _161;
    end
    assign f_multi_eff = _2019 | _2020;
    assign _2211 = f_chgmask1 & f_multi_eff;
    assign _2213 = _2211 == _613;
    assign _2204 = _2156 == _3362;
    assign _2200 = _2156 == _2515;
    assign _2201 = _2200 & _2181;
    assign _2198 = _2078 == _2152;
    assign _2202 = _2198 | _2201;
    assign _2205 = _2077 ? _2204 : _2202;
    assign _1998 = 16'b1010110011100001;
    assign _4495 = _2000[10:10];
    assign _4494 = _2000[12:12];
    assign _4496 = _4494 ^ _4495;
    assign _4493 = _2000[13:13];
    assign _4497 = _4493 ^ _4496;
    assign _4492 = _2000[15:15];
    assign _4498 = _4492 ^ _4497;
    assign _4491 = _2000[14:0];
    assign _4499 = { _4491,
                     _4498 };
    assign _162 = _4499;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2000 <= _1998;
        else
            _2000 <= _162;
    end
    assign _2195 = _2000[3:0];
    assign _2197 = _2195 == _2752;
    assign _2206 = _2197 | _2205;
    assign _2193 = _2156 == _3362;
    assign _2189 = _2156 == _2515;
    assign _2190 = _2189 & _2181;
    assign _2187 = _2078 == _2152;
    assign _2191 = _2187 | _2190;
    assign _2194 = _2077 ? _2193 : _2191;
    assign _2185 = _2138 == _3362;
    assign _2180 = { _3380,
                     f_adjage1 };
    assign _2181 = _2075 < _2180;
    assign _2175 = _2138 == _2515;
    assign _2182 = _2175 & _2181;
    assign _2173 = _2078 == _2135;
    assign _2183 = _2173 | _2182;
    assign _2186 = _2077 ? _2185 : _2183;
    assign _2172 = _2030[104:103];
    always @* begin
        case (_2172)
        0:
            _2207 = vdd;
        1:
            _2207 = _2186;
        2:
            _2207 = _2194;
        default:
            _2207 = _2206;
        endcase
    end
    assign _164 = host_role;
    assign _4500 = _540 ? _164 : _1971;
    assign _165 = _4500;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1971 <= _3996;
        else
            _1971 <= _165;
    end
    assign _1973 = _1971 == _3436;
    assign _2171 = ~ _1973;
    assign _2208 = _2171 | _2207;
    assign _167 = host_match_b;
    assign _1961 = f_rx_sr ^ _167;
    assign _1962 = _1961 & _185;
    assign _1964 = _1962 == _613;
    assign _4504 = _1180 ? _588 : _4502;
    assign _4502 = _1138 ? _588 : _1196;
    assign _4505 = _1123 ? _4504 : _4502;
    assign _4507 = _919 ? _586 : _4505;
    assign _4509 = _917 ? _586 : _4507;
    assign _168 = _4509;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1196 <= _586;
        else
            _1196 <= _168;
    end
    assign f_flag15 = _189 ? _1964 : _1196;
    assign _5007 = _4528[7:0];
    assign _5008 = _5007 == _4806;
    assign _4973 = _4528[7:0];
    assign _4974 = _4973 + _4806;
    assign _4975 = { _613,
                     _4974 };
    assign _4969 = 16'b1010000000000001;
    assign _4967 = _4961[15:1];
    assign _4968 = { _586,
                     _4967 };
    assign _4970 = _4968 ^ _4969;
    assign _4964 = _4961[15:1];
    assign _4965 = { _586,
                     _4964 };
    assign _4957 = _4951[15:1];
    assign _4958 = { _586,
                     _4957 };
    assign _4960 = _4958 ^ _4969;
    assign _4954 = _4951[15:1];
    assign _4955 = { _586,
                     _4954 };
    assign _4947 = _4941[15:1];
    assign _4948 = { _586,
                     _4947 };
    assign _4950 = _4948 ^ _4969;
    assign _4944 = _4941[15:1];
    assign _4945 = { _586,
                     _4944 };
    assign _4937 = _4931[15:1];
    assign _4938 = { _586,
                     _4937 };
    assign _4940 = _4938 ^ _4969;
    assign _4934 = _4931[15:1];
    assign _4935 = { _586,
                     _4934 };
    assign _4927 = _4921[15:1];
    assign _4928 = { _586,
                     _4927 };
    assign _4930 = _4928 ^ _4969;
    assign _4924 = _4921[15:1];
    assign _4925 = { _586,
                     _4924 };
    assign _4917 = _4911[15:1];
    assign _4918 = { _586,
                     _4917 };
    assign _4920 = _4918 ^ _4969;
    assign _4914 = _4911[15:1];
    assign _4915 = { _586,
                     _4914 };
    assign _4907 = _4901[15:1];
    assign _4908 = { _586,
                     _4907 };
    assign _4910 = _4908 ^ _4969;
    assign _4904 = _4901[15:1];
    assign _4905 = { _586,
                     _4904 };
    assign _4897 = _4891[15:1];
    assign _4898 = { _586,
                     _4897 };
    assign _4900 = _4898 ^ _4969;
    assign _4894 = _4891[15:1];
    assign _4895 = { _586,
                     _4894 };
    assign _4890 = { _613,
                     _4806 };
    assign _4891 = _4528 ^ _4890;
    assign _4892 = _4891[0:0];
    assign _4901 = _4892 ? _4900 : _4895;
    assign _4902 = _4901[0:0];
    assign _4911 = _4902 ? _4910 : _4905;
    assign _4912 = _4911[0:0];
    assign _4921 = _4912 ? _4920 : _4915;
    assign _4922 = _4921[0:0];
    assign _4931 = _4922 ? _4930 : _4925;
    assign _4932 = _4931[0:0];
    assign _4941 = _4932 ? _4940 : _4935;
    assign _4942 = _4941[0:0];
    assign _4951 = _4942 ? _4950 : _4945;
    assign _4952 = _4951[0:0];
    assign _4961 = _4952 ? _4960 : _4955;
    assign _4962 = _4961[0:0];
    assign _4971 = _4962 ? _4970 : _4965;
    assign _4885 = 8'b00000111;
    assign _4882 = _4877[6:0];
    assign _4884 = { _4882,
                     _586 };
    assign _4886 = _4884 ^ _4885;
    assign _4879 = _4877[6:0];
    assign _4881 = { _4879,
                     _586 };
    assign _4872 = _4867[6:0];
    assign _4874 = { _4872,
                     _586 };
    assign _4876 = _4874 ^ _4885;
    assign _4869 = _4867[6:0];
    assign _4871 = { _4869,
                     _586 };
    assign _4862 = _4857[6:0];
    assign _4864 = { _4862,
                     _586 };
    assign _4866 = _4864 ^ _4885;
    assign _4859 = _4857[6:0];
    assign _4861 = { _4859,
                     _586 };
    assign _4852 = _4847[6:0];
    assign _4854 = { _4852,
                     _586 };
    assign _4856 = _4854 ^ _4885;
    assign _4849 = _4847[6:0];
    assign _4851 = { _4849,
                     _586 };
    assign _4842 = _4837[6:0];
    assign _4844 = { _4842,
                     _586 };
    assign _4846 = _4844 ^ _4885;
    assign _4839 = _4837[6:0];
    assign _4841 = { _4839,
                     _586 };
    assign _4832 = _4827[6:0];
    assign _4834 = { _4832,
                     _586 };
    assign _4836 = _4834 ^ _4885;
    assign _4829 = _4827[6:0];
    assign _4831 = { _4829,
                     _586 };
    assign _4822 = _4817[6:0];
    assign _4824 = { _4822,
                     _586 };
    assign _4826 = _4824 ^ _4885;
    assign _4819 = _4817[6:0];
    assign _4821 = { _4819,
                     _586 };
    assign _4812 = _4807[6:0];
    assign _4814 = { _4812,
                     _586 };
    assign _4816 = _4814 ^ _4885;
    assign _4809 = _4807[6:0];
    assign _4811 = { _4809,
                     _586 };
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4805 <= _613;
        else
            _4805 <= _4802;
    end
    assign _4531 = _174[2:2];
    assign _4806 = _4531 ? _4805 : f_eng_d;
    assign _4530 = _4528[7:0];
    assign _4807 = _4530 ^ _4806;
    assign _4808 = _4807[7:7];
    assign _4817 = _4808 ? _4816 : _4811;
    assign _4818 = _4817[7:7];
    assign _4827 = _4818 ? _4826 : _4821;
    assign _4828 = _4827[7:7];
    assign _4837 = _4828 ? _4836 : _4831;
    assign _4838 = _4837[7:7];
    assign _4847 = _4838 ? _4846 : _4841;
    assign _4848 = _4847[7:7];
    assign _4857 = _4848 ? _4856 : _4851;
    assign _4858 = _4857[7:7];
    assign _4867 = _4858 ? _4866 : _4861;
    assign _4868 = _4867[7:7];
    assign _4877 = _4868 ? _4876 : _4871;
    assign _4878 = _4877[7:7];
    assign _4887 = _4878 ? _4886 : _4881;
    assign _4888 = { _613,
                     _4887 };
    assign _4524 = _4510 == _3436;
    assign _4527 = _4524 ? _3362 : _2515;
    assign _4979 = _4510 == _3996;
    assign _4981 = _4979 ? _2515 : _4527;
    assign _4977 = _4519 ? _4976 : _598;
    assign _4982 = _4513 ? _4981 : _4977;
    assign _169 = _4982;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _598 <= _2515;
        else
            _598 <= _169;
    end
    assign _4998 = _4519 ? _586 : _4522;
    assign _4994 = f_w_rx_pin[2:2];
    assign _4992 = f_w_rx_op == _3996;
    assign _4993 = _2532 & _4992;
    assign _4995 = _4993 & _4994;
    assign _4990 = _4989 | _298;
    assign _4996 = _4990 | _4995;
    assign _5000 = _4996 ? _588 : _4998;
    assign _5002 = _4513 ? _586 : _5000;
    assign _170 = _5002;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4522 <= _586;
        else
            _4522 <= _170;
    end
    assign _4528 = _4522 ? _4527 : _598;
    always @* begin
        case (_4510)
        0:
            _4976 = _4528;
        1:
            _4976 = _4888;
        2:
            _4976 = _4971;
        default:
            _4976 = _4975;
        endcase
    end
    assign _5006 = _4976 == _2515;
    assign _5004 = _4510 == _2761;
    assign _5009 = _5004 ? _5008 : _5006;
    assign _4515 = f_act_en & _3027;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4518 <= _586;
        else
            _4518 <= _4515;
    end
    assign _4514 = _174[2:2];
    assign _4519 = _4514 ? _4518 : f_eng_push;
    assign _5010 = _4519 ? _5009 : _1959;
    assign _4510 = _174[1:0];
    assign _4512 = _4510 == _3996;
    assign _4513 = _540 | _4512;
    assign _5012 = _4513 ? _586 : _5010;
    assign _171 = _5012;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1959 <= _586;
        else
            _1959 <= _171;
    end
    assign _5026 = _5024 ? _588 : _1193;
    assign _5027 = _1337 ? _5026 : _1193;
    assign _5028 = _1180 ? _1193 : _5027;
    assign _5029 = _1123 ? _5028 : _1193;
    assign _5031 = _919 ? _586 : _5029;
    assign _5033 = _917 ? _586 : _5031;
    assign _172 = _5033;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1193 <= _586;
        else
            _1193 <= _172;
    end
    assign _174 = host_crc_cfg;
    assign _1953 = _174[1:0];
    assign _1955 = _1953 == _3996;
    assign _1956 = ~ _1955;
    assign _1960 = _1956 ? _1959 : _1193;
    assign _5034 = _2567 ? _4589 : f_prev_rx;
    assign _5036 = _540 ? _613 : _5034;
    assign _175 = _5036;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_prev_rx <= _613;
        else
            f_prev_rx <= _175;
    end
    assign _1947 = ~ f_prev_rx;
    assign _1948 = f_rx_sr ^ _1947;
    assign _1949 = _1948 & _185;
    assign _1951 = _1949 == _613;
    assign _5081 = 32'b11000111000001001101110101111011;
    assign _5082 = g_crc == _5081;
    assign _5076 = g_crc[31:16];
    assign _5077 = _5076 ^ _380;
    assign _5078 = _5077 & _378;
    assign _5080 = _5078 == _2515;
    assign _5083 = _376 ? _5082 : _5080;
    assign _5051 = _1171 == _5050;
    assign _5052 = ~ _5051;
    assign _5054 = _5045 ? _5053 : g_crc_bad;
    assign _5055 = _1337 ? _5054 : g_crc_bad;
    assign _5056 = _1180 ? g_crc_bad : _5055;
    assign _5057 = _1123 ? _5056 : g_crc_bad;
    assign _5059 = _919 ? _586 : _5057;
    assign _176 = _5059;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_crc_bad <= _586;
        else
            g_crc_bad <= _176;
    end
    assign _5053 = g_crc_bad | _5052;
    assign _5070 = ~ _5053;
    assign _5068 = 6'b000001;
    assign _5069 = g_left == _5068;
    assign _5071 = _5069 ? _5070 : _1190;
    assign _5072 = _5045 ? _5071 : _1190;
    assign _5073 = _1337 ? _5072 : _1190;
    assign _5074 = _1180 ? _1190 : _5073;
    assign _5075 = _1123 ? _5074 : _1190;
    assign _5063 = ~ _917;
    assign _5061 = ~ _919;
    assign _5060 = g_rx_push & _394;
    assign _5062 = _5060 & _5061;
    assign _5064 = _5062 & _5063;
    assign _177 = _5064;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_resid_chk <= _586;
        else
            g_resid_chk <= _177;
    end
    assign _5084 = g_resid_chk ? _5083 : _5075;
    assign _5086 = _919 ? _586 : _5084;
    assign _5088 = _917 ? _586 : _5086;
    assign _178 = _5088;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1190 <= _586;
        else
            _1190 <= _178;
    end
    assign f_flag13 = _189 ? _1951 : _1190;
    assign _5092 = _907 ? _588 : _5090;
    assign _5090 = _865 ? _588 : _1206;
    assign _5093 = _850 ? _5092 : _5090;
    assign _5095 = _640 ? _586 : _5093;
    assign _5097 = _638 ? _586 : _5095;
    assign _179 = _5097;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1206 <= _586;
        else
            _1206 <= _179;
    end
    assign _5111 = _5109 ? _588 : _1203;
    assign _5112 = _1209 ? _5111 : _1203;
    assign _5113 = _907 ? _1203 : _5112;
    assign _5114 = _850 ? _5113 : _1203;
    assign _5116 = _640 ? _586 : _5114;
    assign _5118 = _638 ? _586 : _5116;
    assign _180 = _5118;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1203 <= _586;
        else
            _1203 <= _180;
    end
    assign _5164 = g_crc_0 == _5081;
    assign _5158 = g_crc_0[31:16];
    assign _5159 = _5158 ^ _445;
    assign _5160 = _5159 & _443;
    assign _5162 = _5160 == _2515;
    assign _5165 = _441 ? _5164 : _5162;
    assign _5133 = _898 == _5132;
    assign _5134 = ~ _5133;
    assign _5136 = _5127 ? _5135 : g_crc_bad_0;
    assign _5137 = _1209 ? _5136 : g_crc_bad_0;
    assign _5138 = _907 ? g_crc_bad_0 : _5137;
    assign _5139 = _850 ? _5138 : g_crc_bad_0;
    assign _5141 = _640 ? _586 : _5139;
    assign _181 = _5141;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_crc_bad_0 <= _586;
        else
            g_crc_bad_0 <= _181;
    end
    assign _5135 = g_crc_bad_0 | _5134;
    assign _5152 = ~ _5135;
    assign _5151 = g_left_0 == _5068;
    assign _5153 = _5151 ? _5152 : _1200;
    assign _5154 = _5127 ? _5153 : _1200;
    assign _5155 = _1209 ? _5154 : _1200;
    assign _5156 = _907 ? _1200 : _5155;
    assign _5157 = _850 ? _5156 : _1200;
    assign _5145 = ~ _638;
    assign _5143 = ~ _640;
    assign _5142 = g_rx_push_0 & _461;
    assign _5144 = _5142 & _5143;
    assign _5146 = _5144 & _5145;
    assign _182 = _5146;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_resid_chk_0 <= _586;
        else
            g_resid_chk_0 <= _182;
    end
    assign _5166 = g_resid_chk_0 ? _5165 : _5157;
    assign _5168 = _640 ? _586 : _5166;
    assign _5170 = _638 ? _586 : _5168;
    assign _183 = _5170;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1200 <= _586;
        else
            _1200 <= _183;
    end
    assign _185 = host_match_mask;
    assign _1939 = 8'b11111110;
    assign _1940 = _189 ? _185 : _1939;
    assign _187 = host_match_addr;
    assign _1935 = _187[6:0];
    assign _1936 = { _1935,
                     gnd };
    assign _189 = host_match8;
    assign _1937 = _189 ? _187 : _1936;
    assign _1938 = f_rx_sr ^ _1937;
    assign _1941 = _1938 & _1940;
    assign f_match_a = _1941 == _613;
    assign _1931 = _1917[7:7];
    assign _1929 = _1917[6:6];
    assign _1927 = _1917[5:5];
    assign _1925 = _1917[4:4];
    assign _1923 = _1917[3:3];
    assign _1921 = _1917[2:2];
    assign _1919 = _1917[1:1];
    assign _5185 = f_w_rx_op == _3436;
    assign _5183 = f_w_rx_op == _2789;
    assign _5186 = _5183 | _5185;
    assign _5187 = _2532 & _5186;
    assign _5234 = _5187 ? _5233 : _613;
    assign _5236 = _5181 ? _613 : _5234;
    assign _190 = _5236;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1917 <= _613;
        else
            _1917 <= _190;
    end
    assign _1918 = _1917[0:0];
    assign _1920 = _1918 ^ _1919;
    assign _1922 = _1920 ^ _1921;
    assign _1924 = _1922 ^ _1923;
    assign _1926 = _1924 ^ _1925;
    assign _1928 = _1926 ^ _1927;
    assign _1930 = _1928 ^ _1929;
    assign _1932 = _1930 ^ _1931;
    assign _5177 = f_w_rx_pin[1:1];
    assign _5176 = f_w_rx_op == _2761;
    assign _5178 = _5176 & _5177;
    assign _5173 = f_w_rx_pin[2:2];
    assign _5172 = f_w_rx_op == _3996;
    assign _5174 = _5172 & _5173;
    assign _5179 = _5174 | _5178;
    assign _5180 = _2532 & _5179;
    assign _5181 = _540 | _5180;
    assign _5238 = _5181 ? _586 : _1933;
    assign _191 = _5238;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1914 <= _586;
        else
            _1914 <= _191;
    end
    assign _1933 = _1914 ^ _1932;
    assign _1910 = f_rx_sr[7:7];
    assign _1908 = f_rx_sr[6:6];
    assign _1906 = f_rx_sr[5:5];
    assign _1904 = f_rx_sr[4:4];
    assign _1902 = f_rx_sr[3:3];
    assign _1900 = f_rx_sr[2:2];
    assign _1898 = f_rx_sr[1:1];
    assign _1897 = f_rx_sr[0:0];
    assign _1899 = _1897 ^ _1898;
    assign _1901 = _1899 ^ _1900;
    assign _1903 = _1901 ^ _1902;
    assign _1905 = _1903 ^ _1904;
    assign _1907 = _1905 ^ _1906;
    assign _1909 = _1907 ^ _1908;
    assign _1911 = _1909 ^ _1910;
    assign _193 = host_par_run;
    assign f_flag6 = _193 ? _1933 : _1911;
    assign _5293 = 6'b000000;
    assign _5276 = f_rx_used + _5068;
    assign _5274 = f_rx_used - _5068;
    assign _5277 = _4024 ? _5276 : _5274;
    assign _5270 = f_rx_rc - _5068;
    assign _5271 = _4038 ? _5270 : f_rx_rc;
    assign _5266 = ~ _298;
    assign _5260 = ~ f_eng_push;
    assign _5261 = _4989 & _5260;
    assign _5249 = _4989 & f_eng_push;
    assign _5248 = _5247 | _4989;
    assign _5250 = _2577 ? _5249 : _5248;
    assign _5243 = ~ _2577;
    assign _5244 = _5243 & _4989;
    assign _5251 = f_eng_wait ? _5250 : _5244;
    assign _5240 = ~ f_eng_push;
    assign _5239 = ~ f_eng_wait;
    assign _5241 = _5239 & _5240;
    assign _5242 = _298 | _5241;
    assign _5253 = _5242 ? _586 : _5251;
    assign _194 = _5253;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5247 <= _586;
        else
            _5247 <= _194;
    end
    assign _5262 = _5247 | _5261;
    assign _5259 = f_eng_wait & _2577;
    assign _5263 = _5259 & _5262;
    assign _5256 = ~ f_eng_push;
    assign _5257 = _5256 | _2577;
    assign _4985 = f_w_rx_pin[1:1];
    assign _4983 = ~ f_entry_now;
    assign _4984 = _2550 & _4983;
    assign _4986 = _4984 & _4985;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4989 <= _586;
        else
            _4989 <= _4986;
    end
    assign _5254 = ~ f_eng_wait;
    assign _5255 = _5254 & _4989;
    assign _5258 = _5255 & _5257;
    assign _5264 = _5258 | _5263;
    assign _195 = _5264;
    assign _5267 = _195 & _5266;
    assign _5265 = ~ _296;
    assign _5268 = _5265 | _5267;
    assign _5279 = _5268 ? _5278 : _5271;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5282 <= _5293;
        else
            _5282 <= _5279;
    end
    assign f_rx_rc = _5282;
    assign _4020 = f_rx_rc == _5293;
    assign _4037 = ~ _4020;
    assign _198 = host_rx_pop;
    assign _4038 = _198 & _4037;
    assign _4023 = ~ _298;
    assign _4021 = ~ _1304;
    assign _5289 = ~ _5288;
    assign _5285 = f_eng_wait | f_eng_push;
    assign _5283 = _1336 | _1430;
    assign _5284 = _1302 | _5283;
    assign _5286 = _5284 | _5285;
    assign _5290 = _5286 & _5289;
    assign f_rx_push = _5290;
    assign _4022 = f_rx_push & _4021;
    assign _4024 = _4022 & _4023;
    assign _5272 = _4024 ^ _4038;
    assign _5278 = _5272 ? _5277 : f_rx_used;
    assign _5291 = _298 ? _5271 : _5278;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5294 <= _5293;
        else
            _5294 <= _5291;
    end
    assign f_rx_used = _5294;
    assign _1304 = f_rx_used == _2756;
    assign _1894 = f_rx_sr[0:0];
    assign _5314 = f_tx_sr[7:1];
    assign _5315 = { vdd,
                     _5314 };
    assign _5310 = f_tx_sr[7:4];
    assign _5309 = 4'b1111;
    assign _5311 = { _5309,
                     _5310 };
    assign _5307 = f_tx_sr[7:2];
    assign _5308 = { _2761,
                     _5307 };
    assign _5304 = f_tx_sr[7:1];
    assign _5305 = { vdd,
                     _5304 };
    assign _4281 = f_w_rx_pin[1:0];
    assign _4279 = f_w_rx_op == _3996;
    assign _4282 = _4279 ? _4281 : _3996;
    always @* begin
        case (_4282)
        0:
            _5313 = _5305;
        1:
            _5313 = _5308;
        2:
            _5313 = _5311;
        default:
            _5313 = _1325;
        endcase
    end
    assign _5316 = f_entry_now ? _5315 : _5313;
    assign _5302 = _4802[7:7];
    assign _5301 = _4802[6:6];
    assign _5300 = _4802[5:5];
    assign _5299 = _4802[4:4];
    assign _5298 = _4802[3:3];
    assign _5297 = _4802[2:2];
    assign _5296 = _4802[1:1];
    assign _5295 = _4802[0:0];
    assign _5303 = { _5295,
                     _5296,
                     _5297,
                     _5298,
                     _5299,
                     _5300,
                     _5301,
                     _5302 };
    assign _4802 = f_tx_empty ? _1325 : _4800;
    always @* begin
        case (f_a_tx_op)
        0:
            _5317 = f_tx_sr;
        1:
            _5317 = _4802;
        2:
            _5317 = _5303;
        default:
            _5317 = _5316;
        endcase
    end
    assign _5318 = f_act_en ? _5317 : f_tx_sr;
    assign _201 = _5318;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tx_sr <= _613;
        else
            f_tx_sr <= _201;
    end
    assign _1890 = f_tx_sr[0:0];
    assign _203 = host_cnt_b;
    assign _5329 = _601 + _1329;
    assign _205 = host_cnt_a;
    assign _207 = host_cnt_updown;
    assign _5330 = _207 ? _5329 : _205;
    assign _5327 = _601 - _1329;
    assign _5324 = _1554[30:29];
    assign _5322 = _2042[99:98];
    assign _5321 = _2036[99:98];
    assign _5320 = _2030[99:98];
    assign _5319 = _1490[99:98];
    always @* begin
        case (f_winner)
        0:
            _5323 = _5319;
        1:
            _5323 = _5320;
        2:
            _5323 = _5321;
        default:
            _5323 = _5322;
        endcase
    end
    assign _5325 = f_entry_now ? _5324 : _5323;
    always @* begin
        case (_5325)
        0:
            _5331 = _601;
        1:
            _5331 = _5327;
        2:
            _5331 = _5330;
        default:
            _5331 = _203;
        endcase
    end
    assign _5332 = f_act_en ? _5331 : _601;
    assign _208 = _5332;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _601 <= _613;
        else
            _601 <= _208;
    end
    assign _1886 = _601 == _613;
    assign f_tx_head_mark = _4799[8:8];
    assign _5339 = ~ f_tx_empty;
    assign _5341 = _5339 & f_tx_head_mark;
    assign _5336 = f_a_tx_op == _3436;
    assign _5334 = f_a_tx_op == _2789;
    assign _5337 = _5334 | _5336;
    assign _5338 = f_act_en & _5337;
    assign _5342 = _5338 ? _5341 : f_tx_last;
    assign _209 = _5342;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tx_last <= _586;
        else
            f_tx_last <= _209;
    end
    assign _2164 = _2030[62:62];
    assign _2163 = _2161 == _2752;
    assign _2165 = _2163 & _2164;
    assign _2166 = _2165 & f_tx_last;
    assign _2167 = ~ _2166;
    assign _2161 = _2030[61:58];
    always @* begin
        case (_2161)
        0:
            _2168 = _2167;
        1:
            _2168 = _1886;
        2:
            _2168 = _1890;
        3:
            _2168 = _1894;
        4:
            _2168 = f_tx_empty;
        5:
            _2168 = _1304;
        6:
            _2168 = f_flag6;
        7:
            _2168 = f_match_a;
        8:
            _2168 = _684;
        9:
            _2168 = _1200;
        10:
            _2168 = _1203;
        11:
            _2168 = _1206;
        12:
            _2168 = _963;
        13:
            _2168 = f_flag13;
        14:
            _2168 = _1960;
        default:
            _2168 = f_flag15;
        endcase
    end
    assign _2169 = _2168 ^ _2164;
    assign _2156 = _2030[57:42];
    assign _2158 = _2156 == _3362;
    assign _2146 = _488[105:90];
    assign _2145 = _1485[105:90];
    assign _2143 = f_beat == _869;
    assign _2144 = f_in_fetch & _2143;
    assign _2147 = _2144 ? _2146 : _2145;
    assign _2148 = { gnd,
                     _2147 };
    assign _2149 = _2148 + _2131;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2152 <= _2467;
        else
            _2152 <= _2149;
    end
    assign _2153 = _2152 < _2078;
    assign _2154 = ~ _2153;
    assign _2138 = _2030[41:26];
    assign _2140 = _2138 == _2515;
    assign _2131 = { _2402,
                     _2130 };
    assign _2083 = _488[89:74];
    assign _2082 = _1485[89:74];
    assign _2080 = f_beat == _869;
    assign _2081 = f_in_fetch & _2080;
    assign _2084 = _2081 ? _2083 : _2082;
    assign _2085 = { gnd,
                     _2084 };
    assign _2132 = _2085 + _2131;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2135 <= _2467;
        else
            _2135 <= _2132;
    end
    assign _2078 = { gnd,
                     _2075 };
    assign _2136 = _2078 < _2135;
    assign _2137 = ~ _2136;
    assign _2141 = _2137 | _2140;
    assign _2155 = _2141 & _2154;
    assign _5372 = { _3380,
                     _5371 };
    assign _5365 = f_pre_fix & f_tick;
    assign _5366 = { _6912,
                     _5365 };
    assign _5362 = _1526 + _6909;
    assign _5358 = _1526 == _3362;
    assign _5359 = ~ _5358;
    assign _5360 = f_tick & _5359;
    assign _5363 = _5360 ? _5362 : _1526;
    assign _5355 = f_ent_rst[2:2];
    assign _5356 = f_pre_fix & _5355;
    assign _5367 = _5356 ? _5366 : _5363;
    assign _5350 = f_a_rst[2:2];
    assign _5351 = f_act_en & _5350;
    assign _5373 = _5351 ? _5372 : _5367;
    assign _5375 = _540 ? _2515 : _5373;
    assign _210 = _5375;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1526 <= _2515;
        else
            _1526 <= _210;
    end
    assign _2438 = _2408[0:0];
    assign _2440 = _2438 ? _1837 : _867;
    assign _2435 = _2408[1:1];
    assign _2437 = _2435 ? _1804 : _867;
    assign _2441 = _2437 < _2440;
    assign _2442 = _2441 ? _2440 : _2437;
    assign _2430 = _2408[2:2];
    assign _2432 = _2430 ? _1769 : _867;
    assign _2427 = _2408[3:3];
    assign _2429 = _2427 ? _1736 : _867;
    assign _2433 = _2429 < _2432;
    assign _2434 = _2433 ? _2432 : _2429;
    assign _2443 = _2434 < _2442;
    assign _2444 = _2443 ? _2442 : _2434;
    assign _2420 = _2408[4:4];
    assign _2422 = _2420 ? _1699 : _867;
    assign _2417 = _2408[5:5];
    assign _2419 = _2417 ? _1666 : _867;
    assign _2423 = _2419 < _2422;
    assign _2424 = _2423 ? _2422 : _2419;
    assign _2412 = _2408[6:6];
    assign _2414 = _2412 ? _1631 : _867;
    assign _2407 = _488[39:32];
    assign _2406 = _1479[39:32];
    assign _2404 = f_beat == _870;
    assign _2405 = f_in_fetch & _2404;
    assign _2408 = _2405 ? _2407 : _2406;
    assign _2409 = _2408[7:7];
    assign _2411 = _2409 ? _1598 : _867;
    assign _2415 = _2411 < _2414;
    assign _2416 = _2415 ? _2414 : _2411;
    assign _2425 = _2416 < _2424;
    assign _2426 = _2425 ? _2424 : _2416;
    assign _2445 = _2426 < _2444;
    assign _2446 = _2445 ? _2444 : _2426;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_adjage3 <= _867;
        else
            f_adjage3 <= _2446;
    end
    assign _2280 = _2250[0:0];
    assign _2282 = _2280 ? _1837 : _867;
    assign _2277 = _2250[1:1];
    assign _2279 = _2277 ? _1804 : _867;
    assign _2283 = _2279 < _2282;
    assign _2284 = _2283 ? _2282 : _2279;
    assign _2272 = _2250[2:2];
    assign _2274 = _2272 ? _1769 : _867;
    assign _2269 = _2250[3:3];
    assign _2271 = _2269 ? _1736 : _867;
    assign _2275 = _2271 < _2274;
    assign _2276 = _2275 ? _2274 : _2271;
    assign _2285 = _2276 < _2284;
    assign _2286 = _2285 ? _2284 : _2276;
    assign _2262 = _2250[4:4];
    assign _2264 = _2262 ? _1699 : _867;
    assign _2259 = _2250[5:5];
    assign _2261 = _2259 ? _1666 : _867;
    assign _2265 = _2261 < _2264;
    assign _2266 = _2265 ? _2264 : _2261;
    assign _2254 = _2250[6:6];
    assign _2256 = _2254 ? _1631 : _867;
    assign _2249 = _488[55:48];
    assign _5378 = f_beat == _3146;
    assign _5379 = _5378 ? _488 : _1482;
    assign _5376 = _546 == _2789;
    assign _5380 = _5376 ? _5379 : _1482;
    assign _211 = _5380;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1482 <= _1478;
        else
            _1482 <= _211;
    end
    assign _2248 = _1482[55:48];
    assign _2246 = f_beat == _3146;
    assign _2247 = f_in_fetch & _2246;
    assign _2250 = _2247 ? _2249 : _2248;
    assign _2251 = _2250[7:7];
    assign _2253 = _2251 ? _1598 : _867;
    assign _2257 = _2253 < _2256;
    assign _2258 = _2257 ? _2256 : _2253;
    assign _2267 = _2258 < _2266;
    assign _2268 = _2267 ? _2266 : _2258;
    assign _2287 = _2268 < _2286;
    assign _2288 = _2287 ? _2286 : _2268;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_adjage2 <= _867;
        else
            f_adjage2 <= _2288;
    end
    assign _2122 = _2092[0:0];
    assign _2124 = _2122 ? _1837 : _867;
    assign _2119 = _2092[1:1];
    assign _2121 = _2119 ? _1804 : _867;
    assign _2125 = _2121 < _2124;
    assign _2126 = _2125 ? _2124 : _2121;
    assign _2114 = _2092[2:2];
    assign _2116 = _2114 ? _1769 : _867;
    assign _2111 = _2092[3:3];
    assign _2113 = _2111 ? _1736 : _867;
    assign _2117 = _2113 < _2116;
    assign _2118 = _2117 ? _2116 : _2113;
    assign _2127 = _2118 < _2126;
    assign _2128 = _2127 ? _2126 : _2118;
    assign _2104 = _2092[4:4];
    assign _2106 = _2104 ? _1699 : _867;
    assign _2101 = _2092[5:5];
    assign _2103 = _2101 ? _1666 : _867;
    assign _2107 = _2103 < _2106;
    assign _2108 = _2107 ? _2106 : _2103;
    assign _2096 = _2092[6:6];
    assign _2098 = _2096 ? _1631 : _867;
    assign _2091 = _488[71:64];
    assign _5383 = f_beat == _869;
    assign _5384 = _5383 ? _488 : _1485;
    assign _5381 = _546 == _2789;
    assign _5385 = _5381 ? _5384 : _1485;
    assign _212 = _5385;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1485 <= _1478;
        else
            _1485 <= _212;
    end
    assign _2090 = _1485[71:64];
    assign _2088 = f_beat == _869;
    assign _2089 = f_in_fetch & _2088;
    assign _2092 = _2089 ? _2091 : _2090;
    assign _2093 = _2092[7:7];
    assign _2095 = _2093 ? _1598 : _867;
    assign _2099 = _2095 < _2098;
    assign _2100 = _2099 ? _2098 : _2095;
    assign _2109 = _2100 < _2108;
    assign _2110 = _2109 ? _2108 : _2100;
    assign _2129 = _2110 < _2128;
    assign _2130 = _2129 ? _2128 : _2110;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_adjage1 <= _867;
        else
            f_adjage1 <= _2130;
    end
    assign _1835 = { _3996,
                     f_tick };
    assign _1832 = { _3996,
                     f_tick };
    assign _1829 = f_tage0 + _908;
    assign _5387 = _546 == _3436;
    assign _5389 = _5387 ? _867 : f_tage0;
    assign _5386 = _546 == _2789;
    assign _5390 = _5386 ? _1836 : _5389;
    assign _213 = _5390;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage0 <= _867;
        else
            f_tage0 <= _213;
    end
    assign _1824 = f_tage0 == _3140;
    assign _1825 = ~ _1824;
    assign _1819 = f_changed[0:0];
    assign _1826 = _1819 & _1825;
    assign _1827 = _1826 & f_tick;
    assign _1830 = _1827 ? _1829 : f_tage0;
    assign _1816 = f_changed[0:0];
    assign _1817 = ~ _1816;
    assign _1815 = f_chg_now[0:0];
    assign _1818 = _1815 & _1817;
    assign _1833 = _1818 ? _1832 : _1830;
    assign _1812 = f_changed[0:0];
    assign _1811 = f_chg_now[0:0];
    assign _1813 = _1811 | _1812;
    assign _1814 = f_pre_fix & _1813;
    assign _1836 = _1814 ? _1835 : _1833;
    assign _1808 = f_changed_all[0:0];
    assign _1809 = f_in_fetch & _1808;
    assign _1837 = _1809 ? _1836 : _867;
    assign _1806 = _1544[0:0];
    assign _1838 = _1806 ? _1837 : _867;
    assign _1802 = { _3996,
                     f_tick };
    assign _1799 = { _3996,
                     f_tick };
    assign _1796 = f_tage1 + _908;
    assign _5392 = _546 == _3436;
    assign _5394 = _5392 ? _867 : f_tage1;
    assign _5391 = _546 == _2789;
    assign _5395 = _5391 ? _1803 : _5394;
    assign _214 = _5395;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage1 <= _867;
        else
            f_tage1 <= _214;
    end
    assign _1791 = f_tage1 == _3140;
    assign _1792 = ~ _1791;
    assign _1786 = f_changed[1:1];
    assign _1793 = _1786 & _1792;
    assign _1794 = _1793 & f_tick;
    assign _1797 = _1794 ? _1796 : f_tage1;
    assign _1783 = f_changed[1:1];
    assign _1784 = ~ _1783;
    assign _1782 = f_chg_now[1:1];
    assign _1785 = _1782 & _1784;
    assign _1800 = _1785 ? _1799 : _1797;
    assign _1779 = f_changed[1:1];
    assign _1778 = f_chg_now[1:1];
    assign _1780 = _1778 | _1779;
    assign _1781 = f_pre_fix & _1780;
    assign _1803 = _1781 ? _1802 : _1800;
    assign _1775 = f_changed_all[1:1];
    assign _1776 = f_in_fetch & _1775;
    assign _1804 = _1776 ? _1803 : _867;
    assign _1773 = _1544[1:1];
    assign _1805 = _1773 ? _1804 : _867;
    assign _1839 = _1805 < _1838;
    assign _1840 = _1839 ? _1838 : _1805;
    assign _1767 = { _3996,
                     f_tick };
    assign _1764 = { _3996,
                     f_tick };
    assign _1761 = f_tage2 + _908;
    assign _5397 = _546 == _3436;
    assign _5399 = _5397 ? _867 : f_tage2;
    assign _5396 = _546 == _2789;
    assign _5400 = _5396 ? _1768 : _5399;
    assign _215 = _5400;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage2 <= _867;
        else
            f_tage2 <= _215;
    end
    assign _1756 = f_tage2 == _3140;
    assign _1757 = ~ _1756;
    assign _1751 = f_changed[2:2];
    assign _1758 = _1751 & _1757;
    assign _1759 = _1758 & f_tick;
    assign _1762 = _1759 ? _1761 : f_tage2;
    assign _1748 = f_changed[2:2];
    assign _1749 = ~ _1748;
    assign _1747 = f_chg_now[2:2];
    assign _1750 = _1747 & _1749;
    assign _1765 = _1750 ? _1764 : _1762;
    assign _1744 = f_changed[2:2];
    assign _1743 = f_chg_now[2:2];
    assign _1745 = _1743 | _1744;
    assign _1746 = f_pre_fix & _1745;
    assign _1768 = _1746 ? _1767 : _1765;
    assign _1740 = f_changed_all[2:2];
    assign _1741 = f_in_fetch & _1740;
    assign _1769 = _1741 ? _1768 : _867;
    assign _1738 = _1544[2:2];
    assign _1770 = _1738 ? _1769 : _867;
    assign _1734 = { _3996,
                     f_tick };
    assign _1731 = { _3996,
                     f_tick };
    assign _1728 = f_tage3 + _908;
    assign _5402 = _546 == _3436;
    assign _5404 = _5402 ? _867 : f_tage3;
    assign _5401 = _546 == _2789;
    assign _5405 = _5401 ? _1735 : _5404;
    assign _216 = _5405;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage3 <= _867;
        else
            f_tage3 <= _216;
    end
    assign _1723 = f_tage3 == _3140;
    assign _1724 = ~ _1723;
    assign _1718 = f_changed[3:3];
    assign _1725 = _1718 & _1724;
    assign _1726 = _1725 & f_tick;
    assign _1729 = _1726 ? _1728 : f_tage3;
    assign _1715 = f_changed[3:3];
    assign _1716 = ~ _1715;
    assign _1714 = f_chg_now[3:3];
    assign _1717 = _1714 & _1716;
    assign _1732 = _1717 ? _1731 : _1729;
    assign _1711 = f_changed[3:3];
    assign _1710 = f_chg_now[3:3];
    assign _1712 = _1710 | _1711;
    assign _1713 = f_pre_fix & _1712;
    assign _1735 = _1713 ? _1734 : _1732;
    assign _1707 = f_changed_all[3:3];
    assign _1708 = f_in_fetch & _1707;
    assign _1736 = _1708 ? _1735 : _867;
    assign _1705 = _1544[3:3];
    assign _1737 = _1705 ? _1736 : _867;
    assign _1771 = _1737 < _1770;
    assign _1772 = _1771 ? _1770 : _1737;
    assign _1841 = _1772 < _1840;
    assign _1842 = _1841 ? _1840 : _1772;
    assign _1697 = { _3996,
                     f_tick };
    assign _1694 = { _3996,
                     f_tick };
    assign _1691 = f_tage4 + _908;
    assign _5407 = _546 == _3436;
    assign _5409 = _5407 ? _867 : f_tage4;
    assign _5406 = _546 == _2789;
    assign _5410 = _5406 ? _1698 : _5409;
    assign _217 = _5410;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage4 <= _867;
        else
            f_tage4 <= _217;
    end
    assign _1686 = f_tage4 == _3140;
    assign _1687 = ~ _1686;
    assign _1681 = f_changed[4:4];
    assign _1688 = _1681 & _1687;
    assign _1689 = _1688 & f_tick;
    assign _1692 = _1689 ? _1691 : f_tage4;
    assign _1678 = f_changed[4:4];
    assign _1679 = ~ _1678;
    assign _1677 = f_chg_now[4:4];
    assign _1680 = _1677 & _1679;
    assign _1695 = _1680 ? _1694 : _1692;
    assign _1674 = f_changed[4:4];
    assign _1673 = f_chg_now[4:4];
    assign _1675 = _1673 | _1674;
    assign _1676 = f_pre_fix & _1675;
    assign _1698 = _1676 ? _1697 : _1695;
    assign _1670 = f_changed_all[4:4];
    assign _1671 = f_in_fetch & _1670;
    assign _1699 = _1671 ? _1698 : _867;
    assign _1668 = _1544[4:4];
    assign _1700 = _1668 ? _1699 : _867;
    assign _1664 = { _3996,
                     f_tick };
    assign _1661 = { _3996,
                     f_tick };
    assign _1658 = f_tage5 + _908;
    assign _5412 = _546 == _3436;
    assign _5414 = _5412 ? _867 : f_tage5;
    assign _5411 = _546 == _2789;
    assign _5415 = _5411 ? _1665 : _5414;
    assign _218 = _5415;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage5 <= _867;
        else
            f_tage5 <= _218;
    end
    assign _1653 = f_tage5 == _3140;
    assign _1654 = ~ _1653;
    assign _1648 = f_changed[5:5];
    assign _1655 = _1648 & _1654;
    assign _1656 = _1655 & f_tick;
    assign _1659 = _1656 ? _1658 : f_tage5;
    assign _1645 = f_changed[5:5];
    assign _1646 = ~ _1645;
    assign _1644 = f_chg_now[5:5];
    assign _1647 = _1644 & _1646;
    assign _1662 = _1647 ? _1661 : _1659;
    assign _1641 = f_changed[5:5];
    assign _1640 = f_chg_now[5:5];
    assign _1642 = _1640 | _1641;
    assign _1643 = f_pre_fix & _1642;
    assign _1665 = _1643 ? _1664 : _1662;
    assign _1637 = f_changed_all[5:5];
    assign _1638 = f_in_fetch & _1637;
    assign _1666 = _1638 ? _1665 : _867;
    assign _1635 = _1544[5:5];
    assign _1667 = _1635 ? _1666 : _867;
    assign _1701 = _1667 < _1700;
    assign _1702 = _1701 ? _1700 : _1667;
    assign _1629 = { _3996,
                     f_tick };
    assign _1626 = { _3996,
                     f_tick };
    assign _1623 = f_tage6 + _908;
    assign _5417 = _546 == _3436;
    assign _5419 = _5417 ? _867 : f_tage6;
    assign _5416 = _546 == _2789;
    assign _5420 = _5416 ? _1630 : _5419;
    assign _219 = _5420;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage6 <= _867;
        else
            f_tage6 <= _219;
    end
    assign _1618 = f_tage6 == _3140;
    assign _1619 = ~ _1618;
    assign _1613 = f_changed[6:6];
    assign _1620 = _1613 & _1619;
    assign _1621 = _1620 & f_tick;
    assign _1624 = _1621 ? _1623 : f_tage6;
    assign _1610 = f_changed[6:6];
    assign _1611 = ~ _1610;
    assign _1609 = f_chg_now[6:6];
    assign _1612 = _1609 & _1611;
    assign _1627 = _1612 ? _1626 : _1624;
    assign _1606 = f_changed[6:6];
    assign _1605 = f_chg_now[6:6];
    assign _1607 = _1605 | _1606;
    assign _1608 = f_pre_fix & _1607;
    assign _1630 = _1608 ? _1629 : _1627;
    assign _1602 = f_changed_all[6:6];
    assign _1603 = f_in_fetch & _1602;
    assign _1631 = _1603 ? _1630 : _867;
    assign _1600 = _1544[6:6];
    assign _1632 = _1600 ? _1631 : _867;
    assign _1596 = { _3996,
                     f_tick };
    assign _1593 = { _3996,
                     f_tick };
    assign _1590 = f_tage7 + _908;
    assign _5422 = _546 == _3436;
    assign _5424 = _5422 ? _867 : f_tage7;
    assign _5421 = _546 == _2789;
    assign _5425 = _5421 ? _1597 : _5424;
    assign _220 = _5425;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_tage7 <= _867;
        else
            f_tage7 <= _220;
    end
    assign _1573 = f_tage7 == _3140;
    assign _1574 = ~ _1573;
    assign _1568 = f_changed[7:7];
    assign _1575 = _1568 & _1574;
    assign _1588 = _1575 & f_tick;
    assign _1591 = _1588 ? _1590 : f_tage7;
    assign _1565 = f_changed[7:7];
    assign _1566 = ~ _1565;
    assign _1564 = f_chg_now[7:7];
    assign _1567 = _1564 & _1566;
    assign _1594 = _1567 ? _1593 : _1591;
    assign _1561 = f_changed[7:7];
    assign _1560 = f_chg_now[7:7];
    assign _1562 = _1560 | _1561;
    assign _1563 = f_pre_fix & _1562;
    assign _1597 = _1563 ? _1596 : _1594;
    assign _1547 = f_changed_all[7:7];
    assign _1548 = f_in_fetch & _1547;
    assign _1598 = _1548 ? _1597 : _867;
    assign _1543 = _488[87:80];
    assign _6839 = _6712[0:0];
    assign _6840 = _6672 & _6839;
    assign _6838 = _6665[7:0];
    always @(posedge _502) begin
        if (_6840)
            _6841[_6658] <= _6838;
    end
    assign _6842 = _6841[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6845 <= _6842;
    end
    assign _6831 = _6712[1:1];
    assign _6832 = _6672 & _6831;
    assign _6830 = _6665[15:8];
    always @(posedge _502) begin
        if (_6832)
            _6833[_6658] <= _6830;
    end
    assign _6834 = _6833[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6837 <= _6834;
    end
    assign _6823 = _6712[2:2];
    assign _6824 = _6672 & _6823;
    assign _6822 = _6665[23:16];
    always @(posedge _502) begin
        if (_6824)
            _6825[_6658] <= _6822;
    end
    assign _6826 = _6825[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6829 <= _6826;
    end
    assign _6815 = _6712[3:3];
    assign _6816 = _6672 & _6815;
    assign _6814 = _6665[31:24];
    always @(posedge _502) begin
        if (_6816)
            _6817[_6658] <= _6814;
    end
    assign _6818 = _6817[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6821 <= _6818;
    end
    assign _6807 = _6712[4:4];
    assign _6808 = _6672 & _6807;
    assign _6806 = _6665[39:32];
    always @(posedge _502) begin
        if (_6808)
            _6809[_6658] <= _6806;
    end
    assign _6810 = _6809[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6813 <= _6810;
    end
    assign _6799 = _6712[5:5];
    assign _6800 = _6672 & _6799;
    assign _6798 = _6665[47:40];
    always @(posedge _502) begin
        if (_6800)
            _6801[_6658] <= _6798;
    end
    assign _6802 = _6801[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6805 <= _6802;
    end
    assign _6791 = _6712[6:6];
    assign _6792 = _6672 & _6791;
    assign _6790 = _6665[55:48];
    always @(posedge _502) begin
        if (_6792)
            _6793[_6658] <= _6790;
    end
    assign _6794 = _6793[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6797 <= _6794;
    end
    assign _6783 = _6712[7:7];
    assign _6784 = _6672 & _6783;
    assign _6782 = _6665[63:56];
    always @(posedge _502) begin
        if (_6784)
            _6785[_6658] <= _6782;
    end
    assign _6786 = _6785[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6789 <= _6786;
    end
    assign _6775 = _6712[8:8];
    assign _6776 = _6672 & _6775;
    assign _6774 = _6665[71:64];
    always @(posedge _502) begin
        if (_6776)
            _6777[_6658] <= _6774;
    end
    assign _6778 = _6777[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6781 <= _6778;
    end
    assign _6767 = _6712[9:9];
    assign _6768 = _6672 & _6767;
    assign _6766 = _6665[79:72];
    always @(posedge _502) begin
        if (_6768)
            _6769[_6658] <= _6766;
    end
    assign _6770 = _6769[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6773 <= _6770;
    end
    assign _6759 = _6712[10:10];
    assign _6760 = _6672 & _6759;
    assign _6758 = _6665[87:80];
    always @(posedge _502) begin
        if (_6760)
            _6761[_6658] <= _6758;
    end
    assign _6762 = _6761[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6765 <= _6762;
    end
    assign _6751 = _6712[11:11];
    assign _6752 = _6672 & _6751;
    assign _6750 = _6665[95:88];
    always @(posedge _502) begin
        if (_6752)
            _6753[_6658] <= _6750;
    end
    assign _6754 = _6753[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6757 <= _6754;
    end
    assign _6743 = _6712[12:12];
    assign _6744 = _6672 & _6743;
    assign _6742 = _6665[103:96];
    always @(posedge _502) begin
        if (_6744)
            _6745[_6658] <= _6742;
    end
    assign _6746 = _6745[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6749 <= _6746;
    end
    assign _6735 = _6712[13:13];
    assign _6736 = _6672 & _6735;
    assign _6734 = _6665[111:104];
    always @(posedge _502) begin
        if (_6736)
            _6737[_6658] <= _6734;
    end
    assign _6738 = _6737[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6741 <= _6738;
    end
    assign _6727 = _6712[14:14];
    assign _6728 = _6672 & _6727;
    assign _6726 = _6665[119:112];
    always @(posedge _502) begin
        if (_6728)
            _6729[_6658] <= _6726;
    end
    assign _6730 = _6729[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6733 <= _6730;
    end
    assign _6722 = ~ _6671;
    assign _6720 = f_pkt_g0 | f_pkt_g1;
    assign _6721 = _6720 | f_pkt_gh;
    assign _6723 = _6721 & _6722;
    assign _6719 = f_fetch_rd | f_sweeping;
    assign _6724 = _6719 | _6723;
    assign _6711 = _6703 & _6701;
    assign _6710 = _6703 & _6699;
    assign _6709 = _6703 & _6697;
    assign _6708 = _6703 & _6695;
    assign _6707 = _6703 & _6692;
    assign _6706 = _6703 & _6689;
    assign _6705 = _6703 & _6685;
    assign _6703 = ~ _6676;
    assign _6704 = _6703 & _6681;
    assign _6701 = _6694 & _6691;
    assign _6702 = _6676 & _6701;
    assign _6699 = _6694 & _6688;
    assign _6700 = _6676 & _6699;
    assign _6697 = _6694 & _6684;
    assign _6698 = _6676 & _6697;
    assign _6694 = ~ _6677;
    assign _6695 = _6694 & _6680;
    assign _6696 = _6676 & _6695;
    assign _6691 = _6687 & _6683;
    assign _6692 = _6677 & _6691;
    assign _6693 = _6676 & _6692;
    assign _6687 = ~ _6678;
    assign _6688 = _6687 & _6679;
    assign _6689 = _6677 & _6688;
    assign _6690 = _6676 & _6689;
    assign _6683 = ~ _6679;
    assign _6684 = _6678 & _6683;
    assign _6685 = _6677 & _6684;
    assign _6686 = _6676 & _6685;
    assign _6679 = _6675[0:0];
    assign _6678 = _6675[1:1];
    assign _6680 = _6678 & _6679;
    assign _6677 = _6675[2:2];
    assign _6681 = _6677 & _6680;
    assign _6674 = _238[3:0];
    assign _6673 = _5693[3:0];
    assign _6675 = f_store_we ? _6674 : _6673;
    assign _6676 = _6675[3:3];
    assign _6682 = _6676 & _6681;
    assign _6712 = { _6682,
                     _6686,
                     _6690,
                     _6693,
                     _6696,
                     _6698,
                     _6700,
                     _6702,
                     _6704,
                     _6705,
                     _6706,
                     _6707,
                     _6708,
                     _6709,
                     _6710,
                     _6711 };
    assign _6713 = _6712[15:15];
    assign _6670 = f_pkt_gh & _5485;
    assign _6668 = f_pkt_g1 & _3267;
    assign _6667 = f_pkt_g0 & _3234;
    assign _6669 = _6667 | _6668;
    assign _6671 = _6669 | _6670;
    assign _6672 = f_store_we | _6671;
    assign _6714 = _6672 & _6713;
    assign _222 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte_0;
    assign _5432 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _224 = _5432;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_wd0 <= _613;
        else
            f_pkt_wd0 <= _224;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5439 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _226 = _5439;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_wd1 <= _613;
        else
            f_pkt_wd1 <= _226;
    end
    assign _228 = host_pkt_wdata;
    assign _5447 = _5443 ? _228 : _5446;
    assign _229 = _5447;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5446 <= _613;
        else
            _5446 <= _229;
    end
    assign _6659 = f_pkt_g1 ? f_pkt_wd1 : _5446;
    assign _6660 = f_pkt_g0 ? f_pkt_wd0 : _6659;
    assign _6661 = f_store_we ? _222 : _6660;
    assign _6662 = { _6661,
                     _6661 };
    assign _6663 = { _6662,
                     _6662 };
    assign _6664 = { _6663,
                     _6663 };
    assign _6665 = { _6664,
                     _6664 };
    assign _6666 = _6665[127:120];
    always @(posedge _502) begin
        if (_6714)
            _6715[_6658] <= _6666;
    end
    assign _6656 = f_beat[1:0];
    assign _231 = host_start_loc;
    assign _5460 = _2042[110:105];
    assign _5459 = _2036[110:105];
    assign _5458 = _2030[110:105];
    assign _5457 = _1490[110:105];
    always @* begin
        case (f_winner)
        0:
            _5461 = _5457;
        1:
            _5461 = _5458;
        2:
            _5461 = _5459;
        default:
            _5461 = _5460;
        endcase
    end
    assign _5462 = _5461 == _2618;
    assign _5463 = ~ _5462;
    assign _5464 = _5463 ? _5461 : _2618;
    assign _233 = host_recover_loc;
    assign _5451 = _540 ? _233 : _5450;
    assign _234 = _5451;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5450 <= _5293;
        else
            _5450 <= _234;
    end
    assign f_policy = _1554[59:58];
    assign _5454 = f_policy == _3436;
    assign _5455 = _5454 ? _5450 : _2618;
    assign _5456 = f_viol_now ? _5455 : _2618;
    assign _5465 = _2532 ? _5464 : _5456;
    assign _5452 = _546 == _3436;
    assign _5466 = _5452 ? _5465 : _2618;
    assign _5467 = _540 ? _231 : _5466;
    assign _235 = _5467;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _2618 <= _5293;
        else
            _2618 <= _235;
    end
    assign _6657 = { _2618,
                     _6656 };
    assign _5470 = 13'b0000000000001;
    assign _5471 = f_sw_cnt + _5470;
    assign _5469 = _4356 ? _3380 : f_sw_cnt;
    assign _5472 = f_sweeping ? _5471 : _5469;
    assign _236 = _5472;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_sw_cnt <= _3380;
        else
            f_sw_cnt <= _236;
    end
    assign _6654 = f_sw_cnt[11:4];
    assign _238 = host_rec_waddr;
    assign _6652 = _238[11:4];
    assign _5691 = f_pkt_addr0[11:0];
    assign _5476 = f_pkt_addr0[11:0];
    assign _5477 = f_pkt_acc0 ? _5476 : f_pkt_wa0;
    assign _239 = _5477;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_wa0 <= _2850;
        else
            f_pkt_wa0 <= _239;
    end
    assign _5692 = f_pkt_tx_req0 ? _5691 : f_pkt_wa0;
    assign _5688 = f_pkt_addr1[11:0];
    assign _5481 = f_pkt_addr1[11:0];
    assign _5482 = f_pkt_acc1 ? _5481 : f_pkt_wa1;
    assign _240 = _5482;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_wa1 <= _2850;
        else
            f_pkt_wa1 <= _240;
    end
    assign _5689 = f_pkt_tx_req1 ? _5688 : f_pkt_wa1;
    assign _5442 = ~ f_sweeping;
    assign _242 = host_pkt_addr;
    assign _3130 = { gnd,
                     _242 };
    assign _3133 = _3130 < _3132;
    assign _3134 = _244 & _3133;
    assign _244 = host_pkt_we;
    assign _5486 = _5443 ? _244 : _5485;
    assign _245 = _5486;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5485 <= _586;
        else
            _5485 <= _245;
    end
    assign _5497 = ~ _5485;
    assign _5498 = f_pkt_gh & _5497;
    assign _246 = _5498;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _611 <= _586;
        else
            _611 <= _246;
    end
    assign _5490 = f_pkt_tx_req1 | _3267;
    assign _5491 = ~ _5490;
    assign _5487 = f_pkt_tx_req0 | _3234;
    assign _5488 = ~ _5487;
    assign _5489 = _3201 & _5488;
    assign _5492 = _5489 & _5491;
    assign f_pkt_gh = _5492 & f_pkt_host_v;
    assign _5501 = f_pkt_gh ? _586 : f_pkt_host_v;
    assign _5503 = _5443 ? _588 : _5501;
    assign _5505 = f_spec_we ? _586 : _5503;
    assign _247 = _5505;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_host_v <= _586;
        else
            f_pkt_host_v <= _247;
    end
    assign _5506 = f_pkt_host_v | _611;
    assign _248 = _5506;
    assign _3135 = _248 | _3134;
    assign _3136 = _250 & _3135;
    assign _5440 = ~ _3136;
    assign _250 = host_pkt_req;
    assign _5441 = _250 & _5440;
    assign _5443 = _5441 & _5442;
    assign _5510 = _5443 ? _242 : _5509;
    assign _251 = _5510;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5509 <= _2850;
        else
            _5509 <= _251;
    end
    assign _5690 = f_pkt_g1 ? _5689 : _5509;
    assign _3217 = ~ _3216;
    assign _3212 = ~ _3211;
    assign _6634 = ~ _648;
    assign _6635 = _483 & _6634;
    assign _6636 = _6635 | _1257;
    assign _6639 = _6636 ? _2789 : _3436;
    assign _6627 = ~ _1281;
    assign _6628 = _1273 & _6627;
    assign _6629 = _684 | _6628;
    assign _6630 = _6629 | _6619;
    assign _6632 = _6630 ? _3436 : _6626;
    assign _6613 = g_run_0 + _908;
    assign _6610 = g_run_0 + _908;
    assign _6606 = vdd == g_last_0;
    assign _6604 = g_run_0 == _867;
    assign _6605 = ~ _6604;
    assign _6607 = _6605 & _6606;
    assign _6611 = _6607 ? _6610 : _908;
    assign _6602 = _469 == _3436;
    assign _6614 = _6602 ? _6613 : _6611;
    assign _6615 = _6614 == _253;
    assign _6596 = g_run_0 + _908;
    assign _6592 = gnd == g_last_0;
    assign _6590 = g_run_0 == _867;
    assign _6591 = ~ _6590;
    assign _6593 = _6591 & _6592;
    assign _6597 = _6593 ? _6596 : _908;
    assign _6588 = _469 == _3436;
    assign _6599 = _6588 ? _867 : _6597;
    assign _6600 = _6599 == _253;
    assign _6616 = _898 ? _6615 : _6600;
    assign _6617 = _875 & _6616;
    assign _6618 = ~ _6617;
    assign _6584 = g_left_0 == _5068;
    assign _6582 = g_left_0 == _5293;
    assign _6585 = _5127 ? _6584 : _6582;
    assign _6577 = g_cnt_0 + _6909;
    assign _6578 = _6577 == _1227;
    assign _6575 = g_cnt_0 == _1227;
    assign _6579 = _1229 ? _6578 : _6575;
    assign _6573 = ~ _907;
    assign _6571 = ~ g_hunt_0;
    assign _6572 = _850 & _6571;
    assign _6574 = _6572 & _6573;
    assign _6580 = _6574 & _6579;
    assign _6586 = _6580 & _6585;
    assign _6619 = _6586 & _6618;
    assign _6621 = _6619 ? _2761 : _6570;
    assign _6623 = _907 ? _3996 : _6621;
    assign _6567 = _1281 ? _6565 : _2761;
    assign _6561 = _678 & _667;
    assign _6563 = _6561 ? _3436 : g_mode_0;
    assign _6565 = _1259 ? _3436 : _6563;
    assign _6568 = _1273 ? _6567 : _6565;
    assign _6570 = _865 ? _3996 : _6568;
    assign _813 = _807 == _2515;
    assign _810 = _726 == _807;
    assign _801 = _457[15:2];
    assign _802 = { _3996,
                    _801 };
    assign _798 = _457[15:1];
    assign _799 = { _586,
                    _798 };
    assign _803 = _799 + _802;
    assign _795 = _457[15:1];
    assign _796 = { _586,
                    _795 };
    assign _793 = _483 & _669;
    assign _804 = _793 ? _803 : _796;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _807 <= _2515;
        else
            _807 <= _804;
    end
    assign _808 = g_ph_0 == _807;
    assign _792 = ~ _791;
    assign _809 = _792 & _808;
    assign _811 = _785 ? _810 : _809;
    assign _814 = _681 ? _813 : _811;
    assign _6553 = ~ _765;
    assign _6551 = ~ _887;
    assign _6549 = ~ _648;
    assign _6550 = _669 & _6549;
    assign _6552 = _6550 & _6551;
    assign _6554 = _6552 & _6553;
    assign _6547 = ~ _5108;
    assign _6548 = g_hunt_0 & _6547;
    assign _6555 = _6548 & _6554;
    assign _6556 = _1209 ? _6555 : _6546;
    assign _905 = _898 == _904;
    assign _906 = ~ _905;
    assign _253 = host_lane0_stuff_len;
    assign _6538 = g_run_0 + _908;
    assign _6539 = _898 ? _6538 : _867;
    assign _6534 = g_run_0 + _908;
    assign _6530 = _898 == g_last_0;
    assign _6528 = g_run_0 == _867;
    assign _6529 = ~ _6528;
    assign _6531 = _6529 & _6530;
    assign _6535 = _6531 ? _6534 : _908;
    assign _6526 = _469 == _3436;
    assign _6540 = _6526 ? _6539 : _6535;
    assign _6541 = _907 ? _6524 : _6540;
    assign _6520 = g_run_0 + _908;
    assign _6521 = _5650 ? _6520 : _867;
    assign _6516 = g_run_0 + _908;
    assign _6512 = _5650 == g_last_0;
    assign _6510 = g_run_0 == _867;
    assign _6511 = ~ _6510;
    assign _6513 = _6511 & _6512;
    assign _6517 = _6513 ? _6516 : _908;
    assign _6508 = _469 == _3436;
    assign _6522 = _6508 ? _6521 : _6517;
    assign _6523 = _1281 ? _6522 : g_run_0;
    assign _1261 = ~ _483;
    assign _6505 = ~ _3228;
    assign _6498 = _3216 ? _588 : _3211;
    assign _254 = _3211;
    assign _3038 = ~ _254;
    assign _6301 = _423 + _5068;
    assign _6299 = _423 - _5068;
    assign _6302 = _4605 ? _6301 : _6299;
    assign _1306 = _423 == _2756;
    assign _4604 = ~ _1306;
    assign _4601 = ~ _421;
    assign _256 = host_tx_push;
    assign _4602 = _256 & _4601;
    assign _6295 = _5685 ? _1336 : _586;
    assign _1428 = _401 & _417;
    assign _1429 = ~ _1428;
    assign _1422 = ~ g_rx_push;
    assign _1416 = g_bitpos + _908;
    assign _1411 = ~ _1153;
    assign g_tx_bit = _1401 & _1409;
    assign _1412 = g_tx_bit & _1411;
    assign _1413 = _1412 & g_data_left;
    assign _1414 = _1366 | _1413;
    assign _1417 = _1414 ? _1416 : g_bitpos;
    assign _1419 = _1417 == _867;
    assign _1420 = ~ _1419;
    assign _1382 = ~ _376;
    assign _1381 = _1380 & _417;
    assign _1383 = _1381 & _1382;
    assign _1421 = _1383 & _1420;
    assign _1423 = _1421 & _1422;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1426 <= _586;
        else
            _1426 <= _1423;
    end
    assign _1373 = _919 & _376;
    assign _1374 = ~ _1373;
    assign _1371 = g_bitpos == _3140;
    assign _1362 = g_cnt[5:0];
    assign _1363 = _1362 < _366;
    assign _1364 = ~ _1363;
    assign _1358 = g_cnt[15:6];
    assign _1360 = _1358 == _3377;
    assign _1361 = ~ _1360;
    assign _1365 = _1361 | _1364;
    assign _1342 = ~ g_hunt;
    assign _6283 = ~ _927;
    assign _6284 = _417 & _6283;
    assign _6285 = _6284 | _1385;
    assign _6288 = _6285 ? _2789 : _3436;
    assign _6276 = ~ _1409;
    assign _6277 = _1401 & _6276;
    assign _6278 = _963 | _6277;
    assign _6279 = _6278 | _6268;
    assign _6281 = _6279 ? _3436 : _6275;
    assign _6262 = g_run + _908;
    assign _6259 = g_run + _908;
    assign _6255 = vdd == g_last;
    assign _6253 = g_run == _867;
    assign _6254 = ~ _6253;
    assign _6256 = _6254 & _6255;
    assign _6260 = _6256 ? _6259 : _908;
    assign _6251 = _404 == _3436;
    assign _6263 = _6251 ? _6262 : _6260;
    assign _6264 = _6263 == _260;
    assign _6245 = g_run + _908;
    assign _6241 = gnd == g_last;
    assign _6239 = g_run == _867;
    assign _6240 = ~ _6239;
    assign _6242 = _6240 & _6241;
    assign _6246 = _6242 ? _6245 : _908;
    assign _6237 = _404 == _3436;
    assign _6248 = _6237 ? _867 : _6246;
    assign _6249 = _6248 == _260;
    assign _6265 = _1171 ? _6264 : _6249;
    assign _6266 = _1148 & _6265;
    assign _6267 = ~ _6266;
    assign _6233 = g_left == _5068;
    assign _6231 = g_left == _5293;
    assign _6234 = _5045 ? _6233 : _6231;
    assign _6226 = g_cnt + _6909;
    assign _6227 = _6226 == _1355;
    assign _6224 = g_cnt == _1355;
    assign _6228 = _1357 ? _6227 : _6224;
    assign _6222 = ~ _1180;
    assign _6220 = ~ g_hunt;
    assign _6221 = _1123 & _6220;
    assign _6223 = _6221 & _6222;
    assign _6229 = _6223 & _6228;
    assign _6235 = _6229 & _6234;
    assign _6268 = _6235 & _6267;
    assign _6270 = _6268 ? _2761 : _6219;
    assign _6272 = _1180 ? _3996 : _6270;
    assign _6216 = _1409 ? _6214 : _2761;
    assign _6210 = _957 & _946;
    assign _6212 = _6210 ? _3436 : g_mode;
    assign _6214 = _1387 ? _3436 : _6212;
    assign _6217 = _1401 ? _6216 : _6214;
    assign _5541 = _1409 ? _5540 : _5513;
    assign _5542 = _1401 ? _5541 : _5513;
    assign _257 = _5542;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5513 <= _586;
        else
            _5513 <= _257;
    end
    assign _5554 = ~ _5540;
    assign _5552 = ~ f_lane1_out;
    assign _5553 = _5540 ? f_lane1_out : _5552;
    always @* begin
        case (_411)
        0:
            _5555 = _5540;
        1:
            _5555 = _5553;
        2:
            _5555 = _5554;
        default:
            _5555 = _5540;
        endcase
    end
    assign _5556 = _1409 ? _5555 : _588;
    assign _5557 = _1401 ? _5556 : f_lane1_out;
    assign _5549 = ~ _1400;
    assign _5546 = _411 == _3436;
    assign _5543 = ~ _417;
    assign _5544 = _924 & _5543;
    assign _5547 = _5544 & _5546;
    assign _5548 = _5547 & _1122;
    assign _5550 = _5548 & _5549;
    assign _5558 = _5550 ? _5513 : _5557;
    assign _5560 = _1138 ? _588 : _5558;
    assign _5562 = _1380 ? _588 : _5560;
    assign _5564 = _919 ? _588 : _5562;
    assign _5566 = _917 ? _588 : _5564;
    assign _258 = _5566;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _258;
    end
    assign _1136 = _939 == f_lane1_out;
    assign _1137 = ~ _1136;
    assign _1089 = _1083 == _2515;
    assign _1086 = _1002 == _1083;
    assign _1077 = _390[15:2];
    assign _1078 = { _3996,
                     _1077 };
    assign _1074 = _390[15:1];
    assign _1075 = { _586,
                     _1074 };
    assign _1079 = _1075 + _1078;
    assign _1071 = _390[15:1];
    assign _1072 = { _586,
                     _1071 };
    assign _1069 = _417 & _948;
    assign _1080 = _1069 ? _1079 : _1072;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1083 <= _2515;
        else
            _1083 <= _1080;
    end
    assign _1084 = g_ph == _1083;
    assign _1068 = ~ _1067;
    assign _1085 = _1068 & _1084;
    assign _1087 = _1061 ? _1086 : _1085;
    assign _1090 = _960 ? _1089 : _1087;
    assign _6202 = ~ _1041;
    assign _6200 = ~ _1160;
    assign _6198 = ~ _927;
    assign _6199 = _948 & _6198;
    assign _6201 = _6199 & _6200;
    assign _6203 = _6201 & _6202;
    assign _6196 = ~ _5023;
    assign _6197 = g_hunt & _6196;
    assign _6204 = _6197 & _6203;
    assign _6205 = _1337 ? _6204 : _6195;
    assign _1178 = _1171 == _1177;
    assign _1179 = ~ _1178;
    assign _260 = host_lane1_stuff_len;
    assign _6187 = g_run + _908;
    assign _6188 = _1171 ? _6187 : _867;
    assign _6183 = g_run + _908;
    assign _6179 = _1171 == g_last;
    assign _6177 = g_run == _867;
    assign _6178 = ~ _6177;
    assign _6180 = _6178 & _6179;
    assign _6184 = _6180 ? _6183 : _908;
    assign _6175 = _404 == _3436;
    assign _6189 = _6175 ? _6188 : _6184;
    assign _6190 = _1180 ? _6173 : _6189;
    assign _6169 = g_run + _908;
    assign _6170 = _5540 ? _6169 : _867;
    assign _6165 = g_run + _908;
    assign _5569 = _1180 ? _5568 : _1171;
    assign _5567 = _1409 ? _5540 : g_last;
    assign _5568 = _1401 ? _5567 : g_last;
    assign _5570 = _1123 ? _5569 : _5568;
    assign _5572 = _919 ? _588 : _5570;
    assign _261 = _5572;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_last <= vdd;
        else
            g_last <= _261;
    end
    assign _1176 = ~ g_last;
    assign _1173 = _404 == _2789;
    assign _1177 = _1173 ? _1176 : gnd;
    assign _5537 = _5529[7:7];
    assign _5536 = _5529[6:6];
    assign _5535 = _5529[5:5];
    assign _5534 = _5529[4:4];
    assign _5533 = _5529[3:3];
    assign _5532 = _5529[2:2];
    assign _5531 = _5529[1:1];
    assign _5527 = _5519[7:7];
    assign _5526 = _5519[6:6];
    assign _5525 = _5519[5:5];
    assign _5524 = _5519[4:4];
    assign _5523 = _5519[3:3];
    assign _5522 = _5519[2:2];
    assign _5521 = _5519[1:1];
    assign _5520 = _5519[0:0];
    assign _5528 = { _5520,
                     _5521,
                     _5522,
                     _5523,
                     _5524,
                     _5525,
                     _5526,
                     _5527 };
    assign _5529 = _280 ? _5519 : _5528;
    assign _5530 = _5529[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5538 = _5530;
        1:
            _5538 = _5531;
        2:
            _5538 = _5532;
        3:
            _5538 = _5533;
        4:
            _5538 = _5534;
        5:
            _5538 = _5535;
        6:
            _5538 = _5536;
        default:
            _5538 = _5537;
        endcase
    end
    assign _263 = host_lane1_crc_inv;
    assign _265 = host_lane1_init;
    assign _5608 = g_crc[30:0];
    assign _5610 = { _5608,
                     _586 };
    assign _5601 = g_crc[31:31];
    assign _5602 = _1171 ^ _5601;
    assign _5604 = _5602 ? _267 : _2834;
    assign _5598 = g_crc[30:0];
    assign _5600 = { _5598,
                     _586 };
    assign _5605 = _5600 ^ _5604;
    assign _5594 = g_cnt[5:0];
    assign _5595 = _5594 < _368;
    assign _5596 = ~ _5595;
    assign _5589 = g_cnt[15:6];
    assign _5591 = _5589 == _3377;
    assign _5592 = ~ _5591;
    assign _5588 = ~ _394;
    assign _5593 = _5588 | _5592;
    assign _5597 = _5593 | _5596;
    assign _5606 = _5597 ? _5605 : _5587;
    assign _5607 = _1357 ? _5606 : _5587;
    assign _5611 = _5045 ? _5610 : _5607;
    assign _5612 = _1337 ? _5611 : _5587;
    assign _5613 = _1180 ? _5587 : _5612;
    assign _267 = host_lane1_poly;
    assign _5579 = g_crc[31:31];
    assign _5580 = _5540 ^ _5579;
    assign _5582 = _5580 ? _267 : _2834;
    assign _5576 = g_crc[30:0];
    assign _5578 = { _5576,
                     _586 };
    assign _5583 = _5578 ^ _5582;
    assign _5573 = g_crc[30:0];
    assign _5575 = { _5573,
                     _586 };
    assign _5584 = g_data_left ? _5583 : _5575;
    assign _5585 = _1153 ? g_crc : _5584;
    assign _5586 = _1409 ? _5585 : g_crc;
    assign _5587 = _1401 ? _5586 : g_crc;
    assign _5614 = _1123 ? _5613 : _5587;
    assign _5615 = _919 ? _265 : _5614;
    assign _5617 = _917 ? _2834 : _5615;
    assign _268 = _5617;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_crc <= _2834;
        else
            g_crc <= _268;
    end
    assign _5049 = g_crc[31:31];
    assign _5050 = _5049 ^ _263;
    assign _5539 = g_data_left ? _5538 : _5050;
    assign _5540 = _1153 ? _1177 : _5539;
    assign _6161 = _5540 == g_last;
    assign _6159 = g_run == _867;
    assign _6160 = ~ _6159;
    assign _6162 = _6160 & _6161;
    assign _6166 = _6162 ? _6165 : _908;
    assign _6157 = _404 == _3436;
    assign _6171 = _6157 ? _6170 : _6166;
    assign _6172 = _1409 ? _6171 : g_run;
    assign _1119 = f_strobes[7:7];
    assign _1118 = f_strobes[6:6];
    assign _1117 = f_strobes[5:5];
    assign _1116 = f_strobes[4:4];
    assign _1115 = f_strobes[3:3];
    assign _1114 = f_strobes[2:2];
    assign _1113 = f_strobes[1:1];
    assign _4324 = ~ _1400;
    assign _4317 = _1401 & _4316;
    assign _5618 = _4317 ? _1409 : g_ck_slot;
    assign _4310 = _1138 | _1380;
    assign _4311 = _4310 | _919;
    assign _4312 = _4311 | _917;
    assign _5620 = _4312 ? _586 : _5618;
    assign _269 = _5620;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_ck_slot <= _586;
        else
            g_ck_slot <= _269;
    end
    assign _4315 = ~ _413;
    assign _271 = host_lane1_ck_en;
    assign _4313 = ~ _417;
    assign _4314 = _4313 & _271;
    assign _4316 = _4314 & _4315;
    assign _4318 = _4316 & _924;
    assign _4322 = _4318 & g_ck_slot;
    assign _4323 = _4322 & _1122;
    assign f_strobe1 = _4323 & _4324;
    assign _4346 = ~ _1272;
    assign _4339 = _1273 & _4338;
    assign _5880 = _4339 ? _1281 : g_ck_slot_0;
    assign _5651 = _1281 ? _5650 : _5623;
    assign _5652 = _1273 ? _5651 : _5623;
    assign _272 = _5652;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5623 <= _586;
        else
            _5623 <= _272;
    end
    assign _5867 = ~ _5650;
    assign _5865 = ~ f_lane0_out;
    assign _5866 = _5650 ? f_lane0_out : _5865;
    assign _5655 = _907 ? _5654 : _898;
    assign _5653 = _1281 ? _5650 : g_last_0;
    assign _5654 = _1273 ? _5653 : g_last_0;
    assign _5656 = _850 ? _5655 : _5654;
    assign _5658 = _640 ? _588 : _5656;
    assign _273 = _5658;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_last_0 <= vdd;
        else
            g_last_0 <= _273;
    end
    assign _903 = ~ g_last_0;
    assign _900 = _469 == _2789;
    assign _904 = _900 ? _903 : gnd;
    assign _5647 = _5639[7:7];
    assign _5646 = _5639[6:6];
    assign _5645 = _5639[5:5];
    assign _5644 = _5639[4:4];
    assign _5643 = _5639[3:3];
    assign _5642 = _5639[2:2];
    assign _5641 = _5639[1:1];
    assign _5637 = _5629[7:7];
    assign _5636 = _5629[6:6];
    assign _5635 = _5629[5:5];
    assign _5634 = _5629[4:4];
    assign _5633 = _5629[3:3];
    assign _5632 = _5629[2:2];
    assign _5631 = _5629[1:1];
    assign _5667 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5669 = _5666 ? _586 : _5667;
    assign _5671 = _5664 ? _586 : _5669;
    assign _274 = _5671;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3216 <= _586;
        else
            _3216 <= _274;
    end
    assign _5675 = _3216 ? _634 : _5674;
    assign _275 = _5675;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5674 <= _613;
        else
            _5674 <= _275;
    end
    assign _276 = _5674;
    assign _4796 = _4608 == _4230;
    assign _4797 = _4605 & _4796;
    assign _4794 = 9'b000000000;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4798 <= _4794;
        else
            if (_4797)
                _4798 <= _4598;
    end
    assign _4790 = _4608 == _4224;
    assign _4791 = _4605 & _4790;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4792 <= _4794;
        else
            if (_4791)
                _4792 <= _4598;
    end
    assign _4784 = _4608 == _4218;
    assign _4785 = _4605 & _4784;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4786 <= _4794;
        else
            if (_4785)
                _4786 <= _4598;
    end
    assign _4778 = _4608 == _4212;
    assign _4779 = _4605 & _4778;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4780 <= _4794;
        else
            if (_4779)
                _4780 <= _4598;
    end
    assign _4772 = _4608 == _4206;
    assign _4773 = _4605 & _4772;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4774 <= _4794;
        else
            if (_4773)
                _4774 <= _4598;
    end
    assign _4766 = _4608 == _4200;
    assign _4767 = _4605 & _4766;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4768 <= _4794;
        else
            if (_4767)
                _4768 <= _4598;
    end
    assign _4760 = _4608 == _4194;
    assign _4761 = _4605 & _4760;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4762 <= _4794;
        else
            if (_4761)
                _4762 <= _4598;
    end
    assign _4754 = _4608 == _4188;
    assign _4755 = _4605 & _4754;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4756 <= _4794;
        else
            if (_4755)
                _4756 <= _4598;
    end
    assign _4748 = _4608 == _4182;
    assign _4749 = _4605 & _4748;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4750 <= _4794;
        else
            if (_4749)
                _4750 <= _4598;
    end
    assign _4742 = _4608 == _4176;
    assign _4743 = _4605 & _4742;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4744 <= _4794;
        else
            if (_4743)
                _4744 <= _4598;
    end
    assign _4736 = _4608 == _4170;
    assign _4737 = _4605 & _4736;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4738 <= _4794;
        else
            if (_4737)
                _4738 <= _4598;
    end
    assign _4730 = _4608 == _4164;
    assign _4731 = _4605 & _4730;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4732 <= _4794;
        else
            if (_4731)
                _4732 <= _4598;
    end
    assign _4724 = _4608 == _4158;
    assign _4725 = _4605 & _4724;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4726 <= _4794;
        else
            if (_4725)
                _4726 <= _4598;
    end
    assign _4718 = _4608 == _4152;
    assign _4719 = _4605 & _4718;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4720 <= _4794;
        else
            if (_4719)
                _4720 <= _4598;
    end
    assign _4712 = _4608 == _4146;
    assign _4713 = _4605 & _4712;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4714 <= _4794;
        else
            if (_4713)
                _4714 <= _4598;
    end
    assign _4706 = _4608 == _4140;
    assign _4707 = _4605 & _4706;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4708 <= _4794;
        else
            if (_4707)
                _4708 <= _4598;
    end
    assign _4700 = _4608 == _4134;
    assign _4701 = _4605 & _4700;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4702 <= _4794;
        else
            if (_4701)
                _4702 <= _4598;
    end
    assign _4694 = _4608 == _4128;
    assign _4695 = _4605 & _4694;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4696 <= _4794;
        else
            if (_4695)
                _4696 <= _4598;
    end
    assign _4688 = _4608 == _4122;
    assign _4689 = _4605 & _4688;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4690 <= _4794;
        else
            if (_4689)
                _4690 <= _4598;
    end
    assign _4682 = _4608 == _4116;
    assign _4683 = _4605 & _4682;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4684 <= _4794;
        else
            if (_4683)
                _4684 <= _4598;
    end
    assign _4676 = _4608 == _4110;
    assign _4677 = _4605 & _4676;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4678 <= _4794;
        else
            if (_4677)
                _4678 <= _4598;
    end
    assign _4670 = _4608 == _4104;
    assign _4671 = _4605 & _4670;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4672 <= _4794;
        else
            if (_4671)
                _4672 <= _4598;
    end
    assign _4664 = _4608 == _4098;
    assign _4665 = _4605 & _4664;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4666 <= _4794;
        else
            if (_4665)
                _4666 <= _4598;
    end
    assign _4658 = _4608 == _4092;
    assign _4659 = _4605 & _4658;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4660 <= _4794;
        else
            if (_4659)
                _4660 <= _4598;
    end
    assign _4652 = _4608 == _4086;
    assign _4653 = _4605 & _4652;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4654 <= _4794;
        else
            if (_4653)
                _4654 <= _4598;
    end
    assign _4646 = _4608 == _4080;
    assign _4647 = _4605 & _4646;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4648 <= _4794;
        else
            if (_4647)
                _4648 <= _4598;
    end
    assign _4640 = _4608 == _4074;
    assign _4641 = _4605 & _4640;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4642 <= _4794;
        else
            if (_4641)
                _4642 <= _4598;
    end
    assign _4634 = _4608 == _4068;
    assign _4635 = _4605 & _4634;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4636 <= _4794;
        else
            if (_4635)
                _4636 <= _4598;
    end
    assign _4628 = _4608 == _4062;
    assign _4629 = _4605 & _4628;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4630 <= _4794;
        else
            if (_4629)
                _4630 <= _4598;
    end
    assign _4622 = _4608 == _4056;
    assign _4623 = _4605 & _4622;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4624 <= _4794;
        else
            if (_4623)
                _4624 <= _4598;
    end
    assign _4616 = _4608 == _3332;
    assign _4617 = _4605 & _4616;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4618 <= _4794;
        else
            if (_4617)
                _4618 <= _4598;
    end
    assign _5677 = _4608 + _3332;
    assign _5678 = _4605 ? _5677 : _4608;
    assign _277 = _5678;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4608 <= _3330;
        else
            _4608 <= _277;
    end
    assign _4610 = _4608 == _3330;
    assign _4611 = _4605 & _4610;
    assign _5685 = _1336 & _1430;
    assign _5686 = _5685 ? g_byte : _5683;
    assign _5684 = _5680 ? g_byte : _5683;
    assign _5687 = _1434 ? _5686 : _5684;
    assign _278 = _5687;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5683 <= _613;
        else
            _5683 <= _278;
    end
    assign _5705 = g_byte[7:1];
    assign _5706 = { _1171,
                     _5705 };
    assign _5703 = g_byte[6:0];
    assign _5704 = { _5703,
                     _1171 };
    assign _280 = host_lane1_lsb_first;
    assign _5707 = _280 ? _5706 : _5704;
    assign _5708 = _1366 ? _5707 : _5702;
    assign _5709 = _1357 ? _5708 : _5702;
    assign _5710 = _1337 ? _5709 : _5702;
    assign _5711 = _1180 ? _5702 : _5710;
    assign _633 = _488[127:120];
    assign _632 = _488[119:112];
    assign _631 = _488[111:104];
    assign _630 = _488[103:96];
    assign _629 = _488[95:88];
    assign _628 = _488[87:80];
    assign _627 = _488[79:72];
    assign _626 = _488[71:64];
    assign _625 = _488[63:56];
    assign _624 = _488[55:48];
    assign _623 = _488[47:40];
    assign _622 = _488[39:32];
    assign _621 = _488[31:24];
    assign _620 = _488[23:16];
    assign _619 = _488[15:8];
    assign _618 = _488[7:0];
    assign _5694 = _5693[3:0];
    assign _281 = _5694;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _617 <= _2752;
        else
            _617 <= _281;
    end
    always @* begin
        case (_617)
        0:
            _634 = _618;
        1:
            _634 = _619;
        2:
            _634 = _620;
        3:
            _634 = _621;
        4:
            _634 = _622;
        5:
            _634 = _623;
        6:
            _634 = _624;
        7:
            _634 = _625;
        8:
            _634 = _626;
        9:
            _634 = _627;
        10:
            _634 = _628;
        11:
            _634 = _629;
        12:
            _634 = _630;
        13:
            _634 = _631;
        14:
            _634 = _632;
        default:
            _634 = _633;
        endcase
    end
    assign _5698 = _3252 ? _634 : _5697;
    assign _282 = _5698;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5697 <= _613;
        else
            _5697 <= _282;
    end
    assign _283 = _5697;
    assign _5514 = ~ _417;
    assign _5515 = _401 & _5514;
    assign _5516 = _5515 ? _283 : _4800;
    assign _5518 = _3050 ? _1325 : _5516;
    assign _5519 = _3045 ? _5518 : g_byte;
    assign _5699 = g_data_left ? _5519 : g_byte;
    assign _5700 = _1153 ? g_byte : _5699;
    assign _5701 = _1409 ? _5700 : g_byte;
    assign _5702 = _1401 ? _5701 : g_byte;
    assign _5712 = _1123 ? _5711 : _5702;
    assign _284 = _5712;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_byte <= _613;
        else
            g_byte <= _284;
    end
    assign _5787 = _1336 ? _5683 : g_byte;
    assign _5720 = _5719 ? f_eng_d : _5717;
    assign _5718 = _5714 ? f_eng_d : _5717;
    assign _5721 = _2577 ? _5720 : _5718;
    assign _5722 = _298 ? _5717 : _5721;
    assign _285 = _5722;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5717 <= _613;
        else
            _5717 <= _285;
    end
    assign _4584 = f_rx_sr[0:0];
    assign _4586 = { _4584,
                     _3431 };
    assign _4582 = f_rx_sr[7:7];
    assign _4583 = { _3431,
                     _4582 };
    assign _4587 = f_rx_msb ? _4586 : _4583;
    assign _4577 = f_rx_sr[1:0];
    assign _4579 = { _4577,
                     _5293 };
    assign _4575 = f_rx_sr[7:6];
    assign _4576 = { _5293,
                     _4575 };
    assign _4580 = f_rx_msb ? _4579 : _4576;
    assign _4570 = f_rx_sr[2:0];
    assign _4572 = { _4570,
                     _3330 };
    assign _4568 = f_rx_sr[7:5];
    assign _4569 = { _3330,
                     _4568 };
    assign _4573 = f_rx_msb ? _4572 : _4569;
    assign _4563 = f_rx_sr[3:0];
    assign _4565 = { _4563,
                     _2752 };
    assign _4561 = f_rx_sr[7:4];
    assign _4562 = { _2752,
                     _4561 };
    assign _4566 = f_rx_msb ? _4565 : _4562;
    assign _4556 = f_rx_sr[4:0];
    assign _4558 = { _4556,
                     _867 };
    assign _4554 = f_rx_sr[7:3];
    assign _4555 = { _867,
                     _4554 };
    assign _4559 = f_rx_msb ? _4558 : _4555;
    assign _4549 = f_rx_sr[5:0];
    assign _4551 = { _4549,
                     _3996 };
    assign _4547 = f_rx_sr[7:2];
    assign _4548 = { _3996,
                     _4547 };
    assign _4552 = f_rx_msb ? _4551 : _4548;
    assign _4542 = f_rx_sr[6:0];
    assign _4544 = { _4542,
                     _586 };
    assign _4540 = f_rx_sr[7:1];
    assign _4541 = { _586,
                     _4540 };
    assign _4545 = f_rx_msb ? _4544 : _4541;
    assign _5726 = f_a_rx_op == _3436;
    assign _5728 = _5726 ? _588 : f_rx_msb;
    assign _5724 = f_a_rx_op == _2789;
    assign _5730 = _5724 ? _586 : _5728;
    assign _5731 = f_act_en ? _5730 : f_rx_msb;
    assign _286 = _5731;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_rx_msb <= _586;
        else
            f_rx_msb <= _286;
    end
    assign _4538 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4533 = f_rx_n[2:0];
    assign _4534 = _867 - _4533;
    always @* begin
        case (_4534)
        0:
            _4588 = _4538;
        1:
            _4588 = _4545;
        2:
            _4588 = _4552;
        3:
            _4588 = _4559;
        4:
            _4588 = _4566;
        5:
            _4588 = _4573;
        6:
            _4588 = _4580;
        default:
            _4588 = _4587;
        endcase
    end
    assign _5749 = _5233[3:0];
    assign _5748 = f_rx_sr[3:0];
    assign _5750 = { _5748,
                     _5749 };
    assign _5746 = _5233[1:0];
    assign _5745 = f_rx_sr[5:0];
    assign _5747 = { _5745,
                     _5746 };
    assign _5743 = _5233[0:0];
    assign _5742 = f_rx_sr[6:0];
    assign _5744 = { _5742,
                     _5743 };
    always @* begin
        case (_5227)
        0:
            _5751 = _5744;
        1:
            _5751 = _5747;
        2:
            _5751 = _5750;
        default:
            _5751 = _5233;
        endcase
    end
    assign _5739 = f_rx_sr[7:4];
    assign _5738 = _5233[3:0];
    assign _5740 = { _5738,
                     _5739 };
    assign _5736 = f_rx_sr[7:2];
    assign _5735 = _5233[1:0];
    assign _5737 = { _5735,
                     _5736 };
    assign _5733 = f_rx_sr[7:1];
    always @* begin
        case (_5227)
        0:
            _5232 = _1329;
        1:
            _5232 = _4284;
        2:
            _5232 = _4285;
        default:
            _5232 = _1325;
        endcase
    end
    assign _5215 = _5213[7:4];
    assign _5216 = { _2752,
                     _5215 };
    assign _5211 = _5209[7:2];
    assign _5212 = { _3996,
                     _5211 };
    assign _5207 = _5205[7:1];
    assign _5208 = { _586,
                     _5207 };
    assign _288 = host_rx_inv;
    assign _5202 = { _288,
                     _288 };
    assign _5203 = { _5202,
                     _5202 };
    assign _5204 = { _5203,
                     _5203 };
    assign _5205 = f_pins_s ^ _5204;
    assign _5201 = _5198[0:0];
    assign _5209 = _5201 ? _5208 : _5205;
    assign _5200 = _5198[1:1];
    assign _5213 = _5200 ? _5212 : _5209;
    assign _5199 = _5198[2:2];
    assign _5217 = _5199 ? _5216 : _5213;
    assign _5233 = _5217 & _5232;
    assign _5732 = _5233[0:0];
    assign _5734 = { _5732,
                     _5733 };
    always @* begin
        case (_5227)
        0:
            _5741 = _5734;
        1:
            _5741 = _5737;
        2:
            _5741 = _5740;
        default:
            _5741 = _5233;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5752 = f_rx_sr;
        1:
            _5752 = _5741;
        2:
            _5752 = _5751;
        default:
            _5752 = f_rx_sr;
        endcase
    end
    assign _5753 = f_act_en ? _5752 : f_rx_sr;
    assign _289 = _5753;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_rx_sr <= _613;
        else
            f_rx_sr <= _289;
    end
    assign _4589 = f_partial ? _4588 : f_rx_sr;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_eng_d <= _613;
        else
            f_eng_d <= _4589;
    end
    assign _5719 = f_eng_wait & f_eng_push;
    assign _5782 = _5719 ? f_eng_wait : _586;
    assign _5713 = ~ f_eng_wait;
    assign _5714 = _5713 & f_eng_push;
    assign _5780 = _5714 ? _588 : f_eng_wait;
    assign _5770 = 4'b1000;
    assign _5769 = _5767[3:0];
    assign _5225 = _291[4:3];
    assign _291 = host_rx_group;
    assign _5222 = _291[2:0];
    assign _5198 = _5197[2:0];
    assign _5223 = _5198 == _5222;
    assign _5226 = _5223 ? _5225 : _3996;
    assign _5196 = _293[39:35];
    assign _5195 = _293[34:30];
    assign _5194 = _293[29:25];
    assign _5193 = _293[24:20];
    assign _5192 = _293[19:15];
    assign _5191 = _293[14:10];
    assign _5190 = _293[9:5];
    assign _293 = host_rx_map;
    assign _5189 = _293[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5197 = _5189;
        1:
            _5197 = _5190;
        2:
            _5197 = _5191;
        3:
            _5197 = _5192;
        4:
            _5197 = _5193;
        5:
            _5197 = _5194;
        6:
            _5197 = _5195;
        default:
            _5197 = _5196;
        endcase
    end
    assign _5218 = _5197[4:3];
    assign _5220 = _5218 == _3996;
    assign _5221 = ~ _5220;
    assign _5227 = _5221 ? _5218 : _5226;
    always @* begin
        case (_5227)
        0:
            _5766 = _3332;
        1:
            _5766 = _4056;
        2:
            _5766 = _4068;
        default:
            _5766 = _4092;
        endcase
    end
    assign _5761 = { gnd,
                     f_rx_n };
    assign _5767 = _5761 + _5766;
    assign _5768 = _4092 < _5767;
    assign _5771 = _5768 ? _5770 : _5769;
    assign _5757 = f_a_rx_op == _2761;
    assign _5759 = _5757 ? _2752 : f_rx_n;
    assign _5755 = f_a_rx_op == _3436;
    assign _5772 = _5755 ? _5771 : _5759;
    assign _5754 = f_a_rx_op == _2789;
    assign _5773 = _5754 ? _5771 : _5772;
    assign _5774 = f_act_en ? _5773 : f_rx_n;
    assign _294 = _5774;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_rx_n <= _2752;
        else
            f_rx_n <= _294;
    end
    assign _2564 = f_rx_n == _2752;
    assign _2565 = ~ _2564;
    assign _2555 = _2042[102:100];
    assign _2554 = _2036[102:100];
    assign _2553 = _2030[102:100];
    assign _2552 = _1490[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2552;
        1:
            f_w_rx_pin = _2553;
        2:
            f_w_rx_pin = _2554;
        default:
            f_w_rx_pin = _2555;
        endcase
    end
    assign _2557 = f_w_rx_pin[0:0];
    assign _2551 = ~ f_entry_now;
    assign f_partial = _2551 & _2557;
    assign _2559 = ~ f_partial;
    assign _2566 = _2559 | _2565;
    assign _2544 = _2042[97:96];
    assign _2543 = _2036[97:96];
    assign _2542 = _2030[97:96];
    assign _2541 = _1490[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2541;
        1:
            f_w_rx_op = _2542;
        2:
            f_w_rx_op = _2543;
        default:
            f_w_rx_op = _2544;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3996 : f_w_rx_op;
    assign _2549 = f_a_rx_op == _2761;
    assign _2550 = f_act_en & _2549;
    assign _2567 = _2550 & _2566;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_eng_push <= _586;
        else
            f_eng_push <= _2567;
    end
    assign _2576 = f_eng_wait | f_eng_push;
    assign _2573 = _1336 | _1430;
    assign _2574 = ~ _2573;
    assign _2572 = ~ _1302;
    assign _2575 = _2572 & _2574;
    assign _2577 = _2575 & _2576;
    assign _5783 = _2577 ? _5782 : _5780;
    assign _296 = host_rx_commit;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _5777 <= _586;
        else
            _5777 <= f_viol_now;
    end
    assign _297 = _5777;
    assign _5778 = _297 & _296;
    assign _298 = _5778;
    assign _5785 = _298 ? _586 : _5783;
    assign _299 = _5785;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_eng_wait <= _586;
        else
            f_eng_wait <= _299;
    end
    assign _5786 = f_eng_wait ? _5717 : f_eng_d;
    assign _5788 = _1434 ? _5787 : _5786;
    assign _5789 = _1302 ? g_byte_0 : _5788;
    assign _300 = _5789;
    assign _301 = _300;
    assign _4597 = { gnd,
                     _301 };
    assign _303 = host_tx_data;
    assign _305 = host_tx_mark;
    assign _4596 = { _305,
                     _303 };
    assign _4598 = _422 ? _4597 : _4596;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4612 <= _4794;
        else
            if (_4611)
                _4612 <= _4598;
    end
    assign _5795 = _4595 + _3332;
    assign _5792 = ~ f_tx_empty;
    assign _3072 = ~ _417;
    assign _3073 = _401 & _3072;
    assign _3074 = ~ _3073;
    assign _3075 = _3071 & _3074;
    assign _3065 = ~ _483;
    assign _3066 = _485 & _3065;
    assign _3067 = ~ _3066;
    assign _3068 = _3064 & _3067;
    assign _3076 = _3068 | _3075;
    assign _3026 = f_a_tx_op == _3436;
    assign _3021 = _1554[28:27];
    assign _3019 = _2042[95:94];
    assign _3018 = _2036[95:94];
    assign _3017 = _2030[95:94];
    assign _3016 = _1490[95:94];
    always @* begin
        case (f_winner)
        0:
            _3020 = _3016;
        1:
            _3020 = _3017;
        2:
            _3020 = _3018;
        default:
            _3020 = _3019;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3021 : _3020;
    assign _3024 = f_a_tx_op == _2789;
    assign _3027 = _3024 | _3026;
    assign _5790 = f_act_en & _3027;
    assign _5791 = _5790 | _3076;
    assign _306 = _5791;
    assign _5793 = _306 & _5792;
    assign _5796 = _5793 ? _5795 : _4595;
    assign _307 = _5796;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _4595 <= _3330;
        else
            _4595 <= _307;
    end
    always @* begin
        case (_4595)
        0:
            _4799 = _4612;
        1:
            _4799 = _4618;
        2:
            _4799 = _4624;
        3:
            _4799 = _4630;
        4:
            _4799 = _4636;
        5:
            _4799 = _4642;
        6:
            _4799 = _4648;
        7:
            _4799 = _4654;
        8:
            _4799 = _4660;
        9:
            _4799 = _4666;
        10:
            _4799 = _4672;
        11:
            _4799 = _4678;
        12:
            _4799 = _4684;
        13:
            _4799 = _4690;
        14:
            _4799 = _4696;
        15:
            _4799 = _4702;
        16:
            _4799 = _4708;
        17:
            _4799 = _4714;
        18:
            _4799 = _4720;
        19:
            _4799 = _4726;
        20:
            _4799 = _4732;
        21:
            _4799 = _4738;
        22:
            _4799 = _4744;
        23:
            _4799 = _4750;
        24:
            _4799 = _4756;
        25:
            _4799 = _4762;
        26:
            _4799 = _4768;
        27:
            _4799 = _4774;
        28:
            _4799 = _4780;
        29:
            _4799 = _4786;
        30:
            _4799 = _4792;
        default:
            _4799 = _4798;
        endcase
    end
    assign _4800 = _4799[7:0];
    assign _5624 = ~ _483;
    assign _5625 = _485 & _5624;
    assign _5626 = _5625 ? _276 : _4800;
    assign _5628 = _3039 ? _1325 : _5626;
    assign _5803 = g_byte_0[7:1];
    assign _5804 = { _898,
                     _5803 };
    assign _5801 = g_byte_0[6:0];
    assign _5802 = { _5801,
                     _898 };
    assign _5805 = _310 ? _5804 : _5802;
    assign _5806 = _1238 ? _5805 : _5800;
    assign _5807 = _1229 ? _5806 : _5800;
    assign _5808 = _1209 ? _5807 : _5800;
    assign _5809 = _907 ? _5800 : _5808;
    assign _5797 = g_data_left_0 ? _5629 : g_byte_0;
    assign _5798 = _880 ? g_byte_0 : _5797;
    assign _5799 = _1281 ? _5798 : g_byte_0;
    assign _5800 = _1273 ? _5799 : g_byte_0;
    assign _5810 = _850 ? _5809 : _5800;
    assign _308 = _5810;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_byte_0 <= _613;
        else
            g_byte_0 <= _308;
    end
    assign _5629 = _3034 ? _5628 : g_byte_0;
    assign _5630 = _5629[0:0];
    assign _5638 = { _5630,
                     _5631,
                     _5632,
                     _5633,
                     _5634,
                     _5635,
                     _5636,
                     _5637 };
    assign _310 = host_lane0_lsb_first;
    assign _5639 = _310 ? _5629 : _5638;
    assign _5640 = _5639[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5648 = _5640;
        1:
            _5648 = _5641;
        2:
            _5648 = _5642;
        3:
            _5648 = _5643;
        4:
            _5648 = _5644;
        5:
            _5648 = _5645;
        6:
            _5648 = _5646;
        default:
            _5648 = _5647;
        endcase
    end
    assign _312 = host_lane0_crc_inv;
    assign _314 = host_lane0_init;
    assign _5846 = g_crc_0[30:0];
    assign _5848 = { _5846,
                     _586 };
    assign _5839 = g_crc_0[31:31];
    assign _5840 = _898 ^ _5839;
    assign _5842 = _5840 ? _316 : _2834;
    assign _5836 = g_crc_0[30:0];
    assign _5838 = { _5836,
                     _586 };
    assign _5843 = _5838 ^ _5842;
    assign _5832 = g_cnt_0[5:0];
    assign _5833 = _5832 < _433;
    assign _5834 = ~ _5833;
    assign _5827 = g_cnt_0[15:6];
    assign _5829 = _5827 == _3377;
    assign _5830 = ~ _5829;
    assign _5826 = ~ _461;
    assign _5831 = _5826 | _5830;
    assign _5835 = _5831 | _5834;
    assign _5844 = _5835 ? _5843 : _5825;
    assign _5845 = _1229 ? _5844 : _5825;
    assign _5849 = _5127 ? _5848 : _5845;
    assign _5850 = _1209 ? _5849 : _5825;
    assign _5851 = _907 ? _5825 : _5850;
    assign _316 = host_lane0_poly;
    assign _5817 = g_crc_0[31:31];
    assign _5818 = _5650 ^ _5817;
    assign _5820 = _5818 ? _316 : _2834;
    assign _5814 = g_crc_0[30:0];
    assign _5816 = { _5814,
                     _586 };
    assign _5821 = _5816 ^ _5820;
    assign _5811 = g_crc_0[30:0];
    assign _5813 = { _5811,
                     _586 };
    assign _5822 = g_data_left_0 ? _5821 : _5813;
    assign _5823 = _880 ? g_crc_0 : _5822;
    assign _5824 = _1281 ? _5823 : g_crc_0;
    assign _5825 = _1273 ? _5824 : g_crc_0;
    assign _5852 = _850 ? _5851 : _5825;
    assign _5853 = _640 ? _314 : _5852;
    assign _5855 = _638 ? _2834 : _5853;
    assign _317 = _5855;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_crc_0 <= _2834;
        else
            g_crc_0 <= _317;
    end
    assign _5131 = g_crc_0[31:31];
    assign _5132 = _5131 ^ _312;
    assign _5649 = g_data_left_0 ? _5648 : _5132;
    assign _5650 = _880 ? _904 : _5649;
    always @* begin
        case (_472)
        0:
            _5868 = _5650;
        1:
            _5868 = _5866;
        2:
            _5868 = _5867;
        default:
            _5868 = _5650;
        endcase
    end
    assign _5869 = _1281 ? _5868 : _588;
    assign _5870 = _1273 ? _5869 : f_lane0_out;
    assign _846 = f_strobes[7:7];
    assign _845 = f_strobes[6:6];
    assign _844 = f_strobes[5:5];
    assign _843 = f_strobes[4:4];
    assign _842 = f_strobes[3:3];
    assign _841 = f_strobes[2:2];
    assign _840 = f_strobes[1:1];
    assign _839 = f_strobes[0:0];
    assign _319 = host_lane0_samp_dly;
    always @* begin
        case (_319)
        0:
            f_samp0 = _839;
        1:
            f_samp0 = _840;
        2:
            f_samp0 = _841;
        3:
            f_samp0 = _842;
        4:
            f_samp0 = _843;
        5:
            f_samp0 = _844;
        6:
            f_samp0 = _845;
        default:
            f_samp0 = _846;
        endcase
    end
    assign _833 = ~ _827;
    assign _834 = _830 & _833;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _830 <= _586;
        else
            _830 <= _827;
    end
    assign _831 = ~ _830;
    assign _823 = _558[7:7];
    assign _822 = _558[6:6];
    assign _821 = _558[5:5];
    assign _820 = _558[4:4];
    assign _819 = _558[3:3];
    assign _818 = _558[2:2];
    assign _817 = _558[1:1];
    assign _816 = _558[0:0];
    assign _321 = host_lane0_clk_pin;
    always @* begin
        case (_321)
        0:
            _824 = _816;
        1:
            _824 = _817;
        2:
            _824 = _818;
        3:
            _824 = _819;
        4:
            _824 = _820;
        5:
            _824 = _821;
        6:
            _824 = _822;
        default:
            _824 = _823;
        endcase
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _827 <= _586;
        else
            _827 <= _824;
    end
    assign _832 = _827 & _831;
    assign _323 = host_lane0_clk_edge;
    assign _835 = _323 ? _834 : _832;
    assign _848 = _647 ? f_samp0 : _835;
    assign _1268 = g_ph_0 == _2515;
    assign _1265 = ~ _791;
    assign _1264 = ~ _785;
    assign _1266 = _1264 & _1265;
    assign _1269 = _1266 & _1268;
    assign _1270 = _681 ? vdd : _1269;
    assign _1263 = ~ _675;
    assign _1271 = _1263 & _1270;
    assign _1272 = _648 ? _848 : _1271;
    assign _5862 = ~ _1272;
    assign _5859 = _472 == _3436;
    assign _5856 = ~ _483;
    assign _5857 = _645 & _5856;
    assign _5860 = _5857 & _5859;
    assign _5861 = _5860 & _849;
    assign _5863 = _5861 & _5862;
    assign _5871 = _5863 ? _5623 : _5870;
    assign _5873 = _865 ? _588 : _5871;
    assign _5875 = _1252 ? _588 : _5873;
    assign _5877 = _640 ? _588 : _5875;
    assign _5879 = _638 ? _588 : _5877;
    assign _324 = _5879;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _324;
    end
    assign _863 = _660 == f_lane0_out;
    assign _864 = ~ _863;
    assign _857 = _472 == _3436;
    assign _858 = ~ _857;
    assign _854 = ~ _478;
    assign _326 = host_lane0_readback;
    assign _851 = ~ _483;
    assign _852 = _645 & _851;
    assign _853 = _852 & _326;
    assign _855 = _853 & _854;
    assign _859 = _855 & _858;
    assign _860 = _859 & _849;
    assign _865 = _860 & _864;
    assign _4332 = _865 | _1252;
    assign _4333 = _4332 | _640;
    assign _4334 = _4333 | _638;
    assign _5882 = _4334 ? _586 : _5880;
    assign _327 = _5882;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_ck_slot_0 <= _586;
        else
            g_ck_slot_0 <= _327;
    end
    assign _4337 = ~ _478;
    assign _329 = host_lane0_ck_en;
    assign _4335 = ~ _483;
    assign _4336 = _4335 & _329;
    assign _4338 = _4336 & _4337;
    assign _4340 = _4338 & _645;
    assign _4344 = _4340 & g_ck_slot_0;
    assign _4345 = _4344 & _849;
    assign f_strobe0 = _4345 & _4346;
    assign _5883 = f_strobe0 | f_strobe1;
    assign _330 = _5883;
    assign _5897 = f_strobes[6:0];
    assign _5898 = { _5897,
                     _330 };
    assign _5892 = f_lane_cmd == _3142;
    assign _5893 = _5892 & _417;
    assign _5894 = _5893 & _409;
    assign _5888 = f_lane_cmd == _908;
    assign _5889 = _5888 & _483;
    assign _5890 = _5889 & _476;
    assign _5895 = _5890 | _5894;
    assign _5885 = f_lane_cmd == _870;
    assign _5886 = _5885 | _509;
    assign _5896 = _5886 | _5895;
    assign _331 = _5896;
    assign _5900 = _331 ? _613 : _5898;
    assign _332 = _5900;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_strobes <= _613;
        else
            f_strobes <= _332;
    end
    assign _1112 = f_strobes[0:0];
    assign _334 = host_lane1_samp_dly;
    always @* begin
        case (_334)
        0:
            f_samp1 = _1112;
        1:
            f_samp1 = _1113;
        2:
            f_samp1 = _1114;
        3:
            f_samp1 = _1115;
        4:
            f_samp1 = _1116;
        5:
            f_samp1 = _1117;
        6:
            f_samp1 = _1118;
        default:
            f_samp1 = _1119;
        endcase
    end
    assign _1109 = ~ _1103;
    assign _1110 = _1106 & _1109;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1106 <= _586;
        else
            _1106 <= _1103;
    end
    assign _1107 = ~ _1106;
    assign _1099 = _558[7:7];
    assign _1098 = _558[6:6];
    assign _1097 = _558[5:5];
    assign _1096 = _558[4:4];
    assign _1095 = _558[3:3];
    assign _1094 = _558[2:2];
    assign _1093 = _558[1:1];
    assign _1092 = _558[0:0];
    assign _336 = host_lane1_clk_pin;
    always @* begin
        case (_336)
        0:
            _1100 = _1092;
        1:
            _1100 = _1093;
        2:
            _1100 = _1094;
        3:
            _1100 = _1095;
        4:
            _1100 = _1096;
        5:
            _1100 = _1097;
        6:
            _1100 = _1098;
        default:
            _1100 = _1099;
        endcase
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1103 <= _586;
        else
            _1103 <= _1100;
    end
    assign _1108 = _1103 & _1107;
    assign _338 = host_lane1_clk_edge;
    assign _1111 = _338 ? _1110 : _1108;
    assign _1121 = _926 ? f_samp1 : _1111;
    assign _1396 = g_ph == _2515;
    assign _1393 = ~ _1067;
    assign _1392 = ~ _1061;
    assign _1394 = _1392 & _1393;
    assign _1397 = _1394 & _1396;
    assign _1398 = _960 ? vdd : _1397;
    assign _1391 = ~ _954;
    assign _1399 = _1391 & _1398;
    assign _1400 = _927 ? _1121 : _1399;
    assign _1389 = ~ _417;
    assign _6154 = ~ _3264;
    assign _3262 = f_pkt_addr1 < _3132;
    assign _3263 = ~ _3262;
    assign _3257 = { gnd,
                     _604 };
    assign _340 = host_pkt1_start;
    assign _3256 = { gnd,
                     _340 };
    assign f_pkt_addr1 = _3256 + _3257;
    assign _3259 = f_pkt_addr1[12:12];
    assign _3260 = ~ _3259;
    assign _342 = host_pkt1_len;
    assign _5913 = 12'b000000000001;
    assign _5914 = _604 + _5913;
    assign _5911 = _604 + _5913;
    assign _5909 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5912 = _5909 ? _5911 : _604;
    assign _3266 = _401 & _417;
    assign _3267 = _3266 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _3267;
    assign _5902 = f_pkt_wr1 ? _586 : f_pkt_wv1;
    assign _5904 = f_pkt_acc1 ? _588 : _5902;
    assign _5906 = f_spec_we ? _586 : _5904;
    assign _343 = _5906;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_wv1 <= _586;
        else
            f_pkt_wv1 <= _343;
    end
    assign _3192 = ~ f_pkt_wv1;
    assign _3271 = _3192 | f_pkt_wr1;
    assign _3187 = _401 & _417;
    assign f_pkt_push1 = _1427 & _3187;
    assign _3272 = f_pkt_push1 & _3271;
    assign f_pkt_acc1 = _3272 & _3264;
    assign _5915 = f_pkt_acc1 ? _5914 : _5912;
    assign _5917 = _5908 ? _2850 : _5915;
    assign _344 = _5917;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _604 <= _2850;
        else
            _604 <= _344;
    end
    assign _3255 = _604 < _342;
    assign _3261 = _3255 & _3260;
    assign _3264 = _3261 & _3263;
    assign _3253 = ~ _3252;
    assign _3248 = ~ _3247;
    assign _3088 = _957 | _924;
    assign _5925 = _5908 ? _588 : _3242;
    assign _5927 = _5923 ? _586 : _5925;
    assign _345 = _5927;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3242 <= _586;
        else
            _3242 <= _345;
    end
    assign _3238 = ~ _417;
    assign _3239 = _401 & _3238;
    assign _3243 = _3239 & _3242;
    assign _3244 = _3243 & _3088;
    assign _3249 = _3244 & _3248;
    assign _3254 = _3249 & _3253;
    assign f_pkt_tx_req1 = _3254 & _3264;
    assign _3268 = f_pkt_tx_req1 | _3267;
    assign _5946 = f_pkt_wr0 ? _586 : f_pkt_wv0;
    assign _530 = 7'b1000000;
    assign _5931 = _530 < _347;
    assign _347 = host_spec_locs;
    assign _5929 = _347 == _3431;
    assign _5932 = _5929 | _5931;
    assign _5934 = _5932 ? _530 : _347;
    assign _5935 = f_spec_we ? _5934 : _532;
    assign _348 = _5935;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _532 <= _530;
        else
            _532 <= _348;
    end
    assign _3132 = { _532,
                     _5293 };
    assign _3226 = f_pkt_addr0 < _3132;
    assign _3227 = ~ _3226;
    assign _3221 = { gnd,
                     _607 };
    assign _350 = host_pkt0_start;
    assign _3220 = { gnd,
                     _350 };
    assign f_pkt_addr0 = _3220 + _3221;
    assign _3223 = f_pkt_addr0[12:12];
    assign _3224 = ~ _3223;
    assign _352 = host_pkt0_len;
    assign _5941 = _607 + _5913;
    assign _5938 = _607 + _5913;
    assign _5936 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5939 = _5936 ? _5938 : _607;
    assign _5942 = f_pkt_acc0 ? _5941 : _5939;
    assign _5944 = _5666 ? _2850 : _5942;
    assign _353 = _5944;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _607 <= _2850;
        else
            _607 <= _353;
    end
    assign _3219 = _607 < _352;
    assign _3225 = _3219 & _3224;
    assign _3228 = _3225 & _3227;
    assign f_pkt_wr0 = f_pkt_g0 & _3234;
    assign _3278 = ~ f_pkt_wv0;
    assign _3282 = _3278 | f_pkt_wr0;
    assign _3276 = _485 & _483;
    assign f_pkt_push0 = _1299 & _3276;
    assign _3283 = f_pkt_push0 & _3282;
    assign f_pkt_acc0 = _3283 & _3228;
    assign _5948 = f_pkt_acc0 ? _588 : _5946;
    assign _355 = host_spec_locs_we;
    assign f_spec_we = _355 & _548;
    assign _5950 = f_spec_we ? _586 : _5948;
    assign _356 = _5950;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pkt_wv0 <= _586;
        else
            f_pkt_wv0 <= _356;
    end
    assign _3230 = _485 & _483;
    assign _3234 = _3230 & f_pkt_wv0;
    assign _3235 = f_pkt_tx_req0 | _3234;
    assign _3236 = ~ _3235;
    assign _3237 = _3201 & _3236;
    assign f_pkt_g1 = _3237 & _3268;
    assign _5951 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5953 = _5908 ? _586 : _5951;
    assign _5955 = _5923 ? _586 : _5953;
    assign _357 = _5955;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3252 <= _586;
        else
            _3252 <= _357;
    end
    assign _6147 = _3252 ? _588 : _3247;
    assign _358 = _3247;
    assign _3049 = ~ _358;
    assign _3047 = ~ _417;
    assign _3048 = _401 & _3047;
    assign _3050 = _3048 ? _3049 : f_tx_empty;
    assign _3070 = ~ _3050;
    assign _5963 = g_bitpos + _908;
    assign _5964 = _1366 ? _5963 : _5961;
    assign _5965 = _1357 ? _5964 : _5961;
    assign _5966 = _1337 ? _5965 : _5961;
    assign _5967 = _1180 ? _5961 : _5966;
    assign _5957 = g_bitpos + _908;
    assign _5958 = g_data_left ? _5957 : g_bitpos;
    assign _5959 = _1153 ? g_bitpos : _5958;
    assign _5960 = _1409 ? _5959 : g_bitpos;
    assign _5961 = _1401 ? _5960 : g_bitpos;
    assign _5968 = _1123 ? _5967 : _5961;
    assign _5970 = _919 ? _867 : _5968;
    assign _359 = _5970;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_bitpos <= _867;
        else
            g_bitpos <= _359;
    end
    assign _3044 = g_bitpos == _867;
    assign _5986 = _5985 ? _5983 : g_lim;
    assign _5987 = g_len_cap ? _5986 : g_lim;
    assign _360 = _5987;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_lim <= _613;
        else
            g_lim <= _360;
    end
    assign _1354 = { _613,
                     g_lim };
    assign _362 = host_lane1_frame_bits;
    assign _5978 = g_sr[3:0];
    assign _364 = host_lane1_len_max;
    assign _5979 = _364 < _5978;
    assign _5980 = _5979 ? _364 : _5978;
    assign _5982 = { _586,
                     _5980,
                     _867 };
    assign _366 = host_lane1_skip;
    assign _5976 = { _3996,
                     _366 };
    assign _5983 = _5976 + _5982;
    assign _5984 = { _613,
                     _5983 };
    assign _5985 = _5984 < _362;
    assign _6008 = _5985 ? _588 : g_len_known;
    assign _368 = host_lane1_len_pos;
    assign _5994 = g_cnt[5:0];
    assign _5995 = _5994 == _368;
    assign _5990 = g_cnt[15:6];
    assign _5992 = _5990 == _3377;
    assign _5988 = ~ _394;
    assign _370 = host_lane1_len_en;
    assign _5989 = _370 & _5988;
    assign _5993 = _5989 & _5992;
    assign _5996 = _5993 & _5995;
    assign _5998 = _5996 ? _588 : g_len_cap;
    assign _5999 = _1357 ? _5998 : g_len_cap;
    assign _6000 = _1337 ? _5999 : g_len_cap;
    assign _6001 = _1180 ? g_len_cap : _6000;
    assign _6002 = _1123 ? _6001 : g_len_cap;
    assign _6004 = g_len_cap ? _586 : _6002;
    assign _6006 = _919 ? _586 : _6004;
    assign _371 = _6006;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_len_cap <= _586;
        else
            g_len_cap <= _371;
    end
    assign _6009 = g_len_cap ? _6008 : g_len_known;
    assign _6011 = _919 ? _586 : _6009;
    assign _372 = _6011;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_len_known <= _586;
        else
            g_len_known <= _372;
    end
    assign _1355 = g_len_known ? _1354 : _362;
    assign _6136 = g_cnt + _6909;
    assign _6137 = _1357 ? _6136 : _6134;
    assign _6138 = _1337 ? _6137 : _6134;
    assign _6139 = _1180 ? _6134 : _6138;
    assign _6130 = g_cnt + _6909;
    assign _6131 = g_data_left ? _6130 : g_cnt;
    assign _6132 = _1153 ? g_cnt : _6131;
    assign _374 = host_lane1_crc_width;
    assign _6121 = g_left - _5068;
    assign _5043 = ~ g_data_left;
    assign _376 = host_lane1_align;
    assign _6110 = _417 & _376;
    assign _378 = host_lane1_sync_mask;
    assign _380 = host_lane1_sync;
    assign _6013 = _411 == _2789;
    assign _6014 = _6013 ? _939 : g_prev;
    assign _6015 = _1123 ? _6014 : g_prev;
    assign _6017 = _919 ? _588 : _6015;
    assign _381 = _6017;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_prev <= vdd;
        else
            g_prev <= _381;
    end
    assign _1170 = _939 == g_prev;
    assign _6019 = _6018 ? _939 : _1166;
    assign _6020 = _1123 ? _1166 : _6019;
    assign _382 = _6020;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1166 <= _586;
        else
            _1166 <= _382;
    end
    assign _1162 = ~ _1041;
    assign _1040 = ~ g_slip;
    assign _1035 = _1032[17:0];
    assign _1031 = 19'b0000000000000000000;
    assign _1029 = _969 + _971;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1032 <= _1031;
        else
            _1032 <= _1029;
    end
    assign _1033 = _1032[18:18];
    assign _1034 = ~ _1033;
    assign _1036 = { _1034,
                     _1035 };
    assign _1027 = _1019[17:0];
    assign _1025 = _1019[18:18];
    assign _1026 = ~ _1025;
    assign _1028 = { _1026,
                     _1027 };
    assign _1037 = _1028 < _1036;
    assign _1022 = _1019[17:0];
    assign _1017 = ~ _997;
    assign _1016 = ~ _1015;
    assign _1018 = _1016 & _1017;
    assign _1012 = { gnd,
                     g_ph };
    assign _1005 = g_ph == _2515;
    assign _1006 = { _1005,
                     _1005 };
    assign _1007 = { _1006,
                     _1006 };
    assign _1008 = { _1007,
                     _1007 };
    assign _1009 = { _1008,
                     _1008 };
    assign _1010 = { _1009,
                     _1005 };
    assign _1003 = { gnd,
                     _1002 };
    assign _1011 = _1003 | _1010;
    assign _996 = ~ _995;
    assign _6089 = ~ g_hoff;
    assign _6086 = _957 & _946;
    assign _6087 = _6086 & _948;
    assign _6088 = _6087 ? _995 : g_hoff;
    assign _1063 = _1047 < g_ph;
    assign _1064 = ~ _1063;
    assign _1002 = g_ph - _6909;
    assign _6071 = g_ph + _6909;
    assign _6072 = _1067 ? _6071 : g_ph;
    assign _6073 = _1061 ? _1002 : _6072;
    assign _6075 = _960 ? _2515 : _6073;
    assign _6076 = _954 ? _1047 : _6075;
    assign _6078 = _6076 + _6909;
    assign _6054 = _6050 == _2467;
    assign _6046 = { gnd,
                     _390 };
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6049 <= _2467;
        else
            _6049 <= _6046;
    end
    assign _6041 = 17'b00000000000000001;
    assign _6040 = { gnd,
                     _390 };
    assign _6042 = _6040 - _6041;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6045 <= _2467;
        else
            _6045 <= _6042;
    end
    assign _384 = host_lane1_div_frac;
    assign _6058 = { gnd,
                     _384 };
    assign _6060 = _6059[7:0];
    assign _6061 = _6056 ? _6060 : _6029;
    assign _6062 = _6026 ? _6061 : _6029;
    assign _6064 = _919 ? _613 : _6062;
    assign _385 = _6064;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6029 <= _613;
        else
            _6029 <= _385;
    end
    assign _6057 = { gnd,
                     _6029 };
    assign _6059 = _6057 + _6058;
    assign _6065 = _6059[8:8];
    assign _6066 = _6056 ? _6065 : g_extra;
    assign _6067 = _6026 ? _6066 : g_extra;
    assign _6069 = _919 ? _586 : _6067;
    assign _386 = _6069;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_extra <= _586;
        else
            g_extra <= _386;
    end
    assign _6050 = g_extra ? _6049 : _6045;
    assign _6036 = { gnd,
                     g_ph };
    assign _6051 = _6036 == _6050;
    assign _1066 = _1041 & _1065;
    assign _1067 = _1066 & g_hoff;
    assign _6034 = ~ _1067;
    assign _1060 = ~ g_hoff;
    assign _1059 = _1041 & _1058;
    assign _1061 = _1059 & _1060;
    assign _6033 = ~ _1061;
    assign _6035 = _6033 & _6034;
    assign _6052 = _6035 & _6051;
    assign _958 = ~ _948;
    assign _959 = _957 | _958;
    assign _960 = _946 & _959;
    assign _6055 = _960 ? _6054 : _6052;
    assign _6031 = ~ _954;
    assign _6030 = ~ _927;
    assign _6032 = _6030 & _6031;
    assign _6056 = _6032 & _6055;
    assign _6080 = _6056 ? _2515 : _6078;
    assign _6025 = ~ _927;
    assign _6022 = _957 & _946;
    assign _6021 = _924 | _963;
    assign _6023 = _6021 | _6022;
    assign _6024 = _6023 | _1387;
    assign _6026 = _6024 & _6025;
    assign _6081 = _6026 ? _6080 : g_ph;
    assign _6083 = _919 ? _2515 : _6081;
    assign _387 = _6083;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_ph <= _2515;
        else
            g_ph <= _387;
    end
    assign _1062 = g_ph < _1047;
    assign _990 = _706[7:7];
    assign _989 = _706[6:6];
    assign _988 = _706[5:5];
    assign _987 = _706[4:4];
    assign _986 = _706[3:3];
    assign _985 = _706[2:2];
    assign _984 = _706[1:1];
    assign _983 = _706[0:0];
    always @* begin
        case (_407)
        0:
            _991 = _983;
        1:
            _991 = _984;
        2:
            _991 = _985;
        3:
            _991 = _986;
        4:
            _991 = _987;
        5:
            _991 = _988;
        6:
            _991 = _989;
        default:
            _991 = _990;
        endcase
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _994 <= _586;
        else
            _994 <= _991;
    end
    assign _995 = _994 == _939;
    assign _1014 = ~ g_hoff;
    assign _1015 = _1014 & _995;
    assign _1065 = _1015 ? _1064 : _1062;
    assign _1056 = _1019[17:0];
    assign _1054 = _1019[18:18];
    assign _1055 = ~ _1054;
    assign _1057 = { _1055,
                     _1056 };
    assign _1052 = _1049[17:0];
    assign _1043 = _390[15:1];
    assign _1044 = { _586,
                     _1043 };
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1047 <= _2515;
        else
            _1047 <= _1044;
    end
    assign _1049 = { gnd,
                     _1047,
                     _2789 };
    assign _1050 = _1049[18:18];
    assign _1051 = ~ _1050;
    assign _1053 = { _1051,
                     _1052 };
    assign _1058 = _1053 < _1057;
    assign _6084 = _1058 | _1065;
    assign _6085 = _1041 & _6084;
    assign _6090 = _6085 ? _6089 : _6088;
    assign _6091 = _954 ? _995 : _6090;
    assign _6093 = _919 ? _586 : _6091;
    assign _388 = _6093;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_hoff <= _586;
        else
            g_hoff <= _388;
    end
    assign _997 = g_hoff & _996;
    assign _1013 = _997 ? _1012 : _1011;
    assign _1019 = { _1013,
                     _1018,
                     vdd };
    assign _1020 = _1019[18:18];
    assign _1021 = ~ _1020;
    assign _1023 = { _1021,
                     _1022 };
    assign _978 = _975[17:0];
    assign _971 = { _867,
                    _390 };
    assign _390 = host_lane1_div_int;
    assign _967 = _390[15:1];
    assign _969 = { _3996,
                    _967,
                    _3996 };
    assign _972 = _969 - _971;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _975 <= _1031;
        else
            _975 <= _972;
    end
    assign _976 = _975[18:18];
    assign _977 = ~ _976;
    assign _979 = { _977,
                    _978 };
    assign _1024 = _979 < _1023;
    assign _1038 = _1024 & _1037;
    assign _963 = g_mode == _2761;
    assign _964 = _924 | _963;
    assign _961 = _946 & _948;
    assign _965 = _961 & _964;
    assign _1039 = _965 & _1038;
    assign _1041 = _1039 & _1040;
    assign _6018 = _1041 | _954;
    assign _6095 = _6018 ? _588 : _1160;
    assign _6097 = _1123 ? _586 : _6095;
    assign _6099 = _919 ? _586 : _6097;
    assign _391 = _6099;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1160 <= _586;
        else
            _1160 <= _391;
    end
    assign _1156 = ~ _927;
    assign _1157 = _948 & _1156;
    assign _1161 = _1157 & _1160;
    assign _1163 = _1161 & _1162;
    assign _1167 = _1163 ? _1166 : _939;
    assign _1155 = _411 == _2789;
    assign _1171 = _1155 ? _1170 : _1167;
    assign _6100 = _1337 ? _5019 : g_sr;
    assign _6101 = _1180 ? g_sr : _6100;
    assign _6102 = _1123 ? _6101 : g_sr;
    assign _6104 = _919 ? _2515 : _6102;
    assign _392 = _6104;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_sr <= _2515;
        else
            g_sr <= _392;
    end
    assign _5018 = g_sr[14:0];
    assign _5019 = { _5018,
                     _1171 };
    assign _5020 = _5019 ^ _380;
    assign _5021 = _5020 & _378;
    assign _5023 = _5021 == _2515;
    assign _394 = host_lane1_crc_resid;
    assign _5013 = ~ _394;
    assign _5014 = _5013 | g_hunt;
    assign _5024 = _5014 & _5023;
    assign _6106 = _5024 ? _586 : g_hunt;
    assign _6107 = _1337 ? _6106 : g_hunt;
    assign _6108 = _1180 ? g_hunt : _6107;
    assign _6109 = _1123 ? _6108 : g_hunt;
    assign _6111 = _919 ? _6110 : _6109;
    assign _395 = _6111;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_hunt <= _586;
        else
            g_hunt <= _395;
    end
    assign _5041 = ~ g_hunt;
    assign _5040 = _1123 & _1337;
    assign _5042 = _5040 & _5041;
    assign _5044 = _5042 & _5043;
    assign _5045 = _5044 & _1408;
    assign _6122 = _5045 ? _6121 : _6119;
    assign _1337 = ~ _1153;
    assign _6123 = _1337 ? _6122 : _6119;
    assign _6124 = _1180 ? _6119 : _6123;
    assign _6115 = g_left - _5068;
    assign _6116 = g_data_left ? g_left : _6115;
    assign _6117 = _1153 ? g_left : _6116;
    assign _6118 = _1409 ? _6117 : g_left;
    assign _6119 = _1401 ? _6118 : g_left;
    assign _6125 = _1123 ? _6124 : _6119;
    assign _6126 = _6113 ? _374 : _6125;
    assign _6128 = _919 ? _5293 : _6126;
    assign _396 = _6128;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_left <= _5293;
        else
            g_left <= _396;
    end
    assign _1407 = g_left == _5293;
    assign _1408 = ~ _1407;
    assign _1402 = _1153 | g_data_left;
    assign _1409 = _1402 | _1408;
    assign _6133 = _1409 ? _6132 : g_cnt;
    assign _6134 = _1401 ? _6133 : g_cnt;
    assign _6140 = _1123 ? _6139 : _6134;
    assign _6142 = _919 ? _2515 : _6140;
    assign _397 = _6142;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_cnt <= _2515;
        else
            g_cnt <= _397;
    end
    assign g_data_left = g_cnt < _1355;
    assign _3041 = ~ _1153;
    assign _3042 = _3041 & g_data_left;
    assign _3045 = _3042 & _3044;
    assign _3069 = _1401 & _3045;
    assign _3071 = _3069 & _3070;
    assign _6143 = ~ _417;
    assign _6144 = _401 & _6143;
    assign _6145 = _6144 & _3071;
    assign _6149 = _6145 ? _586 : _6147;
    assign _5908 = f_lane_cmd == _3142;
    assign _6151 = _5908 ? _586 : _6149;
    assign _5921 = f_lane_cmd == _870;
    assign _5919 = f_lane_cmd == _3141;
    assign _5922 = _5919 | _5921;
    assign _5923 = _5922 | _509;
    assign _6153 = _5923 ? _586 : _6151;
    assign _398 = _6153;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3247 <= _586;
        else
            _3247 <= _398;
    end
    assign _6155 = _3247 | _6154;
    assign _399 = _6155;
    assign _1384 = ~ _417;
    assign _401 = host_pkt1_en;
    assign _1385 = _401 & _1384;
    assign _957 = g_mode == _2789;
    assign _1386 = _957 & _1385;
    assign _1387 = _1386 & _399;
    assign _1388 = _924 | _1387;
    assign _1390 = _1388 & _1389;
    assign _1401 = _1390 & _1400;
    assign _6173 = _1401 ? _6172 : g_run;
    assign _6191 = _1123 ? _6190 : _6173;
    assign _6193 = _919 ? _867 : _6191;
    assign _402 = _6193;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_run <= _867;
        else
            g_run <= _402;
    end
    assign _1152 = g_run == _260;
    assign _404 = host_lane1_stuff;
    assign _1147 = _404 == _3996;
    assign _1148 = ~ _1147;
    assign _1153 = _1148 & _1152;
    assign _1180 = _1153 & _1179;
    assign _6206 = _1180 ? _6195 : _6205;
    assign _6195 = _954 ? _586 : g_slip;
    assign _6207 = _1123 ? _6206 : _6195;
    assign _6209 = _919 ? _586 : _6207;
    assign _405 = _6209;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_slip <= _586;
        else
            g_slip <= _405;
    end
    assign _948 = _411 == _3436;
    assign _945 = ~ _927;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _942 <= _586;
        else
            _942 <= _939;
    end
    assign _935 = _558[7:7];
    assign _934 = _558[6:6];
    assign _933 = _558[5:5];
    assign _932 = _558[4:4];
    assign _931 = _558[3:3];
    assign _930 = _558[2:2];
    assign _929 = _558[1:1];
    assign _928 = _558[0:0];
    assign _407 = host_lane1_data_pin;
    always @* begin
        case (_407)
        0:
            _936 = _928;
        1:
            _936 = _929;
        2:
            _936 = _930;
        3:
            _936 = _931;
        4:
            _936 = _932;
        5:
            _936 = _933;
        6:
            _936 = _934;
        default:
            _936 = _935;
        endcase
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _939 <= _586;
        else
            _939 <= _936;
    end
    assign _943 = _939 ^ _942;
    assign _944 = _417 & _943;
    assign _946 = _944 & _945;
    assign _949 = _946 & _948;
    assign _950 = _949 & _924;
    assign _954 = _950 & g_slip;
    assign _955 = ~ _954;
    assign _1091 = _955 & _1090;
    assign _409 = host_lane1_samp_lane;
    assign _926 = _417 & _409;
    assign _927 = _413 | _926;
    assign _1122 = _927 ? _1121 : _1091;
    assign _411 = host_lane1_code;
    assign _1130 = _411 == _3436;
    assign _1131 = ~ _1130;
    assign _413 = host_lane1_clk_pin_en;
    assign _1127 = ~ _413;
    assign _415 = host_lane1_readback;
    assign _417 = host_lane1_dir;
    assign _1124 = ~ _417;
    assign _1125 = _924 & _1124;
    assign _1126 = _1125 & _415;
    assign _1128 = _1126 & _1127;
    assign _1132 = _1128 & _1131;
    assign _1133 = _1132 & _1122;
    assign _1138 = _1133 & _1137;
    assign _6219 = _1138 ? _3996 : _6217;
    assign _6273 = _1123 ? _6272 : _6219;
    assign _1380 = f_lane_cmd == _3141;
    assign _6275 = _1380 ? _3996 : _6273;
    assign _6113 = f_lane_cmd == _3140;
    assign _6282 = _6113 ? _6281 : _6275;
    assign _919 = f_lane_cmd == _3142;
    assign _6289 = _919 ? _6288 : _6282;
    assign _916 = f_lane_cmd == _870;
    assign _917 = _916 | _509;
    assign _6291 = _917 ? _3996 : _6289;
    assign _418 = _6291;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_mode <= _3996;
        else
            g_mode <= _418;
    end
    assign _924 = g_mode == _3436;
    assign _925 = _924 & _417;
    assign _1123 = _925 & _1122;
    assign _1338 = _1123 & _1337;
    assign _1343 = _1338 & _1342;
    assign _1357 = _1343 & g_data_left;
    assign _1366 = _1357 & _1365;
    assign g_rx_push = _1366 & _1371;
    assign _1375 = g_rx_push & _1374;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_push_r <= _586;
        else
            g_push_r <= _1375;
    end
    assign _1427 = g_push_r | _1426;
    assign _1430 = _1427 & _1429;
    assign _5679 = ~ _1336;
    assign _5680 = _5679 & _1430;
    assign _6293 = _5680 ? _588 : _1336;
    assign _6296 = _1434 ? _6295 : _6293;
    assign _419 = _6296;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1336 <= _586;
        else
            _1336 <= _419;
    end
    assign _1433 = _1336 | _1430;
    assign _1432 = ~ _1302;
    assign _1434 = _1432 & _1433;
    assign _1300 = _485 & _483;
    assign _1301 = ~ _1300;
    assign _1294 = ~ g_rx_push_0;
    assign _1288 = g_bitpos_0 + _908;
    assign _1283 = ~ _880;
    assign g_tx_bit_0 = _1273 & _1281;
    assign _1284 = g_tx_bit_0 & _1283;
    assign _1285 = _1284 & g_data_left_0;
    assign _1286 = _1238 | _1285;
    assign _1289 = _1286 ? _1288 : g_bitpos_0;
    assign _1291 = _1289 == _867;
    assign _1292 = ~ _1291;
    assign _1254 = ~ _441;
    assign _1253 = _1252 & _483;
    assign _1255 = _1253 & _1254;
    assign _1293 = _1255 & _1292;
    assign _1295 = _1293 & _1294;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1298 <= _586;
        else
            _1298 <= _1295;
    end
    assign _1245 = _640 & _441;
    assign _1246 = ~ _1245;
    assign _1243 = g_bitpos_0 == _3140;
    assign g_rx_push_0 = _1238 & _1243;
    assign _1247 = g_rx_push_0 & _1246;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_push_r_0 <= _586;
        else
            g_push_r_0 <= _1247;
    end
    assign _1299 = g_push_r_0 | _1298;
    assign _1302 = _1299 & _1301;
    assign _5287 = _1302 | _1434;
    assign _421 = host_rx_to_tx;
    assign _5288 = _421 & _5287;
    assign _422 = _5288;
    assign _4603 = _422 | _4602;
    assign _4605 = _4603 & _4604;
    assign _6297 = _4605 ^ _5793;
    assign _6303 = _6297 ? _6302 : _423;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6306 <= _5293;
        else
            _6306 <= _6303;
    end
    assign _423 = _6306;
    assign f_tx_empty = _423 == _5293;
    assign _3036 = ~ _483;
    assign _3037 = _485 & _3036;
    assign _3039 = _3037 ? _3038 : f_tx_empty;
    assign _3063 = ~ _3039;
    assign _6314 = g_bitpos_0 + _908;
    assign _1234 = g_cnt_0[5:0];
    assign _1235 = _1234 < _431;
    assign _1236 = ~ _1235;
    assign _1230 = g_cnt_0[15:6];
    assign _1232 = _1230 == _3377;
    assign _1233 = ~ _1232;
    assign _1237 = _1233 | _1236;
    assign _1238 = _1229 & _1237;
    assign _6315 = _1238 ? _6314 : _6312;
    assign _6316 = _1229 ? _6315 : _6312;
    assign _6317 = _1209 ? _6316 : _6312;
    assign _6318 = _907 ? _6312 : _6317;
    assign _6308 = g_bitpos_0 + _908;
    assign _6309 = g_data_left_0 ? _6308 : g_bitpos_0;
    assign _6310 = _880 ? g_bitpos_0 : _6309;
    assign _6311 = _1281 ? _6310 : g_bitpos_0;
    assign _6312 = _1273 ? _6311 : g_bitpos_0;
    assign _6319 = _850 ? _6318 : _6312;
    assign _6321 = _640 ? _867 : _6319;
    assign _424 = _6321;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_bitpos_0 <= _867;
        else
            g_bitpos_0 <= _424;
    end
    assign _3033 = g_bitpos_0 == _867;
    assign _6337 = _6336 ? _6334 : g_lim_0;
    assign _6338 = g_len_cap_0 ? _6337 : g_lim_0;
    assign _425 = _6338;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_lim_0 <= _613;
        else
            g_lim_0 <= _425;
    end
    assign _1226 = { _613,
                     g_lim_0 };
    assign _427 = host_lane0_frame_bits;
    assign _6329 = g_sr_0[3:0];
    assign _429 = host_lane0_len_max;
    assign _6330 = _429 < _6329;
    assign _6331 = _6330 ? _429 : _6329;
    assign _6333 = { _586,
                     _6331,
                     _867 };
    assign _431 = host_lane0_skip;
    assign _6327 = { _3996,
                     _431 };
    assign _6334 = _6327 + _6333;
    assign _6335 = { _613,
                     _6334 };
    assign _6336 = _6335 < _427;
    assign _6359 = _6336 ? _588 : g_len_known_0;
    assign _433 = host_lane0_len_pos;
    assign _6345 = g_cnt_0[5:0];
    assign _6346 = _6345 == _433;
    assign _6341 = g_cnt_0[15:6];
    assign _6343 = _6341 == _3377;
    assign _6339 = ~ _461;
    assign _435 = host_lane0_len_en;
    assign _6340 = _435 & _6339;
    assign _6344 = _6340 & _6343;
    assign _6347 = _6344 & _6346;
    assign _6349 = _6347 ? _588 : g_len_cap_0;
    assign _6350 = _1229 ? _6349 : g_len_cap_0;
    assign _6351 = _1209 ? _6350 : g_len_cap_0;
    assign _6352 = _907 ? g_len_cap_0 : _6351;
    assign _6353 = _850 ? _6352 : g_len_cap_0;
    assign _6355 = g_len_cap_0 ? _586 : _6353;
    assign _6357 = _640 ? _586 : _6355;
    assign _436 = _6357;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_len_cap_0 <= _586;
        else
            g_len_cap_0 <= _436;
    end
    assign _6360 = g_len_cap_0 ? _6359 : g_len_known_0;
    assign _6362 = _640 ? _586 : _6360;
    assign _437 = _6362;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_len_known_0 <= _586;
        else
            g_len_known_0 <= _437;
    end
    assign _1227 = g_len_known_0 ? _1226 : _427;
    assign _6487 = g_cnt_0 + _6909;
    assign _1214 = ~ g_hunt_0;
    assign _1210 = _850 & _1209;
    assign _1215 = _1210 & _1214;
    assign _1229 = _1215 & g_data_left_0;
    assign _6488 = _1229 ? _6487 : _6485;
    assign _6489 = _1209 ? _6488 : _6485;
    assign _6490 = _907 ? _6485 : _6489;
    assign _6481 = g_cnt_0 + _6909;
    assign _6482 = g_data_left_0 ? _6481 : g_cnt_0;
    assign _6483 = _880 ? g_cnt_0 : _6482;
    assign _439 = host_lane0_crc_width;
    assign _6472 = g_left_0 - _5068;
    assign _5125 = ~ g_data_left_0;
    assign _441 = host_lane0_align;
    assign _6461 = _483 & _441;
    assign _443 = host_lane0_sync_mask;
    assign _445 = host_lane0_sync;
    assign _6364 = _472 == _2789;
    assign _6365 = _6364 ? _660 : g_prev_0;
    assign _6366 = _850 ? _6365 : g_prev_0;
    assign _6368 = _640 ? _588 : _6366;
    assign _446 = _6368;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _446;
    end
    assign _897 = _660 == g_prev_0;
    assign _6370 = _6369 ? _660 : _893;
    assign _6371 = _850 ? _893 : _6370;
    assign _447 = _6371;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _893 <= _586;
        else
            _893 <= _447;
    end
    assign _889 = ~ _765;
    assign _764 = ~ g_slip_0;
    assign _759 = _756[17:0];
    assign _753 = _690 + _692;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _756 <= _1031;
        else
            _756 <= _753;
    end
    assign _757 = _756[18:18];
    assign _758 = ~ _757;
    assign _760 = { _758,
                    _759 };
    assign _751 = _743[17:0];
    assign _749 = _743[18:18];
    assign _750 = ~ _749;
    assign _752 = { _750,
                    _751 };
    assign _761 = _752 < _760;
    assign _746 = _743[17:0];
    assign _741 = ~ _721;
    assign _740 = ~ _739;
    assign _742 = _740 & _741;
    assign _736 = { gnd,
                    g_ph_0 };
    assign _729 = g_ph_0 == _2515;
    assign _730 = { _729,
                    _729 };
    assign _731 = { _730,
                    _730 };
    assign _732 = { _731,
                    _731 };
    assign _733 = { _732,
                    _732 };
    assign _734 = { _733,
                    _729 };
    assign _727 = { gnd,
                    _726 };
    assign _735 = _727 | _734;
    assign _720 = ~ _719;
    assign _6440 = ~ g_hoff_0;
    assign _6437 = _678 & _667;
    assign _6438 = _6437 & _669;
    assign _6439 = _6438 ? _719 : g_hoff_0;
    assign _787 = _771 < g_ph_0;
    assign _788 = ~ _787;
    assign _726 = g_ph_0 - _6909;
    assign _6422 = g_ph_0 + _6909;
    assign _6423 = _791 ? _6422 : g_ph_0;
    assign _6424 = _785 ? _726 : _6423;
    assign _6426 = _681 ? _2515 : _6424;
    assign _6427 = _675 ? _771 : _6426;
    assign _6429 = _6427 + _6909;
    assign _6405 = _6401 == _2467;
    assign _6397 = { gnd,
                     _457 };
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6400 <= _2467;
        else
            _6400 <= _6397;
    end
    assign _6391 = { gnd,
                     _457 };
    assign _6393 = _6391 - _6041;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6396 <= _2467;
        else
            _6396 <= _6393;
    end
    assign _449 = host_lane0_div_frac;
    assign _6409 = { gnd,
                     _449 };
    assign _6411 = _6410[7:0];
    assign _6412 = _6407 ? _6411 : _6380;
    assign _6413 = _6377 ? _6412 : _6380;
    assign _6415 = _640 ? _613 : _6413;
    assign _450 = _6415;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6380 <= _613;
        else
            _6380 <= _450;
    end
    assign _6408 = { gnd,
                     _6380 };
    assign _6410 = _6408 + _6409;
    assign _6416 = _6410[8:8];
    assign _6417 = _6407 ? _6416 : g_extra_0;
    assign _6418 = _6377 ? _6417 : g_extra_0;
    assign _6420 = _640 ? _586 : _6418;
    assign _451 = _6420;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_extra_0 <= _586;
        else
            g_extra_0 <= _451;
    end
    assign _6401 = g_extra_0 ? _6400 : _6396;
    assign _6387 = { gnd,
                     g_ph_0 };
    assign _6402 = _6387 == _6401;
    assign _790 = _765 & _789;
    assign _791 = _790 & g_hoff_0;
    assign _6385 = ~ _791;
    assign _784 = ~ g_hoff_0;
    assign _783 = _765 & _782;
    assign _785 = _783 & _784;
    assign _6384 = ~ _785;
    assign _6386 = _6384 & _6385;
    assign _6403 = _6386 & _6402;
    assign _679 = ~ _669;
    assign _680 = _678 | _679;
    assign _681 = _667 & _680;
    assign _6406 = _681 ? _6405 : _6403;
    assign _6382 = ~ _675;
    assign _6381 = ~ _648;
    assign _6383 = _6381 & _6382;
    assign _6407 = _6383 & _6406;
    assign _6431 = _6407 ? _2515 : _6429;
    assign _6376 = ~ _648;
    assign _6373 = _678 & _667;
    assign _6372 = _645 | _684;
    assign _6374 = _6372 | _6373;
    assign _6375 = _6374 | _1259;
    assign _6377 = _6375 & _6376;
    assign _6432 = _6377 ? _6431 : g_ph_0;
    assign _6434 = _640 ? _2515 : _6432;
    assign _452 = _6434;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_ph_0 <= _2515;
        else
            g_ph_0 <= _452;
    end
    assign _786 = g_ph_0 < _771;
    assign _714 = _706[7:7];
    assign _713 = _706[6:6];
    assign _712 = _706[5:5];
    assign _711 = _706[4:4];
    assign _710 = _706[3:3];
    assign _709 = _706[2:2];
    assign _708 = _706[1:1];
    assign _454 = pins_hn;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _706 <= _613;
        else
            _706 <= _454;
    end
    assign _707 = _706[0:0];
    always @* begin
        case (_474)
        0:
            _715 = _707;
        1:
            _715 = _708;
        2:
            _715 = _709;
        3:
            _715 = _710;
        4:
            _715 = _711;
        5:
            _715 = _712;
        6:
            _715 = _713;
        default:
            _715 = _714;
        endcase
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _718 <= _586;
        else
            _718 <= _715;
    end
    assign _719 = _718 == _660;
    assign _738 = ~ g_hoff_0;
    assign _739 = _738 & _719;
    assign _789 = _739 ? _788 : _786;
    assign _780 = _743[17:0];
    assign _778 = _743[18:18];
    assign _779 = ~ _778;
    assign _781 = { _779,
                    _780 };
    assign _776 = _773[17:0];
    assign _767 = _457[15:1];
    assign _768 = { _586,
                    _767 };
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _771 <= _2515;
        else
            _771 <= _768;
    end
    assign gnd = 1'b0;
    assign _773 = { gnd,
                    _771,
                    _2789 };
    assign _774 = _773[18:18];
    assign _775 = ~ _774;
    assign _777 = { _775,
                    _776 };
    assign _782 = _777 < _781;
    assign _6435 = _782 | _789;
    assign _6436 = _765 & _6435;
    assign _6441 = _6436 ? _6440 : _6439;
    assign _6442 = _675 ? _719 : _6441;
    assign _6444 = _640 ? _586 : _6442;
    assign _455 = _6444;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_hoff_0 <= _586;
        else
            g_hoff_0 <= _455;
    end
    assign _721 = g_hoff_0 & _720;
    assign _737 = _721 ? _736 : _735;
    assign _743 = { _737,
                    _742,
                    vdd };
    assign _744 = _743[18:18];
    assign _745 = ~ _744;
    assign _747 = { _745,
                    _746 };
    assign _699 = _696[17:0];
    assign _692 = { _867,
                    _457 };
    assign _457 = host_lane0_div_int;
    assign _688 = _457[15:1];
    assign _690 = { _3996,
                    _688,
                    _3996 };
    assign _693 = _690 - _692;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _696 <= _1031;
        else
            _696 <= _693;
    end
    assign _697 = _696[18:18];
    assign _698 = ~ _697;
    assign _700 = { _698,
                    _699 };
    assign _748 = _700 < _747;
    assign _762 = _748 & _761;
    assign _684 = g_mode_0 == _2761;
    assign _685 = _645 | _684;
    assign _682 = _667 & _669;
    assign _686 = _682 & _685;
    assign _763 = _686 & _762;
    assign _765 = _763 & _764;
    assign _6369 = _765 | _675;
    assign _6446 = _6369 ? _588 : _887;
    assign _6448 = _850 ? _586 : _6446;
    assign _6450 = _640 ? _586 : _6448;
    assign _458 = _6450;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _887 <= _586;
        else
            _887 <= _458;
    end
    assign _883 = ~ _648;
    assign _884 = _669 & _883;
    assign _888 = _884 & _887;
    assign _890 = _888 & _889;
    assign _894 = _890 ? _893 : _660;
    assign _882 = _472 == _2789;
    assign _898 = _882 ? _897 : _894;
    assign _6451 = _1209 ? _5104 : g_sr_0;
    assign _6452 = _907 ? g_sr_0 : _6451;
    assign _6453 = _850 ? _6452 : g_sr_0;
    assign _6455 = _640 ? _2515 : _6453;
    assign _459 = _6455;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_sr_0 <= _2515;
        else
            g_sr_0 <= _459;
    end
    assign _5103 = g_sr_0[14:0];
    assign _5104 = { _5103,
                     _898 };
    assign _5105 = _5104 ^ _445;
    assign _5106 = _5105 & _443;
    assign _5108 = _5106 == _2515;
    assign _461 = host_lane0_crc_resid;
    assign _5098 = ~ _461;
    assign _5099 = _5098 | g_hunt_0;
    assign _5109 = _5099 & _5108;
    assign _6457 = _5109 ? _586 : g_hunt_0;
    assign _6458 = _1209 ? _6457 : g_hunt_0;
    assign _6459 = _907 ? g_hunt_0 : _6458;
    assign _6460 = _850 ? _6459 : g_hunt_0;
    assign _6462 = _640 ? _6461 : _6460;
    assign _462 = _6462;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_hunt_0 <= _586;
        else
            g_hunt_0 <= _462;
    end
    assign _5123 = ~ g_hunt_0;
    assign _5122 = _850 & _1209;
    assign _5124 = _5122 & _5123;
    assign _5126 = _5124 & _5125;
    assign _5127 = _5126 & _1280;
    assign _6473 = _5127 ? _6472 : _6470;
    assign _1209 = ~ _880;
    assign _6474 = _1209 ? _6473 : _6470;
    assign _6475 = _907 ? _6470 : _6474;
    assign _6466 = g_left_0 - _5068;
    assign _6467 = g_data_left_0 ? g_left_0 : _6466;
    assign _6468 = _880 ? g_left_0 : _6467;
    assign _6469 = _1281 ? _6468 : g_left_0;
    assign _6470 = _1273 ? _6469 : g_left_0;
    assign _6476 = _850 ? _6475 : _6470;
    assign _6477 = _6464 ? _439 : _6476;
    assign _6479 = _640 ? _5293 : _6477;
    assign _463 = _6479;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_left_0 <= _5293;
        else
            g_left_0 <= _463;
    end
    assign _1279 = g_left_0 == _5293;
    assign _1280 = ~ _1279;
    assign _1274 = _880 | g_data_left_0;
    assign _1281 = _1274 | _1280;
    assign _6484 = _1281 ? _6483 : g_cnt_0;
    assign _6485 = _1273 ? _6484 : g_cnt_0;
    assign _6491 = _850 ? _6490 : _6485;
    assign _6493 = _640 ? _2515 : _6491;
    assign _464 = _6493;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_cnt_0 <= _2515;
        else
            g_cnt_0 <= _464;
    end
    assign g_data_left_0 = g_cnt_0 < _1227;
    assign _3030 = ~ _880;
    assign _3031 = _3030 & g_data_left_0;
    assign _3034 = _3031 & _3033;
    assign _3062 = _1273 & _3034;
    assign _3064 = _3062 & _3063;
    assign _6494 = ~ _483;
    assign _6495 = _485 & _6494;
    assign _6496 = _6495 & _3064;
    assign _6500 = _6496 ? _586 : _6498;
    assign _6502 = _5666 ? _586 : _6500;
    assign _6504 = _5664 ? _586 : _6502;
    assign _465 = _6504;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3211 <= _586;
        else
            _3211 <= _465;
    end
    assign _6506 = _3211 | _6505;
    assign _466 = _6506;
    assign _1256 = ~ _483;
    assign _1257 = _485 & _1256;
    assign _1258 = _678 & _1257;
    assign _1259 = _1258 & _466;
    assign _1260 = _645 | _1259;
    assign _1262 = _1260 & _1261;
    assign _1273 = _1262 & _1272;
    assign _6524 = _1273 ? _6523 : g_run_0;
    assign _6542 = _850 ? _6541 : _6524;
    assign _6544 = _640 ? _867 : _6542;
    assign _467 = _6544;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_run_0 <= _867;
        else
            g_run_0 <= _467;
    end
    assign _879 = g_run_0 == _253;
    assign _469 = host_lane0_stuff;
    assign _874 = _469 == _3996;
    assign _875 = ~ _874;
    assign _880 = _875 & _879;
    assign _907 = _880 & _906;
    assign _6557 = _907 ? _6546 : _6556;
    assign _6546 = _675 ? _586 : g_slip_0;
    assign _6558 = _850 ? _6557 : _6546;
    assign _6560 = _640 ? _586 : _6558;
    assign _470 = _6560;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_slip_0 <= _586;
        else
            g_slip_0 <= _470;
    end
    assign _472 = host_lane0_code;
    assign _669 = _472 == _3436;
    assign _666 = ~ _648;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _663 <= _586;
        else
            _663 <= _660;
    end
    assign _656 = _558[7:7];
    assign _655 = _558[6:6];
    assign _654 = _558[5:5];
    assign _653 = _558[4:4];
    assign _652 = _558[3:3];
    assign _651 = _558[2:2];
    assign _650 = _558[1:1];
    assign _649 = _558[0:0];
    assign _474 = host_lane0_data_pin;
    always @* begin
        case (_474)
        0:
            _657 = _649;
        1:
            _657 = _650;
        2:
            _657 = _651;
        3:
            _657 = _652;
        4:
            _657 = _653;
        5:
            _657 = _654;
        6:
            _657 = _655;
        default:
            _657 = _656;
        endcase
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _660 <= _586;
        else
            _660 <= _657;
    end
    assign _664 = _660 ^ _663;
    assign _665 = _483 & _664;
    assign _667 = _665 & _666;
    assign _670 = _667 & _669;
    assign _671 = _670 & _645;
    assign _675 = _671 & g_slip_0;
    assign _676 = ~ _675;
    assign _815 = _676 & _814;
    assign _476 = host_lane0_samp_lane;
    assign _647 = _483 & _476;
    assign _478 = host_lane0_clk_pin_en;
    assign _648 = _478 | _647;
    assign _849 = _648 ? _848 : _815;
    assign _645 = g_mode_0 == _3436;
    assign _646 = _645 & _483;
    assign _850 = _646 & _849;
    assign _6624 = _850 ? _6623 : _6570;
    assign _1252 = f_lane_cmd == _869;
    assign _6626 = _1252 ? _3996 : _6624;
    assign _6464 = f_lane_cmd == _3146;
    assign _6633 = _6464 ? _6632 : _6626;
    assign _640 = f_lane_cmd == _908;
    assign _6640 = _640 ? _6639 : _6633;
    assign _637 = f_lane_cmd == _870;
    assign _638 = _637 | _509;
    assign _6642 = _638 ? _3996 : _6640;
    assign _479 = _6642;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            g_mode_0 <= _3996;
        else
            g_mode_0 <= _479;
    end
    assign _678 = g_mode_0 == _2789;
    assign _3089 = _678 | _645;
    assign _5666 = f_lane_cmd == _908;
    assign _6648 = _5666 ? _588 : _3206;
    assign _5662 = f_lane_cmd == _870;
    assign _4273 = _2042[90:88];
    assign _4272 = _2036[90:88];
    assign _4271 = _2030[90:88];
    assign _4270 = _1490[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4270;
        1:
            f_w_tx_pin = _4271;
        2:
            f_w_tx_pin = _4272;
        default:
            f_w_tx_pin = _4273;
        endcase
    end
    assign _4266 = _2042[87:87];
    assign _4265 = _2036[87:87];
    assign _4264 = _2030[87:87];
    assign _4263 = _1490[87:87];
    always @* begin
        case (f_winner)
        0:
            _4267 = _4263;
        1:
            _4267 = _4264;
        2:
            _4267 = _4265;
        default:
            _4267 = _4266;
        endcase
    end
    assign _6643 = ~ _4267;
    assign _6644 = _2532 & _6643;
    assign _6646 = _6644 ? f_w_tx_pin : _867;
    assign f_lane_cmd = _6646;
    assign _5660 = f_lane_cmd == _869;
    assign _5663 = _5660 | _5662;
    assign _5664 = _5663 | _509;
    assign _6650 = _5664 ? _586 : _6648;
    assign _481 = _6650;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _3206 <= _586;
        else
            _3206 <= _481;
    end
    assign _483 = host_lane0_dir;
    assign _3202 = ~ _483;
    assign _485 = host_pkt0_en;
    assign _3203 = _485 & _3202;
    assign _3207 = _3203 & _3206;
    assign _3208 = _3207 & _3089;
    assign _3213 = _3208 & _3212;
    assign _3218 = _3213 & _3217;
    assign f_pkt_tx_req0 = _3218 & _3228;
    assign _3279 = f_pkt_tx_req0 | _3234;
    assign _3196 = f_fetch_rd | f_sweeping;
    assign _3200 = _3196 | f_store_we;
    assign _3201 = ~ _3200;
    assign f_pkt_g0 = _3201 & _3279;
    assign _5693 = f_pkt_g0 ? _5692 : _5690;
    assign _6651 = _5693[11:4];
    assign _3198 = ~ f_sweeping;
    assign _487 = host_rec_we;
    assign _3197 = _487 & _548;
    assign f_store_we = _3197 & _3198;
    assign _6653 = f_store_we ? _6652 : _6651;
    assign _6655 = f_sweeping ? _6654 : _6653;
    assign _3194 = f_beat < _870;
    assign f_fetch_rd = f_in_fetch & _3194;
    assign _6658 = f_fetch_rd ? _6657 : _6655;
    assign _6716 = _6715[_6658];
    always @(posedge _502) begin
        if (_6724)
            _6725 <= _6716;
    end
    assign _6846 = { _6725,
                     _6733,
                     _6741,
                     _6749,
                     _6757,
                     _6765,
                     _6773,
                     _6781,
                     _6789,
                     _6797,
                     _6805,
                     _6813,
                     _6821,
                     _6829,
                     _6837,
                     _6845 };
    assign _488 = _6846;
    assign _6849 = f_beat == _908;
    assign _6850 = _6849 ? _488 : _1488;
    assign _6847 = _546 == _2789;
    assign _6851 = _6847 ? _6850 : _1488;
    assign _489 = _6851;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1488 <= _1478;
        else
            _1488 <= _489;
    end
    assign _1542 = _1488[87:80];
    assign _1540 = f_beat == _908;
    assign _1541 = f_in_fetch & _1540;
    assign _1544 = _1541 ? _1543 : _1542;
    assign _1545 = _1544[7:7];
    assign _1599 = _1545 ? _1598 : _867;
    assign _1633 = _1599 < _1632;
    assign _1634 = _1633 ? _1632 : _1599;
    assign _1703 = _1634 < _1702;
    assign _1704 = _1703 ? _1702 : _1634;
    assign _1843 = _1704 < _1842;
    assign _1844 = _1843 ? _1842 : _1704;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_adjage0 <= _867;
        else
            f_adjage0 <= _1844;
    end
    always @* begin
        case (f_winner)
        0:
            _5369 = f_adjage0;
        1:
            _5369 = f_adjage1;
        2:
            _5369 = f_adjage2;
        default:
            _5369 = f_adjage3;
        endcase
    end
    assign _5371 = f_entry_now ? _867 : _5369;
    assign _6877 = { _3380,
                     _5371 };
    assign _6873 = f_pre_fix & f_tick;
    assign _6874 = { _6912,
                     _6873 };
    assign _6870 = _1523 + _6909;
    assign _6866 = _1523 == _3362;
    assign _6867 = ~ _6866;
    assign _1585 = 9'b111111111;
    assign _1586 = _1578 == _1585;
    assign _1583 = 6'b111111;
    assign _1582 = _1578[5:0];
    assign _1584 = _1582 == _1583;
    assign _6852 = 9'b000000001;
    assign _6853 = _1578 + _6852;
    assign _6855 = _540 ? _4794 : _6853;
    assign _490 = _6855;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1578 <= _4794;
        else
            _1578 <= _490;
    end
    assign _1579 = _1578[2:0];
    assign _1581 = _1579 == _3140;
    always @* begin
        case (_1555)
        0:
            f_tick = vdd;
        1:
            f_tick = _1581;
        2:
            f_tick = _1584;
        default:
            f_tick = _1586;
        endcase
    end
    assign _6868 = f_tick & _6867;
    assign _6871 = _6868 ? _6870 : _1523;
    assign _6857 = _2532 ? _5347 : _867;
    assign _6858 = f_in_eval ? _6857 : f_ent_rst;
    assign _6860 = _540 ? _3140 : _6858;
    assign _491 = _6860;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_ent_rst <= _867;
        else
            f_ent_rst <= _491;
    end
    assign _6863 = f_ent_rst[1:1];
    assign _1555 = _1554[63:62];
    assign _1557 = _1555 == _3996;
    assign _1558 = ~ _1557;
    assign _1552 = f_beat == _869;
    assign _493 = host_pre_entry;
    assign _1550 = _493 & f_in_fetch;
    assign _1553 = _1550 & _1552;
    assign f_pre_fix = _1553 & _1558;
    assign _6864 = f_pre_fix & _6863;
    assign _6875 = _6864 ? _6874 : _6871;
    assign _6861 = f_a_rst[1:1];
    assign _6862 = f_act_en & _6861;
    assign _6878 = _6862 ? _6877 : _6875;
    assign _6880 = _540 ? _2515 : _6878;
    assign _494 = _6880;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1523 <= _2515;
        else
            _1523 <= _494;
    end
    assign _2074 = _2030[25:24];
    always @* begin
        case (_2074)
        0:
            _2075 = f_clk0;
        1:
            _2075 = _1523;
        2:
            _2075 = _1526;
        default:
            _2075 = _1526;
        endcase
    end
    assign _2077 = _2075 == _3362;
    assign _2159 = _2077 ? _2158 : _2155;
    assign _1506 = { f_in_eval,
                     f_in_eval };
    assign _1507 = { _1506,
                     _1506 };
    assign _1508 = { _1507,
                     _1507 };
    assign _2042 = f_rec[511:400];
    assign f_chgmask3 = _2042[23:16];
    assign _2036 = f_rec[399:288];
    assign f_chgmask2 = _2036[23:16];
    assign f_chgmask0 = _1490[23:16];
    always @* begin
        case (f_winner)
        0:
            _6886 = f_chgmask0;
        1:
            _6886 = f_chgmask1;
        2:
            _6886 = f_chgmask2;
        default:
            _6886 = f_chgmask3;
        endcase
    end
    assign _6887 = _2532 ? _6886 : _613;
    assign _6888 = ~ _6887;
    assign f_watch = _1554[57:50];
    assign _6883 = ~ f_watch;
    assign _6884 = f_changed_all & _6883;
    assign _6889 = _6884 & _6888;
    assign _496 = host_keep_chg;
    assign _6881 = f_in_eval & _496;
    assign _6890 = _6881 ? _6889 : _613;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _6893 <= _613;
        else
            _6893 <= _6890;
    end
    assign f_kept = _6893;
    assign _1509 = f_kept & _1508;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _564 <= _613;
        else
            _564 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _564;
    assign _6895 = _546 == _3436;
    assign _6897 = _6895 ? _613 : f_changed;
    assign _6894 = _546 == _2789;
    assign _6898 = _6894 ? f_changed_all : _6897;
    assign _6900 = _540 ? _613 : _6898;
    assign _498 = _6900;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_changed <= _613;
        else
            f_changed <= _498;
    end
    assign _1505 = f_changed | f_chg_now;
    assign f_changed_all = _1505 | _1509;
    assign _2068 = f_changed_all & f_chgmask1;
    assign _2070 = _2068 == _613;
    assign _2071 = ~ _2070;
    assign f_chgmask1 = _2030[23:16];
    assign _2067 = f_chgmask1 == _613;
    assign _2072 = _2067 | _2071;
    assign _2061 = _2030[7:0];
    assign _2059 = _2030[15:8];
    assign vdd = 1'b1;
    assign _500 = clear;
    assign _502 = clock;
    assign _504 = pins_in;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _558 <= _613;
        else
            _558 <= _504;
    end
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pins_s <= _613;
        else
            f_pins_s <= _558;
    end
    assign _2060 = f_pins_s ^ _2059;
    assign _2062 = _2060 & _2061;
    assign _2064 = _2062 == _613;
    assign _2030 = f_rec[287:176];
    assign f_valid1 = _2030[111:111];
    assign _2065 = f_valid1 & _2064;
    assign _2073 = _2065 & _2072;
    assign _2160 = _2073 & _2159;
    assign _2170 = _2160 & _2169;
    assign _2209 = _2170 & _2208;
    assign _2210 = f_in_eval & _2209;
    assign _2214 = _2210 & _2213;
    assign f_fire1 = _2214 & _2057;
    assign _2538 = f_fire1 ? _2789 : _2536;
    assign f_winner = f_fire0 ? _3996 : _2538;
    always @* begin
        case (f_winner)
        0:
            _5347 = _5343;
        1:
            _5347 = _5344;
        2:
            _5347 = _5345;
        default:
            _5347 = _5346;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5348 : _5347;
    assign _6901 = f_a_rst[0:0];
    assign _1473 = f_beat == _870;
    assign f_in_fetch = _546 == _2789;
    assign f_entry_now = f_in_fetch & _1473;
    assign f_act_en = f_entry_now | _2532;
    assign _6902 = f_act_en & _6901;
    assign _6918 = _6902 ? _6917 : _6915;
    assign _6920 = _540 ? _2515 : _6918;
    assign _505 = _6920;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_clk0 <= _2515;
        else
            f_clk0 <= _505;
    end
    assign _2811 = _1554[33:32];
    always @* begin
        case (_2811)
        0:
            _2812 = f_clk0;
        1:
            _2812 = _1523;
        2:
            _2812 = _1526;
        default:
            _2812 = _1526;
        endcase
    end
    assign _2810 = _1554[49:34];
    assign _2813 = _2810 < _2812;
    assign _1554 = f_rec[63:0];
    assign _2808 = _1554[31:31];
    assign _2806 = ~ _2532;
    assign _2807 = f_in_eval & _2806;
    assign _2809 = _2807 & _2808;
    assign _2814 = _2809 & _2813;
    assign _2819 = _2814 & _2818;
    assign _2827 = _2819 | f_unexp_now;
    assign f_viol_now = _2827 | f_amb_now;
    assign _6926 = f_viol_now ? _6925 : f_beat;
    assign _6929 = _2532 ? _6928 : _6926;
    assign _6922 = _546 == _3436;
    assign _6930 = _6922 ? _6929 : f_beat;
    assign _6921 = _546 == _2789;
    assign _6933 = _6921 ? _6932 : _6930;
    assign _6935 = _540 ? _867 : _6933;
    assign _506 = _6935;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_beat <= _867;
        else
            f_beat <= _506;
    end
    assign _6938 = f_beat == _870;
    assign _6939 = _6938 ? _488 : _1479;
    assign _6936 = _546 == _2789;
    assign _6940 = _6936 ? _6939 : _1479;
    assign _507 = _6940;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _1479 <= _1478;
        else
            _1479 <= _507;
    end
    assign f_rec = { _1479,
                     _1482,
                     _1485,
                     _1488 };
    assign _1490 = f_rec[175:64];
    assign f_valid0 = _1490[111:111];
    assign _1498 = f_valid0 & _1497;
    assign _1516 = _1498 & _1515;
    assign _1874 = _1516 & _1873;
    assign _1968 = _1874 & _1967;
    assign _2015 = _1968 & _2014;
    assign f_in_eval = _546 == _3436;
    assign _2016 = f_in_eval & _2015;
    assign _2025 = _2016 & _2024;
    assign f_fire0 = _2025 & _2057;
    assign _2216 = f_fire0 | f_fire1;
    assign _2374 = _2216 | f_fire2;
    assign _2532 = _2374 | f_fire3;
    assign _6959 = _2532 ? _6958 : _6956;
    assign _6944 = _546 == _2761;
    assign _6946 = _6944 ? _3996 : _546;
    assign _6942 = _546 == _3436;
    assign _6960 = _6942 ? _6959 : _6946;
    assign _6941 = _546 == _2789;
    assign _6963 = _6941 ? _6962 : _6960;
    assign _509 = host_stop;
    assign _6965 = _509 ? _3996 : _6963;
    assign _6967 = _540 ? _2789 : _6965;
    assign _510 = _6967;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            _546 <= _3996;
        else
            _546 <= _510;
    end
    assign _548 = _546 == _3996;
    assign _512 = host_verify;
    assign _4354 = _512 & _548;
    assign _4356 = _4354 & _4355;
    assign _6969 = _4356 ? _588 : f_sweeping;
    assign _6979 = f_sweeping ? _6978 : _6969;
    assign _513 = _6979;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_sweeping <= _586;
        else
            f_sweeping <= _513;
    end
    assign _6992 = f_sweeping ? _6991 : _6985;
    assign _514 = _6992;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_image_valid <= _586;
        else
            f_image_valid <= _514;
    end
    assign _516 = host_start;
    assign _527 = _516 & f_image_valid;
    assign _537 = _527 & _536;
    assign _540 = _537 & _539;
    assign _7025 = _540 ? _613 : _7023;
    assign _517 = _7025;
    always @(posedge _502 or posedge _500) begin
        if (_500)
            f_pout <= _613;
        else
            f_pout <= _517;
    end
    assign _2648 = f_pout[7:7];
    assign _519 = host_pin_src;
    assign _2644 = _519[23:21];
    always @* begin
        case (_2644)
        0:
            _2655 = _2648;
        1:
            _2655 = f_lane0_out;
        2:
            _2655 = _2649;
        3:
            _2655 = _2650;
        4:
            _2655 = _2652;
        5:
            _2655 = f_lane1_out;
        6:
            _2655 = _2653;
        default:
            _2655 = _2654;
        endcase
    end
    assign _521 = host_pin_src_hi;
    assign _2643 = _521[7:7];
    assign _2665 = _2643 ? _2664 : _2655;
    assign _2750 = { _2665,
                     _2677,
                     _2689,
                     _2701,
                     _2713,
                     _2725,
                     _2737,
                     _2749 };
    assign _7027 = _2750 & _7026;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7027;
    assign pins_oe = _4309;
    assign st_running = _4239;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2618;
    assign st_accepting = _4238;
    assign st_taken = _2805;
    assign st_taken_edge = _2844;
    assign st_viol = _2831;
    assign st_viol_kind = _2841;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1306;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4234;
    assign st_rx_empty = _4020;
    assign st_vlog_data = _4018;
    assign st_vlog_empty = _3343;
    assign st_cov_rdata = _3494;
    assign st_irq = _3347;
    assign st_halted_viol = _3303;
    assign st_rx_overflow = _3296;
    assign st_vlog_overflow = _3182;
    assign st_cov_overrun = _3175;
    assign st_host_err = _3159;
    assign st_host_err_cause = _3164;
    assign st_lane_active = _3090;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3080;
    assign st_tx_underrun = _3056;
    assign st_digest = _2835;
    assign st_trip = trip_r;
    assign st_drops = _2642;
    assign st_lane_status = _1208;
    assign st_pkt_busy = _248;
    assign st_pkt_rdata = _614;
    assign st_pkt_cnt = _608;
    assign st_cnt = _601;
    assign st_crc = _598;
    assign st_spec_locs = _532;
    assign st_trace_ptr = _595;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _587;

endmodule
