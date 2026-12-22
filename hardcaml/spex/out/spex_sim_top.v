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
    host_cover_en,
    host_trace_en,
    host_crc_expect,
    host_crc_expect_we,
    host_start_loc,
    host_role,
    host_pre_entry,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_len_en,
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
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_readback,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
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
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_data_pin,
    host_lane1_code,
    host_lane1_clk_pin_en,
    host_lane1_readback,
    host_lane1_dir,
    host_rx_to_tx,
    host_lane0_lsb_first,
    host_lane0_skip,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    pins_hn,
    host_lane0_div_int,
    host_lane0_code,
    host_lane0_data_pin,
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
    input host_cover_en;
    input host_trace_en;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [5:0] host_start_loc;
    input [1:0] host_role;
    input host_pre_entry;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input host_lane0_len_en;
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
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input host_lane0_readback;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [6:0] host_match_addr;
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
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [2:0] host_lane1_data_pin;
    input [1:0] host_lane1_code;
    input host_lane1_clk_pin_en;
    input host_lane1_readback;
    input host_lane1_dir;
    input host_rx_to_tx;
    input host_lane0_lsb_first;
    input [5:0] host_lane0_skip;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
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

    wire _556;
    wire _558;
    wire _559;
    wire _560;
    wire _562;
    wire _1;
    reg _557;
    wire [23:0] _578;
    wire [7:0] _583;
    wire [7:0] _605;
    wire [7:0] _9;
    reg [7:0] _584;
    wire [2:0] _812;
    wire [2:0] _853;
    wire [2:0] _854;
    wire [2:0] _815;
    wire [2:0] _814;
    wire [2:0] _816;
    wire [2:0] _817;
    wire [2:0] _855;
    wire [2:0] _857;
    wire [2:0] _859;
    wire [2:0] _12;
    reg [2:0] _813;
    wire [7:0] _1130;
    wire [2:0] _1105;
    wire [2:0] _1067;
    wire [2:0] _1068;
    wire [2:0] _1106;
    wire [2:0] _1108;
    wire [2:0] _1110;
    wire [2:0] _13;
    reg [2:0] _1064;
    wire [7:0] _1120;
    wire [15:0] _1131;
    wire [7:0] _1240;
    wire [7:0] _1241;
    wire [7:0] _1236;
    wire _1237;
    wire _1238;
    wire _1229;
    wire _1226;
    wire _1227;
    wire _1223;
    wire _1220;
    wire _1221;
    wire _1222;
    wire _1224;
    wire _1228;
    wire _1230;
    wire _1219;
    wire _1231;
    wire _1232;
    wire _1239;
    wire [7:0] _1242;
    wire [7:0] _1244;
    wire [7:0] _15;
    reg [7:0] _1235;
    wire [7:0] _1359;
    wire _1355;
    wire _1356;
    wire _1347;
    wire _1344;
    wire _1345;
    wire _1341;
    wire _1338;
    wire _1339;
    wire _1340;
    wire _1342;
    wire _1346;
    wire _1348;
    wire _1218;
    wire _1336;
    wire _1337;
    wire _1349;
    wire _1350;
    wire _1357;
    wire [7:0] _1360;
    wire [7:0] _1362;
    wire [7:0] _16;
    reg [7:0] _1353;
    wire [7:0] _2557;
    wire _2553;
    wire _2554;
    wire _2547;
    wire _2548;
    wire _2555;
    wire [7:0] _2558;
    wire [7:0] _2560;
    wire [7:0] _17;
    reg [7:0] _2551;
    wire [7:0] _2572;
    wire _2568;
    wire _2569;
    wire _2570;
    wire [7:0] _2573;
    wire [7:0] _2575;
    wire [7:0] _18;
    reg [7:0] _2566;
    wire [7:0] _2602;
    wire _2598;
    wire _2599;
    wire _2593;
    wire _2600;
    wire [7:0] _2603;
    wire _20;
    wire [7:0] _2605;
    wire [7:0] _21;
    reg [7:0] _2596;
    wire [39:0] _2606;
    wire [3:0] _2684;
    wire _2724;
    wire _2725;
    wire [1:0] _2721;
    wire _2722;
    wire _2726;
    reg [7:0] _2716;
    wire [7:0] _2707;
    wire [7:0] _2708;
    wire [7:0] _2709;
    reg [7:0] _2712;
    wire [7:0] _2699;
    wire [7:0] _23;
    wire [7:0] _2700;
    reg [7:0] _2703;
    wire [7:0] _2713;
    wire [7:0] _2717;
    wire _2719;
    wire _2720;
    wire _2696;
    wire _2697;
    wire [1:0] _2693;
    wire _2694;
    wire _2698;
    wire _2690;
    wire [5:0] _2688;
    wire _2689;
    wire _2691;
    wire _2687;
    wire _2692;
    wire [3:0] f_trip_now;
    wire [3:0] _2728;
    wire [3:0] _2730;
    wire [3:0] _24;
    reg [3:0] _2685;
    wire [31:0] _2766;
    wire [31:0] _2942;
    wire _2940;
    wire [31:0] _2943;
    wire _2932;
    wire [31:0] _2935;
    wire _2924;
    wire [31:0] _2927;
    wire _2916;
    wire [31:0] _2919;
    wire _2908;
    wire [31:0] _2911;
    wire _2900;
    wire [31:0] _2903;
    wire _2892;
    wire [31:0] _2895;
    wire _2884;
    wire [31:0] _2887;
    wire _2876;
    wire [31:0] _2879;
    wire _2868;
    wire [31:0] _2871;
    wire _2860;
    wire [31:0] _2863;
    wire _2852;
    wire [31:0] _2855;
    wire _2844;
    wire [31:0] _2847;
    wire _2836;
    wire [31:0] _2839;
    wire _2828;
    wire [31:0] _2831;
    wire _2820;
    wire [31:0] _2823;
    wire _2812;
    wire [31:0] _2815;
    wire _2804;
    wire [31:0] _2807;
    wire _2796;
    wire [31:0] _2799;
    wire _2788;
    wire [31:0] _2791;
    wire [11:0] _2782;
    wire [7:0] _2780;
    wire [5:0] _2779;
    wire [1:0] _2777;
    wire [1:0] _2778;
    wire [19:0] _2781;
    wire [31:0] _2783;
    wire [31:0] _2784;
    wire [30:0] _2785;
    wire [31:0] _2787;
    wire [31:0] _2792;
    wire [30:0] _2793;
    wire [31:0] _2795;
    wire [31:0] _2800;
    wire [30:0] _2801;
    wire [31:0] _2803;
    wire [31:0] _2808;
    wire [30:0] _2809;
    wire [31:0] _2811;
    wire [31:0] _2816;
    wire [30:0] _2817;
    wire [31:0] _2819;
    wire [31:0] _2824;
    wire [30:0] _2825;
    wire [31:0] _2827;
    wire [31:0] _2832;
    wire [30:0] _2833;
    wire [31:0] _2835;
    wire [31:0] _2840;
    wire [30:0] _2841;
    wire [31:0] _2843;
    wire [31:0] _2848;
    wire [30:0] _2849;
    wire [31:0] _2851;
    wire [31:0] _2856;
    wire [30:0] _2857;
    wire [31:0] _2859;
    wire [31:0] _2864;
    wire [30:0] _2865;
    wire [31:0] _2867;
    wire [31:0] _2872;
    wire [30:0] _2873;
    wire [31:0] _2875;
    wire [31:0] _2880;
    wire [30:0] _2881;
    wire [31:0] _2883;
    wire [31:0] _2888;
    wire [30:0] _2889;
    wire [31:0] _2891;
    wire [31:0] _2896;
    wire [30:0] _2897;
    wire [31:0] _2899;
    wire [31:0] _2904;
    wire [30:0] _2905;
    wire [31:0] _2907;
    wire [31:0] _2912;
    wire [30:0] _2913;
    wire [31:0] _2915;
    wire [31:0] _2920;
    wire [30:0] _2921;
    wire [31:0] _2923;
    wire [31:0] _2928;
    wire [30:0] _2929;
    wire [31:0] _2931;
    wire [31:0] _2936;
    wire [30:0] _2937;
    wire [31:0] _2939;
    wire [31:0] _2944;
    wire _2764;
    wire [31:0] _2945;
    reg _2733;
    wire _2734;
    wire [31:0] _2947;
    wire [31:0] _26;
    reg [31:0] _2767;
    wire _2980;
    wire _2985;
    wire _2969;
    wire _2974;
    wire _2986;
    wire _2962;
    wire _2963;
    wire _2987;
    wire _2992;
    wire _2994;
    wire _28;
    reg _2990;
    wire _2995;
    wire _3011;
    wire _3016;
    wire _3018;
    wire _30;
    reg _3014;
    wire [1:0] _3024;
    wire [2:0] _3099;
    wire [2:0] _3101;
    wire [2:0] _35;
    reg [2:0] _3098;
    wire _3094;
    wire [2:0] _3084;
    wire [2:0] _3080;
    wire [2:0] _3081;
    wire [2:0] _3085;
    wire [2:0] _3076;
    wire [2:0] _3075;
    wire [2:0] _3077;
    wire [2:0] _3074;
    wire [2:0] _3078;
    wire [2:0] _3086;
    wire _3062;
    wire _3058;
    wire _3059;
    wire _3060;
    wire _3061;
    wire _3063;
    wire _3071;
    wire _3051;
    wire _3052;
    wire _3050;
    wire _3053;
    wire _3054;
    wire _3055;
    wire _3047;
    wire _3048;
    wire [1:0] _38;
    wire _3045;
    wire _3046;
    wire _3049;
    wire _3056;
    wire _3038;
    wire _3042;
    wire _3035;
    wire _3031;
    wire _3036;
    wire _3029;
    wire _40;
    wire _3028;
    wire _3030;
    wire _3037;
    wire _3043;
    wire _3026;
    wire _3025;
    wire _3027;
    wire _3044;
    wire _3057;
    wire _3072;
    wire [2:0] _3087;
    wire _3089;
    wire _3090;
    wire _3095;
    wire _3103;
    wire _42;
    wire _3105;
    wire _43;
    reg _3093;
    wire _2591;
    wire _2590;
    wire _2592;
    wire _2587;
    wire _2588;
    wire _2582;
    wire _2589;
    wire _3106;
    wire _3111;
    wire _3113;
    wire _45;
    reg _3109;
    wire _2563;
    wire _3118;
    wire _3120;
    wire _47;
    reg _3116;
    wire _3165;
    wire f_pkt_drop1;
    wire _49;
    wire _3189;
    wire f_pkt_drop0;
    wire _50;
    wire _3196;
    wire _3194;
    wire _2545;
    wire _2538;
    wire _2546;
    wire _1334;
    wire _1330;
    wire _1335;
    wire _3191;
    wire _51;
    wire _3192;
    wire _3193;
    wire _3195;
    wire _3197;
    wire _3202;
    wire _3204;
    wire _52;
    reg _3200;
    wire _3209;
    wire _3208;
    wire _3210;
    wire _3211;
    wire _3216;
    wire _56;
    wire _3218;
    wire _3220;
    wire _57;
    reg _3214;
    wire _3226;
    wire _3228;
    wire _3224;
    wire _3230;
    wire _3231;
    wire _3232;
    wire _3222;
    wire _3233;
    wire _3235;
    wire _58;
    reg _3207;
    wire _3250;
    wire [4:0] _60;
    wire [5:0] _3243;
    wire _3244;
    wire _3245;
    wire _62;
    wire _3246;
    wire [4:0] _3238;
    wire [4:0] _3236;
    wire [4:0] _64;
    wire _3237;
    wire [4:0] _3239;
    wire [5:0] _3240;
    wire _3241;
    wire _3242;
    wire _3247;
    wire _3251;
    wire _3252;
    wire _3253;
    wire _3394;
    wire _3392;
    wire _3391;
    wire _3393;
    wire _3395;
    wire _3383;
    wire _3381;
    wire _3379;
    wire _3377;
    wire _67;
    wire _3376;
    wire _3378;
    wire _3380;
    wire _3382;
    wire f_host_cov_we;
    wire _3385;
    wire _3386;
    wire [23:0] _3255;
    wire [23:0] _3258;
    wire [23:0] _3259;
    wire [23:0] _68;
    reg [23:0] _3256;
    wire [31:0] _3374;
    wire [11:0] _3368;
    wire _3365;
    wire _3366;
    wire [11:0] _3367;
    wire _3369;
    wire [11:0] _3370;
    wire [11:0] _3371;
    wire [11:0] _3292;
    wire [11:0] _3289;
    wire [12:0] _3286;
    wire [9:0] _3283;
    wire [12:0] _3284;
    wire [12:0] _3285;
    reg [2:0] _3260;
    wire [2:0] _69;
    reg [2:0] _3280;
    wire [12:0] _3281;
    wire [12:0] _3266;
    wire [12:0] _3265;
    wire [15:0] _3261;
    wire _3264;
    wire [12:0] _3267;
    wire [12:0] _70;
    reg [12:0] _3276;
    wire _3282;
    wire [12:0] _3287;
    wire [12:0] _3273;
    wire _3288;
    wire [11:0] _3291;
    wire [15:0] _3268;
    wire _3269;
    wire _71;
    reg _3272;
    wire [11:0] _3293;
    wire [11:0] _72;
    reg [11:0] _3358;
    wire [11:0] _3296;
    reg [1:0] _3262;
    reg [15:0] _3263;
    wire [15:0] _3294;
    wire _3295;
    wire [11:0] _3298;
    wire [11:0] _73;
    reg [11:0] _3355;
    wire _3359;
    wire _3360;
    wire [11:0] _3361;
    wire [11:0] _3352;
    wire _3362;
    wire [11:0] _3363;
    wire _3351;
    wire [11:0] _3364;
    wire [7:0] _3347;
    wire [1:0] _3342;
    wire _3300;
    wire _3299;
    wire _3301;
    wire _74;
    reg _3340;
    wire [1:0] _3343;
    wire [6:0] _3337;
    wire [8:0] _3344;
    wire [7:0] _3335;
    wire [8:0] _3336;
    wire [8:0] _3345;
    wire _3346;
    wire [7:0] _3349;
    wire [31:0] _3372;
    wire [31:0] _76;
    wire [31:0] _3373;
    wire [31:0] _3375;
    reg [31:0] _3387[0:255];
    wire [7:0] _77;
    reg [7:0] _3333;
    wire [7:0] _78;
    reg [7:0] _3329;
    wire [7:0] _2583;
    wire [7:0] _79;
    reg [7:0] _2586;
    wire [7:0] _81;
    wire [7:0] _3326;
    wire _3302;
    wire _2577;
    wire _2576;
    wire _2578;
    wire _3303;
    wire _82;
    reg _2581;
    wire _83;
    reg _3034;
    wire [7:0] _3330;
    wire _85;
    wire [7:0] _3305;
    wire [7:0] _3306;
    wire [7:0] _3308;
    wire [7:0] _86;
    reg [7:0] _565;
    wire _3310;
    wire _3312;
    wire _3313;
    wire _3315;
    wire _87;
    reg _551;
    wire _552;
    wire _553;
    wire [23:0] _545;
    wire [23:0] _3318;
    wire [23:0] _3317;
    wire [23:0] _3319;
    wire [23:0] _3320;
    wire [23:0] _88;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _546;
    wire [7:0] _90;
    wire [7:0] _536;
    wire _538;
    wire _539;
    wire _524;
    wire _525;
    wire _540;
    wire _3322;
    wire _3324;
    wire _91;
    reg f_tr_first;
    wire _541;
    wire _547;
    wire _519;
    wire _3325;
    wire _92;
    reg f_tr_on;
    wire _520;
    wire _548;
    wire _554;
    wire _93;
    reg f_tw_v;
    wire [7:0] _3334;
    wire [31:0] _3388;
    reg [31:0] _3396;
    wire [31:0] _94;
    wire _3397;
    wire _3398;
    wire [31:0] _3400;
    wire _3945;
    wire _3946;
    wire [47:0] _3943;
    reg [47:0] _3947;
    wire _3939;
    wire _3940;
    reg [47:0] _3941;
    wire _3933;
    wire _3934;
    reg [47:0] _3935;
    wire _3927;
    wire _3928;
    reg [47:0] _3929;
    wire _3921;
    wire _3922;
    reg [47:0] _3923;
    wire _3915;
    wire _3916;
    reg [47:0] _3917;
    wire _3909;
    wire _3910;
    reg [47:0] _3911;
    wire [2:0] _3407;
    wire [2:0] _3408;
    wire [2:0] _97;
    reg [2:0] _3405;
    wire _3903;
    wire _3904;
    wire [2:0] _3876;
    wire [28:0] _3416;
    wire [28:0] _3418;
    wire [28:0] _3419;
    wire [2:0] _3412;
    wire _3414;
    wire [28:0] _3420;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3873;
    wire [2:0] _3438;
    wire _3434;
    wire _3435;
    wire _3432;
    wire _3436;
    wire [2:0] _3439;
    wire _3429;
    wire _3430;
    wire _3427;
    wire _3426;
    wire _3428;
    wire _3431;
    wire [2:0] _3441;
    wire _3422;
    wire [2:0] _3442;
    wire [2:0] _99;
    reg [2:0] _3425;
    wire _3864;
    wire [2:0] _3866;
    wire [2:0] _3459;
    wire _3455;
    wire _3456;
    wire _3453;
    wire _3457;
    wire [2:0] _3460;
    wire _3450;
    wire _3451;
    wire _3448;
    wire _3447;
    wire _3449;
    wire _3452;
    wire [2:0] _3462;
    wire _3443;
    wire [2:0] _3463;
    wire [2:0] _100;
    reg [2:0] _3446;
    wire _3861;
    wire [2:0] _3863;
    wire [2:0] _3867;
    wire [2:0] _3480;
    wire _3476;
    wire _3477;
    wire _3474;
    wire _3478;
    wire [2:0] _3481;
    wire _3471;
    wire _3472;
    wire _3469;
    wire _3468;
    wire _3470;
    wire _3473;
    wire [2:0] _3483;
    wire _3464;
    wire [2:0] _3484;
    wire [2:0] _101;
    reg [2:0] _3467;
    wire _3857;
    wire [2:0] _3859;
    wire [2:0] _3501;
    wire _3497;
    wire _3498;
    wire _3495;
    wire _3499;
    wire [2:0] _3502;
    wire _3492;
    wire _3493;
    wire _3490;
    wire _3489;
    wire _3491;
    wire _3494;
    wire [2:0] _3504;
    wire _3485;
    wire [2:0] _3505;
    wire [2:0] _102;
    reg [2:0] _3488;
    wire _3854;
    wire [2:0] _3856;
    wire [2:0] _3860;
    wire [2:0] _3868;
    wire [2:0] _3522;
    wire _3518;
    wire _3519;
    wire _3516;
    wire _3520;
    wire [2:0] _3523;
    wire _3513;
    wire _3514;
    wire _3511;
    wire _3510;
    wire _3512;
    wire _3515;
    wire [2:0] _3525;
    wire _3506;
    wire [2:0] _3526;
    wire [2:0] _103;
    reg [2:0] _3509;
    wire _3849;
    wire [2:0] _3851;
    wire [2:0] _3543;
    wire _3539;
    wire _3540;
    wire _3537;
    wire _3541;
    wire [2:0] _3544;
    wire _3534;
    wire _3535;
    wire _3532;
    wire _3531;
    wire _3533;
    wire _3536;
    wire [2:0] _3546;
    wire _3527;
    wire [2:0] _3547;
    wire [2:0] _104;
    reg [2:0] _3530;
    wire _3846;
    wire [2:0] _3848;
    wire [2:0] _3852;
    wire [2:0] _3564;
    wire _3560;
    wire _3561;
    wire _3558;
    wire _3562;
    wire [2:0] _3565;
    wire _3555;
    wire _3556;
    wire _3553;
    wire _3552;
    wire _3554;
    wire _3557;
    wire [2:0] _3567;
    wire _3548;
    wire [2:0] _3568;
    wire [2:0] _105;
    reg [2:0] _3551;
    wire _3842;
    wire [2:0] _3844;
    wire [2:0] _3585;
    wire _3581;
    wire _3582;
    wire _3579;
    wire _3583;
    wire [2:0] _3586;
    wire _3576;
    wire _3577;
    wire _3574;
    wire _3573;
    wire _3575;
    wire _3578;
    wire [2:0] _3588;
    wire _3569;
    wire [2:0] _3589;
    wire [2:0] _106;
    reg [2:0] _3572;
    wire _3839;
    wire [2:0] _3841;
    wire [2:0] _3845;
    wire [2:0] _3853;
    wire [2:0] _3869;
    wire _3834;
    wire _3833;
    wire _3835;
    wire _3831;
    wire _3830;
    wire _3832;
    wire _3836;
    wire _3827;
    wire _3826;
    wire _3828;
    wire _3824;
    wire _3823;
    wire _3825;
    wire _3829;
    wire _3837;
    wire [2:0] _3870;
    wire [2:0] _3607;
    wire _3603;
    wire _3604;
    wire _3601;
    wire _3605;
    wire [2:0] _3608;
    wire _3598;
    wire _3599;
    wire _3597;
    wire _3600;
    wire [2:0] _3610;
    wire _3591;
    wire [2:0] _3596;
    wire _3590;
    wire [2:0] _3611;
    wire [2:0] _107;
    reg [2:0] _3594;
    wire _3812;
    wire _3811;
    wire _3813;
    wire [2:0] _3815;
    wire [2:0] _3629;
    wire _3625;
    wire _3626;
    wire _3623;
    wire _3627;
    wire [2:0] _3630;
    wire _3620;
    wire _3621;
    wire _3619;
    wire _3622;
    wire [2:0] _3632;
    wire _3613;
    wire [2:0] _3618;
    wire _3612;
    wire [2:0] _3633;
    wire [2:0] _108;
    reg [2:0] _3616;
    wire _3807;
    wire _3806;
    wire _3808;
    wire [2:0] _3810;
    wire _3816;
    wire [2:0] _3817;
    wire [2:0] _3651;
    wire _3647;
    wire _3648;
    wire _3645;
    wire _3649;
    wire [2:0] _3652;
    wire _3642;
    wire _3643;
    wire _3641;
    wire _3644;
    wire [2:0] _3654;
    wire _3635;
    wire [2:0] _3640;
    wire _3634;
    wire [2:0] _3655;
    wire [2:0] _109;
    reg [2:0] _3638;
    wire _3800;
    wire _3799;
    wire _3801;
    wire [2:0] _3803;
    wire [2:0] _3673;
    wire _3669;
    wire _3670;
    wire _3667;
    wire _3671;
    wire [2:0] _3674;
    wire _3664;
    wire _3665;
    wire _3663;
    wire _3666;
    wire [2:0] _3676;
    wire _3657;
    wire [2:0] _3662;
    wire _3656;
    wire [2:0] _3677;
    wire [2:0] _110;
    reg [2:0] _3660;
    wire _3795;
    wire _3794;
    wire _3796;
    wire [2:0] _3798;
    wire _3804;
    wire [2:0] _3805;
    wire _3818;
    wire [2:0] _3819;
    wire [2:0] _3695;
    wire _3691;
    wire _3692;
    wire _3689;
    wire _3693;
    wire [2:0] _3696;
    wire _3686;
    wire _3687;
    wire _3685;
    wire _3688;
    wire [2:0] _3698;
    wire _3679;
    wire [2:0] _3684;
    wire _3678;
    wire [2:0] _3699;
    wire [2:0] _111;
    reg [2:0] _3682;
    wire _3786;
    wire _3785;
    wire _3787;
    wire [2:0] _3789;
    wire [2:0] _3717;
    wire _3713;
    wire _3714;
    wire _3711;
    wire _3715;
    wire [2:0] _3718;
    wire _3708;
    wire _3709;
    wire _3707;
    wire _3710;
    wire [2:0] _3720;
    wire _3701;
    wire [2:0] _3706;
    wire _3700;
    wire [2:0] _3721;
    wire [2:0] _112;
    reg [2:0] _3704;
    wire _3781;
    wire _3780;
    wire _3782;
    wire [2:0] _3784;
    wire _3790;
    wire [2:0] _3791;
    wire [2:0] _3739;
    wire _3735;
    wire _3736;
    wire _3733;
    wire _3737;
    wire [2:0] _3740;
    wire _3730;
    wire _3731;
    wire _3729;
    wire _3732;
    wire [2:0] _3742;
    wire _3723;
    wire [2:0] _3728;
    wire _3722;
    wire [2:0] _3743;
    wire [2:0] _113;
    reg [2:0] _3726;
    wire _3774;
    wire _3773;
    wire _3775;
    wire [2:0] _3777;
    wire [2:0] _3761;
    wire _3757;
    wire _3758;
    wire _3755;
    wire _3759;
    wire [2:0] _3762;
    wire _3752;
    wire _3753;
    wire _3751;
    wire _3754;
    wire [2:0] _3764;
    wire _3745;
    wire [2:0] _3750;
    wire _3744;
    wire [2:0] _3765;
    wire [2:0] _114;
    reg [2:0] _3748;
    wire _3769;
    wire _3768;
    wire _3770;
    wire [2:0] _3772;
    wire _3778;
    wire [2:0] _3779;
    wire _3792;
    wire [2:0] _3793;
    wire _3820;
    wire [2:0] _3821;
    wire [2:0] _3822;
    wire [2:0] _3871;
    wire [2:0] _3766;
    wire _3872;
    wire [28:0] _3875;
    wire [31:0] _3877;
    wire [47:0] _3878;
    reg [47:0] _3881;
    wire [47:0] _115;
    reg [47:0] _3905;
    wire [2:0] _3898;
    wire [3:0] _3887;
    wire [3:0] _3888;
    wire [3:0] _3886;
    wire [3:0] _3889;
    wire [3:0] _2561;
    wire _2562;
    wire _3401;
    wire _3402;
    wire _3884;
    wire [3:0] _3890;
    reg [3:0] _3893;
    wire [3:0] _116;
    wire _3249;
    wire _3882;
    wire _118;
    wire _3883;
    wire [2:0] _3899;
    wire [2:0] _119;
    reg [2:0] _3896;
    reg [47:0] _3948;
    wire [4:0] _4160;
    wire _4161;
    wire _4162;
    reg [7:0] _4163;
    wire [4:0] _4154;
    wire _4155;
    wire _4156;
    reg [7:0] _4157;
    wire [4:0] _4148;
    wire _4149;
    wire _4150;
    reg [7:0] _4151;
    wire [4:0] _4142;
    wire _4143;
    wire _4144;
    reg [7:0] _4145;
    wire [4:0] _4136;
    wire _4137;
    wire _4138;
    reg [7:0] _4139;
    wire [4:0] _4130;
    wire _4131;
    wire _4132;
    reg [7:0] _4133;
    wire [4:0] _4124;
    wire _4125;
    wire _4126;
    reg [7:0] _4127;
    wire [4:0] _4118;
    wire _4119;
    wire _4120;
    reg [7:0] _4121;
    wire [4:0] _4112;
    wire _4113;
    wire _4114;
    reg [7:0] _4115;
    wire [4:0] _4106;
    wire _4107;
    wire _4108;
    reg [7:0] _4109;
    wire [4:0] _4100;
    wire _4101;
    wire _4102;
    reg [7:0] _4103;
    wire [4:0] _4094;
    wire _4095;
    wire _4096;
    reg [7:0] _4097;
    wire [4:0] _4088;
    wire _4089;
    wire _4090;
    reg [7:0] _4091;
    wire [4:0] _4082;
    wire _4083;
    wire _4084;
    reg [7:0] _4085;
    wire [4:0] _4076;
    wire _4077;
    wire _4078;
    reg [7:0] _4079;
    wire [4:0] _4070;
    wire _4071;
    wire _4072;
    reg [7:0] _4073;
    wire [4:0] _4064;
    wire _4065;
    wire _4066;
    reg [7:0] _4067;
    wire [4:0] _4058;
    wire _4059;
    wire _4060;
    reg [7:0] _4061;
    wire [4:0] _4052;
    wire _4053;
    wire _4054;
    reg [7:0] _4055;
    wire [4:0] _4046;
    wire _4047;
    wire _4048;
    reg [7:0] _4049;
    wire [4:0] _4040;
    wire _4041;
    wire _4042;
    reg [7:0] _4043;
    wire [4:0] _4034;
    wire _4035;
    wire _4036;
    reg [7:0] _4037;
    wire [4:0] _4028;
    wire _4029;
    wire _4030;
    reg [7:0] _4031;
    wire [4:0] _4022;
    wire _4023;
    wire _4024;
    reg [7:0] _4025;
    wire [4:0] _4016;
    wire _4017;
    wire _4018;
    reg [7:0] _4019;
    wire [4:0] _4010;
    wire _4011;
    wire _4012;
    reg [7:0] _4013;
    wire [4:0] _4004;
    wire _4005;
    wire _4006;
    reg [7:0] _4007;
    wire [4:0] _3998;
    wire _3999;
    wire _4000;
    reg [7:0] _4001;
    wire [4:0] _3992;
    wire _3993;
    wire _3994;
    reg [7:0] _3995;
    wire [4:0] _3986;
    wire _3987;
    wire _3988;
    reg [7:0] _3989;
    wire _3981;
    wire _3982;
    reg [7:0] _3983;
    wire [4:0] _3961;
    wire [4:0] _3962;
    wire [4:0] _3956;
    wire [4:0] _3957;
    wire [4:0] _3963;
    reg [4:0] _3966;
    wire [4:0] _122;
    wire _3975;
    wire _3976;
    reg [7:0] _3977;
    wire [4:0] _3970;
    wire [4:0] _3971;
    wire [4:0] _123;
    reg [4:0] _3960;
    reg [7:0] _4164;
    wire [31:0] _4165;
    wire [31:0] _4166;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _2772;
    wire [1:0] _2768;
    wire [1:0] _2770;
    reg [1:0] _2773;
    reg _2763;
    reg [1:0] _2776;
    reg _2737;
    wire _4167;
    wire _4168;
    wire _4169;
    wire [7:0] _4241;
    wire [7:0] _4242;
    wire [7:0] _4191;
    wire [7:0] _4190;
    wire [7:0] _4192;
    wire [7:0] _4188;
    wire [7:0] _4187;
    wire [7:0] _4186;
    wire [7:0] _4185;
    reg [7:0] _4189;
    wire [7:0] _4193;
    wire [7:0] _4194;
    wire [7:0] _4183;
    wire [7:0] _4184;
    wire [7:0] _4195;
    wire [7:0] _4235;
    wire [7:0] _4236;
    wire [7:0] _4238;
    wire [7:0] _4240;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _4243;
    wire [7:0] _140;
    wire [7:0] _6922;
    wire _2680;
    wire _2679;
    wire _2677;
    wire _2678;
    wire _2676;
    wire _2675;
    wire _2674;
    wire [2:0] _2673;
    reg _2681;
    wire _2671;
    wire _2670;
    wire _2668;
    wire _2669;
    wire _2667;
    wire _2666;
    wire _2665;
    wire [2:0] _2664;
    reg _2672;
    wire _2662;
    wire _2661;
    wire _2659;
    wire _2660;
    wire _2658;
    wire _2657;
    wire _2656;
    wire [2:0] _2655;
    reg _2663;
    wire _2653;
    wire _2652;
    wire _2650;
    wire _2651;
    wire _2649;
    wire _2648;
    wire _2647;
    wire [2:0] _2646;
    reg _2654;
    wire _2644;
    wire _2643;
    wire _2641;
    wire _2642;
    wire _2640;
    wire _2639;
    wire _2638;
    wire [2:0] _2637;
    reg _2645;
    wire _2635;
    wire _2634;
    wire _2632;
    wire _2633;
    wire _2631;
    wire _2630;
    wire _2629;
    wire [2:0] _2628;
    reg _2636;
    wire _2626;
    wire _2625;
    wire _2623;
    wire _2624;
    wire _2622;
    wire _2621;
    wire _2620;
    wire [2:0] _2619;
    reg _2627;
    wire _2617;
    wire _2616;
    wire _2614;
    wire _2615;
    wire _2613;
    wire _2612;
    wire [3:0] _6913;
    wire [7:0] _6915;
    wire [5:0] _6909;
    wire [7:0] _6911;
    wire [6:0] _6905;
    wire [7:0] _6907;
    wire _6904;
    wire [7:0] _6908;
    wire _6903;
    wire [7:0] _6912;
    wire _6902;
    wire [7:0] _6916;
    wire [7:0] _6917;
    wire [3:0] _4230;
    wire [7:0] _4232;
    wire [5:0] _4226;
    wire [7:0] _4228;
    wire [6:0] _4222;
    wire [7:0] _4224;
    wire [7:0] _4219;
    wire [7:0] _4218;
    reg [7:0] _4221;
    wire _4211;
    wire [7:0] _4225;
    wire _4210;
    wire [7:0] _4229;
    wire _4209;
    wire [7:0] _4233;
    wire _4196;
    wire f_a_tx_en;
    wire [7:0] _4234;
    wire [7:0] _6900;
    wire [7:0] _6895;
    wire [7:0] _6894;
    wire [7:0] _6896;
    wire [7:0] _6892;
    wire [7:0] _6891;
    wire [7:0] _6890;
    wire [7:0] _6889;
    reg [7:0] _6893;
    wire [7:0] _6897;
    wire [7:0] _6898;
    wire [7:0] _4180;
    wire [7:0] _4179;
    wire [7:0] _4181;
    wire [7:0] _4177;
    wire [7:0] _4176;
    wire [7:0] _4175;
    wire [7:0] _4174;
    reg [7:0] _4178;
    wire [7:0] f_a_mask;
    wire [7:0] _6887;
    wire [7:0] _6888;
    wire [7:0] _6899;
    wire [7:0] _6901;
    wire [7:0] _6918;
    wire _4171;
    wire f_drive;
    wire _4173;
    wire [7:0] _6919;
    wire _142;
    wire _144;
    wire _508;
    wire _509;
    wire [6:0] _504;
    wire _505;
    wire [6:0] _499;
    wire _503;
    wire _506;
    wire [31:0] _146;
    wire [31:0] _6880;
    wire [31:0] _4358;
    wire [30:0] _4356;
    wire [31:0] _4357;
    wire [31:0] _4359;
    wire [30:0] _4353;
    wire [31:0] _4354;
    wire [30:0] _4346;
    wire [31:0] _4347;
    wire [31:0] _4349;
    wire [30:0] _4343;
    wire [31:0] _4344;
    wire [30:0] _4336;
    wire [31:0] _4337;
    wire [31:0] _4339;
    wire [30:0] _4333;
    wire [31:0] _4334;
    wire [30:0] _4326;
    wire [31:0] _4327;
    wire [31:0] _4329;
    wire [30:0] _4323;
    wire [31:0] _4324;
    wire [30:0] _4316;
    wire [31:0] _4317;
    wire [31:0] _4319;
    wire [30:0] _4313;
    wire [31:0] _4314;
    wire [30:0] _4306;
    wire [31:0] _4307;
    wire [31:0] _4309;
    wire [30:0] _4303;
    wire [31:0] _4304;
    wire [30:0] _4296;
    wire [31:0] _4297;
    wire [31:0] _4299;
    wire [30:0] _4293;
    wire [31:0] _4294;
    wire [30:0] _4286;
    wire [31:0] _4287;
    wire [31:0] _4289;
    wire [30:0] _4283;
    wire [31:0] _4284;
    wire [7:0] _4277;
    wire [7:0] _4276;
    wire [7:0] _4275;
    wire [7:0] _4274;
    wire [7:0] _4273;
    wire [7:0] _4272;
    wire [7:0] _4271;
    wire [7:0] _4270;
    wire [7:0] _4269;
    wire [7:0] _4268;
    wire [7:0] _4267;
    wire [7:0] _4266;
    wire [7:0] _4265;
    wire [7:0] _4264;
    wire [7:0] _4263;
    wire [7:0] _4262;
    wire [3:0] _4259;
    wire [3:0] _4261;
    reg [7:0] _4278;
    wire [31:0] _4279;
    wire _4256;
    wire _4257;
    wire [31:0] _4361;
    wire [31:0] _4251;
    wire [31:0] _4362;
    wire [31:0] _147;
    reg [31:0] _4249;
    wire [31:0] _4280;
    wire _4281;
    wire [31:0] _4290;
    wire _4291;
    wire [31:0] _4300;
    wire _4301;
    wire [31:0] _4310;
    wire _4311;
    wire [31:0] _4320;
    wire _4321;
    wire [31:0] _4330;
    wire _4331;
    wire [31:0] _4340;
    wire _4341;
    wire [31:0] _4350;
    wire _4351;
    wire [31:0] _4360;
    wire [31:0] _6881;
    wire f_sw_match;
    wire _6883;
    wire _6885;
    wire _6874;
    wire _6875;
    wire _6877;
    wire _6879;
    wire f_sw_last;
    wire _6870;
    wire _149;
    wire _6864;
    wire _6865;
    wire _6866;
    wire _6867;
    wire _6872;
    wire _4245;
    wire [1:0] _6856;
    wire [1:0] _6852;
    wire _6843;
    wire [1:0] _6845;
    wire _6842;
    wire [1:0] _6847;
    wire _6841;
    wire [1:0] _6849;
    wire [1:0] _6850;
    wire [7:0] _2494;
    wire _2496;
    wire _2487;
    wire [15:0] _2482;
    wire _2483;
    wire _2484;
    wire _2481;
    wire _2485;
    wire _2488;
    wire [3:0] _2478;
    wire _2480;
    wire _2489;
    wire _2476;
    wire _2472;
    wire _2473;
    wire _2470;
    wire _2474;
    wire _2477;
    wire _2468;
    wire [15:0] _2463;
    wire _2464;
    wire _2458;
    wire _2465;
    wire _2456;
    wire _2466;
    wire _2469;
    wire [1:0] _2455;
    reg _2490;
    wire _2454;
    wire _2491;
    wire [15:0] _2439;
    wire _2441;
    wire [16:0] _2434;
    wire [15:0] _2429;
    wire [15:0] _2427;
    wire [15:0] _2426;
    wire _2424;
    wire _2425;
    wire [15:0] _2428;
    wire [15:0] _2430;
    wire [16:0] _2431;
    wire [16:0] _2432;
    reg [16:0] _2435;
    wire _2436;
    wire _2437;
    wire [15:0] _2419;
    wire _2421;
    wire [13:0] _2365;
    wire [16:0] _2412;
    wire [15:0] _2362;
    wire [15:0] _2356;
    wire [15:0] _2355;
    wire _2353;
    wire _2354;
    wire [15:0] _2357;
    wire [15:0] _2363;
    wire [16:0] _2364;
    wire [16:0] _2413;
    reg [16:0] _2416;
    wire [16:0] _2351;
    wire _2417;
    wire _2418;
    wire _2422;
    wire _2438;
    wire [1:0] _2347;
    reg [15:0] _2348;
    wire _2350;
    wire _2442;
    wire [7:0] _2341;
    wire _2343;
    wire _2344;
    wire _2340;
    wire _2345;
    wire [7:0] _2334;
    wire [7:0] _2332;
    wire [7:0] _2333;
    wire [7:0] _2335;
    wire _2337;
    wire _2338;
    wire _2346;
    wire _2443;
    wire _2453;
    wire _2492;
    wire _2493;
    wire _2497;
    wire f_fire3;
    wire [7:0] _1961;
    wire _1963;
    wire _1949;
    wire _1945;
    wire _1946;
    wire _1943;
    wire _1947;
    wire _1950;
    wire [3:0] _1940;
    wire _1942;
    wire _1951;
    wire _1935;
    wire _1931;
    wire _1932;
    wire _1929;
    wire _1933;
    wire _1936;
    wire _1927;
    wire [15:0] _1922;
    wire _1923;
    wire _1917;
    wire _1924;
    wire _1915;
    wire _1925;
    wire _1928;
    wire [1:0] _1914;
    reg _1952;
    wire _1913;
    wire _1953;
    wire [15:0] _1830;
    wire _1832;
    wire [15:0] _1820;
    wire [15:0] _1818;
    wire [15:0] _1817;
    wire _1815;
    wire _1816;
    wire [15:0] _1819;
    wire [15:0] _1821;
    wire [16:0] _1822;
    wire [16:0] _1823;
    reg [16:0] _1826;
    wire _1827;
    wire _1828;
    wire [15:0] _1810;
    wire _1812;
    wire [16:0] _1803;
    wire [15:0] _1475;
    wire [15:0] _1470;
    wire [15:0] _1469;
    wire _1467;
    wire _1468;
    wire [15:0] _1471;
    wire [15:0] _1476;
    wire [16:0] _1477;
    wire [16:0] _1804;
    reg [16:0] _1807;
    wire [16:0] _1462;
    wire _1808;
    wire _1809;
    wire _1813;
    wire _1829;
    wire [1:0] _1449;
    reg [15:0] _1459;
    wire _1461;
    wire _1833;
    wire [7:0] _1443;
    wire _1445;
    wire _1446;
    wire _1433;
    wire _1447;
    wire [7:0] _1426;
    wire [7:0] _1424;
    wire [7:0] _1425;
    wire [7:0] _1427;
    wire _1429;
    wire [127:0] _1410;
    wire _6831;
    wire [127:0] _6832;
    wire [2:0] _6823;
    wire [2:0] _6825;
    wire [2:0] _6819;
    wire _6814;
    wire [2:0] _6816;
    wire [7:0] _2754;
    wire _2756;
    wire _2757;
    wire _2752;
    wire _2753;
    wire f_unexp_now;
    wire _4366;
    wire _4367;
    wire _4369;
    wire _4370;
    wire _4365;
    wire _4363;
    wire _4371;
    wire _150;
    reg _2749;
    wire _2750;
    wire [15:0] _6808;
    wire _6804;
    wire [14:0] _6803;
    wire [15:0] _6805;
    wire [15:0] _6800;
    wire [15:0] _6801;
    wire _6797;
    wire _6798;
    wire _6799;
    wire [15:0] _6802;
    wire _6794;
    wire _6795;
    wire [15:0] _6806;
    wire _6792;
    wire _1399;
    wire _1403;
    wire _1397;
    wire _1404;
    wire _1392;
    wire _4561;
    wire _4562;
    wire _4538;
    wire _4563;
    wire [5:0] _1390;
    wire [5:0] _152;
    wire [7:0] _2326;
    wire _2328;
    wire _2319;
    wire _2315;
    wire _2316;
    wire _2313;
    wire _2317;
    wire _2320;
    wire [3:0] _2310;
    wire _2312;
    wire _2321;
    wire _2308;
    wire _2304;
    wire _2305;
    wire _2302;
    wire _2306;
    wire _2309;
    wire _2300;
    wire [15:0] _2295;
    wire _2296;
    wire _2290;
    wire _2297;
    wire _2288;
    wire _2298;
    wire _2301;
    wire [1:0] _2287;
    reg _2322;
    wire _2286;
    wire _2323;
    wire [15:0] _2271;
    wire _2273;
    wire [15:0] _2261;
    wire [15:0] _2259;
    wire [15:0] _2258;
    wire _2256;
    wire _2257;
    wire [15:0] _2260;
    wire [15:0] _2262;
    wire [16:0] _2263;
    wire [16:0] _2264;
    reg [16:0] _2267;
    wire _2268;
    wire _2269;
    wire [15:0] _2251;
    wire _2253;
    wire [16:0] _2244;
    wire [15:0] _2194;
    wire [15:0] _2189;
    wire [15:0] _2188;
    wire _2186;
    wire _2187;
    wire [15:0] _2190;
    wire [15:0] _2195;
    wire [16:0] _2196;
    wire [16:0] _2245;
    reg [16:0] _2248;
    wire [16:0] _2184;
    wire _2249;
    wire _2250;
    wire _2254;
    wire _2270;
    wire [1:0] _2180;
    reg [15:0] _2181;
    wire _2183;
    wire _2274;
    wire [7:0] _2174;
    wire _2176;
    wire _2177;
    wire _2173;
    wire _2178;
    wire [7:0] _2167;
    wire [7:0] _2165;
    wire [7:0] _2166;
    wire [7:0] _2168;
    wire _2170;
    wire _2171;
    wire _2179;
    wire _2275;
    wire _2285;
    wire _2324;
    wire _2325;
    wire _2329;
    wire f_fire2;
    wire [1:0] _2503;
    wire _1995;
    wire [7:0] _1985;
    wire [7:0] _1979;
    wire [7:0] _1973;
    wire [7:0] _1967;
    wire [7:0] _1968;
    wire [7:0] _1974;
    wire [7:0] _1980;
    wire [7:0] f_relevant;
    wire [7:0] _1987;
    wire _1989;
    wire _1990;
    wire f_amb_now;
    wire _1992;
    wire _1996;
    wire [7:0] _1959;
    wire [7:0] _4376;
    wire [7:0] _4377;
    wire _4373;
    wire [7:0] _4375;
    wire _4372;
    wire [7:0] _4378;
    wire [7:0] _4380;
    wire [7:0] _153;
    reg [7:0] _1958;
    wire [7:0] f_multi_eff;
    wire [7:0] _2159;
    wire _2161;
    wire _2152;
    wire _2148;
    wire _2149;
    wire _2146;
    wire _2150;
    wire _2153;
    wire [15:0] _1937;
    wire _4385;
    wire _4384;
    wire _4386;
    wire _4383;
    wire _4387;
    wire _4382;
    wire _4388;
    wire [14:0] _4381;
    wire [15:0] _4389;
    wire [15:0] _154;
    reg [15:0] _1939;
    wire [3:0] _2143;
    wire _2145;
    wire _2154;
    wire _2141;
    wire _2137;
    wire _2138;
    wire _2135;
    wire _2139;
    wire _2142;
    wire _2133;
    wire [15:0] _2128;
    wire _2129;
    wire _2123;
    wire _2130;
    wire _2121;
    wire _2131;
    wire _2134;
    wire [1:0] _2120;
    reg _2155;
    wire [1:0] _156;
    wire [1:0] _4390;
    wire [1:0] _157;
    reg [1:0] _1910;
    wire _1912;
    wire _2119;
    wire _2156;
    wire [15:0] _2104;
    wire _2106;
    wire [15:0] _2094;
    wire [15:0] _2092;
    wire [15:0] _2091;
    wire _2089;
    wire _2090;
    wire [15:0] _2093;
    wire [15:0] _2095;
    wire [16:0] _2096;
    wire [16:0] _2097;
    reg [16:0] _2100;
    wire _2101;
    wire _2102;
    wire [15:0] _2084;
    wire _2086;
    wire [16:0] _2077;
    wire [15:0] _2027;
    wire [15:0] _2022;
    wire [15:0] _2021;
    wire _2019;
    wire _2020;
    wire [15:0] _2023;
    wire [15:0] _2028;
    wire [16:0] _2029;
    wire [16:0] _2078;
    reg [16:0] _2081;
    wire [16:0] _2017;
    wire _2082;
    wire _2083;
    wire _2087;
    wire _2103;
    wire [15:0] _4422;
    wire _4415;
    wire [15:0] _4416;
    wire [15:0] _4412;
    wire _4408;
    wire _4409;
    wire _4410;
    wire [15:0] _4413;
    wire _4405;
    wire _4406;
    wire [15:0] _4417;
    wire _4400;
    wire _4401;
    wire [15:0] _4423;
    wire [15:0] _4425;
    wire [15:0] _158;
    reg [15:0] _1458;
    wire _2403;
    wire [2:0] _2405;
    wire _2400;
    wire [2:0] _2402;
    wire _2406;
    wire [2:0] _2407;
    wire _2395;
    wire [2:0] _2397;
    wire _2392;
    wire [2:0] _2394;
    wire _2398;
    wire [2:0] _2399;
    wire _2408;
    wire [2:0] _2409;
    wire _2385;
    wire [2:0] _2387;
    wire _2382;
    wire [2:0] _2384;
    wire _2388;
    wire [2:0] _2389;
    wire _2377;
    wire [2:0] _2379;
    wire [1:0] _4426;
    wire _4428;
    wire _4429;
    wire [127:0] _4430;
    wire [127:0] _159;
    reg [127:0] f_shadow3;
    wire [127:0] _2361;
    wire [7:0] _2372;
    wire [7:0] _2370;
    wire [7:0] _2369;
    wire _2367;
    wire _2368;
    wire [7:0] _2371;
    wire [7:0] _2373;
    wire _2374;
    wire [2:0] _2376;
    wire _2380;
    wire [2:0] _2381;
    wire _2390;
    wire [2:0] _2391;
    wire _2410;
    wire [2:0] _2411;
    reg [2:0] f_adjage3;
    wire _2235;
    wire [2:0] _2237;
    wire _2232;
    wire [2:0] _2234;
    wire _2238;
    wire [2:0] _2239;
    wire _2227;
    wire [2:0] _2229;
    wire _2224;
    wire [2:0] _2226;
    wire _2230;
    wire [2:0] _2231;
    wire _2240;
    wire [2:0] _2241;
    wire _2217;
    wire [2:0] _2219;
    wire _2214;
    wire [2:0] _2216;
    wire _2220;
    wire [2:0] _2221;
    wire _2209;
    wire [2:0] _2211;
    wire [7:0] _2204;
    wire [7:0] _2202;
    wire [1:0] _4431;
    wire _4433;
    wire _4434;
    wire [127:0] _4435;
    wire [127:0] _160;
    reg [127:0] f_shadow2;
    wire _4438;
    wire [127:0] _4439;
    wire [127:0] _4440;
    wire _4436;
    wire [127:0] _4441;
    wire [127:0] _161;
    reg [127:0] _1414;
    wire [7:0] _2201;
    wire _2199;
    wire _2200;
    wire [7:0] _2203;
    wire [7:0] _2205;
    wire _2206;
    wire [2:0] _2208;
    wire _2212;
    wire [2:0] _2213;
    wire _2222;
    wire [2:0] _2223;
    wire _2242;
    wire [2:0] _2243;
    reg [2:0] f_adjage2;
    wire _2068;
    wire [2:0] _2070;
    wire _2065;
    wire [2:0] _2067;
    wire _2071;
    wire [2:0] _2072;
    wire _2060;
    wire [2:0] _2062;
    wire _2057;
    wire [2:0] _2059;
    wire _2063;
    wire [2:0] _2064;
    wire _2073;
    wire [2:0] _2074;
    wire _2050;
    wire [2:0] _2052;
    wire _2047;
    wire [2:0] _2049;
    wire _2053;
    wire [2:0] _2054;
    wire _2042;
    wire [2:0] _2044;
    wire [7:0] _2037;
    wire [7:0] _2035;
    wire [1:0] _4442;
    wire _4444;
    wire _4445;
    wire [127:0] _4446;
    wire [127:0] _162;
    reg [127:0] f_shadow1;
    wire _4449;
    wire [127:0] _4450;
    wire [127:0] _4451;
    wire _4447;
    wire [127:0] _4452;
    wire [127:0] _163;
    reg [127:0] _1417;
    wire [7:0] _2034;
    wire _2032;
    wire _2033;
    wire [7:0] _2036;
    wire [7:0] _2038;
    wire _2039;
    wire [2:0] _2041;
    wire _2045;
    wire [2:0] _2046;
    wire _2055;
    wire [2:0] _2056;
    wire _2075;
    wire [2:0] _2076;
    reg [2:0] f_adjage1;
    wire _1792;
    wire [2:0] _1793;
    wire [2:0] _1789;
    wire [2:0] _1786;
    wire _4454;
    wire [2:0] _4456;
    wire _4453;
    wire [2:0] _4457;
    wire [2:0] _164;
    reg [2:0] f_tage0;
    wire _1781;
    wire _1782;
    wire _1776;
    wire _1783;
    wire _1784;
    wire [2:0] _1787;
    wire _1773;
    wire _1774;
    wire _1772;
    wire _1775;
    wire [2:0] _1790;
    wire _1769;
    wire _1768;
    wire _1770;
    wire _1771;
    wire [2:0] _1794;
    wire _1765;
    wire _1766;
    wire [2:0] _1795;
    wire _1763;
    wire [2:0] _1796;
    wire _1758;
    wire [2:0] _1759;
    wire [2:0] _1755;
    wire [2:0] _1752;
    wire _4459;
    wire [2:0] _4461;
    wire _4458;
    wire [2:0] _4462;
    wire [2:0] _165;
    reg [2:0] f_tage1;
    wire _1747;
    wire _1748;
    wire _1742;
    wire _1749;
    wire _1750;
    wire [2:0] _1753;
    wire _1739;
    wire _1740;
    wire _1738;
    wire _1741;
    wire [2:0] _1756;
    wire _1735;
    wire _1734;
    wire _1736;
    wire _1737;
    wire [2:0] _1760;
    wire _1731;
    wire _1732;
    wire [2:0] _1761;
    wire _1729;
    wire [2:0] _1762;
    wire _1797;
    wire [2:0] _1798;
    wire _1722;
    wire [2:0] _1723;
    wire [2:0] _1719;
    wire [2:0] _1716;
    wire _4464;
    wire [2:0] _4466;
    wire _4463;
    wire [2:0] _4467;
    wire [2:0] _166;
    reg [2:0] f_tage2;
    wire _1711;
    wire _1712;
    wire _1706;
    wire _1713;
    wire _1714;
    wire [2:0] _1717;
    wire _1703;
    wire _1704;
    wire _1702;
    wire _1705;
    wire [2:0] _1720;
    wire _1699;
    wire _1698;
    wire _1700;
    wire _1701;
    wire [2:0] _1724;
    wire _1695;
    wire _1696;
    wire [2:0] _1725;
    wire _1693;
    wire [2:0] _1726;
    wire _1688;
    wire [2:0] _1689;
    wire [2:0] _1685;
    wire [2:0] _1682;
    wire _4469;
    wire [2:0] _4471;
    wire _4468;
    wire [2:0] _4472;
    wire [2:0] _167;
    reg [2:0] f_tage3;
    wire _1677;
    wire _1678;
    wire _1672;
    wire _1679;
    wire _1680;
    wire [2:0] _1683;
    wire _1669;
    wire _1670;
    wire _1668;
    wire _1671;
    wire [2:0] _1686;
    wire _1665;
    wire _1664;
    wire _1666;
    wire _1667;
    wire [2:0] _1690;
    wire _1661;
    wire _1662;
    wire [2:0] _1691;
    wire _1659;
    wire [2:0] _1692;
    wire _1727;
    wire [2:0] _1728;
    wire _1799;
    wire [2:0] _1800;
    wire _1650;
    wire [2:0] _1651;
    wire [2:0] _1647;
    wire [2:0] _1644;
    wire _4474;
    wire [2:0] _4476;
    wire _4473;
    wire [2:0] _4477;
    wire [2:0] _168;
    reg [2:0] f_tage4;
    wire _1639;
    wire _1640;
    wire _1634;
    wire _1641;
    wire _1642;
    wire [2:0] _1645;
    wire _1631;
    wire _1632;
    wire _1630;
    wire _1633;
    wire [2:0] _1648;
    wire _1627;
    wire _1626;
    wire _1628;
    wire _1629;
    wire [2:0] _1652;
    wire _1623;
    wire _1624;
    wire [2:0] _1653;
    wire _1621;
    wire [2:0] _1654;
    wire _1616;
    wire [2:0] _1617;
    wire [2:0] _1613;
    wire [2:0] _1610;
    wire _4479;
    wire [2:0] _4481;
    wire _4478;
    wire [2:0] _4482;
    wire [2:0] _169;
    reg [2:0] f_tage5;
    wire _1605;
    wire _1606;
    wire _1600;
    wire _1607;
    wire _1608;
    wire [2:0] _1611;
    wire _1597;
    wire _1598;
    wire _1596;
    wire _1599;
    wire [2:0] _1614;
    wire _1593;
    wire _1592;
    wire _1594;
    wire _1595;
    wire [2:0] _1618;
    wire _1589;
    wire _1590;
    wire [2:0] _1619;
    wire _1587;
    wire [2:0] _1620;
    wire _1655;
    wire [2:0] _1656;
    wire _1580;
    wire [2:0] _1581;
    wire [2:0] _1577;
    wire [2:0] _1574;
    wire _4484;
    wire [2:0] _4486;
    wire _4483;
    wire [2:0] _4487;
    wire [2:0] _170;
    reg [2:0] f_tage6;
    wire _1569;
    wire _1570;
    wire _1564;
    wire _1571;
    wire _1572;
    wire [2:0] _1575;
    wire _1561;
    wire _1562;
    wire _1560;
    wire _1563;
    wire [2:0] _1578;
    wire _1557;
    wire _1556;
    wire _1558;
    wire _1559;
    wire [2:0] _1582;
    wire _1553;
    wire _1554;
    wire [2:0] _1583;
    wire _1551;
    wire [2:0] _1584;
    wire _1546;
    wire [2:0] _1547;
    wire [2:0] _1543;
    wire [2:0] _1540;
    wire _4489;
    wire [2:0] _4491;
    wire _4488;
    wire [2:0] _4492;
    wire [2:0] _171;
    reg [2:0] f_tage7;
    wire _1523;
    wire _1524;
    wire _1518;
    wire _1525;
    wire _1538;
    wire [2:0] _1541;
    wire _1515;
    wire _1516;
    wire _1514;
    wire _1517;
    wire [2:0] _1544;
    wire _1511;
    wire _1510;
    wire _1512;
    wire _1513;
    wire [2:0] _1548;
    wire _1489;
    wire _1490;
    wire [2:0] _1549;
    wire [7:0] _1485;
    wire [7:0] _1483;
    wire [63:0] _4499;
    wire [63:0] _4498;
    wire [63:0] _4500;
    wire [63:0] _4497;
    wire [127:0] _4501;
    wire _4495;
    wire [127:0] _4496;
    wire [127:0] _4502;
    wire _4493;
    wire [127:0] _4503;
    wire [127:0] _172;
    reg [127:0] _1420;
    wire [7:0] _1482;
    wire _1480;
    wire _1481;
    wire [7:0] _1484;
    wire [7:0] _1486;
    wire _1487;
    wire [2:0] _1550;
    wire _1585;
    wire [2:0] _1586;
    wire _1657;
    wire [2:0] _1658;
    wire _1801;
    wire [2:0] _1802;
    reg [2:0] f_adjage0;
    reg [2:0] _4419;
    wire [2:0] _4421;
    wire [15:0] _6746;
    wire _6742;
    wire [15:0] _6743;
    wire [15:0] _6739;
    wire _6735;
    wire _6736;
    wire [8:0] _1535;
    wire _1536;
    wire [5:0] _1533;
    wire [5:0] _1532;
    wire _1534;
    wire [8:0] _1527;
    wire [8:0] _4504;
    wire [8:0] _4505;
    wire [8:0] _4507;
    wire [8:0] _173;
    reg [8:0] _1528;
    wire [2:0] _1529;
    wire _1531;
    reg f_tick;
    wire _6737;
    wire [15:0] _6740;
    wire [2:0] _4509;
    wire [2:0] _4510;
    wire [2:0] _4512;
    wire [2:0] _174;
    reg [2:0] f_ent_rst;
    wire _6732;
    wire [1:0] _1504;
    wire _1506;
    wire _1507;
    wire _1502;
    wire _1508;
    wire [1:0] _1497;
    wire _1499;
    wire _1500;
    wire _1494;
    wire _176;
    wire _1492;
    wire _1495;
    wire _1501;
    wire f_pre_fix;
    wire _6733;
    wire [15:0] _6744;
    wire [2:0] _4566;
    wire [2:0] _4567;
    wire [2:0] _4569;
    wire [2:0] _4570;
    wire [2:0] _177;
    reg [2:0] f_pf_got;
    wire [1:0] _6725;
    wire _6727;
    wire _6714;
    wire _5802;
    wire _5803;
    wire _5797;
    wire _5791;
    wire _5792;
    wire _5768;
    wire _5769;
    wire _6710;
    wire _6708;
    wire _4688;
    wire _4683;
    wire _6690;
    wire _6691;
    wire _6692;
    wire [1:0] _6695;
    wire _6683;
    wire _6684;
    wire _6685;
    wire _6686;
    wire [1:0] _6688;
    wire [2:0] _6669;
    wire [2:0] _6666;
    wire _6662;
    wire _6660;
    wire _6661;
    wire _6663;
    wire [2:0] _6667;
    wire _6658;
    wire [2:0] _6670;
    wire _6671;
    wire [2:0] _6652;
    wire _6648;
    wire _6646;
    wire _6647;
    wire _6649;
    wire [2:0] _6653;
    wire _6644;
    wire [2:0] _6655;
    wire _6656;
    wire _6672;
    wire _6673;
    wire _6674;
    wire [5:0] _6639;
    wire _6640;
    wire _6638;
    wire _6641;
    wire [15:0] _6633;
    wire _6634;
    wire _6631;
    wire _6635;
    wire _6629;
    wire _6630;
    wire _6636;
    wire _6642;
    wire _6675;
    wire [1:0] _6677;
    wire [1:0] _6679;
    wire [1:0] _6625;
    wire _6619;
    wire [1:0] _6621;
    wire [1:0] _6623;
    wire [1:0] _6626;
    wire [1:0] _6628;
    wire _772;
    wire _769;
    wire [13:0] _760;
    wire [15:0] _761;
    wire [14:0] _757;
    wire [15:0] _758;
    wire [15:0] _762;
    wire [14:0] _754;
    wire [15:0] _755;
    wire _752;
    wire [15:0] _763;
    reg [15:0] _766;
    wire _767;
    wire _751;
    wire _768;
    wire _743;
    wire [17:0] _720;
    wire [18:0] _716;
    wire [18:0] _714;
    reg [18:0] _717;
    wire _718;
    wire _719;
    wire [18:0] _721;
    wire [17:0] _712;
    wire _710;
    wire _711;
    wire [18:0] _713;
    wire _722;
    wire [17:0] _707;
    wire _702;
    wire _701;
    wire _703;
    wire [16:0] _697;
    wire _690;
    wire [1:0] _691;
    wire [3:0] _692;
    wire [7:0] _693;
    wire [15:0] _694;
    wire [16:0] _695;
    wire [16:0] _688;
    wire [16:0] _696;
    wire _681;
    wire _6615;
    wire _6612;
    wire _6613;
    wire _6614;
    wire _746;
    wire _747;
    wire [15:0] _687;
    wire [15:0] _6598;
    wire [15:0] _6599;
    wire [15:0] _6600;
    wire [15:0] _6602;
    wire [15:0] _6604;
    wire _4602;
    wire [16:0] _4594;
    reg [16:0] _4597;
    wire [16:0] _4589;
    wire [16:0] _4588;
    wire [16:0] _4590;
    reg [16:0] _4593;
    wire [7:0] _179;
    wire [8:0] _4606;
    wire [7:0] _4608;
    wire [7:0] _4609;
    wire [7:0] _4610;
    wire [7:0] _4612;
    wire [7:0] _180;
    reg [7:0] _4579;
    wire [8:0] _4605;
    wire [8:0] _4607;
    wire _4613;
    wire _4614;
    wire _4615;
    wire _4617;
    wire _181;
    reg g_extra;
    wire [16:0] _4598;
    wire [16:0] _4584;
    wire _4599;
    wire _4582;
    wire _4581;
    wire _4583;
    wire _4600;
    wire _4603;
    wire _4580;
    wire _4604;
    wire [15:0] _6606;
    wire _4575;
    wire _6595;
    wire _6588;
    wire _2997;
    wire _2967;
    wire [2:0] _183;
    wire [2:0] _6577;
    wire [2:0] _6578;
    wire [2:0] _6573;
    wire _6569;
    wire _6567;
    wire _6568;
    wire _6570;
    wire [2:0] _6574;
    wire _6565;
    wire [2:0] _6579;
    wire [2:0] _6580;
    wire [2:0] _6559;
    wire [2:0] _6560;
    wire [2:0] _6555;
    wire _6551;
    wire _6549;
    wire _6550;
    wire _6552;
    wire [2:0] _6556;
    wire _6547;
    wire [2:0] _6561;
    wire [7:0] _4636;
    wire [7:0] _4637;
    wire [7:0] _184;
    reg [7:0] g_lim;
    wire [15:0] _1144;
    wire [15:0] _186;
    wire [3:0] _4628;
    wire [3:0] _188;
    wire _4629;
    wire [3:0] _4630;
    wire [7:0] _4632;
    wire [7:0] _4623;
    wire [7:0] _4633;
    wire [15:0] _4634;
    wire _4635;
    wire _4658;
    wire [5:0] _4644;
    wire _4645;
    wire [9:0] _4640;
    wire _4642;
    wire _4638;
    wire _190;
    wire _4639;
    wire _4643;
    wire _4646;
    wire _4648;
    wire _4649;
    wire _4650;
    wire _4651;
    wire _4652;
    wire _4654;
    wire _4656;
    wire _191;
    reg g_len_cap;
    wire _4659;
    wire _4661;
    wire _192;
    reg g_len_known;
    wire [15:0] _1145;
    wire [15:0] _6539;
    wire [15:0] _6540;
    wire [15:0] _6541;
    wire _6514;
    wire _5490;
    wire _5489;
    wire _5488;
    wire _5487;
    wire _5486;
    wire _5485;
    wire _5484;
    wire _5480;
    wire _5479;
    wire _5478;
    wire _5477;
    wire _5476;
    wire _5475;
    wire _5474;
    wire _4695;
    wire _4697;
    wire _4699;
    wire _193;
    reg _4687;
    wire [7:0] _4703;
    wire [7:0] _194;
    reg [7:0] _4702;
    wire [7:0] _195;
    wire _5467;
    wire _5468;
    wire [7:0] _5469;
    wire _196;
    wire _2972;
    wire [5:0] _6415;
    wire [5:0] _6413;
    wire [5:0] _6416;
    wire _1217;
    wire _4728;
    wire _4725;
    wire _198;
    wire _4726;
    wire _6409;
    wire _1327;
    wire _1328;
    wire _1321;
    wire [2:0] _1315;
    wire _1310;
    wire g_tx_bit;
    wire _1311;
    wire _1312;
    wire _1313;
    wire [2:0] _1316;
    wire _1318;
    wire _1319;
    wire _1284;
    wire _1320;
    wire _1322;
    reg _1325;
    wire _1277;
    wire [5:0] _1268;
    wire _1269;
    wire _1270;
    wire [9:0] _1264;
    wire _1266;
    wire _1267;
    wire _1271;
    wire _6397;
    wire _6398;
    wire _6399;
    wire [1:0] _6402;
    wire _6390;
    wire _6391;
    wire _6392;
    wire _6393;
    wire [1:0] _6395;
    wire [2:0] _6376;
    wire [2:0] _6373;
    wire _6369;
    wire _6367;
    wire _6368;
    wire _6370;
    wire [2:0] _6374;
    wire _6365;
    wire [2:0] _6377;
    wire _6378;
    wire [2:0] _6359;
    wire _6355;
    wire _6353;
    wire _6354;
    wire _6356;
    wire [2:0] _6360;
    wire _6351;
    wire [2:0] _6362;
    wire _6363;
    wire _6379;
    wire _6380;
    wire _6381;
    wire _6347;
    wire _6345;
    wire _6348;
    wire [15:0] _6340;
    wire _6341;
    wire _6338;
    wire _6342;
    wire _6336;
    wire _6337;
    wire _6343;
    wire _6349;
    wire _6382;
    wire [1:0] _6384;
    wire [1:0] _6386;
    wire [1:0] _6332;
    wire _6326;
    wire [1:0] _6328;
    wire [1:0] _6330;
    wire [1:0] _6333;
    wire _4950;
    wire _4951;
    wire _199;
    reg _4706;
    wire _4963;
    wire _4961;
    wire _4962;
    reg _4964;
    wire _4965;
    wire _4966;
    wire _4958;
    wire _4955;
    wire _4952;
    wire _4953;
    wire _4956;
    wire _4957;
    wire _4959;
    wire _4967;
    wire _4969;
    wire _4971;
    wire _4973;
    wire _4975;
    wire _200;
    reg f_lane1_out;
    wire _1059;
    wire _1060;
    wire _1023;
    wire _1020;
    wire [13:0] _1011;
    wire [15:0] _1012;
    wire [14:0] _1008;
    wire [15:0] _1009;
    wire [15:0] _1013;
    wire [14:0] _1005;
    wire [15:0] _1006;
    wire _1003;
    wire [15:0] _1014;
    reg [15:0] _1017;
    wire _1018;
    wire _1002;
    wire _1019;
    wire _994;
    wire [17:0] _971;
    wire [18:0] _965;
    reg [18:0] _968;
    wire _969;
    wire _970;
    wire [18:0] _972;
    wire [17:0] _963;
    wire _961;
    wire _962;
    wire [18:0] _964;
    wire _973;
    wire [17:0] _958;
    wire _953;
    wire _952;
    wire _954;
    wire [16:0] _948;
    wire _941;
    wire [1:0] _942;
    wire [3:0] _943;
    wire [7:0] _944;
    wire [15:0] _945;
    wire [16:0] _946;
    wire [16:0] _939;
    wire [16:0] _947;
    wire _932;
    wire _6322;
    wire _6319;
    wire _6320;
    wire _6321;
    wire _997;
    wire _998;
    wire [15:0] _938;
    wire [15:0] _6305;
    wire [15:0] _6306;
    wire [15:0] _6307;
    wire [15:0] _6309;
    wire [15:0] _6311;
    wire _5007;
    wire [16:0] _4999;
    reg [16:0] _5002;
    wire [16:0] _4993;
    wire [16:0] _4995;
    reg [16:0] _4998;
    wire [7:0] _202;
    wire [8:0] _5011;
    wire [7:0] _5013;
    wire [7:0] _5014;
    wire [7:0] _5015;
    wire [7:0] _5017;
    wire [7:0] _203;
    reg [7:0] _4984;
    wire [8:0] _5010;
    wire [8:0] _5012;
    wire _5018;
    wire _5019;
    wire _5020;
    wire _5022;
    wire _204;
    reg g_extra_0;
    wire [16:0] _5003;
    wire [16:0] _4989;
    wire _5004;
    wire _4987;
    wire _4986;
    wire _4988;
    wire _5005;
    wire _5008;
    wire _4985;
    wire _5009;
    wire [15:0] _6313;
    wire _4980;
    wire _6302;
    wire _6295;
    wire _3004;
    wire _2978;
    wire [2:0] _206;
    wire [2:0] _6284;
    wire [2:0] _6285;
    wire [2:0] _6280;
    wire _6276;
    wire _6274;
    wire _6275;
    wire _6277;
    wire [2:0] _6281;
    wire _6272;
    wire [2:0] _6286;
    wire [2:0] _6287;
    wire [2:0] _6266;
    wire [2:0] _6267;
    wire [2:0] _6262;
    wire _6258;
    wire _6256;
    wire _6257;
    wire _6259;
    wire [2:0] _6263;
    wire _6254;
    wire [2:0] _6268;
    wire [7:0] _5041;
    wire [7:0] _5042;
    wire [7:0] _207;
    reg [7:0] g_lim_0;
    wire [15:0] _1260;
    wire [15:0] _209;
    wire [3:0] _5033;
    wire [3:0] _211;
    wire _5034;
    wire [3:0] _5035;
    wire [7:0] _5037;
    wire [5:0] _213;
    wire [7:0] _5028;
    wire [7:0] _5038;
    wire [15:0] _5039;
    wire _5040;
    wire _5063;
    wire [5:0] _5049;
    wire _5050;
    wire [9:0] _5045;
    wire _5047;
    wire _5043;
    wire _215;
    wire _5044;
    wire _5048;
    wire _5051;
    wire _5053;
    wire _5054;
    wire _5055;
    wire _5056;
    wire _5057;
    wire _5059;
    wire _5061;
    wire _216;
    reg g_len_cap_0;
    wire _5064;
    wire _5066;
    wire _217;
    reg g_len_known_0;
    wire [15:0] _1261;
    wire [15:0] _6246;
    wire [15:0] _6247;
    wire [15:0] _6248;
    wire _6221;
    wire _4946;
    wire _4945;
    wire _4944;
    wire _4943;
    wire _4942;
    wire _4941;
    wire _4940;
    wire _4936;
    wire _4935;
    wire _4934;
    wire _4933;
    wire _4932;
    wire _4931;
    wire _4930;
    wire [7:0] _603;
    wire [7:0] _602;
    wire [7:0] _601;
    wire [7:0] _600;
    wire [7:0] _599;
    wire [7:0] _598;
    wire [7:0] _597;
    wire [7:0] _596;
    wire [7:0] _595;
    wire [7:0] _594;
    wire [7:0] _593;
    wire [7:0] _592;
    wire [7:0] _591;
    wire [7:0] _590;
    wire [7:0] _589;
    wire _5930;
    wire _5938;
    wire _5929;
    wire _5939;
    wire _5940;
    wire _5924;
    wire [127:0] _219;
    wire [7:0] _5920;
    wire [3:0] _5917;
    wire _5919;
    wire [7:0] _5921;
    wire [7:0] _5915;
    wire [3:0] _5912;
    wire _5914;
    wire [7:0] _5916;
    wire [7:0] _5910;
    wire [3:0] _5908;
    wire [3:0] _5907;
    wire _5909;
    wire [7:0] _5911;
    wire [7:0] _5905;
    wire [3:0] _5903;
    wire [3:0] _5902;
    wire _5904;
    wire [7:0] _5906;
    wire [7:0] _5900;
    wire [3:0] _5898;
    wire [3:0] _5897;
    wire _5899;
    wire [7:0] _5901;
    wire [7:0] _5895;
    wire [3:0] _5893;
    wire [3:0] _5892;
    wire _5894;
    wire [7:0] _5896;
    wire [7:0] _5890;
    wire [3:0] _5888;
    wire [3:0] _5887;
    wire _5889;
    wire [7:0] _5891;
    wire [7:0] _5885;
    wire [3:0] _5883;
    wire [3:0] _5882;
    wire _5884;
    wire [7:0] _5886;
    wire [7:0] _5880;
    wire [3:0] _5877;
    wire _5879;
    wire [7:0] _5881;
    wire [7:0] _5875;
    wire [3:0] _5873;
    wire [3:0] _5872;
    wire _5874;
    wire [7:0] _5876;
    wire [7:0] _5870;
    wire [3:0] _5868;
    wire [3:0] _5867;
    wire _5869;
    wire [7:0] _5871;
    wire [7:0] _5865;
    wire [3:0] _5863;
    wire [3:0] _5862;
    wire _5864;
    wire [7:0] _5866;
    wire [7:0] _5860;
    wire [3:0] _5858;
    wire [3:0] _5857;
    wire _5859;
    wire [7:0] _5861;
    wire [7:0] _5855;
    wire [3:0] _5853;
    wire [3:0] _5852;
    wire _5854;
    wire [7:0] _5856;
    wire [7:0] _5850;
    wire [3:0] _5848;
    wire [3:0] _5847;
    wire _5849;
    wire [7:0] _5851;
    wire [7:0] _221;
    wire [7:0] _5074;
    wire [7:0] _222;
    reg [7:0] _5073;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _5078;
    wire [7:0] _224;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _5085;
    wire [7:0] _226;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5845;
    wire [7:0] _5844;
    wire [3:0] _5842;
    wire [3:0] _5841;
    wire _5843;
    wire [7:0] _5846;
    wire [127:0] _5922;
    wire [127:0] _5923;
    reg [127:0] _5925[0:255];
    wire [1:0] _5835;
    wire [1:0] _5834;
    wire [1:0] _5836;
    wire [2:0] f_beat;
    wire [1:0] _5838;
    wire [7:0] _5839;
    wire [12:0] _5088;
    wire [12:0] _5089;
    wire [12:0] _5087;
    wire [12:0] _5090;
    wire [12:0] _227;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5832;
    wire [7:0] _229;
    wire [1:0] _5828;
    wire [5:0] _4557;
    wire [5:0] _4556;
    wire [5:0] _4558;
    wire _4554;
    wire _4553;
    wire _4555;
    wire [5:0] _4559;
    wire [5:0] _4550;
    wire [5:0] _4549;
    wire [5:0] _4551;
    wire _4547;
    wire _4546;
    wire _4548;
    wire [5:0] _4552;
    wire _2447;
    wire _2446;
    wire _2448;
    wire _2449;
    wire _2450;
    wire [3:0] _2444;
    reg _2451;
    wire _2452;
    wire [5:0] _4532;
    wire _4533;
    wire _4534;
    wire f_valid3;
    wire _4535;
    wire _4544;
    wire _2279;
    wire _2278;
    wire _2280;
    wire _2281;
    wire _2282;
    wire [3:0] _2276;
    reg _2283;
    wire _2284;
    wire [5:0] _4527;
    wire _4528;
    wire _4529;
    wire f_valid2;
    wire _4530;
    wire _4542;
    wire _2112;
    wire _2111;
    wire _2113;
    wire _2114;
    wire _2115;
    wire [3:0] _2109;
    reg _2116;
    wire _2117;
    wire [5:0] _4522;
    wire _4523;
    wire _4524;
    wire _4525;
    wire _4540;
    wire _5094;
    wire _5092;
    wire _5095;
    wire _5097;
    wire _5099;
    wire _230;
    reg _1119;
    wire [7:0] _5389;
    wire _5390;
    wire [7:0] _5355;
    wire [7:0] _5356;
    wire [15:0] _5357;
    wire [15:0] _5351;
    wire [14:0] _5349;
    wire [15:0] _5350;
    wire [15:0] _5352;
    wire [14:0] _5346;
    wire [15:0] _5347;
    wire [14:0] _5339;
    wire [15:0] _5340;
    wire [15:0] _5342;
    wire [14:0] _5336;
    wire [15:0] _5337;
    wire [14:0] _5329;
    wire [15:0] _5330;
    wire [15:0] _5332;
    wire [14:0] _5326;
    wire [15:0] _5327;
    wire [14:0] _5319;
    wire [15:0] _5320;
    wire [15:0] _5322;
    wire [14:0] _5316;
    wire [15:0] _5317;
    wire [14:0] _5309;
    wire [15:0] _5310;
    wire [15:0] _5312;
    wire [14:0] _5306;
    wire [15:0] _5307;
    wire [14:0] _5299;
    wire [15:0] _5300;
    wire [15:0] _5302;
    wire [14:0] _5296;
    wire [15:0] _5297;
    wire [14:0] _5289;
    wire [15:0] _5290;
    wire [15:0] _5292;
    wire [14:0] _5286;
    wire [15:0] _5287;
    wire [14:0] _5279;
    wire [15:0] _5280;
    wire [15:0] _5282;
    wire [14:0] _5276;
    wire [15:0] _5277;
    wire [15:0] _5272;
    wire [15:0] _5273;
    wire _5274;
    wire [15:0] _5283;
    wire _5284;
    wire [15:0] _5293;
    wire _5294;
    wire [15:0] _5303;
    wire _5304;
    wire [15:0] _5313;
    wire _5314;
    wire [15:0] _5323;
    wire _5324;
    wire [15:0] _5333;
    wire _5334;
    wire [15:0] _5343;
    wire _5344;
    wire [15:0] _5353;
    wire [7:0] _5267;
    wire [6:0] _5264;
    wire [7:0] _5266;
    wire [7:0] _5268;
    wire [6:0] _5261;
    wire [7:0] _5263;
    wire [6:0] _5254;
    wire [7:0] _5256;
    wire [7:0] _5258;
    wire [6:0] _5251;
    wire [7:0] _5253;
    wire [6:0] _5244;
    wire [7:0] _5246;
    wire [7:0] _5248;
    wire [6:0] _5241;
    wire [7:0] _5243;
    wire [6:0] _5234;
    wire [7:0] _5236;
    wire [7:0] _5238;
    wire [6:0] _5231;
    wire [7:0] _5233;
    wire [6:0] _5224;
    wire [7:0] _5226;
    wire [7:0] _5228;
    wire [6:0] _5221;
    wire [7:0] _5223;
    wire [6:0] _5214;
    wire [7:0] _5216;
    wire [7:0] _5218;
    wire [6:0] _5211;
    wire [7:0] _5213;
    wire [6:0] _5204;
    wire [7:0] _5206;
    wire [7:0] _5208;
    wire [6:0] _5201;
    wire [7:0] _5203;
    wire [6:0] _5194;
    wire [7:0] _5196;
    wire [7:0] _5198;
    wire [6:0] _5191;
    wire [7:0] _5193;
    reg [7:0] _5187;
    wire _5121;
    wire [7:0] _5188;
    wire [7:0] _5120;
    wire [7:0] _5189;
    wire _5190;
    wire [7:0] _5199;
    wire _5200;
    wire [7:0] _5209;
    wire _5210;
    wire [7:0] _5219;
    wire _5220;
    wire [7:0] _5229;
    wire _5230;
    wire [7:0] _5239;
    wire _5240;
    wire [7:0] _5249;
    wire _5250;
    wire [7:0] _5259;
    wire _5260;
    wire [7:0] _5269;
    wire [15:0] _5270;
    wire _5114;
    wire [15:0] _5117;
    wire _5361;
    wire [15:0] _5363;
    wire [15:0] _5359;
    wire [15:0] _5364;
    wire [15:0] _231;
    reg [15:0] _568;
    wire _5380;
    wire _5376;
    wire _5374;
    wire _5375;
    wire _5377;
    wire _5372;
    wire _5378;
    wire _5382;
    wire _5384;
    wire _232;
    reg _5112;
    wire [15:0] _5118;
    reg [15:0] _5358;
    wire _5388;
    wire _5386;
    wire _5391;
    wire _5105;
    reg _5108;
    wire _5104;
    wire _5109;
    wire _5392;
    wire [1:0] _5100;
    wire _5102;
    wire _5103;
    wire _5394;
    wire _233;
    reg _1903;
    wire [15:0] _5397;
    wire [15:0] _5398;
    wire [15:0] _5399;
    wire [15:0] _5401;
    wire [15:0] _234;
    reg [15:0] g_sr;
    wire [14:0] _5395;
    wire [15:0] _5396;
    wire [15:0] _5403;
    wire [15:0] _5404;
    wire _5406;
    wire _5402;
    wire _5407;
    wire _5409;
    wire _5410;
    wire _5411;
    wire _5412;
    wire _5414;
    wire _5416;
    wire _235;
    reg _1116;
    wire [2:0] _237;
    wire [1:0] _1897;
    wire _1899;
    wire _1900;
    wire _1904;
    wire [15:0] _239;
    wire [15:0] _241;
    wire [15:0] _5449;
    wire [15:0] _5450;
    wire [15:0] _5451;
    wire _5453;
    wire _5424;
    wire _5425;
    wire _5427;
    wire _5428;
    wire _5429;
    wire _5430;
    wire _5432;
    wire _242;
    reg g_crc_bad;
    wire _5426;
    wire _5443;
    wire _5442;
    wire _5444;
    wire _5445;
    wire _5446;
    wire _5447;
    wire _5448;
    wire _5436;
    wire _5434;
    wire _5433;
    wire _5435;
    wire _5437;
    wire _243;
    reg g_resid_chk;
    wire _5454;
    wire _5456;
    wire _5458;
    wire _244;
    reg _1113;
    wire _5523;
    wire _5494;
    wire _5495;
    wire _245;
    reg _5461;
    wire _5507;
    wire _5505;
    wire _5506;
    reg _5508;
    wire _5509;
    wire _5510;
    wire _5502;
    wire _5499;
    wire _5496;
    wire _5497;
    wire _5500;
    wire _5501;
    wire _5503;
    wire _5511;
    wire _5513;
    wire _5515;
    wire _5517;
    wire _5519;
    wire _246;
    reg f_lane0_out;
    wire _808;
    wire _809;
    wire _802;
    wire _803;
    wire _799;
    wire _248;
    wire _796;
    wire _797;
    wire _798;
    wire _800;
    wire _804;
    wire _805;
    wire _810;
    wire _5521;
    wire _5524;
    wire _5526;
    wire _5528;
    wire _249;
    reg _1129;
    wire [15:0] _5531;
    wire [15:0] _5532;
    wire [15:0] _5533;
    wire [15:0] _5535;
    wire [15:0] _250;
    reg [15:0] g_sr_0;
    wire [14:0] _5529;
    wire [15:0] _5530;
    wire [15:0] _5537;
    wire [15:0] _5538;
    wire _5540;
    wire _5536;
    wire _5541;
    wire _5543;
    wire _5544;
    wire _5545;
    wire _5546;
    wire _5548;
    wire _5550;
    wire _251;
    reg _1126;
    wire [15:0] _253;
    wire [15:0] _255;
    wire [15:0] _5583;
    wire [15:0] _5584;
    wire [15:0] _5585;
    wire _5587;
    wire _5558;
    wire _5559;
    wire _5561;
    wire _5562;
    wire _5563;
    wire _5564;
    wire _5566;
    wire _256;
    reg g_crc_bad_0;
    wire _5560;
    wire _5577;
    wire _5576;
    wire _5578;
    wire _5579;
    wire _5580;
    wire _5581;
    wire _5582;
    wire _5570;
    wire _5568;
    wire _5567;
    wire _5569;
    wire _5571;
    wire _257;
    reg g_resid_chk_0;
    wire _5588;
    wire _5590;
    wire _5592;
    wire _258;
    reg _1123;
    wire [6:0] _260;
    wire [6:0] _1895;
    wire _1896;
    wire _1891;
    wire _1889;
    wire _1887;
    wire _1885;
    wire _1883;
    wire _1881;
    wire _1879;
    wire _5607;
    wire _5605;
    wire _5608;
    wire _5609;
    wire [7:0] _5656;
    wire [7:0] _5658;
    wire [7:0] _261;
    reg [7:0] _1877;
    wire _1878;
    wire _1880;
    wire _1882;
    wire _1884;
    wire _1886;
    wire _1888;
    wire _1890;
    wire _1892;
    wire _5599;
    wire _5598;
    wire _5600;
    wire _5595;
    wire _5594;
    wire _5596;
    wire _5601;
    wire _5602;
    wire _5603;
    wire _5660;
    wire _262;
    reg _1874;
    wire _1893;
    wire _1870;
    wire _1868;
    wire _1866;
    wire _1864;
    wire _1862;
    wire _1860;
    wire _1858;
    wire _1857;
    wire _1859;
    wire _1861;
    wire _1863;
    wire _1865;
    wire _1867;
    wire _1869;
    wire _1871;
    wire _264;
    wire f_flag6;
    wire [5:0] _5698;
    wire [5:0] _5696;
    wire [5:0] _5699;
    wire [5:0] _5692;
    wire [5:0] _5693;
    wire _5688;
    wire _5682;
    wire _5683;
    wire _5671;
    wire _5670;
    wire _5672;
    wire _5665;
    wire _5666;
    wire _5673;
    wire _5662;
    wire _5661;
    wire _5663;
    wire _5664;
    wire _5675;
    wire _265;
    reg _5669;
    wire _5684;
    wire _5681;
    wire _5685;
    wire _5678;
    wire _5679;
    wire _5367;
    wire _5365;
    wire _5366;
    wire _5368;
    reg _5371;
    wire _5676;
    wire _5677;
    wire _5680;
    wire _5686;
    wire _266;
    wire _5689;
    wire _5687;
    wire _5690;
    wire [5:0] _5701;
    reg [5:0] _5704;
    wire [5:0] f_rx_rc;
    wire _3950;
    wire _3967;
    wire _269;
    wire _3968;
    wire _3953;
    wire _3951;
    wire _5711;
    wire _5707;
    wire _5705;
    wire _5706;
    wire _5708;
    wire _5712;
    wire f_rx_push;
    wire _3952;
    wire _3954;
    wire _5694;
    wire [5:0] _5700;
    wire [5:0] _5713;
    reg [5:0] _5716;
    wire [5:0] f_rx_used;
    wire _1215;
    wire _1854;
    wire [6:0] _5736;
    wire [7:0] _5737;
    wire [3:0] _5732;
    wire [7:0] _5733;
    wire [5:0] _5729;
    wire [7:0] _5730;
    wire [6:0] _5726;
    wire [7:0] _5727;
    wire [1:0] _4215;
    wire _4213;
    wire [1:0] _4216;
    reg [7:0] _5735;
    wire [7:0] _5738;
    wire _5724;
    wire _5723;
    wire _5722;
    wire _5721;
    wire _5720;
    wire _5719;
    wire _5718;
    wire _5717;
    wire [7:0] _5725;
    wire [7:0] _5184;
    reg [7:0] _5739;
    wire [7:0] _5740;
    wire [7:0] _272;
    reg [7:0] f_tx_sr;
    wire _1850;
    wire [7:0] _274;
    wire [7:0] _5753;
    wire [7:0] _276;
    wire _278;
    wire [7:0] _5754;
    wire [7:0] _5751;
    wire [1:0] _5747;
    wire [1:0] _5746;
    wire [1:0] _5748;
    wire [1:0] _5744;
    wire [1:0] _5743;
    wire [1:0] _5742;
    wire [1:0] _5741;
    reg [1:0] _5745;
    wire [1:0] _5749;
    reg [7:0] _5755;
    wire [7:0] _5756;
    wire [7:0] _279;
    reg [7:0] _571;
    wire _1846;
    wire f_tx_head_mark;
    wire _5763;
    wire _5765;
    wire _5760;
    wire _5758;
    wire _5761;
    wire _5762;
    wire _5766;
    wire _280;
    reg f_tx_last;
    wire _1838;
    wire _1837;
    wire _1839;
    wire _1843;
    wire _1844;
    wire [3:0] _1835;
    reg _1905;
    wire _1906;
    wire _4539;
    wire _4541;
    wire _4543;
    wire _4545;
    wire [5:0] _4560;
    wire [5:0] _5767;
    wire [5:0] _281;
    reg [5:0] f_pf_loc;
    wire [7:0] _5829;
    wire [7:0] _5827;
    wire [7:0] _5830;
    wire [7:0] _5831;
    wire [7:0] _5833;
    wire [7:0] _5840;
    wire [127:0] _5926;
    reg [127:0] _5941;
    wire [127:0] _282;
    wire [7:0] _588;
    reg [11:0] _5825;
    wire [11:0] _5822;
    wire [11:0] _5942;
    wire [11:0] _5943;
    wire [11:0] _283;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5823;
    wire [11:0] _5816;
    wire [11:0] _5944;
    wire [11:0] _5945;
    wire [11:0] _284;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5817;
    wire _5069;
    wire [11:0] _286;
    wire [12:0] _3064;
    wire _3067;
    wire _3068;
    wire _5949;
    wire _5950;
    wire _287;
    reg _581;
    wire _5956;
    wire _5957;
    wire _289;
    wire _5951;
    wire _290;
    reg _5948;
    wire _5953;
    wire _5934;
    wire _5935;
    wire _5931;
    wire _5932;
    wire _5933;
    wire _5936;
    wire f_pkt_gh;
    wire _5954;
    wire _5958;
    wire _5960;
    wire _5962;
    wire _5964;
    wire _291;
    reg _5796;
    wire _5965;
    wire _292;
    wire _3069;
    wire _3070;
    wire _5067;
    wire _294;
    wire _5068;
    wire _5070;
    wire [11:0] _5966;
    wire [11:0] _295;
    reg [11:0] _5812;
    wire [11:0] _5818;
    wire [11:0] _5824;
    wire [11:0] _5826;
    wire [3:0] _5967;
    wire [3:0] _296;
    reg [3:0] _587;
    reg [7:0] _604;
    wire _5789;
    wire _5790;
    wire _3161;
    wire _3162;
    wire [12:0] _3156;
    wire [11:0] _298;
    wire [12:0] _3155;
    wire [12:0] f_pkt_addr1;
    wire _3158;
    wire _3159;
    wire [11:0] _300;
    wire [11:0] _5980;
    wire [11:0] _5981;
    wire [11:0] _5978;
    wire _5976;
    wire [11:0] _5979;
    wire _3150;
    wire f_pkt_wr1;
    wire _5969;
    wire _5971;
    wire _5973;
    wire _301;
    reg f_pkt_wv1;
    wire _3126;
    wire _3152;
    wire _3121;
    wire f_pkt_push1;
    wire _3153;
    wire f_pkt_acc1;
    wire [11:0] _5982;
    wire [11:0] _5984;
    wire [11:0] _302;
    reg [11:0] _574;
    wire _3154;
    wire _3160;
    wire _3163;
    wire _5786;
    wire _5781;
    wire _3022;
    wire _5992;
    wire _5994;
    wire _303;
    reg _5775;
    wire _5771;
    wire _5772;
    wire _5776;
    wire _5777;
    wire _5782;
    wire _5787;
    wire f_pkt_tx_req1;
    wire _5808;
    wire _6018;
    wire [6:0] _500;
    wire _5998;
    wire [6:0] _305;
    wire _5996;
    wire _5999;
    wire [6:0] _6001;
    wire [6:0] _6002;
    wire [6:0] _306;
    reg [6:0] _502;
    wire [12:0] _3066;
    wire _3185;
    wire _3186;
    wire [12:0] _3180;
    wire [11:0] _308;
    wire [12:0] _3179;
    wire [12:0] f_pkt_addr0;
    wire _3182;
    wire _3183;
    wire [11:0] _310;
    wire [11:0] _6008;
    wire [11:0] _6005;
    wire _6003;
    wire [11:0] _6006;
    wire [11:0] _6009;
    wire [11:0] _6011;
    wire [11:0] _311;
    reg [11:0] _577;
    wire _3178;
    wire _3184;
    wire _3187;
    wire [1:0] _6014;
    wire [1:0] _6016;
    wire [1:0] _312;
    reg [1:0] _3148;
    wire _3174;
    wire _3144;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _3172;
    wire _3176;
    wire _3167;
    wire f_pkt_push0;
    wire _3177;
    wire f_pkt_acc0;
    wire _6020;
    wire _6022;
    wire _313;
    reg f_pkt_wv0;
    wire _4691;
    wire _4692;
    wire _5805;
    wire _5806;
    wire _5807;
    wire f_pkt_g1;
    wire _6023;
    wire _6025;
    wire _6027;
    wire _314;
    reg _5785;
    wire [7:0] _6031;
    wire [7:0] _315;
    reg [7:0] _6030;
    wire [7:0] _316;
    wire _4920;
    wire _4921;
    reg [8:0] _4922;
    wire _4914;
    wire _4915;
    reg [8:0] _4916;
    wire _4908;
    wire _4909;
    reg [8:0] _4910;
    wire _4902;
    wire _4903;
    reg [8:0] _4904;
    wire _4896;
    wire _4897;
    reg [8:0] _4898;
    wire _4890;
    wire _4891;
    reg [8:0] _4892;
    wire _4884;
    wire _4885;
    reg [8:0] _4886;
    wire _4878;
    wire _4879;
    reg [8:0] _4880;
    wire _4872;
    wire _4873;
    reg [8:0] _4874;
    wire _4866;
    wire _4867;
    reg [8:0] _4868;
    wire _4860;
    wire _4861;
    reg [8:0] _4862;
    wire _4854;
    wire _4855;
    reg [8:0] _4856;
    wire _4848;
    wire _4849;
    reg [8:0] _4850;
    wire _4842;
    wire _4843;
    reg [8:0] _4844;
    wire _4836;
    wire _4837;
    reg [8:0] _4838;
    wire _4830;
    wire _4831;
    reg [8:0] _4832;
    wire _4824;
    wire _4825;
    reg [8:0] _4826;
    wire _4818;
    wire _4819;
    reg [8:0] _4820;
    wire _4812;
    wire _4813;
    reg [8:0] _4814;
    wire _4806;
    wire _4807;
    reg [8:0] _4808;
    wire _4800;
    wire _4801;
    reg [8:0] _4802;
    wire _4794;
    wire _4795;
    reg [8:0] _4796;
    wire _4788;
    wire _4789;
    reg [8:0] _4790;
    wire _4782;
    wire _4783;
    reg [8:0] _4784;
    wire _4776;
    wire _4777;
    reg [8:0] _4778;
    wire _4770;
    wire _4771;
    reg [8:0] _4772;
    wire _4764;
    wire _4765;
    reg [8:0] _4766;
    wire _4758;
    wire _4759;
    reg [8:0] _4760;
    wire _4752;
    wire _4753;
    reg [8:0] _4754;
    wire _4746;
    wire _4747;
    reg [8:0] _4748;
    wire _4740;
    wire _4741;
    reg [8:0] _4742;
    wire [4:0] _6033;
    wire [4:0] _6034;
    wire [4:0] _317;
    reg [4:0] _4732;
    wire _4734;
    wire _4735;
    wire _6041;
    wire [7:0] _6042;
    wire [7:0] _6040;
    wire [7:0] _6043;
    wire [7:0] _318;
    reg [7:0] _6039;
    wire [7:0] _6118;
    wire [7:0] _6051;
    wire [7:0] _6049;
    wire [7:0] _6052;
    wire [7:0] _6053;
    wire [7:0] _319;
    reg [7:0] _6048;
    wire _5174;
    wire [7:0] _5176;
    wire _5172;
    wire [7:0] _5173;
    wire [7:0] _5177;
    wire [1:0] _5167;
    wire [7:0] _5169;
    wire [1:0] _5165;
    wire [7:0] _5166;
    wire [7:0] _5170;
    wire [2:0] _5160;
    wire [7:0] _5162;
    wire [2:0] _5158;
    wire [7:0] _5159;
    wire [7:0] _5163;
    wire [3:0] _5153;
    wire [7:0] _5155;
    wire [3:0] _5151;
    wire [7:0] _5152;
    wire [7:0] _5156;
    wire [4:0] _5146;
    wire [7:0] _5148;
    wire [4:0] _5144;
    wire [7:0] _5145;
    wire [7:0] _5149;
    wire [5:0] _5139;
    wire [7:0] _5141;
    wire [5:0] _5137;
    wire [7:0] _5138;
    wire [7:0] _5142;
    wire [6:0] _5132;
    wire [7:0] _5134;
    wire [6:0] _5130;
    wire [7:0] _5131;
    wire [7:0] _5135;
    wire _6057;
    wire _6059;
    wire _6055;
    wire _6061;
    wire _6062;
    wire _320;
    reg f_rx_msb;
    wire [7:0] _5128;
    wire [2:0] _5123;
    wire [2:0] _5124;
    reg [7:0] _5178;
    wire [3:0] _6080;
    wire [3:0] _6079;
    wire [7:0] _6081;
    wire [1:0] _6077;
    wire [5:0] _6076;
    wire [7:0] _6078;
    wire _6074;
    wire [6:0] _6073;
    wire [7:0] _6075;
    reg [7:0] _6082;
    wire [3:0] _6070;
    wire [3:0] _6069;
    wire [7:0] _6071;
    wire [5:0] _6067;
    wire [1:0] _6066;
    wire [7:0] _6068;
    wire [6:0] _6064;
    reg [7:0] _5654;
    wire [3:0] _5637;
    wire [7:0] _5638;
    wire [5:0] _5633;
    wire [7:0] _5634;
    wire [6:0] _5629;
    wire [7:0] _5630;
    wire _322;
    wire [1:0] _5624;
    wire [3:0] _5625;
    wire [7:0] _5626;
    wire [7:0] _5627;
    wire _5623;
    wire [7:0] _5631;
    wire _5622;
    wire [7:0] _5635;
    wire _5621;
    wire [7:0] _5639;
    wire [7:0] _5655;
    wire _6063;
    wire [7:0] _6065;
    reg [7:0] _6072;
    reg [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _323;
    reg [7:0] f_rx_sr;
    wire [7:0] _5179;
    reg [7:0] f_eng_d;
    wire _6050;
    wire _6113;
    wire _6044;
    wire _6045;
    wire _6111;
    wire [3:0] _6100;
    wire [1:0] _5647;
    wire [4:0] _325;
    wire [2:0] _5644;
    wire [2:0] _5620;
    wire _5645;
    wire [1:0] _5648;
    wire [4:0] _5618;
    wire [4:0] _5617;
    wire [4:0] _5616;
    wire [4:0] _5615;
    wire [4:0] _5614;
    wire [4:0] _5613;
    wire [4:0] _5612;
    wire [39:0] _327;
    wire [4:0] _5611;
    reg [4:0] _5619;
    wire [1:0] _5640;
    wire _5642;
    wire _5643;
    wire [1:0] _5649;
    reg [4:0] _6097;
    wire [4:0] _6092;
    wire [4:0] _6098;
    wire _6099;
    wire [3:0] _6102;
    wire _6088;
    wire [3:0] _6090;
    wire _6086;
    wire [3:0] _6103;
    wire _6085;
    wire [3:0] _6104;
    wire [3:0] _6105;
    wire [3:0] _328;
    reg [3:0] f_rx_n;
    wire _2531;
    wire _2532;
    wire [2:0] _2522;
    wire [2:0] _2521;
    wire [2:0] _2520;
    wire [2:0] _2519;
    reg [2:0] f_w_rx_pin;
    wire _2524;
    wire _2518;
    wire f_partial;
    wire _2526;
    wire _2533;
    wire [1:0] _2511;
    wire [1:0] _2510;
    wire [1:0] _2509;
    wire [1:0] _2508;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2516;
    wire _2517;
    wire _2534;
    reg f_eng_push;
    wire _2543;
    wire _2540;
    wire _2541;
    wire _2539;
    wire _2542;
    wire _2544;
    wire _6114;
    wire _330;
    reg _6108;
    wire _331;
    wire _6109;
    wire _332;
    wire _6116;
    wire _333;
    reg f_eng_wait;
    wire [7:0] _6117;
    wire [7:0] _6119;
    wire [7:0] _6120;
    wire [7:0] _334;
    wire [7:0] _335;
    wire [8:0] _4721;
    wire [7:0] _337;
    wire _339;
    wire [8:0] _4720;
    wire [8:0] _4722;
    reg [8:0] _4736;
    wire [4:0] _6126;
    wire _6123;
    wire _3006;
    wire _3007;
    wire _3008;
    wire _3009;
    wire _2999;
    wire _3000;
    wire _3001;
    wire _3002;
    wire _3010;
    wire _2960;
    wire [1:0] _2954;
    wire [1:0] _2953;
    wire [1:0] _2955;
    wire [1:0] _2951;
    wire [1:0] _2950;
    wire [1:0] _2949;
    wire [1:0] _2948;
    reg [1:0] _2952;
    wire [1:0] f_a_tx_op;
    wire _2958;
    wire _2961;
    wire _6121;
    wire _6122;
    wire _340;
    wire _6124;
    wire [4:0] _6127;
    wire [4:0] _341;
    reg [4:0] _4719;
    reg [8:0] _4923;
    wire [7:0] _4924;
    wire _4715;
    wire _4716;
    wire [7:0] _4925;
    wire _342;
    wire _2983;
    wire _2981;
    wire _2982;
    wire _2984;
    wire [7:0] _4927;
    wire [6:0] _6134;
    wire [7:0] _6135;
    wire [6:0] _6132;
    wire [7:0] _6133;
    wire [7:0] _6136;
    wire [7:0] _6137;
    wire [7:0] _6138;
    wire [7:0] _6139;
    wire [7:0] _6140;
    wire [7:0] _6128;
    wire [7:0] _6129;
    wire [7:0] _6130;
    wire [7:0] _6131;
    wire [7:0] _6141;
    wire [7:0] _343;
    reg [7:0] g_byte;
    wire [7:0] _4928;
    wire _4929;
    wire [7:0] _4937;
    wire _345;
    wire [7:0] _4938;
    wire _4939;
    wire [2:0] _6149;
    wire [2:0] _6150;
    wire [2:0] _6151;
    wire [2:0] _6152;
    wire [2:0] _6153;
    wire [2:0] _6143;
    wire [2:0] _6144;
    wire [2:0] _6145;
    wire [2:0] _6146;
    wire [2:0] _6147;
    wire [2:0] _6154;
    wire [2:0] _6156;
    wire [2:0] _346;
    reg [2:0] g_bitpos;
    reg _4947;
    wire _348;
    wire [31:0] _350;
    wire [30:0] _6209;
    wire [31:0] _6211;
    wire _6202;
    wire _6203;
    wire [31:0] _6205;
    wire [30:0] _6199;
    wire [31:0] _6201;
    wire [31:0] _6206;
    wire [5:0] _352;
    wire [5:0] _6195;
    wire _6196;
    wire _6197;
    wire [9:0] _6190;
    wire _6192;
    wire _6193;
    wire _354;
    wire _6189;
    wire _6194;
    wire _6198;
    wire [31:0] _6207;
    wire [31:0] _6208;
    wire [5:0] _356;
    wire [5:0] _6166;
    wire [5:0] _6167;
    wire [5:0] _6168;
    wire [5:0] _6169;
    wire [5:0] _6160;
    wire [5:0] _6161;
    wire [5:0] _6162;
    wire [5:0] _6163;
    wire [5:0] _6164;
    wire [5:0] _6170;
    wire [5:0] _6171;
    wire [5:0] _6173;
    wire [5:0] _357;
    reg [5:0] g_left;
    wire _1306;
    wire _1307;
    wire _5421;
    wire _5420;
    wire _5422;
    wire _5423;
    wire [31:0] _6212;
    wire _1248;
    wire [31:0] _6213;
    wire [31:0] _6214;
    wire [31:0] _359;
    wire _6180;
    wire _6181;
    wire [31:0] _6183;
    wire [30:0] _6177;
    wire [31:0] _6179;
    wire [31:0] _6184;
    wire [30:0] _6174;
    wire [31:0] _6176;
    wire [31:0] _6185;
    wire [31:0] _6186;
    wire [31:0] _6187;
    wire [31:0] _6188;
    wire [31:0] _6215;
    wire [31:0] _6216;
    wire [31:0] _6218;
    wire [31:0] _360;
    reg [31:0] g_crc;
    wire _4710;
    wire _4711;
    wire _4948;
    wire _4949;
    wire _6219;
    wire _6220;
    wire _6222;
    wire _6224;
    wire _361;
    reg g_last;
    wire _1099;
    wire _1096;
    wire _1100;
    wire _6226;
    wire _6227;
    wire _6228;
    wire _6230;
    wire _362;
    reg g_prev;
    wire _1093;
    wire _6231;
    wire _6232;
    wire _363;
    reg _1089;
    wire _1085;
    wire _6234;
    wire _6236;
    wire _6238;
    wire _364;
    reg _1083;
    wire _1079;
    wire _1080;
    wire _1084;
    wire _1086;
    wire _1090;
    wire _1078;
    wire _1094;
    wire _1101;
    wire _1102;
    wire _1103;
    wire [15:0] _6249;
    wire [15:0] _6240;
    wire [15:0] _6241;
    wire [15:0] _6242;
    wire [15:0] _6243;
    wire [15:0] _6244;
    wire [15:0] _6250;
    wire [15:0] _6252;
    wire [15:0] _365;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1301;
    wire _1308;
    wire [2:0] _6269;
    wire [2:0] _6270;
    wire [2:0] _6288;
    wire [2:0] _6290;
    wire [2:0] _366;
    reg [2:0] g_run;
    wire _1075;
    wire [1:0] _368;
    wire _1070;
    wire _1071;
    wire _1076;
    wire _2975;
    wire _2976;
    wire _2979;
    wire _1042;
    wire _1043;
    reg _1039;
    wire _1040;
    wire _1032;
    wire _1031;
    wire _1030;
    wire _1029;
    wire _1028;
    wire _1027;
    wire _1026;
    wire _1025;
    wire [2:0] _370;
    reg _1033;
    reg _1036;
    wire _1041;
    wire _372;
    wire _1044;
    wire _1296;
    wire _1000;
    wire _1001;
    wire _1293;
    wire _1292;
    wire _1294;
    wire _1297;
    wire _1298;
    wire _1299;
    wire _1290;
    wire _1289;
    wire _1291;
    wire _1300;
    wire _3003;
    wire _3005;
    wire _6291;
    wire _6292;
    wire _6293;
    wire _6297;
    wire _5975;
    wire _6299;
    wire _5988;
    wire _5986;
    wire _5989;
    wire _5990;
    wire _6301;
    wire _373;
    reg _5780;
    wire _6303;
    wire _374;
    wire _1285;
    wire _376;
    wire _1286;
    wire _1287;
    wire _1288;
    wire _4977;
    wire _4976;
    wire _4978;
    wire _4979;
    wire _4981;
    wire [15:0] _6314;
    wire [15:0] _6316;
    wire [15:0] _377;
    reg [15:0] g_ph;
    wire _996;
    wire _926;
    wire _925;
    wire _924;
    wire _923;
    wire _922;
    wire _921;
    wire _920;
    wire _919;
    reg _927;
    reg _930;
    wire _931;
    wire _950;
    wire _951;
    wire _999;
    wire [17:0] _990;
    wire _988;
    wire _989;
    wire [18:0] _991;
    wire [17:0] _986;
    wire [14:0] _977;
    wire [15:0] _978;
    reg [15:0] _981;
    wire [18:0] _983;
    wire _984;
    wire _985;
    wire [18:0] _987;
    wire _992;
    wire _6317;
    wire _6318;
    wire _6323;
    wire _6325;
    wire _378;
    reg g_hoff;
    wire _933;
    wire [16:0] _949;
    wire [18:0] _955;
    wire _956;
    wire _957;
    wire [18:0] _959;
    wire [17:0] _914;
    wire [18:0] _907;
    wire [15:0] _380;
    wire [14:0] _903;
    wire [18:0] _905;
    wire [18:0] _908;
    reg [18:0] _911;
    wire _912;
    wire _913;
    wire [18:0] _915;
    wire _960;
    wire _974;
    wire _899;
    wire _900;
    wire _897;
    wire _901;
    wire _975;
    wire _993;
    wire _995;
    wire _1021;
    wire _893;
    wire _894;
    wire _891;
    wire _895;
    wire _888;
    reg _885;
    wire _878;
    wire _877;
    wire _876;
    wire _875;
    wire _874;
    wire _873;
    wire _872;
    wire _871;
    wire [2:0] _382;
    reg _879;
    reg _882;
    wire _886;
    wire _887;
    wire _889;
    wire _896;
    wire _1024;
    wire _1045;
    wire [1:0] _384;
    wire _1053;
    wire _1054;
    wire _386;
    wire _1050;
    wire _388;
    wire _390;
    wire _1047;
    wire _1048;
    wire _1049;
    wire _1051;
    wire _1055;
    wire _1056;
    wire _1061;
    wire [1:0] _6335;
    wire [1:0] _6387;
    wire _1283;
    wire [1:0] _6389;
    wire _6158;
    wire [1:0] _6396;
    wire _864;
    wire [1:0] _6403;
    wire _861;
    wire _862;
    wire [1:0] _6405;
    wire [1:0] _391;
    reg [1:0] g_mode;
    wire _869;
    wire _870;
    wire _1046;
    wire _1249;
    wire _1263;
    wire _1272;
    wire g_rx_push;
    reg g_push_r;
    wire _1326;
    wire _1329;
    wire _6035;
    wire _6036;
    wire _6407;
    wire _6410;
    wire _392;
    reg _1247;
    wire _1332;
    wire _1331;
    wire _1333;
    wire _1211;
    wire _1212;
    wire _1205;
    wire [2:0] _1199;
    wire _1194;
    wire g_tx_bit_0;
    wire _1195;
    wire _1196;
    wire _1197;
    wire [2:0] _1200;
    wire _1202;
    wire _1203;
    wire _1168;
    wire _1204;
    wire _1206;
    reg _1209;
    wire _1161;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1210;
    wire _1213;
    wire _5709;
    wire _394;
    wire _5710;
    wire _395;
    wire _4727;
    wire _4729;
    wire _6411;
    wire [5:0] _6417;
    reg [5:0] _6420;
    wire [5:0] _396;
    wire f_tx_empty;
    wire _2970;
    wire _2971;
    wire _2973;
    wire [7:0] _5471;
    wire [6:0] _6427;
    wire [7:0] _6428;
    wire [6:0] _6425;
    wire [7:0] _6426;
    wire [7:0] _6429;
    wire [7:0] _6430;
    wire [7:0] _6431;
    wire [7:0] _6432;
    wire [7:0] _6433;
    wire [7:0] _6421;
    wire [7:0] _6422;
    wire [7:0] _6423;
    wire [7:0] _6424;
    wire [7:0] _6434;
    wire [7:0] _397;
    reg [7:0] g_byte_0;
    wire [7:0] _5472;
    wire _5473;
    wire [7:0] _5481;
    wire _399;
    wire [7:0] _5482;
    wire _5483;
    wire [2:0] _6442;
    wire [5:0] _401;
    wire [5:0] _1152;
    wire _1153;
    wire _1154;
    wire [9:0] _1148;
    wire _1150;
    wire _1151;
    wire _1155;
    wire _1156;
    wire [2:0] _6443;
    wire [2:0] _6444;
    wire [2:0] _6445;
    wire [2:0] _6446;
    wire [2:0] _6436;
    wire [2:0] _6437;
    wire [2:0] _6438;
    wire [2:0] _6439;
    wire [2:0] _6440;
    wire [2:0] _6447;
    wire [2:0] _6449;
    wire [2:0] _402;
    reg [2:0] g_bitpos_0;
    reg _5491;
    wire _404;
    wire [31:0] _406;
    wire [30:0] _6502;
    wire [31:0] _6504;
    wire _6495;
    wire _6496;
    wire [31:0] _6498;
    wire [30:0] _6492;
    wire [31:0] _6494;
    wire [31:0] _6499;
    wire [5:0] _408;
    wire [5:0] _6488;
    wire _6489;
    wire _6490;
    wire [9:0] _6483;
    wire _6485;
    wire _6486;
    wire _410;
    wire _6482;
    wire _6487;
    wire _6491;
    wire [31:0] _6500;
    wire _1133;
    wire _1147;
    wire [31:0] _6501;
    wire [5:0] _412;
    wire [5:0] _6459;
    wire [5:0] _6460;
    wire [5:0] _6461;
    wire [5:0] _6462;
    wire [5:0] _6453;
    wire [5:0] _6454;
    wire [5:0] _6455;
    wire [5:0] _6456;
    wire [5:0] _6457;
    wire [5:0] _6463;
    wire [5:0] _6464;
    wire [5:0] _6466;
    wire [5:0] _413;
    reg [5:0] g_left_0;
    wire _1190;
    wire _1191;
    wire _5555;
    wire _5554;
    wire _5556;
    wire _5557;
    wire [31:0] _6505;
    wire _1132;
    wire [31:0] _6506;
    wire [31:0] _6507;
    wire [31:0] _415;
    wire _6473;
    wire _6474;
    wire [31:0] _6476;
    wire [30:0] _6470;
    wire [31:0] _6472;
    wire [31:0] _6477;
    wire [30:0] _6467;
    wire [31:0] _6469;
    wire [31:0] _6478;
    wire [31:0] _6479;
    wire [31:0] _6480;
    wire [31:0] _6481;
    wire [31:0] _6508;
    wire [31:0] _6509;
    wire [31:0] _6511;
    wire [31:0] _416;
    reg [31:0] g_crc_0;
    wire _5465;
    wire _5466;
    wire _5492;
    wire _5493;
    wire _6512;
    wire _6513;
    wire _6515;
    wire _6517;
    wire _417;
    reg g_last_0;
    wire _848;
    wire _845;
    wire _849;
    wire _6519;
    wire _6520;
    wire _6521;
    wire _6523;
    wire _418;
    reg g_prev_0;
    wire _842;
    wire _6524;
    wire _6525;
    wire _419;
    reg _838;
    wire _834;
    wire _6527;
    wire _6529;
    wire _6531;
    wire _420;
    reg _832;
    wire _828;
    wire _829;
    wire _833;
    wire _835;
    wire _839;
    wire _827;
    wire _843;
    wire _850;
    wire _851;
    wire _852;
    wire [15:0] _6542;
    wire [15:0] _6533;
    wire [15:0] _6534;
    wire [15:0] _6535;
    wire [15:0] _6536;
    wire [15:0] _6537;
    wire [15:0] _6543;
    wire [15:0] _6545;
    wire [15:0] _421;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1185;
    wire _1192;
    wire [2:0] _6562;
    wire [2:0] _6563;
    wire [2:0] _6581;
    wire [2:0] _6583;
    wire [2:0] _422;
    reg [2:0] g_run_0;
    wire _824;
    wire [1:0] _424;
    wire _819;
    wire _820;
    wire _825;
    wire _2964;
    wire _2965;
    wire _2968;
    wire _791;
    wire _792;
    reg _788;
    wire _789;
    wire _781;
    wire _780;
    wire _779;
    wire _778;
    wire _777;
    wire _776;
    wire _775;
    wire _774;
    wire [2:0] _426;
    reg _782;
    reg _785;
    wire _790;
    wire _428;
    wire _793;
    wire _1180;
    wire _749;
    wire _750;
    wire _1177;
    wire _1176;
    wire _1178;
    wire _1181;
    wire _1182;
    wire _1183;
    wire _1174;
    wire _1173;
    wire _1175;
    wire _1184;
    wire _2996;
    wire _2998;
    wire _6584;
    wire _6585;
    wire _6586;
    wire _6590;
    wire _6592;
    wire _6594;
    wire _429;
    reg _4682;
    wire _6596;
    wire _430;
    wire _1169;
    wire _1170;
    wire _1171;
    wire _1172;
    wire _4572;
    wire _4571;
    wire _4573;
    wire _4574;
    wire _4576;
    wire [15:0] _6607;
    wire [15:0] _6609;
    wire [15:0] _431;
    reg [15:0] g_ph_0;
    wire _745;
    wire _675;
    wire _674;
    wire _673;
    wire _672;
    wire _671;
    wire _670;
    wire _669;
    wire [7:0] _433;
    reg [7:0] _667;
    wire _668;
    reg _676;
    reg _679;
    wire _680;
    wire _699;
    wire _700;
    wire _748;
    wire [17:0] _739;
    wire _737;
    wire _738;
    wire [18:0] _740;
    wire [17:0] _735;
    wire [14:0] _726;
    wire [15:0] _727;
    reg [15:0] _730;
    wire gnd;
    wire [18:0] _732;
    wire _733;
    wire _734;
    wire [18:0] _736;
    wire _741;
    wire _6610;
    wire _6611;
    wire _6616;
    wire _6618;
    wire _434;
    reg g_hoff_0;
    wire _682;
    wire [16:0] _698;
    wire [18:0] _704;
    wire _705;
    wire _706;
    wire [18:0] _708;
    wire [17:0] _660;
    wire [18:0] _653;
    wire [15:0] _436;
    wire [14:0] _649;
    wire [18:0] _651;
    wire [18:0] _654;
    reg [18:0] _657;
    wire _658;
    wire _659;
    wire [18:0] _661;
    wire _709;
    wire _723;
    wire _645;
    wire _646;
    wire _643;
    wire _647;
    wire _724;
    wire _742;
    wire _744;
    wire _770;
    wire [1:0] _438;
    wire _639;
    wire _640;
    wire _641;
    wire _634;
    reg _631;
    wire _624;
    wire _623;
    wire _622;
    wire _621;
    wire _620;
    wire _619;
    wire _618;
    wire _617;
    wire [2:0] _440;
    reg _625;
    reg _628;
    wire _632;
    wire _633;
    wire _635;
    wire _642;
    wire _773;
    wire _442;
    wire _794;
    wire _615;
    wire _616;
    wire _795;
    wire [1:0] _6680;
    wire _1167;
    wire [1:0] _6682;
    wire _6451;
    wire [1:0] _6689;
    wire _610;
    wire [1:0] _6696;
    wire _607;
    wire _608;
    wire [1:0] _6698;
    wire [1:0] _443;
    reg [1:0] g_mode_0;
    wire _637;
    wire _3023;
    wire _4669;
    wire _6704;
    wire _4665;
    wire [2:0] _4207;
    wire [2:0] _4206;
    wire [2:0] _4205;
    wire [2:0] _4204;
    reg [2:0] f_w_tx_pin;
    wire _4200;
    wire _4199;
    wire _4198;
    wire _4197;
    reg _4201;
    wire _6699;
    wire _6700;
    wire [2:0] _6702;
    wire [2:0] _444;
    wire _4663;
    wire _4666;
    wire _4667;
    wire _6706;
    wire _445;
    reg _4677;
    wire _447;
    wire _4673;
    wire _449;
    wire _4674;
    wire _4678;
    wire _4679;
    wire _4684;
    wire _4689;
    wire f_pkt_tx_req0;
    wire _4693;
    wire f_pkt_g0;
    wire _6707;
    wire _6709;
    wire _6711;
    wire _451;
    wire f_spec_we;
    wire _6713;
    wire _452;
    reg _3129;
    wire _4671;
    wire _3141;
    wire _454;
    wire _3140;
    wire f_store_we;
    wire [2:0] _6717;
    wire [2:0] _6718;
    wire [2:0] _6720;
    wire [2:0] _6721;
    wire [2:0] _455;
    reg [2:0] f_pf_n;
    wire _3135;
    wire _3136;
    wire _3131;
    wire _3137;
    wire f_fetch_rd;
    wire _3139;
    wire _3143;
    wire _4670;
    wire _4672;
    wire _5770;
    wire _5793;
    wire _5798;
    wire _5799;
    wire _5800;
    wire _5801;
    wire _5804;
    wire _6715;
    wire _6723;
    wire _6724;
    wire _456;
    reg f_pf_infl;
    wire _6728;
    wire [127:0] _6729;
    wire [127:0] _457;
    reg [127:0] f_shadow0;
    wire [63:0] _1503;
    wire [2:0] _4397;
    wire [2:0] _4396;
    wire [2:0] _4398;
    wire [2:0] _4394;
    wire [2:0] _4393;
    wire [2:0] _4392;
    wire [2:0] _4391;
    reg [2:0] _4395;
    wire [2:0] f_a_rst;
    wire _6730;
    wire _6731;
    wire [15:0] _6747;
    wire [15:0] _6749;
    wire [15:0] _458;
    reg [15:0] _1455;
    wire [1:0] _2013;
    reg [15:0] _2014;
    wire _2016;
    wire _2107;
    wire [1:0] _1438;
    wire [3:0] _1439;
    wire [7:0] _1440;
    wire [111:0] _1981;
    wire [7:0] f_chgmask3;
    wire [111:0] _1975;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6755;
    wire [7:0] _6756;
    wire [7:0] _6757;
    wire [7:0] f_watch;
    wire [7:0] _6752;
    wire [7:0] _6753;
    wire [7:0] _6758;
    wire _460;
    wire _6750;
    wire [7:0] _6759;
    reg [7:0] _6762;
    wire [7:0] f_kept;
    wire [7:0] _1441;
    reg [7:0] _534;
    wire [7:0] f_chg_now;
    wire _6764;
    wire [7:0] _6766;
    wire _6763;
    wire [7:0] _6767;
    wire [7:0] _6769;
    wire [7:0] _462;
    reg [7:0] f_changed;
    wire [7:0] _1437;
    wire [7:0] f_changed_all;
    wire [7:0] _2007;
    wire _2009;
    wire _2010;
    wire [7:0] f_chgmask1;
    wire _2006;
    wire _2011;
    wire [7:0] _2000;
    wire [7:0] _1998;
    wire [7:0] _464;
    reg [7:0] _528;
    reg [7:0] f_pins_s;
    wire [7:0] _1999;
    wire [7:0] _2001;
    wire _2003;
    wire [111:0] _1969;
    wire f_valid1;
    wire _2004;
    wire _2012;
    wire _2108;
    wire _2118;
    wire _2157;
    wire _2158;
    wire _2162;
    wire f_fire1;
    wire [1:0] _2505;
    wire [1:0] f_winner;
    reg [5:0] _6779;
    wire _6780;
    wire _6781;
    wire [5:0] _6782;
    wire [5:0] _466;
    wire [5:0] _6773;
    wire [5:0] _467;
    reg [5:0] _6772;
    wire [1:0] f_policy;
    wire _6776;
    wire [5:0] _6777;
    wire [5:0] _6778;
    wire [5:0] _6783;
    wire _6774;
    wire [5:0] _6784;
    wire [5:0] _6785;
    wire [5:0] _468;
    reg [5:0] _1391;
    wire [5:0] _4518;
    wire _4519;
    wire _4520;
    wire _4521;
    wire _4526;
    wire _4531;
    wire _4536;
    wire _4517;
    wire _4537;
    wire _4564;
    wire _6787;
    wire _4514;
    wire _4515;
    wire _4513;
    wire _4516;
    wire _6789;
    wire _469;
    reg f_pf_on;
    wire vdd;
    wire _471;
    wire _473;
    wire _6790;
    wire _6791;
    wire _474;
    reg _1379;
    wire _476;
    wire _1380;
    wire _1375;
    wire _1376;
    wire _1381;
    wire _1385;
    wire _1393;
    wire _1405;
    wire _1372;
    wire _1373;
    wire f_entry_now;
    wire f_act_en;
    wire _6793;
    wire [15:0] _6809;
    wire [15:0] _6811;
    wire [15:0] _477;
    reg [15:0] f_clk0;
    wire [1:0] _2743;
    reg [15:0] _2744;
    wire [15:0] _2742;
    wire _2745;
    wire [63:0] _1496;
    wire _2740;
    wire _2738;
    wire _2739;
    wire _2741;
    wire _2746;
    wire _2751;
    wire _2759;
    wire f_viol_now;
    wire [2:0] _6817;
    wire [2:0] _6820;
    wire _6813;
    wire [2:0] _6821;
    wire _6812;
    wire [2:0] _6826;
    wire [2:0] _6828;
    wire [2:0] _478;
    reg [2:0] f_beat_r;
    wire _1464;
    wire f_in_fetch;
    wire _1465;
    wire [127:0] _6833;
    wire _6829;
    wire [127:0] _6834;
    wire [127:0] _479;
    reg [127:0] _1411;
    wire [511:0] f_rec;
    wire [111:0] _1422;
    wire f_valid0;
    wire _1430;
    wire _1448;
    wire _1834;
    wire _1907;
    wire _1954;
    wire f_in_eval;
    wire _1955;
    wire _1964;
    wire f_fire0;
    wire _2164;
    wire _2331;
    wire _2499;
    wire [1:0] _6853;
    wire _6838;
    wire [1:0] _6840;
    wire _6836;
    wire [1:0] _6854;
    wire _6835;
    wire [1:0] _6857;
    wire _481;
    wire [1:0] _6859;
    wire [1:0] _6861;
    wire [1:0] _482;
    reg [1:0] _516;
    wire _518;
    wire _484;
    wire _4244;
    wire _4246;
    wire _6863;
    wire _6873;
    wire _485;
    reg f_sweeping;
    wire _6886;
    wire _486;
    reg f_image_valid;
    wire _488;
    wire _497;
    wire _507;
    wire _510;
    wire [7:0] _6921;
    wire [7:0] _489;
    reg [7:0] f_pout;
    wire _2611;
    wire [23:0] _491;
    wire [2:0] _2607;
    reg _2618;
    wire [7:0] _2682;
    wire [7:0] _6923;
    assign _556 = 1'b0;
    assign _558 = 1'b1;
    assign _559 = _551 ? _558 : _557;
    assign _560 = _554 ? _559 : _557;
    assign _562 = _510 ? _556 : _560;
    assign _1 = _562;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _557 <= _556;
        else
            _557 <= _1;
    end
    assign _578 = { _574,
                    _577 };
    assign _583 = 8'b00000000;
    assign _605 = _581 ? _604 : _584;
    assign _9 = _605;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _584 <= _583;
        else
            _584 <= _9;
    end
    assign _812 = 3'b000;
    assign _853 = 3'b001;
    assign _854 = _852 ? _853 : _817;
    assign _815 = 3'b100;
    assign _814 = 3'b010;
    assign _816 = f_lane0_out ? _815 : _814;
    assign _817 = _810 ? _816 : _813;
    assign _855 = _795 ? _854 : _817;
    assign _857 = _610 ? _812 : _855;
    assign _859 = _608 ? _812 : _857;
    assign _12 = _859;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _813 <= _812;
        else
            _813 <= _12;
    end
    assign _1130 = { _645,
                     _1123,
                     _1126,
                     _1129,
                     gnd,
                     _813 };
    assign _1105 = _1103 ? _853 : _1068;
    assign _1067 = f_lane1_out ? _815 : _814;
    assign _1068 = _1061 ? _1067 : _1064;
    assign _1106 = _1046 ? _1105 : _1068;
    assign _1108 = _864 ? _812 : _1106;
    assign _1110 = _862 ? _812 : _1108;
    assign _13 = _1110;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1064 <= _812;
        else
            _1064 <= _13;
    end
    assign _1120 = { _899,
                     _1113,
                     _1116,
                     _1119,
                     gnd,
                     _1064 };
    assign _1131 = { _1120,
                     _1130 };
    assign _1240 = 8'b00000001;
    assign _1241 = _1235 + _1240;
    assign _1236 = 8'b11111111;
    assign _1237 = _1235 == _1236;
    assign _1238 = ~ _1237;
    assign _1229 = ~ g_rx_push_0;
    assign _1226 = _1200 == _812;
    assign _1227 = ~ _1226;
    assign _1223 = _615 | _645;
    assign _1220 = ~ _1167;
    assign _1221 = _608 & _1220;
    assign _1222 = _1221 & _447;
    assign _1224 = _1222 & _1223;
    assign _1228 = _1224 & _1227;
    assign _1230 = _1228 & _1229;
    assign _1219 = _1213 & _1218;
    assign _1231 = _1219 | _1230;
    assign _1232 = _1231 | _50;
    assign _1239 = _1232 & _1238;
    assign _1242 = _1239 ? _1241 : _1235;
    assign _1244 = _20 ? _583 : _1242;
    assign _15 = _1244;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1235 <= _583;
        else
            _1235 <= _15;
    end
    assign _1359 = _1353 + _1240;
    assign _1355 = _1353 == _1236;
    assign _1356 = ~ _1355;
    assign _1347 = ~ g_rx_push;
    assign _1344 = _1316 == _812;
    assign _1345 = ~ _1344;
    assign _1341 = _869 | _899;
    assign _1338 = ~ _1283;
    assign _1339 = _862 & _1338;
    assign _1340 = _1339 & _390;
    assign _1342 = _1340 & _1341;
    assign _1346 = _1342 & _1345;
    assign _1348 = _1346 & _1347;
    assign _1218 = _394 ? _1217 : _1215;
    assign _1336 = _1333 & _1218;
    assign _1337 = _1335 | _1336;
    assign _1349 = _1337 | _1348;
    assign _1350 = _1349 | _49;
    assign _1357 = _1350 & _1356;
    assign _1360 = _1357 ? _1359 : _1353;
    assign _1362 = _20 ? _583 : _1360;
    assign _16 = _1362;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1353 <= _583;
        else
            _1353 <= _16;
    end
    assign _2557 = _2551 + _1240;
    assign _2553 = _2551 == _1236;
    assign _2554 = ~ _2553;
    assign _2547 = _2544 & _1215;
    assign _2548 = _2546 | _2547;
    assign _2555 = _2548 & _2554;
    assign _2558 = _2555 ? _2557 : _2551;
    assign _2560 = _20 ? _583 : _2558;
    assign _17 = _2560;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2551 <= _583;
        else
            _2551 <= _17;
    end
    assign _2572 = _2566 + _1240;
    assign _2568 = _2566 == _1236;
    assign _2569 = ~ _2568;
    assign _2570 = _2563 & _2569;
    assign _2573 = _2570 ? _2572 : _2566;
    assign _2575 = _20 ? _583 : _2573;
    assign _18 = _2575;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2566 <= _583;
        else
            _2566 <= _18;
    end
    assign _2602 = _2596 + _1240;
    assign _2598 = _2596 == _1236;
    assign _2599 = ~ _2598;
    assign _2593 = _2589 | _2592;
    assign _2600 = _2593 & _2599;
    assign _2603 = _2600 ? _2602 : _2596;
    assign _20 = host_drop_clear;
    assign _2605 = _20 ? _583 : _2603;
    assign _21 = _2605;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2596 <= _583;
        else
            _2596 <= _21;
    end
    assign _2606 = { _2596,
                     _2566,
                     _2551,
                     _1353,
                     _1235 };
    assign _2684 = 4'b0000;
    assign _2724 = f_poe == _583;
    assign _2725 = ~ _2724;
    assign _2721 = 2'b01;
    assign _2722 = _1910 == _2721;
    assign _2726 = _2722 & _2725;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2716 <= _583;
        else
            _2716 <= _140;
    end
    assign _2707 = _140 & _23;
    assign _2708 = ~ _2707;
    assign _2709 = f_poe & _2708;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2712 <= _583;
        else
            _2712 <= _2709;
    end
    assign _2699 = ~ _140;
    assign _23 = _2682;
    assign _2700 = _23 & _2699;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2703 <= _583;
        else
            _2703 <= _2700;
    end
    assign _2713 = _2703 & _2712;
    assign _2717 = _2713 & _2716;
    assign _2719 = _2717 == _583;
    assign _2720 = ~ _2719;
    assign _2696 = _815 < f_beat_r;
    assign _2697 = f_in_fetch & _2696;
    assign _2693 = 2'b11;
    assign _2694 = _516 == _2693;
    assign _2698 = _2694 | _2697;
    assign _2690 = f_rx_used < f_rx_rc;
    assign _2688 = 6'b100000;
    assign _2689 = _2688 < f_rx_used;
    assign _2691 = _2689 | _2690;
    assign _2687 = _2688 < _396;
    assign _2692 = _2687 | _2691;
    assign f_trip_now = { _2692,
                          _2698,
                          _2720,
                          _2726 };
    assign _2728 = _2685 | f_trip_now;
    assign _2730 = _42 ? _2684 : _2728;
    assign _24 = _2730;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2685 <= _2684;
        else
            _2685 <= _24;
    end
    assign _2766 = 32'b00000000000000000000000000000000;
    assign _2942 = 32'b00000000010000000000000000000111;
    assign _2940 = _2936[31:31];
    assign _2943 = _2940 ? _2942 : _2766;
    assign _2932 = _2928[31:31];
    assign _2935 = _2932 ? _2942 : _2766;
    assign _2924 = _2920[31:31];
    assign _2927 = _2924 ? _2942 : _2766;
    assign _2916 = _2912[31:31];
    assign _2919 = _2916 ? _2942 : _2766;
    assign _2908 = _2904[31:31];
    assign _2911 = _2908 ? _2942 : _2766;
    assign _2900 = _2896[31:31];
    assign _2903 = _2900 ? _2942 : _2766;
    assign _2892 = _2888[31:31];
    assign _2895 = _2892 ? _2942 : _2766;
    assign _2884 = _2880[31:31];
    assign _2887 = _2884 ? _2942 : _2766;
    assign _2876 = _2872[31:31];
    assign _2879 = _2876 ? _2942 : _2766;
    assign _2868 = _2864[31:31];
    assign _2871 = _2868 ? _2942 : _2766;
    assign _2860 = _2856[31:31];
    assign _2863 = _2860 ? _2942 : _2766;
    assign _2852 = _2848[31:31];
    assign _2855 = _2852 ? _2942 : _2766;
    assign _2844 = _2840[31:31];
    assign _2847 = _2844 ? _2942 : _2766;
    assign _2836 = _2832[31:31];
    assign _2839 = _2836 ? _2942 : _2766;
    assign _2828 = _2824[31:31];
    assign _2831 = _2828 ? _2942 : _2766;
    assign _2820 = _2816[31:31];
    assign _2823 = _2820 ? _2942 : _2766;
    assign _2812 = _2808[31:31];
    assign _2815 = _2812 ? _2942 : _2766;
    assign _2804 = _2800[31:31];
    assign _2807 = _2804 ? _2942 : _2766;
    assign _2796 = _2792[31:31];
    assign _2799 = _2796 ? _2942 : _2766;
    assign _2788 = _2784[31:31];
    assign _2791 = _2788 ? _2942 : _2766;
    assign _2782 = 12'b000000000000;
    assign _2780 = _115[7:0];
    assign _2779 = _115[15:10];
    assign _2777 = { _2737,
                     _2737 };
    assign _2778 = _2776 & _2777;
    assign _2781 = { _2737,
                     _2763,
                     _2773,
                     _2778,
                     _2779,
                     _2780 };
    assign _2783 = { _2781,
                     _2782 };
    assign _2784 = _2767 ^ _2783;
    assign _2785 = _2784[30:0];
    assign _2787 = { _2785,
                     _556 };
    assign _2792 = _2787 ^ _2791;
    assign _2793 = _2792[30:0];
    assign _2795 = { _2793,
                     _556 };
    assign _2800 = _2795 ^ _2799;
    assign _2801 = _2800[30:0];
    assign _2803 = { _2801,
                     _556 };
    assign _2808 = _2803 ^ _2807;
    assign _2809 = _2808[30:0];
    assign _2811 = { _2809,
                     _556 };
    assign _2816 = _2811 ^ _2815;
    assign _2817 = _2816[30:0];
    assign _2819 = { _2817,
                     _556 };
    assign _2824 = _2819 ^ _2823;
    assign _2825 = _2824[30:0];
    assign _2827 = { _2825,
                     _556 };
    assign _2832 = _2827 ^ _2831;
    assign _2833 = _2832[30:0];
    assign _2835 = { _2833,
                     _556 };
    assign _2840 = _2835 ^ _2839;
    assign _2841 = _2840[30:0];
    assign _2843 = { _2841,
                     _556 };
    assign _2848 = _2843 ^ _2847;
    assign _2849 = _2848[30:0];
    assign _2851 = { _2849,
                     _556 };
    assign _2856 = _2851 ^ _2855;
    assign _2857 = _2856[30:0];
    assign _2859 = { _2857,
                     _556 };
    assign _2864 = _2859 ^ _2863;
    assign _2865 = _2864[30:0];
    assign _2867 = { _2865,
                     _556 };
    assign _2872 = _2867 ^ _2871;
    assign _2873 = _2872[30:0];
    assign _2875 = { _2873,
                     _556 };
    assign _2880 = _2875 ^ _2879;
    assign _2881 = _2880[30:0];
    assign _2883 = { _2881,
                     _556 };
    assign _2888 = _2883 ^ _2887;
    assign _2889 = _2888[30:0];
    assign _2891 = { _2889,
                     _556 };
    assign _2896 = _2891 ^ _2895;
    assign _2897 = _2896[30:0];
    assign _2899 = { _2897,
                     _556 };
    assign _2904 = _2899 ^ _2903;
    assign _2905 = _2904[30:0];
    assign _2907 = { _2905,
                     _556 };
    assign _2912 = _2907 ^ _2911;
    assign _2913 = _2912[30:0];
    assign _2915 = { _2913,
                     _556 };
    assign _2920 = _2915 ^ _2919;
    assign _2921 = _2920[30:0];
    assign _2923 = { _2921,
                     _556 };
    assign _2928 = _2923 ^ _2927;
    assign _2929 = _2928[30:0];
    assign _2931 = { _2929,
                     _556 };
    assign _2936 = _2931 ^ _2935;
    assign _2937 = _2936[30:0];
    assign _2939 = { _2937,
                     _556 };
    assign _2944 = _2939 ^ _2943;
    assign _2764 = _2737 | _2763;
    assign _2945 = _2764 ? _2944 : _2767;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2733 <= _556;
        else
            _2733 <= _510;
    end
    assign _2734 = _510 | _2733;
    assign _2947 = _2734 ? _2766 : _2945;
    assign _26 = _2947;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2767 <= _2766;
        else
            _2767 <= _26;
    end
    assign _2980 = _1300 & _2979;
    assign _2985 = _2980 & _2984;
    assign _2969 = _1184 & _2968;
    assign _2974 = _2969 & _2973;
    assign _2986 = _2974 | _2985;
    assign _2962 = f_act_en & _2961;
    assign _2963 = _2962 & f_tx_empty;
    assign _2987 = _2963 | _2986;
    assign _2992 = _2987 ? _558 : _2990;
    assign _2994 = _42 ? _556 : _2992;
    assign _28 = _2994;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2990 <= _556;
        else
            _2990 <= _28;
    end
    assign _2995 = f_act_en & _2961;
    assign _3011 = _2995 & _3010;
    assign _3016 = _3011 ? _558 : _3014;
    assign _3018 = _42 ? _556 : _3016;
    assign _30 = _3018;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3014 <= _556;
        else
            _3014 <= _30;
    end
    assign _3024 = { _3022,
                     _3023 };
    assign _3099 = _3095 ? _3087 : _3098;
    assign _3101 = _42 ? _812 : _3099;
    assign _35 = _3101;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3098 <= _812;
        else
            _3098 <= _35;
    end
    assign _3094 = ~ _3093;
    assign _3084 = _3027 ? _853 : _814;
    assign _3080 = 3'b011;
    assign _3081 = _3049 ? _3080 : _815;
    assign _3085 = _3044 ? _3084 : _3081;
    assign _3076 = 3'b101;
    assign _3075 = 3'b110;
    assign _3077 = _3061 ? _3076 : _3075;
    assign _3074 = 3'b111;
    assign _3078 = _3063 ? _3077 : _3074;
    assign _3086 = _3057 ? _3085 : _3078;
    assign _3062 = _198 & _394;
    assign _3058 = _454 | _67;
    assign _3059 = _3058 | _40;
    assign _3060 = _3059 | _294;
    assign _3061 = f_sweeping & _3060;
    assign _3063 = _3061 | _3062;
    assign _3071 = _3063 | _3070;
    assign _3051 = _144 & _142;
    assign _3052 = ~ _3051;
    assign _3050 = f_image_valid & _506;
    assign _3053 = _3050 & _3052;
    assign _3054 = ~ _3053;
    assign _3055 = _488 & _3054;
    assign _3047 = _38[1:1];
    assign _3048 = _3047 & _3022;
    assign _38 = host_lane_we;
    assign _3045 = _38[0:0];
    assign _3046 = _3045 & _3023;
    assign _3049 = _3046 | _3048;
    assign _3056 = _3049 | _3055;
    assign _3038 = _67 | _40;
    assign _3042 = _3038 & f_tw_v;
    assign _3035 = _2581 | _3034;
    assign _3031 = _67 & _518;
    assign _3036 = _3031 & _3035;
    assign _3029 = ~ _518;
    assign _40 = host_cov_re;
    assign _3028 = _67 | _40;
    assign _3030 = _3028 & _3029;
    assign _3037 = _3030 | _3036;
    assign _3043 = _3037 | _3042;
    assign _3026 = ~ _518;
    assign _3025 = _454 | _451;
    assign _3027 = _3025 & _3026;
    assign _3044 = _3027 | _3043;
    assign _3057 = _3044 | _3056;
    assign _3072 = _3057 | _3071;
    assign _3087 = _3072 ? _3086 : _812;
    assign _3089 = _3087 == _812;
    assign _3090 = ~ _3089;
    assign _3095 = _3090 & _3094;
    assign _3103 = _3095 ? _558 : _3093;
    assign _42 = host_err_clear;
    assign _3105 = _42 ? _556 : _3103;
    assign _43 = _3105;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3093 <= _556;
        else
            _3093 <= _43;
    end
    assign _2591 = ~ _85;
    assign _2590 = _540 & _551;
    assign _2592 = _2590 & _2591;
    assign _2587 = _2583 == _2586;
    assign _2588 = ~ _2587;
    assign _2582 = _2578 & _2581;
    assign _2589 = _2582 & _2588;
    assign _3106 = _2589 | _2592;
    assign _3111 = _3106 ? _558 : _3109;
    assign _3113 = _510 ? _556 : _3111;
    assign _45 = _3113;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3109 <= _556;
        else
            _3109 <= _45;
    end
    assign _2563 = _331 & _2562;
    assign _3118 = _2563 ? _558 : _3116;
    assign _3120 = _510 ? _556 : _3118;
    assign _47 = _3120;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3116 <= _556;
        else
            _3116 <= _47;
    end
    assign _3165 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3165;
    assign _49 = f_pkt_drop1;
    assign _3189 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3189;
    assign _50 = f_pkt_drop0;
    assign _3196 = _50 | _49;
    assign _3194 = _395 & _1217;
    assign _2545 = ~ _2544;
    assign _2538 = f_eng_wait & f_eng_push;
    assign _2546 = _2538 & _2545;
    assign _1334 = ~ _1333;
    assign _1330 = _1247 & _1329;
    assign _1335 = _1330 & _1334;
    assign _3191 = _1335 | _2546;
    assign _51 = _3191;
    assign _3192 = f_rx_push & _1215;
    assign _3193 = _3192 | _51;
    assign _3195 = _3193 | _3194;
    assign _3197 = _3195 | _3196;
    assign _3202 = _3197 ? _558 : _3200;
    assign _3204 = _510 ? _556 : _3202;
    assign _52 = _3204;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3200 <= _556;
        else
            _3200 <= _52;
    end
    assign _3209 = _1503[61:61];
    assign _3208 = _1496[61:61];
    assign _3210 = _1393 ? _3209 : _3208;
    assign _3211 = f_entry_now & _3210;
    assign _3216 = _3211 ? _558 : _3214;
    assign _56 = host_irq_ack;
    assign _3218 = _56 ? _556 : _3216;
    assign _3220 = _510 ? _556 : _3218;
    assign _57 = _3220;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3214 <= _556;
        else
            _3214 <= _57;
    end
    assign _3226 = f_policy == _2693;
    assign _3228 = _3226 ? _558 : _3207;
    assign _3224 = f_policy == _2772;
    assign _3230 = _3224 ? _558 : _3228;
    assign _3231 = f_viol_now ? _3230 : _3207;
    assign _3232 = _2499 ? _3207 : _3231;
    assign _3222 = _516 == _3342;
    assign _3233 = _3222 ? _3232 : _3207;
    assign _3235 = _510 ? _556 : _3233;
    assign _58 = _3235;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3207 <= _556;
        else
            _3207 <= _58;
    end
    assign _3250 = ~ _3249;
    assign _60 = host_tx_wm;
    assign _3243 = { gnd,
                     _60 };
    assign _3244 = _3243 < _396;
    assign _3245 = ~ _3244;
    assign _62 = host_tx_wm_en;
    assign _3246 = _62 & _3245;
    assign _3238 = 5'b00001;
    assign _3236 = 5'b00000;
    assign _64 = host_rx_wm;
    assign _3237 = _64 == _3236;
    assign _3239 = _3237 ? _3238 : _64;
    assign _3240 = { gnd,
                     _3239 };
    assign _3241 = f_rx_rc < _3240;
    assign _3242 = ~ _3241;
    assign _3247 = _3242 | _3246;
    assign _3251 = _3247 | _3250;
    assign _3252 = _3251 | _3207;
    assign _3253 = _3252 | _3214;
    assign _3394 = ~ f_tw_v;
    assign _3392 = ~ f_host_cov_we;
    assign _3391 = ~ _3034;
    assign _3393 = _3391 & _3392;
    assign _3395 = _3393 & _3394;
    assign _3383 = ~ f_sweeping;
    assign _3381 = ~ f_tw_v;
    assign _3379 = ~ _2581;
    assign _3377 = ~ _3034;
    assign _67 = host_cov_we;
    assign _3376 = _67 & _518;
    assign _3378 = _3376 & _3377;
    assign _3380 = _3378 & _3379;
    assign _3382 = _3380 & _3381;
    assign f_host_cov_we = _3382 & _3383;
    assign _3385 = _3034 | f_host_cov_we;
    assign _3386 = _3385 | f_tw_v;
    assign _3255 = 24'b000000000000000000000000;
    assign _3258 = f_tr_first ? _3255 : f_tr_gap;
    assign _3259 = _554 ? _3258 : _3256;
    assign _68 = _3259;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3256 <= _3255;
        else
            _3256 <= _68;
    end
    assign _3374 = { _3256,
                     _534 };
    assign _3368 = _94[11:0];
    assign _3365 = _3358 < _3355;
    assign _3366 = _3340 & _3365;
    assign _3367 = _3366 ? _3355 : _3358;
    assign _3369 = _3367 < _3368;
    assign _3370 = _3369 ? _3368 : _3367;
    assign _3371 = _3351 ? _3367 : _3370;
    assign _3292 = 12'b111111111111;
    assign _3289 = _3287[11:0];
    assign _3286 = 13'b0000000000000;
    assign _3283 = 10'b0000000000;
    assign _3284 = { _3283,
                     _3280 };
    assign _3285 = _3276 - _3284;
    always @* begin
        case (f_winner)
        0:
            _3260 = f_adjage0;
        1:
            _3260 = f_adjage1;
        2:
            _3260 = f_adjage2;
        default:
            _3260 = f_adjage3;
        endcase
    end
    assign _69 = _3260;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3280 <= _812;
        else
            _3280 <= _69;
    end
    assign _3281 = { _3283,
                     _3280 };
    assign _3266 = 13'b1111111111111;
    assign _3265 = _3263[12:0];
    assign _3261 = 16'b0001111111111111;
    assign _3264 = _3261 < _3263;
    assign _3267 = _3264 ? _3266 : _3265;
    assign _70 = _3267;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3276 <= _3286;
        else
            _3276 <= _70;
    end
    assign _3282 = _3276 < _3281;
    assign _3287 = _3282 ? _3286 : _3285;
    assign _3273 = 13'b0111111111111;
    assign _3288 = _3273 < _3287;
    assign _3291 = _3288 ? _3292 : _3289;
    assign _3268 = 16'b1111111111111111;
    assign _3269 = _3263 == _3268;
    assign _71 = _3269;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3272 <= _556;
        else
            _3272 <= _71;
    end
    assign _3293 = _3272 ? _3292 : _3291;
    assign _72 = _3293;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3358 <= _2782;
        else
            _3358 <= _72;
    end
    assign _3296 = _3263[11:0];
    always @* begin
        case (f_winner)
        0:
            _3262 = _1449;
        1:
            _3262 = _2013;
        2:
            _3262 = _2180;
        default:
            _3262 = _2347;
        endcase
    end
    always @* begin
        case (_3262)
        0:
            _3263 = f_clk0;
        1:
            _3263 = _1455;
        2:
            _3263 = _1458;
        default:
            _3263 = _1458;
        endcase
    end
    assign _3294 = 16'b0000111111111111;
    assign _3295 = _3294 < _3263;
    assign _3298 = _3295 ? _3292 : _3296;
    assign _73 = _3298;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3355 <= _2782;
        else
            _3355 <= _73;
    end
    assign _3359 = _3355 < _3358;
    assign _3360 = _3340 & _3359;
    assign _3361 = _3360 ? _3355 : _3358;
    assign _3352 = _94[23:12];
    assign _3362 = _3352 < _3361;
    assign _3363 = _3362 ? _3352 : _3361;
    assign _3351 = _3335 == _583;
    assign _3364 = _3351 ? _3361 : _3363;
    assign _3347 = _3345[7:0];
    assign _3342 = 2'b10;
    assign _3300 = _2583 == _2586;
    assign _3299 = _2578 & _2581;
    assign _3301 = _3299 & _3300;
    assign _74 = _3301;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3340 <= _556;
        else
            _3340 <= _74;
    end
    assign _3343 = _3340 ? _3342 : _2721;
    assign _3337 = 7'b0000000;
    assign _3344 = { _3337,
                     _3343 };
    assign _3335 = _94[31:24];
    assign _3336 = { gnd,
                     _3335 };
    assign _3345 = _3336 + _3344;
    assign _3346 = _3345[8:8];
    assign _3349 = _3346 ? _1236 : _3347;
    assign _3372 = { _3349,
                     _3364,
                     _3371 };
    assign _76 = host_cov_wdata;
    assign _3373 = _3034 ? _3372 : _76;
    assign _3375 = f_tw_v ? _3374 : _3373;
    always @(posedge _473) begin
        if (_3386)
            _3387[_3334] <= _3375;
    end
    assign _77 = _565;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3333 <= _583;
        else
            _3333 <= _77;
    end
    assign _78 = _2586;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3329 <= _583;
        else
            _3329 <= _78;
    end
    assign _2583 = { _1391,
                     f_winner };
    assign _79 = _2583;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2586 <= _583;
        else
            _2586 <= _79;
    end
    assign _81 = host_cov_addr;
    assign _3326 = _2581 ? _2586 : _81;
    assign _3302 = ~ _2581;
    assign _2577 = ~ f_tr_on;
    assign _2576 = _2499 & _142;
    assign _2578 = _2576 & _2577;
    assign _3303 = _2578 & _3302;
    assign _82 = _3303;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2581 <= _556;
        else
            _2581 <= _82;
    end
    assign _83 = _2581;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3034 <= _556;
        else
            _3034 <= _83;
    end
    assign _3330 = _3034 ? _3329 : _3326;
    assign _85 = host_trace_wrap;
    assign _3305 = _565 + _1240;
    assign _3306 = _554 ? _3305 : _565;
    assign _3308 = _510 ? _583 : _3306;
    assign _86 = _3308;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _565 <= _583;
        else
            _565 <= _86;
    end
    assign _3310 = _565 == _1236;
    assign _3312 = _3310 ? _558 : _551;
    assign _3313 = _554 ? _3312 : _551;
    assign _3315 = _510 ? _556 : _3313;
    assign _87 = _3315;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _551 <= _556;
        else
            _551 <= _87;
    end
    assign _552 = ~ _551;
    assign _553 = _552 | _85;
    assign _545 = 24'b111111111111111111111111;
    assign _3318 = 24'b000000000000000000000001;
    assign _3317 = f_tr_gap + _3318;
    assign _3319 = _548 ? _3318 : _3317;
    assign _3320 = _520 ? _3319 : f_tr_gap;
    assign _88 = _3320;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tr_gap <= _3255;
        else
            f_tr_gap <= _88;
    end
    assign _546 = f_tr_gap == _545;
    assign _90 = host_trace_mask;
    assign _536 = f_chg_now & _90;
    assign _538 = _536 == _583;
    assign _539 = ~ _538;
    assign _524 = ~ f_tr_first;
    assign _525 = _520 & _524;
    assign _540 = _525 & _539;
    assign _3322 = _520 ? _556 : f_tr_first;
    assign _3324 = _510 ? _558 : _3322;
    assign _91 = _3324;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tr_first <= _556;
        else
            f_tr_first <= _91;
    end
    assign _541 = f_tr_first | _540;
    assign _547 = _541 | _546;
    assign _519 = ~ _518;
    assign _3325 = _510 ? _144 : f_tr_on;
    assign _92 = _3325;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tr_on <= _556;
        else
            f_tr_on <= _92;
    end
    assign _520 = f_tr_on & _519;
    assign _548 = _520 & _547;
    assign _554 = _548 & _553;
    assign _93 = _554;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tw_v <= _556;
        else
            f_tw_v <= _93;
    end
    assign _3334 = f_tw_v ? _3333 : _3330;
    assign _3388 = _3387[_3334];
    always @(posedge _473) begin
        if (_3395)
            _3396 <= _3388;
    end
    assign _94 = _3396;
    assign _3397 = ~ f_sweeping;
    assign _3398 = _518 & _3397;
    assign _3400 = _3398 ? _94 : _2766;
    assign _3945 = _3405 == _3074;
    assign _3946 = _3402 & _3945;
    assign _3943 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3947 <= _3943;
        else
            if (_3946)
                _3947 <= _115;
    end
    assign _3939 = _3405 == _3075;
    assign _3940 = _3402 & _3939;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3941 <= _3943;
        else
            if (_3940)
                _3941 <= _115;
    end
    assign _3933 = _3405 == _3076;
    assign _3934 = _3402 & _3933;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3935 <= _3943;
        else
            if (_3934)
                _3935 <= _115;
    end
    assign _3927 = _3405 == _815;
    assign _3928 = _3402 & _3927;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3929 <= _3943;
        else
            if (_3928)
                _3929 <= _115;
    end
    assign _3921 = _3405 == _3080;
    assign _3922 = _3402 & _3921;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3923 <= _3943;
        else
            if (_3922)
                _3923 <= _115;
    end
    assign _3915 = _3405 == _814;
    assign _3916 = _3402 & _3915;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3917 <= _3943;
        else
            if (_3916)
                _3917 <= _115;
    end
    assign _3909 = _3405 == _853;
    assign _3910 = _3402 & _3909;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3911 <= _3943;
        else
            if (_3910)
                _3911 <= _115;
    end
    assign _3407 = _3405 + _853;
    assign _3408 = _3402 ? _3407 : _3405;
    assign _97 = _3408;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3405 <= _812;
        else
            _3405 <= _97;
    end
    assign _3903 = _3405 == _812;
    assign _3904 = _3402 & _3903;
    assign _3876 = _3766 - _3871;
    assign _3416 = 29'b00000000000000000000000000000;
    assign _3418 = 29'b00000000000000000000000000001;
    assign _3419 = ts_hi_m1_n - _3418;
    assign _3412 = ts_reg[2:0];
    assign _3414 = _3412 == _3074;
    assign _3420 = _3414 ? _3419 : ts_hi_m1_n;
    assign _98 = _3420;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            ts_hi_m1_n <= _3416;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3873 = ts_reg[31:3];
    assign _3438 = _3425 + _853;
    assign _3434 = _3425 == _3074;
    assign _3435 = ~ _3434;
    assign _3432 = _1958[0:0];
    assign _3436 = _3432 & _3435;
    assign _3439 = _3436 ? _3438 : _3425;
    assign _3429 = _1958[0:0];
    assign _3430 = ~ _3429;
    assign _3427 = f_changed[0:0];
    assign _3426 = f_chg_now[0:0];
    assign _3428 = _3426 & _3427;
    assign _3431 = _3428 & _3430;
    assign _3441 = _3431 ? _853 : _3439;
    assign _3422 = _516 == _2721;
    assign _3442 = _3422 ? _3441 : _3425;
    assign _99 = _3442;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3425 <= _812;
        else
            _3425 <= _99;
    end
    assign _3864 = _1958[0:0];
    assign _3866 = _3864 ? _3425 : _812;
    assign _3459 = _3446 + _853;
    assign _3455 = _3446 == _3074;
    assign _3456 = ~ _3455;
    assign _3453 = _1958[1:1];
    assign _3457 = _3453 & _3456;
    assign _3460 = _3457 ? _3459 : _3446;
    assign _3450 = _1958[1:1];
    assign _3451 = ~ _3450;
    assign _3448 = f_changed[1:1];
    assign _3447 = f_chg_now[1:1];
    assign _3449 = _3447 & _3448;
    assign _3452 = _3449 & _3451;
    assign _3462 = _3452 ? _853 : _3460;
    assign _3443 = _516 == _2721;
    assign _3463 = _3443 ? _3462 : _3446;
    assign _100 = _3463;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3446 <= _812;
        else
            _3446 <= _100;
    end
    assign _3861 = _1958[1:1];
    assign _3863 = _3861 ? _3446 : _812;
    assign _3867 = _3823 ? _3866 : _3863;
    assign _3480 = _3467 + _853;
    assign _3476 = _3467 == _3074;
    assign _3477 = ~ _3476;
    assign _3474 = _1958[2:2];
    assign _3478 = _3474 & _3477;
    assign _3481 = _3478 ? _3480 : _3467;
    assign _3471 = _1958[2:2];
    assign _3472 = ~ _3471;
    assign _3469 = f_changed[2:2];
    assign _3468 = f_chg_now[2:2];
    assign _3470 = _3468 & _3469;
    assign _3473 = _3470 & _3472;
    assign _3483 = _3473 ? _853 : _3481;
    assign _3464 = _516 == _2721;
    assign _3484 = _3464 ? _3483 : _3467;
    assign _101 = _3484;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3467 <= _812;
        else
            _3467 <= _101;
    end
    assign _3857 = _1958[2:2];
    assign _3859 = _3857 ? _3467 : _812;
    assign _3501 = _3488 + _853;
    assign _3497 = _3488 == _3074;
    assign _3498 = ~ _3497;
    assign _3495 = _1958[3:3];
    assign _3499 = _3495 & _3498;
    assign _3502 = _3499 ? _3501 : _3488;
    assign _3492 = _1958[3:3];
    assign _3493 = ~ _3492;
    assign _3490 = f_changed[3:3];
    assign _3489 = f_chg_now[3:3];
    assign _3491 = _3489 & _3490;
    assign _3494 = _3491 & _3493;
    assign _3504 = _3494 ? _853 : _3502;
    assign _3485 = _516 == _2721;
    assign _3505 = _3485 ? _3504 : _3488;
    assign _102 = _3505;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3488 <= _812;
        else
            _3488 <= _102;
    end
    assign _3854 = _1958[3:3];
    assign _3856 = _3854 ? _3488 : _812;
    assign _3860 = _3826 ? _3859 : _3856;
    assign _3868 = _3825 ? _3867 : _3860;
    assign _3522 = _3509 + _853;
    assign _3518 = _3509 == _3074;
    assign _3519 = ~ _3518;
    assign _3516 = _1958[4:4];
    assign _3520 = _3516 & _3519;
    assign _3523 = _3520 ? _3522 : _3509;
    assign _3513 = _1958[4:4];
    assign _3514 = ~ _3513;
    assign _3511 = f_changed[4:4];
    assign _3510 = f_chg_now[4:4];
    assign _3512 = _3510 & _3511;
    assign _3515 = _3512 & _3514;
    assign _3525 = _3515 ? _853 : _3523;
    assign _3506 = _516 == _2721;
    assign _3526 = _3506 ? _3525 : _3509;
    assign _103 = _3526;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3509 <= _812;
        else
            _3509 <= _103;
    end
    assign _3849 = _1958[4:4];
    assign _3851 = _3849 ? _3509 : _812;
    assign _3543 = _3530 + _853;
    assign _3539 = _3530 == _3074;
    assign _3540 = ~ _3539;
    assign _3537 = _1958[5:5];
    assign _3541 = _3537 & _3540;
    assign _3544 = _3541 ? _3543 : _3530;
    assign _3534 = _1958[5:5];
    assign _3535 = ~ _3534;
    assign _3532 = f_changed[5:5];
    assign _3531 = f_chg_now[5:5];
    assign _3533 = _3531 & _3532;
    assign _3536 = _3533 & _3535;
    assign _3546 = _3536 ? _853 : _3544;
    assign _3527 = _516 == _2721;
    assign _3547 = _3527 ? _3546 : _3530;
    assign _104 = _3547;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3530 <= _812;
        else
            _3530 <= _104;
    end
    assign _3846 = _1958[5:5];
    assign _3848 = _3846 ? _3530 : _812;
    assign _3852 = _3830 ? _3851 : _3848;
    assign _3564 = _3551 + _853;
    assign _3560 = _3551 == _3074;
    assign _3561 = ~ _3560;
    assign _3558 = _1958[6:6];
    assign _3562 = _3558 & _3561;
    assign _3565 = _3562 ? _3564 : _3551;
    assign _3555 = _1958[6:6];
    assign _3556 = ~ _3555;
    assign _3553 = f_changed[6:6];
    assign _3552 = f_chg_now[6:6];
    assign _3554 = _3552 & _3553;
    assign _3557 = _3554 & _3556;
    assign _3567 = _3557 ? _853 : _3565;
    assign _3548 = _516 == _2721;
    assign _3568 = _3548 ? _3567 : _3551;
    assign _105 = _3568;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3551 <= _812;
        else
            _3551 <= _105;
    end
    assign _3842 = _1958[6:6];
    assign _3844 = _3842 ? _3551 : _812;
    assign _3585 = _3572 + _853;
    assign _3581 = _3572 == _3074;
    assign _3582 = ~ _3581;
    assign _3579 = _1958[7:7];
    assign _3583 = _3579 & _3582;
    assign _3586 = _3583 ? _3585 : _3572;
    assign _3576 = _1958[7:7];
    assign _3577 = ~ _3576;
    assign _3574 = f_changed[7:7];
    assign _3573 = f_chg_now[7:7];
    assign _3575 = _3573 & _3574;
    assign _3578 = _3575 & _3577;
    assign _3588 = _3578 ? _853 : _3586;
    assign _3569 = _516 == _2721;
    assign _3589 = _3569 ? _3588 : _3572;
    assign _106 = _3589;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3572 <= _812;
        else
            _3572 <= _106;
    end
    assign _3839 = _1958[7:7];
    assign _3841 = _3839 ? _3572 : _812;
    assign _3845 = _3833 ? _3844 : _3841;
    assign _3853 = _3832 ? _3852 : _3845;
    assign _3869 = _3829 ? _3868 : _3853;
    assign _3834 = _1987[7:7];
    assign _3833 = _1987[6:6];
    assign _3835 = _3833 | _3834;
    assign _3831 = _1987[5:5];
    assign _3830 = _1987[4:4];
    assign _3832 = _3830 | _3831;
    assign _3836 = _3832 | _3835;
    assign _3827 = _1987[3:3];
    assign _3826 = _1987[2:2];
    assign _3828 = _3826 | _3827;
    assign _3824 = _1987[1:1];
    assign _3823 = _1987[0:0];
    assign _3825 = _3823 | _3824;
    assign _3829 = _3825 | _3828;
    assign _3837 = _3829 | _3836;
    assign _3870 = _3837 ? _3869 : _812;
    assign _3607 = _3594 + _853;
    assign _3603 = _3594 == _3074;
    assign _3604 = ~ _3603;
    assign _3601 = f_changed[0:0];
    assign _3605 = _3601 & _3604;
    assign _3608 = _3605 ? _3607 : _3594;
    assign _3598 = f_changed[0:0];
    assign _3599 = ~ _3598;
    assign _3597 = f_chg_now[0:0];
    assign _3600 = _3597 & _3599;
    assign _3610 = _3600 ? _853 : _3608;
    assign _3591 = _516 == _3342;
    assign _3596 = _3591 ? _812 : _3594;
    assign _3590 = _516 == _2721;
    assign _3611 = _3590 ? _3610 : _3596;
    assign _107 = _3611;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3594 <= _812;
        else
            _3594 <= _107;
    end
    assign _3812 = f_watch[0:0];
    assign _3811 = f_changed[0:0];
    assign _3813 = _3811 & _3812;
    assign _3815 = _3813 ? _3594 : _812;
    assign _3629 = _3616 + _853;
    assign _3625 = _3616 == _3074;
    assign _3626 = ~ _3625;
    assign _3623 = f_changed[1:1];
    assign _3627 = _3623 & _3626;
    assign _3630 = _3627 ? _3629 : _3616;
    assign _3620 = f_changed[1:1];
    assign _3621 = ~ _3620;
    assign _3619 = f_chg_now[1:1];
    assign _3622 = _3619 & _3621;
    assign _3632 = _3622 ? _853 : _3630;
    assign _3613 = _516 == _3342;
    assign _3618 = _3613 ? _812 : _3616;
    assign _3612 = _516 == _2721;
    assign _3633 = _3612 ? _3632 : _3618;
    assign _108 = _3633;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3616 <= _812;
        else
            _3616 <= _108;
    end
    assign _3807 = f_watch[1:1];
    assign _3806 = f_changed[1:1];
    assign _3808 = _3806 & _3807;
    assign _3810 = _3808 ? _3616 : _812;
    assign _3816 = _3810 < _3815;
    assign _3817 = _3816 ? _3815 : _3810;
    assign _3651 = _3638 + _853;
    assign _3647 = _3638 == _3074;
    assign _3648 = ~ _3647;
    assign _3645 = f_changed[2:2];
    assign _3649 = _3645 & _3648;
    assign _3652 = _3649 ? _3651 : _3638;
    assign _3642 = f_changed[2:2];
    assign _3643 = ~ _3642;
    assign _3641 = f_chg_now[2:2];
    assign _3644 = _3641 & _3643;
    assign _3654 = _3644 ? _853 : _3652;
    assign _3635 = _516 == _3342;
    assign _3640 = _3635 ? _812 : _3638;
    assign _3634 = _516 == _2721;
    assign _3655 = _3634 ? _3654 : _3640;
    assign _109 = _3655;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3638 <= _812;
        else
            _3638 <= _109;
    end
    assign _3800 = f_watch[2:2];
    assign _3799 = f_changed[2:2];
    assign _3801 = _3799 & _3800;
    assign _3803 = _3801 ? _3638 : _812;
    assign _3673 = _3660 + _853;
    assign _3669 = _3660 == _3074;
    assign _3670 = ~ _3669;
    assign _3667 = f_changed[3:3];
    assign _3671 = _3667 & _3670;
    assign _3674 = _3671 ? _3673 : _3660;
    assign _3664 = f_changed[3:3];
    assign _3665 = ~ _3664;
    assign _3663 = f_chg_now[3:3];
    assign _3666 = _3663 & _3665;
    assign _3676 = _3666 ? _853 : _3674;
    assign _3657 = _516 == _3342;
    assign _3662 = _3657 ? _812 : _3660;
    assign _3656 = _516 == _2721;
    assign _3677 = _3656 ? _3676 : _3662;
    assign _110 = _3677;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3660 <= _812;
        else
            _3660 <= _110;
    end
    assign _3795 = f_watch[3:3];
    assign _3794 = f_changed[3:3];
    assign _3796 = _3794 & _3795;
    assign _3798 = _3796 ? _3660 : _812;
    assign _3804 = _3798 < _3803;
    assign _3805 = _3804 ? _3803 : _3798;
    assign _3818 = _3805 < _3817;
    assign _3819 = _3818 ? _3817 : _3805;
    assign _3695 = _3682 + _853;
    assign _3691 = _3682 == _3074;
    assign _3692 = ~ _3691;
    assign _3689 = f_changed[4:4];
    assign _3693 = _3689 & _3692;
    assign _3696 = _3693 ? _3695 : _3682;
    assign _3686 = f_changed[4:4];
    assign _3687 = ~ _3686;
    assign _3685 = f_chg_now[4:4];
    assign _3688 = _3685 & _3687;
    assign _3698 = _3688 ? _853 : _3696;
    assign _3679 = _516 == _3342;
    assign _3684 = _3679 ? _812 : _3682;
    assign _3678 = _516 == _2721;
    assign _3699 = _3678 ? _3698 : _3684;
    assign _111 = _3699;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3682 <= _812;
        else
            _3682 <= _111;
    end
    assign _3786 = f_watch[4:4];
    assign _3785 = f_changed[4:4];
    assign _3787 = _3785 & _3786;
    assign _3789 = _3787 ? _3682 : _812;
    assign _3717 = _3704 + _853;
    assign _3713 = _3704 == _3074;
    assign _3714 = ~ _3713;
    assign _3711 = f_changed[5:5];
    assign _3715 = _3711 & _3714;
    assign _3718 = _3715 ? _3717 : _3704;
    assign _3708 = f_changed[5:5];
    assign _3709 = ~ _3708;
    assign _3707 = f_chg_now[5:5];
    assign _3710 = _3707 & _3709;
    assign _3720 = _3710 ? _853 : _3718;
    assign _3701 = _516 == _3342;
    assign _3706 = _3701 ? _812 : _3704;
    assign _3700 = _516 == _2721;
    assign _3721 = _3700 ? _3720 : _3706;
    assign _112 = _3721;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3704 <= _812;
        else
            _3704 <= _112;
    end
    assign _3781 = f_watch[5:5];
    assign _3780 = f_changed[5:5];
    assign _3782 = _3780 & _3781;
    assign _3784 = _3782 ? _3704 : _812;
    assign _3790 = _3784 < _3789;
    assign _3791 = _3790 ? _3789 : _3784;
    assign _3739 = _3726 + _853;
    assign _3735 = _3726 == _3074;
    assign _3736 = ~ _3735;
    assign _3733 = f_changed[6:6];
    assign _3737 = _3733 & _3736;
    assign _3740 = _3737 ? _3739 : _3726;
    assign _3730 = f_changed[6:6];
    assign _3731 = ~ _3730;
    assign _3729 = f_chg_now[6:6];
    assign _3732 = _3729 & _3731;
    assign _3742 = _3732 ? _853 : _3740;
    assign _3723 = _516 == _3342;
    assign _3728 = _3723 ? _812 : _3726;
    assign _3722 = _516 == _2721;
    assign _3743 = _3722 ? _3742 : _3728;
    assign _113 = _3743;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3726 <= _812;
        else
            _3726 <= _113;
    end
    assign _3774 = f_watch[6:6];
    assign _3773 = f_changed[6:6];
    assign _3775 = _3773 & _3774;
    assign _3777 = _3775 ? _3726 : _812;
    assign _3761 = _3748 + _853;
    assign _3757 = _3748 == _3074;
    assign _3758 = ~ _3757;
    assign _3755 = f_changed[7:7];
    assign _3759 = _3755 & _3758;
    assign _3762 = _3759 ? _3761 : _3748;
    assign _3752 = f_changed[7:7];
    assign _3753 = ~ _3752;
    assign _3751 = f_chg_now[7:7];
    assign _3754 = _3751 & _3753;
    assign _3764 = _3754 ? _853 : _3762;
    assign _3745 = _516 == _3342;
    assign _3750 = _3745 ? _812 : _3748;
    assign _3744 = _516 == _2721;
    assign _3765 = _3744 ? _3764 : _3750;
    assign _114 = _3765;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3748 <= _812;
        else
            _3748 <= _114;
    end
    assign _3769 = f_watch[7:7];
    assign _3768 = f_changed[7:7];
    assign _3770 = _3768 & _3769;
    assign _3772 = _3770 ? _3748 : _812;
    assign _3778 = _3772 < _3777;
    assign _3779 = _3778 ? _3777 : _3772;
    assign _3792 = _3779 < _3791;
    assign _3793 = _3792 ? _3791 : _3779;
    assign _3820 = _3793 < _3819;
    assign _3821 = _3820 ? _3819 : _3793;
    assign _3822 = f_unexp_now ? _3821 : _812;
    assign _3871 = f_amb_now ? _3870 : _3822;
    assign _3766 = ts_reg[2:0];
    assign _3872 = _3766 < _3871;
    assign _3875 = _3872 ? ts_hi_m1 : _3873;
    assign _3877 = { _3875,
                     _3876 };
    assign _3878 = { _3877,
                     _1391,
                     _2770,
                     f_pins_s };
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3881 <= _3943;
        else
            _3881 <= _3878;
    end
    assign _115 = _3881;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3905 <= _3943;
        else
            if (_3904)
                _3905 <= _115;
    end
    assign _3898 = _3896 + _853;
    assign _3887 = 4'b0001;
    assign _3888 = _116 + _3887;
    assign _3886 = _116 - _3887;
    assign _3889 = _3402 ? _3888 : _3886;
    assign _2561 = 4'b1000;
    assign _2562 = _116 == _2561;
    assign _3401 = ~ _2562;
    assign _3402 = _331 & _3401;
    assign _3884 = _3402 ^ _3883;
    assign _3890 = _3884 ? _3889 : _116;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3893 <= _2684;
        else
            _3893 <= _3890;
    end
    assign _116 = _3893;
    assign _3249 = _116 == _2684;
    assign _3882 = ~ _3249;
    assign _118 = host_vlog_pop;
    assign _3883 = _118 & _3882;
    assign _3899 = _3883 ? _3898 : _3896;
    assign _119 = _3899;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3896 <= _812;
        else
            _3896 <= _119;
    end
    always @* begin
        case (_3896)
        0:
            _3948 = _3905;
        1:
            _3948 = _3911;
        2:
            _3948 = _3917;
        3:
            _3948 = _3923;
        4:
            _3948 = _3929;
        5:
            _3948 = _3935;
        6:
            _3948 = _3941;
        default:
            _3948 = _3947;
        endcase
    end
    assign _4160 = 5'b11111;
    assign _4161 = _122 == _4160;
    assign _4162 = _3954 & _4161;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4163 <= _583;
        else
            if (_4162)
                _4163 <= _334;
    end
    assign _4154 = 5'b11110;
    assign _4155 = _122 == _4154;
    assign _4156 = _3954 & _4155;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4157 <= _583;
        else
            if (_4156)
                _4157 <= _334;
    end
    assign _4148 = 5'b11101;
    assign _4149 = _122 == _4148;
    assign _4150 = _3954 & _4149;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4151 <= _583;
        else
            if (_4150)
                _4151 <= _334;
    end
    assign _4142 = 5'b11100;
    assign _4143 = _122 == _4142;
    assign _4144 = _3954 & _4143;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4145 <= _583;
        else
            if (_4144)
                _4145 <= _334;
    end
    assign _4136 = 5'b11011;
    assign _4137 = _122 == _4136;
    assign _4138 = _3954 & _4137;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4139 <= _583;
        else
            if (_4138)
                _4139 <= _334;
    end
    assign _4130 = 5'b11010;
    assign _4131 = _122 == _4130;
    assign _4132 = _3954 & _4131;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4133 <= _583;
        else
            if (_4132)
                _4133 <= _334;
    end
    assign _4124 = 5'b11001;
    assign _4125 = _122 == _4124;
    assign _4126 = _3954 & _4125;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4127 <= _583;
        else
            if (_4126)
                _4127 <= _334;
    end
    assign _4118 = 5'b11000;
    assign _4119 = _122 == _4118;
    assign _4120 = _3954 & _4119;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4121 <= _583;
        else
            if (_4120)
                _4121 <= _334;
    end
    assign _4112 = 5'b10111;
    assign _4113 = _122 == _4112;
    assign _4114 = _3954 & _4113;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4115 <= _583;
        else
            if (_4114)
                _4115 <= _334;
    end
    assign _4106 = 5'b10110;
    assign _4107 = _122 == _4106;
    assign _4108 = _3954 & _4107;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4109 <= _583;
        else
            if (_4108)
                _4109 <= _334;
    end
    assign _4100 = 5'b10101;
    assign _4101 = _122 == _4100;
    assign _4102 = _3954 & _4101;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4103 <= _583;
        else
            if (_4102)
                _4103 <= _334;
    end
    assign _4094 = 5'b10100;
    assign _4095 = _122 == _4094;
    assign _4096 = _3954 & _4095;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4097 <= _583;
        else
            if (_4096)
                _4097 <= _334;
    end
    assign _4088 = 5'b10011;
    assign _4089 = _122 == _4088;
    assign _4090 = _3954 & _4089;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4091 <= _583;
        else
            if (_4090)
                _4091 <= _334;
    end
    assign _4082 = 5'b10010;
    assign _4083 = _122 == _4082;
    assign _4084 = _3954 & _4083;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4085 <= _583;
        else
            if (_4084)
                _4085 <= _334;
    end
    assign _4076 = 5'b10001;
    assign _4077 = _122 == _4076;
    assign _4078 = _3954 & _4077;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4079 <= _583;
        else
            if (_4078)
                _4079 <= _334;
    end
    assign _4070 = 5'b10000;
    assign _4071 = _122 == _4070;
    assign _4072 = _3954 & _4071;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4073 <= _583;
        else
            if (_4072)
                _4073 <= _334;
    end
    assign _4064 = 5'b01111;
    assign _4065 = _122 == _4064;
    assign _4066 = _3954 & _4065;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4067 <= _583;
        else
            if (_4066)
                _4067 <= _334;
    end
    assign _4058 = 5'b01110;
    assign _4059 = _122 == _4058;
    assign _4060 = _3954 & _4059;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4061 <= _583;
        else
            if (_4060)
                _4061 <= _334;
    end
    assign _4052 = 5'b01101;
    assign _4053 = _122 == _4052;
    assign _4054 = _3954 & _4053;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4055 <= _583;
        else
            if (_4054)
                _4055 <= _334;
    end
    assign _4046 = 5'b01100;
    assign _4047 = _122 == _4046;
    assign _4048 = _3954 & _4047;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4049 <= _583;
        else
            if (_4048)
                _4049 <= _334;
    end
    assign _4040 = 5'b01011;
    assign _4041 = _122 == _4040;
    assign _4042 = _3954 & _4041;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4043 <= _583;
        else
            if (_4042)
                _4043 <= _334;
    end
    assign _4034 = 5'b01010;
    assign _4035 = _122 == _4034;
    assign _4036 = _3954 & _4035;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4037 <= _583;
        else
            if (_4036)
                _4037 <= _334;
    end
    assign _4028 = 5'b01001;
    assign _4029 = _122 == _4028;
    assign _4030 = _3954 & _4029;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4031 <= _583;
        else
            if (_4030)
                _4031 <= _334;
    end
    assign _4022 = 5'b01000;
    assign _4023 = _122 == _4022;
    assign _4024 = _3954 & _4023;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4025 <= _583;
        else
            if (_4024)
                _4025 <= _334;
    end
    assign _4016 = 5'b00111;
    assign _4017 = _122 == _4016;
    assign _4018 = _3954 & _4017;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4019 <= _583;
        else
            if (_4018)
                _4019 <= _334;
    end
    assign _4010 = 5'b00110;
    assign _4011 = _122 == _4010;
    assign _4012 = _3954 & _4011;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4013 <= _583;
        else
            if (_4012)
                _4013 <= _334;
    end
    assign _4004 = 5'b00101;
    assign _4005 = _122 == _4004;
    assign _4006 = _3954 & _4005;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4007 <= _583;
        else
            if (_4006)
                _4007 <= _334;
    end
    assign _3998 = 5'b00100;
    assign _3999 = _122 == _3998;
    assign _4000 = _3954 & _3999;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4001 <= _583;
        else
            if (_4000)
                _4001 <= _334;
    end
    assign _3992 = 5'b00011;
    assign _3993 = _122 == _3992;
    assign _3994 = _3954 & _3993;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3995 <= _583;
        else
            if (_3994)
                _3995 <= _334;
    end
    assign _3986 = 5'b00010;
    assign _3987 = _122 == _3986;
    assign _3988 = _3954 & _3987;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3989 <= _583;
        else
            if (_3988)
                _3989 <= _334;
    end
    assign _3981 = _122 == _3238;
    assign _3982 = _3954 & _3981;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3983 <= _583;
        else
            if (_3982)
                _3983 <= _334;
    end
    assign _3961 = f_rx_rc[4:0];
    assign _3962 = _3960 + _3961;
    assign _3956 = _122 + _3238;
    assign _3957 = _3954 ? _3956 : _122;
    assign _3963 = _332 ? _3962 : _3957;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3966 <= _3236;
        else
            _3966 <= _3963;
    end
    assign _122 = _3966;
    assign _3975 = _122 == _3236;
    assign _3976 = _3954 & _3975;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3977 <= _583;
        else
            if (_3976)
                _3977 <= _334;
    end
    assign _3970 = _3960 + _3238;
    assign _3971 = _3968 ? _3970 : _3960;
    assign _123 = _3971;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3960 <= _3236;
        else
            _3960 <= _123;
    end
    always @* begin
        case (_3960)
        0:
            _4164 = _3977;
        1:
            _4164 = _3983;
        2:
            _4164 = _3989;
        3:
            _4164 = _3995;
        4:
            _4164 = _4001;
        5:
            _4164 = _4007;
        6:
            _4164 = _4013;
        7:
            _4164 = _4019;
        8:
            _4164 = _4025;
        9:
            _4164 = _4031;
        10:
            _4164 = _4037;
        11:
            _4164 = _4043;
        12:
            _4164 = _4049;
        13:
            _4164 = _4055;
        14:
            _4164 = _4061;
        15:
            _4164 = _4067;
        16:
            _4164 = _4073;
        17:
            _4164 = _4079;
        18:
            _4164 = _4085;
        19:
            _4164 = _4091;
        20:
            _4164 = _4097;
        21:
            _4164 = _4103;
        22:
            _4164 = _4109;
        23:
            _4164 = _4115;
        24:
            _4164 = _4121;
        25:
            _4164 = _4127;
        26:
            _4164 = _4133;
        27:
            _4164 = _4139;
        28:
            _4164 = _4145;
        29:
            _4164 = _4151;
        30:
            _4164 = _4157;
        default:
            _4164 = _4163;
        endcase
    end
    assign _4165 = 32'b00000000000000000000000000000001;
    assign _4166 = ts_reg + _4165;
    assign _127 = _4166;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            ts_reg <= _2766;
        else
            ts_reg <= _127;
    end
    assign _2772 = 2'b00;
    assign _2768 = { _2751,
                     f_unexp_now };
    assign _2770 = f_amb_now ? _2772 : _2768;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2773 <= _2772;
        else
            _2773 <= _2770;
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2763 <= _556;
        else
            _2763 <= f_viol_now;
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2776 <= _2772;
        else
            _2776 <= f_winner;
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2737 <= _556;
        else
            _2737 <= _2499;
    end
    assign _4167 = _1496[60:60];
    assign _4168 = f_in_eval & _4167;
    assign _4169 = ~ _518;
    assign _4241 = _140 & _2682;
    assign _4242 = ~ _4241;
    assign _4191 = _1503[23:16];
    assign _4190 = _1496[23:16];
    assign _4192 = _1393 ? _4191 : _4190;
    assign _4188 = _1981[86:79];
    assign _4187 = _1975[86:79];
    assign _4186 = _1969[86:79];
    assign _4185 = _1422[86:79];
    always @* begin
        case (f_winner)
        0:
            _4189 = _4185;
        1:
            _4189 = _4186;
        2:
            _4189 = _4187;
        default:
            _4189 = _4188;
        endcase
    end
    assign _4193 = f_entry_now ? _4192 : _4189;
    assign _4194 = _4193 & f_a_mask;
    assign _4183 = ~ f_a_mask;
    assign _4184 = f_poe & _4183;
    assign _4195 = _4184 | _4194;
    assign _4235 = _4195 | _4234;
    assign _4236 = _4173 ? _4235 : f_poe;
    assign _4238 = _481 ? _583 : _4236;
    assign _4240 = _510 ? _583 : _4238;
    assign _137 = _4240;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_poe <= _583;
        else
            f_poe <= _137;
    end
    assign _4243 = f_poe & _4242;
    assign _140 = host_open_drain;
    assign _6922 = ~ _140;
    assign _2680 = f_lane1_out & _2674;
    assign _2679 = ~ f_lane1_out;
    assign _2677 = ~ f_lane0_out;
    assign _2678 = _2677 & _2674;
    assign _2676 = f_lane0_out & _2674;
    assign _2675 = ~ f_lane0_out;
    assign _2674 = f_pout[0:0];
    assign _2673 = _491[2:0];
    always @* begin
        case (_2673)
        0:
            _2681 = _2674;
        1:
            _2681 = f_lane0_out;
        2:
            _2681 = _2675;
        3:
            _2681 = _2676;
        4:
            _2681 = _2678;
        5:
            _2681 = f_lane1_out;
        6:
            _2681 = _2679;
        default:
            _2681 = _2680;
        endcase
    end
    assign _2671 = f_lane1_out & _2665;
    assign _2670 = ~ f_lane1_out;
    assign _2668 = ~ f_lane0_out;
    assign _2669 = _2668 & _2665;
    assign _2667 = f_lane0_out & _2665;
    assign _2666 = ~ f_lane0_out;
    assign _2665 = f_pout[1:1];
    assign _2664 = _491[5:3];
    always @* begin
        case (_2664)
        0:
            _2672 = _2665;
        1:
            _2672 = f_lane0_out;
        2:
            _2672 = _2666;
        3:
            _2672 = _2667;
        4:
            _2672 = _2669;
        5:
            _2672 = f_lane1_out;
        6:
            _2672 = _2670;
        default:
            _2672 = _2671;
        endcase
    end
    assign _2662 = f_lane1_out & _2656;
    assign _2661 = ~ f_lane1_out;
    assign _2659 = ~ f_lane0_out;
    assign _2660 = _2659 & _2656;
    assign _2658 = f_lane0_out & _2656;
    assign _2657 = ~ f_lane0_out;
    assign _2656 = f_pout[2:2];
    assign _2655 = _491[8:6];
    always @* begin
        case (_2655)
        0:
            _2663 = _2656;
        1:
            _2663 = f_lane0_out;
        2:
            _2663 = _2657;
        3:
            _2663 = _2658;
        4:
            _2663 = _2660;
        5:
            _2663 = f_lane1_out;
        6:
            _2663 = _2661;
        default:
            _2663 = _2662;
        endcase
    end
    assign _2653 = f_lane1_out & _2647;
    assign _2652 = ~ f_lane1_out;
    assign _2650 = ~ f_lane0_out;
    assign _2651 = _2650 & _2647;
    assign _2649 = f_lane0_out & _2647;
    assign _2648 = ~ f_lane0_out;
    assign _2647 = f_pout[3:3];
    assign _2646 = _491[11:9];
    always @* begin
        case (_2646)
        0:
            _2654 = _2647;
        1:
            _2654 = f_lane0_out;
        2:
            _2654 = _2648;
        3:
            _2654 = _2649;
        4:
            _2654 = _2651;
        5:
            _2654 = f_lane1_out;
        6:
            _2654 = _2652;
        default:
            _2654 = _2653;
        endcase
    end
    assign _2644 = f_lane1_out & _2638;
    assign _2643 = ~ f_lane1_out;
    assign _2641 = ~ f_lane0_out;
    assign _2642 = _2641 & _2638;
    assign _2640 = f_lane0_out & _2638;
    assign _2639 = ~ f_lane0_out;
    assign _2638 = f_pout[4:4];
    assign _2637 = _491[14:12];
    always @* begin
        case (_2637)
        0:
            _2645 = _2638;
        1:
            _2645 = f_lane0_out;
        2:
            _2645 = _2639;
        3:
            _2645 = _2640;
        4:
            _2645 = _2642;
        5:
            _2645 = f_lane1_out;
        6:
            _2645 = _2643;
        default:
            _2645 = _2644;
        endcase
    end
    assign _2635 = f_lane1_out & _2629;
    assign _2634 = ~ f_lane1_out;
    assign _2632 = ~ f_lane0_out;
    assign _2633 = _2632 & _2629;
    assign _2631 = f_lane0_out & _2629;
    assign _2630 = ~ f_lane0_out;
    assign _2629 = f_pout[5:5];
    assign _2628 = _491[17:15];
    always @* begin
        case (_2628)
        0:
            _2636 = _2629;
        1:
            _2636 = f_lane0_out;
        2:
            _2636 = _2630;
        3:
            _2636 = _2631;
        4:
            _2636 = _2633;
        5:
            _2636 = f_lane1_out;
        6:
            _2636 = _2634;
        default:
            _2636 = _2635;
        endcase
    end
    assign _2626 = f_lane1_out & _2620;
    assign _2625 = ~ f_lane1_out;
    assign _2623 = ~ f_lane0_out;
    assign _2624 = _2623 & _2620;
    assign _2622 = f_lane0_out & _2620;
    assign _2621 = ~ f_lane0_out;
    assign _2620 = f_pout[6:6];
    assign _2619 = _491[20:18];
    always @* begin
        case (_2619)
        0:
            _2627 = _2620;
        1:
            _2627 = f_lane0_out;
        2:
            _2627 = _2621;
        3:
            _2627 = _2622;
        4:
            _2627 = _2624;
        5:
            _2627 = f_lane1_out;
        6:
            _2627 = _2625;
        default:
            _2627 = _2626;
        endcase
    end
    assign _2617 = f_lane1_out & _2611;
    assign _2616 = ~ f_lane1_out;
    assign _2614 = ~ f_lane0_out;
    assign _2615 = _2614 & _2611;
    assign _2613 = f_lane0_out & _2611;
    assign _2612 = ~ f_lane0_out;
    assign _6913 = _6912[3:0];
    assign _6915 = { _6913,
                     _2684 };
    assign _6909 = _6908[5:0];
    assign _6911 = { _6909,
                     _2772 };
    assign _6905 = f_tx_sr[6:0];
    assign _6907 = { _6905,
                     _556 };
    assign _6904 = f_w_tx_pin[0:0];
    assign _6908 = _6904 ? _6907 : f_tx_sr;
    assign _6903 = f_w_tx_pin[1:1];
    assign _6912 = _6903 ? _6911 : _6908;
    assign _6902 = f_w_tx_pin[2:2];
    assign _6916 = _6902 ? _6915 : _6912;
    assign _6917 = _6916 & _4234;
    assign _4230 = _4229[3:0];
    assign _4232 = { _4230,
                     _2684 };
    assign _4226 = _4225[5:0];
    assign _4228 = { _4226,
                     _2772 };
    assign _4222 = _4221[6:0];
    assign _4224 = { _4222,
                     _556 };
    assign _4219 = 8'b00001111;
    assign _4218 = 8'b00000011;
    always @* begin
        case (_4216)
        0:
            _4221 = _1240;
        1:
            _4221 = _4218;
        2:
            _4221 = _4219;
        default:
            _4221 = _1236;
        endcase
    end
    assign _4211 = f_w_tx_pin[0:0];
    assign _4225 = _4211 ? _4224 : _4221;
    assign _4210 = f_w_tx_pin[1:1];
    assign _4229 = _4210 ? _4228 : _4225;
    assign _4209 = f_w_tx_pin[2:2];
    assign _4233 = _4209 ? _4232 : _4229;
    assign _4196 = ~ f_entry_now;
    assign f_a_tx_en = _4196 & _4201;
    assign _4234 = f_a_tx_en ? _4233 : _583;
    assign _6900 = ~ _4234;
    assign _6895 = _1503[15:8];
    assign _6894 = _1496[15:8];
    assign _6896 = _1393 ? _6895 : _6894;
    assign _6892 = _1981[78:71];
    assign _6891 = _1975[78:71];
    assign _6890 = _1969[78:71];
    assign _6889 = _1422[78:71];
    always @* begin
        case (f_winner)
        0:
            _6893 = _6889;
        1:
            _6893 = _6890;
        2:
            _6893 = _6891;
        default:
            _6893 = _6892;
        endcase
    end
    assign _6897 = f_entry_now ? _6896 : _6893;
    assign _6898 = _6897 & f_a_mask;
    assign _4180 = _1503[7:0];
    assign _4179 = _1496[7:0];
    assign _4181 = _1393 ? _4180 : _4179;
    assign _4177 = _1981[70:63];
    assign _4176 = _1975[70:63];
    assign _4175 = _1969[70:63];
    assign _4174 = _1422[70:63];
    always @* begin
        case (f_winner)
        0:
            _4178 = _4174;
        1:
            _4178 = _4175;
        2:
            _4178 = _4176;
        default:
            _4178 = _4177;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4181 : _4178;
    assign _6887 = ~ f_a_mask;
    assign _6888 = f_pout & _6887;
    assign _6899 = _6888 | _6898;
    assign _6901 = _6899 & _6900;
    assign _6918 = _6901 | _6917;
    assign _4171 = _1910 == _2772;
    assign f_drive = _4171 | _1912;
    assign _4173 = f_act_en & f_drive;
    assign _6919 = _4173 ? _6918 : f_pout;
    assign _142 = host_cover_en;
    assign _144 = host_trace_en;
    assign _508 = _144 & _142;
    assign _509 = ~ _508;
    assign _504 = { gnd,
                    _466 };
    assign _505 = _504 < _502;
    assign _499 = { gnd,
                    _152 };
    assign _503 = _499 < _502;
    assign _506 = _503 & _505;
    assign _146 = host_crc_expect;
    assign _6880 = 32'b11111111111111111111111111111111;
    assign _4358 = 32'b11101101101110001000001100100000;
    assign _4356 = _4350[31:1];
    assign _4357 = { _556,
                     _4356 };
    assign _4359 = _4357 ^ _4358;
    assign _4353 = _4350[31:1];
    assign _4354 = { _556,
                     _4353 };
    assign _4346 = _4340[31:1];
    assign _4347 = { _556,
                     _4346 };
    assign _4349 = _4347 ^ _4358;
    assign _4343 = _4340[31:1];
    assign _4344 = { _556,
                     _4343 };
    assign _4336 = _4330[31:1];
    assign _4337 = { _556,
                     _4336 };
    assign _4339 = _4337 ^ _4358;
    assign _4333 = _4330[31:1];
    assign _4334 = { _556,
                     _4333 };
    assign _4326 = _4320[31:1];
    assign _4327 = { _556,
                     _4326 };
    assign _4329 = _4327 ^ _4358;
    assign _4323 = _4320[31:1];
    assign _4324 = { _556,
                     _4323 };
    assign _4316 = _4310[31:1];
    assign _4317 = { _556,
                     _4316 };
    assign _4319 = _4317 ^ _4358;
    assign _4313 = _4310[31:1];
    assign _4314 = { _556,
                     _4313 };
    assign _4306 = _4300[31:1];
    assign _4307 = { _556,
                     _4306 };
    assign _4309 = _4307 ^ _4358;
    assign _4303 = _4300[31:1];
    assign _4304 = { _556,
                     _4303 };
    assign _4296 = _4290[31:1];
    assign _4297 = { _556,
                     _4296 };
    assign _4299 = _4297 ^ _4358;
    assign _4293 = _4290[31:1];
    assign _4294 = { _556,
                     _4293 };
    assign _4286 = _4280[31:1];
    assign _4287 = { _556,
                     _4286 };
    assign _4289 = _4287 ^ _4358;
    assign _4283 = _4280[31:1];
    assign _4284 = { _556,
                     _4283 };
    assign _4277 = _282[127:120];
    assign _4276 = _282[119:112];
    assign _4275 = _282[111:104];
    assign _4274 = _282[103:96];
    assign _4273 = _282[95:88];
    assign _4272 = _282[87:80];
    assign _4271 = _282[79:72];
    assign _4270 = _282[71:64];
    assign _4269 = _282[63:56];
    assign _4268 = _282[55:48];
    assign _4267 = _282[47:40];
    assign _4266 = _282[39:32];
    assign _4265 = _282[31:24];
    assign _4264 = _282[23:16];
    assign _4263 = _282[15:8];
    assign _4262 = _282[7:0];
    assign _4259 = f_sw_cnt[3:0];
    assign _4261 = _4259 - _3887;
    always @* begin
        case (_4261)
        0:
            _4278 = _4262;
        1:
            _4278 = _4263;
        2:
            _4278 = _4264;
        3:
            _4278 = _4265;
        4:
            _4278 = _4266;
        5:
            _4278 = _4267;
        6:
            _4278 = _4268;
        7:
            _4278 = _4269;
        8:
            _4278 = _4270;
        9:
            _4278 = _4271;
        10:
            _4278 = _4272;
        11:
            _4278 = _4273;
        12:
            _4278 = _4274;
        13:
            _4278 = _4275;
        14:
            _4278 = _4276;
        default:
            _4278 = _4277;
        endcase
    end
    assign _4279 = { _3255,
                     _4278 };
    assign _4256 = f_sw_cnt == _3286;
    assign _4257 = ~ _4256;
    assign _4361 = _4257 ? _4360 : _4251;
    assign _4251 = _4246 ? _6880 : _4249;
    assign _4362 = f_sweeping ? _4361 : _4251;
    assign _147 = _4362;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4249 <= _6880;
        else
            _4249 <= _147;
    end
    assign _4280 = _4249 ^ _4279;
    assign _4281 = _4280[0:0];
    assign _4290 = _4281 ? _4289 : _4284;
    assign _4291 = _4290[0:0];
    assign _4300 = _4291 ? _4299 : _4294;
    assign _4301 = _4300[0:0];
    assign _4310 = _4301 ? _4309 : _4304;
    assign _4311 = _4310[0:0];
    assign _4320 = _4311 ? _4319 : _4314;
    assign _4321 = _4320[0:0];
    assign _4330 = _4321 ? _4329 : _4324;
    assign _4331 = _4330[0:0];
    assign _4340 = _4331 ? _4339 : _4334;
    assign _4341 = _4340[0:0];
    assign _4350 = _4341 ? _4349 : _4344;
    assign _4351 = _4350[0:0];
    assign _4360 = _4351 ? _4359 : _4354;
    assign _6881 = _4360 ^ _6880;
    assign f_sw_match = _6881 == _146;
    assign _6883 = f_sw_last ? f_sw_match : _6879;
    assign _6885 = _6867 ? _556 : _6883;
    assign _6874 = f_store_we | _149;
    assign _6875 = _6874 | f_spec_we;
    assign _6877 = _6875 ? _556 : f_image_valid;
    assign _6879 = _4246 ? _556 : _6877;
    assign f_sw_last = f_sw_cnt == _3066;
    assign _6870 = f_sw_last ? _556 : _6863;
    assign _149 = host_crc_expect_we;
    assign _6864 = _488 | _454;
    assign _6865 = _6864 | _149;
    assign _6866 = _6865 | f_spec_we;
    assign _6867 = f_sweeping & _6866;
    assign _6872 = _6867 ? _556 : _6870;
    assign _4245 = ~ f_sweeping;
    assign _6856 = f_entry_now ? _3342 : _516;
    assign _6852 = _6781 ? _2721 : _516;
    assign _6843 = f_policy == _2693;
    assign _6845 = _6843 ? _2772 : _516;
    assign _6842 = f_policy == _3342;
    assign _6847 = _6842 ? _2721 : _6845;
    assign _6841 = f_policy == _2772;
    assign _6849 = _6841 ? _2772 : _6847;
    assign _6850 = f_viol_now ? _6849 : _516;
    assign _2494 = f_chgmask3 & f_multi_eff;
    assign _2496 = _2494 == _583;
    assign _2487 = _2439 == _3268;
    assign _2482 = 16'b0000000000000000;
    assign _2483 = _2439 == _2482;
    assign _2484 = _2483 & _2464;
    assign _2481 = _2351 == _2435;
    assign _2485 = _2481 | _2484;
    assign _2488 = _2350 ? _2487 : _2485;
    assign _2478 = _1939[3:0];
    assign _2480 = _2478 == _2684;
    assign _2489 = _2480 | _2488;
    assign _2476 = _2439 == _3268;
    assign _2472 = _2439 == _2482;
    assign _2473 = _2472 & _2464;
    assign _2470 = _2351 == _2435;
    assign _2474 = _2470 | _2473;
    assign _2477 = _2350 ? _2476 : _2474;
    assign _2468 = _2419 == _3268;
    assign _2463 = { _3286,
                     f_adjage3 };
    assign _2464 = _2348 < _2463;
    assign _2458 = _2419 == _2482;
    assign _2465 = _2458 & _2464;
    assign _2456 = _2351 == _2416;
    assign _2466 = _2456 | _2465;
    assign _2469 = _2350 ? _2468 : _2466;
    assign _2455 = _1981[104:103];
    always @* begin
        case (_2455)
        0:
            _2490 = vdd;
        1:
            _2490 = _2469;
        2:
            _2490 = _2477;
        default:
            _2490 = _2489;
        endcase
    end
    assign _2454 = ~ _1912;
    assign _2491 = _2454 | _2490;
    assign _2439 = _1981[57:42];
    assign _2441 = _2439 == _3268;
    assign _2434 = 17'b00000000000000000;
    assign _2429 = _2361[73:58];
    assign _2427 = _282[73:58];
    assign _2426 = _1411[73:58];
    assign _2424 = f_beat_r == _815;
    assign _2425 = f_in_fetch & _2424;
    assign _2428 = _2425 ? _2427 : _2426;
    assign _2430 = _1465 ? _2429 : _2428;
    assign _2431 = { gnd,
                     _2430 };
    assign _2432 = _2431 + _2412;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2435 <= _2434;
        else
            _2435 <= _2432;
    end
    assign _2436 = _2435 < _2351;
    assign _2437 = ~ _2436;
    assign _2419 = _1981[41:26];
    assign _2421 = _2419 == _2482;
    assign _2365 = 14'b00000000000000;
    assign _2412 = { _2365,
                     _2411 };
    assign _2362 = _2361[57:42];
    assign _2356 = _282[57:42];
    assign _2355 = _1411[57:42];
    assign _2353 = f_beat_r == _815;
    assign _2354 = f_in_fetch & _2353;
    assign _2357 = _2354 ? _2356 : _2355;
    assign _2363 = _1465 ? _2362 : _2357;
    assign _2364 = { gnd,
                     _2363 };
    assign _2413 = _2364 + _2412;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2416 <= _2434;
        else
            _2416 <= _2413;
    end
    assign _2351 = { gnd,
                     _2348 };
    assign _2417 = _2351 < _2416;
    assign _2418 = ~ _2417;
    assign _2422 = _2418 | _2421;
    assign _2438 = _2422 & _2437;
    assign _2347 = _1981[25:24];
    always @* begin
        case (_2347)
        0:
            _2348 = f_clk0;
        1:
            _2348 = _1455;
        2:
            _2348 = _1458;
        default:
            _2348 = _1458;
        endcase
    end
    assign _2350 = _2348 == _3268;
    assign _2442 = _2350 ? _2441 : _2438;
    assign _2341 = f_changed_all & f_chgmask3;
    assign _2343 = _2341 == _583;
    assign _2344 = ~ _2343;
    assign _2340 = f_chgmask3 == _583;
    assign _2345 = _2340 | _2344;
    assign _2334 = _1981[7:0];
    assign _2332 = _1981[15:8];
    assign _2333 = f_pins_s ^ _2332;
    assign _2335 = _2333 & _2334;
    assign _2337 = _2335 == _583;
    assign _2338 = f_valid3 & _2337;
    assign _2346 = _2338 & _2345;
    assign _2443 = _2346 & _2442;
    assign _2453 = _2443 & _2452;
    assign _2492 = _2453 & _2491;
    assign _2493 = f_in_eval & _2492;
    assign _2497 = _2493 & _2496;
    assign f_fire3 = _2497 & _1996;
    assign _1961 = f_chgmask0 & f_multi_eff;
    assign _1963 = _1961 == _583;
    assign _1949 = _1830 == _3268;
    assign _1945 = _1830 == _2482;
    assign _1946 = _1945 & _1923;
    assign _1943 = _1462 == _1826;
    assign _1947 = _1943 | _1946;
    assign _1950 = _1461 ? _1949 : _1947;
    assign _1940 = _1939[3:0];
    assign _1942 = _1940 == _2684;
    assign _1951 = _1942 | _1950;
    assign _1935 = _1830 == _3268;
    assign _1931 = _1830 == _2482;
    assign _1932 = _1931 & _1923;
    assign _1929 = _1462 == _1826;
    assign _1933 = _1929 | _1932;
    assign _1936 = _1461 ? _1935 : _1933;
    assign _1927 = _1810 == _3268;
    assign _1922 = { _3286,
                     f_adjage0 };
    assign _1923 = _1459 < _1922;
    assign _1917 = _1810 == _2482;
    assign _1924 = _1917 & _1923;
    assign _1915 = _1462 == _1807;
    assign _1925 = _1915 | _1924;
    assign _1928 = _1461 ? _1927 : _1925;
    assign _1914 = _1422[104:103];
    always @* begin
        case (_1914)
        0:
            _1952 = vdd;
        1:
            _1952 = _1928;
        2:
            _1952 = _1936;
        default:
            _1952 = _1951;
        endcase
    end
    assign _1913 = ~ _1912;
    assign _1953 = _1913 | _1952;
    assign _1830 = _1422[57:42];
    assign _1832 = _1830 == _3268;
    assign _1820 = f_shadow0[121:106];
    assign _1818 = _282[121:106];
    assign _1817 = _1420[121:106];
    assign _1815 = f_beat_r == _853;
    assign _1816 = f_in_fetch & _1815;
    assign _1819 = _1816 ? _1818 : _1817;
    assign _1821 = _1465 ? _1820 : _1819;
    assign _1822 = { gnd,
                     _1821 };
    assign _1823 = _1822 + _1803;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1826 <= _2434;
        else
            _1826 <= _1823;
    end
    assign _1827 = _1826 < _1462;
    assign _1828 = ~ _1827;
    assign _1810 = _1422[41:26];
    assign _1812 = _1810 == _2482;
    assign _1803 = { _2365,
                     _1802 };
    assign _1475 = f_shadow0[105:90];
    assign _1470 = _282[105:90];
    assign _1469 = _1420[105:90];
    assign _1467 = f_beat_r == _853;
    assign _1468 = f_in_fetch & _1467;
    assign _1471 = _1468 ? _1470 : _1469;
    assign _1476 = _1465 ? _1475 : _1471;
    assign _1477 = { gnd,
                     _1476 };
    assign _1804 = _1477 + _1803;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1807 <= _2434;
        else
            _1807 <= _1804;
    end
    assign _1462 = { gnd,
                     _1459 };
    assign _1808 = _1462 < _1807;
    assign _1809 = ~ _1808;
    assign _1813 = _1809 | _1812;
    assign _1829 = _1813 & _1828;
    assign _1449 = _1422[25:24];
    always @* begin
        case (_1449)
        0:
            _1459 = f_clk0;
        1:
            _1459 = _1455;
        2:
            _1459 = _1458;
        default:
            _1459 = _1458;
        endcase
    end
    assign _1461 = _1459 == _3268;
    assign _1833 = _1461 ? _1832 : _1829;
    assign _1443 = f_changed_all & f_chgmask0;
    assign _1445 = _1443 == _583;
    assign _1446 = ~ _1445;
    assign _1433 = f_chgmask0 == _583;
    assign _1447 = _1433 | _1446;
    assign _1426 = _1422[7:0];
    assign _1424 = _1422[15:8];
    assign _1425 = f_pins_s ^ _1424;
    assign _1427 = _1425 & _1426;
    assign _1429 = _1427 == _583;
    assign _1410 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6831 = f_beat_r == _815;
    assign _6832 = _6831 ? _282 : _1411;
    assign _6823 = f_beat_r + _853;
    assign _6825 = _1393 ? _812 : _6823;
    assign _6819 = _6781 ? _812 : f_beat_r;
    assign _6814 = f_policy == _3342;
    assign _6816 = _6814 ? _812 : f_beat_r;
    assign _2754 = f_changed_all & f_watch;
    assign _2756 = _2754 == _583;
    assign _2757 = ~ _2756;
    assign _2752 = ~ _2499;
    assign _2753 = f_in_eval & _2752;
    assign f_unexp_now = _2753 & _2757;
    assign _4366 = ~ f_amb_now;
    assign _4367 = _2751 & _4366;
    assign _4369 = _4367 ? _558 : _4365;
    assign _4370 = _2499 ? _4365 : _4369;
    assign _4365 = f_act_en ? _556 : _2749;
    assign _4363 = _516 == _3342;
    assign _4371 = _4363 ? _4370 : _4365;
    assign _150 = _4371;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2749 <= _556;
        else
            _2749 <= _150;
    end
    assign _2750 = ~ _2749;
    assign _6808 = { _3286,
                     _4421 };
    assign _6804 = _1501 & f_tick;
    assign _6803 = 15'b000000000000000;
    assign _6805 = { _6803,
                     _6804 };
    assign _6800 = 16'b0000000000000001;
    assign _6801 = f_clk0 + _6800;
    assign _6797 = f_clk0 == _3268;
    assign _6798 = ~ _6797;
    assign _6799 = f_tick & _6798;
    assign _6802 = _6799 ? _6801 : f_clk0;
    assign _6794 = f_ent_rst[0:0];
    assign _6795 = f_pre_fix & _6794;
    assign _6806 = _6795 ? _6805 : _6802;
    assign _6792 = f_a_rst[0:0];
    assign _1399 = f_pf_got == _3080;
    assign _1403 = _1399 & f_pf_infl;
    assign _1397 = f_pf_got[2:2];
    assign _1404 = _1397 | _1403;
    assign _1392 = f_pf_loc == _1391;
    assign _4561 = _4560 == f_pf_loc;
    assign _4562 = ~ _4561;
    assign _4538 = ~ f_pf_on;
    assign _4563 = _4538 | _4562;
    assign _1390 = 6'b000000;
    assign _152 = host_start_loc;
    assign _2326 = f_chgmask2 & f_multi_eff;
    assign _2328 = _2326 == _583;
    assign _2319 = _2271 == _3268;
    assign _2315 = _2271 == _2482;
    assign _2316 = _2315 & _2296;
    assign _2313 = _2184 == _2267;
    assign _2317 = _2313 | _2316;
    assign _2320 = _2183 ? _2319 : _2317;
    assign _2310 = _1939[3:0];
    assign _2312 = _2310 == _2684;
    assign _2321 = _2312 | _2320;
    assign _2308 = _2271 == _3268;
    assign _2304 = _2271 == _2482;
    assign _2305 = _2304 & _2296;
    assign _2302 = _2184 == _2267;
    assign _2306 = _2302 | _2305;
    assign _2309 = _2183 ? _2308 : _2306;
    assign _2300 = _2251 == _3268;
    assign _2295 = { _3286,
                     f_adjage2 };
    assign _2296 = _2181 < _2295;
    assign _2290 = _2251 == _2482;
    assign _2297 = _2290 & _2296;
    assign _2288 = _2184 == _2248;
    assign _2298 = _2288 | _2297;
    assign _2301 = _2183 ? _2300 : _2298;
    assign _2287 = _1975[104:103];
    always @* begin
        case (_2287)
        0:
            _2322 = vdd;
        1:
            _2322 = _2301;
        2:
            _2322 = _2309;
        default:
            _2322 = _2321;
        endcase
    end
    assign _2286 = ~ _1912;
    assign _2323 = _2286 | _2322;
    assign _2271 = _1975[57:42];
    assign _2273 = _2271 == _3268;
    assign _2261 = f_shadow2[89:74];
    assign _2259 = _282[89:74];
    assign _2258 = _1414[89:74];
    assign _2256 = f_beat_r == _3080;
    assign _2257 = f_in_fetch & _2256;
    assign _2260 = _2257 ? _2259 : _2258;
    assign _2262 = _1465 ? _2261 : _2260;
    assign _2263 = { gnd,
                     _2262 };
    assign _2264 = _2263 + _2244;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2267 <= _2434;
        else
            _2267 <= _2264;
    end
    assign _2268 = _2267 < _2184;
    assign _2269 = ~ _2268;
    assign _2251 = _1975[41:26];
    assign _2253 = _2251 == _2482;
    assign _2244 = { _2365,
                     _2243 };
    assign _2194 = f_shadow2[73:58];
    assign _2189 = _282[73:58];
    assign _2188 = _1414[73:58];
    assign _2186 = f_beat_r == _3080;
    assign _2187 = f_in_fetch & _2186;
    assign _2190 = _2187 ? _2189 : _2188;
    assign _2195 = _1465 ? _2194 : _2190;
    assign _2196 = { gnd,
                     _2195 };
    assign _2245 = _2196 + _2244;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2248 <= _2434;
        else
            _2248 <= _2245;
    end
    assign _2184 = { gnd,
                     _2181 };
    assign _2249 = _2184 < _2248;
    assign _2250 = ~ _2249;
    assign _2254 = _2250 | _2253;
    assign _2270 = _2254 & _2269;
    assign _2180 = _1975[25:24];
    always @* begin
        case (_2180)
        0:
            _2181 = f_clk0;
        1:
            _2181 = _1455;
        2:
            _2181 = _1458;
        default:
            _2181 = _1458;
        endcase
    end
    assign _2183 = _2181 == _3268;
    assign _2274 = _2183 ? _2273 : _2270;
    assign _2174 = f_changed_all & f_chgmask2;
    assign _2176 = _2174 == _583;
    assign _2177 = ~ _2176;
    assign _2173 = f_chgmask2 == _583;
    assign _2178 = _2173 | _2177;
    assign _2167 = _1975[7:0];
    assign _2165 = _1975[15:8];
    assign _2166 = f_pins_s ^ _2165;
    assign _2168 = _2166 & _2167;
    assign _2170 = _2168 == _583;
    assign _2171 = f_valid2 & _2170;
    assign _2179 = _2171 & _2178;
    assign _2275 = _2179 & _2274;
    assign _2285 = _2275 & _2284;
    assign _2324 = _2285 & _2323;
    assign _2325 = f_in_eval & _2324;
    assign _2329 = _2325 & _2328;
    assign f_fire2 = _2329 & _1996;
    assign _2503 = f_fire2 ? _3342 : _2693;
    assign _1995 = f_policy == _2721;
    assign _1985 = f_valid3 ? f_chgmask3 : _583;
    assign _1979 = f_valid2 ? f_chgmask2 : _583;
    assign _1973 = f_valid1 ? f_chgmask1 : _583;
    assign _1967 = f_valid0 ? f_chgmask0 : _583;
    assign _1968 = f_watch | _1967;
    assign _1974 = _1968 | _1973;
    assign _1980 = _1974 | _1979;
    assign f_relevant = _1980 | _1985;
    assign _1987 = f_multi_eff & f_relevant;
    assign _1989 = _1987 == _583;
    assign _1990 = ~ _1989;
    assign f_amb_now = f_in_eval & _1990;
    assign _1992 = ~ f_amb_now;
    assign _1996 = _1992 | _1995;
    assign _1959 = f_changed & f_chg_now;
    assign _4376 = f_changed & f_chg_now;
    assign _4377 = _1958 | _4376;
    assign _4373 = _516 == _3342;
    assign _4375 = _4373 ? _583 : _1958;
    assign _4372 = _516 == _2721;
    assign _4378 = _4372 ? _4377 : _4375;
    assign _4380 = _510 ? _583 : _4378;
    assign _153 = _4380;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1958 <= _583;
        else
            _1958 <= _153;
    end
    assign f_multi_eff = _1958 | _1959;
    assign _2159 = f_chgmask1 & f_multi_eff;
    assign _2161 = _2159 == _583;
    assign _2152 = _2104 == _3268;
    assign _2148 = _2104 == _2482;
    assign _2149 = _2148 & _2129;
    assign _2146 = _2017 == _2100;
    assign _2150 = _2146 | _2149;
    assign _2153 = _2016 ? _2152 : _2150;
    assign _1937 = 16'b1010110011100001;
    assign _4385 = _1939[10:10];
    assign _4384 = _1939[12:12];
    assign _4386 = _4384 ^ _4385;
    assign _4383 = _1939[13:13];
    assign _4387 = _4383 ^ _4386;
    assign _4382 = _1939[15:15];
    assign _4388 = _4382 ^ _4387;
    assign _4381 = _1939[14:0];
    assign _4389 = { _4381,
                     _4388 };
    assign _154 = _4389;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1939 <= _1937;
        else
            _1939 <= _154;
    end
    assign _2143 = _1939[3:0];
    assign _2145 = _2143 == _2684;
    assign _2154 = _2145 | _2153;
    assign _2141 = _2104 == _3268;
    assign _2137 = _2104 == _2482;
    assign _2138 = _2137 & _2129;
    assign _2135 = _2017 == _2100;
    assign _2139 = _2135 | _2138;
    assign _2142 = _2016 ? _2141 : _2139;
    assign _2133 = _2084 == _3268;
    assign _2128 = { _3286,
                     f_adjage1 };
    assign _2129 = _2014 < _2128;
    assign _2123 = _2084 == _2482;
    assign _2130 = _2123 & _2129;
    assign _2121 = _2017 == _2081;
    assign _2131 = _2121 | _2130;
    assign _2134 = _2016 ? _2133 : _2131;
    assign _2120 = _1969[104:103];
    always @* begin
        case (_2120)
        0:
            _2155 = vdd;
        1:
            _2155 = _2134;
        2:
            _2155 = _2142;
        default:
            _2155 = _2154;
        endcase
    end
    assign _156 = host_role;
    assign _4390 = _510 ? _156 : _1910;
    assign _157 = _4390;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1910 <= _2772;
        else
            _1910 <= _157;
    end
    assign _1912 = _1910 == _3342;
    assign _2119 = ~ _1912;
    assign _2156 = _2119 | _2155;
    assign _2104 = _1969[57:42];
    assign _2106 = _2104 == _3268;
    assign _2094 = f_shadow1[105:90];
    assign _2092 = _282[105:90];
    assign _2091 = _1417[105:90];
    assign _2089 = f_beat_r == _814;
    assign _2090 = f_in_fetch & _2089;
    assign _2093 = _2090 ? _2092 : _2091;
    assign _2095 = _1465 ? _2094 : _2093;
    assign _2096 = { gnd,
                     _2095 };
    assign _2097 = _2096 + _2077;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2100 <= _2434;
        else
            _2100 <= _2097;
    end
    assign _2101 = _2100 < _2017;
    assign _2102 = ~ _2101;
    assign _2084 = _1969[41:26];
    assign _2086 = _2084 == _2482;
    assign _2077 = { _2365,
                     _2076 };
    assign _2027 = f_shadow1[89:74];
    assign _2022 = _282[89:74];
    assign _2021 = _1417[89:74];
    assign _2019 = f_beat_r == _814;
    assign _2020 = f_in_fetch & _2019;
    assign _2023 = _2020 ? _2022 : _2021;
    assign _2028 = _1465 ? _2027 : _2023;
    assign _2029 = { gnd,
                     _2028 };
    assign _2078 = _2029 + _2077;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _2081 <= _2434;
        else
            _2081 <= _2078;
    end
    assign _2017 = { gnd,
                     _2014 };
    assign _2082 = _2017 < _2081;
    assign _2083 = ~ _2082;
    assign _2087 = _2083 | _2086;
    assign _2103 = _2087 & _2102;
    assign _4422 = { _3286,
                     _4421 };
    assign _4415 = _1501 & f_tick;
    assign _4416 = { _6803,
                     _4415 };
    assign _4412 = _1458 + _6800;
    assign _4408 = _1458 == _3268;
    assign _4409 = ~ _4408;
    assign _4410 = f_tick & _4409;
    assign _4413 = _4410 ? _4412 : _1458;
    assign _4405 = f_ent_rst[2:2];
    assign _4406 = f_pre_fix & _4405;
    assign _4417 = _4406 ? _4416 : _4413;
    assign _4400 = f_a_rst[2:2];
    assign _4401 = f_act_en & _4400;
    assign _4423 = _4401 ? _4422 : _4417;
    assign _4425 = _510 ? _2482 : _4423;
    assign _158 = _4425;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1458 <= _2482;
        else
            _1458 <= _158;
    end
    assign _2403 = _2373[0:0];
    assign _2405 = _2403 ? _1795 : _812;
    assign _2400 = _2373[1:1];
    assign _2402 = _2400 ? _1761 : _812;
    assign _2406 = _2402 < _2405;
    assign _2407 = _2406 ? _2405 : _2402;
    assign _2395 = _2373[2:2];
    assign _2397 = _2395 ? _1725 : _812;
    assign _2392 = _2373[3:3];
    assign _2394 = _2392 ? _1691 : _812;
    assign _2398 = _2394 < _2397;
    assign _2399 = _2398 ? _2397 : _2394;
    assign _2408 = _2399 < _2407;
    assign _2409 = _2408 ? _2407 : _2399;
    assign _2385 = _2373[4:4];
    assign _2387 = _2385 ? _1653 : _812;
    assign _2382 = _2373[5:5];
    assign _2384 = _2382 ? _1619 : _812;
    assign _2388 = _2384 < _2387;
    assign _2389 = _2388 ? _2387 : _2384;
    assign _2377 = _2373[6:6];
    assign _2379 = _2377 ? _1583 : _812;
    assign _4426 = f_pf_got[1:0];
    assign _4428 = _4426 == _2693;
    assign _4429 = f_pf_infl & _4428;
    assign _4430 = _4429 ? _282 : f_shadow3;
    assign _159 = _4430;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_shadow3 <= _1410;
        else
            f_shadow3 <= _159;
    end
    assign _2361 = f_pf_infl ? _282 : f_shadow3;
    assign _2372 = _2361[39:32];
    assign _2370 = _282[39:32];
    assign _2369 = _1411[39:32];
    assign _2367 = f_beat_r == _815;
    assign _2368 = f_in_fetch & _2367;
    assign _2371 = _2368 ? _2370 : _2369;
    assign _2373 = _1465 ? _2372 : _2371;
    assign _2374 = _2373[7:7];
    assign _2376 = _2374 ? _1549 : _812;
    assign _2380 = _2376 < _2379;
    assign _2381 = _2380 ? _2379 : _2376;
    assign _2390 = _2381 < _2389;
    assign _2391 = _2390 ? _2389 : _2381;
    assign _2410 = _2391 < _2409;
    assign _2411 = _2410 ? _2409 : _2391;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_adjage3 <= _812;
        else
            f_adjage3 <= _2411;
    end
    assign _2235 = _2205[0:0];
    assign _2237 = _2235 ? _1795 : _812;
    assign _2232 = _2205[1:1];
    assign _2234 = _2232 ? _1761 : _812;
    assign _2238 = _2234 < _2237;
    assign _2239 = _2238 ? _2237 : _2234;
    assign _2227 = _2205[2:2];
    assign _2229 = _2227 ? _1725 : _812;
    assign _2224 = _2205[3:3];
    assign _2226 = _2224 ? _1691 : _812;
    assign _2230 = _2226 < _2229;
    assign _2231 = _2230 ? _2229 : _2226;
    assign _2240 = _2231 < _2239;
    assign _2241 = _2240 ? _2239 : _2231;
    assign _2217 = _2205[4:4];
    assign _2219 = _2217 ? _1653 : _812;
    assign _2214 = _2205[5:5];
    assign _2216 = _2214 ? _1619 : _812;
    assign _2220 = _2216 < _2219;
    assign _2221 = _2220 ? _2219 : _2216;
    assign _2209 = _2205[6:6];
    assign _2211 = _2209 ? _1583 : _812;
    assign _2204 = f_shadow2[55:48];
    assign _2202 = _282[55:48];
    assign _4431 = f_pf_got[1:0];
    assign _4433 = _4431 == _3342;
    assign _4434 = f_pf_infl & _4433;
    assign _4435 = _4434 ? _282 : f_shadow2;
    assign _160 = _4435;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_shadow2 <= _1410;
        else
            f_shadow2 <= _160;
    end
    assign _4438 = f_beat_r == _3080;
    assign _4439 = _4438 ? _282 : _1414;
    assign _4440 = _1465 ? f_shadow2 : _4439;
    assign _4436 = _516 == _2721;
    assign _4441 = _4436 ? _4440 : _1414;
    assign _161 = _4441;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1414 <= _1410;
        else
            _1414 <= _161;
    end
    assign _2201 = _1414[55:48];
    assign _2199 = f_beat_r == _3080;
    assign _2200 = f_in_fetch & _2199;
    assign _2203 = _2200 ? _2202 : _2201;
    assign _2205 = _1465 ? _2204 : _2203;
    assign _2206 = _2205[7:7];
    assign _2208 = _2206 ? _1549 : _812;
    assign _2212 = _2208 < _2211;
    assign _2213 = _2212 ? _2211 : _2208;
    assign _2222 = _2213 < _2221;
    assign _2223 = _2222 ? _2221 : _2213;
    assign _2242 = _2223 < _2241;
    assign _2243 = _2242 ? _2241 : _2223;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_adjage2 <= _812;
        else
            f_adjage2 <= _2243;
    end
    assign _2068 = _2038[0:0];
    assign _2070 = _2068 ? _1795 : _812;
    assign _2065 = _2038[1:1];
    assign _2067 = _2065 ? _1761 : _812;
    assign _2071 = _2067 < _2070;
    assign _2072 = _2071 ? _2070 : _2067;
    assign _2060 = _2038[2:2];
    assign _2062 = _2060 ? _1725 : _812;
    assign _2057 = _2038[3:3];
    assign _2059 = _2057 ? _1691 : _812;
    assign _2063 = _2059 < _2062;
    assign _2064 = _2063 ? _2062 : _2059;
    assign _2073 = _2064 < _2072;
    assign _2074 = _2073 ? _2072 : _2064;
    assign _2050 = _2038[4:4];
    assign _2052 = _2050 ? _1653 : _812;
    assign _2047 = _2038[5:5];
    assign _2049 = _2047 ? _1619 : _812;
    assign _2053 = _2049 < _2052;
    assign _2054 = _2053 ? _2052 : _2049;
    assign _2042 = _2038[6:6];
    assign _2044 = _2042 ? _1583 : _812;
    assign _2037 = f_shadow1[71:64];
    assign _2035 = _282[71:64];
    assign _4442 = f_pf_got[1:0];
    assign _4444 = _4442 == _2721;
    assign _4445 = f_pf_infl & _4444;
    assign _4446 = _4445 ? _282 : f_shadow1;
    assign _162 = _4446;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_shadow1 <= _1410;
        else
            f_shadow1 <= _162;
    end
    assign _4449 = f_beat_r == _814;
    assign _4450 = _4449 ? _282 : _1417;
    assign _4451 = _1465 ? f_shadow1 : _4450;
    assign _4447 = _516 == _2721;
    assign _4452 = _4447 ? _4451 : _1417;
    assign _163 = _4452;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1417 <= _1410;
        else
            _1417 <= _163;
    end
    assign _2034 = _1417[71:64];
    assign _2032 = f_beat_r == _814;
    assign _2033 = f_in_fetch & _2032;
    assign _2036 = _2033 ? _2035 : _2034;
    assign _2038 = _1465 ? _2037 : _2036;
    assign _2039 = _2038[7:7];
    assign _2041 = _2039 ? _1549 : _812;
    assign _2045 = _2041 < _2044;
    assign _2046 = _2045 ? _2044 : _2041;
    assign _2055 = _2046 < _2054;
    assign _2056 = _2055 ? _2054 : _2046;
    assign _2075 = _2056 < _2074;
    assign _2076 = _2075 ? _2074 : _2056;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_adjage1 <= _812;
        else
            f_adjage1 <= _2076;
    end
    assign _1792 = _1501 & f_tick;
    assign _1793 = { _2772,
                     _1792 };
    assign _1789 = { _2772,
                     f_tick };
    assign _1786 = f_tage0 + _853;
    assign _4454 = _516 == _3342;
    assign _4456 = _4454 ? _812 : f_tage0;
    assign _4453 = _516 == _2721;
    assign _4457 = _4453 ? _1794 : _4456;
    assign _164 = _4457;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage0 <= _812;
        else
            f_tage0 <= _164;
    end
    assign _1781 = f_tage0 == _3074;
    assign _1782 = ~ _1781;
    assign _1776 = f_changed[0:0];
    assign _1783 = _1776 & _1782;
    assign _1784 = _1783 & f_tick;
    assign _1787 = _1784 ? _1786 : f_tage0;
    assign _1773 = f_changed[0:0];
    assign _1774 = ~ _1773;
    assign _1772 = f_chg_now[0:0];
    assign _1775 = _1772 & _1774;
    assign _1790 = _1775 ? _1789 : _1787;
    assign _1769 = f_changed[0:0];
    assign _1768 = f_chg_now[0:0];
    assign _1770 = _1768 | _1769;
    assign _1771 = f_pre_fix & _1770;
    assign _1794 = _1771 ? _1793 : _1790;
    assign _1765 = f_changed_all[0:0];
    assign _1766 = f_in_fetch & _1765;
    assign _1795 = _1766 ? _1794 : _812;
    assign _1763 = _1486[0:0];
    assign _1796 = _1763 ? _1795 : _812;
    assign _1758 = _1501 & f_tick;
    assign _1759 = { _2772,
                     _1758 };
    assign _1755 = { _2772,
                     f_tick };
    assign _1752 = f_tage1 + _853;
    assign _4459 = _516 == _3342;
    assign _4461 = _4459 ? _812 : f_tage1;
    assign _4458 = _516 == _2721;
    assign _4462 = _4458 ? _1760 : _4461;
    assign _165 = _4462;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage1 <= _812;
        else
            f_tage1 <= _165;
    end
    assign _1747 = f_tage1 == _3074;
    assign _1748 = ~ _1747;
    assign _1742 = f_changed[1:1];
    assign _1749 = _1742 & _1748;
    assign _1750 = _1749 & f_tick;
    assign _1753 = _1750 ? _1752 : f_tage1;
    assign _1739 = f_changed[1:1];
    assign _1740 = ~ _1739;
    assign _1738 = f_chg_now[1:1];
    assign _1741 = _1738 & _1740;
    assign _1756 = _1741 ? _1755 : _1753;
    assign _1735 = f_changed[1:1];
    assign _1734 = f_chg_now[1:1];
    assign _1736 = _1734 | _1735;
    assign _1737 = f_pre_fix & _1736;
    assign _1760 = _1737 ? _1759 : _1756;
    assign _1731 = f_changed_all[1:1];
    assign _1732 = f_in_fetch & _1731;
    assign _1761 = _1732 ? _1760 : _812;
    assign _1729 = _1486[1:1];
    assign _1762 = _1729 ? _1761 : _812;
    assign _1797 = _1762 < _1796;
    assign _1798 = _1797 ? _1796 : _1762;
    assign _1722 = _1501 & f_tick;
    assign _1723 = { _2772,
                     _1722 };
    assign _1719 = { _2772,
                     f_tick };
    assign _1716 = f_tage2 + _853;
    assign _4464 = _516 == _3342;
    assign _4466 = _4464 ? _812 : f_tage2;
    assign _4463 = _516 == _2721;
    assign _4467 = _4463 ? _1724 : _4466;
    assign _166 = _4467;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage2 <= _812;
        else
            f_tage2 <= _166;
    end
    assign _1711 = f_tage2 == _3074;
    assign _1712 = ~ _1711;
    assign _1706 = f_changed[2:2];
    assign _1713 = _1706 & _1712;
    assign _1714 = _1713 & f_tick;
    assign _1717 = _1714 ? _1716 : f_tage2;
    assign _1703 = f_changed[2:2];
    assign _1704 = ~ _1703;
    assign _1702 = f_chg_now[2:2];
    assign _1705 = _1702 & _1704;
    assign _1720 = _1705 ? _1719 : _1717;
    assign _1699 = f_changed[2:2];
    assign _1698 = f_chg_now[2:2];
    assign _1700 = _1698 | _1699;
    assign _1701 = f_pre_fix & _1700;
    assign _1724 = _1701 ? _1723 : _1720;
    assign _1695 = f_changed_all[2:2];
    assign _1696 = f_in_fetch & _1695;
    assign _1725 = _1696 ? _1724 : _812;
    assign _1693 = _1486[2:2];
    assign _1726 = _1693 ? _1725 : _812;
    assign _1688 = _1501 & f_tick;
    assign _1689 = { _2772,
                     _1688 };
    assign _1685 = { _2772,
                     f_tick };
    assign _1682 = f_tage3 + _853;
    assign _4469 = _516 == _3342;
    assign _4471 = _4469 ? _812 : f_tage3;
    assign _4468 = _516 == _2721;
    assign _4472 = _4468 ? _1690 : _4471;
    assign _167 = _4472;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage3 <= _812;
        else
            f_tage3 <= _167;
    end
    assign _1677 = f_tage3 == _3074;
    assign _1678 = ~ _1677;
    assign _1672 = f_changed[3:3];
    assign _1679 = _1672 & _1678;
    assign _1680 = _1679 & f_tick;
    assign _1683 = _1680 ? _1682 : f_tage3;
    assign _1669 = f_changed[3:3];
    assign _1670 = ~ _1669;
    assign _1668 = f_chg_now[3:3];
    assign _1671 = _1668 & _1670;
    assign _1686 = _1671 ? _1685 : _1683;
    assign _1665 = f_changed[3:3];
    assign _1664 = f_chg_now[3:3];
    assign _1666 = _1664 | _1665;
    assign _1667 = f_pre_fix & _1666;
    assign _1690 = _1667 ? _1689 : _1686;
    assign _1661 = f_changed_all[3:3];
    assign _1662 = f_in_fetch & _1661;
    assign _1691 = _1662 ? _1690 : _812;
    assign _1659 = _1486[3:3];
    assign _1692 = _1659 ? _1691 : _812;
    assign _1727 = _1692 < _1726;
    assign _1728 = _1727 ? _1726 : _1692;
    assign _1799 = _1728 < _1798;
    assign _1800 = _1799 ? _1798 : _1728;
    assign _1650 = _1501 & f_tick;
    assign _1651 = { _2772,
                     _1650 };
    assign _1647 = { _2772,
                     f_tick };
    assign _1644 = f_tage4 + _853;
    assign _4474 = _516 == _3342;
    assign _4476 = _4474 ? _812 : f_tage4;
    assign _4473 = _516 == _2721;
    assign _4477 = _4473 ? _1652 : _4476;
    assign _168 = _4477;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage4 <= _812;
        else
            f_tage4 <= _168;
    end
    assign _1639 = f_tage4 == _3074;
    assign _1640 = ~ _1639;
    assign _1634 = f_changed[4:4];
    assign _1641 = _1634 & _1640;
    assign _1642 = _1641 & f_tick;
    assign _1645 = _1642 ? _1644 : f_tage4;
    assign _1631 = f_changed[4:4];
    assign _1632 = ~ _1631;
    assign _1630 = f_chg_now[4:4];
    assign _1633 = _1630 & _1632;
    assign _1648 = _1633 ? _1647 : _1645;
    assign _1627 = f_changed[4:4];
    assign _1626 = f_chg_now[4:4];
    assign _1628 = _1626 | _1627;
    assign _1629 = f_pre_fix & _1628;
    assign _1652 = _1629 ? _1651 : _1648;
    assign _1623 = f_changed_all[4:4];
    assign _1624 = f_in_fetch & _1623;
    assign _1653 = _1624 ? _1652 : _812;
    assign _1621 = _1486[4:4];
    assign _1654 = _1621 ? _1653 : _812;
    assign _1616 = _1501 & f_tick;
    assign _1617 = { _2772,
                     _1616 };
    assign _1613 = { _2772,
                     f_tick };
    assign _1610 = f_tage5 + _853;
    assign _4479 = _516 == _3342;
    assign _4481 = _4479 ? _812 : f_tage5;
    assign _4478 = _516 == _2721;
    assign _4482 = _4478 ? _1618 : _4481;
    assign _169 = _4482;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage5 <= _812;
        else
            f_tage5 <= _169;
    end
    assign _1605 = f_tage5 == _3074;
    assign _1606 = ~ _1605;
    assign _1600 = f_changed[5:5];
    assign _1607 = _1600 & _1606;
    assign _1608 = _1607 & f_tick;
    assign _1611 = _1608 ? _1610 : f_tage5;
    assign _1597 = f_changed[5:5];
    assign _1598 = ~ _1597;
    assign _1596 = f_chg_now[5:5];
    assign _1599 = _1596 & _1598;
    assign _1614 = _1599 ? _1613 : _1611;
    assign _1593 = f_changed[5:5];
    assign _1592 = f_chg_now[5:5];
    assign _1594 = _1592 | _1593;
    assign _1595 = f_pre_fix & _1594;
    assign _1618 = _1595 ? _1617 : _1614;
    assign _1589 = f_changed_all[5:5];
    assign _1590 = f_in_fetch & _1589;
    assign _1619 = _1590 ? _1618 : _812;
    assign _1587 = _1486[5:5];
    assign _1620 = _1587 ? _1619 : _812;
    assign _1655 = _1620 < _1654;
    assign _1656 = _1655 ? _1654 : _1620;
    assign _1580 = _1501 & f_tick;
    assign _1581 = { _2772,
                     _1580 };
    assign _1577 = { _2772,
                     f_tick };
    assign _1574 = f_tage6 + _853;
    assign _4484 = _516 == _3342;
    assign _4486 = _4484 ? _812 : f_tage6;
    assign _4483 = _516 == _2721;
    assign _4487 = _4483 ? _1582 : _4486;
    assign _170 = _4487;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage6 <= _812;
        else
            f_tage6 <= _170;
    end
    assign _1569 = f_tage6 == _3074;
    assign _1570 = ~ _1569;
    assign _1564 = f_changed[6:6];
    assign _1571 = _1564 & _1570;
    assign _1572 = _1571 & f_tick;
    assign _1575 = _1572 ? _1574 : f_tage6;
    assign _1561 = f_changed[6:6];
    assign _1562 = ~ _1561;
    assign _1560 = f_chg_now[6:6];
    assign _1563 = _1560 & _1562;
    assign _1578 = _1563 ? _1577 : _1575;
    assign _1557 = f_changed[6:6];
    assign _1556 = f_chg_now[6:6];
    assign _1558 = _1556 | _1557;
    assign _1559 = f_pre_fix & _1558;
    assign _1582 = _1559 ? _1581 : _1578;
    assign _1553 = f_changed_all[6:6];
    assign _1554 = f_in_fetch & _1553;
    assign _1583 = _1554 ? _1582 : _812;
    assign _1551 = _1486[6:6];
    assign _1584 = _1551 ? _1583 : _812;
    assign _1546 = _1501 & f_tick;
    assign _1547 = { _2772,
                     _1546 };
    assign _1543 = { _2772,
                     f_tick };
    assign _1540 = f_tage7 + _853;
    assign _4489 = _516 == _3342;
    assign _4491 = _4489 ? _812 : f_tage7;
    assign _4488 = _516 == _2721;
    assign _4492 = _4488 ? _1548 : _4491;
    assign _171 = _4492;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tage7 <= _812;
        else
            f_tage7 <= _171;
    end
    assign _1523 = f_tage7 == _3074;
    assign _1524 = ~ _1523;
    assign _1518 = f_changed[7:7];
    assign _1525 = _1518 & _1524;
    assign _1538 = _1525 & f_tick;
    assign _1541 = _1538 ? _1540 : f_tage7;
    assign _1515 = f_changed[7:7];
    assign _1516 = ~ _1515;
    assign _1514 = f_chg_now[7:7];
    assign _1517 = _1514 & _1516;
    assign _1544 = _1517 ? _1543 : _1541;
    assign _1511 = f_changed[7:7];
    assign _1510 = f_chg_now[7:7];
    assign _1512 = _1510 | _1511;
    assign _1513 = f_pre_fix & _1512;
    assign _1548 = _1513 ? _1547 : _1544;
    assign _1489 = f_changed_all[7:7];
    assign _1490 = f_in_fetch & _1489;
    assign _1549 = _1490 ? _1548 : _812;
    assign _1485 = f_shadow0[87:80];
    assign _1483 = _282[87:80];
    assign _4499 = f_shadow0[63:0];
    assign _4498 = _1420[63:0];
    assign _4500 = _1405 ? _4499 : _4498;
    assign _4497 = f_shadow0[127:64];
    assign _4501 = { _4497,
                     _4500 };
    assign _4495 = f_beat_r == _853;
    assign _4496 = _4495 ? _282 : _1420;
    assign _4502 = _1465 ? _4501 : _4496;
    assign _4493 = _516 == _2721;
    assign _4503 = _4493 ? _4502 : _1420;
    assign _172 = _4503;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1420 <= _1410;
        else
            _1420 <= _172;
    end
    assign _1482 = _1420[87:80];
    assign _1480 = f_beat_r == _853;
    assign _1481 = f_in_fetch & _1480;
    assign _1484 = _1481 ? _1483 : _1482;
    assign _1486 = _1465 ? _1485 : _1484;
    assign _1487 = _1486[7:7];
    assign _1550 = _1487 ? _1549 : _812;
    assign _1585 = _1550 < _1584;
    assign _1586 = _1585 ? _1584 : _1550;
    assign _1657 = _1586 < _1656;
    assign _1658 = _1657 ? _1656 : _1586;
    assign _1801 = _1658 < _1800;
    assign _1802 = _1801 ? _1800 : _1658;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_adjage0 <= _812;
        else
            f_adjage0 <= _1802;
    end
    always @* begin
        case (f_winner)
        0:
            _4419 = f_adjage0;
        1:
            _4419 = f_adjage1;
        2:
            _4419 = f_adjage2;
        default:
            _4419 = f_adjage3;
        endcase
    end
    assign _4421 = f_entry_now ? _812 : _4419;
    assign _6746 = { _3286,
                     _4421 };
    assign _6742 = _1501 & f_tick;
    assign _6743 = { _6803,
                     _6742 };
    assign _6739 = _1455 + _6800;
    assign _6735 = _1455 == _3268;
    assign _6736 = ~ _6735;
    assign _1535 = 9'b111111111;
    assign _1536 = _1528 == _1535;
    assign _1533 = 6'b111111;
    assign _1532 = _1528[5:0];
    assign _1534 = _1532 == _1533;
    assign _1527 = 9'b000000000;
    assign _4504 = 9'b000000001;
    assign _4505 = _1528 + _4504;
    assign _4507 = _510 ? _1527 : _4505;
    assign _173 = _4507;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1528 <= _1527;
        else
            _1528 <= _173;
    end
    assign _1529 = _1528[2:0];
    assign _1531 = _1529 == _3074;
    always @* begin
        case (_1497)
        0:
            f_tick = vdd;
        1:
            f_tick = _1531;
        2:
            f_tick = _1534;
        default:
            f_tick = _1536;
        endcase
    end
    assign _6737 = f_tick & _6736;
    assign _6740 = _6737 ? _6739 : _1455;
    assign _4509 = _2499 ? _4395 : _812;
    assign _4510 = f_in_eval ? _4509 : f_ent_rst;
    assign _4512 = _510 ? _3074 : _4510;
    assign _174 = _4512;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_ent_rst <= _812;
        else
            f_ent_rst <= _174;
    end
    assign _6732 = f_ent_rst[1:1];
    assign _1504 = _1503[63:62];
    assign _1506 = _1504 == _2772;
    assign _1507 = ~ _1506;
    assign _1502 = _176 & _1405;
    assign _1508 = _1502 & _1507;
    assign _1497 = _1496[63:62];
    assign _1499 = _1497 == _2772;
    assign _1500 = ~ _1499;
    assign _1494 = f_beat_r == _814;
    assign _176 = host_pre_entry;
    assign _1492 = _176 & f_in_fetch;
    assign _1495 = _1492 & _1494;
    assign _1501 = _1495 & _1500;
    assign f_pre_fix = _1501 | _1508;
    assign _6733 = f_pre_fix & _6732;
    assign _6744 = _6733 ? _6743 : _6740;
    assign _4566 = f_pf_got + _853;
    assign _4567 = f_pf_infl ? _4566 : f_pf_got;
    assign _4569 = _4564 ? _812 : _4567;
    assign _4570 = _4516 ? _812 : _4569;
    assign _177 = _4570;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pf_got <= _812;
        else
            f_pf_got <= _177;
    end
    assign _6725 = f_pf_got[1:0];
    assign _6727 = _6725 == _2772;
    assign _6714 = _1393 & f_fetch_rd;
    assign _5802 = f_pf_n[2:2];
    assign _5803 = ~ _5802;
    assign _5797 = ~ _5796;
    assign _5791 = f_pkt_tx_req1 | _5790;
    assign _5792 = ~ _5791;
    assign _5768 = f_pkt_tx_req0 | _4692;
    assign _5769 = ~ _5768;
    assign _6710 = f_pkt_gh & _5948;
    assign _6708 = f_pkt_g1 & _5790;
    assign _4688 = ~ _4687;
    assign _4683 = ~ _4682;
    assign _6690 = ~ _442;
    assign _6691 = _447 & _6690;
    assign _6692 = _6691 | _1170;
    assign _6695 = _6692 ? _2721 : _3342;
    assign _6683 = ~ _1192;
    assign _6684 = _1184 & _6683;
    assign _6685 = _645 | _6684;
    assign _6686 = _6685 | _6675;
    assign _6688 = _6686 ? _3342 : _6682;
    assign _6669 = g_run_0 + _853;
    assign _6666 = g_run_0 + _853;
    assign _6662 = vdd == g_last_0;
    assign _6660 = g_run_0 == _812;
    assign _6661 = ~ _6660;
    assign _6663 = _6661 & _6662;
    assign _6667 = _6663 ? _6666 : _853;
    assign _6658 = _424 == _3342;
    assign _6670 = _6658 ? _6669 : _6667;
    assign _6671 = _6670 == _183;
    assign _6652 = g_run_0 + _853;
    assign _6648 = gnd == g_last_0;
    assign _6646 = g_run_0 == _812;
    assign _6647 = ~ _6646;
    assign _6649 = _6647 & _6648;
    assign _6653 = _6649 ? _6652 : _853;
    assign _6644 = _424 == _3342;
    assign _6655 = _6644 ? _812 : _6653;
    assign _6656 = _6655 == _183;
    assign _6672 = _843 ? _6671 : _6656;
    assign _6673 = _820 & _6672;
    assign _6674 = ~ _6673;
    assign _6639 = 6'b000001;
    assign _6640 = g_left_0 == _6639;
    assign _6638 = g_left_0 == _1390;
    assign _6641 = _5557 ? _6640 : _6638;
    assign _6633 = g_cnt_0 + _6800;
    assign _6634 = _6633 == _1145;
    assign _6631 = g_cnt_0 == _1145;
    assign _6635 = _1147 ? _6634 : _6631;
    assign _6629 = ~ _852;
    assign _6630 = _795 & _6629;
    assign _6636 = _6630 & _6635;
    assign _6642 = _6636 & _6641;
    assign _6675 = _6642 & _6674;
    assign _6677 = _6675 ? _2693 : _6628;
    assign _6679 = _852 ? _2772 : _6677;
    assign _6625 = _1192 ? _6623 : _2693;
    assign _6619 = _637 & _635;
    assign _6621 = _6619 ? _3342 : g_mode_0;
    assign _6623 = _1172 ? _3342 : _6621;
    assign _6626 = _1184 ? _6625 : _6623;
    assign _6628 = _810 ? _2772 : _6626;
    assign _772 = _766 == _2482;
    assign _769 = _687 == _766;
    assign _760 = _436[15:2];
    assign _761 = { _2772,
                    _760 };
    assign _757 = _436[15:1];
    assign _758 = { _556,
                    _757 };
    assign _762 = _758 + _761;
    assign _754 = _436[15:1];
    assign _755 = { _556,
                    _754 };
    assign _752 = _447 & _639;
    assign _763 = _752 ? _762 : _755;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _766 <= _2482;
        else
            _766 <= _763;
    end
    assign _767 = g_ph_0 == _766;
    assign _751 = ~ _750;
    assign _768 = _751 & _767;
    assign _743 = ~ g_hoff_0;
    assign _720 = _717[17:0];
    assign _716 = 19'b0000000000000000000;
    assign _714 = _651 + _653;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _717 <= _716;
        else
            _717 <= _714;
    end
    assign _718 = _717[18:18];
    assign _719 = ~ _718;
    assign _721 = { _719,
                    _720 };
    assign _712 = _704[17:0];
    assign _710 = _704[18:18];
    assign _711 = ~ _710;
    assign _713 = { _711,
                    _712 };
    assign _722 = _713 < _721;
    assign _707 = _704[17:0];
    assign _702 = ~ _682;
    assign _701 = ~ _700;
    assign _703 = _701 & _702;
    assign _697 = { gnd,
                    g_ph_0 };
    assign _690 = g_ph_0 == _2482;
    assign _691 = { _690,
                    _690 };
    assign _692 = { _691,
                    _691 };
    assign _693 = { _692,
                    _692 };
    assign _694 = { _693,
                    _693 };
    assign _695 = { _694,
                    _690 };
    assign _688 = { gnd,
                    _687 };
    assign _696 = _688 | _695;
    assign _681 = ~ _680;
    assign _6615 = ~ g_hoff_0;
    assign _6612 = _637 & _635;
    assign _6613 = _6612 & _639;
    assign _6614 = _6613 ? _680 : g_hoff_0;
    assign _746 = _730 < g_ph_0;
    assign _747 = ~ _746;
    assign _687 = g_ph_0 - _6800;
    assign _6598 = g_ph_0 + _6800;
    assign _6599 = _750 ? _6598 : g_ph_0;
    assign _6600 = _744 ? _687 : _6599;
    assign _6602 = _642 ? _2482 : _6600;
    assign _6604 = _6602 + _6800;
    assign _4602 = _4598 == _2434;
    assign _4594 = { gnd,
                     _436 };
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4597 <= _2434;
        else
            _4597 <= _4594;
    end
    assign _4589 = 17'b00000000000000001;
    assign _4588 = { gnd,
                     _436 };
    assign _4590 = _4588 - _4589;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4593 <= _2434;
        else
            _4593 <= _4590;
    end
    assign _179 = host_lane0_div_frac;
    assign _4606 = { gnd,
                     _179 };
    assign _4608 = _4607[7:0];
    assign _4609 = _4604 ? _4608 : _4579;
    assign _4610 = _4576 ? _4609 : _4579;
    assign _4612 = _610 ? _583 : _4610;
    assign _180 = _4612;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4579 <= _583;
        else
            _4579 <= _180;
    end
    assign _4605 = { gnd,
                     _4579 };
    assign _4607 = _4605 + _4606;
    assign _4613 = _4607[8:8];
    assign _4614 = _4604 ? _4613 : g_extra;
    assign _4615 = _4576 ? _4614 : g_extra;
    assign _4617 = _610 ? _556 : _4615;
    assign _181 = _4617;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_extra <= _556;
        else
            g_extra <= _181;
    end
    assign _4598 = g_extra ? _4597 : _4593;
    assign _4584 = { gnd,
                     g_ph_0 };
    assign _4599 = _4584 == _4598;
    assign _4582 = ~ _750;
    assign _4581 = ~ _744;
    assign _4583 = _4581 & _4582;
    assign _4600 = _4583 & _4599;
    assign _4603 = _642 ? _4602 : _4600;
    assign _4580 = ~ _442;
    assign _4604 = _4580 & _4603;
    assign _6606 = _4604 ? _2482 : _6604;
    assign _4575 = ~ _442;
    assign _6595 = ~ _3187;
    assign _6588 = _4687 ? _558 : _4682;
    assign _2997 = ~ _2973;
    assign _2967 = g_bitpos_0 == _812;
    assign _183 = host_lane0_stuff_len;
    assign _6577 = g_run_0 + _853;
    assign _6578 = _843 ? _6577 : _812;
    assign _6573 = g_run_0 + _853;
    assign _6569 = _843 == g_last_0;
    assign _6567 = g_run_0 == _812;
    assign _6568 = ~ _6567;
    assign _6570 = _6568 & _6569;
    assign _6574 = _6570 ? _6573 : _853;
    assign _6565 = _424 == _3342;
    assign _6579 = _6565 ? _6578 : _6574;
    assign _6580 = _852 ? _6563 : _6579;
    assign _6559 = g_run_0 + _853;
    assign _6560 = _5493 ? _6559 : _812;
    assign _6555 = g_run_0 + _853;
    assign _6551 = _5493 == g_last_0;
    assign _6549 = g_run_0 == _812;
    assign _6550 = ~ _6549;
    assign _6552 = _6550 & _6551;
    assign _6556 = _6552 ? _6555 : _853;
    assign _6547 = _424 == _3342;
    assign _6561 = _6547 ? _6560 : _6556;
    assign _4636 = _4635 ? _4633 : g_lim;
    assign _4637 = g_len_cap ? _4636 : g_lim;
    assign _184 = _4637;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_lim <= _583;
        else
            g_lim <= _184;
    end
    assign _1144 = { _583,
                     g_lim };
    assign _186 = host_lane0_frame_bits;
    assign _4628 = g_sr_0[3:0];
    assign _188 = host_lane0_len_max;
    assign _4629 = _188 < _4628;
    assign _4630 = _4629 ? _188 : _4628;
    assign _4632 = { _556,
                     _4630,
                     _812 };
    assign _4623 = { _2772,
                     _401 };
    assign _4633 = _4623 + _4632;
    assign _4634 = { _583,
                     _4633 };
    assign _4635 = _4634 < _186;
    assign _4658 = _4635 ? _558 : g_len_known;
    assign _4644 = g_cnt_0[5:0];
    assign _4645 = _4644 == _408;
    assign _4640 = g_cnt_0[15:6];
    assign _4642 = _4640 == _3283;
    assign _4638 = ~ _410;
    assign _190 = host_lane0_len_en;
    assign _4639 = _190 & _4638;
    assign _4643 = _4639 & _4642;
    assign _4646 = _4643 & _4645;
    assign _4648 = _4646 ? _558 : g_len_cap;
    assign _4649 = _1147 ? _4648 : g_len_cap;
    assign _4650 = _1132 ? _4649 : g_len_cap;
    assign _4651 = _852 ? g_len_cap : _4650;
    assign _4652 = _795 ? _4651 : g_len_cap;
    assign _4654 = g_len_cap ? _556 : _4652;
    assign _4656 = _610 ? _556 : _4654;
    assign _191 = _4656;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_len_cap <= _556;
        else
            g_len_cap <= _191;
    end
    assign _4659 = g_len_cap ? _4658 : g_len_known;
    assign _4661 = _610 ? _556 : _4659;
    assign _192 = _4661;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_len_known <= _556;
        else
            g_len_known <= _192;
    end
    assign _1145 = g_len_known ? _1144 : _186;
    assign _6539 = g_cnt_0 + _6800;
    assign _6540 = _1147 ? _6539 : _6537;
    assign _6541 = _1132 ? _6540 : _6537;
    assign _6514 = _852 ? _6513 : _843;
    assign _5490 = _5482[7:7];
    assign _5489 = _5482[6:6];
    assign _5488 = _5482[5:5];
    assign _5487 = _5482[4:4];
    assign _5486 = _5482[3:3];
    assign _5485 = _5482[2:2];
    assign _5484 = _5482[1:1];
    assign _5480 = _5472[7:7];
    assign _5479 = _5472[6:6];
    assign _5478 = _5472[5:5];
    assign _5477 = _5472[4:4];
    assign _5476 = _5472[3:3];
    assign _5475 = _5472[2:2];
    assign _5474 = _5472[1:1];
    assign _4695 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4697 = _4669 ? _556 : _4695;
    assign _4699 = _4667 ? _556 : _4697;
    assign _193 = _4699;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4687 <= _556;
        else
            _4687 <= _193;
    end
    assign _4703 = _4687 ? _604 : _4702;
    assign _194 = _4703;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4702 <= _583;
        else
            _4702 <= _194;
    end
    assign _195 = _4702;
    assign _5467 = ~ _447;
    assign _5468 = _449 & _5467;
    assign _5469 = _5468 ? _195 : _4924;
    assign _196 = _4682;
    assign _2972 = ~ _196;
    assign _6415 = _396 + _6639;
    assign _6413 = _396 - _6639;
    assign _6416 = _4729 ? _6415 : _6413;
    assign _1217 = _396 == _2688;
    assign _4728 = ~ _1217;
    assign _4725 = ~ _394;
    assign _198 = host_tx_push;
    assign _4726 = _198 & _4725;
    assign _6409 = _6041 ? _1247 : _556;
    assign _1327 = _376 & _390;
    assign _1328 = ~ _1327;
    assign _1321 = ~ g_rx_push;
    assign _1315 = g_bitpos + _853;
    assign _1310 = ~ _1076;
    assign g_tx_bit = _1300 & _1308;
    assign _1311 = g_tx_bit & _1310;
    assign _1312 = _1311 & g_data_left;
    assign _1313 = _1272 | _1312;
    assign _1316 = _1313 ? _1315 : g_bitpos;
    assign _1318 = _1316 == _812;
    assign _1319 = ~ _1318;
    assign _1284 = _1283 & _390;
    assign _1320 = _1284 & _1319;
    assign _1322 = _1320 & _1321;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1325 <= _556;
        else
            _1325 <= _1322;
    end
    assign _1277 = g_bitpos == _3074;
    assign _1268 = g_cnt[5:0];
    assign _1269 = _1268 < _213;
    assign _1270 = ~ _1269;
    assign _1264 = g_cnt[15:6];
    assign _1266 = _1264 == _3283;
    assign _1267 = ~ _1266;
    assign _1271 = _1267 | _1270;
    assign _6397 = ~ _386;
    assign _6398 = _390 & _6397;
    assign _6399 = _6398 | _1286;
    assign _6402 = _6399 ? _2721 : _3342;
    assign _6390 = ~ _1308;
    assign _6391 = _1300 & _6390;
    assign _6392 = _899 | _6391;
    assign _6393 = _6392 | _6382;
    assign _6395 = _6393 ? _3342 : _6389;
    assign _6376 = g_run + _853;
    assign _6373 = g_run + _853;
    assign _6369 = vdd == g_last;
    assign _6367 = g_run == _812;
    assign _6368 = ~ _6367;
    assign _6370 = _6368 & _6369;
    assign _6374 = _6370 ? _6373 : _853;
    assign _6365 = _368 == _3342;
    assign _6377 = _6365 ? _6376 : _6374;
    assign _6378 = _6377 == _206;
    assign _6359 = g_run + _853;
    assign _6355 = gnd == g_last;
    assign _6353 = g_run == _812;
    assign _6354 = ~ _6353;
    assign _6356 = _6354 & _6355;
    assign _6360 = _6356 ? _6359 : _853;
    assign _6351 = _368 == _3342;
    assign _6362 = _6351 ? _812 : _6360;
    assign _6363 = _6362 == _206;
    assign _6379 = _1094 ? _6378 : _6363;
    assign _6380 = _1071 & _6379;
    assign _6381 = ~ _6380;
    assign _6347 = g_left == _6639;
    assign _6345 = g_left == _1390;
    assign _6348 = _5423 ? _6347 : _6345;
    assign _6340 = g_cnt + _6800;
    assign _6341 = _6340 == _1261;
    assign _6338 = g_cnt == _1261;
    assign _6342 = _1263 ? _6341 : _6338;
    assign _6336 = ~ _1103;
    assign _6337 = _1046 & _6336;
    assign _6343 = _6337 & _6342;
    assign _6349 = _6343 & _6348;
    assign _6382 = _6349 & _6381;
    assign _6384 = _6382 ? _2693 : _6335;
    assign _6386 = _1103 ? _2772 : _6384;
    assign _6332 = _1308 ? _6330 : _2693;
    assign _6326 = _891 & _889;
    assign _6328 = _6326 ? _3342 : g_mode;
    assign _6330 = _1288 ? _3342 : _6328;
    assign _6333 = _1300 ? _6332 : _6330;
    assign _4950 = _1308 ? _4949 : _4706;
    assign _4951 = _1300 ? _4950 : _4706;
    assign _199 = _4951;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4706 <= _556;
        else
            _4706 <= _199;
    end
    assign _4963 = ~ _4949;
    assign _4961 = ~ f_lane1_out;
    assign _4962 = _4949 ? f_lane1_out : _4961;
    always @* begin
        case (_384)
        0:
            _4964 = _4949;
        1:
            _4964 = _4962;
        2:
            _4964 = _4963;
        default:
            _4964 = _4949;
        endcase
    end
    assign _4965 = _1308 ? _4964 : _558;
    assign _4966 = _1300 ? _4965 : f_lane1_out;
    assign _4958 = ~ _1299;
    assign _4955 = _384 == _3342;
    assign _4952 = ~ _390;
    assign _4953 = _869 & _4952;
    assign _4956 = _4953 & _4955;
    assign _4957 = _4956 & _1045;
    assign _4959 = _4957 & _4958;
    assign _4967 = _4959 ? _4706 : _4966;
    assign _4969 = _1061 ? _558 : _4967;
    assign _4971 = _1283 ? _558 : _4969;
    assign _4973 = _864 ? _558 : _4971;
    assign _4975 = _862 ? _558 : _4973;
    assign _200 = _4975;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _200;
    end
    assign _1059 = _882 == f_lane1_out;
    assign _1060 = ~ _1059;
    assign _1023 = _1017 == _2482;
    assign _1020 = _938 == _1017;
    assign _1011 = _380[15:2];
    assign _1012 = { _2772,
                     _1011 };
    assign _1008 = _380[15:1];
    assign _1009 = { _556,
                     _1008 };
    assign _1013 = _1009 + _1012;
    assign _1005 = _380[15:1];
    assign _1006 = { _556,
                     _1005 };
    assign _1003 = _390 & _893;
    assign _1014 = _1003 ? _1013 : _1006;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1017 <= _2482;
        else
            _1017 <= _1014;
    end
    assign _1018 = g_ph == _1017;
    assign _1002 = ~ _1001;
    assign _1019 = _1002 & _1018;
    assign _994 = ~ g_hoff;
    assign _971 = _968[17:0];
    assign _965 = _905 + _907;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _968 <= _716;
        else
            _968 <= _965;
    end
    assign _969 = _968[18:18];
    assign _970 = ~ _969;
    assign _972 = { _970,
                    _971 };
    assign _963 = _955[17:0];
    assign _961 = _955[18:18];
    assign _962 = ~ _961;
    assign _964 = { _962,
                    _963 };
    assign _973 = _964 < _972;
    assign _958 = _955[17:0];
    assign _953 = ~ _933;
    assign _952 = ~ _951;
    assign _954 = _952 & _953;
    assign _948 = { gnd,
                    g_ph };
    assign _941 = g_ph == _2482;
    assign _942 = { _941,
                    _941 };
    assign _943 = { _942,
                    _942 };
    assign _944 = { _943,
                    _943 };
    assign _945 = { _944,
                    _944 };
    assign _946 = { _945,
                    _941 };
    assign _939 = { gnd,
                    _938 };
    assign _947 = _939 | _946;
    assign _932 = ~ _931;
    assign _6322 = ~ g_hoff;
    assign _6319 = _891 & _889;
    assign _6320 = _6319 & _893;
    assign _6321 = _6320 ? _931 : g_hoff;
    assign _997 = _981 < g_ph;
    assign _998 = ~ _997;
    assign _938 = g_ph - _6800;
    assign _6305 = g_ph + _6800;
    assign _6306 = _1001 ? _6305 : g_ph;
    assign _6307 = _995 ? _938 : _6306;
    assign _6309 = _896 ? _2482 : _6307;
    assign _6311 = _6309 + _6800;
    assign _5007 = _5003 == _2434;
    assign _4999 = { gnd,
                     _380 };
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5002 <= _2434;
        else
            _5002 <= _4999;
    end
    assign _4993 = { gnd,
                     _380 };
    assign _4995 = _4993 - _4589;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4998 <= _2434;
        else
            _4998 <= _4995;
    end
    assign _202 = host_lane1_div_frac;
    assign _5011 = { gnd,
                     _202 };
    assign _5013 = _5012[7:0];
    assign _5014 = _5009 ? _5013 : _4984;
    assign _5015 = _4981 ? _5014 : _4984;
    assign _5017 = _864 ? _583 : _5015;
    assign _203 = _5017;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4984 <= _583;
        else
            _4984 <= _203;
    end
    assign _5010 = { gnd,
                     _4984 };
    assign _5012 = _5010 + _5011;
    assign _5018 = _5012[8:8];
    assign _5019 = _5009 ? _5018 : g_extra_0;
    assign _5020 = _4981 ? _5019 : g_extra_0;
    assign _5022 = _864 ? _556 : _5020;
    assign _204 = _5022;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_extra_0 <= _556;
        else
            g_extra_0 <= _204;
    end
    assign _5003 = g_extra_0 ? _5002 : _4998;
    assign _4989 = { gnd,
                     g_ph };
    assign _5004 = _4989 == _5003;
    assign _4987 = ~ _1001;
    assign _4986 = ~ _995;
    assign _4988 = _4986 & _4987;
    assign _5005 = _4988 & _5004;
    assign _5008 = _896 ? _5007 : _5005;
    assign _4985 = ~ _386;
    assign _5009 = _4985 & _5008;
    assign _6313 = _5009 ? _2482 : _6311;
    assign _4980 = ~ _386;
    assign _6302 = ~ _3163;
    assign _6295 = _5785 ? _558 : _5780;
    assign _3004 = ~ _2984;
    assign _2978 = g_bitpos == _812;
    assign _206 = host_lane1_stuff_len;
    assign _6284 = g_run + _853;
    assign _6285 = _1094 ? _6284 : _812;
    assign _6280 = g_run + _853;
    assign _6276 = _1094 == g_last;
    assign _6274 = g_run == _812;
    assign _6275 = ~ _6274;
    assign _6277 = _6275 & _6276;
    assign _6281 = _6277 ? _6280 : _853;
    assign _6272 = _368 == _3342;
    assign _6286 = _6272 ? _6285 : _6281;
    assign _6287 = _1103 ? _6270 : _6286;
    assign _6266 = g_run + _853;
    assign _6267 = _4949 ? _6266 : _812;
    assign _6262 = g_run + _853;
    assign _6258 = _4949 == g_last;
    assign _6256 = g_run == _812;
    assign _6257 = ~ _6256;
    assign _6259 = _6257 & _6258;
    assign _6263 = _6259 ? _6262 : _853;
    assign _6254 = _368 == _3342;
    assign _6268 = _6254 ? _6267 : _6263;
    assign _5041 = _5040 ? _5038 : g_lim_0;
    assign _5042 = g_len_cap_0 ? _5041 : g_lim_0;
    assign _207 = _5042;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_lim_0 <= _583;
        else
            g_lim_0 <= _207;
    end
    assign _1260 = { _583,
                     g_lim_0 };
    assign _209 = host_lane1_frame_bits;
    assign _5033 = g_sr[3:0];
    assign _211 = host_lane1_len_max;
    assign _5034 = _211 < _5033;
    assign _5035 = _5034 ? _211 : _5033;
    assign _5037 = { _556,
                     _5035,
                     _812 };
    assign _213 = host_lane1_skip;
    assign _5028 = { _2772,
                     _213 };
    assign _5038 = _5028 + _5037;
    assign _5039 = { _583,
                     _5038 };
    assign _5040 = _5039 < _209;
    assign _5063 = _5040 ? _558 : g_len_known_0;
    assign _5049 = g_cnt[5:0];
    assign _5050 = _5049 == _352;
    assign _5045 = g_cnt[15:6];
    assign _5047 = _5045 == _3283;
    assign _5043 = ~ _354;
    assign _215 = host_lane1_len_en;
    assign _5044 = _215 & _5043;
    assign _5048 = _5044 & _5047;
    assign _5051 = _5048 & _5050;
    assign _5053 = _5051 ? _558 : g_len_cap_0;
    assign _5054 = _1263 ? _5053 : g_len_cap_0;
    assign _5055 = _1248 ? _5054 : g_len_cap_0;
    assign _5056 = _1103 ? g_len_cap_0 : _5055;
    assign _5057 = _1046 ? _5056 : g_len_cap_0;
    assign _5059 = g_len_cap_0 ? _556 : _5057;
    assign _5061 = _864 ? _556 : _5059;
    assign _216 = _5061;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_len_cap_0 <= _556;
        else
            g_len_cap_0 <= _216;
    end
    assign _5064 = g_len_cap_0 ? _5063 : g_len_known_0;
    assign _5066 = _864 ? _556 : _5064;
    assign _217 = _5066;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_len_known_0 <= _556;
        else
            g_len_known_0 <= _217;
    end
    assign _1261 = g_len_known_0 ? _1260 : _209;
    assign _6246 = g_cnt + _6800;
    assign _6247 = _1263 ? _6246 : _6244;
    assign _6248 = _1248 ? _6247 : _6244;
    assign _6221 = _1103 ? _6220 : _1094;
    assign _4946 = _4938[7:7];
    assign _4945 = _4938[6:6];
    assign _4944 = _4938[5:5];
    assign _4943 = _4938[4:4];
    assign _4942 = _4938[3:3];
    assign _4941 = _4938[2:2];
    assign _4940 = _4938[1:1];
    assign _4936 = _4928[7:7];
    assign _4935 = _4928[6:6];
    assign _4934 = _4928[5:5];
    assign _4933 = _4928[4:4];
    assign _4932 = _4928[3:3];
    assign _4931 = _4928[2:2];
    assign _4930 = _4928[1:1];
    assign _603 = _282[127:120];
    assign _602 = _282[119:112];
    assign _601 = _282[111:104];
    assign _600 = _282[103:96];
    assign _599 = _282[95:88];
    assign _598 = _282[87:80];
    assign _597 = _282[79:72];
    assign _596 = _282[71:64];
    assign _595 = _282[63:56];
    assign _594 = _282[55:48];
    assign _593 = _282[47:40];
    assign _592 = _282[39:32];
    assign _591 = _282[31:24];
    assign _590 = _282[23:16];
    assign _589 = _282[15:8];
    assign _5930 = f_pkt_g0 | f_pkt_g1;
    assign _5938 = _5930 | f_pkt_gh;
    assign _5929 = f_fetch_rd | f_sweeping;
    assign _5939 = _5929 | _5938;
    assign _5940 = _5939 | _5804;
    assign _5924 = f_store_we | f_rmw_go;
    assign _219 = host_rec_wdata;
    assign _5920 = _282[7:0];
    assign _5917 = _5825[3:0];
    assign _5919 = _5917 == _2684;
    assign _5921 = _5919 ? _5845 : _5920;
    assign _5915 = _282[15:8];
    assign _5912 = _5825[3:0];
    assign _5914 = _5912 == _3887;
    assign _5916 = _5914 ? _5845 : _5915;
    assign _5910 = _282[23:16];
    assign _5908 = 4'b0010;
    assign _5907 = _5825[3:0];
    assign _5909 = _5907 == _5908;
    assign _5911 = _5909 ? _5845 : _5910;
    assign _5905 = _282[31:24];
    assign _5903 = 4'b0011;
    assign _5902 = _5825[3:0];
    assign _5904 = _5902 == _5903;
    assign _5906 = _5904 ? _5845 : _5905;
    assign _5900 = _282[39:32];
    assign _5898 = 4'b0100;
    assign _5897 = _5825[3:0];
    assign _5899 = _5897 == _5898;
    assign _5901 = _5899 ? _5845 : _5900;
    assign _5895 = _282[47:40];
    assign _5893 = 4'b0101;
    assign _5892 = _5825[3:0];
    assign _5894 = _5892 == _5893;
    assign _5896 = _5894 ? _5845 : _5895;
    assign _5890 = _282[55:48];
    assign _5888 = 4'b0110;
    assign _5887 = _5825[3:0];
    assign _5889 = _5887 == _5888;
    assign _5891 = _5889 ? _5845 : _5890;
    assign _5885 = _282[63:56];
    assign _5883 = 4'b0111;
    assign _5882 = _5825[3:0];
    assign _5884 = _5882 == _5883;
    assign _5886 = _5884 ? _5845 : _5885;
    assign _5880 = _282[71:64];
    assign _5877 = _5825[3:0];
    assign _5879 = _5877 == _2561;
    assign _5881 = _5879 ? _5845 : _5880;
    assign _5875 = _282[79:72];
    assign _5873 = 4'b1001;
    assign _5872 = _5825[3:0];
    assign _5874 = _5872 == _5873;
    assign _5876 = _5874 ? _5845 : _5875;
    assign _5870 = _282[87:80];
    assign _5868 = 4'b1010;
    assign _5867 = _5825[3:0];
    assign _5869 = _5867 == _5868;
    assign _5871 = _5869 ? _5845 : _5870;
    assign _5865 = _282[95:88];
    assign _5863 = 4'b1011;
    assign _5862 = _5825[3:0];
    assign _5864 = _5862 == _5863;
    assign _5866 = _5864 ? _5845 : _5865;
    assign _5860 = _282[103:96];
    assign _5858 = 4'b1100;
    assign _5857 = _5825[3:0];
    assign _5859 = _5857 == _5858;
    assign _5861 = _5859 ? _5845 : _5860;
    assign _5855 = _282[111:104];
    assign _5853 = 4'b1101;
    assign _5852 = _5825[3:0];
    assign _5854 = _5852 == _5853;
    assign _5856 = _5854 ? _5845 : _5855;
    assign _5850 = _282[119:112];
    assign _5848 = 4'b1110;
    assign _5847 = _5825[3:0];
    assign _5849 = _5847 == _5848;
    assign _5851 = _5849 ? _5845 : _5850;
    assign _221 = host_pkt_wdata;
    assign _5074 = _5070 ? _221 : _5073;
    assign _222 = _5074;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5073 <= _583;
        else
            _5073 <= _222;
    end
    assign f_pkt_pd1 = g_byte;
    assign _5078 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _224 = _5078;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pkt_wd1 <= _583;
        else
            f_pkt_wd1 <= _224;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _5085 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _226 = _5085;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pkt_wd0 <= _583;
        else
            f_pkt_wd0 <= _226;
    end
    always @* begin
        case (_3148)
        0:
            _5845 = f_pkt_wd0;
        1:
            _5845 = f_pkt_wd1;
        2:
            _5845 = _5073;
        default:
            _5845 = _5073;
        endcase
    end
    assign _5844 = _282[127:120];
    assign _5842 = 4'b1111;
    assign _5841 = _5825[3:0];
    assign _5843 = _5841 == _5842;
    assign _5846 = _5843 ? _5845 : _5844;
    assign _5922 = { _5846,
                     _5851,
                     _5856,
                     _5861,
                     _5866,
                     _5871,
                     _5876,
                     _5881,
                     _5886,
                     _5891,
                     _5896,
                     _5901,
                     _5906,
                     _5911,
                     _5916,
                     _5921 };
    assign _5923 = f_store_we ? _219 : _5922;
    always @(posedge _473) begin
        if (_5924)
            _5925[_5840] <= _5923;
    end
    assign _5835 = f_pf_n[1:0];
    assign _5834 = f_beat_r[1:0];
    assign _5836 = _1393 ? _5835 : _5834;
    assign f_beat = { gnd,
                      _5836 };
    assign _5838 = f_beat[1:0];
    assign _5839 = { _1391,
                     _5838 };
    assign _5088 = 13'b0000000000001;
    assign _5089 = f_sw_cnt + _5088;
    assign _5087 = _4246 ? _3286 : f_sw_cnt;
    assign _5090 = f_sweeping ? _5089 : _5087;
    assign _227 = _5090;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_sw_cnt <= _3286;
        else
            f_sw_cnt <= _227;
    end
    assign _5832 = f_sw_cnt[11:4];
    assign _229 = host_rec_waddr;
    assign _5828 = f_pf_n[1:0];
    assign _4557 = _4539 ? _4518 : _4522;
    assign _4556 = _4542 ? _4527 : _4532;
    assign _4558 = _4553 ? _4557 : _4556;
    assign _4554 = _4542 | _4544;
    assign _4553 = _4539 | _4540;
    assign _4555 = _4553 | _4554;
    assign _4559 = _4555 ? _4558 : _4532;
    assign _4550 = _4521 ? _4518 : _4522;
    assign _4549 = _4530 ? _4527 : _4532;
    assign _4551 = _4546 ? _4550 : _4549;
    assign _4547 = _4530 | _4535;
    assign _4546 = _4521 | _4525;
    assign _4548 = _4546 | _4547;
    assign _4552 = _4548 ? _4551 : _4532;
    assign _2447 = _1981[62:62];
    assign _2446 = _2444 == _2684;
    assign _2448 = _2446 & _2447;
    assign _2449 = _2448 & f_tx_last;
    assign _2450 = ~ _2449;
    assign _2444 = _1981[61:58];
    always @* begin
        case (_2444)
        0:
            _2451 = _2450;
        1:
            _2451 = _1846;
        2:
            _2451 = _1850;
        3:
            _2451 = _1854;
        4:
            _2451 = f_tx_empty;
        5:
            _2451 = _1215;
        6:
            _2451 = f_flag6;
        7:
            _2451 = _1896;
        8:
            _2451 = _645;
        9:
            _2451 = _1123;
        10:
            _2451 = _1126;
        11:
            _2451 = _1129;
        12:
            _2451 = _899;
        13:
            _2451 = _1113;
        14:
            _2451 = _1904;
        default:
            _2451 = _1119;
        endcase
    end
    assign _2452 = _2451 ^ _2447;
    assign _4532 = _1981[110:105];
    assign _4533 = _4532 == _1391;
    assign _4534 = ~ _4533;
    assign f_valid3 = _1981[111:111];
    assign _4535 = f_valid3 & _4534;
    assign _4544 = _4535 & _2452;
    assign _2279 = _1975[62:62];
    assign _2278 = _2276 == _2684;
    assign _2280 = _2278 & _2279;
    assign _2281 = _2280 & f_tx_last;
    assign _2282 = ~ _2281;
    assign _2276 = _1975[61:58];
    always @* begin
        case (_2276)
        0:
            _2283 = _2282;
        1:
            _2283 = _1846;
        2:
            _2283 = _1850;
        3:
            _2283 = _1854;
        4:
            _2283 = f_tx_empty;
        5:
            _2283 = _1215;
        6:
            _2283 = f_flag6;
        7:
            _2283 = _1896;
        8:
            _2283 = _645;
        9:
            _2283 = _1123;
        10:
            _2283 = _1126;
        11:
            _2283 = _1129;
        12:
            _2283 = _899;
        13:
            _2283 = _1113;
        14:
            _2283 = _1904;
        default:
            _2283 = _1119;
        endcase
    end
    assign _2284 = _2283 ^ _2279;
    assign _4527 = _1975[110:105];
    assign _4528 = _4527 == _1391;
    assign _4529 = ~ _4528;
    assign f_valid2 = _1975[111:111];
    assign _4530 = f_valid2 & _4529;
    assign _4542 = _4530 & _2284;
    assign _2112 = _1969[62:62];
    assign _2111 = _2109 == _2684;
    assign _2113 = _2111 & _2112;
    assign _2114 = _2113 & f_tx_last;
    assign _2115 = ~ _2114;
    assign _2109 = _1969[61:58];
    always @* begin
        case (_2109)
        0:
            _2116 = _2115;
        1:
            _2116 = _1846;
        2:
            _2116 = _1850;
        3:
            _2116 = _1854;
        4:
            _2116 = f_tx_empty;
        5:
            _2116 = _1215;
        6:
            _2116 = f_flag6;
        7:
            _2116 = _1896;
        8:
            _2116 = _645;
        9:
            _2116 = _1123;
        10:
            _2116 = _1126;
        11:
            _2116 = _1129;
        12:
            _2116 = _899;
        13:
            _2116 = _1113;
        14:
            _2116 = _1904;
        default:
            _2116 = _1119;
        endcase
    end
    assign _2117 = _2116 ^ _2112;
    assign _4522 = _1969[110:105];
    assign _4523 = _4522 == _1391;
    assign _4524 = ~ _4523;
    assign _4525 = f_valid1 & _4524;
    assign _4540 = _4525 & _2117;
    assign _5094 = _1103 ? _558 : _5092;
    assign _5092 = _1061 ? _558 : _1119;
    assign _5095 = _1046 ? _5094 : _5092;
    assign _5097 = _864 ? _556 : _5095;
    assign _5099 = _862 ? _556 : _5097;
    assign _230 = _5099;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1119 <= _556;
        else
            _1119 <= _230;
    end
    assign _5389 = _5118[7:0];
    assign _5390 = _5389 == _5188;
    assign _5355 = _5118[7:0];
    assign _5356 = _5355 + _5188;
    assign _5357 = { _583,
                     _5356 };
    assign _5351 = 16'b1010000000000001;
    assign _5349 = _5343[15:1];
    assign _5350 = { _556,
                     _5349 };
    assign _5352 = _5350 ^ _5351;
    assign _5346 = _5343[15:1];
    assign _5347 = { _556,
                     _5346 };
    assign _5339 = _5333[15:1];
    assign _5340 = { _556,
                     _5339 };
    assign _5342 = _5340 ^ _5351;
    assign _5336 = _5333[15:1];
    assign _5337 = { _556,
                     _5336 };
    assign _5329 = _5323[15:1];
    assign _5330 = { _556,
                     _5329 };
    assign _5332 = _5330 ^ _5351;
    assign _5326 = _5323[15:1];
    assign _5327 = { _556,
                     _5326 };
    assign _5319 = _5313[15:1];
    assign _5320 = { _556,
                     _5319 };
    assign _5322 = _5320 ^ _5351;
    assign _5316 = _5313[15:1];
    assign _5317 = { _556,
                     _5316 };
    assign _5309 = _5303[15:1];
    assign _5310 = { _556,
                     _5309 };
    assign _5312 = _5310 ^ _5351;
    assign _5306 = _5303[15:1];
    assign _5307 = { _556,
                     _5306 };
    assign _5299 = _5293[15:1];
    assign _5300 = { _556,
                     _5299 };
    assign _5302 = _5300 ^ _5351;
    assign _5296 = _5293[15:1];
    assign _5297 = { _556,
                     _5296 };
    assign _5289 = _5283[15:1];
    assign _5290 = { _556,
                     _5289 };
    assign _5292 = _5290 ^ _5351;
    assign _5286 = _5283[15:1];
    assign _5287 = { _556,
                     _5286 };
    assign _5279 = _5273[15:1];
    assign _5280 = { _556,
                     _5279 };
    assign _5282 = _5280 ^ _5351;
    assign _5276 = _5273[15:1];
    assign _5277 = { _556,
                     _5276 };
    assign _5272 = { _583,
                     _5188 };
    assign _5273 = _5118 ^ _5272;
    assign _5274 = _5273[0:0];
    assign _5283 = _5274 ? _5282 : _5277;
    assign _5284 = _5283[0:0];
    assign _5293 = _5284 ? _5292 : _5287;
    assign _5294 = _5293[0:0];
    assign _5303 = _5294 ? _5302 : _5297;
    assign _5304 = _5303[0:0];
    assign _5313 = _5304 ? _5312 : _5307;
    assign _5314 = _5313[0:0];
    assign _5323 = _5314 ? _5322 : _5317;
    assign _5324 = _5323[0:0];
    assign _5333 = _5324 ? _5332 : _5327;
    assign _5334 = _5333[0:0];
    assign _5343 = _5334 ? _5342 : _5337;
    assign _5344 = _5343[0:0];
    assign _5353 = _5344 ? _5352 : _5347;
    assign _5267 = 8'b00000111;
    assign _5264 = _5259[6:0];
    assign _5266 = { _5264,
                     _556 };
    assign _5268 = _5266 ^ _5267;
    assign _5261 = _5259[6:0];
    assign _5263 = { _5261,
                     _556 };
    assign _5254 = _5249[6:0];
    assign _5256 = { _5254,
                     _556 };
    assign _5258 = _5256 ^ _5267;
    assign _5251 = _5249[6:0];
    assign _5253 = { _5251,
                     _556 };
    assign _5244 = _5239[6:0];
    assign _5246 = { _5244,
                     _556 };
    assign _5248 = _5246 ^ _5267;
    assign _5241 = _5239[6:0];
    assign _5243 = { _5241,
                     _556 };
    assign _5234 = _5229[6:0];
    assign _5236 = { _5234,
                     _556 };
    assign _5238 = _5236 ^ _5267;
    assign _5231 = _5229[6:0];
    assign _5233 = { _5231,
                     _556 };
    assign _5224 = _5219[6:0];
    assign _5226 = { _5224,
                     _556 };
    assign _5228 = _5226 ^ _5267;
    assign _5221 = _5219[6:0];
    assign _5223 = { _5221,
                     _556 };
    assign _5214 = _5209[6:0];
    assign _5216 = { _5214,
                     _556 };
    assign _5218 = _5216 ^ _5267;
    assign _5211 = _5209[6:0];
    assign _5213 = { _5211,
                     _556 };
    assign _5204 = _5199[6:0];
    assign _5206 = { _5204,
                     _556 };
    assign _5208 = _5206 ^ _5267;
    assign _5201 = _5199[6:0];
    assign _5203 = { _5201,
                     _556 };
    assign _5194 = _5189[6:0];
    assign _5196 = { _5194,
                     _556 };
    assign _5198 = _5196 ^ _5267;
    assign _5191 = _5189[6:0];
    assign _5193 = { _5191,
                     _556 };
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5187 <= _583;
        else
            _5187 <= _5184;
    end
    assign _5121 = _237[2:2];
    assign _5188 = _5121 ? _5187 : f_eng_d;
    assign _5120 = _5118[7:0];
    assign _5189 = _5120 ^ _5188;
    assign _5190 = _5189[7:7];
    assign _5199 = _5190 ? _5198 : _5193;
    assign _5200 = _5199[7:7];
    assign _5209 = _5200 ? _5208 : _5203;
    assign _5210 = _5209[7:7];
    assign _5219 = _5210 ? _5218 : _5213;
    assign _5220 = _5219[7:7];
    assign _5229 = _5220 ? _5228 : _5223;
    assign _5230 = _5229[7:7];
    assign _5239 = _5230 ? _5238 : _5233;
    assign _5240 = _5239[7:7];
    assign _5249 = _5240 ? _5248 : _5243;
    assign _5250 = _5249[7:7];
    assign _5259 = _5250 ? _5258 : _5253;
    assign _5260 = _5259[7:7];
    assign _5269 = _5260 ? _5268 : _5263;
    assign _5270 = { _583,
                     _5269 };
    assign _5114 = _5100 == _3342;
    assign _5117 = _5114 ? _3268 : _2482;
    assign _5361 = _5100 == _2772;
    assign _5363 = _5361 ? _2482 : _5117;
    assign _5359 = _5109 ? _5358 : _568;
    assign _5364 = _5103 ? _5363 : _5359;
    assign _231 = _5364;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _568 <= _2482;
        else
            _568 <= _231;
    end
    assign _5380 = _5109 ? _556 : _5112;
    assign _5376 = f_w_rx_pin[2:2];
    assign _5374 = f_w_rx_op == _2772;
    assign _5375 = _2499 & _5374;
    assign _5377 = _5375 & _5376;
    assign _5372 = _5371 | _332;
    assign _5378 = _5372 | _5377;
    assign _5382 = _5378 ? _558 : _5380;
    assign _5384 = _5103 ? _556 : _5382;
    assign _232 = _5384;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5112 <= _556;
        else
            _5112 <= _232;
    end
    assign _5118 = _5112 ? _5117 : _568;
    always @* begin
        case (_5100)
        0:
            _5358 = _5118;
        1:
            _5358 = _5270;
        2:
            _5358 = _5353;
        default:
            _5358 = _5357;
        endcase
    end
    assign _5388 = _5358 == _2482;
    assign _5386 = _5100 == _2693;
    assign _5391 = _5386 ? _5390 : _5388;
    assign _5105 = f_act_en & _2961;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5108 <= _556;
        else
            _5108 <= _5105;
    end
    assign _5104 = _237[2:2];
    assign _5109 = _5104 ? _5108 : f_eng_push;
    assign _5392 = _5109 ? _5391 : _1903;
    assign _5100 = _237[1:0];
    assign _5102 = _5100 == _2772;
    assign _5103 = _510 | _5102;
    assign _5394 = _5103 ? _556 : _5392;
    assign _233 = _5394;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1903 <= _556;
        else
            _1903 <= _233;
    end
    assign _5397 = _1248 ? _5396 : g_sr;
    assign _5398 = _1103 ? g_sr : _5397;
    assign _5399 = _1046 ? _5398 : g_sr;
    assign _5401 = _864 ? _2482 : _5399;
    assign _234 = _5401;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_sr <= _2482;
        else
            g_sr <= _234;
    end
    assign _5395 = g_sr[14:0];
    assign _5396 = { _5395,
                     _1094 };
    assign _5403 = _5396 ^ _241;
    assign _5404 = _5403 & _239;
    assign _5406 = _5404 == _2482;
    assign _5402 = ~ _354;
    assign _5407 = _5402 & _5406;
    assign _5409 = _5407 ? _558 : _1116;
    assign _5410 = _1248 ? _5409 : _1116;
    assign _5411 = _1103 ? _1116 : _5410;
    assign _5412 = _1046 ? _5411 : _1116;
    assign _5414 = _864 ? _556 : _5412;
    assign _5416 = _862 ? _556 : _5414;
    assign _235 = _5416;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1116 <= _556;
        else
            _1116 <= _235;
    end
    assign _237 = host_crc_cfg;
    assign _1897 = _237[1:0];
    assign _1899 = _1897 == _2772;
    assign _1900 = ~ _1899;
    assign _1904 = _1900 ? _1903 : _1116;
    assign _239 = host_lane1_sync_mask;
    assign _241 = host_lane1_sync;
    assign _5449 = g_crc[31:16];
    assign _5450 = _5449 ^ _241;
    assign _5451 = _5450 & _239;
    assign _5453 = _5451 == _2482;
    assign _5424 = _1094 == _4711;
    assign _5425 = ~ _5424;
    assign _5427 = _5423 ? _5426 : g_crc_bad;
    assign _5428 = _1248 ? _5427 : g_crc_bad;
    assign _5429 = _1103 ? g_crc_bad : _5428;
    assign _5430 = _1046 ? _5429 : g_crc_bad;
    assign _5432 = _864 ? _556 : _5430;
    assign _242 = _5432;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_crc_bad <= _556;
        else
            g_crc_bad <= _242;
    end
    assign _5426 = g_crc_bad | _5425;
    assign _5443 = ~ _5426;
    assign _5442 = g_left == _6639;
    assign _5444 = _5442 ? _5443 : _1113;
    assign _5445 = _5423 ? _5444 : _1113;
    assign _5446 = _1248 ? _5445 : _1113;
    assign _5447 = _1103 ? _1113 : _5446;
    assign _5448 = _1046 ? _5447 : _1113;
    assign _5436 = ~ _862;
    assign _5434 = ~ _864;
    assign _5433 = g_rx_push & _354;
    assign _5435 = _5433 & _5434;
    assign _5437 = _5435 & _5436;
    assign _243 = _5437;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_resid_chk <= _556;
        else
            g_resid_chk <= _243;
    end
    assign _5454 = g_resid_chk ? _5453 : _5448;
    assign _5456 = _864 ? _556 : _5454;
    assign _5458 = _862 ? _556 : _5456;
    assign _244 = _5458;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1113 <= _556;
        else
            _1113 <= _244;
    end
    assign _5523 = _852 ? _558 : _5521;
    assign _5494 = _1192 ? _5493 : _5461;
    assign _5495 = _1184 ? _5494 : _5461;
    assign _245 = _5495;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5461 <= _556;
        else
            _5461 <= _245;
    end
    assign _5507 = ~ _5493;
    assign _5505 = ~ f_lane0_out;
    assign _5506 = _5493 ? f_lane0_out : _5505;
    always @* begin
        case (_438)
        0:
            _5508 = _5493;
        1:
            _5508 = _5506;
        2:
            _5508 = _5507;
        default:
            _5508 = _5493;
        endcase
    end
    assign _5509 = _1192 ? _5508 : _558;
    assign _5510 = _1184 ? _5509 : f_lane0_out;
    assign _5502 = ~ _1183;
    assign _5499 = _438 == _3342;
    assign _5496 = ~ _447;
    assign _5497 = _615 & _5496;
    assign _5500 = _5497 & _5499;
    assign _5501 = _5500 & _794;
    assign _5503 = _5501 & _5502;
    assign _5511 = _5503 ? _5461 : _5510;
    assign _5513 = _810 ? _558 : _5511;
    assign _5515 = _1167 ? _558 : _5513;
    assign _5517 = _610 ? _558 : _5515;
    assign _5519 = _608 ? _558 : _5517;
    assign _246 = _5519;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _246;
    end
    assign _808 = _628 == f_lane0_out;
    assign _809 = ~ _808;
    assign _802 = _438 == _3342;
    assign _803 = ~ _802;
    assign _799 = ~ _442;
    assign _248 = host_lane0_readback;
    assign _796 = ~ _447;
    assign _797 = _615 & _796;
    assign _798 = _797 & _248;
    assign _800 = _798 & _799;
    assign _804 = _800 & _803;
    assign _805 = _804 & _794;
    assign _810 = _805 & _809;
    assign _5521 = _810 ? _558 : _1129;
    assign _5524 = _795 ? _5523 : _5521;
    assign _5526 = _610 ? _556 : _5524;
    assign _5528 = _608 ? _556 : _5526;
    assign _249 = _5528;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1129 <= _556;
        else
            _1129 <= _249;
    end
    assign _5531 = _1132 ? _5530 : g_sr_0;
    assign _5532 = _852 ? g_sr_0 : _5531;
    assign _5533 = _795 ? _5532 : g_sr_0;
    assign _5535 = _610 ? _2482 : _5533;
    assign _250 = _5535;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_sr_0 <= _2482;
        else
            g_sr_0 <= _250;
    end
    assign _5529 = g_sr_0[14:0];
    assign _5530 = { _5529,
                     _843 };
    assign _5537 = _5530 ^ _255;
    assign _5538 = _5537 & _253;
    assign _5540 = _5538 == _2482;
    assign _5536 = ~ _410;
    assign _5541 = _5536 & _5540;
    assign _5543 = _5541 ? _558 : _1126;
    assign _5544 = _1132 ? _5543 : _1126;
    assign _5545 = _852 ? _1126 : _5544;
    assign _5546 = _795 ? _5545 : _1126;
    assign _5548 = _610 ? _556 : _5546;
    assign _5550 = _608 ? _556 : _5548;
    assign _251 = _5550;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1126 <= _556;
        else
            _1126 <= _251;
    end
    assign _253 = host_lane0_sync_mask;
    assign _255 = host_lane0_sync;
    assign _5583 = g_crc_0[31:16];
    assign _5584 = _5583 ^ _255;
    assign _5585 = _5584 & _253;
    assign _5587 = _5585 == _2482;
    assign _5558 = _843 == _5466;
    assign _5559 = ~ _5558;
    assign _5561 = _5557 ? _5560 : g_crc_bad_0;
    assign _5562 = _1132 ? _5561 : g_crc_bad_0;
    assign _5563 = _852 ? g_crc_bad_0 : _5562;
    assign _5564 = _795 ? _5563 : g_crc_bad_0;
    assign _5566 = _610 ? _556 : _5564;
    assign _256 = _5566;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_crc_bad_0 <= _556;
        else
            g_crc_bad_0 <= _256;
    end
    assign _5560 = g_crc_bad_0 | _5559;
    assign _5577 = ~ _5560;
    assign _5576 = g_left_0 == _6639;
    assign _5578 = _5576 ? _5577 : _1123;
    assign _5579 = _5557 ? _5578 : _1123;
    assign _5580 = _1132 ? _5579 : _1123;
    assign _5581 = _852 ? _1123 : _5580;
    assign _5582 = _795 ? _5581 : _1123;
    assign _5570 = ~ _608;
    assign _5568 = ~ _610;
    assign _5567 = g_rx_push_0 & _410;
    assign _5569 = _5567 & _5568;
    assign _5571 = _5569 & _5570;
    assign _257 = _5571;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_resid_chk_0 <= _556;
        else
            g_resid_chk_0 <= _257;
    end
    assign _5588 = g_resid_chk_0 ? _5587 : _5582;
    assign _5590 = _610 ? _556 : _5588;
    assign _5592 = _608 ? _556 : _5590;
    assign _258 = _5592;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1123 <= _556;
        else
            _1123 <= _258;
    end
    assign _260 = host_match_addr;
    assign _1895 = f_rx_sr[7:1];
    assign _1896 = _1895 == _260;
    assign _1891 = _1877[7:7];
    assign _1889 = _1877[6:6];
    assign _1887 = _1877[5:5];
    assign _1885 = _1877[4:4];
    assign _1883 = _1877[3:3];
    assign _1881 = _1877[2:2];
    assign _1879 = _1877[1:1];
    assign _5607 = f_w_rx_op == _3342;
    assign _5605 = f_w_rx_op == _2721;
    assign _5608 = _5605 | _5607;
    assign _5609 = _2499 & _5608;
    assign _5656 = _5609 ? _5655 : _583;
    assign _5658 = _5603 ? _583 : _5656;
    assign _261 = _5658;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1877 <= _583;
        else
            _1877 <= _261;
    end
    assign _1878 = _1877[0:0];
    assign _1880 = _1878 ^ _1879;
    assign _1882 = _1880 ^ _1881;
    assign _1884 = _1882 ^ _1883;
    assign _1886 = _1884 ^ _1885;
    assign _1888 = _1886 ^ _1887;
    assign _1890 = _1888 ^ _1889;
    assign _1892 = _1890 ^ _1891;
    assign _5599 = f_w_rx_pin[1:1];
    assign _5598 = f_w_rx_op == _2693;
    assign _5600 = _5598 & _5599;
    assign _5595 = f_w_rx_pin[2:2];
    assign _5594 = f_w_rx_op == _2772;
    assign _5596 = _5594 & _5595;
    assign _5601 = _5596 | _5600;
    assign _5602 = _2499 & _5601;
    assign _5603 = _510 | _5602;
    assign _5660 = _5603 ? _556 : _1893;
    assign _262 = _5660;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1874 <= _556;
        else
            _1874 <= _262;
    end
    assign _1893 = _1874 ^ _1892;
    assign _1870 = f_rx_sr[7:7];
    assign _1868 = f_rx_sr[6:6];
    assign _1866 = f_rx_sr[5:5];
    assign _1864 = f_rx_sr[4:4];
    assign _1862 = f_rx_sr[3:3];
    assign _1860 = f_rx_sr[2:2];
    assign _1858 = f_rx_sr[1:1];
    assign _1857 = f_rx_sr[0:0];
    assign _1859 = _1857 ^ _1858;
    assign _1861 = _1859 ^ _1860;
    assign _1863 = _1861 ^ _1862;
    assign _1865 = _1863 ^ _1864;
    assign _1867 = _1865 ^ _1866;
    assign _1869 = _1867 ^ _1868;
    assign _1871 = _1869 ^ _1870;
    assign _264 = host_par_run;
    assign f_flag6 = _264 ? _1893 : _1871;
    assign _5698 = f_rx_used + _6639;
    assign _5696 = f_rx_used - _6639;
    assign _5699 = _3954 ? _5698 : _5696;
    assign _5692 = f_rx_rc - _6639;
    assign _5693 = _3968 ? _5692 : f_rx_rc;
    assign _5688 = ~ _332;
    assign _5682 = ~ f_eng_push;
    assign _5683 = _5371 & _5682;
    assign _5671 = _5371 & f_eng_push;
    assign _5670 = _5669 | _5371;
    assign _5672 = _2544 ? _5671 : _5670;
    assign _5665 = ~ _2544;
    assign _5666 = _5665 & _5371;
    assign _5673 = f_eng_wait ? _5672 : _5666;
    assign _5662 = ~ f_eng_push;
    assign _5661 = ~ f_eng_wait;
    assign _5663 = _5661 & _5662;
    assign _5664 = _332 | _5663;
    assign _5675 = _5664 ? _556 : _5673;
    assign _265 = _5675;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5669 <= _556;
        else
            _5669 <= _265;
    end
    assign _5684 = _5669 | _5683;
    assign _5681 = f_eng_wait & _2544;
    assign _5685 = _5681 & _5684;
    assign _5678 = ~ f_eng_push;
    assign _5679 = _5678 | _2544;
    assign _5367 = f_w_rx_pin[1:1];
    assign _5365 = ~ f_entry_now;
    assign _5366 = _2517 & _5365;
    assign _5368 = _5366 & _5367;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5371 <= _556;
        else
            _5371 <= _5368;
    end
    assign _5676 = ~ f_eng_wait;
    assign _5677 = _5676 & _5371;
    assign _5680 = _5677 & _5679;
    assign _5686 = _5680 | _5685;
    assign _266 = _5686;
    assign _5689 = _266 & _5688;
    assign _5687 = ~ _330;
    assign _5690 = _5687 | _5689;
    assign _5701 = _5690 ? _5700 : _5693;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5704 <= _1390;
        else
            _5704 <= _5701;
    end
    assign f_rx_rc = _5704;
    assign _3950 = f_rx_rc == _1390;
    assign _3967 = ~ _3950;
    assign _269 = host_rx_pop;
    assign _3968 = _269 & _3967;
    assign _3953 = ~ _332;
    assign _3951 = ~ _1215;
    assign _5711 = ~ _5710;
    assign _5707 = f_eng_wait | f_eng_push;
    assign _5705 = _1247 | _1329;
    assign _5706 = _1213 | _5705;
    assign _5708 = _5706 | _5707;
    assign _5712 = _5708 & _5711;
    assign f_rx_push = _5712;
    assign _3952 = f_rx_push & _3951;
    assign _3954 = _3952 & _3953;
    assign _5694 = _3954 ^ _3968;
    assign _5700 = _5694 ? _5699 : f_rx_used;
    assign _5713 = _332 ? _5693 : _5700;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5716 <= _1390;
        else
            _5716 <= _5713;
    end
    assign f_rx_used = _5716;
    assign _1215 = f_rx_used == _2688;
    assign _1854 = f_rx_sr[0:0];
    assign _5736 = f_tx_sr[7:1];
    assign _5737 = { vdd,
                     _5736 };
    assign _5732 = f_tx_sr[7:4];
    assign _5733 = { _5842,
                     _5732 };
    assign _5729 = f_tx_sr[7:2];
    assign _5730 = { _2693,
                     _5729 };
    assign _5726 = f_tx_sr[7:1];
    assign _5727 = { vdd,
                     _5726 };
    assign _4215 = f_w_rx_pin[1:0];
    assign _4213 = f_w_rx_op == _2772;
    assign _4216 = _4213 ? _4215 : _2772;
    always @* begin
        case (_4216)
        0:
            _5735 = _5727;
        1:
            _5735 = _5730;
        2:
            _5735 = _5733;
        default:
            _5735 = _1236;
        endcase
    end
    assign _5738 = f_entry_now ? _5737 : _5735;
    assign _5724 = _5184[7:7];
    assign _5723 = _5184[6:6];
    assign _5722 = _5184[5:5];
    assign _5721 = _5184[4:4];
    assign _5720 = _5184[3:3];
    assign _5719 = _5184[2:2];
    assign _5718 = _5184[1:1];
    assign _5717 = _5184[0:0];
    assign _5725 = { _5717,
                     _5718,
                     _5719,
                     _5720,
                     _5721,
                     _5722,
                     _5723,
                     _5724 };
    assign _5184 = f_tx_empty ? _1236 : _4924;
    always @* begin
        case (f_a_tx_op)
        0:
            _5739 = f_tx_sr;
        1:
            _5739 = _5184;
        2:
            _5739 = _5725;
        default:
            _5739 = _5738;
        endcase
    end
    assign _5740 = f_act_en ? _5739 : f_tx_sr;
    assign _272 = _5740;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tx_sr <= _583;
        else
            f_tx_sr <= _272;
    end
    assign _1850 = f_tx_sr[0:0];
    assign _274 = host_cnt_b;
    assign _5753 = _571 + _1240;
    assign _276 = host_cnt_a;
    assign _278 = host_cnt_updown;
    assign _5754 = _278 ? _5753 : _276;
    assign _5751 = _571 - _1240;
    assign _5747 = _1503[30:29];
    assign _5746 = _1496[30:29];
    assign _5748 = _1393 ? _5747 : _5746;
    assign _5744 = _1981[99:98];
    assign _5743 = _1975[99:98];
    assign _5742 = _1969[99:98];
    assign _5741 = _1422[99:98];
    always @* begin
        case (f_winner)
        0:
            _5745 = _5741;
        1:
            _5745 = _5742;
        2:
            _5745 = _5743;
        default:
            _5745 = _5744;
        endcase
    end
    assign _5749 = f_entry_now ? _5748 : _5745;
    always @* begin
        case (_5749)
        0:
            _5755 = _571;
        1:
            _5755 = _5751;
        2:
            _5755 = _5754;
        default:
            _5755 = _274;
        endcase
    end
    assign _5756 = f_act_en ? _5755 : _571;
    assign _279 = _5756;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _571 <= _583;
        else
            _571 <= _279;
    end
    assign _1846 = _571 == _583;
    assign f_tx_head_mark = _4923[8:8];
    assign _5763 = ~ f_tx_empty;
    assign _5765 = _5763 & f_tx_head_mark;
    assign _5760 = f_a_tx_op == _3342;
    assign _5758 = f_a_tx_op == _2721;
    assign _5761 = _5758 | _5760;
    assign _5762 = f_act_en & _5761;
    assign _5766 = _5762 ? _5765 : f_tx_last;
    assign _280 = _5766;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_tx_last <= _556;
        else
            f_tx_last <= _280;
    end
    assign _1838 = _1422[62:62];
    assign _1837 = _1835 == _2684;
    assign _1839 = _1837 & _1838;
    assign _1843 = _1839 & f_tx_last;
    assign _1844 = ~ _1843;
    assign _1835 = _1422[61:58];
    always @* begin
        case (_1835)
        0:
            _1905 = _1844;
        1:
            _1905 = _1846;
        2:
            _1905 = _1850;
        3:
            _1905 = _1854;
        4:
            _1905 = f_tx_empty;
        5:
            _1905 = _1215;
        6:
            _1905 = f_flag6;
        7:
            _1905 = _1896;
        8:
            _1905 = _645;
        9:
            _1905 = _1123;
        10:
            _1905 = _1126;
        11:
            _1905 = _1129;
        12:
            _1905 = _899;
        13:
            _1905 = _1113;
        14:
            _1905 = _1904;
        default:
            _1905 = _1119;
        endcase
    end
    assign _1906 = _1905 ^ _1838;
    assign _4539 = _4521 & _1906;
    assign _4541 = _4539 | _4540;
    assign _4543 = _4541 | _4542;
    assign _4545 = _4543 | _4544;
    assign _4560 = _4545 ? _4559 : _4552;
    assign _5767 = _4564 ? _4560 : f_pf_loc;
    assign _281 = _5767;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pf_loc <= _1390;
        else
            f_pf_loc <= _281;
    end
    assign _5829 = { f_pf_loc,
                     _5828 };
    assign _5827 = _5826[11:4];
    assign _5830 = _5804 ? _5829 : _5827;
    assign _5831 = f_store_we ? _229 : _5830;
    assign _5833 = f_sweeping ? _5832 : _5831;
    assign _5840 = f_fetch_rd ? _5839 : _5833;
    assign _5926 = _5925[_5840];
    always @(posedge _473) begin
        if (_5940)
            _5941 <= _5926;
    end
    assign _282 = _5941;
    assign _588 = _282[7:0];
    always @* begin
        case (_3148)
        0:
            _5825 = f_pkt_wa0;
        1:
            _5825 = f_pkt_wa1;
        2:
            _5825 = _5812;
        default:
            _5825 = _5812;
        endcase
    end
    assign _5822 = f_pkt_addr0[11:0];
    assign _5942 = f_pkt_addr0[11:0];
    assign _5943 = f_pkt_acc0 ? _5942 : f_pkt_wa0;
    assign _283 = _5943;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pkt_wa0 <= _2782;
        else
            f_pkt_wa0 <= _283;
    end
    assign _5823 = f_pkt_tx_req0 ? _5822 : f_pkt_wa0;
    assign _5816 = f_pkt_addr1[11:0];
    assign _5944 = f_pkt_addr1[11:0];
    assign _5945 = f_pkt_acc1 ? _5944 : f_pkt_wa1;
    assign _284 = _5945;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pkt_wa1 <= _2782;
        else
            f_pkt_wa1 <= _284;
    end
    assign _5817 = f_pkt_tx_req1 ? _5816 : f_pkt_wa1;
    assign _5069 = ~ f_sweeping;
    assign _286 = host_pkt_addr;
    assign _3064 = { gnd,
                     _286 };
    assign _3067 = _3064 < _3066;
    assign _3068 = _289 & _3067;
    assign _5949 = ~ _5948;
    assign _5950 = f_pkt_gh & _5949;
    assign _287 = _5950;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _581 <= _556;
        else
            _581 <= _287;
    end
    assign _5956 = _3148 == _3342;
    assign _5957 = f_rmw_go & _5956;
    assign _289 = host_pkt_we;
    assign _5951 = _5070 ? _289 : _5948;
    assign _290 = _5951;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5948 <= _556;
        else
            _5948 <= _290;
    end
    assign _5953 = ~ _5948;
    assign _5934 = f_pkt_tx_req1 | _5790;
    assign _5935 = ~ _5934;
    assign _5931 = f_pkt_tx_req0 | _4692;
    assign _5932 = ~ _5931;
    assign _5933 = _4672 & _5932;
    assign _5936 = _5933 & _5935;
    assign f_pkt_gh = _5936 & _5796;
    assign _5954 = f_pkt_gh & _5953;
    assign _5958 = _5954 | _5957;
    assign _5960 = _5958 ? _556 : _5796;
    assign _5962 = _5070 ? _558 : _5960;
    assign _5964 = f_spec_we ? _556 : _5962;
    assign _291 = _5964;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5796 <= _556;
        else
            _5796 <= _291;
    end
    assign _5965 = _5796 | _581;
    assign _292 = _5965;
    assign _3069 = _292 | _3068;
    assign _3070 = _294 & _3069;
    assign _5067 = ~ _3070;
    assign _294 = host_pkt_req;
    assign _5068 = _294 & _5067;
    assign _5070 = _5068 & _5069;
    assign _5966 = _5070 ? _286 : _5812;
    assign _295 = _5966;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5812 <= _2782;
        else
            _5812 <= _295;
    end
    assign _5818 = f_pkt_g1 ? _5817 : _5812;
    assign _5824 = f_pkt_g0 ? _5823 : _5818;
    assign _5826 = f_rmw_go ? _5825 : _5824;
    assign _5967 = _5826[3:0];
    assign _296 = _5967;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _587 <= _2684;
        else
            _587 <= _296;
    end
    always @* begin
        case (_587)
        0:
            _604 = _588;
        1:
            _604 = _589;
        2:
            _604 = _590;
        3:
            _604 = _591;
        4:
            _604 = _592;
        5:
            _604 = _593;
        6:
            _604 = _594;
        7:
            _604 = _595;
        8:
            _604 = _596;
        9:
            _604 = _597;
        10:
            _604 = _598;
        11:
            _604 = _599;
        12:
            _604 = _600;
        13:
            _604 = _601;
        14:
            _604 = _602;
        default:
            _604 = _603;
        endcase
    end
    assign _5789 = _376 & _390;
    assign _5790 = _5789 & f_pkt_wv1;
    assign _3161 = f_pkt_addr1 < _3066;
    assign _3162 = ~ _3161;
    assign _3156 = { gnd,
                     _574 };
    assign _298 = host_pkt1_start;
    assign _3155 = { gnd,
                     _298 };
    assign f_pkt_addr1 = _3155 + _3156;
    assign _3158 = f_pkt_addr1[12:12];
    assign _3159 = ~ _3158;
    assign _300 = host_pkt1_len;
    assign _5980 = 12'b000000000001;
    assign _5981 = _574 + _5980;
    assign _5978 = _574 + _5980;
    assign _5976 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5979 = _5976 ? _5978 : _574;
    assign _3150 = _3148 == _2721;
    assign f_pkt_wr1 = f_rmw_go & _3150;
    assign _5969 = f_pkt_wr1 ? _556 : f_pkt_wv1;
    assign _5971 = f_pkt_acc1 ? _558 : _5969;
    assign _5973 = f_spec_we ? _556 : _5971;
    assign _301 = _5973;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pkt_wv1 <= _556;
        else
            f_pkt_wv1 <= _301;
    end
    assign _3126 = ~ f_pkt_wv1;
    assign _3152 = _3126 | f_pkt_wr1;
    assign _3121 = _376 & _390;
    assign f_pkt_push1 = _1326 & _3121;
    assign _3153 = f_pkt_push1 & _3152;
    assign f_pkt_acc1 = _3153 & _3163;
    assign _5982 = f_pkt_acc1 ? _5981 : _5979;
    assign _5984 = _5975 ? _2782 : _5982;
    assign _302 = _5984;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _574 <= _2782;
        else
            _574 <= _302;
    end
    assign _3154 = _574 < _300;
    assign _3160 = _3154 & _3159;
    assign _3163 = _3160 & _3162;
    assign _5786 = ~ _5785;
    assign _5781 = ~ _5780;
    assign _3022 = _891 | _869;
    assign _5992 = _5975 ? _558 : _5775;
    assign _5994 = _5990 ? _556 : _5992;
    assign _303 = _5994;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5775 <= _556;
        else
            _5775 <= _303;
    end
    assign _5771 = ~ _390;
    assign _5772 = _376 & _5771;
    assign _5776 = _5772 & _5775;
    assign _5777 = _5776 & _3022;
    assign _5782 = _5777 & _5781;
    assign _5787 = _5782 & _5786;
    assign f_pkt_tx_req1 = _5787 & _3163;
    assign _5808 = f_pkt_tx_req1 | _5790;
    assign _6018 = f_pkt_wr0 ? _556 : f_pkt_wv0;
    assign _500 = 7'b1000000;
    assign _5998 = _500 < _305;
    assign _305 = host_spec_locs;
    assign _5996 = _305 == _3337;
    assign _5999 = _5996 | _5998;
    assign _6001 = _5999 ? _500 : _305;
    assign _6002 = f_spec_we ? _6001 : _502;
    assign _306 = _6002;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _502 <= _500;
        else
            _502 <= _306;
    end
    assign _3066 = { _502,
                     _1390 };
    assign _3185 = f_pkt_addr0 < _3066;
    assign _3186 = ~ _3185;
    assign _3180 = { gnd,
                     _577 };
    assign _308 = host_pkt0_start;
    assign _3179 = { gnd,
                     _308 };
    assign f_pkt_addr0 = _3179 + _3180;
    assign _3182 = f_pkt_addr0[12:12];
    assign _3183 = ~ _3182;
    assign _310 = host_pkt0_len;
    assign _6008 = _577 + _5980;
    assign _6005 = _577 + _5980;
    assign _6003 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6006 = _6003 ? _6005 : _577;
    assign _6009 = f_pkt_acc0 ? _6008 : _6006;
    assign _6011 = _4669 ? _2782 : _6009;
    assign _311 = _6011;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _577 <= _2782;
        else
            _577 <= _311;
    end
    assign _3178 = _577 < _310;
    assign _3184 = _3178 & _3183;
    assign _3187 = _3184 & _3186;
    assign _6014 = f_pkt_g1 ? _2721 : _3342;
    assign _6016 = f_pkt_g0 ? _2772 : _6014;
    assign _312 = _6016;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3148 <= _2772;
        else
            _3148 <= _312;
    end
    assign _3174 = _3148 == _2772;
    assign _3144 = ~ _3143;
    assign f_rmw_go = _3129 & _3144;
    assign f_pkt_wr0 = f_rmw_go & _3174;
    assign _3172 = ~ f_pkt_wv0;
    assign _3176 = _3172 | f_pkt_wr0;
    assign _3167 = _449 & _447;
    assign f_pkt_push0 = _1210 & _3167;
    assign _3177 = f_pkt_push0 & _3176;
    assign f_pkt_acc0 = _3177 & _3187;
    assign _6020 = f_pkt_acc0 ? _558 : _6018;
    assign _6022 = f_spec_we ? _556 : _6020;
    assign _313 = _6022;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pkt_wv0 <= _556;
        else
            f_pkt_wv0 <= _313;
    end
    assign _4691 = _449 & _447;
    assign _4692 = _4691 & f_pkt_wv0;
    assign _5805 = f_pkt_tx_req0 | _4692;
    assign _5806 = ~ _5805;
    assign _5807 = _4672 & _5806;
    assign f_pkt_g1 = _5807 & _5808;
    assign _6023 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6025 = _5975 ? _556 : _6023;
    assign _6027 = _5990 ? _556 : _6025;
    assign _314 = _6027;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5785 <= _556;
        else
            _5785 <= _314;
    end
    assign _6031 = _5785 ? _604 : _6030;
    assign _315 = _6031;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6030 <= _583;
        else
            _6030 <= _315;
    end
    assign _316 = _6030;
    assign _4920 = _4732 == _4160;
    assign _4921 = _4729 & _4920;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4922 <= _1527;
        else
            if (_4921)
                _4922 <= _4722;
    end
    assign _4914 = _4732 == _4154;
    assign _4915 = _4729 & _4914;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4916 <= _1527;
        else
            if (_4915)
                _4916 <= _4722;
    end
    assign _4908 = _4732 == _4148;
    assign _4909 = _4729 & _4908;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4910 <= _1527;
        else
            if (_4909)
                _4910 <= _4722;
    end
    assign _4902 = _4732 == _4142;
    assign _4903 = _4729 & _4902;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4904 <= _1527;
        else
            if (_4903)
                _4904 <= _4722;
    end
    assign _4896 = _4732 == _4136;
    assign _4897 = _4729 & _4896;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4898 <= _1527;
        else
            if (_4897)
                _4898 <= _4722;
    end
    assign _4890 = _4732 == _4130;
    assign _4891 = _4729 & _4890;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4892 <= _1527;
        else
            if (_4891)
                _4892 <= _4722;
    end
    assign _4884 = _4732 == _4124;
    assign _4885 = _4729 & _4884;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4886 <= _1527;
        else
            if (_4885)
                _4886 <= _4722;
    end
    assign _4878 = _4732 == _4118;
    assign _4879 = _4729 & _4878;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4880 <= _1527;
        else
            if (_4879)
                _4880 <= _4722;
    end
    assign _4872 = _4732 == _4112;
    assign _4873 = _4729 & _4872;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4874 <= _1527;
        else
            if (_4873)
                _4874 <= _4722;
    end
    assign _4866 = _4732 == _4106;
    assign _4867 = _4729 & _4866;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4868 <= _1527;
        else
            if (_4867)
                _4868 <= _4722;
    end
    assign _4860 = _4732 == _4100;
    assign _4861 = _4729 & _4860;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4862 <= _1527;
        else
            if (_4861)
                _4862 <= _4722;
    end
    assign _4854 = _4732 == _4094;
    assign _4855 = _4729 & _4854;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4856 <= _1527;
        else
            if (_4855)
                _4856 <= _4722;
    end
    assign _4848 = _4732 == _4088;
    assign _4849 = _4729 & _4848;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4850 <= _1527;
        else
            if (_4849)
                _4850 <= _4722;
    end
    assign _4842 = _4732 == _4082;
    assign _4843 = _4729 & _4842;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4844 <= _1527;
        else
            if (_4843)
                _4844 <= _4722;
    end
    assign _4836 = _4732 == _4076;
    assign _4837 = _4729 & _4836;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4838 <= _1527;
        else
            if (_4837)
                _4838 <= _4722;
    end
    assign _4830 = _4732 == _4070;
    assign _4831 = _4729 & _4830;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4832 <= _1527;
        else
            if (_4831)
                _4832 <= _4722;
    end
    assign _4824 = _4732 == _4064;
    assign _4825 = _4729 & _4824;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4826 <= _1527;
        else
            if (_4825)
                _4826 <= _4722;
    end
    assign _4818 = _4732 == _4058;
    assign _4819 = _4729 & _4818;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4820 <= _1527;
        else
            if (_4819)
                _4820 <= _4722;
    end
    assign _4812 = _4732 == _4052;
    assign _4813 = _4729 & _4812;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4814 <= _1527;
        else
            if (_4813)
                _4814 <= _4722;
    end
    assign _4806 = _4732 == _4046;
    assign _4807 = _4729 & _4806;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4808 <= _1527;
        else
            if (_4807)
                _4808 <= _4722;
    end
    assign _4800 = _4732 == _4040;
    assign _4801 = _4729 & _4800;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4802 <= _1527;
        else
            if (_4801)
                _4802 <= _4722;
    end
    assign _4794 = _4732 == _4034;
    assign _4795 = _4729 & _4794;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4796 <= _1527;
        else
            if (_4795)
                _4796 <= _4722;
    end
    assign _4788 = _4732 == _4028;
    assign _4789 = _4729 & _4788;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4790 <= _1527;
        else
            if (_4789)
                _4790 <= _4722;
    end
    assign _4782 = _4732 == _4022;
    assign _4783 = _4729 & _4782;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4784 <= _1527;
        else
            if (_4783)
                _4784 <= _4722;
    end
    assign _4776 = _4732 == _4016;
    assign _4777 = _4729 & _4776;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4778 <= _1527;
        else
            if (_4777)
                _4778 <= _4722;
    end
    assign _4770 = _4732 == _4010;
    assign _4771 = _4729 & _4770;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4772 <= _1527;
        else
            if (_4771)
                _4772 <= _4722;
    end
    assign _4764 = _4732 == _4004;
    assign _4765 = _4729 & _4764;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4766 <= _1527;
        else
            if (_4765)
                _4766 <= _4722;
    end
    assign _4758 = _4732 == _3998;
    assign _4759 = _4729 & _4758;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4760 <= _1527;
        else
            if (_4759)
                _4760 <= _4722;
    end
    assign _4752 = _4732 == _3992;
    assign _4753 = _4729 & _4752;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4754 <= _1527;
        else
            if (_4753)
                _4754 <= _4722;
    end
    assign _4746 = _4732 == _3986;
    assign _4747 = _4729 & _4746;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4748 <= _1527;
        else
            if (_4747)
                _4748 <= _4722;
    end
    assign _4740 = _4732 == _3238;
    assign _4741 = _4729 & _4740;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4742 <= _1527;
        else
            if (_4741)
                _4742 <= _4722;
    end
    assign _6033 = _4732 + _3238;
    assign _6034 = _4729 ? _6033 : _4732;
    assign _317 = _6034;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4732 <= _3236;
        else
            _4732 <= _317;
    end
    assign _4734 = _4732 == _3236;
    assign _4735 = _4729 & _4734;
    assign _6041 = _1247 & _1329;
    assign _6042 = _6041 ? g_byte : _6039;
    assign _6040 = _6036 ? g_byte : _6039;
    assign _6043 = _1333 ? _6042 : _6040;
    assign _318 = _6043;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6039 <= _583;
        else
            _6039 <= _318;
    end
    assign _6118 = _1247 ? _6039 : g_byte;
    assign _6051 = _6050 ? f_eng_d : _6048;
    assign _6049 = _6045 ? f_eng_d : _6048;
    assign _6052 = _2544 ? _6051 : _6049;
    assign _6053 = _332 ? _6048 : _6052;
    assign _319 = _6053;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6048 <= _583;
        else
            _6048 <= _319;
    end
    assign _5174 = f_rx_sr[0:0];
    assign _5176 = { _5174,
                     _3337 };
    assign _5172 = f_rx_sr[7:7];
    assign _5173 = { _3337,
                     _5172 };
    assign _5177 = f_rx_msb ? _5176 : _5173;
    assign _5167 = f_rx_sr[1:0];
    assign _5169 = { _5167,
                     _1390 };
    assign _5165 = f_rx_sr[7:6];
    assign _5166 = { _1390,
                     _5165 };
    assign _5170 = f_rx_msb ? _5169 : _5166;
    assign _5160 = f_rx_sr[2:0];
    assign _5162 = { _5160,
                     _3236 };
    assign _5158 = f_rx_sr[7:5];
    assign _5159 = { _3236,
                     _5158 };
    assign _5163 = f_rx_msb ? _5162 : _5159;
    assign _5153 = f_rx_sr[3:0];
    assign _5155 = { _5153,
                     _2684 };
    assign _5151 = f_rx_sr[7:4];
    assign _5152 = { _2684,
                     _5151 };
    assign _5156 = f_rx_msb ? _5155 : _5152;
    assign _5146 = f_rx_sr[4:0];
    assign _5148 = { _5146,
                     _812 };
    assign _5144 = f_rx_sr[7:3];
    assign _5145 = { _812,
                     _5144 };
    assign _5149 = f_rx_msb ? _5148 : _5145;
    assign _5139 = f_rx_sr[5:0];
    assign _5141 = { _5139,
                     _2772 };
    assign _5137 = f_rx_sr[7:2];
    assign _5138 = { _2772,
                     _5137 };
    assign _5142 = f_rx_msb ? _5141 : _5138;
    assign _5132 = f_rx_sr[6:0];
    assign _5134 = { _5132,
                     _556 };
    assign _5130 = f_rx_sr[7:1];
    assign _5131 = { _556,
                     _5130 };
    assign _5135 = f_rx_msb ? _5134 : _5131;
    assign _6057 = f_a_rx_op == _3342;
    assign _6059 = _6057 ? _558 : f_rx_msb;
    assign _6055 = f_a_rx_op == _2721;
    assign _6061 = _6055 ? _556 : _6059;
    assign _6062 = f_act_en ? _6061 : f_rx_msb;
    assign _320 = _6062;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_rx_msb <= _556;
        else
            f_rx_msb <= _320;
    end
    assign _5128 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5123 = f_rx_n[2:0];
    assign _5124 = _812 - _5123;
    always @* begin
        case (_5124)
        0:
            _5178 = _5128;
        1:
            _5178 = _5135;
        2:
            _5178 = _5142;
        3:
            _5178 = _5149;
        4:
            _5178 = _5156;
        5:
            _5178 = _5163;
        6:
            _5178 = _5170;
        default:
            _5178 = _5177;
        endcase
    end
    assign _6080 = _5655[3:0];
    assign _6079 = f_rx_sr[3:0];
    assign _6081 = { _6079,
                     _6080 };
    assign _6077 = _5655[1:0];
    assign _6076 = f_rx_sr[5:0];
    assign _6078 = { _6076,
                     _6077 };
    assign _6074 = _5655[0:0];
    assign _6073 = f_rx_sr[6:0];
    assign _6075 = { _6073,
                     _6074 };
    always @* begin
        case (_5649)
        0:
            _6082 = _6075;
        1:
            _6082 = _6078;
        2:
            _6082 = _6081;
        default:
            _6082 = _5655;
        endcase
    end
    assign _6070 = f_rx_sr[7:4];
    assign _6069 = _5655[3:0];
    assign _6071 = { _6069,
                     _6070 };
    assign _6067 = f_rx_sr[7:2];
    assign _6066 = _5655[1:0];
    assign _6068 = { _6066,
                     _6067 };
    assign _6064 = f_rx_sr[7:1];
    always @* begin
        case (_5649)
        0:
            _5654 = _1240;
        1:
            _5654 = _4218;
        2:
            _5654 = _4219;
        default:
            _5654 = _1236;
        endcase
    end
    assign _5637 = _5635[7:4];
    assign _5638 = { _2684,
                     _5637 };
    assign _5633 = _5631[7:2];
    assign _5634 = { _2772,
                     _5633 };
    assign _5629 = _5627[7:1];
    assign _5630 = { _556,
                     _5629 };
    assign _322 = host_rx_inv;
    assign _5624 = { _322,
                     _322 };
    assign _5625 = { _5624,
                     _5624 };
    assign _5626 = { _5625,
                     _5625 };
    assign _5627 = f_pins_s ^ _5626;
    assign _5623 = _5620[0:0];
    assign _5631 = _5623 ? _5630 : _5627;
    assign _5622 = _5620[1:1];
    assign _5635 = _5622 ? _5634 : _5631;
    assign _5621 = _5620[2:2];
    assign _5639 = _5621 ? _5638 : _5635;
    assign _5655 = _5639 & _5654;
    assign _6063 = _5655[0:0];
    assign _6065 = { _6063,
                     _6064 };
    always @* begin
        case (_5649)
        0:
            _6072 = _6065;
        1:
            _6072 = _6068;
        2:
            _6072 = _6071;
        default:
            _6072 = _5655;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6083 = f_rx_sr;
        1:
            _6083 = _6072;
        2:
            _6083 = _6082;
        default:
            _6083 = f_rx_sr;
        endcase
    end
    assign _6084 = f_act_en ? _6083 : f_rx_sr;
    assign _323 = _6084;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_rx_sr <= _583;
        else
            f_rx_sr <= _323;
    end
    assign _5179 = f_partial ? _5178 : f_rx_sr;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_eng_d <= _583;
        else
            f_eng_d <= _5179;
    end
    assign _6050 = f_eng_wait & f_eng_push;
    assign _6113 = _6050 ? f_eng_wait : _556;
    assign _6044 = ~ f_eng_wait;
    assign _6045 = _6044 & f_eng_push;
    assign _6111 = _6045 ? _558 : f_eng_wait;
    assign _6100 = _6098[3:0];
    assign _5647 = _325[4:3];
    assign _325 = host_rx_group;
    assign _5644 = _325[2:0];
    assign _5620 = _5619[2:0];
    assign _5645 = _5620 == _5644;
    assign _5648 = _5645 ? _5647 : _2772;
    assign _5618 = _327[39:35];
    assign _5617 = _327[34:30];
    assign _5616 = _327[29:25];
    assign _5615 = _327[24:20];
    assign _5614 = _327[19:15];
    assign _5613 = _327[14:10];
    assign _5612 = _327[9:5];
    assign _327 = host_rx_map;
    assign _5611 = _327[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5619 = _5611;
        1:
            _5619 = _5612;
        2:
            _5619 = _5613;
        3:
            _5619 = _5614;
        4:
            _5619 = _5615;
        5:
            _5619 = _5616;
        6:
            _5619 = _5617;
        default:
            _5619 = _5618;
        endcase
    end
    assign _5640 = _5619[4:3];
    assign _5642 = _5640 == _2772;
    assign _5643 = ~ _5642;
    assign _5649 = _5643 ? _5640 : _5648;
    always @* begin
        case (_5649)
        0:
            _6097 = _3238;
        1:
            _6097 = _3986;
        2:
            _6097 = _3998;
        default:
            _6097 = _4022;
        endcase
    end
    assign _6092 = { gnd,
                     f_rx_n };
    assign _6098 = _6092 + _6097;
    assign _6099 = _4022 < _6098;
    assign _6102 = _6099 ? _2561 : _6100;
    assign _6088 = f_a_rx_op == _2693;
    assign _6090 = _6088 ? _2684 : f_rx_n;
    assign _6086 = f_a_rx_op == _3342;
    assign _6103 = _6086 ? _6102 : _6090;
    assign _6085 = f_a_rx_op == _2721;
    assign _6104 = _6085 ? _6102 : _6103;
    assign _6105 = f_act_en ? _6104 : f_rx_n;
    assign _328 = _6105;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_rx_n <= _2684;
        else
            f_rx_n <= _328;
    end
    assign _2531 = f_rx_n == _2684;
    assign _2532 = ~ _2531;
    assign _2522 = _1981[102:100];
    assign _2521 = _1975[102:100];
    assign _2520 = _1969[102:100];
    assign _2519 = _1422[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2519;
        1:
            f_w_rx_pin = _2520;
        2:
            f_w_rx_pin = _2521;
        default:
            f_w_rx_pin = _2522;
        endcase
    end
    assign _2524 = f_w_rx_pin[0:0];
    assign _2518 = ~ f_entry_now;
    assign f_partial = _2518 & _2524;
    assign _2526 = ~ f_partial;
    assign _2533 = _2526 | _2532;
    assign _2511 = _1981[97:96];
    assign _2510 = _1975[97:96];
    assign _2509 = _1969[97:96];
    assign _2508 = _1422[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2508;
        1:
            f_w_rx_op = _2509;
        2:
            f_w_rx_op = _2510;
        default:
            f_w_rx_op = _2511;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2772 : f_w_rx_op;
    assign _2516 = f_a_rx_op == _2693;
    assign _2517 = f_act_en & _2516;
    assign _2534 = _2517 & _2533;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_eng_push <= _556;
        else
            f_eng_push <= _2534;
    end
    assign _2543 = f_eng_wait | f_eng_push;
    assign _2540 = _1247 | _1329;
    assign _2541 = ~ _2540;
    assign _2539 = ~ _1213;
    assign _2542 = _2539 & _2541;
    assign _2544 = _2542 & _2543;
    assign _6114 = _2544 ? _6113 : _6111;
    assign _330 = host_rx_commit;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6108 <= _556;
        else
            _6108 <= f_viol_now;
    end
    assign _331 = _6108;
    assign _6109 = _331 & _330;
    assign _332 = _6109;
    assign _6116 = _332 ? _556 : _6114;
    assign _333 = _6116;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_eng_wait <= _556;
        else
            f_eng_wait <= _333;
    end
    assign _6117 = f_eng_wait ? _6048 : f_eng_d;
    assign _6119 = _1333 ? _6118 : _6117;
    assign _6120 = _1213 ? g_byte_0 : _6119;
    assign _334 = _6120;
    assign _335 = _334;
    assign _4721 = { gnd,
                     _335 };
    assign _337 = host_tx_data;
    assign _339 = host_tx_mark;
    assign _4720 = { _339,
                     _337 };
    assign _4722 = _395 ? _4721 : _4720;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4736 <= _1527;
        else
            if (_4735)
                _4736 <= _4722;
    end
    assign _6126 = _4719 + _3238;
    assign _6123 = ~ f_tx_empty;
    assign _3006 = ~ _390;
    assign _3007 = _376 & _3006;
    assign _3008 = ~ _3007;
    assign _3009 = _3005 & _3008;
    assign _2999 = ~ _447;
    assign _3000 = _449 & _2999;
    assign _3001 = ~ _3000;
    assign _3002 = _2998 & _3001;
    assign _3010 = _3002 | _3009;
    assign _2960 = f_a_tx_op == _3342;
    assign _2954 = _1503[28:27];
    assign _2953 = _1496[28:27];
    assign _2955 = _1393 ? _2954 : _2953;
    assign _2951 = _1981[95:94];
    assign _2950 = _1975[95:94];
    assign _2949 = _1969[95:94];
    assign _2948 = _1422[95:94];
    always @* begin
        case (f_winner)
        0:
            _2952 = _2948;
        1:
            _2952 = _2949;
        2:
            _2952 = _2950;
        default:
            _2952 = _2951;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2955 : _2952;
    assign _2958 = f_a_tx_op == _2721;
    assign _2961 = _2958 | _2960;
    assign _6121 = f_act_en & _2961;
    assign _6122 = _6121 | _3010;
    assign _340 = _6122;
    assign _6124 = _340 & _6123;
    assign _6127 = _6124 ? _6126 : _4719;
    assign _341 = _6127;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4719 <= _3236;
        else
            _4719 <= _341;
    end
    always @* begin
        case (_4719)
        0:
            _4923 = _4736;
        1:
            _4923 = _4742;
        2:
            _4923 = _4748;
        3:
            _4923 = _4754;
        4:
            _4923 = _4760;
        5:
            _4923 = _4766;
        6:
            _4923 = _4772;
        7:
            _4923 = _4778;
        8:
            _4923 = _4784;
        9:
            _4923 = _4790;
        10:
            _4923 = _4796;
        11:
            _4923 = _4802;
        12:
            _4923 = _4808;
        13:
            _4923 = _4814;
        14:
            _4923 = _4820;
        15:
            _4923 = _4826;
        16:
            _4923 = _4832;
        17:
            _4923 = _4838;
        18:
            _4923 = _4844;
        19:
            _4923 = _4850;
        20:
            _4923 = _4856;
        21:
            _4923 = _4862;
        22:
            _4923 = _4868;
        23:
            _4923 = _4874;
        24:
            _4923 = _4880;
        25:
            _4923 = _4886;
        26:
            _4923 = _4892;
        27:
            _4923 = _4898;
        28:
            _4923 = _4904;
        29:
            _4923 = _4910;
        30:
            _4923 = _4916;
        default:
            _4923 = _4922;
        endcase
    end
    assign _4924 = _4923[7:0];
    assign _4715 = ~ _390;
    assign _4716 = _376 & _4715;
    assign _4925 = _4716 ? _316 : _4924;
    assign _342 = _5780;
    assign _2983 = ~ _342;
    assign _2981 = ~ _390;
    assign _2982 = _376 & _2981;
    assign _2984 = _2982 ? _2983 : f_tx_empty;
    assign _4927 = _2984 ? _1236 : _4925;
    assign _6134 = g_byte[7:1];
    assign _6135 = { _1094,
                     _6134 };
    assign _6132 = g_byte[6:0];
    assign _6133 = { _6132,
                     _1094 };
    assign _6136 = _345 ? _6135 : _6133;
    assign _6137 = _1272 ? _6136 : _6131;
    assign _6138 = _1263 ? _6137 : _6131;
    assign _6139 = _1248 ? _6138 : _6131;
    assign _6140 = _1103 ? _6131 : _6139;
    assign _6128 = g_data_left ? _4928 : g_byte;
    assign _6129 = _1076 ? g_byte : _6128;
    assign _6130 = _1308 ? _6129 : g_byte;
    assign _6131 = _1300 ? _6130 : g_byte;
    assign _6141 = _1046 ? _6140 : _6131;
    assign _343 = _6141;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_byte <= _583;
        else
            g_byte <= _343;
    end
    assign _4928 = _2979 ? _4927 : g_byte;
    assign _4929 = _4928[0:0];
    assign _4937 = { _4929,
                     _4930,
                     _4931,
                     _4932,
                     _4933,
                     _4934,
                     _4935,
                     _4936 };
    assign _345 = host_lane1_lsb_first;
    assign _4938 = _345 ? _4928 : _4937;
    assign _4939 = _4938[0:0];
    assign _6149 = g_bitpos + _853;
    assign _6150 = _1272 ? _6149 : _6147;
    assign _6151 = _1263 ? _6150 : _6147;
    assign _6152 = _1248 ? _6151 : _6147;
    assign _6153 = _1103 ? _6147 : _6152;
    assign _6143 = g_bitpos + _853;
    assign _6144 = g_data_left ? _6143 : g_bitpos;
    assign _6145 = _1076 ? g_bitpos : _6144;
    assign _6146 = _1308 ? _6145 : g_bitpos;
    assign _6147 = _1300 ? _6146 : g_bitpos;
    assign _6154 = _1046 ? _6153 : _6147;
    assign _6156 = _864 ? _812 : _6154;
    assign _346 = _6156;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_bitpos <= _812;
        else
            g_bitpos <= _346;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4947 = _4939;
        1:
            _4947 = _4940;
        2:
            _4947 = _4941;
        3:
            _4947 = _4942;
        4:
            _4947 = _4943;
        5:
            _4947 = _4944;
        6:
            _4947 = _4945;
        default:
            _4947 = _4946;
        endcase
    end
    assign _348 = host_lane1_crc_inv;
    assign _350 = host_lane1_init;
    assign _6209 = g_crc[30:0];
    assign _6211 = { _6209,
                     _556 };
    assign _6202 = g_crc[31:31];
    assign _6203 = _1094 ^ _6202;
    assign _6205 = _6203 ? _359 : _2766;
    assign _6199 = g_crc[30:0];
    assign _6201 = { _6199,
                     _556 };
    assign _6206 = _6201 ^ _6205;
    assign _352 = host_lane1_len_pos;
    assign _6195 = g_cnt[5:0];
    assign _6196 = _6195 < _352;
    assign _6197 = ~ _6196;
    assign _6190 = g_cnt[15:6];
    assign _6192 = _6190 == _3283;
    assign _6193 = ~ _6192;
    assign _354 = host_lane1_crc_resid;
    assign _6189 = ~ _354;
    assign _6194 = _6189 | _6193;
    assign _6198 = _6194 | _6197;
    assign _6207 = _6198 ? _6206 : _6188;
    assign _6208 = _1263 ? _6207 : _6188;
    assign _356 = host_lane1_crc_width;
    assign _6166 = g_left - _6639;
    assign _6167 = _5423 ? _6166 : _6164;
    assign _6168 = _1248 ? _6167 : _6164;
    assign _6169 = _1103 ? _6164 : _6168;
    assign _6160 = g_left - _6639;
    assign _6161 = g_data_left ? g_left : _6160;
    assign _6162 = _1076 ? g_left : _6161;
    assign _6163 = _1308 ? _6162 : g_left;
    assign _6164 = _1300 ? _6163 : g_left;
    assign _6170 = _1046 ? _6169 : _6164;
    assign _6171 = _6158 ? _356 : _6170;
    assign _6173 = _864 ? _1390 : _6171;
    assign _357 = _6173;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_left <= _1390;
        else
            g_left <= _357;
    end
    assign _1306 = g_left == _1390;
    assign _1307 = ~ _1306;
    assign _5421 = ~ g_data_left;
    assign _5420 = _1046 & _1248;
    assign _5422 = _5420 & _5421;
    assign _5423 = _5422 & _1307;
    assign _6212 = _5423 ? _6211 : _6208;
    assign _1248 = ~ _1076;
    assign _6213 = _1248 ? _6212 : _6188;
    assign _6214 = _1103 ? _6188 : _6213;
    assign _359 = host_lane1_poly;
    assign _6180 = g_crc[31:31];
    assign _6181 = _4949 ^ _6180;
    assign _6183 = _6181 ? _359 : _2766;
    assign _6177 = g_crc[30:0];
    assign _6179 = { _6177,
                     _556 };
    assign _6184 = _6179 ^ _6183;
    assign _6174 = g_crc[30:0];
    assign _6176 = { _6174,
                     _556 };
    assign _6185 = g_data_left ? _6184 : _6176;
    assign _6186 = _1076 ? g_crc : _6185;
    assign _6187 = _1308 ? _6186 : g_crc;
    assign _6188 = _1300 ? _6187 : g_crc;
    assign _6215 = _1046 ? _6214 : _6188;
    assign _6216 = _864 ? _350 : _6215;
    assign _6218 = _862 ? _2766 : _6216;
    assign _360 = _6218;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_crc <= _2766;
        else
            g_crc <= _360;
    end
    assign _4710 = g_crc[31:31];
    assign _4711 = _4710 ^ _348;
    assign _4948 = g_data_left ? _4947 : _4711;
    assign _4949 = _1076 ? _1100 : _4948;
    assign _6219 = _1308 ? _4949 : g_last;
    assign _6220 = _1300 ? _6219 : g_last;
    assign _6222 = _1046 ? _6221 : _6220;
    assign _6224 = _864 ? _558 : _6222;
    assign _361 = _6224;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_last <= vdd;
        else
            g_last <= _361;
    end
    assign _1099 = ~ g_last;
    assign _1096 = _368 == _2721;
    assign _1100 = _1096 ? _1099 : gnd;
    assign _6226 = _384 == _2721;
    assign _6227 = _6226 ? _882 : g_prev;
    assign _6228 = _1046 ? _6227 : g_prev;
    assign _6230 = _864 ? _558 : _6228;
    assign _362 = _6230;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_prev <= vdd;
        else
            g_prev <= _362;
    end
    assign _1093 = _882 == g_prev;
    assign _6231 = _975 ? _882 : _1089;
    assign _6232 = _1046 ? _1089 : _6231;
    assign _363 = _6232;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1089 <= _556;
        else
            _1089 <= _363;
    end
    assign _1085 = ~ _975;
    assign _6234 = _975 ? _558 : _1083;
    assign _6236 = _1046 ? _556 : _6234;
    assign _6238 = _864 ? _556 : _6236;
    assign _364 = _6238;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1083 <= _556;
        else
            _1083 <= _364;
    end
    assign _1079 = ~ _386;
    assign _1080 = _893 & _1079;
    assign _1084 = _1080 & _1083;
    assign _1086 = _1084 & _1085;
    assign _1090 = _1086 ? _1089 : _882;
    assign _1078 = _384 == _2721;
    assign _1094 = _1078 ? _1093 : _1090;
    assign _1101 = _1094 == _1100;
    assign _1102 = ~ _1101;
    assign _1103 = _1076 & _1102;
    assign _6249 = _1103 ? _6244 : _6248;
    assign _6240 = g_cnt + _6800;
    assign _6241 = g_data_left ? _6240 : g_cnt;
    assign _6242 = _1076 ? g_cnt : _6241;
    assign _6243 = _1308 ? _6242 : g_cnt;
    assign _6244 = _1300 ? _6243 : g_cnt;
    assign _6250 = _1046 ? _6249 : _6244;
    assign _6252 = _864 ? _2482 : _6250;
    assign _365 = _6252;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_cnt <= _2482;
        else
            g_cnt <= _365;
    end
    assign g_data_left = g_cnt < _1261;
    assign _1301 = _1076 | g_data_left;
    assign _1308 = _1301 | _1307;
    assign _6269 = _1308 ? _6268 : g_run;
    assign _6270 = _1300 ? _6269 : g_run;
    assign _6288 = _1046 ? _6287 : _6270;
    assign _6290 = _864 ? _812 : _6288;
    assign _366 = _6290;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_run <= _812;
        else
            g_run <= _366;
    end
    assign _1075 = g_run == _206;
    assign _368 = host_lane1_stuff;
    assign _1070 = _368 == _2772;
    assign _1071 = ~ _1070;
    assign _1076 = _1071 & _1075;
    assign _2975 = ~ _1076;
    assign _2976 = _2975 & g_data_left;
    assign _2979 = _2976 & _2978;
    assign _1042 = ~ _1036;
    assign _1043 = _1039 & _1042;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1039 <= _556;
        else
            _1039 <= _1036;
    end
    assign _1040 = ~ _1039;
    assign _1032 = _528[7:7];
    assign _1031 = _528[6:6];
    assign _1030 = _528[5:5];
    assign _1029 = _528[4:4];
    assign _1028 = _528[3:3];
    assign _1027 = _528[2:2];
    assign _1026 = _528[1:1];
    assign _1025 = _528[0:0];
    assign _370 = host_lane1_clk_pin;
    always @* begin
        case (_370)
        0:
            _1033 = _1025;
        1:
            _1033 = _1026;
        2:
            _1033 = _1027;
        3:
            _1033 = _1028;
        4:
            _1033 = _1029;
        5:
            _1033 = _1030;
        6:
            _1033 = _1031;
        default:
            _1033 = _1032;
        endcase
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1036 <= _556;
        else
            _1036 <= _1033;
    end
    assign _1041 = _1036 & _1040;
    assign _372 = host_lane1_clk_edge;
    assign _1044 = _372 ? _1043 : _1041;
    assign _1296 = g_ph == _2482;
    assign _1000 = _975 & _999;
    assign _1001 = _1000 & g_hoff;
    assign _1293 = ~ _1001;
    assign _1292 = ~ _995;
    assign _1294 = _1292 & _1293;
    assign _1297 = _1294 & _1296;
    assign _1298 = _896 ? vdd : _1297;
    assign _1299 = _386 ? _1044 : _1298;
    assign _1290 = ~ _390;
    assign _1289 = _869 | _1288;
    assign _1291 = _1289 & _1290;
    assign _1300 = _1291 & _1299;
    assign _3003 = _1300 & _2979;
    assign _3005 = _3003 & _3004;
    assign _6291 = ~ _390;
    assign _6292 = _376 & _6291;
    assign _6293 = _6292 & _3005;
    assign _6297 = _6293 ? _556 : _6295;
    assign _5975 = _444 == _3076;
    assign _6299 = _5975 ? _556 : _6297;
    assign _5988 = _444 == _815;
    assign _5986 = _444 == _3075;
    assign _5989 = _5986 | _5988;
    assign _5990 = _5989 | _481;
    assign _6301 = _5990 ? _556 : _6299;
    assign _373 = _6301;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _5780 <= _556;
        else
            _5780 <= _373;
    end
    assign _6303 = _5780 | _6302;
    assign _374 = _6303;
    assign _1285 = ~ _390;
    assign _376 = host_pkt1_en;
    assign _1286 = _376 & _1285;
    assign _1287 = _891 & _1286;
    assign _1288 = _1287 & _374;
    assign _4977 = _891 & _889;
    assign _4976 = _869 | _899;
    assign _4978 = _4976 | _4977;
    assign _4979 = _4978 | _1288;
    assign _4981 = _4979 & _4980;
    assign _6314 = _4981 ? _6313 : g_ph;
    assign _6316 = _864 ? _2482 : _6314;
    assign _377 = _6316;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_ph <= _2482;
        else
            g_ph <= _377;
    end
    assign _996 = g_ph < _981;
    assign _926 = _667[7:7];
    assign _925 = _667[6:6];
    assign _924 = _667[5:5];
    assign _923 = _667[4:4];
    assign _922 = _667[3:3];
    assign _921 = _667[2:2];
    assign _920 = _667[1:1];
    assign _919 = _667[0:0];
    always @* begin
        case (_382)
        0:
            _927 = _919;
        1:
            _927 = _920;
        2:
            _927 = _921;
        3:
            _927 = _922;
        4:
            _927 = _923;
        5:
            _927 = _924;
        6:
            _927 = _925;
        default:
            _927 = _926;
        endcase
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _930 <= _556;
        else
            _930 <= _927;
    end
    assign _931 = _930 == _882;
    assign _950 = ~ g_hoff;
    assign _951 = _950 & _931;
    assign _999 = _951 ? _998 : _996;
    assign _990 = _955[17:0];
    assign _988 = _955[18:18];
    assign _989 = ~ _988;
    assign _991 = { _989,
                    _990 };
    assign _986 = _983[17:0];
    assign _977 = _380[15:1];
    assign _978 = { _556,
                    _977 };
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _981 <= _2482;
        else
            _981 <= _978;
    end
    assign _983 = { gnd,
                    _981,
                    _2721 };
    assign _984 = _983[18:18];
    assign _985 = ~ _984;
    assign _987 = { _985,
                    _986 };
    assign _992 = _987 < _991;
    assign _6317 = _992 | _999;
    assign _6318 = _975 & _6317;
    assign _6323 = _6318 ? _6322 : _6321;
    assign _6325 = _864 ? _556 : _6323;
    assign _378 = _6325;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_hoff <= _556;
        else
            g_hoff <= _378;
    end
    assign _933 = g_hoff & _932;
    assign _949 = _933 ? _948 : _947;
    assign _955 = { _949,
                    _954,
                    vdd };
    assign _956 = _955[18:18];
    assign _957 = ~ _956;
    assign _959 = { _957,
                    _958 };
    assign _914 = _911[17:0];
    assign _907 = { _812,
                    _380 };
    assign _380 = host_lane1_div_int;
    assign _903 = _380[15:1];
    assign _905 = { _2772,
                    _903,
                    _2772 };
    assign _908 = _905 - _907;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _911 <= _716;
        else
            _911 <= _908;
    end
    assign _912 = _911[18:18];
    assign _913 = ~ _912;
    assign _915 = { _913,
                    _914 };
    assign _960 = _915 < _959;
    assign _974 = _960 & _973;
    assign _899 = g_mode == _2693;
    assign _900 = _869 | _899;
    assign _897 = _889 & _893;
    assign _901 = _897 & _900;
    assign _975 = _901 & _974;
    assign _993 = _975 & _992;
    assign _995 = _993 & _994;
    assign _1021 = _995 ? _1020 : _1019;
    assign _893 = _384 == _3342;
    assign _894 = ~ _893;
    assign _891 = g_mode == _2721;
    assign _895 = _891 | _894;
    assign _888 = ~ _386;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _885 <= _556;
        else
            _885 <= _882;
    end
    assign _878 = _528[7:7];
    assign _877 = _528[6:6];
    assign _876 = _528[5:5];
    assign _875 = _528[4:4];
    assign _874 = _528[3:3];
    assign _873 = _528[2:2];
    assign _872 = _528[1:1];
    assign _871 = _528[0:0];
    assign _382 = host_lane1_data_pin;
    always @* begin
        case (_382)
        0:
            _879 = _871;
        1:
            _879 = _872;
        2:
            _879 = _873;
        3:
            _879 = _874;
        4:
            _879 = _875;
        5:
            _879 = _876;
        6:
            _879 = _877;
        default:
            _879 = _878;
        endcase
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _882 <= _556;
        else
            _882 <= _879;
    end
    assign _886 = _882 ^ _885;
    assign _887 = _390 & _886;
    assign _889 = _887 & _888;
    assign _896 = _889 & _895;
    assign _1024 = _896 ? _1023 : _1021;
    assign _1045 = _386 ? _1044 : _1024;
    assign _384 = host_lane1_code;
    assign _1053 = _384 == _3342;
    assign _1054 = ~ _1053;
    assign _386 = host_lane1_clk_pin_en;
    assign _1050 = ~ _386;
    assign _388 = host_lane1_readback;
    assign _390 = host_lane1_dir;
    assign _1047 = ~ _390;
    assign _1048 = _869 & _1047;
    assign _1049 = _1048 & _388;
    assign _1051 = _1049 & _1050;
    assign _1055 = _1051 & _1054;
    assign _1056 = _1055 & _1045;
    assign _1061 = _1056 & _1060;
    assign _6335 = _1061 ? _2772 : _6333;
    assign _6387 = _1046 ? _6386 : _6335;
    assign _1283 = _444 == _3075;
    assign _6389 = _1283 ? _2772 : _6387;
    assign _6158 = _444 == _3074;
    assign _6396 = _6158 ? _6395 : _6389;
    assign _864 = _444 == _3076;
    assign _6403 = _864 ? _6402 : _6396;
    assign _861 = _444 == _815;
    assign _862 = _861 | _481;
    assign _6405 = _862 ? _2772 : _6403;
    assign _391 = _6405;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_mode <= _2772;
        else
            g_mode <= _391;
    end
    assign _869 = g_mode == _3342;
    assign _870 = _869 & _390;
    assign _1046 = _870 & _1045;
    assign _1249 = _1046 & _1248;
    assign _1263 = _1249 & g_data_left;
    assign _1272 = _1263 & _1271;
    assign g_rx_push = _1272 & _1277;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_push_r <= _556;
        else
            g_push_r <= g_rx_push;
    end
    assign _1326 = g_push_r | _1325;
    assign _1329 = _1326 & _1328;
    assign _6035 = ~ _1247;
    assign _6036 = _6035 & _1329;
    assign _6407 = _6036 ? _558 : _1247;
    assign _6410 = _1333 ? _6409 : _6407;
    assign _392 = _6410;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1247 <= _556;
        else
            _1247 <= _392;
    end
    assign _1332 = _1247 | _1329;
    assign _1331 = ~ _1213;
    assign _1333 = _1331 & _1332;
    assign _1211 = _449 & _447;
    assign _1212 = ~ _1211;
    assign _1205 = ~ g_rx_push_0;
    assign _1199 = g_bitpos_0 + _853;
    assign _1194 = ~ _825;
    assign g_tx_bit_0 = _1184 & _1192;
    assign _1195 = g_tx_bit_0 & _1194;
    assign _1196 = _1195 & g_data_left_0;
    assign _1197 = _1156 | _1196;
    assign _1200 = _1197 ? _1199 : g_bitpos_0;
    assign _1202 = _1200 == _812;
    assign _1203 = ~ _1202;
    assign _1168 = _1167 & _447;
    assign _1204 = _1168 & _1203;
    assign _1206 = _1204 & _1205;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1209 <= _556;
        else
            _1209 <= _1206;
    end
    assign _1161 = g_bitpos_0 == _3074;
    assign g_rx_push_0 = _1156 & _1161;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_push_r_0 <= _556;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1210 = g_push_r_0 | _1209;
    assign _1213 = _1210 & _1212;
    assign _5709 = _1213 | _1333;
    assign _394 = host_rx_to_tx;
    assign _5710 = _394 & _5709;
    assign _395 = _5710;
    assign _4727 = _395 | _4726;
    assign _4729 = _4727 & _4728;
    assign _6411 = _4729 ^ _6124;
    assign _6417 = _6411 ? _6416 : _396;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6420 <= _1390;
        else
            _6420 <= _6417;
    end
    assign _396 = _6420;
    assign f_tx_empty = _396 == _1390;
    assign _2970 = ~ _447;
    assign _2971 = _449 & _2970;
    assign _2973 = _2971 ? _2972 : f_tx_empty;
    assign _5471 = _2973 ? _1236 : _5469;
    assign _6427 = g_byte_0[7:1];
    assign _6428 = { _843,
                     _6427 };
    assign _6425 = g_byte_0[6:0];
    assign _6426 = { _6425,
                     _843 };
    assign _6429 = _399 ? _6428 : _6426;
    assign _6430 = _1156 ? _6429 : _6424;
    assign _6431 = _1147 ? _6430 : _6424;
    assign _6432 = _1132 ? _6431 : _6424;
    assign _6433 = _852 ? _6424 : _6432;
    assign _6421 = g_data_left_0 ? _5472 : g_byte_0;
    assign _6422 = _825 ? g_byte_0 : _6421;
    assign _6423 = _1192 ? _6422 : g_byte_0;
    assign _6424 = _1184 ? _6423 : g_byte_0;
    assign _6434 = _795 ? _6433 : _6424;
    assign _397 = _6434;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_byte_0 <= _583;
        else
            g_byte_0 <= _397;
    end
    assign _5472 = _2968 ? _5471 : g_byte_0;
    assign _5473 = _5472[0:0];
    assign _5481 = { _5473,
                     _5474,
                     _5475,
                     _5476,
                     _5477,
                     _5478,
                     _5479,
                     _5480 };
    assign _399 = host_lane0_lsb_first;
    assign _5482 = _399 ? _5472 : _5481;
    assign _5483 = _5482[0:0];
    assign _6442 = g_bitpos_0 + _853;
    assign _401 = host_lane0_skip;
    assign _1152 = g_cnt_0[5:0];
    assign _1153 = _1152 < _401;
    assign _1154 = ~ _1153;
    assign _1148 = g_cnt_0[15:6];
    assign _1150 = _1148 == _3283;
    assign _1151 = ~ _1150;
    assign _1155 = _1151 | _1154;
    assign _1156 = _1147 & _1155;
    assign _6443 = _1156 ? _6442 : _6440;
    assign _6444 = _1147 ? _6443 : _6440;
    assign _6445 = _1132 ? _6444 : _6440;
    assign _6446 = _852 ? _6440 : _6445;
    assign _6436 = g_bitpos_0 + _853;
    assign _6437 = g_data_left_0 ? _6436 : g_bitpos_0;
    assign _6438 = _825 ? g_bitpos_0 : _6437;
    assign _6439 = _1192 ? _6438 : g_bitpos_0;
    assign _6440 = _1184 ? _6439 : g_bitpos_0;
    assign _6447 = _795 ? _6446 : _6440;
    assign _6449 = _610 ? _812 : _6447;
    assign _402 = _6449;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_bitpos_0 <= _812;
        else
            g_bitpos_0 <= _402;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5491 = _5483;
        1:
            _5491 = _5484;
        2:
            _5491 = _5485;
        3:
            _5491 = _5486;
        4:
            _5491 = _5487;
        5:
            _5491 = _5488;
        6:
            _5491 = _5489;
        default:
            _5491 = _5490;
        endcase
    end
    assign _404 = host_lane0_crc_inv;
    assign _406 = host_lane0_init;
    assign _6502 = g_crc_0[30:0];
    assign _6504 = { _6502,
                     _556 };
    assign _6495 = g_crc_0[31:31];
    assign _6496 = _843 ^ _6495;
    assign _6498 = _6496 ? _415 : _2766;
    assign _6492 = g_crc_0[30:0];
    assign _6494 = { _6492,
                     _556 };
    assign _6499 = _6494 ^ _6498;
    assign _408 = host_lane0_len_pos;
    assign _6488 = g_cnt_0[5:0];
    assign _6489 = _6488 < _408;
    assign _6490 = ~ _6489;
    assign _6483 = g_cnt_0[15:6];
    assign _6485 = _6483 == _3283;
    assign _6486 = ~ _6485;
    assign _410 = host_lane0_crc_resid;
    assign _6482 = ~ _410;
    assign _6487 = _6482 | _6486;
    assign _6491 = _6487 | _6490;
    assign _6500 = _6491 ? _6499 : _6481;
    assign _1133 = _795 & _1132;
    assign _1147 = _1133 & g_data_left_0;
    assign _6501 = _1147 ? _6500 : _6481;
    assign _412 = host_lane0_crc_width;
    assign _6459 = g_left_0 - _6639;
    assign _6460 = _5557 ? _6459 : _6457;
    assign _6461 = _1132 ? _6460 : _6457;
    assign _6462 = _852 ? _6457 : _6461;
    assign _6453 = g_left_0 - _6639;
    assign _6454 = g_data_left_0 ? g_left_0 : _6453;
    assign _6455 = _825 ? g_left_0 : _6454;
    assign _6456 = _1192 ? _6455 : g_left_0;
    assign _6457 = _1184 ? _6456 : g_left_0;
    assign _6463 = _795 ? _6462 : _6457;
    assign _6464 = _6451 ? _412 : _6463;
    assign _6466 = _610 ? _1390 : _6464;
    assign _413 = _6466;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_left_0 <= _1390;
        else
            g_left_0 <= _413;
    end
    assign _1190 = g_left_0 == _1390;
    assign _1191 = ~ _1190;
    assign _5555 = ~ g_data_left_0;
    assign _5554 = _795 & _1132;
    assign _5556 = _5554 & _5555;
    assign _5557 = _5556 & _1191;
    assign _6505 = _5557 ? _6504 : _6501;
    assign _1132 = ~ _825;
    assign _6506 = _1132 ? _6505 : _6481;
    assign _6507 = _852 ? _6481 : _6506;
    assign _415 = host_lane0_poly;
    assign _6473 = g_crc_0[31:31];
    assign _6474 = _5493 ^ _6473;
    assign _6476 = _6474 ? _415 : _2766;
    assign _6470 = g_crc_0[30:0];
    assign _6472 = { _6470,
                     _556 };
    assign _6477 = _6472 ^ _6476;
    assign _6467 = g_crc_0[30:0];
    assign _6469 = { _6467,
                     _556 };
    assign _6478 = g_data_left_0 ? _6477 : _6469;
    assign _6479 = _825 ? g_crc_0 : _6478;
    assign _6480 = _1192 ? _6479 : g_crc_0;
    assign _6481 = _1184 ? _6480 : g_crc_0;
    assign _6508 = _795 ? _6507 : _6481;
    assign _6509 = _610 ? _406 : _6508;
    assign _6511 = _608 ? _2766 : _6509;
    assign _416 = _6511;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_crc_0 <= _2766;
        else
            g_crc_0 <= _416;
    end
    assign _5465 = g_crc_0[31:31];
    assign _5466 = _5465 ^ _404;
    assign _5492 = g_data_left_0 ? _5491 : _5466;
    assign _5493 = _825 ? _849 : _5492;
    assign _6512 = _1192 ? _5493 : g_last_0;
    assign _6513 = _1184 ? _6512 : g_last_0;
    assign _6515 = _795 ? _6514 : _6513;
    assign _6517 = _610 ? _558 : _6515;
    assign _417 = _6517;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_last_0 <= vdd;
        else
            g_last_0 <= _417;
    end
    assign _848 = ~ g_last_0;
    assign _845 = _424 == _2721;
    assign _849 = _845 ? _848 : gnd;
    assign _6519 = _438 == _2721;
    assign _6520 = _6519 ? _628 : g_prev_0;
    assign _6521 = _795 ? _6520 : g_prev_0;
    assign _6523 = _610 ? _558 : _6521;
    assign _418 = _6523;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _418;
    end
    assign _842 = _628 == g_prev_0;
    assign _6524 = _724 ? _628 : _838;
    assign _6525 = _795 ? _838 : _6524;
    assign _419 = _6525;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _838 <= _556;
        else
            _838 <= _419;
    end
    assign _834 = ~ _724;
    assign _6527 = _724 ? _558 : _832;
    assign _6529 = _795 ? _556 : _6527;
    assign _6531 = _610 ? _556 : _6529;
    assign _420 = _6531;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _832 <= _556;
        else
            _832 <= _420;
    end
    assign _828 = ~ _442;
    assign _829 = _639 & _828;
    assign _833 = _829 & _832;
    assign _835 = _833 & _834;
    assign _839 = _835 ? _838 : _628;
    assign _827 = _438 == _2721;
    assign _843 = _827 ? _842 : _839;
    assign _850 = _843 == _849;
    assign _851 = ~ _850;
    assign _852 = _825 & _851;
    assign _6542 = _852 ? _6537 : _6541;
    assign _6533 = g_cnt_0 + _6800;
    assign _6534 = g_data_left_0 ? _6533 : g_cnt_0;
    assign _6535 = _825 ? g_cnt_0 : _6534;
    assign _6536 = _1192 ? _6535 : g_cnt_0;
    assign _6537 = _1184 ? _6536 : g_cnt_0;
    assign _6543 = _795 ? _6542 : _6537;
    assign _6545 = _610 ? _2482 : _6543;
    assign _421 = _6545;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_cnt_0 <= _2482;
        else
            g_cnt_0 <= _421;
    end
    assign g_data_left_0 = g_cnt_0 < _1145;
    assign _1185 = _825 | g_data_left_0;
    assign _1192 = _1185 | _1191;
    assign _6562 = _1192 ? _6561 : g_run_0;
    assign _6563 = _1184 ? _6562 : g_run_0;
    assign _6581 = _795 ? _6580 : _6563;
    assign _6583 = _610 ? _812 : _6581;
    assign _422 = _6583;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_run_0 <= _812;
        else
            g_run_0 <= _422;
    end
    assign _824 = g_run_0 == _183;
    assign _424 = host_lane0_stuff;
    assign _819 = _424 == _2772;
    assign _820 = ~ _819;
    assign _825 = _820 & _824;
    assign _2964 = ~ _825;
    assign _2965 = _2964 & g_data_left_0;
    assign _2968 = _2965 & _2967;
    assign _791 = ~ _785;
    assign _792 = _788 & _791;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _788 <= _556;
        else
            _788 <= _785;
    end
    assign _789 = ~ _788;
    assign _781 = _528[7:7];
    assign _780 = _528[6:6];
    assign _779 = _528[5:5];
    assign _778 = _528[4:4];
    assign _777 = _528[3:3];
    assign _776 = _528[2:2];
    assign _775 = _528[1:1];
    assign _774 = _528[0:0];
    assign _426 = host_lane0_clk_pin;
    always @* begin
        case (_426)
        0:
            _782 = _774;
        1:
            _782 = _775;
        2:
            _782 = _776;
        3:
            _782 = _777;
        4:
            _782 = _778;
        5:
            _782 = _779;
        6:
            _782 = _780;
        default:
            _782 = _781;
        endcase
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _785 <= _556;
        else
            _785 <= _782;
    end
    assign _790 = _785 & _789;
    assign _428 = host_lane0_clk_edge;
    assign _793 = _428 ? _792 : _790;
    assign _1180 = g_ph_0 == _2482;
    assign _749 = _724 & _748;
    assign _750 = _749 & g_hoff_0;
    assign _1177 = ~ _750;
    assign _1176 = ~ _744;
    assign _1178 = _1176 & _1177;
    assign _1181 = _1178 & _1180;
    assign _1182 = _642 ? vdd : _1181;
    assign _1183 = _442 ? _793 : _1182;
    assign _1174 = ~ _447;
    assign _1173 = _615 | _1172;
    assign _1175 = _1173 & _1174;
    assign _1184 = _1175 & _1183;
    assign _2996 = _1184 & _2968;
    assign _2998 = _2996 & _2997;
    assign _6584 = ~ _447;
    assign _6585 = _449 & _6584;
    assign _6586 = _6585 & _2998;
    assign _6590 = _6586 ? _556 : _6588;
    assign _6592 = _4669 ? _556 : _6590;
    assign _6594 = _4667 ? _556 : _6592;
    assign _429 = _6594;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4682 <= _556;
        else
            _4682 <= _429;
    end
    assign _6596 = _4682 | _6595;
    assign _430 = _6596;
    assign _1169 = ~ _447;
    assign _1170 = _449 & _1169;
    assign _1171 = _637 & _1170;
    assign _1172 = _1171 & _430;
    assign _4572 = _637 & _635;
    assign _4571 = _615 | _645;
    assign _4573 = _4571 | _4572;
    assign _4574 = _4573 | _1172;
    assign _4576 = _4574 & _4575;
    assign _6607 = _4576 ? _6606 : g_ph_0;
    assign _6609 = _610 ? _2482 : _6607;
    assign _431 = _6609;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_ph_0 <= _2482;
        else
            g_ph_0 <= _431;
    end
    assign _745 = g_ph_0 < _730;
    assign _675 = _667[7:7];
    assign _674 = _667[6:6];
    assign _673 = _667[5:5];
    assign _672 = _667[4:4];
    assign _671 = _667[3:3];
    assign _670 = _667[2:2];
    assign _669 = _667[1:1];
    assign _433 = pins_hn;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _667 <= _583;
        else
            _667 <= _433;
    end
    assign _668 = _667[0:0];
    always @* begin
        case (_440)
        0:
            _676 = _668;
        1:
            _676 = _669;
        2:
            _676 = _670;
        3:
            _676 = _671;
        4:
            _676 = _672;
        5:
            _676 = _673;
        6:
            _676 = _674;
        default:
            _676 = _675;
        endcase
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _679 <= _556;
        else
            _679 <= _676;
    end
    assign _680 = _679 == _628;
    assign _699 = ~ g_hoff_0;
    assign _700 = _699 & _680;
    assign _748 = _700 ? _747 : _745;
    assign _739 = _704[17:0];
    assign _737 = _704[18:18];
    assign _738 = ~ _737;
    assign _740 = { _738,
                    _739 };
    assign _735 = _732[17:0];
    assign _726 = _436[15:1];
    assign _727 = { _556,
                    _726 };
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _730 <= _2482;
        else
            _730 <= _727;
    end
    assign gnd = 1'b0;
    assign _732 = { gnd,
                    _730,
                    _2721 };
    assign _733 = _732[18:18];
    assign _734 = ~ _733;
    assign _736 = { _734,
                    _735 };
    assign _741 = _736 < _740;
    assign _6610 = _741 | _748;
    assign _6611 = _724 & _6610;
    assign _6616 = _6611 ? _6615 : _6614;
    assign _6618 = _610 ? _556 : _6616;
    assign _434 = _6618;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_hoff_0 <= _556;
        else
            g_hoff_0 <= _434;
    end
    assign _682 = g_hoff_0 & _681;
    assign _698 = _682 ? _697 : _696;
    assign _704 = { _698,
                    _703,
                    vdd };
    assign _705 = _704[18:18];
    assign _706 = ~ _705;
    assign _708 = { _706,
                    _707 };
    assign _660 = _657[17:0];
    assign _653 = { _812,
                    _436 };
    assign _436 = host_lane0_div_int;
    assign _649 = _436[15:1];
    assign _651 = { _2772,
                    _649,
                    _2772 };
    assign _654 = _651 - _653;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _657 <= _716;
        else
            _657 <= _654;
    end
    assign _658 = _657[18:18];
    assign _659 = ~ _658;
    assign _661 = { _659,
                    _660 };
    assign _709 = _661 < _708;
    assign _723 = _709 & _722;
    assign _645 = g_mode_0 == _2693;
    assign _646 = _615 | _645;
    assign _643 = _635 & _639;
    assign _647 = _643 & _646;
    assign _724 = _647 & _723;
    assign _742 = _724 & _741;
    assign _744 = _742 & _743;
    assign _770 = _744 ? _769 : _768;
    assign _438 = host_lane0_code;
    assign _639 = _438 == _3342;
    assign _640 = ~ _639;
    assign _641 = _637 | _640;
    assign _634 = ~ _442;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _631 <= _556;
        else
            _631 <= _628;
    end
    assign _624 = _528[7:7];
    assign _623 = _528[6:6];
    assign _622 = _528[5:5];
    assign _621 = _528[4:4];
    assign _620 = _528[3:3];
    assign _619 = _528[2:2];
    assign _618 = _528[1:1];
    assign _617 = _528[0:0];
    assign _440 = host_lane0_data_pin;
    always @* begin
        case (_440)
        0:
            _625 = _617;
        1:
            _625 = _618;
        2:
            _625 = _619;
        3:
            _625 = _620;
        4:
            _625 = _621;
        5:
            _625 = _622;
        6:
            _625 = _623;
        default:
            _625 = _624;
        endcase
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _628 <= _556;
        else
            _628 <= _625;
    end
    assign _632 = _628 ^ _631;
    assign _633 = _447 & _632;
    assign _635 = _633 & _634;
    assign _642 = _635 & _641;
    assign _773 = _642 ? _772 : _770;
    assign _442 = host_lane0_clk_pin_en;
    assign _794 = _442 ? _793 : _773;
    assign _615 = g_mode_0 == _3342;
    assign _616 = _615 & _447;
    assign _795 = _616 & _794;
    assign _6680 = _795 ? _6679 : _6628;
    assign _1167 = _444 == _814;
    assign _6682 = _1167 ? _2772 : _6680;
    assign _6451 = _444 == _3080;
    assign _6689 = _6451 ? _6688 : _6682;
    assign _610 = _444 == _853;
    assign _6696 = _610 ? _6695 : _6689;
    assign _607 = _444 == _815;
    assign _608 = _607 | _481;
    assign _6698 = _608 ? _2772 : _6696;
    assign _443 = _6698;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            g_mode_0 <= _2772;
        else
            g_mode_0 <= _443;
    end
    assign _637 = g_mode_0 == _2721;
    assign _3023 = _637 | _615;
    assign _4669 = _444 == _853;
    assign _6704 = _4669 ? _558 : _4677;
    assign _4665 = _444 == _815;
    assign _4207 = _1981[90:88];
    assign _4206 = _1975[90:88];
    assign _4205 = _1969[90:88];
    assign _4204 = _1422[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4204;
        1:
            f_w_tx_pin = _4205;
        2:
            f_w_tx_pin = _4206;
        default:
            f_w_tx_pin = _4207;
        endcase
    end
    assign _4200 = _1981[87:87];
    assign _4199 = _1975[87:87];
    assign _4198 = _1969[87:87];
    assign _4197 = _1422[87:87];
    always @* begin
        case (f_winner)
        0:
            _4201 = _4197;
        1:
            _4201 = _4198;
        2:
            _4201 = _4199;
        default:
            _4201 = _4200;
        endcase
    end
    assign _6699 = ~ _4201;
    assign _6700 = _2499 & _6699;
    assign _6702 = _6700 ? f_w_tx_pin : _812;
    assign _444 = _6702;
    assign _4663 = _444 == _814;
    assign _4666 = _4663 | _4665;
    assign _4667 = _4666 | _481;
    assign _6706 = _4667 ? _556 : _6704;
    assign _445 = _6706;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _4677 <= _556;
        else
            _4677 <= _445;
    end
    assign _447 = host_lane0_dir;
    assign _4673 = ~ _447;
    assign _449 = host_pkt0_en;
    assign _4674 = _449 & _4673;
    assign _4678 = _4674 & _4677;
    assign _4679 = _4678 & _3023;
    assign _4684 = _4679 & _4683;
    assign _4689 = _4684 & _4688;
    assign f_pkt_tx_req0 = _4689 & _3187;
    assign _4693 = f_pkt_tx_req0 | _4692;
    assign f_pkt_g0 = _4672 & _4693;
    assign _6707 = f_pkt_g0 & _4692;
    assign _6709 = _6707 | _6708;
    assign _6711 = _6709 | _6710;
    assign _451 = host_spec_locs_we;
    assign f_spec_we = _451 & _518;
    assign _6713 = f_spec_we ? _556 : _6711;
    assign _452 = _6713;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _3129 <= _556;
        else
            _3129 <= _452;
    end
    assign _4671 = ~ _3129;
    assign _3141 = ~ f_sweeping;
    assign _454 = host_rec_we;
    assign _3140 = _454 & _518;
    assign f_store_we = _3140 & _3141;
    assign _6717 = f_pf_n + _853;
    assign _6718 = _6715 ? _6717 : f_pf_n;
    assign _6720 = _4564 ? _812 : _6718;
    assign _6721 = _4516 ? _812 : _6720;
    assign _455 = _6721;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pf_n <= _812;
        else
            f_pf_n <= _455;
    end
    assign _3135 = f_pf_n[2:2];
    assign _3136 = ~ _3135;
    assign _3131 = f_beat_r < _815;
    assign _3137 = _1393 ? _3136 : _3131;
    assign f_fetch_rd = f_in_fetch & _3137;
    assign _3139 = f_fetch_rd | f_sweeping;
    assign _3143 = _3139 | f_store_we;
    assign _4670 = ~ _3143;
    assign _4672 = _4670 & _4671;
    assign _5770 = _4672 & _5769;
    assign _5793 = _5770 & _5792;
    assign _5798 = _5793 & _5797;
    assign _5799 = _5798 & f_in_eval;
    assign _5800 = _5799 & _476;
    assign _5801 = _5800 & f_pf_on;
    assign _5804 = _5801 & _5803;
    assign _6715 = _5804 | _6714;
    assign _6723 = _4564 ? _556 : _6715;
    assign _6724 = _4516 ? _556 : _6723;
    assign _456 = _6724;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pf_infl <= _556;
        else
            f_pf_infl <= _456;
    end
    assign _6728 = f_pf_infl & _6727;
    assign _6729 = _6728 ? _282 : f_shadow0;
    assign _457 = _6729;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_shadow0 <= _1410;
        else
            f_shadow0 <= _457;
    end
    assign _1503 = f_shadow0[63:0];
    assign _4397 = _1503[26:24];
    assign _4396 = _1496[26:24];
    assign _4398 = _1393 ? _4397 : _4396;
    assign _4394 = _1981[93:91];
    assign _4393 = _1975[93:91];
    assign _4392 = _1969[93:91];
    assign _4391 = _1422[93:91];
    always @* begin
        case (f_winner)
        0:
            _4395 = _4391;
        1:
            _4395 = _4392;
        2:
            _4395 = _4393;
        default:
            _4395 = _4394;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4398 : _4395;
    assign _6730 = f_a_rst[1:1];
    assign _6731 = f_act_en & _6730;
    assign _6747 = _6731 ? _6746 : _6744;
    assign _6749 = _510 ? _2482 : _6747;
    assign _458 = _6749;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1455 <= _2482;
        else
            _1455 <= _458;
    end
    assign _2013 = _1969[25:24];
    always @* begin
        case (_2013)
        0:
            _2014 = f_clk0;
        1:
            _2014 = _1455;
        2:
            _2014 = _1458;
        default:
            _2014 = _1458;
        endcase
    end
    assign _2016 = _2014 == _3268;
    assign _2107 = _2016 ? _2106 : _2103;
    assign _1438 = { f_in_eval,
                     f_in_eval };
    assign _1439 = { _1438,
                     _1438 };
    assign _1440 = { _1439,
                     _1439 };
    assign _1981 = f_rec[511:400];
    assign f_chgmask3 = _1981[23:16];
    assign _1975 = f_rec[399:288];
    assign f_chgmask2 = _1975[23:16];
    assign f_chgmask0 = _1422[23:16];
    always @* begin
        case (f_winner)
        0:
            _6755 = f_chgmask0;
        1:
            _6755 = f_chgmask1;
        2:
            _6755 = f_chgmask2;
        default:
            _6755 = f_chgmask3;
        endcase
    end
    assign _6756 = _2499 ? _6755 : _583;
    assign _6757 = ~ _6756;
    assign f_watch = _1496[57:50];
    assign _6752 = ~ f_watch;
    assign _6753 = f_changed_all & _6752;
    assign _6758 = _6753 & _6757;
    assign _460 = host_keep_chg;
    assign _6750 = f_in_eval & _460;
    assign _6759 = _6750 ? _6758 : _583;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6762 <= _583;
        else
            _6762 <= _6759;
    end
    assign f_kept = _6762;
    assign _1441 = f_kept & _1440;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _534 <= _583;
        else
            _534 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _534;
    assign _6764 = _516 == _3342;
    assign _6766 = _6764 ? _583 : f_changed;
    assign _6763 = _516 == _2721;
    assign _6767 = _6763 ? f_changed_all : _6766;
    assign _6769 = _510 ? _583 : _6767;
    assign _462 = _6769;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_changed <= _583;
        else
            f_changed <= _462;
    end
    assign _1437 = f_changed | f_chg_now;
    assign f_changed_all = _1437 | _1441;
    assign _2007 = f_changed_all & f_chgmask1;
    assign _2009 = _2007 == _583;
    assign _2010 = ~ _2009;
    assign f_chgmask1 = _1969[23:16];
    assign _2006 = f_chgmask1 == _583;
    assign _2011 = _2006 | _2010;
    assign _2000 = _1969[7:0];
    assign _1998 = _1969[15:8];
    assign _464 = pins_in;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _528 <= _583;
        else
            _528 <= _464;
    end
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pins_s <= _583;
        else
            f_pins_s <= _528;
    end
    assign _1999 = f_pins_s ^ _1998;
    assign _2001 = _1999 & _2000;
    assign _2003 = _2001 == _583;
    assign _1969 = f_rec[287:176];
    assign f_valid1 = _1969[111:111];
    assign _2004 = f_valid1 & _2003;
    assign _2012 = _2004 & _2011;
    assign _2108 = _2012 & _2107;
    assign _2118 = _2108 & _2117;
    assign _2157 = _2118 & _2156;
    assign _2158 = f_in_eval & _2157;
    assign _2162 = _2158 & _2161;
    assign f_fire1 = _2162 & _1996;
    assign _2505 = f_fire1 ? _2721 : _2503;
    assign f_winner = f_fire0 ? _2772 : _2505;
    always @* begin
        case (f_winner)
        0:
            _6779 = _4518;
        1:
            _6779 = _4522;
        2:
            _6779 = _4527;
        default:
            _6779 = _4532;
        endcase
    end
    assign _6780 = _6779 == _1391;
    assign _6781 = ~ _6780;
    assign _6782 = _6781 ? _6779 : _1391;
    assign _466 = host_recover_loc;
    assign _6773 = _510 ? _466 : _6772;
    assign _467 = _6773;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _6772 <= _1390;
        else
            _6772 <= _467;
    end
    assign f_policy = _1496[59:58];
    assign _6776 = f_policy == _3342;
    assign _6777 = _6776 ? _6772 : _1391;
    assign _6778 = f_viol_now ? _6777 : _1391;
    assign _6783 = _2499 ? _6782 : _6778;
    assign _6774 = _516 == _3342;
    assign _6784 = _6774 ? _6783 : _1391;
    assign _6785 = _510 ? _152 : _6784;
    assign _468 = _6785;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1391 <= _1390;
        else
            _1391 <= _468;
    end
    assign _4518 = _1422[110:105];
    assign _4519 = _4518 == _1391;
    assign _4520 = ~ _4519;
    assign _4521 = f_valid0 & _4520;
    assign _4526 = _4521 | _4525;
    assign _4531 = _4526 | _4530;
    assign _4536 = _4531 | _4535;
    assign _4517 = f_in_eval & _476;
    assign _4537 = _4517 & _4536;
    assign _4564 = _4537 & _4563;
    assign _6787 = _4564 ? _558 : f_pf_on;
    assign _4514 = ~ _1393;
    assign _4515 = f_in_fetch & _4514;
    assign _4513 = _510 | _1405;
    assign _4516 = _4513 | _4515;
    assign _6789 = _4516 ? _556 : _6787;
    assign _469 = _6789;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pf_on <= _556;
        else
            f_pf_on <= _469;
    end
    assign vdd = 1'b1;
    assign _471 = clear;
    assign _473 = clock;
    assign _6790 = ~ _1405;
    assign _6791 = _1393 & _6790;
    assign _474 = _6791;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1379 <= _556;
        else
            _1379 <= _474;
    end
    assign _476 = host_fetch_ahead;
    assign _1380 = _476 | _1379;
    assign _1375 = f_beat_r == _812;
    assign _1376 = f_in_fetch & _1375;
    assign _1381 = _1376 & _1380;
    assign _1385 = _1381 & f_pf_on;
    assign _1393 = _1385 & _1392;
    assign _1405 = _1393 & _1404;
    assign _1372 = f_beat_r == _815;
    assign _1373 = f_in_fetch & _1372;
    assign f_entry_now = _1373 | _1405;
    assign f_act_en = f_entry_now | _2499;
    assign _6793 = f_act_en & _6792;
    assign _6809 = _6793 ? _6808 : _6806;
    assign _6811 = _510 ? _2482 : _6809;
    assign _477 = _6811;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_clk0 <= _2482;
        else
            f_clk0 <= _477;
    end
    assign _2743 = _1496[33:32];
    always @* begin
        case (_2743)
        0:
            _2744 = f_clk0;
        1:
            _2744 = _1455;
        2:
            _2744 = _1458;
        default:
            _2744 = _1458;
        endcase
    end
    assign _2742 = _1496[49:34];
    assign _2745 = _2742 < _2744;
    assign _1496 = f_rec[63:0];
    assign _2740 = _1496[31:31];
    assign _2738 = ~ _2499;
    assign _2739 = f_in_eval & _2738;
    assign _2741 = _2739 & _2740;
    assign _2746 = _2741 & _2745;
    assign _2751 = _2746 & _2750;
    assign _2759 = _2751 | f_unexp_now;
    assign f_viol_now = _2759 | f_amb_now;
    assign _6817 = f_viol_now ? _6816 : f_beat_r;
    assign _6820 = _2499 ? _6819 : _6817;
    assign _6813 = _516 == _3342;
    assign _6821 = _6813 ? _6820 : f_beat_r;
    assign _6812 = _516 == _2721;
    assign _6826 = _6812 ? _6825 : _6821;
    assign _6828 = _510 ? _812 : _6826;
    assign _478 = _6828;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_beat_r <= _812;
        else
            f_beat_r <= _478;
    end
    assign _1464 = f_beat_r == _812;
    assign f_in_fetch = _516 == _2721;
    assign _1465 = f_in_fetch & _1464;
    assign _6833 = _1465 ? _2361 : _6832;
    assign _6829 = _516 == _2721;
    assign _6834 = _6829 ? _6833 : _1411;
    assign _479 = _6834;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _1411 <= _1410;
        else
            _1411 <= _479;
    end
    assign f_rec = { _1411,
                     _1414,
                     _1417,
                     _1420 };
    assign _1422 = f_rec[175:64];
    assign f_valid0 = _1422[111:111];
    assign _1430 = f_valid0 & _1429;
    assign _1448 = _1430 & _1447;
    assign _1834 = _1448 & _1833;
    assign _1907 = _1834 & _1906;
    assign _1954 = _1907 & _1953;
    assign f_in_eval = _516 == _3342;
    assign _1955 = f_in_eval & _1954;
    assign _1964 = _1955 & _1963;
    assign f_fire0 = _1964 & _1996;
    assign _2164 = f_fire0 | f_fire1;
    assign _2331 = _2164 | f_fire2;
    assign _2499 = _2331 | f_fire3;
    assign _6853 = _2499 ? _6852 : _6850;
    assign _6838 = _516 == _2693;
    assign _6840 = _6838 ? _2772 : _516;
    assign _6836 = _516 == _3342;
    assign _6854 = _6836 ? _6853 : _6840;
    assign _6835 = _516 == _2721;
    assign _6857 = _6835 ? _6856 : _6854;
    assign _481 = host_stop;
    assign _6859 = _481 ? _2772 : _6857;
    assign _6861 = _510 ? _2721 : _6859;
    assign _482 = _6861;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            _516 <= _2772;
        else
            _516 <= _482;
    end
    assign _518 = _516 == _2772;
    assign _484 = host_verify;
    assign _4244 = _484 & _518;
    assign _4246 = _4244 & _4245;
    assign _6863 = _4246 ? _558 : f_sweeping;
    assign _6873 = f_sweeping ? _6872 : _6863;
    assign _485 = _6873;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_sweeping <= _556;
        else
            f_sweeping <= _485;
    end
    assign _6886 = f_sweeping ? _6885 : _6879;
    assign _486 = _6886;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_image_valid <= _556;
        else
            f_image_valid <= _486;
    end
    assign _488 = host_start;
    assign _497 = _488 & f_image_valid;
    assign _507 = _497 & _506;
    assign _510 = _507 & _509;
    assign _6921 = _510 ? _583 : _6919;
    assign _489 = _6921;
    always @(posedge _473 or posedge _471) begin
        if (_471)
            f_pout <= _583;
        else
            f_pout <= _489;
    end
    assign _2611 = f_pout[7:7];
    assign _491 = host_pin_src;
    assign _2607 = _491[23:21];
    always @* begin
        case (_2607)
        0:
            _2618 = _2611;
        1:
            _2618 = f_lane0_out;
        2:
            _2618 = _2612;
        3:
            _2618 = _2613;
        4:
            _2618 = _2615;
        5:
            _2618 = f_lane1_out;
        6:
            _2618 = _2616;
        default:
            _2618 = _2617;
        endcase
    end
    assign _2682 = { _2618,
                     _2627,
                     _2636,
                     _2645,
                     _2654,
                     _2663,
                     _2672,
                     _2681 };
    assign _6923 = _2682 & _6922;
    assign tr_gap = f_tr_gap;
    assign pins_out = _6923;
    assign pins_oe = _4243;
    assign st_running = _4169;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1391;
    assign st_accepting = _4168;
    assign st_taken = _2737;
    assign st_taken_edge = _2776;
    assign st_viol = _2763;
    assign st_viol_kind = _2773;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1217;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4164;
    assign st_rx_empty = _3950;
    assign st_vlog_data = _3948;
    assign st_vlog_empty = _3249;
    assign st_cov_rdata = _3400;
    assign st_irq = _3253;
    assign st_halted_viol = _3207;
    assign st_rx_overflow = _3200;
    assign st_vlog_overflow = _3116;
    assign st_cov_overrun = _3109;
    assign st_host_err = _3093;
    assign st_host_err_cause = _3098;
    assign st_lane_active = _3024;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3014;
    assign st_tx_underrun = _2990;
    assign st_digest = _2767;
    assign st_trip = _2685;
    assign st_drops = _2606;
    assign st_lane_status = _1131;
    assign st_pkt_busy = _292;
    assign st_pkt_rdata = _584;
    assign st_pkt_cnt = _578;
    assign st_cnt = _571;
    assign st_crc = _568;
    assign st_spec_locs = _502;
    assign st_trace_ptr = _565;
    assign st_trace_full = _551;
    assign st_trace_wrapped = _557;

endmodule
