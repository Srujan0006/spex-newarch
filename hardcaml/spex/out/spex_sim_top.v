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
    host_cover_en,
    host_vlog_pop,
    host_open_drain,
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
    st_spec_locs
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
    input host_cover_en;
    input host_vlog_pop;
    input [7:0] host_open_drain;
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

    wire [23:0] _491;
    wire [7:0] _496;
    wire [7:0] _518;
    wire [7:0] _5;
    reg [7:0] _497;
    wire [2:0] _729;
    wire [2:0] _770;
    wire [2:0] _771;
    wire [2:0] _732;
    wire [2:0] _731;
    wire [2:0] _733;
    wire [2:0] _734;
    wire [2:0] _772;
    wire [2:0] _774;
    wire [2:0] _776;
    wire [2:0] _8;
    reg [2:0] _730;
    wire [7:0] _1047;
    wire [2:0] _1022;
    wire [2:0] _984;
    wire [2:0] _985;
    wire [2:0] _1023;
    wire [2:0] _1025;
    wire [2:0] _1027;
    wire [2:0] _9;
    reg [2:0] _981;
    wire [7:0] _1037;
    wire [15:0] _1048;
    wire [7:0] _1157;
    wire [7:0] _1158;
    wire [7:0] _1153;
    wire _1154;
    wire _1155;
    wire _1146;
    wire _1143;
    wire _1144;
    wire _1140;
    wire _1137;
    wire _1138;
    wire _1139;
    wire _1141;
    wire _1145;
    wire _1147;
    wire _1136;
    wire _1148;
    wire _1149;
    wire _1156;
    wire [7:0] _1159;
    wire [7:0] _1161;
    wire [7:0] _11;
    reg [7:0] _1152;
    wire [7:0] _1276;
    wire _1272;
    wire _1273;
    wire _1264;
    wire _1261;
    wire _1262;
    wire _1258;
    wire _1255;
    wire _1256;
    wire _1257;
    wire _1259;
    wire _1263;
    wire _1265;
    wire _1135;
    wire _1253;
    wire _1254;
    wire _1266;
    wire _1267;
    wire _1274;
    wire [7:0] _1277;
    wire [7:0] _1279;
    wire [7:0] _12;
    reg [7:0] _1270;
    wire [7:0] _2484;
    wire _2480;
    wire _2481;
    wire _2474;
    wire _2475;
    wire _2482;
    wire [7:0] _2485;
    wire [7:0] _2487;
    wire [7:0] _13;
    reg [7:0] _2478;
    wire [7:0] _2499;
    wire _2495;
    wire _2496;
    wire _2497;
    wire [7:0] _2500;
    wire [7:0] _2502;
    wire [7:0] _14;
    reg [7:0] _2493;
    wire [7:0] _2523;
    wire _2519;
    wire _2520;
    wire _2521;
    wire [7:0] _2524;
    wire _16;
    wire [7:0] _2526;
    wire [7:0] _17;
    reg [7:0] _2517;
    wire [39:0] _2527;
    wire [3:0] _2605;
    wire _2645;
    wire _2646;
    wire [1:0] _2642;
    wire _2643;
    wire _2647;
    reg [7:0] _2637;
    wire [7:0] _2628;
    wire [7:0] _2629;
    wire [7:0] _2630;
    reg [7:0] _2633;
    wire [7:0] _2620;
    wire [7:0] _19;
    wire [7:0] _2621;
    reg [7:0] _2624;
    wire [7:0] _2634;
    wire [7:0] _2638;
    wire _2640;
    wire _2641;
    wire _2617;
    wire _2618;
    wire [1:0] _2614;
    wire _2615;
    wire _2619;
    wire _2611;
    wire [5:0] _2609;
    wire _2610;
    wire _2612;
    wire _2608;
    wire _2613;
    wire [3:0] f_trip_now;
    wire [3:0] _2649;
    wire [3:0] _2651;
    wire [3:0] _20;
    reg [3:0] _2606;
    wire [31:0] _2697;
    wire [31:0] _2873;
    wire _2871;
    wire [31:0] _2874;
    wire _2869;
    wire _2863;
    wire [31:0] _2866;
    wire _2855;
    wire [31:0] _2858;
    wire _2847;
    wire [31:0] _2850;
    wire _2839;
    wire [31:0] _2842;
    wire _2831;
    wire [31:0] _2834;
    wire _2823;
    wire [31:0] _2826;
    wire _2815;
    wire [31:0] _2818;
    wire _2807;
    wire [31:0] _2810;
    wire _2799;
    wire [31:0] _2802;
    wire _2791;
    wire [31:0] _2794;
    wire _2783;
    wire [31:0] _2786;
    wire _2775;
    wire [31:0] _2778;
    wire _2767;
    wire [31:0] _2770;
    wire _2759;
    wire [31:0] _2762;
    wire _2751;
    wire [31:0] _2754;
    wire _2743;
    wire [31:0] _2746;
    wire _2735;
    wire [31:0] _2738;
    wire _2727;
    wire [31:0] _2730;
    wire _2719;
    wire [31:0] _2722;
    wire [11:0] _2713;
    wire [7:0] _2711;
    wire [5:0] _2710;
    wire [1:0] _2708;
    wire [1:0] _2709;
    wire [19:0] _2712;
    wire [31:0] _2714;
    wire [31:0] _2715;
    wire [30:0] _2716;
    wire [31:0] _2718;
    wire [31:0] _2723;
    wire [30:0] _2724;
    wire [31:0] _2726;
    wire [31:0] _2731;
    wire [30:0] _2732;
    wire [31:0] _2734;
    wire [31:0] _2739;
    wire [30:0] _2740;
    wire [31:0] _2742;
    wire [31:0] _2747;
    wire [30:0] _2748;
    wire [31:0] _2750;
    wire [31:0] _2755;
    wire [30:0] _2756;
    wire [31:0] _2758;
    wire [31:0] _2763;
    wire [30:0] _2764;
    wire [31:0] _2766;
    wire [31:0] _2771;
    wire [30:0] _2772;
    wire [31:0] _2774;
    wire [31:0] _2779;
    wire [30:0] _2780;
    wire [31:0] _2782;
    wire [31:0] _2787;
    wire [30:0] _2788;
    wire [31:0] _2790;
    wire [31:0] _2795;
    wire [30:0] _2796;
    wire [31:0] _2798;
    wire [31:0] _2803;
    wire [30:0] _2804;
    wire [31:0] _2806;
    wire [31:0] _2811;
    wire [30:0] _2812;
    wire [31:0] _2814;
    wire [31:0] _2819;
    wire [30:0] _2820;
    wire [31:0] _2822;
    wire [31:0] _2827;
    wire [30:0] _2828;
    wire [31:0] _2830;
    wire [31:0] _2835;
    wire [30:0] _2836;
    wire [31:0] _2838;
    wire [31:0] _2843;
    wire [30:0] _2844;
    wire [31:0] _2846;
    wire [31:0] _2851;
    wire [30:0] _2852;
    wire [31:0] _2854;
    wire [31:0] _2859;
    wire [30:0] _2860;
    wire [31:0] _2862;
    wire [31:0] _2867;
    wire [30:0] _2868;
    wire [31:0] _2870;
    wire [31:0] _2875;
    wire _2695;
    wire [31:0] _2876;
    reg _2664;
    wire _2665;
    wire [31:0] _2878;
    wire [31:0] _22;
    reg [31:0] _2698;
    wire _2922;
    wire _2911;
    wire _2916;
    wire _2900;
    wire _2905;
    wire _2917;
    wire _2893;
    wire _2894;
    wire _2918;
    wire _2923;
    wire _2925;
    wire _24;
    reg _2921;
    wire _2926;
    wire _2942;
    wire _2947;
    wire _2949;
    wire _26;
    reg _2945;
    wire [1:0] _2955;
    wire [2:0] _3023;
    wire [2:0] _3025;
    wire [2:0] _31;
    reg [2:0] _3022;
    wire _3018;
    wire [2:0] _3008;
    wire [2:0] _3004;
    wire [2:0] _3005;
    wire [2:0] _3009;
    wire [2:0] _3000;
    wire [2:0] _2999;
    wire [2:0] _3001;
    wire [2:0] _2998;
    wire [2:0] _3002;
    wire [2:0] _3010;
    wire _2986;
    wire _2982;
    wire _2983;
    wire _2984;
    wire _2985;
    wire _2987;
    wire _2995;
    wire _2977;
    wire _2978;
    wire _2979;
    wire _2974;
    wire _2975;
    wire [1:0] _34;
    wire _2972;
    wire _2973;
    wire _2976;
    wire _2980;
    wire _2968;
    wire _2964;
    wire _2969;
    wire _2962;
    wire _36;
    wire _2961;
    wire _2963;
    wire _2970;
    wire _2959;
    wire _2956;
    wire _2960;
    wire _2971;
    wire _2981;
    wire _2996;
    wire [2:0] _3011;
    wire _3013;
    wire _3014;
    wire _3019;
    wire _3027;
    wire _38;
    wire _3029;
    wire _39;
    reg _3017;
    wire _2512;
    wire _2513;
    wire _2507;
    wire _2514;
    wire _3034;
    wire _3036;
    wire _41;
    reg _3032;
    wire _2490;
    wire _3041;
    wire _3043;
    wire _43;
    reg _3039;
    wire _3088;
    wire f_pkt_drop1;
    wire _45;
    wire _3112;
    wire f_pkt_drop0;
    wire _46;
    wire _3119;
    wire _3117;
    wire _2472;
    wire _2465;
    wire _2473;
    wire _1251;
    wire _1247;
    wire _1252;
    wire _3114;
    wire _47;
    wire _3115;
    wire _3116;
    wire _3118;
    wire _3120;
    wire _3125;
    wire _3127;
    wire _48;
    reg _3123;
    wire _3132;
    wire _3131;
    wire _3133;
    wire _3134;
    wire _3139;
    wire _52;
    wire _3141;
    wire _3143;
    wire _53;
    reg _3137;
    wire _3149;
    wire _3151;
    wire _3147;
    wire _3153;
    wire _3154;
    wire _3155;
    wire _3145;
    wire _3156;
    wire _3158;
    wire _54;
    reg _3130;
    wire _3173;
    wire [4:0] _56;
    wire [5:0] _3166;
    wire _3167;
    wire _3168;
    wire _58;
    wire _3169;
    wire [4:0] _3161;
    wire [4:0] _3159;
    wire [4:0] _60;
    wire _3160;
    wire [4:0] _3162;
    wire [5:0] _3163;
    wire _3164;
    wire _3165;
    wire _3170;
    wire _3174;
    wire _3175;
    wire _3176;
    wire _3278;
    wire _3277;
    wire _3279;
    wire _3270;
    wire _3268;
    wire _3266;
    wire _63;
    wire _3265;
    wire _3267;
    wire _3269;
    wire f_host_cov_we;
    wire _3272;
    wire [11:0] _3259;
    wire _3256;
    wire _3257;
    wire [11:0] _3258;
    wire _3260;
    wire [11:0] _3261;
    wire [11:0] _3262;
    wire [11:0] _3209;
    wire [11:0] _3206;
    wire [12:0] _3203;
    wire [9:0] _3200;
    wire [12:0] _3201;
    wire [12:0] _3202;
    reg [2:0] _3177;
    wire [2:0] _64;
    reg [2:0] _3197;
    wire [12:0] _3198;
    wire [12:0] _3183;
    wire [12:0] _3182;
    wire [15:0] _3178;
    wire _3181;
    wire [12:0] _3184;
    wire [12:0] _65;
    reg [12:0] _3193;
    wire _3199;
    wire [12:0] _3204;
    wire [12:0] _3190;
    wire _3205;
    wire [11:0] _3208;
    wire [15:0] _3185;
    wire _3186;
    wire _66;
    reg _3189;
    wire [11:0] _3210;
    wire [11:0] _67;
    reg [11:0] _3249;
    wire [11:0] _3213;
    reg [1:0] _3179;
    reg [15:0] _3180;
    wire [15:0] _3211;
    wire _3212;
    wire [11:0] _3215;
    wire [11:0] _68;
    reg [11:0] _3246;
    wire _3250;
    wire _3251;
    wire [11:0] _3252;
    wire [11:0] _3243;
    wire _3253;
    wire [11:0] _3254;
    wire _3242;
    wire [11:0] _3255;
    wire [7:0] _3238;
    wire [1:0] _3233;
    wire _3217;
    wire _3216;
    wire _3218;
    wire _69;
    reg _3231;
    wire [1:0] _3234;
    wire [6:0] _3228;
    wire [8:0] _3235;
    wire [7:0] _3226;
    wire [8:0] _3227;
    wire [8:0] _3236;
    wire _3237;
    wire [7:0] _3240;
    wire [31:0] _3263;
    wire [31:0] _71;
    wire [31:0] _3264;
    reg [31:0] _3273[0:255];
    wire [7:0] _72;
    reg [7:0] _3224;
    wire [7:0] _2508;
    wire [7:0] _73;
    reg [7:0] _2511;
    wire [7:0] _75;
    wire [7:0] _3221;
    wire _3219;
    wire _77;
    wire _2503;
    wire _3220;
    wire _78;
    reg _2506;
    wire _79;
    reg _2967;
    wire [7:0] _3225;
    wire [31:0] _3274;
    reg [31:0] _3280;
    wire [31:0] _80;
    wire _3281;
    wire _3282;
    wire [31:0] _3284;
    wire _3829;
    wire _3830;
    wire [47:0] _3827;
    reg [47:0] _3831;
    wire _3823;
    wire _3824;
    reg [47:0] _3825;
    wire _3817;
    wire _3818;
    reg [47:0] _3819;
    wire _3811;
    wire _3812;
    reg [47:0] _3813;
    wire _3805;
    wire _3806;
    reg [47:0] _3807;
    wire _3799;
    wire _3800;
    reg [47:0] _3801;
    wire _3793;
    wire _3794;
    reg [47:0] _3795;
    wire [2:0] _3291;
    wire [2:0] _3292;
    wire [2:0] _83;
    reg [2:0] _3289;
    wire _3787;
    wire _3788;
    wire [2:0] _3760;
    wire [28:0] _3300;
    wire [28:0] _3302;
    wire [28:0] _3303;
    wire [2:0] _3296;
    wire _3298;
    wire [28:0] _3304;
    wire [28:0] _84;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3757;
    wire [2:0] _3322;
    wire _3318;
    wire _3319;
    wire _3316;
    wire _3320;
    wire [2:0] _3323;
    wire _3313;
    wire _3314;
    wire _3311;
    wire _3310;
    wire _3312;
    wire _3315;
    wire [2:0] _3325;
    wire _3306;
    wire [2:0] _3326;
    wire [2:0] _85;
    reg [2:0] _3309;
    wire _3748;
    wire [2:0] _3750;
    wire [2:0] _3343;
    wire _3339;
    wire _3340;
    wire _3337;
    wire _3341;
    wire [2:0] _3344;
    wire _3334;
    wire _3335;
    wire _3332;
    wire _3331;
    wire _3333;
    wire _3336;
    wire [2:0] _3346;
    wire _3327;
    wire [2:0] _3347;
    wire [2:0] _86;
    reg [2:0] _3330;
    wire _3745;
    wire [2:0] _3747;
    wire [2:0] _3751;
    wire [2:0] _3364;
    wire _3360;
    wire _3361;
    wire _3358;
    wire _3362;
    wire [2:0] _3365;
    wire _3355;
    wire _3356;
    wire _3353;
    wire _3352;
    wire _3354;
    wire _3357;
    wire [2:0] _3367;
    wire _3348;
    wire [2:0] _3368;
    wire [2:0] _87;
    reg [2:0] _3351;
    wire _3741;
    wire [2:0] _3743;
    wire [2:0] _3385;
    wire _3381;
    wire _3382;
    wire _3379;
    wire _3383;
    wire [2:0] _3386;
    wire _3376;
    wire _3377;
    wire _3374;
    wire _3373;
    wire _3375;
    wire _3378;
    wire [2:0] _3388;
    wire _3369;
    wire [2:0] _3389;
    wire [2:0] _88;
    reg [2:0] _3372;
    wire _3738;
    wire [2:0] _3740;
    wire [2:0] _3744;
    wire [2:0] _3752;
    wire [2:0] _3406;
    wire _3402;
    wire _3403;
    wire _3400;
    wire _3404;
    wire [2:0] _3407;
    wire _3397;
    wire _3398;
    wire _3395;
    wire _3394;
    wire _3396;
    wire _3399;
    wire [2:0] _3409;
    wire _3390;
    wire [2:0] _3410;
    wire [2:0] _89;
    reg [2:0] _3393;
    wire _3733;
    wire [2:0] _3735;
    wire [2:0] _3427;
    wire _3423;
    wire _3424;
    wire _3421;
    wire _3425;
    wire [2:0] _3428;
    wire _3418;
    wire _3419;
    wire _3416;
    wire _3415;
    wire _3417;
    wire _3420;
    wire [2:0] _3430;
    wire _3411;
    wire [2:0] _3431;
    wire [2:0] _90;
    reg [2:0] _3414;
    wire _3730;
    wire [2:0] _3732;
    wire [2:0] _3736;
    wire [2:0] _3448;
    wire _3444;
    wire _3445;
    wire _3442;
    wire _3446;
    wire [2:0] _3449;
    wire _3439;
    wire _3440;
    wire _3437;
    wire _3436;
    wire _3438;
    wire _3441;
    wire [2:0] _3451;
    wire _3432;
    wire [2:0] _3452;
    wire [2:0] _91;
    reg [2:0] _3435;
    wire _3726;
    wire [2:0] _3728;
    wire [2:0] _3469;
    wire _3465;
    wire _3466;
    wire _3463;
    wire _3467;
    wire [2:0] _3470;
    wire _3460;
    wire _3461;
    wire _3458;
    wire _3457;
    wire _3459;
    wire _3462;
    wire [2:0] _3472;
    wire _3453;
    wire [2:0] _3473;
    wire [2:0] _92;
    reg [2:0] _3456;
    wire _3723;
    wire [2:0] _3725;
    wire [2:0] _3729;
    wire [2:0] _3737;
    wire [2:0] _3753;
    wire _3718;
    wire _3717;
    wire _3719;
    wire _3715;
    wire _3714;
    wire _3716;
    wire _3720;
    wire _3711;
    wire _3710;
    wire _3712;
    wire _3708;
    wire _3707;
    wire _3709;
    wire _3713;
    wire _3721;
    wire [2:0] _3754;
    wire [2:0] _3491;
    wire _3487;
    wire _3488;
    wire _3485;
    wire _3489;
    wire [2:0] _3492;
    wire _3482;
    wire _3483;
    wire _3481;
    wire _3484;
    wire [2:0] _3494;
    wire _3475;
    wire [2:0] _3480;
    wire _3474;
    wire [2:0] _3495;
    wire [2:0] _93;
    reg [2:0] _3478;
    wire _3696;
    wire _3695;
    wire _3697;
    wire [2:0] _3699;
    wire [2:0] _3513;
    wire _3509;
    wire _3510;
    wire _3507;
    wire _3511;
    wire [2:0] _3514;
    wire _3504;
    wire _3505;
    wire _3503;
    wire _3506;
    wire [2:0] _3516;
    wire _3497;
    wire [2:0] _3502;
    wire _3496;
    wire [2:0] _3517;
    wire [2:0] _94;
    reg [2:0] _3500;
    wire _3691;
    wire _3690;
    wire _3692;
    wire [2:0] _3694;
    wire _3700;
    wire [2:0] _3701;
    wire [2:0] _3535;
    wire _3531;
    wire _3532;
    wire _3529;
    wire _3533;
    wire [2:0] _3536;
    wire _3526;
    wire _3527;
    wire _3525;
    wire _3528;
    wire [2:0] _3538;
    wire _3519;
    wire [2:0] _3524;
    wire _3518;
    wire [2:0] _3539;
    wire [2:0] _95;
    reg [2:0] _3522;
    wire _3684;
    wire _3683;
    wire _3685;
    wire [2:0] _3687;
    wire [2:0] _3557;
    wire _3553;
    wire _3554;
    wire _3551;
    wire _3555;
    wire [2:0] _3558;
    wire _3548;
    wire _3549;
    wire _3547;
    wire _3550;
    wire [2:0] _3560;
    wire _3541;
    wire [2:0] _3546;
    wire _3540;
    wire [2:0] _3561;
    wire [2:0] _96;
    reg [2:0] _3544;
    wire _3679;
    wire _3678;
    wire _3680;
    wire [2:0] _3682;
    wire _3688;
    wire [2:0] _3689;
    wire _3702;
    wire [2:0] _3703;
    wire [2:0] _3579;
    wire _3575;
    wire _3576;
    wire _3573;
    wire _3577;
    wire [2:0] _3580;
    wire _3570;
    wire _3571;
    wire _3569;
    wire _3572;
    wire [2:0] _3582;
    wire _3563;
    wire [2:0] _3568;
    wire _3562;
    wire [2:0] _3583;
    wire [2:0] _97;
    reg [2:0] _3566;
    wire _3670;
    wire _3669;
    wire _3671;
    wire [2:0] _3673;
    wire [2:0] _3601;
    wire _3597;
    wire _3598;
    wire _3595;
    wire _3599;
    wire [2:0] _3602;
    wire _3592;
    wire _3593;
    wire _3591;
    wire _3594;
    wire [2:0] _3604;
    wire _3585;
    wire [2:0] _3590;
    wire _3584;
    wire [2:0] _3605;
    wire [2:0] _98;
    reg [2:0] _3588;
    wire _3665;
    wire _3664;
    wire _3666;
    wire [2:0] _3668;
    wire _3674;
    wire [2:0] _3675;
    wire [2:0] _3623;
    wire _3619;
    wire _3620;
    wire _3617;
    wire _3621;
    wire [2:0] _3624;
    wire _3614;
    wire _3615;
    wire _3613;
    wire _3616;
    wire [2:0] _3626;
    wire _3607;
    wire [2:0] _3612;
    wire _3606;
    wire [2:0] _3627;
    wire [2:0] _99;
    reg [2:0] _3610;
    wire _3658;
    wire _3657;
    wire _3659;
    wire [2:0] _3661;
    wire [2:0] _3645;
    wire _3641;
    wire _3642;
    wire _3639;
    wire _3643;
    wire [2:0] _3646;
    wire _3636;
    wire _3637;
    wire _3635;
    wire _3638;
    wire [2:0] _3648;
    wire _3629;
    wire [2:0] _3634;
    wire _3628;
    wire [2:0] _3649;
    wire [2:0] _100;
    reg [2:0] _3632;
    wire _3653;
    wire _3652;
    wire _3654;
    wire [2:0] _3656;
    wire _3662;
    wire [2:0] _3663;
    wire _3676;
    wire [2:0] _3677;
    wire _3704;
    wire [2:0] _3705;
    wire [2:0] _3706;
    wire [2:0] _3755;
    wire [2:0] _3650;
    wire _3756;
    wire [28:0] _3759;
    wire [31:0] _3761;
    wire [47:0] _3762;
    reg [47:0] _3765;
    wire [47:0] _101;
    reg [47:0] _3789;
    wire [2:0] _3782;
    wire [3:0] _3771;
    wire [3:0] _3772;
    wire [3:0] _3770;
    wire [3:0] _3773;
    wire [3:0] _2488;
    wire _2489;
    wire _3285;
    wire _3286;
    wire _3768;
    wire [3:0] _3774;
    reg [3:0] _3777;
    wire [3:0] _102;
    wire _3172;
    wire _3766;
    wire _104;
    wire _3767;
    wire [2:0] _3783;
    wire [2:0] _105;
    reg [2:0] _3780;
    reg [47:0] _3832;
    wire [4:0] _4044;
    wire _4045;
    wire _4046;
    reg [7:0] _4047;
    wire [4:0] _4038;
    wire _4039;
    wire _4040;
    reg [7:0] _4041;
    wire [4:0] _4032;
    wire _4033;
    wire _4034;
    reg [7:0] _4035;
    wire [4:0] _4026;
    wire _4027;
    wire _4028;
    reg [7:0] _4029;
    wire [4:0] _4020;
    wire _4021;
    wire _4022;
    reg [7:0] _4023;
    wire [4:0] _4014;
    wire _4015;
    wire _4016;
    reg [7:0] _4017;
    wire [4:0] _4008;
    wire _4009;
    wire _4010;
    reg [7:0] _4011;
    wire [4:0] _4002;
    wire _4003;
    wire _4004;
    reg [7:0] _4005;
    wire [4:0] _3996;
    wire _3997;
    wire _3998;
    reg [7:0] _3999;
    wire [4:0] _3990;
    wire _3991;
    wire _3992;
    reg [7:0] _3993;
    wire [4:0] _3984;
    wire _3985;
    wire _3986;
    reg [7:0] _3987;
    wire [4:0] _3978;
    wire _3979;
    wire _3980;
    reg [7:0] _3981;
    wire [4:0] _3972;
    wire _3973;
    wire _3974;
    reg [7:0] _3975;
    wire [4:0] _3966;
    wire _3967;
    wire _3968;
    reg [7:0] _3969;
    wire [4:0] _3960;
    wire _3961;
    wire _3962;
    reg [7:0] _3963;
    wire [4:0] _3954;
    wire _3955;
    wire _3956;
    reg [7:0] _3957;
    wire [4:0] _3948;
    wire _3949;
    wire _3950;
    reg [7:0] _3951;
    wire [4:0] _3942;
    wire _3943;
    wire _3944;
    reg [7:0] _3945;
    wire [4:0] _3936;
    wire _3937;
    wire _3938;
    reg [7:0] _3939;
    wire [4:0] _3930;
    wire _3931;
    wire _3932;
    reg [7:0] _3933;
    wire [4:0] _3924;
    wire _3925;
    wire _3926;
    reg [7:0] _3927;
    wire [4:0] _3918;
    wire _3919;
    wire _3920;
    reg [7:0] _3921;
    wire [4:0] _3912;
    wire _3913;
    wire _3914;
    reg [7:0] _3915;
    wire [4:0] _3906;
    wire _3907;
    wire _3908;
    reg [7:0] _3909;
    wire [4:0] _3900;
    wire _3901;
    wire _3902;
    reg [7:0] _3903;
    wire [4:0] _3894;
    wire _3895;
    wire _3896;
    reg [7:0] _3897;
    wire [4:0] _3888;
    wire _3889;
    wire _3890;
    reg [7:0] _3891;
    wire [4:0] _3882;
    wire _3883;
    wire _3884;
    reg [7:0] _3885;
    wire [4:0] _3876;
    wire _3877;
    wire _3878;
    reg [7:0] _3879;
    wire [4:0] _3870;
    wire _3871;
    wire _3872;
    reg [7:0] _3873;
    wire _3865;
    wire _3866;
    reg [7:0] _3867;
    wire [4:0] _3845;
    wire [4:0] _3846;
    wire [4:0] _3840;
    wire [4:0] _3841;
    wire [4:0] _3847;
    reg [4:0] _3850;
    wire [4:0] _108;
    wire _3859;
    wire _3860;
    reg [7:0] _3861;
    wire [4:0] _3854;
    wire [4:0] _3855;
    wire [4:0] _109;
    reg [4:0] _3844;
    reg [7:0] _4048;
    wire [31:0] _4049;
    wire [31:0] _4050;
    wire [31:0] _113;
    reg [31:0] ts_reg;
    wire [1:0] _2703;
    wire [1:0] _2699;
    wire [1:0] _2701;
    reg [1:0] _2704;
    reg _2694;
    reg [1:0] _2707;
    reg _2668;
    wire _4051;
    wire _4052;
    wire _4053;
    wire [7:0] _4125;
    wire [7:0] _4126;
    wire [7:0] _4075;
    wire [7:0] _4074;
    wire [7:0] _4076;
    wire [7:0] _4072;
    wire [7:0] _4071;
    wire [7:0] _4070;
    wire [7:0] _4069;
    reg [7:0] _4073;
    wire [7:0] _4077;
    wire [7:0] _4078;
    wire [7:0] _4067;
    wire [7:0] _4068;
    wire [7:0] _4079;
    wire [7:0] _4119;
    wire [7:0] _4120;
    wire [7:0] _4122;
    wire [7:0] _4124;
    wire [7:0] _123;
    reg [7:0] f_poe;
    wire [7:0] _4127;
    wire [7:0] _126;
    wire [7:0] _6806;
    wire _2601;
    wire _2600;
    wire _2598;
    wire _2599;
    wire _2597;
    wire _2596;
    wire _2595;
    wire [2:0] _2594;
    reg _2602;
    wire _2592;
    wire _2591;
    wire _2589;
    wire _2590;
    wire _2588;
    wire _2587;
    wire _2586;
    wire [2:0] _2585;
    reg _2593;
    wire _2583;
    wire _2582;
    wire _2580;
    wire _2581;
    wire _2579;
    wire _2578;
    wire _2577;
    wire [2:0] _2576;
    reg _2584;
    wire _2574;
    wire _2573;
    wire _2571;
    wire _2572;
    wire _2570;
    wire _2569;
    wire _2568;
    wire [2:0] _2567;
    reg _2575;
    wire _2565;
    wire _2564;
    wire _2562;
    wire _2563;
    wire _2561;
    wire _2560;
    wire _2559;
    wire [2:0] _2558;
    reg _2566;
    wire _2556;
    wire _2555;
    wire _2553;
    wire _2554;
    wire _2552;
    wire _2551;
    wire _2550;
    wire [2:0] _2549;
    reg _2557;
    wire _2547;
    wire _2546;
    wire _2544;
    wire _2545;
    wire _2543;
    wire _2542;
    wire _2541;
    wire [2:0] _2540;
    reg _2548;
    wire _2538;
    wire _2537;
    wire _2535;
    wire _2536;
    wire _2534;
    wire _2533;
    wire [3:0] _6797;
    wire [7:0] _6799;
    wire [5:0] _6793;
    wire [7:0] _6795;
    wire [6:0] _6789;
    wire [7:0] _6791;
    wire _6788;
    wire [7:0] _6792;
    wire _6787;
    wire [7:0] _6796;
    wire _6786;
    wire [7:0] _6800;
    wire [7:0] _6801;
    wire [3:0] _4114;
    wire [7:0] _4116;
    wire [5:0] _4110;
    wire [7:0] _4112;
    wire [6:0] _4106;
    wire [7:0] _4108;
    wire [7:0] _4103;
    wire [7:0] _4102;
    reg [7:0] _4105;
    wire _4095;
    wire [7:0] _4109;
    wire _4094;
    wire [7:0] _4113;
    wire _4093;
    wire [7:0] _4117;
    wire _4080;
    wire f_a_tx_en;
    wire [7:0] _4118;
    wire [7:0] _6784;
    wire [7:0] _6779;
    wire [7:0] _6778;
    wire [7:0] _6780;
    wire [7:0] _6776;
    wire [7:0] _6775;
    wire [7:0] _6774;
    wire [7:0] _6773;
    reg [7:0] _6777;
    wire [7:0] _6781;
    wire [7:0] _6782;
    wire [7:0] _4064;
    wire [7:0] _4063;
    wire [7:0] _4065;
    wire [7:0] _4061;
    wire [7:0] _4060;
    wire [7:0] _4059;
    wire [7:0] _4058;
    reg [7:0] _4062;
    wire [7:0] f_a_mask;
    wire [7:0] _6771;
    wire [7:0] _6772;
    wire [7:0] _6783;
    wire [7:0] _6785;
    wire [7:0] _6802;
    wire _4055;
    wire f_drive;
    wire _4057;
    wire [7:0] _6803;
    wire [6:0] _2658;
    wire _2659;
    wire [6:0] _2656;
    wire _2657;
    wire _2660;
    wire [31:0] _128;
    wire [31:0] _6764;
    wire [31:0] _4242;
    wire [30:0] _4240;
    wire [31:0] _4241;
    wire [31:0] _4243;
    wire [30:0] _4237;
    wire [31:0] _4238;
    wire [30:0] _4230;
    wire [31:0] _4231;
    wire [31:0] _4233;
    wire [30:0] _4227;
    wire [31:0] _4228;
    wire [30:0] _4220;
    wire [31:0] _4221;
    wire [31:0] _4223;
    wire [30:0] _4217;
    wire [31:0] _4218;
    wire [30:0] _4210;
    wire [31:0] _4211;
    wire [31:0] _4213;
    wire [30:0] _4207;
    wire [31:0] _4208;
    wire [30:0] _4200;
    wire [31:0] _4201;
    wire [31:0] _4203;
    wire [30:0] _4197;
    wire [31:0] _4198;
    wire [30:0] _4190;
    wire [31:0] _4191;
    wire [31:0] _4193;
    wire [30:0] _4187;
    wire [31:0] _4188;
    wire [30:0] _4180;
    wire [31:0] _4181;
    wire [31:0] _4183;
    wire [30:0] _4177;
    wire [31:0] _4178;
    wire [30:0] _4170;
    wire [31:0] _4171;
    wire [31:0] _4173;
    wire [30:0] _4167;
    wire [31:0] _4168;
    wire [7:0] _4161;
    wire [7:0] _4160;
    wire [7:0] _4159;
    wire [7:0] _4158;
    wire [7:0] _4157;
    wire [7:0] _4156;
    wire [7:0] _4155;
    wire [7:0] _4154;
    wire [7:0] _4153;
    wire [7:0] _4152;
    wire [7:0] _4151;
    wire [7:0] _4150;
    wire [7:0] _4149;
    wire [7:0] _4148;
    wire [7:0] _4147;
    wire [7:0] _4146;
    wire [3:0] _4143;
    wire [3:0] _4145;
    reg [7:0] _4162;
    wire [23:0] _4142;
    wire [31:0] _4163;
    wire _4140;
    wire _4141;
    wire [31:0] _4245;
    wire [31:0] _4135;
    wire [31:0] _4246;
    wire [31:0] _129;
    reg [31:0] _4133;
    wire [31:0] _4164;
    wire _4165;
    wire [31:0] _4174;
    wire _4175;
    wire [31:0] _4184;
    wire _4185;
    wire [31:0] _4194;
    wire _4195;
    wire [31:0] _4204;
    wire _4205;
    wire [31:0] _4214;
    wire _4215;
    wire [31:0] _4224;
    wire _4225;
    wire [31:0] _4234;
    wire _4235;
    wire [31:0] _4244;
    wire [31:0] _6765;
    wire f_sw_match;
    wire _6767;
    wire _6769;
    wire _6758;
    wire _6759;
    wire _6761;
    wire _6763;
    wire f_sw_last;
    wire _6754;
    wire _131;
    wire _6748;
    wire _6749;
    wire _6750;
    wire _6751;
    wire _6756;
    wire _4129;
    wire [1:0] _6740;
    wire [1:0] _6736;
    wire _6727;
    wire [1:0] _6729;
    wire _6726;
    wire [1:0] _6731;
    wire _6725;
    wire [1:0] _6733;
    wire [1:0] _6734;
    wire [7:0] _2421;
    wire _2423;
    wire _2414;
    wire [15:0] _2409;
    wire _2410;
    wire _2411;
    wire _2408;
    wire _2412;
    wire _2415;
    wire [3:0] _2405;
    wire _2407;
    wire _2416;
    wire _2403;
    wire _2399;
    wire _2400;
    wire _2397;
    wire _2401;
    wire _2404;
    wire _2395;
    wire [15:0] _2390;
    wire _2391;
    wire _2385;
    wire _2392;
    wire _2383;
    wire _2393;
    wire _2396;
    wire [1:0] _2382;
    reg _2417;
    wire _2381;
    wire _2418;
    wire [15:0] _2366;
    wire _2368;
    wire [16:0] _2361;
    wire [15:0] _2356;
    wire [15:0] _2354;
    wire [15:0] _2353;
    wire _2351;
    wire _2352;
    wire [15:0] _2355;
    wire [15:0] _2357;
    wire [16:0] _2358;
    wire [16:0] _2359;
    reg [16:0] _2362;
    wire _2363;
    wire _2364;
    wire [15:0] _2346;
    wire _2348;
    wire [13:0] _2292;
    wire [16:0] _2339;
    wire [15:0] _2289;
    wire [15:0] _2283;
    wire [15:0] _2282;
    wire _2280;
    wire _2281;
    wire [15:0] _2284;
    wire [15:0] _2290;
    wire [16:0] _2291;
    wire [16:0] _2340;
    reg [16:0] _2343;
    wire [16:0] _2278;
    wire _2344;
    wire _2345;
    wire _2349;
    wire _2365;
    wire [1:0] _2274;
    reg [15:0] _2275;
    wire _2277;
    wire _2369;
    wire [7:0] _2268;
    wire _2270;
    wire _2271;
    wire _2267;
    wire _2272;
    wire [7:0] _2261;
    wire [7:0] _2259;
    wire [7:0] _2260;
    wire [7:0] _2262;
    wire _2264;
    wire _2265;
    wire _2273;
    wire _2370;
    wire _2380;
    wire _2419;
    wire _2420;
    wire _2424;
    wire f_fire3;
    wire [7:0] _1888;
    wire _1890;
    wire _1876;
    wire _1872;
    wire _1873;
    wire _1870;
    wire _1874;
    wire _1877;
    wire [3:0] _1867;
    wire _1869;
    wire _1878;
    wire _1862;
    wire _1858;
    wire _1859;
    wire _1856;
    wire _1860;
    wire _1863;
    wire _1854;
    wire [15:0] _1849;
    wire _1850;
    wire _1844;
    wire _1851;
    wire _1842;
    wire _1852;
    wire _1855;
    wire [1:0] _1841;
    reg _1879;
    wire _1840;
    wire _1880;
    wire [15:0] _1757;
    wire _1759;
    wire [15:0] _1747;
    wire [15:0] _1745;
    wire [15:0] _1744;
    wire _1742;
    wire _1743;
    wire [15:0] _1746;
    wire [15:0] _1748;
    wire [16:0] _1749;
    wire [16:0] _1750;
    reg [16:0] _1753;
    wire _1754;
    wire _1755;
    wire [15:0] _1737;
    wire _1739;
    wire [16:0] _1730;
    wire [15:0] _1402;
    wire [15:0] _1397;
    wire [15:0] _1396;
    wire _1394;
    wire _1395;
    wire [15:0] _1398;
    wire [15:0] _1403;
    wire [16:0] _1404;
    wire [16:0] _1731;
    reg [16:0] _1734;
    wire [16:0] _1389;
    wire _1735;
    wire _1736;
    wire _1740;
    wire _1756;
    wire [1:0] _1376;
    reg [15:0] _1386;
    wire _1388;
    wire _1760;
    wire [7:0] _1370;
    wire _1372;
    wire _1373;
    wire _1356;
    wire _1374;
    wire [7:0] _1349;
    wire [7:0] _1347;
    wire [7:0] _1348;
    wire [7:0] _1350;
    wire _1352;
    wire [127:0] _1330;
    wire _6715;
    wire [127:0] _6716;
    wire [2:0] _6707;
    wire [2:0] _6709;
    wire [2:0] _6703;
    wire _6698;
    wire [2:0] _6700;
    wire [7:0] _2685;
    wire _2687;
    wire _2688;
    wire _2683;
    wire _2684;
    wire f_unexp_now;
    wire _4250;
    wire _4251;
    wire _4253;
    wire _4254;
    wire _4249;
    wire _4247;
    wire _4255;
    wire _132;
    reg _2680;
    wire _2681;
    wire [15:0] _6692;
    wire _6688;
    wire [14:0] _6687;
    wire [15:0] _6689;
    wire [15:0] _6684;
    wire [15:0] _6685;
    wire _6681;
    wire _6682;
    wire _6683;
    wire [15:0] _6686;
    wire _6678;
    wire _6679;
    wire [15:0] _6690;
    wire _6676;
    wire _1319;
    wire _1323;
    wire _1317;
    wire _1324;
    wire _1312;
    wire _4445;
    wire _4446;
    wire _4422;
    wire _4447;
    wire [5:0] _1310;
    wire [5:0] _134;
    wire [7:0] _2253;
    wire _2255;
    wire _2246;
    wire _2242;
    wire _2243;
    wire _2240;
    wire _2244;
    wire _2247;
    wire [3:0] _2237;
    wire _2239;
    wire _2248;
    wire _2235;
    wire _2231;
    wire _2232;
    wire _2229;
    wire _2233;
    wire _2236;
    wire _2227;
    wire [15:0] _2222;
    wire _2223;
    wire _2217;
    wire _2224;
    wire _2215;
    wire _2225;
    wire _2228;
    wire [1:0] _2214;
    reg _2249;
    wire _2213;
    wire _2250;
    wire [15:0] _2198;
    wire _2200;
    wire [15:0] _2188;
    wire [15:0] _2186;
    wire [15:0] _2185;
    wire _2183;
    wire _2184;
    wire [15:0] _2187;
    wire [15:0] _2189;
    wire [16:0] _2190;
    wire [16:0] _2191;
    reg [16:0] _2194;
    wire _2195;
    wire _2196;
    wire [15:0] _2178;
    wire _2180;
    wire [16:0] _2171;
    wire [15:0] _2121;
    wire [15:0] _2116;
    wire [15:0] _2115;
    wire _2113;
    wire _2114;
    wire [15:0] _2117;
    wire [15:0] _2122;
    wire [16:0] _2123;
    wire [16:0] _2172;
    reg [16:0] _2175;
    wire [16:0] _2111;
    wire _2176;
    wire _2177;
    wire _2181;
    wire _2197;
    wire [1:0] _2107;
    reg [15:0] _2108;
    wire _2110;
    wire _2201;
    wire [7:0] _2101;
    wire _2103;
    wire _2104;
    wire _2100;
    wire _2105;
    wire [7:0] _2094;
    wire [7:0] _2092;
    wire [7:0] _2093;
    wire [7:0] _2095;
    wire _2097;
    wire _2098;
    wire _2106;
    wire _2202;
    wire _2212;
    wire _2251;
    wire _2252;
    wire _2256;
    wire f_fire2;
    wire [1:0] _2430;
    wire _1922;
    wire [7:0] _1912;
    wire [7:0] _1906;
    wire [7:0] _1900;
    wire [7:0] _1894;
    wire [7:0] _1895;
    wire [7:0] _1901;
    wire [7:0] _1907;
    wire [7:0] f_relevant;
    wire [7:0] _1914;
    wire _1916;
    wire _1917;
    wire f_amb_now;
    wire _1919;
    wire _1923;
    wire [7:0] _1886;
    wire [7:0] _4260;
    wire [7:0] _4261;
    wire _4257;
    wire [7:0] _4259;
    wire _4256;
    wire [7:0] _4262;
    wire [7:0] _4264;
    wire [7:0] _135;
    reg [7:0] _1885;
    wire [7:0] f_multi_eff;
    wire [7:0] _2086;
    wire _2088;
    wire _2079;
    wire _2075;
    wire _2076;
    wire _2073;
    wire _2077;
    wire _2080;
    wire [15:0] _1864;
    wire _4269;
    wire _4268;
    wire _4270;
    wire _4267;
    wire _4271;
    wire _4266;
    wire _4272;
    wire [14:0] _4265;
    wire [15:0] _4273;
    wire [15:0] _136;
    reg [15:0] _1866;
    wire [3:0] _2070;
    wire _2072;
    wire _2081;
    wire _2068;
    wire _2064;
    wire _2065;
    wire _2062;
    wire _2066;
    wire _2069;
    wire _2060;
    wire [15:0] _2055;
    wire _2056;
    wire _2050;
    wire _2057;
    wire _2048;
    wire _2058;
    wire _2061;
    wire [1:0] _2047;
    reg _2082;
    wire [1:0] _138;
    wire [1:0] _4274;
    wire [1:0] _139;
    reg [1:0] _1837;
    wire _1839;
    wire _2046;
    wire _2083;
    wire [15:0] _2031;
    wire _2033;
    wire [15:0] _2021;
    wire [15:0] _2019;
    wire [15:0] _2018;
    wire _2016;
    wire _2017;
    wire [15:0] _2020;
    wire [15:0] _2022;
    wire [16:0] _2023;
    wire [16:0] _2024;
    reg [16:0] _2027;
    wire _2028;
    wire _2029;
    wire [15:0] _2011;
    wire _2013;
    wire [16:0] _2004;
    wire [15:0] _1954;
    wire [15:0] _1949;
    wire [15:0] _1948;
    wire _1946;
    wire _1947;
    wire [15:0] _1950;
    wire [15:0] _1955;
    wire [16:0] _1956;
    wire [16:0] _2005;
    reg [16:0] _2008;
    wire [16:0] _1944;
    wire _2009;
    wire _2010;
    wire _2014;
    wire _2030;
    wire [15:0] _4306;
    wire _4299;
    wire [15:0] _4300;
    wire [15:0] _4296;
    wire _4292;
    wire _4293;
    wire _4294;
    wire [15:0] _4297;
    wire _4289;
    wire _4290;
    wire [15:0] _4301;
    wire _4284;
    wire _4285;
    wire [15:0] _4307;
    wire [15:0] _4309;
    wire [15:0] _140;
    reg [15:0] _1385;
    wire _2330;
    wire [2:0] _2332;
    wire _2327;
    wire [2:0] _2329;
    wire _2333;
    wire [2:0] _2334;
    wire _2322;
    wire [2:0] _2324;
    wire _2319;
    wire [2:0] _2321;
    wire _2325;
    wire [2:0] _2326;
    wire _2335;
    wire [2:0] _2336;
    wire _2312;
    wire [2:0] _2314;
    wire _2309;
    wire [2:0] _2311;
    wire _2315;
    wire [2:0] _2316;
    wire _2304;
    wire [2:0] _2306;
    wire [1:0] _4310;
    wire _4312;
    wire _4313;
    wire [127:0] _4314;
    wire [127:0] _141;
    reg [127:0] f_shadow3;
    wire [127:0] _2288;
    wire [7:0] _2299;
    wire [7:0] _2297;
    wire [7:0] _2296;
    wire _2294;
    wire _2295;
    wire [7:0] _2298;
    wire [7:0] _2300;
    wire _2301;
    wire [2:0] _2303;
    wire _2307;
    wire [2:0] _2308;
    wire _2317;
    wire [2:0] _2318;
    wire _2337;
    wire [2:0] _2338;
    reg [2:0] f_adjage3;
    wire _2162;
    wire [2:0] _2164;
    wire _2159;
    wire [2:0] _2161;
    wire _2165;
    wire [2:0] _2166;
    wire _2154;
    wire [2:0] _2156;
    wire _2151;
    wire [2:0] _2153;
    wire _2157;
    wire [2:0] _2158;
    wire _2167;
    wire [2:0] _2168;
    wire _2144;
    wire [2:0] _2146;
    wire _2141;
    wire [2:0] _2143;
    wire _2147;
    wire [2:0] _2148;
    wire _2136;
    wire [2:0] _2138;
    wire [7:0] _2131;
    wire [7:0] _2129;
    wire [1:0] _4315;
    wire _4317;
    wire _4318;
    wire [127:0] _4319;
    wire [127:0] _142;
    reg [127:0] f_shadow2;
    wire _4322;
    wire [127:0] _4323;
    wire [127:0] _4324;
    wire _4320;
    wire [127:0] _4325;
    wire [127:0] _143;
    reg [127:0] _1334;
    wire [7:0] _2128;
    wire _2126;
    wire _2127;
    wire [7:0] _2130;
    wire [7:0] _2132;
    wire _2133;
    wire [2:0] _2135;
    wire _2139;
    wire [2:0] _2140;
    wire _2149;
    wire [2:0] _2150;
    wire _2169;
    wire [2:0] _2170;
    reg [2:0] f_adjage2;
    wire _1995;
    wire [2:0] _1997;
    wire _1992;
    wire [2:0] _1994;
    wire _1998;
    wire [2:0] _1999;
    wire _1987;
    wire [2:0] _1989;
    wire _1984;
    wire [2:0] _1986;
    wire _1990;
    wire [2:0] _1991;
    wire _2000;
    wire [2:0] _2001;
    wire _1977;
    wire [2:0] _1979;
    wire _1974;
    wire [2:0] _1976;
    wire _1980;
    wire [2:0] _1981;
    wire _1969;
    wire [2:0] _1971;
    wire [7:0] _1964;
    wire [7:0] _1962;
    wire [1:0] _4326;
    wire _4328;
    wire _4329;
    wire [127:0] _4330;
    wire [127:0] _144;
    reg [127:0] f_shadow1;
    wire _4333;
    wire [127:0] _4334;
    wire [127:0] _4335;
    wire _4331;
    wire [127:0] _4336;
    wire [127:0] _145;
    reg [127:0] _1337;
    wire [7:0] _1961;
    wire _1959;
    wire _1960;
    wire [7:0] _1963;
    wire [7:0] _1965;
    wire _1966;
    wire [2:0] _1968;
    wire _1972;
    wire [2:0] _1973;
    wire _1982;
    wire [2:0] _1983;
    wire _2002;
    wire [2:0] _2003;
    reg [2:0] f_adjage1;
    wire _1719;
    wire [2:0] _1720;
    wire [2:0] _1716;
    wire [2:0] _1713;
    wire _4338;
    wire [2:0] _4340;
    wire _4337;
    wire [2:0] _4341;
    wire [2:0] _146;
    reg [2:0] f_tage0;
    wire _1708;
    wire _1709;
    wire _1703;
    wire _1710;
    wire _1711;
    wire [2:0] _1714;
    wire _1700;
    wire _1701;
    wire _1699;
    wire _1702;
    wire [2:0] _1717;
    wire _1696;
    wire _1695;
    wire _1697;
    wire _1698;
    wire [2:0] _1721;
    wire _1692;
    wire _1693;
    wire [2:0] _1722;
    wire _1690;
    wire [2:0] _1723;
    wire _1685;
    wire [2:0] _1686;
    wire [2:0] _1682;
    wire [2:0] _1679;
    wire _4343;
    wire [2:0] _4345;
    wire _4342;
    wire [2:0] _4346;
    wire [2:0] _147;
    reg [2:0] f_tage1;
    wire _1674;
    wire _1675;
    wire _1669;
    wire _1676;
    wire _1677;
    wire [2:0] _1680;
    wire _1666;
    wire _1667;
    wire _1665;
    wire _1668;
    wire [2:0] _1683;
    wire _1662;
    wire _1661;
    wire _1663;
    wire _1664;
    wire [2:0] _1687;
    wire _1658;
    wire _1659;
    wire [2:0] _1688;
    wire _1656;
    wire [2:0] _1689;
    wire _1724;
    wire [2:0] _1725;
    wire _1649;
    wire [2:0] _1650;
    wire [2:0] _1646;
    wire [2:0] _1643;
    wire _4348;
    wire [2:0] _4350;
    wire _4347;
    wire [2:0] _4351;
    wire [2:0] _148;
    reg [2:0] f_tage2;
    wire _1638;
    wire _1639;
    wire _1633;
    wire _1640;
    wire _1641;
    wire [2:0] _1644;
    wire _1630;
    wire _1631;
    wire _1629;
    wire _1632;
    wire [2:0] _1647;
    wire _1626;
    wire _1625;
    wire _1627;
    wire _1628;
    wire [2:0] _1651;
    wire _1622;
    wire _1623;
    wire [2:0] _1652;
    wire _1620;
    wire [2:0] _1653;
    wire _1615;
    wire [2:0] _1616;
    wire [2:0] _1612;
    wire [2:0] _1609;
    wire _4353;
    wire [2:0] _4355;
    wire _4352;
    wire [2:0] _4356;
    wire [2:0] _149;
    reg [2:0] f_tage3;
    wire _1604;
    wire _1605;
    wire _1599;
    wire _1606;
    wire _1607;
    wire [2:0] _1610;
    wire _1596;
    wire _1597;
    wire _1595;
    wire _1598;
    wire [2:0] _1613;
    wire _1592;
    wire _1591;
    wire _1593;
    wire _1594;
    wire [2:0] _1617;
    wire _1588;
    wire _1589;
    wire [2:0] _1618;
    wire _1586;
    wire [2:0] _1619;
    wire _1654;
    wire [2:0] _1655;
    wire _1726;
    wire [2:0] _1727;
    wire _1577;
    wire [2:0] _1578;
    wire [2:0] _1574;
    wire [2:0] _1571;
    wire _4358;
    wire [2:0] _4360;
    wire _4357;
    wire [2:0] _4361;
    wire [2:0] _150;
    reg [2:0] f_tage4;
    wire _1566;
    wire _1567;
    wire _1561;
    wire _1568;
    wire _1569;
    wire [2:0] _1572;
    wire _1558;
    wire _1559;
    wire _1557;
    wire _1560;
    wire [2:0] _1575;
    wire _1554;
    wire _1553;
    wire _1555;
    wire _1556;
    wire [2:0] _1579;
    wire _1550;
    wire _1551;
    wire [2:0] _1580;
    wire _1548;
    wire [2:0] _1581;
    wire _1543;
    wire [2:0] _1544;
    wire [2:0] _1540;
    wire [2:0] _1537;
    wire _4363;
    wire [2:0] _4365;
    wire _4362;
    wire [2:0] _4366;
    wire [2:0] _151;
    reg [2:0] f_tage5;
    wire _1532;
    wire _1533;
    wire _1527;
    wire _1534;
    wire _1535;
    wire [2:0] _1538;
    wire _1524;
    wire _1525;
    wire _1523;
    wire _1526;
    wire [2:0] _1541;
    wire _1520;
    wire _1519;
    wire _1521;
    wire _1522;
    wire [2:0] _1545;
    wire _1516;
    wire _1517;
    wire [2:0] _1546;
    wire _1514;
    wire [2:0] _1547;
    wire _1582;
    wire [2:0] _1583;
    wire _1507;
    wire [2:0] _1508;
    wire [2:0] _1504;
    wire [2:0] _1501;
    wire _4368;
    wire [2:0] _4370;
    wire _4367;
    wire [2:0] _4371;
    wire [2:0] _152;
    reg [2:0] f_tage6;
    wire _1496;
    wire _1497;
    wire _1491;
    wire _1498;
    wire _1499;
    wire [2:0] _1502;
    wire _1488;
    wire _1489;
    wire _1487;
    wire _1490;
    wire [2:0] _1505;
    wire _1484;
    wire _1483;
    wire _1485;
    wire _1486;
    wire [2:0] _1509;
    wire _1480;
    wire _1481;
    wire [2:0] _1510;
    wire _1478;
    wire [2:0] _1511;
    wire _1473;
    wire [2:0] _1474;
    wire [2:0] _1470;
    wire [2:0] _1467;
    wire _4373;
    wire [2:0] _4375;
    wire _4372;
    wire [2:0] _4376;
    wire [2:0] _153;
    reg [2:0] f_tage7;
    wire _1450;
    wire _1451;
    wire _1445;
    wire _1452;
    wire _1465;
    wire [2:0] _1468;
    wire _1442;
    wire _1443;
    wire _1441;
    wire _1444;
    wire [2:0] _1471;
    wire _1438;
    wire _1437;
    wire _1439;
    wire _1440;
    wire [2:0] _1475;
    wire _1416;
    wire _1417;
    wire [2:0] _1476;
    wire [7:0] _1412;
    wire [7:0] _1410;
    wire [63:0] _4383;
    wire [63:0] _4382;
    wire [63:0] _4384;
    wire [63:0] _4381;
    wire [127:0] _4385;
    wire _4379;
    wire [127:0] _4380;
    wire [127:0] _4386;
    wire _4377;
    wire [127:0] _4387;
    wire [127:0] _154;
    reg [127:0] _1340;
    wire [7:0] _1409;
    wire _1407;
    wire _1408;
    wire [7:0] _1411;
    wire [7:0] _1413;
    wire _1414;
    wire [2:0] _1477;
    wire _1512;
    wire [2:0] _1513;
    wire _1584;
    wire [2:0] _1585;
    wire _1728;
    wire [2:0] _1729;
    reg [2:0] f_adjage0;
    reg [2:0] _4303;
    wire [2:0] _4305;
    wire [15:0] _6630;
    wire _6626;
    wire [15:0] _6627;
    wire [15:0] _6623;
    wire _6619;
    wire _6620;
    wire [8:0] _1462;
    wire _1463;
    wire [5:0] _1460;
    wire [5:0] _1459;
    wire _1461;
    wire [8:0] _1454;
    wire [8:0] _4388;
    wire [8:0] _4389;
    wire [8:0] _4391;
    wire [8:0] _155;
    reg [8:0] _1455;
    wire [2:0] _1456;
    wire _1458;
    reg f_tick;
    wire _6621;
    wire [15:0] _6624;
    wire [2:0] _4393;
    wire [2:0] _4394;
    wire [2:0] _4396;
    wire [2:0] _156;
    reg [2:0] f_ent_rst;
    wire _6616;
    wire [1:0] _1431;
    wire _1433;
    wire _1434;
    wire _1429;
    wire _1435;
    wire [1:0] _1424;
    wire _1426;
    wire _1427;
    wire _1421;
    wire _158;
    wire _1419;
    wire _1422;
    wire _1428;
    wire f_pre_fix;
    wire _6617;
    wire [15:0] _6628;
    wire [2:0] _4450;
    wire [2:0] _4451;
    wire [2:0] _4453;
    wire [2:0] _4454;
    wire [2:0] _159;
    reg [2:0] f_pf_got;
    wire [1:0] _6609;
    wire _6611;
    wire _6598;
    wire _5686;
    wire _5687;
    wire _5681;
    wire _5675;
    wire _5676;
    wire _5652;
    wire _5653;
    wire _6594;
    wire _6592;
    wire _4572;
    wire _4567;
    wire _6574;
    wire _6575;
    wire _6576;
    wire [1:0] _6579;
    wire _6567;
    wire _6568;
    wire _6569;
    wire _6570;
    wire [1:0] _6572;
    wire [2:0] _6553;
    wire [2:0] _6550;
    wire _6546;
    wire _6544;
    wire _6545;
    wire _6547;
    wire [2:0] _6551;
    wire _6542;
    wire [2:0] _6554;
    wire _6555;
    wire [2:0] _6536;
    wire _6532;
    wire _6530;
    wire _6531;
    wire _6533;
    wire [2:0] _6537;
    wire _6528;
    wire [2:0] _6539;
    wire _6540;
    wire _6556;
    wire _6557;
    wire _6558;
    wire [5:0] _6523;
    wire _6524;
    wire _6522;
    wire _6525;
    wire [15:0] _6517;
    wire _6518;
    wire _6515;
    wire _6519;
    wire _6513;
    wire _6514;
    wire _6520;
    wire _6526;
    wire _6559;
    wire [1:0] _6561;
    wire [1:0] _6563;
    wire [1:0] _6509;
    wire _6503;
    wire [1:0] _6505;
    wire [1:0] _6507;
    wire [1:0] _6510;
    wire [1:0] _6512;
    wire _689;
    wire _686;
    wire [13:0] _677;
    wire [15:0] _678;
    wire [14:0] _674;
    wire [15:0] _675;
    wire [15:0] _679;
    wire [14:0] _671;
    wire [15:0] _672;
    wire _669;
    wire [15:0] _680;
    reg [15:0] _683;
    wire _684;
    wire _668;
    wire _685;
    wire _660;
    wire [17:0] _637;
    wire [18:0] _633;
    wire [18:0] _631;
    reg [18:0] _634;
    wire _635;
    wire _636;
    wire [18:0] _638;
    wire [17:0] _629;
    wire _627;
    wire _628;
    wire [18:0] _630;
    wire _639;
    wire [17:0] _624;
    wire _619;
    wire _618;
    wire _620;
    wire [16:0] _614;
    wire _607;
    wire [1:0] _608;
    wire [3:0] _609;
    wire [7:0] _610;
    wire [15:0] _611;
    wire [16:0] _612;
    wire [16:0] _605;
    wire [16:0] _613;
    wire _597;
    wire _6499;
    wire _6496;
    wire _6497;
    wire _6498;
    wire _663;
    wire _664;
    wire [15:0] _604;
    wire [15:0] _6482;
    wire [15:0] _6483;
    wire [15:0] _6484;
    wire [15:0] _6486;
    wire [15:0] _6488;
    wire _4486;
    wire [16:0] _4478;
    reg [16:0] _4481;
    wire [16:0] _4473;
    wire [16:0] _4472;
    wire [16:0] _4474;
    reg [16:0] _4477;
    wire [7:0] _161;
    wire [8:0] _4490;
    wire [7:0] _4492;
    wire [7:0] _4493;
    wire [7:0] _4494;
    wire [7:0] _4496;
    wire [7:0] _162;
    reg [7:0] _4463;
    wire [8:0] _4489;
    wire [8:0] _4491;
    wire _4497;
    wire _4498;
    wire _4499;
    wire _4501;
    wire _163;
    reg g_extra;
    wire [16:0] _4482;
    wire [16:0] _4468;
    wire _4483;
    wire _4466;
    wire _4465;
    wire _4467;
    wire _4484;
    wire _4487;
    wire _4464;
    wire _4488;
    wire [15:0] _6490;
    wire _4459;
    wire _6479;
    wire _6472;
    wire _2928;
    wire _2898;
    wire [2:0] _165;
    wire [2:0] _6461;
    wire [2:0] _6462;
    wire [2:0] _6457;
    wire _6453;
    wire _6451;
    wire _6452;
    wire _6454;
    wire [2:0] _6458;
    wire _6449;
    wire [2:0] _6463;
    wire [2:0] _6464;
    wire [2:0] _6443;
    wire [2:0] _6444;
    wire [2:0] _6439;
    wire _6435;
    wire _6433;
    wire _6434;
    wire _6436;
    wire [2:0] _6440;
    wire _6431;
    wire [2:0] _6445;
    wire [7:0] _4520;
    wire [7:0] _4521;
    wire [7:0] _166;
    reg [7:0] g_lim;
    wire [15:0] _1061;
    wire [15:0] _168;
    wire [3:0] _4512;
    wire [3:0] _170;
    wire _4513;
    wire [3:0] _4514;
    wire [7:0] _4516;
    wire [7:0] _4507;
    wire [7:0] _4517;
    wire [15:0] _4518;
    wire _4519;
    wire _4542;
    wire [5:0] _4528;
    wire _4529;
    wire [9:0] _4524;
    wire _4526;
    wire _4522;
    wire _172;
    wire _4523;
    wire _4527;
    wire _4530;
    wire _4532;
    wire _4533;
    wire _4534;
    wire _4535;
    wire _4536;
    wire _4538;
    wire _4540;
    wire _173;
    reg g_len_cap;
    wire _4543;
    wire _4545;
    wire _174;
    reg g_len_known;
    wire [15:0] _1062;
    wire [15:0] _6423;
    wire [15:0] _6424;
    wire [15:0] _6425;
    wire _6398;
    wire _5374;
    wire _5373;
    wire _5372;
    wire _5371;
    wire _5370;
    wire _5369;
    wire _5368;
    wire _5364;
    wire _5363;
    wire _5362;
    wire _5361;
    wire _5360;
    wire _5359;
    wire _5358;
    wire _4579;
    wire _4581;
    wire _4583;
    wire _175;
    reg _4571;
    wire [7:0] _4587;
    wire [7:0] _176;
    reg [7:0] _4586;
    wire [7:0] _177;
    wire _5351;
    wire _5352;
    wire [7:0] _5353;
    wire _178;
    wire _2903;
    wire [5:0] _6299;
    wire [5:0] _6297;
    wire [5:0] _6300;
    wire _1134;
    wire _4612;
    wire _4609;
    wire _180;
    wire _4610;
    wire _6293;
    wire _1244;
    wire _1245;
    wire _1238;
    wire [2:0] _1232;
    wire _1227;
    wire g_tx_bit;
    wire _1228;
    wire _1229;
    wire _1230;
    wire [2:0] _1233;
    wire _1235;
    wire _1236;
    wire _1201;
    wire _1237;
    wire _1239;
    reg _1242;
    wire _1194;
    wire [5:0] _1185;
    wire _1186;
    wire _1187;
    wire [9:0] _1181;
    wire _1183;
    wire _1184;
    wire _1188;
    wire _6281;
    wire _6282;
    wire _6283;
    wire [1:0] _6286;
    wire _6274;
    wire _6275;
    wire _6276;
    wire _6277;
    wire [1:0] _6279;
    wire [2:0] _6260;
    wire [2:0] _6257;
    wire _6253;
    wire _6251;
    wire _6252;
    wire _6254;
    wire [2:0] _6258;
    wire _6249;
    wire [2:0] _6261;
    wire _6262;
    wire [2:0] _6243;
    wire _6239;
    wire _6237;
    wire _6238;
    wire _6240;
    wire [2:0] _6244;
    wire _6235;
    wire [2:0] _6246;
    wire _6247;
    wire _6263;
    wire _6264;
    wire _6265;
    wire _6231;
    wire _6229;
    wire _6232;
    wire [15:0] _6224;
    wire _6225;
    wire _6222;
    wire _6226;
    wire _6220;
    wire _6221;
    wire _6227;
    wire _6233;
    wire _6266;
    wire [1:0] _6268;
    wire [1:0] _6270;
    wire [1:0] _6216;
    wire _6210;
    wire [1:0] _6212;
    wire [1:0] _6214;
    wire [1:0] _6217;
    wire _4834;
    wire _4835;
    wire _181;
    reg _4590;
    wire _4847;
    wire _4845;
    wire _4846;
    reg _4848;
    wire _4849;
    wire _4850;
    wire _4842;
    wire _4839;
    wire _4836;
    wire _4837;
    wire _4840;
    wire _4841;
    wire _4843;
    wire _4851;
    wire _4853;
    wire _4855;
    wire _4857;
    wire _4859;
    wire _182;
    reg f_lane1_out;
    wire _976;
    wire _977;
    wire _940;
    wire _937;
    wire [13:0] _928;
    wire [15:0] _929;
    wire [14:0] _925;
    wire [15:0] _926;
    wire [15:0] _930;
    wire [14:0] _922;
    wire [15:0] _923;
    wire _920;
    wire [15:0] _931;
    reg [15:0] _934;
    wire _935;
    wire _919;
    wire _936;
    wire _911;
    wire [17:0] _888;
    wire [18:0] _882;
    reg [18:0] _885;
    wire _886;
    wire _887;
    wire [18:0] _889;
    wire [17:0] _880;
    wire _878;
    wire _879;
    wire [18:0] _881;
    wire _890;
    wire [17:0] _875;
    wire _870;
    wire _869;
    wire _871;
    wire [16:0] _865;
    wire _858;
    wire [1:0] _859;
    wire [3:0] _860;
    wire [7:0] _861;
    wire [15:0] _862;
    wire [16:0] _863;
    wire [16:0] _856;
    wire [16:0] _864;
    wire _849;
    wire _6206;
    wire _6203;
    wire _6204;
    wire _6205;
    wire _914;
    wire _915;
    wire [15:0] _855;
    wire [15:0] _6189;
    wire [15:0] _6190;
    wire [15:0] _6191;
    wire [15:0] _6193;
    wire [15:0] _6195;
    wire _4891;
    wire [16:0] _4883;
    reg [16:0] _4886;
    wire [16:0] _4877;
    wire [16:0] _4879;
    reg [16:0] _4882;
    wire [7:0] _184;
    wire [8:0] _4895;
    wire [7:0] _4897;
    wire [7:0] _4898;
    wire [7:0] _4899;
    wire [7:0] _4901;
    wire [7:0] _185;
    reg [7:0] _4868;
    wire [8:0] _4894;
    wire [8:0] _4896;
    wire _4902;
    wire _4903;
    wire _4904;
    wire _4906;
    wire _186;
    reg g_extra_0;
    wire [16:0] _4887;
    wire [16:0] _4873;
    wire _4888;
    wire _4871;
    wire _4870;
    wire _4872;
    wire _4889;
    wire _4892;
    wire _4869;
    wire _4893;
    wire [15:0] _6197;
    wire _4864;
    wire _6186;
    wire _6179;
    wire _2935;
    wire _2909;
    wire [2:0] _188;
    wire [2:0] _6168;
    wire [2:0] _6169;
    wire [2:0] _6164;
    wire _6160;
    wire _6158;
    wire _6159;
    wire _6161;
    wire [2:0] _6165;
    wire _6156;
    wire [2:0] _6170;
    wire [2:0] _6171;
    wire [2:0] _6150;
    wire [2:0] _6151;
    wire [2:0] _6146;
    wire _6142;
    wire _6140;
    wire _6141;
    wire _6143;
    wire [2:0] _6147;
    wire _6138;
    wire [2:0] _6152;
    wire [7:0] _4925;
    wire [7:0] _4926;
    wire [7:0] _189;
    reg [7:0] g_lim_0;
    wire [15:0] _1177;
    wire [15:0] _191;
    wire [3:0] _4917;
    wire [3:0] _193;
    wire _4918;
    wire [3:0] _4919;
    wire [7:0] _4921;
    wire [5:0] _195;
    wire [7:0] _4912;
    wire [7:0] _4922;
    wire [15:0] _4923;
    wire _4924;
    wire _4947;
    wire [5:0] _4933;
    wire _4934;
    wire [9:0] _4929;
    wire _4931;
    wire _4927;
    wire _197;
    wire _4928;
    wire _4932;
    wire _4935;
    wire _4937;
    wire _4938;
    wire _4939;
    wire _4940;
    wire _4941;
    wire _4943;
    wire _4945;
    wire _198;
    reg g_len_cap_0;
    wire _4948;
    wire _4950;
    wire _199;
    reg g_len_known_0;
    wire [15:0] _1178;
    wire [15:0] _6130;
    wire [15:0] _6131;
    wire [15:0] _6132;
    wire _6105;
    wire _4830;
    wire _4829;
    wire _4828;
    wire _4827;
    wire _4826;
    wire _4825;
    wire _4824;
    wire _4820;
    wire _4819;
    wire _4818;
    wire _4817;
    wire _4816;
    wire _4815;
    wire _4814;
    wire [7:0] _516;
    wire [7:0] _515;
    wire [7:0] _514;
    wire [7:0] _513;
    wire [7:0] _512;
    wire [7:0] _511;
    wire [7:0] _510;
    wire [7:0] _509;
    wire [7:0] _508;
    wire [7:0] _507;
    wire [7:0] _506;
    wire [7:0] _505;
    wire [7:0] _504;
    wire [7:0] _503;
    wire [7:0] _502;
    wire _5814;
    wire _5822;
    wire _5813;
    wire _5823;
    wire _5824;
    wire _5808;
    wire [127:0] _201;
    wire [7:0] _5804;
    wire [3:0] _5801;
    wire _5803;
    wire [7:0] _5805;
    wire [7:0] _5799;
    wire [3:0] _5796;
    wire _5798;
    wire [7:0] _5800;
    wire [7:0] _5794;
    wire [3:0] _5792;
    wire [3:0] _5791;
    wire _5793;
    wire [7:0] _5795;
    wire [7:0] _5789;
    wire [3:0] _5787;
    wire [3:0] _5786;
    wire _5788;
    wire [7:0] _5790;
    wire [7:0] _5784;
    wire [3:0] _5782;
    wire [3:0] _5781;
    wire _5783;
    wire [7:0] _5785;
    wire [7:0] _5779;
    wire [3:0] _5777;
    wire [3:0] _5776;
    wire _5778;
    wire [7:0] _5780;
    wire [7:0] _5774;
    wire [3:0] _5772;
    wire [3:0] _5771;
    wire _5773;
    wire [7:0] _5775;
    wire [7:0] _5769;
    wire [3:0] _5767;
    wire [3:0] _5766;
    wire _5768;
    wire [7:0] _5770;
    wire [7:0] _5764;
    wire [3:0] _5761;
    wire _5763;
    wire [7:0] _5765;
    wire [7:0] _5759;
    wire [3:0] _5757;
    wire [3:0] _5756;
    wire _5758;
    wire [7:0] _5760;
    wire [7:0] _5754;
    wire [3:0] _5752;
    wire [3:0] _5751;
    wire _5753;
    wire [7:0] _5755;
    wire [7:0] _5749;
    wire [3:0] _5747;
    wire [3:0] _5746;
    wire _5748;
    wire [7:0] _5750;
    wire [7:0] _5744;
    wire [3:0] _5742;
    wire [3:0] _5741;
    wire _5743;
    wire [7:0] _5745;
    wire [7:0] _5739;
    wire [3:0] _5737;
    wire [3:0] _5736;
    wire _5738;
    wire [7:0] _5740;
    wire [7:0] _5734;
    wire [3:0] _5732;
    wire [3:0] _5731;
    wire _5733;
    wire [7:0] _5735;
    wire [7:0] _203;
    wire [7:0] _4958;
    wire [7:0] _204;
    reg [7:0] _4957;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4962;
    wire [7:0] _206;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4969;
    wire [7:0] _208;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5729;
    wire [7:0] _5728;
    wire [3:0] _5726;
    wire [3:0] _5725;
    wire _5727;
    wire [7:0] _5730;
    wire [127:0] _5806;
    wire [127:0] _5807;
    reg [127:0] _5809[0:255];
    wire [1:0] _5719;
    wire [1:0] _5718;
    wire [1:0] _5720;
    wire [2:0] f_beat;
    wire [1:0] _5722;
    wire [7:0] _5723;
    wire [12:0] _4972;
    wire [12:0] _4973;
    wire [12:0] _4971;
    wire [12:0] _4974;
    wire [12:0] _209;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5716;
    wire [7:0] _211;
    wire [1:0] _5712;
    wire [5:0] _4441;
    wire [5:0] _4440;
    wire [5:0] _4442;
    wire _4438;
    wire _4437;
    wire _4439;
    wire [5:0] _4443;
    wire [5:0] _4434;
    wire [5:0] _4433;
    wire [5:0] _4435;
    wire _4431;
    wire _4430;
    wire _4432;
    wire [5:0] _4436;
    wire _2374;
    wire _2373;
    wire _2375;
    wire _2376;
    wire _2377;
    wire [3:0] _2371;
    reg _2378;
    wire _2379;
    wire [5:0] _4416;
    wire _4417;
    wire _4418;
    wire f_valid3;
    wire _4419;
    wire _4428;
    wire _2206;
    wire _2205;
    wire _2207;
    wire _2208;
    wire _2209;
    wire [3:0] _2203;
    reg _2210;
    wire _2211;
    wire [5:0] _4411;
    wire _4412;
    wire _4413;
    wire f_valid2;
    wire _4414;
    wire _4426;
    wire _2039;
    wire _2038;
    wire _2040;
    wire _2041;
    wire _2042;
    wire [3:0] _2036;
    reg _2043;
    wire _2044;
    wire [5:0] _4406;
    wire _4407;
    wire _4408;
    wire _4409;
    wire _4424;
    wire _4978;
    wire _4976;
    wire _4979;
    wire _4981;
    wire _4983;
    wire _212;
    reg _1036;
    wire [7:0] _5273;
    wire _5274;
    wire [7:0] _5239;
    wire [7:0] _5240;
    wire [15:0] _5241;
    wire [15:0] _5235;
    wire [14:0] _5233;
    wire [15:0] _5234;
    wire [15:0] _5236;
    wire [14:0] _5230;
    wire [15:0] _5231;
    wire [14:0] _5223;
    wire [15:0] _5224;
    wire [15:0] _5226;
    wire [14:0] _5220;
    wire [15:0] _5221;
    wire [14:0] _5213;
    wire [15:0] _5214;
    wire [15:0] _5216;
    wire [14:0] _5210;
    wire [15:0] _5211;
    wire [14:0] _5203;
    wire [15:0] _5204;
    wire [15:0] _5206;
    wire [14:0] _5200;
    wire [15:0] _5201;
    wire [14:0] _5193;
    wire [15:0] _5194;
    wire [15:0] _5196;
    wire [14:0] _5190;
    wire [15:0] _5191;
    wire [14:0] _5183;
    wire [15:0] _5184;
    wire [15:0] _5186;
    wire [14:0] _5180;
    wire [15:0] _5181;
    wire [14:0] _5173;
    wire [15:0] _5174;
    wire [15:0] _5176;
    wire [14:0] _5170;
    wire [15:0] _5171;
    wire [14:0] _5163;
    wire [15:0] _5164;
    wire [15:0] _5166;
    wire [14:0] _5160;
    wire [15:0] _5161;
    wire [15:0] _5156;
    wire [15:0] _5157;
    wire _5158;
    wire [15:0] _5167;
    wire _5168;
    wire [15:0] _5177;
    wire _5178;
    wire [15:0] _5187;
    wire _5188;
    wire [15:0] _5197;
    wire _5198;
    wire [15:0] _5207;
    wire _5208;
    wire [15:0] _5217;
    wire _5218;
    wire [15:0] _5227;
    wire _5228;
    wire [15:0] _5237;
    wire [7:0] _5151;
    wire [6:0] _5148;
    wire [7:0] _5150;
    wire [7:0] _5152;
    wire [6:0] _5145;
    wire [7:0] _5147;
    wire [6:0] _5138;
    wire [7:0] _5140;
    wire [7:0] _5142;
    wire [6:0] _5135;
    wire [7:0] _5137;
    wire [6:0] _5128;
    wire [7:0] _5130;
    wire [7:0] _5132;
    wire [6:0] _5125;
    wire [7:0] _5127;
    wire [6:0] _5118;
    wire [7:0] _5120;
    wire [7:0] _5122;
    wire [6:0] _5115;
    wire [7:0] _5117;
    wire [6:0] _5108;
    wire [7:0] _5110;
    wire [7:0] _5112;
    wire [6:0] _5105;
    wire [7:0] _5107;
    wire [6:0] _5098;
    wire [7:0] _5100;
    wire [7:0] _5102;
    wire [6:0] _5095;
    wire [7:0] _5097;
    wire [6:0] _5088;
    wire [7:0] _5090;
    wire [7:0] _5092;
    wire [6:0] _5085;
    wire [7:0] _5087;
    wire [6:0] _5078;
    wire [7:0] _5080;
    wire [7:0] _5082;
    wire [6:0] _5075;
    wire [7:0] _5077;
    reg [7:0] _5071;
    wire _5005;
    wire [7:0] _5072;
    wire [7:0] _5004;
    wire [7:0] _5073;
    wire _5074;
    wire [7:0] _5083;
    wire _5084;
    wire [7:0] _5093;
    wire _5094;
    wire [7:0] _5103;
    wire _5104;
    wire [7:0] _5113;
    wire _5114;
    wire [7:0] _5123;
    wire _5124;
    wire [7:0] _5133;
    wire _5134;
    wire [7:0] _5143;
    wire _5144;
    wire [7:0] _5153;
    wire [15:0] _5154;
    wire _4998;
    wire [15:0] _5001;
    wire _5245;
    wire [15:0] _5247;
    wire [15:0] _5243;
    wire [15:0] _5248;
    wire [15:0] _213;
    reg [15:0] _481;
    wire _5264;
    wire _5260;
    wire _5258;
    wire _5259;
    wire _5261;
    wire _5256;
    wire _5262;
    wire _5266;
    wire _5268;
    wire _214;
    reg _4996;
    wire [15:0] _5002;
    reg [15:0] _5242;
    wire _5272;
    wire _5270;
    wire _5275;
    wire _4989;
    reg _4992;
    wire _4988;
    wire _4993;
    wire _5276;
    wire [1:0] _4984;
    wire _4986;
    wire _4987;
    wire _5278;
    wire _215;
    reg _1830;
    wire [15:0] _5281;
    wire [15:0] _5282;
    wire [15:0] _5283;
    wire [15:0] _5285;
    wire [15:0] _216;
    reg [15:0] g_sr;
    wire [14:0] _5279;
    wire [15:0] _5280;
    wire [15:0] _5287;
    wire [15:0] _5288;
    wire _5290;
    wire _5286;
    wire _5291;
    wire _5293;
    wire _5294;
    wire _5295;
    wire _5296;
    wire _5298;
    wire _5300;
    wire _217;
    reg _1033;
    wire [2:0] _219;
    wire [1:0] _1824;
    wire _1826;
    wire _1827;
    wire _1831;
    wire [15:0] _221;
    wire [15:0] _223;
    wire [15:0] _5333;
    wire [15:0] _5334;
    wire [15:0] _5335;
    wire _5337;
    wire _5308;
    wire _5309;
    wire _5311;
    wire _5312;
    wire _5313;
    wire _5314;
    wire _5316;
    wire _224;
    reg g_crc_bad;
    wire _5310;
    wire _5327;
    wire _5326;
    wire _5328;
    wire _5329;
    wire _5330;
    wire _5331;
    wire _5332;
    wire _5320;
    wire _5318;
    wire _5317;
    wire _5319;
    wire _5321;
    wire _225;
    reg g_resid_chk;
    wire _5338;
    wire _5340;
    wire _5342;
    wire _226;
    reg _1030;
    wire _5407;
    wire _5378;
    wire _5379;
    wire _227;
    reg _5345;
    wire _5391;
    wire _5389;
    wire _5390;
    reg _5392;
    wire _5393;
    wire _5394;
    wire _5386;
    wire _5383;
    wire _5380;
    wire _5381;
    wire _5384;
    wire _5385;
    wire _5387;
    wire _5395;
    wire _5397;
    wire _5399;
    wire _5401;
    wire _5403;
    wire _228;
    reg f_lane0_out;
    wire _725;
    wire _726;
    wire _719;
    wire _720;
    wire _716;
    wire _230;
    wire _713;
    wire _714;
    wire _715;
    wire _717;
    wire _721;
    wire _722;
    wire _727;
    wire _5405;
    wire _5408;
    wire _5410;
    wire _5412;
    wire _231;
    reg _1046;
    wire [15:0] _5415;
    wire [15:0] _5416;
    wire [15:0] _5417;
    wire [15:0] _5419;
    wire [15:0] _232;
    reg [15:0] g_sr_0;
    wire [14:0] _5413;
    wire [15:0] _5414;
    wire [15:0] _5421;
    wire [15:0] _5422;
    wire _5424;
    wire _5420;
    wire _5425;
    wire _5427;
    wire _5428;
    wire _5429;
    wire _5430;
    wire _5432;
    wire _5434;
    wire _233;
    reg _1043;
    wire [15:0] _235;
    wire [15:0] _237;
    wire [15:0] _5467;
    wire [15:0] _5468;
    wire [15:0] _5469;
    wire _5471;
    wire _5442;
    wire _5443;
    wire _5445;
    wire _5446;
    wire _5447;
    wire _5448;
    wire _5450;
    wire _238;
    reg g_crc_bad_0;
    wire _5444;
    wire _5461;
    wire _5460;
    wire _5462;
    wire _5463;
    wire _5464;
    wire _5465;
    wire _5466;
    wire _5454;
    wire _5452;
    wire _5451;
    wire _5453;
    wire _5455;
    wire _239;
    reg g_resid_chk_0;
    wire _5472;
    wire _5474;
    wire _5476;
    wire _240;
    reg _1040;
    wire [6:0] _242;
    wire [6:0] _1822;
    wire _1823;
    wire _1818;
    wire _1816;
    wire _1814;
    wire _1812;
    wire _1810;
    wire _1808;
    wire _1806;
    wire _5491;
    wire _5489;
    wire _5492;
    wire _5493;
    wire [7:0] _5540;
    wire [7:0] _5542;
    wire [7:0] _243;
    reg [7:0] _1804;
    wire _1805;
    wire _1807;
    wire _1809;
    wire _1811;
    wire _1813;
    wire _1815;
    wire _1817;
    wire _1819;
    wire _5483;
    wire _5482;
    wire _5484;
    wire _5479;
    wire _5478;
    wire _5480;
    wire _5485;
    wire _5486;
    wire _5487;
    wire _5544;
    wire _244;
    reg _1801;
    wire _1820;
    wire _1797;
    wire _1795;
    wire _1793;
    wire _1791;
    wire _1789;
    wire _1787;
    wire _1785;
    wire _1784;
    wire _1786;
    wire _1788;
    wire _1790;
    wire _1792;
    wire _1794;
    wire _1796;
    wire _1798;
    wire _246;
    wire f_flag6;
    wire [5:0] _5582;
    wire [5:0] _5580;
    wire [5:0] _5583;
    wire [5:0] _5576;
    wire [5:0] _5577;
    wire _5572;
    wire _5566;
    wire _5567;
    wire _5555;
    wire _5554;
    wire _5556;
    wire _5549;
    wire _5550;
    wire _5557;
    wire _5546;
    wire _5545;
    wire _5547;
    wire _5548;
    wire _5559;
    wire _247;
    reg _5553;
    wire _5568;
    wire _5565;
    wire _5569;
    wire _5562;
    wire _5563;
    wire _5251;
    wire _5249;
    wire _5250;
    wire _5252;
    reg _5255;
    wire _5560;
    wire _5561;
    wire _5564;
    wire _5570;
    wire _248;
    wire _5573;
    wire _5571;
    wire _5574;
    wire [5:0] _5585;
    reg [5:0] _5588;
    wire [5:0] f_rx_rc;
    wire _3834;
    wire _3851;
    wire _251;
    wire _3852;
    wire _3837;
    wire _3835;
    wire _5595;
    wire _5591;
    wire _5589;
    wire _5590;
    wire _5592;
    wire _5596;
    wire f_rx_push;
    wire _3836;
    wire _3838;
    wire _5578;
    wire [5:0] _5584;
    wire [5:0] _5597;
    reg [5:0] _5600;
    wire [5:0] f_rx_used;
    wire _1132;
    wire _1781;
    wire [6:0] _5620;
    wire [7:0] _5621;
    wire [3:0] _5616;
    wire [7:0] _5617;
    wire [5:0] _5613;
    wire [7:0] _5614;
    wire [6:0] _5610;
    wire [7:0] _5611;
    wire [1:0] _4099;
    wire _4097;
    wire [1:0] _4100;
    reg [7:0] _5619;
    wire [7:0] _5622;
    wire _5608;
    wire _5607;
    wire _5606;
    wire _5605;
    wire _5604;
    wire _5603;
    wire _5602;
    wire _5601;
    wire [7:0] _5609;
    wire [7:0] _5068;
    reg [7:0] _5623;
    wire [7:0] _5624;
    wire [7:0] _254;
    reg [7:0] f_tx_sr;
    wire _1777;
    wire [7:0] _256;
    wire [7:0] _5637;
    wire [7:0] _258;
    wire _260;
    wire [7:0] _5638;
    wire [7:0] _5635;
    wire [1:0] _5631;
    wire [1:0] _5630;
    wire [1:0] _5632;
    wire [1:0] _5628;
    wire [1:0] _5627;
    wire [1:0] _5626;
    wire [1:0] _5625;
    reg [1:0] _5629;
    wire [1:0] _5633;
    reg [7:0] _5639;
    wire [7:0] _5640;
    wire [7:0] _261;
    reg [7:0] _484;
    wire _1773;
    wire f_tx_head_mark;
    wire _5647;
    wire _5649;
    wire _5644;
    wire _5642;
    wire _5645;
    wire _5646;
    wire _5650;
    wire _262;
    reg f_tx_last;
    wire _1765;
    wire _1764;
    wire _1766;
    wire _1770;
    wire _1771;
    wire [3:0] _1762;
    reg _1832;
    wire _1833;
    wire _4423;
    wire _4425;
    wire _4427;
    wire _4429;
    wire [5:0] _4444;
    wire [5:0] _5651;
    wire [5:0] _263;
    reg [5:0] f_pf_loc;
    wire [7:0] _5713;
    wire [7:0] _5711;
    wire [7:0] _5714;
    wire [7:0] _5715;
    wire [7:0] _5717;
    wire [7:0] _5724;
    wire [127:0] _5810;
    reg [127:0] _5825;
    wire [127:0] _264;
    wire [7:0] _501;
    reg [11:0] _5709;
    wire [11:0] _5706;
    wire [11:0] _5826;
    wire [11:0] _5827;
    wire [11:0] _265;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5707;
    wire [11:0] _5700;
    wire [11:0] _5828;
    wire [11:0] _5829;
    wire [11:0] _266;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5701;
    wire _4953;
    wire [11:0] _268;
    wire [12:0] _2988;
    wire _2991;
    wire _2992;
    wire _5833;
    wire _5834;
    wire _269;
    reg _494;
    wire _5840;
    wire _5841;
    wire _271;
    wire _5835;
    wire _272;
    reg _5832;
    wire _5837;
    wire _5818;
    wire _5819;
    wire _5815;
    wire _5816;
    wire _5817;
    wire _5820;
    wire f_pkt_gh;
    wire _5838;
    wire _5842;
    wire _5844;
    wire _5846;
    wire _5848;
    wire _273;
    reg _5680;
    wire _5849;
    wire _274;
    wire _2993;
    wire _2994;
    wire _4951;
    wire _276;
    wire _4952;
    wire _4954;
    wire [11:0] _5850;
    wire [11:0] _277;
    reg [11:0] _5696;
    wire [11:0] _5702;
    wire [11:0] _5708;
    wire [11:0] _5710;
    wire [3:0] _5851;
    wire [3:0] _278;
    reg [3:0] _500;
    reg [7:0] _517;
    wire _5673;
    wire _5674;
    wire _3084;
    wire _3085;
    wire [12:0] _3079;
    wire [11:0] _280;
    wire [12:0] _3078;
    wire [12:0] f_pkt_addr1;
    wire _3081;
    wire _3082;
    wire [11:0] _282;
    wire [11:0] _5864;
    wire [11:0] _5865;
    wire [11:0] _5862;
    wire _5860;
    wire [11:0] _5863;
    wire _3073;
    wire f_pkt_wr1;
    wire _5853;
    wire _5855;
    wire _5857;
    wire _283;
    reg f_pkt_wv1;
    wire _3049;
    wire _3075;
    wire _3044;
    wire f_pkt_push1;
    wire _3076;
    wire f_pkt_acc1;
    wire [11:0] _5866;
    wire [11:0] _5868;
    wire [11:0] _284;
    reg [11:0] _487;
    wire _3077;
    wire _3083;
    wire _3086;
    wire _5670;
    wire _5665;
    wire _2953;
    wire _5876;
    wire _5878;
    wire _285;
    reg _5659;
    wire _5655;
    wire _5656;
    wire _5660;
    wire _5661;
    wire _5666;
    wire _5671;
    wire f_pkt_tx_req1;
    wire _5692;
    wire _5902;
    wire [6:0] _475;
    wire _5882;
    wire [6:0] _287;
    wire _5880;
    wire _5883;
    wire [6:0] _5885;
    wire [6:0] _5886;
    wire [6:0] _288;
    reg [6:0] _478;
    wire [12:0] _2990;
    wire _3108;
    wire _3109;
    wire [12:0] _3103;
    wire [11:0] _290;
    wire [12:0] _3102;
    wire [12:0] f_pkt_addr0;
    wire _3105;
    wire _3106;
    wire [11:0] _292;
    wire [11:0] _5892;
    wire [11:0] _5889;
    wire _5887;
    wire [11:0] _5890;
    wire [11:0] _5893;
    wire [11:0] _5895;
    wire [11:0] _293;
    reg [11:0] _490;
    wire _3101;
    wire _3107;
    wire _3110;
    wire [1:0] _5898;
    wire [1:0] _5900;
    wire [1:0] _294;
    reg [1:0] _3071;
    wire _3097;
    wire _3067;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _3095;
    wire _3099;
    wire _3090;
    wire f_pkt_push0;
    wire _3100;
    wire f_pkt_acc0;
    wire _5904;
    wire _5906;
    wire _295;
    reg f_pkt_wv0;
    wire _4575;
    wire _4576;
    wire _5689;
    wire _5690;
    wire _5691;
    wire f_pkt_g1;
    wire _5907;
    wire _5909;
    wire _5911;
    wire _296;
    reg _5669;
    wire [7:0] _5915;
    wire [7:0] _297;
    reg [7:0] _5914;
    wire [7:0] _298;
    wire _4804;
    wire _4805;
    reg [8:0] _4806;
    wire _4798;
    wire _4799;
    reg [8:0] _4800;
    wire _4792;
    wire _4793;
    reg [8:0] _4794;
    wire _4786;
    wire _4787;
    reg [8:0] _4788;
    wire _4780;
    wire _4781;
    reg [8:0] _4782;
    wire _4774;
    wire _4775;
    reg [8:0] _4776;
    wire _4768;
    wire _4769;
    reg [8:0] _4770;
    wire _4762;
    wire _4763;
    reg [8:0] _4764;
    wire _4756;
    wire _4757;
    reg [8:0] _4758;
    wire _4750;
    wire _4751;
    reg [8:0] _4752;
    wire _4744;
    wire _4745;
    reg [8:0] _4746;
    wire _4738;
    wire _4739;
    reg [8:0] _4740;
    wire _4732;
    wire _4733;
    reg [8:0] _4734;
    wire _4726;
    wire _4727;
    reg [8:0] _4728;
    wire _4720;
    wire _4721;
    reg [8:0] _4722;
    wire _4714;
    wire _4715;
    reg [8:0] _4716;
    wire _4708;
    wire _4709;
    reg [8:0] _4710;
    wire _4702;
    wire _4703;
    reg [8:0] _4704;
    wire _4696;
    wire _4697;
    reg [8:0] _4698;
    wire _4690;
    wire _4691;
    reg [8:0] _4692;
    wire _4684;
    wire _4685;
    reg [8:0] _4686;
    wire _4678;
    wire _4679;
    reg [8:0] _4680;
    wire _4672;
    wire _4673;
    reg [8:0] _4674;
    wire _4666;
    wire _4667;
    reg [8:0] _4668;
    wire _4660;
    wire _4661;
    reg [8:0] _4662;
    wire _4654;
    wire _4655;
    reg [8:0] _4656;
    wire _4648;
    wire _4649;
    reg [8:0] _4650;
    wire _4642;
    wire _4643;
    reg [8:0] _4644;
    wire _4636;
    wire _4637;
    reg [8:0] _4638;
    wire _4630;
    wire _4631;
    reg [8:0] _4632;
    wire _4624;
    wire _4625;
    reg [8:0] _4626;
    wire [4:0] _5917;
    wire [4:0] _5918;
    wire [4:0] _299;
    reg [4:0] _4616;
    wire _4618;
    wire _4619;
    wire _5925;
    wire [7:0] _5926;
    wire [7:0] _5924;
    wire [7:0] _5927;
    wire [7:0] _300;
    reg [7:0] _5923;
    wire [7:0] _6002;
    wire [7:0] _5935;
    wire [7:0] _5933;
    wire [7:0] _5936;
    wire [7:0] _5937;
    wire [7:0] _301;
    reg [7:0] _5932;
    wire _5058;
    wire [7:0] _5060;
    wire _5056;
    wire [7:0] _5057;
    wire [7:0] _5061;
    wire [1:0] _5051;
    wire [7:0] _5053;
    wire [1:0] _5049;
    wire [7:0] _5050;
    wire [7:0] _5054;
    wire [2:0] _5044;
    wire [7:0] _5046;
    wire [2:0] _5042;
    wire [7:0] _5043;
    wire [7:0] _5047;
    wire [3:0] _5037;
    wire [7:0] _5039;
    wire [3:0] _5035;
    wire [7:0] _5036;
    wire [7:0] _5040;
    wire [4:0] _5030;
    wire [7:0] _5032;
    wire [4:0] _5028;
    wire [7:0] _5029;
    wire [7:0] _5033;
    wire [5:0] _5023;
    wire [7:0] _5025;
    wire [5:0] _5021;
    wire [7:0] _5022;
    wire [7:0] _5026;
    wire [6:0] _5016;
    wire [7:0] _5018;
    wire [6:0] _5014;
    wire [7:0] _5015;
    wire [7:0] _5019;
    wire _5941;
    wire _5943;
    wire _5939;
    wire _5945;
    wire _5946;
    wire _302;
    reg f_rx_msb;
    wire [7:0] _5012;
    wire [2:0] _5007;
    wire [2:0] _5008;
    reg [7:0] _5062;
    wire [3:0] _5964;
    wire [3:0] _5963;
    wire [7:0] _5965;
    wire [1:0] _5961;
    wire [5:0] _5960;
    wire [7:0] _5962;
    wire _5958;
    wire [6:0] _5957;
    wire [7:0] _5959;
    reg [7:0] _5966;
    wire [3:0] _5954;
    wire [3:0] _5953;
    wire [7:0] _5955;
    wire [5:0] _5951;
    wire [1:0] _5950;
    wire [7:0] _5952;
    wire [6:0] _5948;
    reg [7:0] _5538;
    wire [3:0] _5521;
    wire [7:0] _5522;
    wire [5:0] _5517;
    wire [7:0] _5518;
    wire [6:0] _5513;
    wire [7:0] _5514;
    wire _304;
    wire [1:0] _5508;
    wire [3:0] _5509;
    wire [7:0] _5510;
    wire [7:0] _5511;
    wire _5507;
    wire [7:0] _5515;
    wire _5506;
    wire [7:0] _5519;
    wire _5505;
    wire [7:0] _5523;
    wire [7:0] _5539;
    wire _5947;
    wire [7:0] _5949;
    reg [7:0] _5956;
    reg [7:0] _5967;
    wire [7:0] _5968;
    wire [7:0] _305;
    reg [7:0] f_rx_sr;
    wire [7:0] _5063;
    reg [7:0] f_eng_d;
    wire _5934;
    wire _5997;
    wire _5928;
    wire _5929;
    wire _5995;
    wire [3:0] _5984;
    wire [1:0] _5531;
    wire [4:0] _307;
    wire [2:0] _5528;
    wire [2:0] _5504;
    wire _5529;
    wire [1:0] _5532;
    wire [4:0] _5502;
    wire [4:0] _5501;
    wire [4:0] _5500;
    wire [4:0] _5499;
    wire [4:0] _5498;
    wire [4:0] _5497;
    wire [4:0] _5496;
    wire [39:0] _309;
    wire [4:0] _5495;
    reg [4:0] _5503;
    wire [1:0] _5524;
    wire _5526;
    wire _5527;
    wire [1:0] _5533;
    reg [4:0] _5981;
    wire [4:0] _5976;
    wire [4:0] _5982;
    wire _5983;
    wire [3:0] _5986;
    wire _5972;
    wire [3:0] _5974;
    wire _5970;
    wire [3:0] _5987;
    wire _5969;
    wire [3:0] _5988;
    wire [3:0] _5989;
    wire [3:0] _310;
    reg [3:0] f_rx_n;
    wire _2458;
    wire _2459;
    wire [2:0] _2449;
    wire [2:0] _2448;
    wire [2:0] _2447;
    wire [2:0] _2446;
    reg [2:0] f_w_rx_pin;
    wire _2451;
    wire _2445;
    wire f_partial;
    wire _2453;
    wire _2460;
    wire [1:0] _2438;
    wire [1:0] _2437;
    wire [1:0] _2436;
    wire [1:0] _2435;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2443;
    wire _2444;
    wire _2461;
    reg f_eng_push;
    wire _2470;
    wire _2467;
    wire _2468;
    wire _2466;
    wire _2469;
    wire _2471;
    wire _5998;
    wire _312;
    reg _5992;
    wire _313;
    wire _5993;
    wire _314;
    wire _6000;
    wire _315;
    reg f_eng_wait;
    wire [7:0] _6001;
    wire [7:0] _6003;
    wire [7:0] _6004;
    wire [7:0] _316;
    wire [7:0] _317;
    wire [8:0] _4605;
    wire [7:0] _319;
    wire _321;
    wire [8:0] _4604;
    wire [8:0] _4606;
    reg [8:0] _4620;
    wire [4:0] _6010;
    wire _6007;
    wire _2937;
    wire _2938;
    wire _2939;
    wire _2940;
    wire _2930;
    wire _2931;
    wire _2932;
    wire _2933;
    wire _2941;
    wire _2891;
    wire [1:0] _2885;
    wire [1:0] _2884;
    wire [1:0] _2886;
    wire [1:0] _2882;
    wire [1:0] _2881;
    wire [1:0] _2880;
    wire [1:0] _2879;
    reg [1:0] _2883;
    wire [1:0] f_a_tx_op;
    wire _2889;
    wire _2892;
    wire _6005;
    wire _6006;
    wire _322;
    wire _6008;
    wire [4:0] _6011;
    wire [4:0] _323;
    reg [4:0] _4603;
    reg [8:0] _4807;
    wire [7:0] _4808;
    wire _4599;
    wire _4600;
    wire [7:0] _4809;
    wire _324;
    wire _2914;
    wire _2912;
    wire _2913;
    wire _2915;
    wire [7:0] _4811;
    wire [6:0] _6018;
    wire [7:0] _6019;
    wire [6:0] _6016;
    wire [7:0] _6017;
    wire [7:0] _6020;
    wire [7:0] _6021;
    wire [7:0] _6022;
    wire [7:0] _6023;
    wire [7:0] _6024;
    wire [7:0] _6012;
    wire [7:0] _6013;
    wire [7:0] _6014;
    wire [7:0] _6015;
    wire [7:0] _6025;
    wire [7:0] _325;
    reg [7:0] g_byte;
    wire [7:0] _4812;
    wire _4813;
    wire [7:0] _4821;
    wire _327;
    wire [7:0] _4822;
    wire _4823;
    wire [2:0] _6033;
    wire [2:0] _6034;
    wire [2:0] _6035;
    wire [2:0] _6036;
    wire [2:0] _6037;
    wire [2:0] _6027;
    wire [2:0] _6028;
    wire [2:0] _6029;
    wire [2:0] _6030;
    wire [2:0] _6031;
    wire [2:0] _6038;
    wire [2:0] _6040;
    wire [2:0] _328;
    reg [2:0] g_bitpos;
    reg _4831;
    wire _330;
    wire [31:0] _332;
    wire [30:0] _6093;
    wire [31:0] _6095;
    wire _6086;
    wire _6087;
    wire [31:0] _6089;
    wire [30:0] _6083;
    wire [31:0] _6085;
    wire [31:0] _6090;
    wire [5:0] _334;
    wire [5:0] _6079;
    wire _6080;
    wire _6081;
    wire [9:0] _6074;
    wire _6076;
    wire _6077;
    wire _336;
    wire _6073;
    wire _6078;
    wire _6082;
    wire [31:0] _6091;
    wire [31:0] _6092;
    wire [5:0] _338;
    wire [5:0] _6050;
    wire [5:0] _6051;
    wire [5:0] _6052;
    wire [5:0] _6053;
    wire [5:0] _6044;
    wire [5:0] _6045;
    wire [5:0] _6046;
    wire [5:0] _6047;
    wire [5:0] _6048;
    wire [5:0] _6054;
    wire [5:0] _6055;
    wire [5:0] _6057;
    wire [5:0] _339;
    reg [5:0] g_left;
    wire _1223;
    wire _1224;
    wire _5305;
    wire _5304;
    wire _5306;
    wire _5307;
    wire [31:0] _6096;
    wire _1165;
    wire [31:0] _6097;
    wire [31:0] _6098;
    wire [31:0] _341;
    wire _6064;
    wire _6065;
    wire [31:0] _6067;
    wire [30:0] _6061;
    wire [31:0] _6063;
    wire [31:0] _6068;
    wire [30:0] _6058;
    wire [31:0] _6060;
    wire [31:0] _6069;
    wire [31:0] _6070;
    wire [31:0] _6071;
    wire [31:0] _6072;
    wire [31:0] _6099;
    wire [31:0] _6100;
    wire [31:0] _6102;
    wire [31:0] _342;
    reg [31:0] g_crc;
    wire _4594;
    wire _4595;
    wire _4832;
    wire _4833;
    wire _6103;
    wire _6104;
    wire _6106;
    wire _6108;
    wire _343;
    reg g_last;
    wire _1016;
    wire _1013;
    wire _1017;
    wire _6110;
    wire _6111;
    wire _6112;
    wire _6114;
    wire _344;
    reg g_prev;
    wire _1010;
    wire _6115;
    wire _6116;
    wire _345;
    reg _1006;
    wire _1002;
    wire _6118;
    wire _6120;
    wire _6122;
    wire _346;
    reg _1000;
    wire _996;
    wire _997;
    wire _1001;
    wire _1003;
    wire _1007;
    wire _995;
    wire _1011;
    wire _1018;
    wire _1019;
    wire _1020;
    wire [15:0] _6133;
    wire [15:0] _6124;
    wire [15:0] _6125;
    wire [15:0] _6126;
    wire [15:0] _6127;
    wire [15:0] _6128;
    wire [15:0] _6134;
    wire [15:0] _6136;
    wire [15:0] _347;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1218;
    wire _1225;
    wire [2:0] _6153;
    wire [2:0] _6154;
    wire [2:0] _6172;
    wire [2:0] _6174;
    wire [2:0] _348;
    reg [2:0] g_run;
    wire _992;
    wire [1:0] _350;
    wire _987;
    wire _988;
    wire _993;
    wire _2906;
    wire _2907;
    wire _2910;
    wire _959;
    wire _960;
    reg _956;
    wire _957;
    wire _949;
    wire _948;
    wire _947;
    wire _946;
    wire _945;
    wire _944;
    wire _943;
    wire _942;
    wire [2:0] _352;
    reg _950;
    reg _953;
    wire _958;
    wire _354;
    wire _961;
    wire _1213;
    wire _917;
    wire _918;
    wire _1210;
    wire _1209;
    wire _1211;
    wire _1214;
    wire _1215;
    wire _1216;
    wire _1207;
    wire _1206;
    wire _1208;
    wire _1217;
    wire _2934;
    wire _2936;
    wire _6175;
    wire _6176;
    wire _6177;
    wire _6181;
    wire _5859;
    wire _6183;
    wire _5872;
    wire _5870;
    wire _5873;
    wire _5874;
    wire _6185;
    wire _355;
    reg _5664;
    wire _6187;
    wire _356;
    wire _1202;
    wire _358;
    wire _1203;
    wire _1204;
    wire _1205;
    wire _4861;
    wire _4860;
    wire _4862;
    wire _4863;
    wire _4865;
    wire [15:0] _6198;
    wire [15:0] _6200;
    wire [15:0] _359;
    reg [15:0] g_ph;
    wire _913;
    wire _843;
    wire _842;
    wire _841;
    wire _840;
    wire _839;
    wire _838;
    wire _837;
    wire _836;
    reg _844;
    reg _847;
    wire _848;
    wire _867;
    wire _868;
    wire _916;
    wire [17:0] _907;
    wire _905;
    wire _906;
    wire [18:0] _908;
    wire [17:0] _903;
    wire [14:0] _894;
    wire [15:0] _895;
    reg [15:0] _898;
    wire [18:0] _900;
    wire _901;
    wire _902;
    wire [18:0] _904;
    wire _909;
    wire _6201;
    wire _6202;
    wire _6207;
    wire _6209;
    wire _360;
    reg g_hoff;
    wire _850;
    wire [16:0] _866;
    wire [18:0] _872;
    wire _873;
    wire _874;
    wire [18:0] _876;
    wire [17:0] _831;
    wire [18:0] _824;
    wire [15:0] _362;
    wire [14:0] _820;
    wire [18:0] _822;
    wire [18:0] _825;
    reg [18:0] _828;
    wire _829;
    wire _830;
    wire [18:0] _832;
    wire _877;
    wire _891;
    wire _816;
    wire _817;
    wire _814;
    wire _818;
    wire _892;
    wire _910;
    wire _912;
    wire _938;
    wire _810;
    wire _811;
    wire _808;
    wire _812;
    wire _805;
    reg _802;
    wire _795;
    wire _794;
    wire _793;
    wire _792;
    wire _791;
    wire _790;
    wire _789;
    wire _788;
    wire [2:0] _364;
    reg _796;
    reg _799;
    wire _803;
    wire _804;
    wire _806;
    wire _813;
    wire _941;
    wire _962;
    wire [1:0] _366;
    wire _970;
    wire _971;
    wire _368;
    wire _967;
    wire _370;
    wire _372;
    wire _964;
    wire _965;
    wire _966;
    wire _968;
    wire _972;
    wire _973;
    wire _978;
    wire [1:0] _6219;
    wire [1:0] _6271;
    wire _1200;
    wire [1:0] _6273;
    wire _6042;
    wire [1:0] _6280;
    wire _781;
    wire [1:0] _6287;
    wire _778;
    wire _779;
    wire [1:0] _6289;
    wire [1:0] _373;
    reg [1:0] g_mode;
    wire _786;
    wire _787;
    wire _963;
    wire _1166;
    wire _1180;
    wire _1189;
    wire g_rx_push;
    reg g_push_r;
    wire _1243;
    wire _1246;
    wire _5919;
    wire _5920;
    wire _6291;
    wire _6294;
    wire _374;
    reg _1164;
    wire _1249;
    wire _1248;
    wire _1250;
    wire _1128;
    wire _1129;
    wire _1122;
    wire [2:0] _1116;
    wire _1111;
    wire g_tx_bit_0;
    wire _1112;
    wire _1113;
    wire _1114;
    wire [2:0] _1117;
    wire _1119;
    wire _1120;
    wire _1085;
    wire _1121;
    wire _1123;
    reg _1126;
    wire _1078;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1127;
    wire _1130;
    wire _5593;
    wire _376;
    wire _5594;
    wire _377;
    wire _4611;
    wire _4613;
    wire _6295;
    wire [5:0] _6301;
    reg [5:0] _6304;
    wire [5:0] _378;
    wire f_tx_empty;
    wire _2901;
    wire _2902;
    wire _2904;
    wire [7:0] _5355;
    wire [6:0] _6311;
    wire [7:0] _6312;
    wire [6:0] _6309;
    wire [7:0] _6310;
    wire [7:0] _6313;
    wire [7:0] _6314;
    wire [7:0] _6315;
    wire [7:0] _6316;
    wire [7:0] _6317;
    wire [7:0] _6305;
    wire [7:0] _6306;
    wire [7:0] _6307;
    wire [7:0] _6308;
    wire [7:0] _6318;
    wire [7:0] _379;
    reg [7:0] g_byte_0;
    wire [7:0] _5356;
    wire _5357;
    wire [7:0] _5365;
    wire _381;
    wire [7:0] _5366;
    wire _5367;
    wire [2:0] _6326;
    wire [5:0] _383;
    wire [5:0] _1069;
    wire _1070;
    wire _1071;
    wire [9:0] _1065;
    wire _1067;
    wire _1068;
    wire _1072;
    wire _1073;
    wire [2:0] _6327;
    wire [2:0] _6328;
    wire [2:0] _6329;
    wire [2:0] _6330;
    wire [2:0] _6320;
    wire [2:0] _6321;
    wire [2:0] _6322;
    wire [2:0] _6323;
    wire [2:0] _6324;
    wire [2:0] _6331;
    wire [2:0] _6333;
    wire [2:0] _384;
    reg [2:0] g_bitpos_0;
    reg _5375;
    wire _386;
    wire [31:0] _388;
    wire [30:0] _6386;
    wire [31:0] _6388;
    wire _6379;
    wire _6380;
    wire [31:0] _6382;
    wire [30:0] _6376;
    wire [31:0] _6378;
    wire [31:0] _6383;
    wire [5:0] _390;
    wire [5:0] _6372;
    wire _6373;
    wire _6374;
    wire [9:0] _6367;
    wire _6369;
    wire _6370;
    wire _392;
    wire _6366;
    wire _6371;
    wire _6375;
    wire [31:0] _6384;
    wire _1050;
    wire _1064;
    wire [31:0] _6385;
    wire [5:0] _394;
    wire [5:0] _6343;
    wire [5:0] _6344;
    wire [5:0] _6345;
    wire [5:0] _6346;
    wire [5:0] _6337;
    wire [5:0] _6338;
    wire [5:0] _6339;
    wire [5:0] _6340;
    wire [5:0] _6341;
    wire [5:0] _6347;
    wire [5:0] _6348;
    wire [5:0] _6350;
    wire [5:0] _395;
    reg [5:0] g_left_0;
    wire _1107;
    wire _1108;
    wire _5439;
    wire _5438;
    wire _5440;
    wire _5441;
    wire [31:0] _6389;
    wire _1049;
    wire [31:0] _6390;
    wire [31:0] _6391;
    wire [31:0] _397;
    wire _6357;
    wire _6358;
    wire [31:0] _6360;
    wire [30:0] _6354;
    wire [31:0] _6356;
    wire [31:0] _6361;
    wire [30:0] _6351;
    wire [31:0] _6353;
    wire [31:0] _6362;
    wire [31:0] _6363;
    wire [31:0] _6364;
    wire [31:0] _6365;
    wire [31:0] _6392;
    wire [31:0] _6393;
    wire [31:0] _6395;
    wire [31:0] _398;
    reg [31:0] g_crc_0;
    wire _5349;
    wire _5350;
    wire _5376;
    wire _5377;
    wire _6396;
    wire _6397;
    wire _6399;
    wire _6401;
    wire _399;
    reg g_last_0;
    wire _765;
    wire _762;
    wire _766;
    wire _6403;
    wire _6404;
    wire _6405;
    wire _6407;
    wire _400;
    reg g_prev_0;
    wire _759;
    wire _6408;
    wire _6409;
    wire _401;
    reg _755;
    wire _751;
    wire _6411;
    wire _6413;
    wire _6415;
    wire _402;
    reg _749;
    wire _745;
    wire _746;
    wire _750;
    wire _752;
    wire _756;
    wire _744;
    wire _760;
    wire _767;
    wire _768;
    wire _769;
    wire [15:0] _6426;
    wire [15:0] _6417;
    wire [15:0] _6418;
    wire [15:0] _6419;
    wire [15:0] _6420;
    wire [15:0] _6421;
    wire [15:0] _6427;
    wire [15:0] _6429;
    wire [15:0] _403;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1102;
    wire _1109;
    wire [2:0] _6446;
    wire [2:0] _6447;
    wire [2:0] _6465;
    wire [2:0] _6467;
    wire [2:0] _404;
    reg [2:0] g_run_0;
    wire _741;
    wire [1:0] _406;
    wire _736;
    wire _737;
    wire _742;
    wire _2895;
    wire _2896;
    wire _2899;
    wire _708;
    wire _709;
    reg _705;
    wire _706;
    wire _698;
    wire _697;
    wire _696;
    wire _695;
    wire _694;
    wire _693;
    wire _692;
    wire _691;
    wire [2:0] _408;
    reg _699;
    reg _702;
    wire _707;
    wire _410;
    wire _710;
    wire _1097;
    wire _666;
    wire _667;
    wire _1094;
    wire _1093;
    wire _1095;
    wire _1098;
    wire _1099;
    wire _1100;
    wire _1091;
    wire _1090;
    wire _1092;
    wire _1101;
    wire _2927;
    wire _2929;
    wire _6468;
    wire _6469;
    wire _6470;
    wire _6474;
    wire _6476;
    wire _6478;
    wire _411;
    reg _4566;
    wire _6480;
    wire _412;
    wire _1086;
    wire _1087;
    wire _1088;
    wire _1089;
    wire _4456;
    wire _4455;
    wire _4457;
    wire _4458;
    wire _4460;
    wire [15:0] _6491;
    wire [15:0] _6493;
    wire [15:0] _413;
    reg [15:0] g_ph_0;
    wire _662;
    wire _591;
    wire _590;
    wire _589;
    wire _588;
    wire _587;
    wire _586;
    wire _585;
    wire [7:0] _415;
    reg [7:0] _583;
    wire _584;
    reg _592;
    reg _595;
    wire _596;
    wire _616;
    wire _617;
    wire _665;
    wire [17:0] _656;
    wire _654;
    wire _655;
    wire [18:0] _657;
    wire [17:0] _652;
    wire [14:0] _643;
    wire [15:0] _644;
    reg [15:0] _647;
    wire gnd;
    wire [18:0] _649;
    wire _650;
    wire _651;
    wire [18:0] _653;
    wire _658;
    wire _6494;
    wire _6495;
    wire _6500;
    wire _6502;
    wire _416;
    reg g_hoff_0;
    wire _598;
    wire [16:0] _615;
    wire [18:0] _621;
    wire _622;
    wire _623;
    wire [18:0] _625;
    wire [17:0] _576;
    wire [18:0] _569;
    wire [15:0] _418;
    wire [14:0] _565;
    wire [18:0] _567;
    wire [18:0] _570;
    reg [18:0] _573;
    wire _574;
    wire _575;
    wire [18:0] _577;
    wire _626;
    wire _640;
    wire _561;
    wire _562;
    wire _559;
    wire _563;
    wire _641;
    wire _659;
    wire _661;
    wire _687;
    wire [1:0] _420;
    wire _555;
    wire _556;
    wire _557;
    wire _550;
    reg _547;
    wire _540;
    wire _539;
    wire _538;
    wire _537;
    wire _536;
    wire _535;
    wire _534;
    wire _533;
    wire [2:0] _422;
    reg _541;
    reg _544;
    wire _548;
    wire _549;
    wire _551;
    wire _558;
    wire _690;
    wire _424;
    wire _711;
    wire _528;
    wire _529;
    wire _712;
    wire [1:0] _6564;
    wire _1084;
    wire [1:0] _6566;
    wire _6335;
    wire [1:0] _6573;
    wire _523;
    wire [1:0] _6580;
    wire _520;
    wire _521;
    wire [1:0] _6582;
    wire [1:0] _425;
    reg [1:0] g_mode_0;
    wire _553;
    wire _2954;
    wire _4553;
    wire _6588;
    wire _4549;
    wire [2:0] _4091;
    wire [2:0] _4090;
    wire [2:0] _4089;
    wire [2:0] _4088;
    reg [2:0] f_w_tx_pin;
    wire _4084;
    wire _4083;
    wire _4082;
    wire _4081;
    reg _4085;
    wire _6583;
    wire _6584;
    wire [2:0] _6586;
    wire [2:0] _426;
    wire _4547;
    wire _4550;
    wire _4551;
    wire _6590;
    wire _427;
    reg _4561;
    wire _429;
    wire _4557;
    wire _431;
    wire _4558;
    wire _4562;
    wire _4563;
    wire _4568;
    wire _4573;
    wire f_pkt_tx_req0;
    wire _4577;
    wire f_pkt_g0;
    wire _6591;
    wire _6593;
    wire _6595;
    wire _433;
    wire f_spec_we;
    wire _6597;
    wire _434;
    reg _3052;
    wire _4555;
    wire _3064;
    wire _436;
    wire _3063;
    wire f_store_we;
    wire [2:0] _6601;
    wire [2:0] _6602;
    wire [2:0] _6604;
    wire [2:0] _6605;
    wire [2:0] _437;
    reg [2:0] f_pf_n;
    wire _3058;
    wire _3059;
    wire _3054;
    wire _3060;
    wire f_fetch_rd;
    wire _3062;
    wire _3066;
    wire _4554;
    wire _4556;
    wire _5654;
    wire _5677;
    wire _5682;
    wire _5683;
    wire _5684;
    wire _5685;
    wire _5688;
    wire _6599;
    wire _6607;
    wire _6608;
    wire _438;
    reg f_pf_infl;
    wire _6612;
    wire [127:0] _6613;
    wire [127:0] _439;
    reg [127:0] f_shadow0;
    wire [63:0] _1430;
    wire [2:0] _4281;
    wire [2:0] _4280;
    wire [2:0] _4282;
    wire [2:0] _4278;
    wire [2:0] _4277;
    wire [2:0] _4276;
    wire [2:0] _4275;
    reg [2:0] _4279;
    wire [2:0] f_a_rst;
    wire _6614;
    wire _6615;
    wire [15:0] _6631;
    wire [15:0] _6633;
    wire [15:0] _440;
    reg [15:0] _1382;
    wire [1:0] _1940;
    reg [15:0] _1941;
    wire _1943;
    wire _2034;
    wire [1:0] _1365;
    wire [3:0] _1366;
    wire [7:0] _1367;
    wire [111:0] _1908;
    wire [7:0] f_chgmask3;
    wire [111:0] _1902;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6639;
    wire [7:0] _6640;
    wire [7:0] _6641;
    wire [7:0] f_watch;
    wire [7:0] _6636;
    wire [7:0] _6637;
    wire [7:0] _6642;
    wire _442;
    wire _6634;
    wire [7:0] _6643;
    reg [7:0] _6646;
    wire [7:0] f_kept;
    wire [7:0] _1368;
    reg [7:0] _1362;
    wire [7:0] f_chg_now;
    wire _6648;
    wire [7:0] _6650;
    wire _6647;
    wire [7:0] _6651;
    wire [7:0] _6653;
    wire [7:0] _444;
    reg [7:0] f_changed;
    wire [7:0] _1364;
    wire [7:0] f_changed_all;
    wire [7:0] _1934;
    wire _1936;
    wire _1937;
    wire [7:0] f_chgmask1;
    wire _1933;
    wire _1938;
    wire [7:0] _1927;
    wire [7:0] _1925;
    wire [7:0] _446;
    reg [7:0] _532;
    reg [7:0] f_pins_s;
    wire [7:0] _1926;
    wire [7:0] _1928;
    wire _1930;
    wire [111:0] _1896;
    wire f_valid1;
    wire _1931;
    wire _1939;
    wire _2035;
    wire _2045;
    wire _2084;
    wire _2085;
    wire _2089;
    wire f_fire1;
    wire [1:0] _2432;
    wire [1:0] f_winner;
    reg [5:0] _6663;
    wire _6664;
    wire _6665;
    wire [5:0] _6666;
    wire [5:0] _448;
    wire [5:0] _6657;
    wire [5:0] _449;
    reg [5:0] _6656;
    wire [1:0] f_policy;
    wire _6660;
    wire [5:0] _6661;
    wire [5:0] _6662;
    wire [5:0] _6667;
    wire _6658;
    wire [5:0] _6668;
    wire [5:0] _6669;
    wire [5:0] _450;
    reg [5:0] _1311;
    wire [5:0] _4402;
    wire _4403;
    wire _4404;
    wire _4405;
    wire _4410;
    wire _4415;
    wire _4420;
    wire _4401;
    wire _4421;
    wire _4448;
    wire _6671;
    wire _4398;
    wire _4399;
    wire _4397;
    wire _4400;
    wire _6673;
    wire _451;
    reg f_pf_on;
    wire vdd;
    wire _453;
    wire _455;
    wire _6674;
    wire _6675;
    wire _456;
    reg _1299;
    wire _458;
    wire _1300;
    wire _1295;
    wire _1296;
    wire _1301;
    wire _1305;
    wire _1313;
    wire _1325;
    wire _1292;
    wire _1293;
    wire f_entry_now;
    wire f_act_en;
    wire _6677;
    wire [15:0] _6693;
    wire [15:0] _6695;
    wire [15:0] _459;
    reg [15:0] f_clk0;
    wire [1:0] _2674;
    reg [15:0] _2675;
    wire [15:0] _2673;
    wire _2676;
    wire [63:0] _1423;
    wire _2671;
    wire _2669;
    wire _2670;
    wire _2672;
    wire _2677;
    wire _2682;
    wire _2690;
    wire f_viol_now;
    wire [2:0] _6701;
    wire [2:0] _6704;
    wire _6697;
    wire [2:0] _6705;
    wire _6696;
    wire [2:0] _6710;
    wire [2:0] _6712;
    wire [2:0] _460;
    reg [2:0] f_beat_r;
    wire _1391;
    wire f_in_fetch;
    wire _1392;
    wire [127:0] _6717;
    wire _6713;
    wire [127:0] _6718;
    wire [127:0] _461;
    reg [127:0] _1331;
    wire [511:0] f_rec;
    wire [111:0] _1342;
    wire f_valid0;
    wire _1353;
    wire _1375;
    wire _1761;
    wire _1834;
    wire _1881;
    wire f_in_eval;
    wire _1882;
    wire _1891;
    wire f_fire0;
    wire _2091;
    wire _2258;
    wire _2426;
    wire [1:0] _6737;
    wire _6722;
    wire [1:0] _6724;
    wire _6720;
    wire [1:0] _6738;
    wire _6719;
    wire [1:0] _6741;
    wire _463;
    wire [1:0] _6743;
    wire [1:0] _6745;
    wire [1:0] _464;
    reg [1:0] _1285;
    wire _2958;
    wire _466;
    wire _4128;
    wire _4130;
    wire _6747;
    wire _6757;
    wire _467;
    reg f_sweeping;
    wire _6770;
    wire _468;
    reg f_image_valid;
    wire _470;
    wire _2655;
    wire _2661;
    wire [7:0] _6805;
    wire [7:0] _471;
    reg [7:0] f_pout;
    wire _2532;
    wire [23:0] _473;
    wire [2:0] _2528;
    reg _2539;
    wire [7:0] _2603;
    wire [7:0] _6807;
    assign _491 = { _487,
                    _490 };
    assign _496 = 8'b00000000;
    assign _518 = _494 ? _517 : _497;
    assign _5 = _518;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _497 <= _496;
        else
            _497 <= _5;
    end
    assign _729 = 3'b000;
    assign _770 = 3'b001;
    assign _771 = _769 ? _770 : _734;
    assign _732 = 3'b100;
    assign _731 = 3'b010;
    assign _733 = f_lane0_out ? _732 : _731;
    assign _734 = _727 ? _733 : _730;
    assign _772 = _712 ? _771 : _734;
    assign _774 = _523 ? _729 : _772;
    assign _776 = _521 ? _729 : _774;
    assign _8 = _776;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _730 <= _729;
        else
            _730 <= _8;
    end
    assign _1047 = { _561,
                     _1040,
                     _1043,
                     _1046,
                     gnd,
                     _730 };
    assign _1022 = _1020 ? _770 : _985;
    assign _984 = f_lane1_out ? _732 : _731;
    assign _985 = _978 ? _984 : _981;
    assign _1023 = _963 ? _1022 : _985;
    assign _1025 = _781 ? _729 : _1023;
    assign _1027 = _779 ? _729 : _1025;
    assign _9 = _1027;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _981 <= _729;
        else
            _981 <= _9;
    end
    assign _1037 = { _816,
                     _1030,
                     _1033,
                     _1036,
                     gnd,
                     _981 };
    assign _1048 = { _1037,
                     _1047 };
    assign _1157 = 8'b00000001;
    assign _1158 = _1152 + _1157;
    assign _1153 = 8'b11111111;
    assign _1154 = _1152 == _1153;
    assign _1155 = ~ _1154;
    assign _1146 = ~ g_rx_push_0;
    assign _1143 = _1117 == _729;
    assign _1144 = ~ _1143;
    assign _1140 = _528 | _561;
    assign _1137 = ~ _1084;
    assign _1138 = _521 & _1137;
    assign _1139 = _1138 & _429;
    assign _1141 = _1139 & _1140;
    assign _1145 = _1141 & _1144;
    assign _1147 = _1145 & _1146;
    assign _1136 = _1130 & _1135;
    assign _1148 = _1136 | _1147;
    assign _1149 = _1148 | _46;
    assign _1156 = _1149 & _1155;
    assign _1159 = _1156 ? _1158 : _1152;
    assign _1161 = _16 ? _496 : _1159;
    assign _11 = _1161;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1152 <= _496;
        else
            _1152 <= _11;
    end
    assign _1276 = _1270 + _1157;
    assign _1272 = _1270 == _1153;
    assign _1273 = ~ _1272;
    assign _1264 = ~ g_rx_push;
    assign _1261 = _1233 == _729;
    assign _1262 = ~ _1261;
    assign _1258 = _786 | _816;
    assign _1255 = ~ _1200;
    assign _1256 = _779 & _1255;
    assign _1257 = _1256 & _372;
    assign _1259 = _1257 & _1258;
    assign _1263 = _1259 & _1262;
    assign _1265 = _1263 & _1264;
    assign _1135 = _376 ? _1134 : _1132;
    assign _1253 = _1250 & _1135;
    assign _1254 = _1252 | _1253;
    assign _1266 = _1254 | _1265;
    assign _1267 = _1266 | _45;
    assign _1274 = _1267 & _1273;
    assign _1277 = _1274 ? _1276 : _1270;
    assign _1279 = _16 ? _496 : _1277;
    assign _12 = _1279;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1270 <= _496;
        else
            _1270 <= _12;
    end
    assign _2484 = _2478 + _1157;
    assign _2480 = _2478 == _1153;
    assign _2481 = ~ _2480;
    assign _2474 = _2471 & _1132;
    assign _2475 = _2473 | _2474;
    assign _2482 = _2475 & _2481;
    assign _2485 = _2482 ? _2484 : _2478;
    assign _2487 = _16 ? _496 : _2485;
    assign _13 = _2487;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2478 <= _496;
        else
            _2478 <= _13;
    end
    assign _2499 = _2493 + _1157;
    assign _2495 = _2493 == _1153;
    assign _2496 = ~ _2495;
    assign _2497 = _2490 & _2496;
    assign _2500 = _2497 ? _2499 : _2493;
    assign _2502 = _16 ? _496 : _2500;
    assign _14 = _2502;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2493 <= _496;
        else
            _2493 <= _14;
    end
    assign _2523 = _2517 + _1157;
    assign _2519 = _2517 == _1153;
    assign _2520 = ~ _2519;
    assign _2521 = _2514 & _2520;
    assign _2524 = _2521 ? _2523 : _2517;
    assign _16 = host_drop_clear;
    assign _2526 = _16 ? _496 : _2524;
    assign _17 = _2526;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2517 <= _496;
        else
            _2517 <= _17;
    end
    assign _2527 = { _2517,
                     _2493,
                     _2478,
                     _1270,
                     _1152 };
    assign _2605 = 4'b0000;
    assign _2645 = f_poe == _496;
    assign _2646 = ~ _2645;
    assign _2642 = 2'b01;
    assign _2643 = _1837 == _2642;
    assign _2647 = _2643 & _2646;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2637 <= _496;
        else
            _2637 <= _126;
    end
    assign _2628 = _126 & _19;
    assign _2629 = ~ _2628;
    assign _2630 = f_poe & _2629;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2633 <= _496;
        else
            _2633 <= _2630;
    end
    assign _2620 = ~ _126;
    assign _19 = _2603;
    assign _2621 = _19 & _2620;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2624 <= _496;
        else
            _2624 <= _2621;
    end
    assign _2634 = _2624 & _2633;
    assign _2638 = _2634 & _2637;
    assign _2640 = _2638 == _496;
    assign _2641 = ~ _2640;
    assign _2617 = _732 < f_beat_r;
    assign _2618 = f_in_fetch & _2617;
    assign _2614 = 2'b11;
    assign _2615 = _1285 == _2614;
    assign _2619 = _2615 | _2618;
    assign _2611 = f_rx_used < f_rx_rc;
    assign _2609 = 6'b100000;
    assign _2610 = _2609 < f_rx_used;
    assign _2612 = _2610 | _2611;
    assign _2608 = _2609 < _378;
    assign _2613 = _2608 | _2612;
    assign f_trip_now = { _2613,
                          _2619,
                          _2641,
                          _2647 };
    assign _2649 = _2606 | f_trip_now;
    assign _2651 = _38 ? _2605 : _2649;
    assign _20 = _2651;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2606 <= _2605;
        else
            _2606 <= _20;
    end
    assign _2697 = 32'b00000000000000000000000000000000;
    assign _2873 = 32'b00000000010000000000000000000111;
    assign _2871 = _2867[31:31];
    assign _2874 = _2871 ? _2873 : _2697;
    assign _2869 = 1'b0;
    assign _2863 = _2859[31:31];
    assign _2866 = _2863 ? _2873 : _2697;
    assign _2855 = _2851[31:31];
    assign _2858 = _2855 ? _2873 : _2697;
    assign _2847 = _2843[31:31];
    assign _2850 = _2847 ? _2873 : _2697;
    assign _2839 = _2835[31:31];
    assign _2842 = _2839 ? _2873 : _2697;
    assign _2831 = _2827[31:31];
    assign _2834 = _2831 ? _2873 : _2697;
    assign _2823 = _2819[31:31];
    assign _2826 = _2823 ? _2873 : _2697;
    assign _2815 = _2811[31:31];
    assign _2818 = _2815 ? _2873 : _2697;
    assign _2807 = _2803[31:31];
    assign _2810 = _2807 ? _2873 : _2697;
    assign _2799 = _2795[31:31];
    assign _2802 = _2799 ? _2873 : _2697;
    assign _2791 = _2787[31:31];
    assign _2794 = _2791 ? _2873 : _2697;
    assign _2783 = _2779[31:31];
    assign _2786 = _2783 ? _2873 : _2697;
    assign _2775 = _2771[31:31];
    assign _2778 = _2775 ? _2873 : _2697;
    assign _2767 = _2763[31:31];
    assign _2770 = _2767 ? _2873 : _2697;
    assign _2759 = _2755[31:31];
    assign _2762 = _2759 ? _2873 : _2697;
    assign _2751 = _2747[31:31];
    assign _2754 = _2751 ? _2873 : _2697;
    assign _2743 = _2739[31:31];
    assign _2746 = _2743 ? _2873 : _2697;
    assign _2735 = _2731[31:31];
    assign _2738 = _2735 ? _2873 : _2697;
    assign _2727 = _2723[31:31];
    assign _2730 = _2727 ? _2873 : _2697;
    assign _2719 = _2715[31:31];
    assign _2722 = _2719 ? _2873 : _2697;
    assign _2713 = 12'b000000000000;
    assign _2711 = _101[7:0];
    assign _2710 = _101[15:10];
    assign _2708 = { _2668,
                     _2668 };
    assign _2709 = _2707 & _2708;
    assign _2712 = { _2668,
                     _2694,
                     _2704,
                     _2709,
                     _2710,
                     _2711 };
    assign _2714 = { _2712,
                     _2713 };
    assign _2715 = _2698 ^ _2714;
    assign _2716 = _2715[30:0];
    assign _2718 = { _2716,
                     _2869 };
    assign _2723 = _2718 ^ _2722;
    assign _2724 = _2723[30:0];
    assign _2726 = { _2724,
                     _2869 };
    assign _2731 = _2726 ^ _2730;
    assign _2732 = _2731[30:0];
    assign _2734 = { _2732,
                     _2869 };
    assign _2739 = _2734 ^ _2738;
    assign _2740 = _2739[30:0];
    assign _2742 = { _2740,
                     _2869 };
    assign _2747 = _2742 ^ _2746;
    assign _2748 = _2747[30:0];
    assign _2750 = { _2748,
                     _2869 };
    assign _2755 = _2750 ^ _2754;
    assign _2756 = _2755[30:0];
    assign _2758 = { _2756,
                     _2869 };
    assign _2763 = _2758 ^ _2762;
    assign _2764 = _2763[30:0];
    assign _2766 = { _2764,
                     _2869 };
    assign _2771 = _2766 ^ _2770;
    assign _2772 = _2771[30:0];
    assign _2774 = { _2772,
                     _2869 };
    assign _2779 = _2774 ^ _2778;
    assign _2780 = _2779[30:0];
    assign _2782 = { _2780,
                     _2869 };
    assign _2787 = _2782 ^ _2786;
    assign _2788 = _2787[30:0];
    assign _2790 = { _2788,
                     _2869 };
    assign _2795 = _2790 ^ _2794;
    assign _2796 = _2795[30:0];
    assign _2798 = { _2796,
                     _2869 };
    assign _2803 = _2798 ^ _2802;
    assign _2804 = _2803[30:0];
    assign _2806 = { _2804,
                     _2869 };
    assign _2811 = _2806 ^ _2810;
    assign _2812 = _2811[30:0];
    assign _2814 = { _2812,
                     _2869 };
    assign _2819 = _2814 ^ _2818;
    assign _2820 = _2819[30:0];
    assign _2822 = { _2820,
                     _2869 };
    assign _2827 = _2822 ^ _2826;
    assign _2828 = _2827[30:0];
    assign _2830 = { _2828,
                     _2869 };
    assign _2835 = _2830 ^ _2834;
    assign _2836 = _2835[30:0];
    assign _2838 = { _2836,
                     _2869 };
    assign _2843 = _2838 ^ _2842;
    assign _2844 = _2843[30:0];
    assign _2846 = { _2844,
                     _2869 };
    assign _2851 = _2846 ^ _2850;
    assign _2852 = _2851[30:0];
    assign _2854 = { _2852,
                     _2869 };
    assign _2859 = _2854 ^ _2858;
    assign _2860 = _2859[30:0];
    assign _2862 = { _2860,
                     _2869 };
    assign _2867 = _2862 ^ _2866;
    assign _2868 = _2867[30:0];
    assign _2870 = { _2868,
                     _2869 };
    assign _2875 = _2870 ^ _2874;
    assign _2695 = _2668 | _2694;
    assign _2876 = _2695 ? _2875 : _2698;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2664 <= _2869;
        else
            _2664 <= _2661;
    end
    assign _2665 = _2661 | _2664;
    assign _2878 = _2665 ? _2697 : _2876;
    assign _22 = _2878;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2698 <= _2697;
        else
            _2698 <= _22;
    end
    assign _2922 = 1'b1;
    assign _2911 = _1217 & _2910;
    assign _2916 = _2911 & _2915;
    assign _2900 = _1101 & _2899;
    assign _2905 = _2900 & _2904;
    assign _2917 = _2905 | _2916;
    assign _2893 = f_act_en & _2892;
    assign _2894 = _2893 & f_tx_empty;
    assign _2918 = _2894 | _2917;
    assign _2923 = _2918 ? _2922 : _2921;
    assign _2925 = _38 ? _2869 : _2923;
    assign _24 = _2925;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2921 <= _2869;
        else
            _2921 <= _24;
    end
    assign _2926 = f_act_en & _2892;
    assign _2942 = _2926 & _2941;
    assign _2947 = _2942 ? _2922 : _2945;
    assign _2949 = _38 ? _2869 : _2947;
    assign _26 = _2949;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2945 <= _2869;
        else
            _2945 <= _26;
    end
    assign _2955 = { _2953,
                     _2954 };
    assign _3023 = _3019 ? _3011 : _3022;
    assign _3025 = _38 ? _729 : _3023;
    assign _31 = _3025;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3022 <= _729;
        else
            _3022 <= _31;
    end
    assign _3018 = ~ _3017;
    assign _3008 = _2960 ? _770 : _731;
    assign _3004 = 3'b011;
    assign _3005 = _2976 ? _3004 : _732;
    assign _3009 = _2971 ? _3008 : _3005;
    assign _3000 = 3'b101;
    assign _2999 = 3'b110;
    assign _3001 = _2985 ? _3000 : _2999;
    assign _2998 = 3'b111;
    assign _3002 = _2987 ? _3001 : _2998;
    assign _3010 = _2981 ? _3009 : _3002;
    assign _2986 = _180 & _376;
    assign _2982 = _436 | _63;
    assign _2983 = _2982 | _36;
    assign _2984 = _2983 | _276;
    assign _2985 = f_sweeping & _2984;
    assign _2987 = _2985 | _2986;
    assign _2995 = _2987 | _2994;
    assign _2977 = f_image_valid & _2660;
    assign _2978 = ~ _2977;
    assign _2979 = _470 & _2978;
    assign _2974 = _34[1:1];
    assign _2975 = _2974 & _2953;
    assign _34 = host_lane_we;
    assign _2972 = _34[0:0];
    assign _2973 = _2972 & _2954;
    assign _2976 = _2973 | _2975;
    assign _2980 = _2976 | _2979;
    assign _2968 = _2506 | _2967;
    assign _2964 = _63 & _2958;
    assign _2969 = _2964 & _2968;
    assign _2962 = ~ _2958;
    assign _36 = host_cov_re;
    assign _2961 = _63 | _36;
    assign _2963 = _2961 & _2962;
    assign _2970 = _2963 | _2969;
    assign _2959 = ~ _2958;
    assign _2956 = _436 | _433;
    assign _2960 = _2956 & _2959;
    assign _2971 = _2960 | _2970;
    assign _2981 = _2971 | _2980;
    assign _2996 = _2981 | _2995;
    assign _3011 = _2996 ? _3010 : _729;
    assign _3013 = _3011 == _729;
    assign _3014 = ~ _3013;
    assign _3019 = _3014 & _3018;
    assign _3027 = _3019 ? _2922 : _3017;
    assign _38 = host_err_clear;
    assign _3029 = _38 ? _2869 : _3027;
    assign _39 = _3029;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3017 <= _2869;
        else
            _3017 <= _39;
    end
    assign _2512 = _2508 == _2511;
    assign _2513 = ~ _2512;
    assign _2507 = _2503 & _2506;
    assign _2514 = _2507 & _2513;
    assign _3034 = _2514 ? _2922 : _3032;
    assign _3036 = _2661 ? _2869 : _3034;
    assign _41 = _3036;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3032 <= _2869;
        else
            _3032 <= _41;
    end
    assign _2490 = _313 & _2489;
    assign _3041 = _2490 ? _2922 : _3039;
    assign _3043 = _2661 ? _2869 : _3041;
    assign _43 = _3043;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3039 <= _2869;
        else
            _3039 <= _43;
    end
    assign _3088 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3088;
    assign _45 = f_pkt_drop1;
    assign _3112 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3112;
    assign _46 = f_pkt_drop0;
    assign _3119 = _46 | _45;
    assign _3117 = _377 & _1134;
    assign _2472 = ~ _2471;
    assign _2465 = f_eng_wait & f_eng_push;
    assign _2473 = _2465 & _2472;
    assign _1251 = ~ _1250;
    assign _1247 = _1164 & _1246;
    assign _1252 = _1247 & _1251;
    assign _3114 = _1252 | _2473;
    assign _47 = _3114;
    assign _3115 = f_rx_push & _1132;
    assign _3116 = _3115 | _47;
    assign _3118 = _3116 | _3117;
    assign _3120 = _3118 | _3119;
    assign _3125 = _3120 ? _2922 : _3123;
    assign _3127 = _2661 ? _2869 : _3125;
    assign _48 = _3127;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3123 <= _2869;
        else
            _3123 <= _48;
    end
    assign _3132 = _1430[61:61];
    assign _3131 = _1423[61:61];
    assign _3133 = _1313 ? _3132 : _3131;
    assign _3134 = f_entry_now & _3133;
    assign _3139 = _3134 ? _2922 : _3137;
    assign _52 = host_irq_ack;
    assign _3141 = _52 ? _2869 : _3139;
    assign _3143 = _2661 ? _2869 : _3141;
    assign _53 = _3143;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3137 <= _2869;
        else
            _3137 <= _53;
    end
    assign _3149 = f_policy == _2614;
    assign _3151 = _3149 ? _2922 : _3130;
    assign _3147 = f_policy == _2703;
    assign _3153 = _3147 ? _2922 : _3151;
    assign _3154 = f_viol_now ? _3153 : _3130;
    assign _3155 = _2426 ? _3130 : _3154;
    assign _3145 = _1285 == _3233;
    assign _3156 = _3145 ? _3155 : _3130;
    assign _3158 = _2661 ? _2869 : _3156;
    assign _54 = _3158;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3130 <= _2869;
        else
            _3130 <= _54;
    end
    assign _3173 = ~ _3172;
    assign _56 = host_tx_wm;
    assign _3166 = { gnd,
                     _56 };
    assign _3167 = _3166 < _378;
    assign _3168 = ~ _3167;
    assign _58 = host_tx_wm_en;
    assign _3169 = _58 & _3168;
    assign _3161 = 5'b00001;
    assign _3159 = 5'b00000;
    assign _60 = host_rx_wm;
    assign _3160 = _60 == _3159;
    assign _3162 = _3160 ? _3161 : _60;
    assign _3163 = { gnd,
                     _3162 };
    assign _3164 = f_rx_rc < _3163;
    assign _3165 = ~ _3164;
    assign _3170 = _3165 | _3169;
    assign _3174 = _3170 | _3173;
    assign _3175 = _3174 | _3130;
    assign _3176 = _3175 | _3137;
    assign _3278 = ~ f_host_cov_we;
    assign _3277 = ~ _2967;
    assign _3279 = _3277 & _3278;
    assign _3270 = ~ f_sweeping;
    assign _3268 = ~ _2506;
    assign _3266 = ~ _2967;
    assign _63 = host_cov_we;
    assign _3265 = _63 & _2958;
    assign _3267 = _3265 & _3266;
    assign _3269 = _3267 & _3268;
    assign f_host_cov_we = _3269 & _3270;
    assign _3272 = _2967 | f_host_cov_we;
    assign _3259 = _80[11:0];
    assign _3256 = _3249 < _3246;
    assign _3257 = _3231 & _3256;
    assign _3258 = _3257 ? _3246 : _3249;
    assign _3260 = _3258 < _3259;
    assign _3261 = _3260 ? _3259 : _3258;
    assign _3262 = _3242 ? _3258 : _3261;
    assign _3209 = 12'b111111111111;
    assign _3206 = _3204[11:0];
    assign _3203 = 13'b0000000000000;
    assign _3200 = 10'b0000000000;
    assign _3201 = { _3200,
                     _3197 };
    assign _3202 = _3193 - _3201;
    always @* begin
        case (f_winner)
        0:
            _3177 = f_adjage0;
        1:
            _3177 = f_adjage1;
        2:
            _3177 = f_adjage2;
        default:
            _3177 = f_adjage3;
        endcase
    end
    assign _64 = _3177;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3197 <= _729;
        else
            _3197 <= _64;
    end
    assign _3198 = { _3200,
                     _3197 };
    assign _3183 = 13'b1111111111111;
    assign _3182 = _3180[12:0];
    assign _3178 = 16'b0001111111111111;
    assign _3181 = _3178 < _3180;
    assign _3184 = _3181 ? _3183 : _3182;
    assign _65 = _3184;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3193 <= _3203;
        else
            _3193 <= _65;
    end
    assign _3199 = _3193 < _3198;
    assign _3204 = _3199 ? _3203 : _3202;
    assign _3190 = 13'b0111111111111;
    assign _3205 = _3190 < _3204;
    assign _3208 = _3205 ? _3209 : _3206;
    assign _3185 = 16'b1111111111111111;
    assign _3186 = _3180 == _3185;
    assign _66 = _3186;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3189 <= _2869;
        else
            _3189 <= _66;
    end
    assign _3210 = _3189 ? _3209 : _3208;
    assign _67 = _3210;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3249 <= _2713;
        else
            _3249 <= _67;
    end
    assign _3213 = _3180[11:0];
    always @* begin
        case (f_winner)
        0:
            _3179 = _1376;
        1:
            _3179 = _1940;
        2:
            _3179 = _2107;
        default:
            _3179 = _2274;
        endcase
    end
    always @* begin
        case (_3179)
        0:
            _3180 = f_clk0;
        1:
            _3180 = _1382;
        2:
            _3180 = _1385;
        default:
            _3180 = _1385;
        endcase
    end
    assign _3211 = 16'b0000111111111111;
    assign _3212 = _3211 < _3180;
    assign _3215 = _3212 ? _3209 : _3213;
    assign _68 = _3215;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3246 <= _2713;
        else
            _3246 <= _68;
    end
    assign _3250 = _3246 < _3249;
    assign _3251 = _3231 & _3250;
    assign _3252 = _3251 ? _3246 : _3249;
    assign _3243 = _80[23:12];
    assign _3253 = _3243 < _3252;
    assign _3254 = _3253 ? _3243 : _3252;
    assign _3242 = _3226 == _496;
    assign _3255 = _3242 ? _3252 : _3254;
    assign _3238 = _3236[7:0];
    assign _3233 = 2'b10;
    assign _3217 = _2508 == _2511;
    assign _3216 = _2503 & _2506;
    assign _3218 = _3216 & _3217;
    assign _69 = _3218;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3231 <= _2869;
        else
            _3231 <= _69;
    end
    assign _3234 = _3231 ? _3233 : _2642;
    assign _3228 = 7'b0000000;
    assign _3235 = { _3228,
                     _3234 };
    assign _3226 = _80[31:24];
    assign _3227 = { gnd,
                     _3226 };
    assign _3236 = _3227 + _3235;
    assign _3237 = _3236[8:8];
    assign _3240 = _3237 ? _1153 : _3238;
    assign _3263 = { _3240,
                     _3255,
                     _3262 };
    assign _71 = host_cov_wdata;
    assign _3264 = _2967 ? _3263 : _71;
    always @(posedge _455) begin
        if (_3272)
            _3273[_3225] <= _3264;
    end
    assign _72 = _2511;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3224 <= _496;
        else
            _3224 <= _72;
    end
    assign _2508 = { _1311,
                     f_winner };
    assign _73 = _2508;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2511 <= _496;
        else
            _2511 <= _73;
    end
    assign _75 = host_cov_addr;
    assign _3221 = _2506 ? _2511 : _75;
    assign _3219 = ~ _2506;
    assign _77 = host_cover_en;
    assign _2503 = _2426 & _77;
    assign _3220 = _2503 & _3219;
    assign _78 = _3220;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2506 <= _2869;
        else
            _2506 <= _78;
    end
    assign _79 = _2506;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2967 <= _2869;
        else
            _2967 <= _79;
    end
    assign _3225 = _2967 ? _3224 : _3221;
    assign _3274 = _3273[_3225];
    always @(posedge _455) begin
        if (_3279)
            _3280 <= _3274;
    end
    assign _80 = _3280;
    assign _3281 = ~ f_sweeping;
    assign _3282 = _2958 & _3281;
    assign _3284 = _3282 ? _80 : _2697;
    assign _3829 = _3289 == _2998;
    assign _3830 = _3286 & _3829;
    assign _3827 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3831 <= _3827;
        else
            if (_3830)
                _3831 <= _101;
    end
    assign _3823 = _3289 == _2999;
    assign _3824 = _3286 & _3823;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3825 <= _3827;
        else
            if (_3824)
                _3825 <= _101;
    end
    assign _3817 = _3289 == _3000;
    assign _3818 = _3286 & _3817;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3819 <= _3827;
        else
            if (_3818)
                _3819 <= _101;
    end
    assign _3811 = _3289 == _732;
    assign _3812 = _3286 & _3811;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3813 <= _3827;
        else
            if (_3812)
                _3813 <= _101;
    end
    assign _3805 = _3289 == _3004;
    assign _3806 = _3286 & _3805;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3807 <= _3827;
        else
            if (_3806)
                _3807 <= _101;
    end
    assign _3799 = _3289 == _731;
    assign _3800 = _3286 & _3799;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3801 <= _3827;
        else
            if (_3800)
                _3801 <= _101;
    end
    assign _3793 = _3289 == _770;
    assign _3794 = _3286 & _3793;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3795 <= _3827;
        else
            if (_3794)
                _3795 <= _101;
    end
    assign _3291 = _3289 + _770;
    assign _3292 = _3286 ? _3291 : _3289;
    assign _83 = _3292;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3289 <= _729;
        else
            _3289 <= _83;
    end
    assign _3787 = _3289 == _729;
    assign _3788 = _3286 & _3787;
    assign _3760 = _3650 - _3755;
    assign _3300 = 29'b00000000000000000000000000000;
    assign _3302 = 29'b00000000000000000000000000001;
    assign _3303 = ts_hi_m1_n - _3302;
    assign _3296 = ts_reg[2:0];
    assign _3298 = _3296 == _2998;
    assign _3304 = _3298 ? _3303 : ts_hi_m1_n;
    assign _84 = _3304;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            ts_hi_m1_n <= _3300;
        else
            ts_hi_m1_n <= _84;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3757 = ts_reg[31:3];
    assign _3322 = _3309 + _770;
    assign _3318 = _3309 == _2998;
    assign _3319 = ~ _3318;
    assign _3316 = _1885[0:0];
    assign _3320 = _3316 & _3319;
    assign _3323 = _3320 ? _3322 : _3309;
    assign _3313 = _1885[0:0];
    assign _3314 = ~ _3313;
    assign _3311 = f_changed[0:0];
    assign _3310 = f_chg_now[0:0];
    assign _3312 = _3310 & _3311;
    assign _3315 = _3312 & _3314;
    assign _3325 = _3315 ? _770 : _3323;
    assign _3306 = _1285 == _2642;
    assign _3326 = _3306 ? _3325 : _3309;
    assign _85 = _3326;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3309 <= _729;
        else
            _3309 <= _85;
    end
    assign _3748 = _1885[0:0];
    assign _3750 = _3748 ? _3309 : _729;
    assign _3343 = _3330 + _770;
    assign _3339 = _3330 == _2998;
    assign _3340 = ~ _3339;
    assign _3337 = _1885[1:1];
    assign _3341 = _3337 & _3340;
    assign _3344 = _3341 ? _3343 : _3330;
    assign _3334 = _1885[1:1];
    assign _3335 = ~ _3334;
    assign _3332 = f_changed[1:1];
    assign _3331 = f_chg_now[1:1];
    assign _3333 = _3331 & _3332;
    assign _3336 = _3333 & _3335;
    assign _3346 = _3336 ? _770 : _3344;
    assign _3327 = _1285 == _2642;
    assign _3347 = _3327 ? _3346 : _3330;
    assign _86 = _3347;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3330 <= _729;
        else
            _3330 <= _86;
    end
    assign _3745 = _1885[1:1];
    assign _3747 = _3745 ? _3330 : _729;
    assign _3751 = _3707 ? _3750 : _3747;
    assign _3364 = _3351 + _770;
    assign _3360 = _3351 == _2998;
    assign _3361 = ~ _3360;
    assign _3358 = _1885[2:2];
    assign _3362 = _3358 & _3361;
    assign _3365 = _3362 ? _3364 : _3351;
    assign _3355 = _1885[2:2];
    assign _3356 = ~ _3355;
    assign _3353 = f_changed[2:2];
    assign _3352 = f_chg_now[2:2];
    assign _3354 = _3352 & _3353;
    assign _3357 = _3354 & _3356;
    assign _3367 = _3357 ? _770 : _3365;
    assign _3348 = _1285 == _2642;
    assign _3368 = _3348 ? _3367 : _3351;
    assign _87 = _3368;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3351 <= _729;
        else
            _3351 <= _87;
    end
    assign _3741 = _1885[2:2];
    assign _3743 = _3741 ? _3351 : _729;
    assign _3385 = _3372 + _770;
    assign _3381 = _3372 == _2998;
    assign _3382 = ~ _3381;
    assign _3379 = _1885[3:3];
    assign _3383 = _3379 & _3382;
    assign _3386 = _3383 ? _3385 : _3372;
    assign _3376 = _1885[3:3];
    assign _3377 = ~ _3376;
    assign _3374 = f_changed[3:3];
    assign _3373 = f_chg_now[3:3];
    assign _3375 = _3373 & _3374;
    assign _3378 = _3375 & _3377;
    assign _3388 = _3378 ? _770 : _3386;
    assign _3369 = _1285 == _2642;
    assign _3389 = _3369 ? _3388 : _3372;
    assign _88 = _3389;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3372 <= _729;
        else
            _3372 <= _88;
    end
    assign _3738 = _1885[3:3];
    assign _3740 = _3738 ? _3372 : _729;
    assign _3744 = _3710 ? _3743 : _3740;
    assign _3752 = _3709 ? _3751 : _3744;
    assign _3406 = _3393 + _770;
    assign _3402 = _3393 == _2998;
    assign _3403 = ~ _3402;
    assign _3400 = _1885[4:4];
    assign _3404 = _3400 & _3403;
    assign _3407 = _3404 ? _3406 : _3393;
    assign _3397 = _1885[4:4];
    assign _3398 = ~ _3397;
    assign _3395 = f_changed[4:4];
    assign _3394 = f_chg_now[4:4];
    assign _3396 = _3394 & _3395;
    assign _3399 = _3396 & _3398;
    assign _3409 = _3399 ? _770 : _3407;
    assign _3390 = _1285 == _2642;
    assign _3410 = _3390 ? _3409 : _3393;
    assign _89 = _3410;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3393 <= _729;
        else
            _3393 <= _89;
    end
    assign _3733 = _1885[4:4];
    assign _3735 = _3733 ? _3393 : _729;
    assign _3427 = _3414 + _770;
    assign _3423 = _3414 == _2998;
    assign _3424 = ~ _3423;
    assign _3421 = _1885[5:5];
    assign _3425 = _3421 & _3424;
    assign _3428 = _3425 ? _3427 : _3414;
    assign _3418 = _1885[5:5];
    assign _3419 = ~ _3418;
    assign _3416 = f_changed[5:5];
    assign _3415 = f_chg_now[5:5];
    assign _3417 = _3415 & _3416;
    assign _3420 = _3417 & _3419;
    assign _3430 = _3420 ? _770 : _3428;
    assign _3411 = _1285 == _2642;
    assign _3431 = _3411 ? _3430 : _3414;
    assign _90 = _3431;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3414 <= _729;
        else
            _3414 <= _90;
    end
    assign _3730 = _1885[5:5];
    assign _3732 = _3730 ? _3414 : _729;
    assign _3736 = _3714 ? _3735 : _3732;
    assign _3448 = _3435 + _770;
    assign _3444 = _3435 == _2998;
    assign _3445 = ~ _3444;
    assign _3442 = _1885[6:6];
    assign _3446 = _3442 & _3445;
    assign _3449 = _3446 ? _3448 : _3435;
    assign _3439 = _1885[6:6];
    assign _3440 = ~ _3439;
    assign _3437 = f_changed[6:6];
    assign _3436 = f_chg_now[6:6];
    assign _3438 = _3436 & _3437;
    assign _3441 = _3438 & _3440;
    assign _3451 = _3441 ? _770 : _3449;
    assign _3432 = _1285 == _2642;
    assign _3452 = _3432 ? _3451 : _3435;
    assign _91 = _3452;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3435 <= _729;
        else
            _3435 <= _91;
    end
    assign _3726 = _1885[6:6];
    assign _3728 = _3726 ? _3435 : _729;
    assign _3469 = _3456 + _770;
    assign _3465 = _3456 == _2998;
    assign _3466 = ~ _3465;
    assign _3463 = _1885[7:7];
    assign _3467 = _3463 & _3466;
    assign _3470 = _3467 ? _3469 : _3456;
    assign _3460 = _1885[7:7];
    assign _3461 = ~ _3460;
    assign _3458 = f_changed[7:7];
    assign _3457 = f_chg_now[7:7];
    assign _3459 = _3457 & _3458;
    assign _3462 = _3459 & _3461;
    assign _3472 = _3462 ? _770 : _3470;
    assign _3453 = _1285 == _2642;
    assign _3473 = _3453 ? _3472 : _3456;
    assign _92 = _3473;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3456 <= _729;
        else
            _3456 <= _92;
    end
    assign _3723 = _1885[7:7];
    assign _3725 = _3723 ? _3456 : _729;
    assign _3729 = _3717 ? _3728 : _3725;
    assign _3737 = _3716 ? _3736 : _3729;
    assign _3753 = _3713 ? _3752 : _3737;
    assign _3718 = _1914[7:7];
    assign _3717 = _1914[6:6];
    assign _3719 = _3717 | _3718;
    assign _3715 = _1914[5:5];
    assign _3714 = _1914[4:4];
    assign _3716 = _3714 | _3715;
    assign _3720 = _3716 | _3719;
    assign _3711 = _1914[3:3];
    assign _3710 = _1914[2:2];
    assign _3712 = _3710 | _3711;
    assign _3708 = _1914[1:1];
    assign _3707 = _1914[0:0];
    assign _3709 = _3707 | _3708;
    assign _3713 = _3709 | _3712;
    assign _3721 = _3713 | _3720;
    assign _3754 = _3721 ? _3753 : _729;
    assign _3491 = _3478 + _770;
    assign _3487 = _3478 == _2998;
    assign _3488 = ~ _3487;
    assign _3485 = f_changed[0:0];
    assign _3489 = _3485 & _3488;
    assign _3492 = _3489 ? _3491 : _3478;
    assign _3482 = f_changed[0:0];
    assign _3483 = ~ _3482;
    assign _3481 = f_chg_now[0:0];
    assign _3484 = _3481 & _3483;
    assign _3494 = _3484 ? _770 : _3492;
    assign _3475 = _1285 == _3233;
    assign _3480 = _3475 ? _729 : _3478;
    assign _3474 = _1285 == _2642;
    assign _3495 = _3474 ? _3494 : _3480;
    assign _93 = _3495;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3478 <= _729;
        else
            _3478 <= _93;
    end
    assign _3696 = f_watch[0:0];
    assign _3695 = f_changed[0:0];
    assign _3697 = _3695 & _3696;
    assign _3699 = _3697 ? _3478 : _729;
    assign _3513 = _3500 + _770;
    assign _3509 = _3500 == _2998;
    assign _3510 = ~ _3509;
    assign _3507 = f_changed[1:1];
    assign _3511 = _3507 & _3510;
    assign _3514 = _3511 ? _3513 : _3500;
    assign _3504 = f_changed[1:1];
    assign _3505 = ~ _3504;
    assign _3503 = f_chg_now[1:1];
    assign _3506 = _3503 & _3505;
    assign _3516 = _3506 ? _770 : _3514;
    assign _3497 = _1285 == _3233;
    assign _3502 = _3497 ? _729 : _3500;
    assign _3496 = _1285 == _2642;
    assign _3517 = _3496 ? _3516 : _3502;
    assign _94 = _3517;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3500 <= _729;
        else
            _3500 <= _94;
    end
    assign _3691 = f_watch[1:1];
    assign _3690 = f_changed[1:1];
    assign _3692 = _3690 & _3691;
    assign _3694 = _3692 ? _3500 : _729;
    assign _3700 = _3694 < _3699;
    assign _3701 = _3700 ? _3699 : _3694;
    assign _3535 = _3522 + _770;
    assign _3531 = _3522 == _2998;
    assign _3532 = ~ _3531;
    assign _3529 = f_changed[2:2];
    assign _3533 = _3529 & _3532;
    assign _3536 = _3533 ? _3535 : _3522;
    assign _3526 = f_changed[2:2];
    assign _3527 = ~ _3526;
    assign _3525 = f_chg_now[2:2];
    assign _3528 = _3525 & _3527;
    assign _3538 = _3528 ? _770 : _3536;
    assign _3519 = _1285 == _3233;
    assign _3524 = _3519 ? _729 : _3522;
    assign _3518 = _1285 == _2642;
    assign _3539 = _3518 ? _3538 : _3524;
    assign _95 = _3539;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3522 <= _729;
        else
            _3522 <= _95;
    end
    assign _3684 = f_watch[2:2];
    assign _3683 = f_changed[2:2];
    assign _3685 = _3683 & _3684;
    assign _3687 = _3685 ? _3522 : _729;
    assign _3557 = _3544 + _770;
    assign _3553 = _3544 == _2998;
    assign _3554 = ~ _3553;
    assign _3551 = f_changed[3:3];
    assign _3555 = _3551 & _3554;
    assign _3558 = _3555 ? _3557 : _3544;
    assign _3548 = f_changed[3:3];
    assign _3549 = ~ _3548;
    assign _3547 = f_chg_now[3:3];
    assign _3550 = _3547 & _3549;
    assign _3560 = _3550 ? _770 : _3558;
    assign _3541 = _1285 == _3233;
    assign _3546 = _3541 ? _729 : _3544;
    assign _3540 = _1285 == _2642;
    assign _3561 = _3540 ? _3560 : _3546;
    assign _96 = _3561;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3544 <= _729;
        else
            _3544 <= _96;
    end
    assign _3679 = f_watch[3:3];
    assign _3678 = f_changed[3:3];
    assign _3680 = _3678 & _3679;
    assign _3682 = _3680 ? _3544 : _729;
    assign _3688 = _3682 < _3687;
    assign _3689 = _3688 ? _3687 : _3682;
    assign _3702 = _3689 < _3701;
    assign _3703 = _3702 ? _3701 : _3689;
    assign _3579 = _3566 + _770;
    assign _3575 = _3566 == _2998;
    assign _3576 = ~ _3575;
    assign _3573 = f_changed[4:4];
    assign _3577 = _3573 & _3576;
    assign _3580 = _3577 ? _3579 : _3566;
    assign _3570 = f_changed[4:4];
    assign _3571 = ~ _3570;
    assign _3569 = f_chg_now[4:4];
    assign _3572 = _3569 & _3571;
    assign _3582 = _3572 ? _770 : _3580;
    assign _3563 = _1285 == _3233;
    assign _3568 = _3563 ? _729 : _3566;
    assign _3562 = _1285 == _2642;
    assign _3583 = _3562 ? _3582 : _3568;
    assign _97 = _3583;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3566 <= _729;
        else
            _3566 <= _97;
    end
    assign _3670 = f_watch[4:4];
    assign _3669 = f_changed[4:4];
    assign _3671 = _3669 & _3670;
    assign _3673 = _3671 ? _3566 : _729;
    assign _3601 = _3588 + _770;
    assign _3597 = _3588 == _2998;
    assign _3598 = ~ _3597;
    assign _3595 = f_changed[5:5];
    assign _3599 = _3595 & _3598;
    assign _3602 = _3599 ? _3601 : _3588;
    assign _3592 = f_changed[5:5];
    assign _3593 = ~ _3592;
    assign _3591 = f_chg_now[5:5];
    assign _3594 = _3591 & _3593;
    assign _3604 = _3594 ? _770 : _3602;
    assign _3585 = _1285 == _3233;
    assign _3590 = _3585 ? _729 : _3588;
    assign _3584 = _1285 == _2642;
    assign _3605 = _3584 ? _3604 : _3590;
    assign _98 = _3605;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3588 <= _729;
        else
            _3588 <= _98;
    end
    assign _3665 = f_watch[5:5];
    assign _3664 = f_changed[5:5];
    assign _3666 = _3664 & _3665;
    assign _3668 = _3666 ? _3588 : _729;
    assign _3674 = _3668 < _3673;
    assign _3675 = _3674 ? _3673 : _3668;
    assign _3623 = _3610 + _770;
    assign _3619 = _3610 == _2998;
    assign _3620 = ~ _3619;
    assign _3617 = f_changed[6:6];
    assign _3621 = _3617 & _3620;
    assign _3624 = _3621 ? _3623 : _3610;
    assign _3614 = f_changed[6:6];
    assign _3615 = ~ _3614;
    assign _3613 = f_chg_now[6:6];
    assign _3616 = _3613 & _3615;
    assign _3626 = _3616 ? _770 : _3624;
    assign _3607 = _1285 == _3233;
    assign _3612 = _3607 ? _729 : _3610;
    assign _3606 = _1285 == _2642;
    assign _3627 = _3606 ? _3626 : _3612;
    assign _99 = _3627;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3610 <= _729;
        else
            _3610 <= _99;
    end
    assign _3658 = f_watch[6:6];
    assign _3657 = f_changed[6:6];
    assign _3659 = _3657 & _3658;
    assign _3661 = _3659 ? _3610 : _729;
    assign _3645 = _3632 + _770;
    assign _3641 = _3632 == _2998;
    assign _3642 = ~ _3641;
    assign _3639 = f_changed[7:7];
    assign _3643 = _3639 & _3642;
    assign _3646 = _3643 ? _3645 : _3632;
    assign _3636 = f_changed[7:7];
    assign _3637 = ~ _3636;
    assign _3635 = f_chg_now[7:7];
    assign _3638 = _3635 & _3637;
    assign _3648 = _3638 ? _770 : _3646;
    assign _3629 = _1285 == _3233;
    assign _3634 = _3629 ? _729 : _3632;
    assign _3628 = _1285 == _2642;
    assign _3649 = _3628 ? _3648 : _3634;
    assign _100 = _3649;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3632 <= _729;
        else
            _3632 <= _100;
    end
    assign _3653 = f_watch[7:7];
    assign _3652 = f_changed[7:7];
    assign _3654 = _3652 & _3653;
    assign _3656 = _3654 ? _3632 : _729;
    assign _3662 = _3656 < _3661;
    assign _3663 = _3662 ? _3661 : _3656;
    assign _3676 = _3663 < _3675;
    assign _3677 = _3676 ? _3675 : _3663;
    assign _3704 = _3677 < _3703;
    assign _3705 = _3704 ? _3703 : _3677;
    assign _3706 = f_unexp_now ? _3705 : _729;
    assign _3755 = f_amb_now ? _3754 : _3706;
    assign _3650 = ts_reg[2:0];
    assign _3756 = _3650 < _3755;
    assign _3759 = _3756 ? ts_hi_m1 : _3757;
    assign _3761 = { _3759,
                     _3760 };
    assign _3762 = { _3761,
                     _1311,
                     _2701,
                     f_pins_s };
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3765 <= _3827;
        else
            _3765 <= _3762;
    end
    assign _101 = _3765;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3789 <= _3827;
        else
            if (_3788)
                _3789 <= _101;
    end
    assign _3782 = _3780 + _770;
    assign _3771 = 4'b0001;
    assign _3772 = _102 + _3771;
    assign _3770 = _102 - _3771;
    assign _3773 = _3286 ? _3772 : _3770;
    assign _2488 = 4'b1000;
    assign _2489 = _102 == _2488;
    assign _3285 = ~ _2489;
    assign _3286 = _313 & _3285;
    assign _3768 = _3286 ^ _3767;
    assign _3774 = _3768 ? _3773 : _102;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3777 <= _2605;
        else
            _3777 <= _3774;
    end
    assign _102 = _3777;
    assign _3172 = _102 == _2605;
    assign _3766 = ~ _3172;
    assign _104 = host_vlog_pop;
    assign _3767 = _104 & _3766;
    assign _3783 = _3767 ? _3782 : _3780;
    assign _105 = _3783;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3780 <= _729;
        else
            _3780 <= _105;
    end
    always @* begin
        case (_3780)
        0:
            _3832 = _3789;
        1:
            _3832 = _3795;
        2:
            _3832 = _3801;
        3:
            _3832 = _3807;
        4:
            _3832 = _3813;
        5:
            _3832 = _3819;
        6:
            _3832 = _3825;
        default:
            _3832 = _3831;
        endcase
    end
    assign _4044 = 5'b11111;
    assign _4045 = _108 == _4044;
    assign _4046 = _3838 & _4045;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4047 <= _496;
        else
            if (_4046)
                _4047 <= _316;
    end
    assign _4038 = 5'b11110;
    assign _4039 = _108 == _4038;
    assign _4040 = _3838 & _4039;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4041 <= _496;
        else
            if (_4040)
                _4041 <= _316;
    end
    assign _4032 = 5'b11101;
    assign _4033 = _108 == _4032;
    assign _4034 = _3838 & _4033;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4035 <= _496;
        else
            if (_4034)
                _4035 <= _316;
    end
    assign _4026 = 5'b11100;
    assign _4027 = _108 == _4026;
    assign _4028 = _3838 & _4027;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4029 <= _496;
        else
            if (_4028)
                _4029 <= _316;
    end
    assign _4020 = 5'b11011;
    assign _4021 = _108 == _4020;
    assign _4022 = _3838 & _4021;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4023 <= _496;
        else
            if (_4022)
                _4023 <= _316;
    end
    assign _4014 = 5'b11010;
    assign _4015 = _108 == _4014;
    assign _4016 = _3838 & _4015;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4017 <= _496;
        else
            if (_4016)
                _4017 <= _316;
    end
    assign _4008 = 5'b11001;
    assign _4009 = _108 == _4008;
    assign _4010 = _3838 & _4009;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4011 <= _496;
        else
            if (_4010)
                _4011 <= _316;
    end
    assign _4002 = 5'b11000;
    assign _4003 = _108 == _4002;
    assign _4004 = _3838 & _4003;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4005 <= _496;
        else
            if (_4004)
                _4005 <= _316;
    end
    assign _3996 = 5'b10111;
    assign _3997 = _108 == _3996;
    assign _3998 = _3838 & _3997;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3999 <= _496;
        else
            if (_3998)
                _3999 <= _316;
    end
    assign _3990 = 5'b10110;
    assign _3991 = _108 == _3990;
    assign _3992 = _3838 & _3991;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3993 <= _496;
        else
            if (_3992)
                _3993 <= _316;
    end
    assign _3984 = 5'b10101;
    assign _3985 = _108 == _3984;
    assign _3986 = _3838 & _3985;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3987 <= _496;
        else
            if (_3986)
                _3987 <= _316;
    end
    assign _3978 = 5'b10100;
    assign _3979 = _108 == _3978;
    assign _3980 = _3838 & _3979;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3981 <= _496;
        else
            if (_3980)
                _3981 <= _316;
    end
    assign _3972 = 5'b10011;
    assign _3973 = _108 == _3972;
    assign _3974 = _3838 & _3973;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3975 <= _496;
        else
            if (_3974)
                _3975 <= _316;
    end
    assign _3966 = 5'b10010;
    assign _3967 = _108 == _3966;
    assign _3968 = _3838 & _3967;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3969 <= _496;
        else
            if (_3968)
                _3969 <= _316;
    end
    assign _3960 = 5'b10001;
    assign _3961 = _108 == _3960;
    assign _3962 = _3838 & _3961;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3963 <= _496;
        else
            if (_3962)
                _3963 <= _316;
    end
    assign _3954 = 5'b10000;
    assign _3955 = _108 == _3954;
    assign _3956 = _3838 & _3955;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3957 <= _496;
        else
            if (_3956)
                _3957 <= _316;
    end
    assign _3948 = 5'b01111;
    assign _3949 = _108 == _3948;
    assign _3950 = _3838 & _3949;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3951 <= _496;
        else
            if (_3950)
                _3951 <= _316;
    end
    assign _3942 = 5'b01110;
    assign _3943 = _108 == _3942;
    assign _3944 = _3838 & _3943;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3945 <= _496;
        else
            if (_3944)
                _3945 <= _316;
    end
    assign _3936 = 5'b01101;
    assign _3937 = _108 == _3936;
    assign _3938 = _3838 & _3937;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3939 <= _496;
        else
            if (_3938)
                _3939 <= _316;
    end
    assign _3930 = 5'b01100;
    assign _3931 = _108 == _3930;
    assign _3932 = _3838 & _3931;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3933 <= _496;
        else
            if (_3932)
                _3933 <= _316;
    end
    assign _3924 = 5'b01011;
    assign _3925 = _108 == _3924;
    assign _3926 = _3838 & _3925;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3927 <= _496;
        else
            if (_3926)
                _3927 <= _316;
    end
    assign _3918 = 5'b01010;
    assign _3919 = _108 == _3918;
    assign _3920 = _3838 & _3919;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3921 <= _496;
        else
            if (_3920)
                _3921 <= _316;
    end
    assign _3912 = 5'b01001;
    assign _3913 = _108 == _3912;
    assign _3914 = _3838 & _3913;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3915 <= _496;
        else
            if (_3914)
                _3915 <= _316;
    end
    assign _3906 = 5'b01000;
    assign _3907 = _108 == _3906;
    assign _3908 = _3838 & _3907;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3909 <= _496;
        else
            if (_3908)
                _3909 <= _316;
    end
    assign _3900 = 5'b00111;
    assign _3901 = _108 == _3900;
    assign _3902 = _3838 & _3901;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3903 <= _496;
        else
            if (_3902)
                _3903 <= _316;
    end
    assign _3894 = 5'b00110;
    assign _3895 = _108 == _3894;
    assign _3896 = _3838 & _3895;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3897 <= _496;
        else
            if (_3896)
                _3897 <= _316;
    end
    assign _3888 = 5'b00101;
    assign _3889 = _108 == _3888;
    assign _3890 = _3838 & _3889;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3891 <= _496;
        else
            if (_3890)
                _3891 <= _316;
    end
    assign _3882 = 5'b00100;
    assign _3883 = _108 == _3882;
    assign _3884 = _3838 & _3883;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3885 <= _496;
        else
            if (_3884)
                _3885 <= _316;
    end
    assign _3876 = 5'b00011;
    assign _3877 = _108 == _3876;
    assign _3878 = _3838 & _3877;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3879 <= _496;
        else
            if (_3878)
                _3879 <= _316;
    end
    assign _3870 = 5'b00010;
    assign _3871 = _108 == _3870;
    assign _3872 = _3838 & _3871;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3873 <= _496;
        else
            if (_3872)
                _3873 <= _316;
    end
    assign _3865 = _108 == _3161;
    assign _3866 = _3838 & _3865;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3867 <= _496;
        else
            if (_3866)
                _3867 <= _316;
    end
    assign _3845 = f_rx_rc[4:0];
    assign _3846 = _3844 + _3845;
    assign _3840 = _108 + _3161;
    assign _3841 = _3838 ? _3840 : _108;
    assign _3847 = _314 ? _3846 : _3841;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3850 <= _3159;
        else
            _3850 <= _3847;
    end
    assign _108 = _3850;
    assign _3859 = _108 == _3159;
    assign _3860 = _3838 & _3859;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3861 <= _496;
        else
            if (_3860)
                _3861 <= _316;
    end
    assign _3854 = _3844 + _3161;
    assign _3855 = _3852 ? _3854 : _3844;
    assign _109 = _3855;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3844 <= _3159;
        else
            _3844 <= _109;
    end
    always @* begin
        case (_3844)
        0:
            _4048 = _3861;
        1:
            _4048 = _3867;
        2:
            _4048 = _3873;
        3:
            _4048 = _3879;
        4:
            _4048 = _3885;
        5:
            _4048 = _3891;
        6:
            _4048 = _3897;
        7:
            _4048 = _3903;
        8:
            _4048 = _3909;
        9:
            _4048 = _3915;
        10:
            _4048 = _3921;
        11:
            _4048 = _3927;
        12:
            _4048 = _3933;
        13:
            _4048 = _3939;
        14:
            _4048 = _3945;
        15:
            _4048 = _3951;
        16:
            _4048 = _3957;
        17:
            _4048 = _3963;
        18:
            _4048 = _3969;
        19:
            _4048 = _3975;
        20:
            _4048 = _3981;
        21:
            _4048 = _3987;
        22:
            _4048 = _3993;
        23:
            _4048 = _3999;
        24:
            _4048 = _4005;
        25:
            _4048 = _4011;
        26:
            _4048 = _4017;
        27:
            _4048 = _4023;
        28:
            _4048 = _4029;
        29:
            _4048 = _4035;
        30:
            _4048 = _4041;
        default:
            _4048 = _4047;
        endcase
    end
    assign _4049 = 32'b00000000000000000000000000000001;
    assign _4050 = ts_reg + _4049;
    assign _113 = _4050;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            ts_reg <= _2697;
        else
            ts_reg <= _113;
    end
    assign _2703 = 2'b00;
    assign _2699 = { _2682,
                     f_unexp_now };
    assign _2701 = f_amb_now ? _2703 : _2699;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2704 <= _2703;
        else
            _2704 <= _2701;
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2694 <= _2869;
        else
            _2694 <= f_viol_now;
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2707 <= _2703;
        else
            _2707 <= f_winner;
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2668 <= _2869;
        else
            _2668 <= _2426;
    end
    assign _4051 = _1423[60:60];
    assign _4052 = f_in_eval & _4051;
    assign _4053 = ~ _2958;
    assign _4125 = _126 & _2603;
    assign _4126 = ~ _4125;
    assign _4075 = _1430[23:16];
    assign _4074 = _1423[23:16];
    assign _4076 = _1313 ? _4075 : _4074;
    assign _4072 = _1908[86:79];
    assign _4071 = _1902[86:79];
    assign _4070 = _1896[86:79];
    assign _4069 = _1342[86:79];
    always @* begin
        case (f_winner)
        0:
            _4073 = _4069;
        1:
            _4073 = _4070;
        2:
            _4073 = _4071;
        default:
            _4073 = _4072;
        endcase
    end
    assign _4077 = f_entry_now ? _4076 : _4073;
    assign _4078 = _4077 & f_a_mask;
    assign _4067 = ~ f_a_mask;
    assign _4068 = f_poe & _4067;
    assign _4079 = _4068 | _4078;
    assign _4119 = _4079 | _4118;
    assign _4120 = _4057 ? _4119 : f_poe;
    assign _4122 = _463 ? _496 : _4120;
    assign _4124 = _2661 ? _496 : _4122;
    assign _123 = _4124;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_poe <= _496;
        else
            f_poe <= _123;
    end
    assign _4127 = f_poe & _4126;
    assign _126 = host_open_drain;
    assign _6806 = ~ _126;
    assign _2601 = f_lane1_out & _2595;
    assign _2600 = ~ f_lane1_out;
    assign _2598 = ~ f_lane0_out;
    assign _2599 = _2598 & _2595;
    assign _2597 = f_lane0_out & _2595;
    assign _2596 = ~ f_lane0_out;
    assign _2595 = f_pout[0:0];
    assign _2594 = _473[2:0];
    always @* begin
        case (_2594)
        0:
            _2602 = _2595;
        1:
            _2602 = f_lane0_out;
        2:
            _2602 = _2596;
        3:
            _2602 = _2597;
        4:
            _2602 = _2599;
        5:
            _2602 = f_lane1_out;
        6:
            _2602 = _2600;
        default:
            _2602 = _2601;
        endcase
    end
    assign _2592 = f_lane1_out & _2586;
    assign _2591 = ~ f_lane1_out;
    assign _2589 = ~ f_lane0_out;
    assign _2590 = _2589 & _2586;
    assign _2588 = f_lane0_out & _2586;
    assign _2587 = ~ f_lane0_out;
    assign _2586 = f_pout[1:1];
    assign _2585 = _473[5:3];
    always @* begin
        case (_2585)
        0:
            _2593 = _2586;
        1:
            _2593 = f_lane0_out;
        2:
            _2593 = _2587;
        3:
            _2593 = _2588;
        4:
            _2593 = _2590;
        5:
            _2593 = f_lane1_out;
        6:
            _2593 = _2591;
        default:
            _2593 = _2592;
        endcase
    end
    assign _2583 = f_lane1_out & _2577;
    assign _2582 = ~ f_lane1_out;
    assign _2580 = ~ f_lane0_out;
    assign _2581 = _2580 & _2577;
    assign _2579 = f_lane0_out & _2577;
    assign _2578 = ~ f_lane0_out;
    assign _2577 = f_pout[2:2];
    assign _2576 = _473[8:6];
    always @* begin
        case (_2576)
        0:
            _2584 = _2577;
        1:
            _2584 = f_lane0_out;
        2:
            _2584 = _2578;
        3:
            _2584 = _2579;
        4:
            _2584 = _2581;
        5:
            _2584 = f_lane1_out;
        6:
            _2584 = _2582;
        default:
            _2584 = _2583;
        endcase
    end
    assign _2574 = f_lane1_out & _2568;
    assign _2573 = ~ f_lane1_out;
    assign _2571 = ~ f_lane0_out;
    assign _2572 = _2571 & _2568;
    assign _2570 = f_lane0_out & _2568;
    assign _2569 = ~ f_lane0_out;
    assign _2568 = f_pout[3:3];
    assign _2567 = _473[11:9];
    always @* begin
        case (_2567)
        0:
            _2575 = _2568;
        1:
            _2575 = f_lane0_out;
        2:
            _2575 = _2569;
        3:
            _2575 = _2570;
        4:
            _2575 = _2572;
        5:
            _2575 = f_lane1_out;
        6:
            _2575 = _2573;
        default:
            _2575 = _2574;
        endcase
    end
    assign _2565 = f_lane1_out & _2559;
    assign _2564 = ~ f_lane1_out;
    assign _2562 = ~ f_lane0_out;
    assign _2563 = _2562 & _2559;
    assign _2561 = f_lane0_out & _2559;
    assign _2560 = ~ f_lane0_out;
    assign _2559 = f_pout[4:4];
    assign _2558 = _473[14:12];
    always @* begin
        case (_2558)
        0:
            _2566 = _2559;
        1:
            _2566 = f_lane0_out;
        2:
            _2566 = _2560;
        3:
            _2566 = _2561;
        4:
            _2566 = _2563;
        5:
            _2566 = f_lane1_out;
        6:
            _2566 = _2564;
        default:
            _2566 = _2565;
        endcase
    end
    assign _2556 = f_lane1_out & _2550;
    assign _2555 = ~ f_lane1_out;
    assign _2553 = ~ f_lane0_out;
    assign _2554 = _2553 & _2550;
    assign _2552 = f_lane0_out & _2550;
    assign _2551 = ~ f_lane0_out;
    assign _2550 = f_pout[5:5];
    assign _2549 = _473[17:15];
    always @* begin
        case (_2549)
        0:
            _2557 = _2550;
        1:
            _2557 = f_lane0_out;
        2:
            _2557 = _2551;
        3:
            _2557 = _2552;
        4:
            _2557 = _2554;
        5:
            _2557 = f_lane1_out;
        6:
            _2557 = _2555;
        default:
            _2557 = _2556;
        endcase
    end
    assign _2547 = f_lane1_out & _2541;
    assign _2546 = ~ f_lane1_out;
    assign _2544 = ~ f_lane0_out;
    assign _2545 = _2544 & _2541;
    assign _2543 = f_lane0_out & _2541;
    assign _2542 = ~ f_lane0_out;
    assign _2541 = f_pout[6:6];
    assign _2540 = _473[20:18];
    always @* begin
        case (_2540)
        0:
            _2548 = _2541;
        1:
            _2548 = f_lane0_out;
        2:
            _2548 = _2542;
        3:
            _2548 = _2543;
        4:
            _2548 = _2545;
        5:
            _2548 = f_lane1_out;
        6:
            _2548 = _2546;
        default:
            _2548 = _2547;
        endcase
    end
    assign _2538 = f_lane1_out & _2532;
    assign _2537 = ~ f_lane1_out;
    assign _2535 = ~ f_lane0_out;
    assign _2536 = _2535 & _2532;
    assign _2534 = f_lane0_out & _2532;
    assign _2533 = ~ f_lane0_out;
    assign _6797 = _6796[3:0];
    assign _6799 = { _6797,
                     _2605 };
    assign _6793 = _6792[5:0];
    assign _6795 = { _6793,
                     _2703 };
    assign _6789 = f_tx_sr[6:0];
    assign _6791 = { _6789,
                     _2869 };
    assign _6788 = f_w_tx_pin[0:0];
    assign _6792 = _6788 ? _6791 : f_tx_sr;
    assign _6787 = f_w_tx_pin[1:1];
    assign _6796 = _6787 ? _6795 : _6792;
    assign _6786 = f_w_tx_pin[2:2];
    assign _6800 = _6786 ? _6799 : _6796;
    assign _6801 = _6800 & _4118;
    assign _4114 = _4113[3:0];
    assign _4116 = { _4114,
                     _2605 };
    assign _4110 = _4109[5:0];
    assign _4112 = { _4110,
                     _2703 };
    assign _4106 = _4105[6:0];
    assign _4108 = { _4106,
                     _2869 };
    assign _4103 = 8'b00001111;
    assign _4102 = 8'b00000011;
    always @* begin
        case (_4100)
        0:
            _4105 = _1157;
        1:
            _4105 = _4102;
        2:
            _4105 = _4103;
        default:
            _4105 = _1153;
        endcase
    end
    assign _4095 = f_w_tx_pin[0:0];
    assign _4109 = _4095 ? _4108 : _4105;
    assign _4094 = f_w_tx_pin[1:1];
    assign _4113 = _4094 ? _4112 : _4109;
    assign _4093 = f_w_tx_pin[2:2];
    assign _4117 = _4093 ? _4116 : _4113;
    assign _4080 = ~ f_entry_now;
    assign f_a_tx_en = _4080 & _4085;
    assign _4118 = f_a_tx_en ? _4117 : _496;
    assign _6784 = ~ _4118;
    assign _6779 = _1430[15:8];
    assign _6778 = _1423[15:8];
    assign _6780 = _1313 ? _6779 : _6778;
    assign _6776 = _1908[78:71];
    assign _6775 = _1902[78:71];
    assign _6774 = _1896[78:71];
    assign _6773 = _1342[78:71];
    always @* begin
        case (f_winner)
        0:
            _6777 = _6773;
        1:
            _6777 = _6774;
        2:
            _6777 = _6775;
        default:
            _6777 = _6776;
        endcase
    end
    assign _6781 = f_entry_now ? _6780 : _6777;
    assign _6782 = _6781 & f_a_mask;
    assign _4064 = _1430[7:0];
    assign _4063 = _1423[7:0];
    assign _4065 = _1313 ? _4064 : _4063;
    assign _4061 = _1908[70:63];
    assign _4060 = _1902[70:63];
    assign _4059 = _1896[70:63];
    assign _4058 = _1342[70:63];
    always @* begin
        case (f_winner)
        0:
            _4062 = _4058;
        1:
            _4062 = _4059;
        2:
            _4062 = _4060;
        default:
            _4062 = _4061;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4065 : _4062;
    assign _6771 = ~ f_a_mask;
    assign _6772 = f_pout & _6771;
    assign _6783 = _6772 | _6782;
    assign _6785 = _6783 & _6784;
    assign _6802 = _6785 | _6801;
    assign _4055 = _1837 == _2703;
    assign f_drive = _4055 | _1839;
    assign _4057 = f_act_en & f_drive;
    assign _6803 = _4057 ? _6802 : f_pout;
    assign _2658 = { gnd,
                     _448 };
    assign _2659 = _2658 < _478;
    assign _2656 = { gnd,
                     _134 };
    assign _2657 = _2656 < _478;
    assign _2660 = _2657 & _2659;
    assign _128 = host_crc_expect;
    assign _6764 = 32'b11111111111111111111111111111111;
    assign _4242 = 32'b11101101101110001000001100100000;
    assign _4240 = _4234[31:1];
    assign _4241 = { _2869,
                     _4240 };
    assign _4243 = _4241 ^ _4242;
    assign _4237 = _4234[31:1];
    assign _4238 = { _2869,
                     _4237 };
    assign _4230 = _4224[31:1];
    assign _4231 = { _2869,
                     _4230 };
    assign _4233 = _4231 ^ _4242;
    assign _4227 = _4224[31:1];
    assign _4228 = { _2869,
                     _4227 };
    assign _4220 = _4214[31:1];
    assign _4221 = { _2869,
                     _4220 };
    assign _4223 = _4221 ^ _4242;
    assign _4217 = _4214[31:1];
    assign _4218 = { _2869,
                     _4217 };
    assign _4210 = _4204[31:1];
    assign _4211 = { _2869,
                     _4210 };
    assign _4213 = _4211 ^ _4242;
    assign _4207 = _4204[31:1];
    assign _4208 = { _2869,
                     _4207 };
    assign _4200 = _4194[31:1];
    assign _4201 = { _2869,
                     _4200 };
    assign _4203 = _4201 ^ _4242;
    assign _4197 = _4194[31:1];
    assign _4198 = { _2869,
                     _4197 };
    assign _4190 = _4184[31:1];
    assign _4191 = { _2869,
                     _4190 };
    assign _4193 = _4191 ^ _4242;
    assign _4187 = _4184[31:1];
    assign _4188 = { _2869,
                     _4187 };
    assign _4180 = _4174[31:1];
    assign _4181 = { _2869,
                     _4180 };
    assign _4183 = _4181 ^ _4242;
    assign _4177 = _4174[31:1];
    assign _4178 = { _2869,
                     _4177 };
    assign _4170 = _4164[31:1];
    assign _4171 = { _2869,
                     _4170 };
    assign _4173 = _4171 ^ _4242;
    assign _4167 = _4164[31:1];
    assign _4168 = { _2869,
                     _4167 };
    assign _4161 = _264[127:120];
    assign _4160 = _264[119:112];
    assign _4159 = _264[111:104];
    assign _4158 = _264[103:96];
    assign _4157 = _264[95:88];
    assign _4156 = _264[87:80];
    assign _4155 = _264[79:72];
    assign _4154 = _264[71:64];
    assign _4153 = _264[63:56];
    assign _4152 = _264[55:48];
    assign _4151 = _264[47:40];
    assign _4150 = _264[39:32];
    assign _4149 = _264[31:24];
    assign _4148 = _264[23:16];
    assign _4147 = _264[15:8];
    assign _4146 = _264[7:0];
    assign _4143 = f_sw_cnt[3:0];
    assign _4145 = _4143 - _3771;
    always @* begin
        case (_4145)
        0:
            _4162 = _4146;
        1:
            _4162 = _4147;
        2:
            _4162 = _4148;
        3:
            _4162 = _4149;
        4:
            _4162 = _4150;
        5:
            _4162 = _4151;
        6:
            _4162 = _4152;
        7:
            _4162 = _4153;
        8:
            _4162 = _4154;
        9:
            _4162 = _4155;
        10:
            _4162 = _4156;
        11:
            _4162 = _4157;
        12:
            _4162 = _4158;
        13:
            _4162 = _4159;
        14:
            _4162 = _4160;
        default:
            _4162 = _4161;
        endcase
    end
    assign _4142 = 24'b000000000000000000000000;
    assign _4163 = { _4142,
                     _4162 };
    assign _4140 = f_sw_cnt == _3203;
    assign _4141 = ~ _4140;
    assign _4245 = _4141 ? _4244 : _4135;
    assign _4135 = _4130 ? _6764 : _4133;
    assign _4246 = f_sweeping ? _4245 : _4135;
    assign _129 = _4246;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4133 <= _6764;
        else
            _4133 <= _129;
    end
    assign _4164 = _4133 ^ _4163;
    assign _4165 = _4164[0:0];
    assign _4174 = _4165 ? _4173 : _4168;
    assign _4175 = _4174[0:0];
    assign _4184 = _4175 ? _4183 : _4178;
    assign _4185 = _4184[0:0];
    assign _4194 = _4185 ? _4193 : _4188;
    assign _4195 = _4194[0:0];
    assign _4204 = _4195 ? _4203 : _4198;
    assign _4205 = _4204[0:0];
    assign _4214 = _4205 ? _4213 : _4208;
    assign _4215 = _4214[0:0];
    assign _4224 = _4215 ? _4223 : _4218;
    assign _4225 = _4224[0:0];
    assign _4234 = _4225 ? _4233 : _4228;
    assign _4235 = _4234[0:0];
    assign _4244 = _4235 ? _4243 : _4238;
    assign _6765 = _4244 ^ _6764;
    assign f_sw_match = _6765 == _128;
    assign _6767 = f_sw_last ? f_sw_match : _6763;
    assign _6769 = _6751 ? _2869 : _6767;
    assign _6758 = f_store_we | _131;
    assign _6759 = _6758 | f_spec_we;
    assign _6761 = _6759 ? _2869 : f_image_valid;
    assign _6763 = _4130 ? _2869 : _6761;
    assign f_sw_last = f_sw_cnt == _2990;
    assign _6754 = f_sw_last ? _2869 : _6747;
    assign _131 = host_crc_expect_we;
    assign _6748 = _470 | _436;
    assign _6749 = _6748 | _131;
    assign _6750 = _6749 | f_spec_we;
    assign _6751 = f_sweeping & _6750;
    assign _6756 = _6751 ? _2869 : _6754;
    assign _4129 = ~ f_sweeping;
    assign _6740 = f_entry_now ? _3233 : _1285;
    assign _6736 = _6665 ? _2642 : _1285;
    assign _6727 = f_policy == _2614;
    assign _6729 = _6727 ? _2703 : _1285;
    assign _6726 = f_policy == _3233;
    assign _6731 = _6726 ? _2642 : _6729;
    assign _6725 = f_policy == _2703;
    assign _6733 = _6725 ? _2703 : _6731;
    assign _6734 = f_viol_now ? _6733 : _1285;
    assign _2421 = f_chgmask3 & f_multi_eff;
    assign _2423 = _2421 == _496;
    assign _2414 = _2366 == _3185;
    assign _2409 = 16'b0000000000000000;
    assign _2410 = _2366 == _2409;
    assign _2411 = _2410 & _2391;
    assign _2408 = _2278 == _2362;
    assign _2412 = _2408 | _2411;
    assign _2415 = _2277 ? _2414 : _2412;
    assign _2405 = _1866[3:0];
    assign _2407 = _2405 == _2605;
    assign _2416 = _2407 | _2415;
    assign _2403 = _2366 == _3185;
    assign _2399 = _2366 == _2409;
    assign _2400 = _2399 & _2391;
    assign _2397 = _2278 == _2362;
    assign _2401 = _2397 | _2400;
    assign _2404 = _2277 ? _2403 : _2401;
    assign _2395 = _2346 == _3185;
    assign _2390 = { _3203,
                     f_adjage3 };
    assign _2391 = _2275 < _2390;
    assign _2385 = _2346 == _2409;
    assign _2392 = _2385 & _2391;
    assign _2383 = _2278 == _2343;
    assign _2393 = _2383 | _2392;
    assign _2396 = _2277 ? _2395 : _2393;
    assign _2382 = _1908[104:103];
    always @* begin
        case (_2382)
        0:
            _2417 = vdd;
        1:
            _2417 = _2396;
        2:
            _2417 = _2404;
        default:
            _2417 = _2416;
        endcase
    end
    assign _2381 = ~ _1839;
    assign _2418 = _2381 | _2417;
    assign _2366 = _1908[57:42];
    assign _2368 = _2366 == _3185;
    assign _2361 = 17'b00000000000000000;
    assign _2356 = _2288[73:58];
    assign _2354 = _264[73:58];
    assign _2353 = _1331[73:58];
    assign _2351 = f_beat_r == _732;
    assign _2352 = f_in_fetch & _2351;
    assign _2355 = _2352 ? _2354 : _2353;
    assign _2357 = _1392 ? _2356 : _2355;
    assign _2358 = { gnd,
                     _2357 };
    assign _2359 = _2358 + _2339;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2362 <= _2361;
        else
            _2362 <= _2359;
    end
    assign _2363 = _2362 < _2278;
    assign _2364 = ~ _2363;
    assign _2346 = _1908[41:26];
    assign _2348 = _2346 == _2409;
    assign _2292 = 14'b00000000000000;
    assign _2339 = { _2292,
                     _2338 };
    assign _2289 = _2288[57:42];
    assign _2283 = _264[57:42];
    assign _2282 = _1331[57:42];
    assign _2280 = f_beat_r == _732;
    assign _2281 = f_in_fetch & _2280;
    assign _2284 = _2281 ? _2283 : _2282;
    assign _2290 = _1392 ? _2289 : _2284;
    assign _2291 = { gnd,
                     _2290 };
    assign _2340 = _2291 + _2339;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2343 <= _2361;
        else
            _2343 <= _2340;
    end
    assign _2278 = { gnd,
                     _2275 };
    assign _2344 = _2278 < _2343;
    assign _2345 = ~ _2344;
    assign _2349 = _2345 | _2348;
    assign _2365 = _2349 & _2364;
    assign _2274 = _1908[25:24];
    always @* begin
        case (_2274)
        0:
            _2275 = f_clk0;
        1:
            _2275 = _1382;
        2:
            _2275 = _1385;
        default:
            _2275 = _1385;
        endcase
    end
    assign _2277 = _2275 == _3185;
    assign _2369 = _2277 ? _2368 : _2365;
    assign _2268 = f_changed_all & f_chgmask3;
    assign _2270 = _2268 == _496;
    assign _2271 = ~ _2270;
    assign _2267 = f_chgmask3 == _496;
    assign _2272 = _2267 | _2271;
    assign _2261 = _1908[7:0];
    assign _2259 = _1908[15:8];
    assign _2260 = f_pins_s ^ _2259;
    assign _2262 = _2260 & _2261;
    assign _2264 = _2262 == _496;
    assign _2265 = f_valid3 & _2264;
    assign _2273 = _2265 & _2272;
    assign _2370 = _2273 & _2369;
    assign _2380 = _2370 & _2379;
    assign _2419 = _2380 & _2418;
    assign _2420 = f_in_eval & _2419;
    assign _2424 = _2420 & _2423;
    assign f_fire3 = _2424 & _1923;
    assign _1888 = f_chgmask0 & f_multi_eff;
    assign _1890 = _1888 == _496;
    assign _1876 = _1757 == _3185;
    assign _1872 = _1757 == _2409;
    assign _1873 = _1872 & _1850;
    assign _1870 = _1389 == _1753;
    assign _1874 = _1870 | _1873;
    assign _1877 = _1388 ? _1876 : _1874;
    assign _1867 = _1866[3:0];
    assign _1869 = _1867 == _2605;
    assign _1878 = _1869 | _1877;
    assign _1862 = _1757 == _3185;
    assign _1858 = _1757 == _2409;
    assign _1859 = _1858 & _1850;
    assign _1856 = _1389 == _1753;
    assign _1860 = _1856 | _1859;
    assign _1863 = _1388 ? _1862 : _1860;
    assign _1854 = _1737 == _3185;
    assign _1849 = { _3203,
                     f_adjage0 };
    assign _1850 = _1386 < _1849;
    assign _1844 = _1737 == _2409;
    assign _1851 = _1844 & _1850;
    assign _1842 = _1389 == _1734;
    assign _1852 = _1842 | _1851;
    assign _1855 = _1388 ? _1854 : _1852;
    assign _1841 = _1342[104:103];
    always @* begin
        case (_1841)
        0:
            _1879 = vdd;
        1:
            _1879 = _1855;
        2:
            _1879 = _1863;
        default:
            _1879 = _1878;
        endcase
    end
    assign _1840 = ~ _1839;
    assign _1880 = _1840 | _1879;
    assign _1757 = _1342[57:42];
    assign _1759 = _1757 == _3185;
    assign _1747 = f_shadow0[121:106];
    assign _1745 = _264[121:106];
    assign _1744 = _1340[121:106];
    assign _1742 = f_beat_r == _770;
    assign _1743 = f_in_fetch & _1742;
    assign _1746 = _1743 ? _1745 : _1744;
    assign _1748 = _1392 ? _1747 : _1746;
    assign _1749 = { gnd,
                     _1748 };
    assign _1750 = _1749 + _1730;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1753 <= _2361;
        else
            _1753 <= _1750;
    end
    assign _1754 = _1753 < _1389;
    assign _1755 = ~ _1754;
    assign _1737 = _1342[41:26];
    assign _1739 = _1737 == _2409;
    assign _1730 = { _2292,
                     _1729 };
    assign _1402 = f_shadow0[105:90];
    assign _1397 = _264[105:90];
    assign _1396 = _1340[105:90];
    assign _1394 = f_beat_r == _770;
    assign _1395 = f_in_fetch & _1394;
    assign _1398 = _1395 ? _1397 : _1396;
    assign _1403 = _1392 ? _1402 : _1398;
    assign _1404 = { gnd,
                     _1403 };
    assign _1731 = _1404 + _1730;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1734 <= _2361;
        else
            _1734 <= _1731;
    end
    assign _1389 = { gnd,
                     _1386 };
    assign _1735 = _1389 < _1734;
    assign _1736 = ~ _1735;
    assign _1740 = _1736 | _1739;
    assign _1756 = _1740 & _1755;
    assign _1376 = _1342[25:24];
    always @* begin
        case (_1376)
        0:
            _1386 = f_clk0;
        1:
            _1386 = _1382;
        2:
            _1386 = _1385;
        default:
            _1386 = _1385;
        endcase
    end
    assign _1388 = _1386 == _3185;
    assign _1760 = _1388 ? _1759 : _1756;
    assign _1370 = f_changed_all & f_chgmask0;
    assign _1372 = _1370 == _496;
    assign _1373 = ~ _1372;
    assign _1356 = f_chgmask0 == _496;
    assign _1374 = _1356 | _1373;
    assign _1349 = _1342[7:0];
    assign _1347 = _1342[15:8];
    assign _1348 = f_pins_s ^ _1347;
    assign _1350 = _1348 & _1349;
    assign _1352 = _1350 == _496;
    assign _1330 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6715 = f_beat_r == _732;
    assign _6716 = _6715 ? _264 : _1331;
    assign _6707 = f_beat_r + _770;
    assign _6709 = _1313 ? _729 : _6707;
    assign _6703 = _6665 ? _729 : f_beat_r;
    assign _6698 = f_policy == _3233;
    assign _6700 = _6698 ? _729 : f_beat_r;
    assign _2685 = f_changed_all & f_watch;
    assign _2687 = _2685 == _496;
    assign _2688 = ~ _2687;
    assign _2683 = ~ _2426;
    assign _2684 = f_in_eval & _2683;
    assign f_unexp_now = _2684 & _2688;
    assign _4250 = ~ f_amb_now;
    assign _4251 = _2682 & _4250;
    assign _4253 = _4251 ? _2922 : _4249;
    assign _4254 = _2426 ? _4249 : _4253;
    assign _4249 = f_act_en ? _2869 : _2680;
    assign _4247 = _1285 == _3233;
    assign _4255 = _4247 ? _4254 : _4249;
    assign _132 = _4255;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2680 <= _2869;
        else
            _2680 <= _132;
    end
    assign _2681 = ~ _2680;
    assign _6692 = { _3203,
                     _4305 };
    assign _6688 = _1428 & f_tick;
    assign _6687 = 15'b000000000000000;
    assign _6689 = { _6687,
                     _6688 };
    assign _6684 = 16'b0000000000000001;
    assign _6685 = f_clk0 + _6684;
    assign _6681 = f_clk0 == _3185;
    assign _6682 = ~ _6681;
    assign _6683 = f_tick & _6682;
    assign _6686 = _6683 ? _6685 : f_clk0;
    assign _6678 = f_ent_rst[0:0];
    assign _6679 = f_pre_fix & _6678;
    assign _6690 = _6679 ? _6689 : _6686;
    assign _6676 = f_a_rst[0:0];
    assign _1319 = f_pf_got == _3004;
    assign _1323 = _1319 & f_pf_infl;
    assign _1317 = f_pf_got[2:2];
    assign _1324 = _1317 | _1323;
    assign _1312 = f_pf_loc == _1311;
    assign _4445 = _4444 == f_pf_loc;
    assign _4446 = ~ _4445;
    assign _4422 = ~ f_pf_on;
    assign _4447 = _4422 | _4446;
    assign _1310 = 6'b000000;
    assign _134 = host_start_loc;
    assign _2253 = f_chgmask2 & f_multi_eff;
    assign _2255 = _2253 == _496;
    assign _2246 = _2198 == _3185;
    assign _2242 = _2198 == _2409;
    assign _2243 = _2242 & _2223;
    assign _2240 = _2111 == _2194;
    assign _2244 = _2240 | _2243;
    assign _2247 = _2110 ? _2246 : _2244;
    assign _2237 = _1866[3:0];
    assign _2239 = _2237 == _2605;
    assign _2248 = _2239 | _2247;
    assign _2235 = _2198 == _3185;
    assign _2231 = _2198 == _2409;
    assign _2232 = _2231 & _2223;
    assign _2229 = _2111 == _2194;
    assign _2233 = _2229 | _2232;
    assign _2236 = _2110 ? _2235 : _2233;
    assign _2227 = _2178 == _3185;
    assign _2222 = { _3203,
                     f_adjage2 };
    assign _2223 = _2108 < _2222;
    assign _2217 = _2178 == _2409;
    assign _2224 = _2217 & _2223;
    assign _2215 = _2111 == _2175;
    assign _2225 = _2215 | _2224;
    assign _2228 = _2110 ? _2227 : _2225;
    assign _2214 = _1902[104:103];
    always @* begin
        case (_2214)
        0:
            _2249 = vdd;
        1:
            _2249 = _2228;
        2:
            _2249 = _2236;
        default:
            _2249 = _2248;
        endcase
    end
    assign _2213 = ~ _1839;
    assign _2250 = _2213 | _2249;
    assign _2198 = _1902[57:42];
    assign _2200 = _2198 == _3185;
    assign _2188 = f_shadow2[89:74];
    assign _2186 = _264[89:74];
    assign _2185 = _1334[89:74];
    assign _2183 = f_beat_r == _3004;
    assign _2184 = f_in_fetch & _2183;
    assign _2187 = _2184 ? _2186 : _2185;
    assign _2189 = _1392 ? _2188 : _2187;
    assign _2190 = { gnd,
                     _2189 };
    assign _2191 = _2190 + _2171;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2194 <= _2361;
        else
            _2194 <= _2191;
    end
    assign _2195 = _2194 < _2111;
    assign _2196 = ~ _2195;
    assign _2178 = _1902[41:26];
    assign _2180 = _2178 == _2409;
    assign _2171 = { _2292,
                     _2170 };
    assign _2121 = f_shadow2[73:58];
    assign _2116 = _264[73:58];
    assign _2115 = _1334[73:58];
    assign _2113 = f_beat_r == _3004;
    assign _2114 = f_in_fetch & _2113;
    assign _2117 = _2114 ? _2116 : _2115;
    assign _2122 = _1392 ? _2121 : _2117;
    assign _2123 = { gnd,
                     _2122 };
    assign _2172 = _2123 + _2171;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2175 <= _2361;
        else
            _2175 <= _2172;
    end
    assign _2111 = { gnd,
                     _2108 };
    assign _2176 = _2111 < _2175;
    assign _2177 = ~ _2176;
    assign _2181 = _2177 | _2180;
    assign _2197 = _2181 & _2196;
    assign _2107 = _1902[25:24];
    always @* begin
        case (_2107)
        0:
            _2108 = f_clk0;
        1:
            _2108 = _1382;
        2:
            _2108 = _1385;
        default:
            _2108 = _1385;
        endcase
    end
    assign _2110 = _2108 == _3185;
    assign _2201 = _2110 ? _2200 : _2197;
    assign _2101 = f_changed_all & f_chgmask2;
    assign _2103 = _2101 == _496;
    assign _2104 = ~ _2103;
    assign _2100 = f_chgmask2 == _496;
    assign _2105 = _2100 | _2104;
    assign _2094 = _1902[7:0];
    assign _2092 = _1902[15:8];
    assign _2093 = f_pins_s ^ _2092;
    assign _2095 = _2093 & _2094;
    assign _2097 = _2095 == _496;
    assign _2098 = f_valid2 & _2097;
    assign _2106 = _2098 & _2105;
    assign _2202 = _2106 & _2201;
    assign _2212 = _2202 & _2211;
    assign _2251 = _2212 & _2250;
    assign _2252 = f_in_eval & _2251;
    assign _2256 = _2252 & _2255;
    assign f_fire2 = _2256 & _1923;
    assign _2430 = f_fire2 ? _3233 : _2614;
    assign _1922 = f_policy == _2642;
    assign _1912 = f_valid3 ? f_chgmask3 : _496;
    assign _1906 = f_valid2 ? f_chgmask2 : _496;
    assign _1900 = f_valid1 ? f_chgmask1 : _496;
    assign _1894 = f_valid0 ? f_chgmask0 : _496;
    assign _1895 = f_watch | _1894;
    assign _1901 = _1895 | _1900;
    assign _1907 = _1901 | _1906;
    assign f_relevant = _1907 | _1912;
    assign _1914 = f_multi_eff & f_relevant;
    assign _1916 = _1914 == _496;
    assign _1917 = ~ _1916;
    assign f_amb_now = f_in_eval & _1917;
    assign _1919 = ~ f_amb_now;
    assign _1923 = _1919 | _1922;
    assign _1886 = f_changed & f_chg_now;
    assign _4260 = f_changed & f_chg_now;
    assign _4261 = _1885 | _4260;
    assign _4257 = _1285 == _3233;
    assign _4259 = _4257 ? _496 : _1885;
    assign _4256 = _1285 == _2642;
    assign _4262 = _4256 ? _4261 : _4259;
    assign _4264 = _2661 ? _496 : _4262;
    assign _135 = _4264;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1885 <= _496;
        else
            _1885 <= _135;
    end
    assign f_multi_eff = _1885 | _1886;
    assign _2086 = f_chgmask1 & f_multi_eff;
    assign _2088 = _2086 == _496;
    assign _2079 = _2031 == _3185;
    assign _2075 = _2031 == _2409;
    assign _2076 = _2075 & _2056;
    assign _2073 = _1944 == _2027;
    assign _2077 = _2073 | _2076;
    assign _2080 = _1943 ? _2079 : _2077;
    assign _1864 = 16'b1010110011100001;
    assign _4269 = _1866[10:10];
    assign _4268 = _1866[12:12];
    assign _4270 = _4268 ^ _4269;
    assign _4267 = _1866[13:13];
    assign _4271 = _4267 ^ _4270;
    assign _4266 = _1866[15:15];
    assign _4272 = _4266 ^ _4271;
    assign _4265 = _1866[14:0];
    assign _4273 = { _4265,
                     _4272 };
    assign _136 = _4273;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1866 <= _1864;
        else
            _1866 <= _136;
    end
    assign _2070 = _1866[3:0];
    assign _2072 = _2070 == _2605;
    assign _2081 = _2072 | _2080;
    assign _2068 = _2031 == _3185;
    assign _2064 = _2031 == _2409;
    assign _2065 = _2064 & _2056;
    assign _2062 = _1944 == _2027;
    assign _2066 = _2062 | _2065;
    assign _2069 = _1943 ? _2068 : _2066;
    assign _2060 = _2011 == _3185;
    assign _2055 = { _3203,
                     f_adjage1 };
    assign _2056 = _1941 < _2055;
    assign _2050 = _2011 == _2409;
    assign _2057 = _2050 & _2056;
    assign _2048 = _1944 == _2008;
    assign _2058 = _2048 | _2057;
    assign _2061 = _1943 ? _2060 : _2058;
    assign _2047 = _1896[104:103];
    always @* begin
        case (_2047)
        0:
            _2082 = vdd;
        1:
            _2082 = _2061;
        2:
            _2082 = _2069;
        default:
            _2082 = _2081;
        endcase
    end
    assign _138 = host_role;
    assign _4274 = _2661 ? _138 : _1837;
    assign _139 = _4274;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1837 <= _2703;
        else
            _1837 <= _139;
    end
    assign _1839 = _1837 == _3233;
    assign _2046 = ~ _1839;
    assign _2083 = _2046 | _2082;
    assign _2031 = _1896[57:42];
    assign _2033 = _2031 == _3185;
    assign _2021 = f_shadow1[105:90];
    assign _2019 = _264[105:90];
    assign _2018 = _1337[105:90];
    assign _2016 = f_beat_r == _731;
    assign _2017 = f_in_fetch & _2016;
    assign _2020 = _2017 ? _2019 : _2018;
    assign _2022 = _1392 ? _2021 : _2020;
    assign _2023 = { gnd,
                     _2022 };
    assign _2024 = _2023 + _2004;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2027 <= _2361;
        else
            _2027 <= _2024;
    end
    assign _2028 = _2027 < _1944;
    assign _2029 = ~ _2028;
    assign _2011 = _1896[41:26];
    assign _2013 = _2011 == _2409;
    assign _2004 = { _2292,
                     _2003 };
    assign _1954 = f_shadow1[89:74];
    assign _1949 = _264[89:74];
    assign _1948 = _1337[89:74];
    assign _1946 = f_beat_r == _731;
    assign _1947 = f_in_fetch & _1946;
    assign _1950 = _1947 ? _1949 : _1948;
    assign _1955 = _1392 ? _1954 : _1950;
    assign _1956 = { gnd,
                     _1955 };
    assign _2005 = _1956 + _2004;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _2008 <= _2361;
        else
            _2008 <= _2005;
    end
    assign _1944 = { gnd,
                     _1941 };
    assign _2009 = _1944 < _2008;
    assign _2010 = ~ _2009;
    assign _2014 = _2010 | _2013;
    assign _2030 = _2014 & _2029;
    assign _4306 = { _3203,
                     _4305 };
    assign _4299 = _1428 & f_tick;
    assign _4300 = { _6687,
                     _4299 };
    assign _4296 = _1385 + _6684;
    assign _4292 = _1385 == _3185;
    assign _4293 = ~ _4292;
    assign _4294 = f_tick & _4293;
    assign _4297 = _4294 ? _4296 : _1385;
    assign _4289 = f_ent_rst[2:2];
    assign _4290 = f_pre_fix & _4289;
    assign _4301 = _4290 ? _4300 : _4297;
    assign _4284 = f_a_rst[2:2];
    assign _4285 = f_act_en & _4284;
    assign _4307 = _4285 ? _4306 : _4301;
    assign _4309 = _2661 ? _2409 : _4307;
    assign _140 = _4309;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1385 <= _2409;
        else
            _1385 <= _140;
    end
    assign _2330 = _2300[0:0];
    assign _2332 = _2330 ? _1722 : _729;
    assign _2327 = _2300[1:1];
    assign _2329 = _2327 ? _1688 : _729;
    assign _2333 = _2329 < _2332;
    assign _2334 = _2333 ? _2332 : _2329;
    assign _2322 = _2300[2:2];
    assign _2324 = _2322 ? _1652 : _729;
    assign _2319 = _2300[3:3];
    assign _2321 = _2319 ? _1618 : _729;
    assign _2325 = _2321 < _2324;
    assign _2326 = _2325 ? _2324 : _2321;
    assign _2335 = _2326 < _2334;
    assign _2336 = _2335 ? _2334 : _2326;
    assign _2312 = _2300[4:4];
    assign _2314 = _2312 ? _1580 : _729;
    assign _2309 = _2300[5:5];
    assign _2311 = _2309 ? _1546 : _729;
    assign _2315 = _2311 < _2314;
    assign _2316 = _2315 ? _2314 : _2311;
    assign _2304 = _2300[6:6];
    assign _2306 = _2304 ? _1510 : _729;
    assign _4310 = f_pf_got[1:0];
    assign _4312 = _4310 == _2614;
    assign _4313 = f_pf_infl & _4312;
    assign _4314 = _4313 ? _264 : f_shadow3;
    assign _141 = _4314;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_shadow3 <= _1330;
        else
            f_shadow3 <= _141;
    end
    assign _2288 = f_pf_infl ? _264 : f_shadow3;
    assign _2299 = _2288[39:32];
    assign _2297 = _264[39:32];
    assign _2296 = _1331[39:32];
    assign _2294 = f_beat_r == _732;
    assign _2295 = f_in_fetch & _2294;
    assign _2298 = _2295 ? _2297 : _2296;
    assign _2300 = _1392 ? _2299 : _2298;
    assign _2301 = _2300[7:7];
    assign _2303 = _2301 ? _1476 : _729;
    assign _2307 = _2303 < _2306;
    assign _2308 = _2307 ? _2306 : _2303;
    assign _2317 = _2308 < _2316;
    assign _2318 = _2317 ? _2316 : _2308;
    assign _2337 = _2318 < _2336;
    assign _2338 = _2337 ? _2336 : _2318;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_adjage3 <= _729;
        else
            f_adjage3 <= _2338;
    end
    assign _2162 = _2132[0:0];
    assign _2164 = _2162 ? _1722 : _729;
    assign _2159 = _2132[1:1];
    assign _2161 = _2159 ? _1688 : _729;
    assign _2165 = _2161 < _2164;
    assign _2166 = _2165 ? _2164 : _2161;
    assign _2154 = _2132[2:2];
    assign _2156 = _2154 ? _1652 : _729;
    assign _2151 = _2132[3:3];
    assign _2153 = _2151 ? _1618 : _729;
    assign _2157 = _2153 < _2156;
    assign _2158 = _2157 ? _2156 : _2153;
    assign _2167 = _2158 < _2166;
    assign _2168 = _2167 ? _2166 : _2158;
    assign _2144 = _2132[4:4];
    assign _2146 = _2144 ? _1580 : _729;
    assign _2141 = _2132[5:5];
    assign _2143 = _2141 ? _1546 : _729;
    assign _2147 = _2143 < _2146;
    assign _2148 = _2147 ? _2146 : _2143;
    assign _2136 = _2132[6:6];
    assign _2138 = _2136 ? _1510 : _729;
    assign _2131 = f_shadow2[55:48];
    assign _2129 = _264[55:48];
    assign _4315 = f_pf_got[1:0];
    assign _4317 = _4315 == _3233;
    assign _4318 = f_pf_infl & _4317;
    assign _4319 = _4318 ? _264 : f_shadow2;
    assign _142 = _4319;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_shadow2 <= _1330;
        else
            f_shadow2 <= _142;
    end
    assign _4322 = f_beat_r == _3004;
    assign _4323 = _4322 ? _264 : _1334;
    assign _4324 = _1392 ? f_shadow2 : _4323;
    assign _4320 = _1285 == _2642;
    assign _4325 = _4320 ? _4324 : _1334;
    assign _143 = _4325;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1334 <= _1330;
        else
            _1334 <= _143;
    end
    assign _2128 = _1334[55:48];
    assign _2126 = f_beat_r == _3004;
    assign _2127 = f_in_fetch & _2126;
    assign _2130 = _2127 ? _2129 : _2128;
    assign _2132 = _1392 ? _2131 : _2130;
    assign _2133 = _2132[7:7];
    assign _2135 = _2133 ? _1476 : _729;
    assign _2139 = _2135 < _2138;
    assign _2140 = _2139 ? _2138 : _2135;
    assign _2149 = _2140 < _2148;
    assign _2150 = _2149 ? _2148 : _2140;
    assign _2169 = _2150 < _2168;
    assign _2170 = _2169 ? _2168 : _2150;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_adjage2 <= _729;
        else
            f_adjage2 <= _2170;
    end
    assign _1995 = _1965[0:0];
    assign _1997 = _1995 ? _1722 : _729;
    assign _1992 = _1965[1:1];
    assign _1994 = _1992 ? _1688 : _729;
    assign _1998 = _1994 < _1997;
    assign _1999 = _1998 ? _1997 : _1994;
    assign _1987 = _1965[2:2];
    assign _1989 = _1987 ? _1652 : _729;
    assign _1984 = _1965[3:3];
    assign _1986 = _1984 ? _1618 : _729;
    assign _1990 = _1986 < _1989;
    assign _1991 = _1990 ? _1989 : _1986;
    assign _2000 = _1991 < _1999;
    assign _2001 = _2000 ? _1999 : _1991;
    assign _1977 = _1965[4:4];
    assign _1979 = _1977 ? _1580 : _729;
    assign _1974 = _1965[5:5];
    assign _1976 = _1974 ? _1546 : _729;
    assign _1980 = _1976 < _1979;
    assign _1981 = _1980 ? _1979 : _1976;
    assign _1969 = _1965[6:6];
    assign _1971 = _1969 ? _1510 : _729;
    assign _1964 = f_shadow1[71:64];
    assign _1962 = _264[71:64];
    assign _4326 = f_pf_got[1:0];
    assign _4328 = _4326 == _2642;
    assign _4329 = f_pf_infl & _4328;
    assign _4330 = _4329 ? _264 : f_shadow1;
    assign _144 = _4330;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_shadow1 <= _1330;
        else
            f_shadow1 <= _144;
    end
    assign _4333 = f_beat_r == _731;
    assign _4334 = _4333 ? _264 : _1337;
    assign _4335 = _1392 ? f_shadow1 : _4334;
    assign _4331 = _1285 == _2642;
    assign _4336 = _4331 ? _4335 : _1337;
    assign _145 = _4336;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1337 <= _1330;
        else
            _1337 <= _145;
    end
    assign _1961 = _1337[71:64];
    assign _1959 = f_beat_r == _731;
    assign _1960 = f_in_fetch & _1959;
    assign _1963 = _1960 ? _1962 : _1961;
    assign _1965 = _1392 ? _1964 : _1963;
    assign _1966 = _1965[7:7];
    assign _1968 = _1966 ? _1476 : _729;
    assign _1972 = _1968 < _1971;
    assign _1973 = _1972 ? _1971 : _1968;
    assign _1982 = _1973 < _1981;
    assign _1983 = _1982 ? _1981 : _1973;
    assign _2002 = _1983 < _2001;
    assign _2003 = _2002 ? _2001 : _1983;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_adjage1 <= _729;
        else
            f_adjage1 <= _2003;
    end
    assign _1719 = _1428 & f_tick;
    assign _1720 = { _2703,
                     _1719 };
    assign _1716 = { _2703,
                     f_tick };
    assign _1713 = f_tage0 + _770;
    assign _4338 = _1285 == _3233;
    assign _4340 = _4338 ? _729 : f_tage0;
    assign _4337 = _1285 == _2642;
    assign _4341 = _4337 ? _1721 : _4340;
    assign _146 = _4341;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage0 <= _729;
        else
            f_tage0 <= _146;
    end
    assign _1708 = f_tage0 == _2998;
    assign _1709 = ~ _1708;
    assign _1703 = f_changed[0:0];
    assign _1710 = _1703 & _1709;
    assign _1711 = _1710 & f_tick;
    assign _1714 = _1711 ? _1713 : f_tage0;
    assign _1700 = f_changed[0:0];
    assign _1701 = ~ _1700;
    assign _1699 = f_chg_now[0:0];
    assign _1702 = _1699 & _1701;
    assign _1717 = _1702 ? _1716 : _1714;
    assign _1696 = f_changed[0:0];
    assign _1695 = f_chg_now[0:0];
    assign _1697 = _1695 | _1696;
    assign _1698 = f_pre_fix & _1697;
    assign _1721 = _1698 ? _1720 : _1717;
    assign _1692 = f_changed_all[0:0];
    assign _1693 = f_in_fetch & _1692;
    assign _1722 = _1693 ? _1721 : _729;
    assign _1690 = _1413[0:0];
    assign _1723 = _1690 ? _1722 : _729;
    assign _1685 = _1428 & f_tick;
    assign _1686 = { _2703,
                     _1685 };
    assign _1682 = { _2703,
                     f_tick };
    assign _1679 = f_tage1 + _770;
    assign _4343 = _1285 == _3233;
    assign _4345 = _4343 ? _729 : f_tage1;
    assign _4342 = _1285 == _2642;
    assign _4346 = _4342 ? _1687 : _4345;
    assign _147 = _4346;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage1 <= _729;
        else
            f_tage1 <= _147;
    end
    assign _1674 = f_tage1 == _2998;
    assign _1675 = ~ _1674;
    assign _1669 = f_changed[1:1];
    assign _1676 = _1669 & _1675;
    assign _1677 = _1676 & f_tick;
    assign _1680 = _1677 ? _1679 : f_tage1;
    assign _1666 = f_changed[1:1];
    assign _1667 = ~ _1666;
    assign _1665 = f_chg_now[1:1];
    assign _1668 = _1665 & _1667;
    assign _1683 = _1668 ? _1682 : _1680;
    assign _1662 = f_changed[1:1];
    assign _1661 = f_chg_now[1:1];
    assign _1663 = _1661 | _1662;
    assign _1664 = f_pre_fix & _1663;
    assign _1687 = _1664 ? _1686 : _1683;
    assign _1658 = f_changed_all[1:1];
    assign _1659 = f_in_fetch & _1658;
    assign _1688 = _1659 ? _1687 : _729;
    assign _1656 = _1413[1:1];
    assign _1689 = _1656 ? _1688 : _729;
    assign _1724 = _1689 < _1723;
    assign _1725 = _1724 ? _1723 : _1689;
    assign _1649 = _1428 & f_tick;
    assign _1650 = { _2703,
                     _1649 };
    assign _1646 = { _2703,
                     f_tick };
    assign _1643 = f_tage2 + _770;
    assign _4348 = _1285 == _3233;
    assign _4350 = _4348 ? _729 : f_tage2;
    assign _4347 = _1285 == _2642;
    assign _4351 = _4347 ? _1651 : _4350;
    assign _148 = _4351;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage2 <= _729;
        else
            f_tage2 <= _148;
    end
    assign _1638 = f_tage2 == _2998;
    assign _1639 = ~ _1638;
    assign _1633 = f_changed[2:2];
    assign _1640 = _1633 & _1639;
    assign _1641 = _1640 & f_tick;
    assign _1644 = _1641 ? _1643 : f_tage2;
    assign _1630 = f_changed[2:2];
    assign _1631 = ~ _1630;
    assign _1629 = f_chg_now[2:2];
    assign _1632 = _1629 & _1631;
    assign _1647 = _1632 ? _1646 : _1644;
    assign _1626 = f_changed[2:2];
    assign _1625 = f_chg_now[2:2];
    assign _1627 = _1625 | _1626;
    assign _1628 = f_pre_fix & _1627;
    assign _1651 = _1628 ? _1650 : _1647;
    assign _1622 = f_changed_all[2:2];
    assign _1623 = f_in_fetch & _1622;
    assign _1652 = _1623 ? _1651 : _729;
    assign _1620 = _1413[2:2];
    assign _1653 = _1620 ? _1652 : _729;
    assign _1615 = _1428 & f_tick;
    assign _1616 = { _2703,
                     _1615 };
    assign _1612 = { _2703,
                     f_tick };
    assign _1609 = f_tage3 + _770;
    assign _4353 = _1285 == _3233;
    assign _4355 = _4353 ? _729 : f_tage3;
    assign _4352 = _1285 == _2642;
    assign _4356 = _4352 ? _1617 : _4355;
    assign _149 = _4356;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage3 <= _729;
        else
            f_tage3 <= _149;
    end
    assign _1604 = f_tage3 == _2998;
    assign _1605 = ~ _1604;
    assign _1599 = f_changed[3:3];
    assign _1606 = _1599 & _1605;
    assign _1607 = _1606 & f_tick;
    assign _1610 = _1607 ? _1609 : f_tage3;
    assign _1596 = f_changed[3:3];
    assign _1597 = ~ _1596;
    assign _1595 = f_chg_now[3:3];
    assign _1598 = _1595 & _1597;
    assign _1613 = _1598 ? _1612 : _1610;
    assign _1592 = f_changed[3:3];
    assign _1591 = f_chg_now[3:3];
    assign _1593 = _1591 | _1592;
    assign _1594 = f_pre_fix & _1593;
    assign _1617 = _1594 ? _1616 : _1613;
    assign _1588 = f_changed_all[3:3];
    assign _1589 = f_in_fetch & _1588;
    assign _1618 = _1589 ? _1617 : _729;
    assign _1586 = _1413[3:3];
    assign _1619 = _1586 ? _1618 : _729;
    assign _1654 = _1619 < _1653;
    assign _1655 = _1654 ? _1653 : _1619;
    assign _1726 = _1655 < _1725;
    assign _1727 = _1726 ? _1725 : _1655;
    assign _1577 = _1428 & f_tick;
    assign _1578 = { _2703,
                     _1577 };
    assign _1574 = { _2703,
                     f_tick };
    assign _1571 = f_tage4 + _770;
    assign _4358 = _1285 == _3233;
    assign _4360 = _4358 ? _729 : f_tage4;
    assign _4357 = _1285 == _2642;
    assign _4361 = _4357 ? _1579 : _4360;
    assign _150 = _4361;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage4 <= _729;
        else
            f_tage4 <= _150;
    end
    assign _1566 = f_tage4 == _2998;
    assign _1567 = ~ _1566;
    assign _1561 = f_changed[4:4];
    assign _1568 = _1561 & _1567;
    assign _1569 = _1568 & f_tick;
    assign _1572 = _1569 ? _1571 : f_tage4;
    assign _1558 = f_changed[4:4];
    assign _1559 = ~ _1558;
    assign _1557 = f_chg_now[4:4];
    assign _1560 = _1557 & _1559;
    assign _1575 = _1560 ? _1574 : _1572;
    assign _1554 = f_changed[4:4];
    assign _1553 = f_chg_now[4:4];
    assign _1555 = _1553 | _1554;
    assign _1556 = f_pre_fix & _1555;
    assign _1579 = _1556 ? _1578 : _1575;
    assign _1550 = f_changed_all[4:4];
    assign _1551 = f_in_fetch & _1550;
    assign _1580 = _1551 ? _1579 : _729;
    assign _1548 = _1413[4:4];
    assign _1581 = _1548 ? _1580 : _729;
    assign _1543 = _1428 & f_tick;
    assign _1544 = { _2703,
                     _1543 };
    assign _1540 = { _2703,
                     f_tick };
    assign _1537 = f_tage5 + _770;
    assign _4363 = _1285 == _3233;
    assign _4365 = _4363 ? _729 : f_tage5;
    assign _4362 = _1285 == _2642;
    assign _4366 = _4362 ? _1545 : _4365;
    assign _151 = _4366;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage5 <= _729;
        else
            f_tage5 <= _151;
    end
    assign _1532 = f_tage5 == _2998;
    assign _1533 = ~ _1532;
    assign _1527 = f_changed[5:5];
    assign _1534 = _1527 & _1533;
    assign _1535 = _1534 & f_tick;
    assign _1538 = _1535 ? _1537 : f_tage5;
    assign _1524 = f_changed[5:5];
    assign _1525 = ~ _1524;
    assign _1523 = f_chg_now[5:5];
    assign _1526 = _1523 & _1525;
    assign _1541 = _1526 ? _1540 : _1538;
    assign _1520 = f_changed[5:5];
    assign _1519 = f_chg_now[5:5];
    assign _1521 = _1519 | _1520;
    assign _1522 = f_pre_fix & _1521;
    assign _1545 = _1522 ? _1544 : _1541;
    assign _1516 = f_changed_all[5:5];
    assign _1517 = f_in_fetch & _1516;
    assign _1546 = _1517 ? _1545 : _729;
    assign _1514 = _1413[5:5];
    assign _1547 = _1514 ? _1546 : _729;
    assign _1582 = _1547 < _1581;
    assign _1583 = _1582 ? _1581 : _1547;
    assign _1507 = _1428 & f_tick;
    assign _1508 = { _2703,
                     _1507 };
    assign _1504 = { _2703,
                     f_tick };
    assign _1501 = f_tage6 + _770;
    assign _4368 = _1285 == _3233;
    assign _4370 = _4368 ? _729 : f_tage6;
    assign _4367 = _1285 == _2642;
    assign _4371 = _4367 ? _1509 : _4370;
    assign _152 = _4371;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage6 <= _729;
        else
            f_tage6 <= _152;
    end
    assign _1496 = f_tage6 == _2998;
    assign _1497 = ~ _1496;
    assign _1491 = f_changed[6:6];
    assign _1498 = _1491 & _1497;
    assign _1499 = _1498 & f_tick;
    assign _1502 = _1499 ? _1501 : f_tage6;
    assign _1488 = f_changed[6:6];
    assign _1489 = ~ _1488;
    assign _1487 = f_chg_now[6:6];
    assign _1490 = _1487 & _1489;
    assign _1505 = _1490 ? _1504 : _1502;
    assign _1484 = f_changed[6:6];
    assign _1483 = f_chg_now[6:6];
    assign _1485 = _1483 | _1484;
    assign _1486 = f_pre_fix & _1485;
    assign _1509 = _1486 ? _1508 : _1505;
    assign _1480 = f_changed_all[6:6];
    assign _1481 = f_in_fetch & _1480;
    assign _1510 = _1481 ? _1509 : _729;
    assign _1478 = _1413[6:6];
    assign _1511 = _1478 ? _1510 : _729;
    assign _1473 = _1428 & f_tick;
    assign _1474 = { _2703,
                     _1473 };
    assign _1470 = { _2703,
                     f_tick };
    assign _1467 = f_tage7 + _770;
    assign _4373 = _1285 == _3233;
    assign _4375 = _4373 ? _729 : f_tage7;
    assign _4372 = _1285 == _2642;
    assign _4376 = _4372 ? _1475 : _4375;
    assign _153 = _4376;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tage7 <= _729;
        else
            f_tage7 <= _153;
    end
    assign _1450 = f_tage7 == _2998;
    assign _1451 = ~ _1450;
    assign _1445 = f_changed[7:7];
    assign _1452 = _1445 & _1451;
    assign _1465 = _1452 & f_tick;
    assign _1468 = _1465 ? _1467 : f_tage7;
    assign _1442 = f_changed[7:7];
    assign _1443 = ~ _1442;
    assign _1441 = f_chg_now[7:7];
    assign _1444 = _1441 & _1443;
    assign _1471 = _1444 ? _1470 : _1468;
    assign _1438 = f_changed[7:7];
    assign _1437 = f_chg_now[7:7];
    assign _1439 = _1437 | _1438;
    assign _1440 = f_pre_fix & _1439;
    assign _1475 = _1440 ? _1474 : _1471;
    assign _1416 = f_changed_all[7:7];
    assign _1417 = f_in_fetch & _1416;
    assign _1476 = _1417 ? _1475 : _729;
    assign _1412 = f_shadow0[87:80];
    assign _1410 = _264[87:80];
    assign _4383 = f_shadow0[63:0];
    assign _4382 = _1340[63:0];
    assign _4384 = _1325 ? _4383 : _4382;
    assign _4381 = f_shadow0[127:64];
    assign _4385 = { _4381,
                     _4384 };
    assign _4379 = f_beat_r == _770;
    assign _4380 = _4379 ? _264 : _1340;
    assign _4386 = _1392 ? _4385 : _4380;
    assign _4377 = _1285 == _2642;
    assign _4387 = _4377 ? _4386 : _1340;
    assign _154 = _4387;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1340 <= _1330;
        else
            _1340 <= _154;
    end
    assign _1409 = _1340[87:80];
    assign _1407 = f_beat_r == _770;
    assign _1408 = f_in_fetch & _1407;
    assign _1411 = _1408 ? _1410 : _1409;
    assign _1413 = _1392 ? _1412 : _1411;
    assign _1414 = _1413[7:7];
    assign _1477 = _1414 ? _1476 : _729;
    assign _1512 = _1477 < _1511;
    assign _1513 = _1512 ? _1511 : _1477;
    assign _1584 = _1513 < _1583;
    assign _1585 = _1584 ? _1583 : _1513;
    assign _1728 = _1585 < _1727;
    assign _1729 = _1728 ? _1727 : _1585;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_adjage0 <= _729;
        else
            f_adjage0 <= _1729;
    end
    always @* begin
        case (f_winner)
        0:
            _4303 = f_adjage0;
        1:
            _4303 = f_adjage1;
        2:
            _4303 = f_adjage2;
        default:
            _4303 = f_adjage3;
        endcase
    end
    assign _4305 = f_entry_now ? _729 : _4303;
    assign _6630 = { _3203,
                     _4305 };
    assign _6626 = _1428 & f_tick;
    assign _6627 = { _6687,
                     _6626 };
    assign _6623 = _1382 + _6684;
    assign _6619 = _1382 == _3185;
    assign _6620 = ~ _6619;
    assign _1462 = 9'b111111111;
    assign _1463 = _1455 == _1462;
    assign _1460 = 6'b111111;
    assign _1459 = _1455[5:0];
    assign _1461 = _1459 == _1460;
    assign _1454 = 9'b000000000;
    assign _4388 = 9'b000000001;
    assign _4389 = _1455 + _4388;
    assign _4391 = _2661 ? _1454 : _4389;
    assign _155 = _4391;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1455 <= _1454;
        else
            _1455 <= _155;
    end
    assign _1456 = _1455[2:0];
    assign _1458 = _1456 == _2998;
    always @* begin
        case (_1424)
        0:
            f_tick = vdd;
        1:
            f_tick = _1458;
        2:
            f_tick = _1461;
        default:
            f_tick = _1463;
        endcase
    end
    assign _6621 = f_tick & _6620;
    assign _6624 = _6621 ? _6623 : _1382;
    assign _4393 = _2426 ? _4279 : _729;
    assign _4394 = f_in_eval ? _4393 : f_ent_rst;
    assign _4396 = _2661 ? _2998 : _4394;
    assign _156 = _4396;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_ent_rst <= _729;
        else
            f_ent_rst <= _156;
    end
    assign _6616 = f_ent_rst[1:1];
    assign _1431 = _1430[63:62];
    assign _1433 = _1431 == _2703;
    assign _1434 = ~ _1433;
    assign _1429 = _158 & _1325;
    assign _1435 = _1429 & _1434;
    assign _1424 = _1423[63:62];
    assign _1426 = _1424 == _2703;
    assign _1427 = ~ _1426;
    assign _1421 = f_beat_r == _731;
    assign _158 = host_pre_entry;
    assign _1419 = _158 & f_in_fetch;
    assign _1422 = _1419 & _1421;
    assign _1428 = _1422 & _1427;
    assign f_pre_fix = _1428 | _1435;
    assign _6617 = f_pre_fix & _6616;
    assign _6628 = _6617 ? _6627 : _6624;
    assign _4450 = f_pf_got + _770;
    assign _4451 = f_pf_infl ? _4450 : f_pf_got;
    assign _4453 = _4448 ? _729 : _4451;
    assign _4454 = _4400 ? _729 : _4453;
    assign _159 = _4454;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pf_got <= _729;
        else
            f_pf_got <= _159;
    end
    assign _6609 = f_pf_got[1:0];
    assign _6611 = _6609 == _2703;
    assign _6598 = _1313 & f_fetch_rd;
    assign _5686 = f_pf_n[2:2];
    assign _5687 = ~ _5686;
    assign _5681 = ~ _5680;
    assign _5675 = f_pkt_tx_req1 | _5674;
    assign _5676 = ~ _5675;
    assign _5652 = f_pkt_tx_req0 | _4576;
    assign _5653 = ~ _5652;
    assign _6594 = f_pkt_gh & _5832;
    assign _6592 = f_pkt_g1 & _5674;
    assign _4572 = ~ _4571;
    assign _4567 = ~ _4566;
    assign _6574 = ~ _424;
    assign _6575 = _429 & _6574;
    assign _6576 = _6575 | _1087;
    assign _6579 = _6576 ? _2642 : _3233;
    assign _6567 = ~ _1109;
    assign _6568 = _1101 & _6567;
    assign _6569 = _561 | _6568;
    assign _6570 = _6569 | _6559;
    assign _6572 = _6570 ? _3233 : _6566;
    assign _6553 = g_run_0 + _770;
    assign _6550 = g_run_0 + _770;
    assign _6546 = vdd == g_last_0;
    assign _6544 = g_run_0 == _729;
    assign _6545 = ~ _6544;
    assign _6547 = _6545 & _6546;
    assign _6551 = _6547 ? _6550 : _770;
    assign _6542 = _406 == _3233;
    assign _6554 = _6542 ? _6553 : _6551;
    assign _6555 = _6554 == _165;
    assign _6536 = g_run_0 + _770;
    assign _6532 = gnd == g_last_0;
    assign _6530 = g_run_0 == _729;
    assign _6531 = ~ _6530;
    assign _6533 = _6531 & _6532;
    assign _6537 = _6533 ? _6536 : _770;
    assign _6528 = _406 == _3233;
    assign _6539 = _6528 ? _729 : _6537;
    assign _6540 = _6539 == _165;
    assign _6556 = _760 ? _6555 : _6540;
    assign _6557 = _737 & _6556;
    assign _6558 = ~ _6557;
    assign _6523 = 6'b000001;
    assign _6524 = g_left_0 == _6523;
    assign _6522 = g_left_0 == _1310;
    assign _6525 = _5441 ? _6524 : _6522;
    assign _6517 = g_cnt_0 + _6684;
    assign _6518 = _6517 == _1062;
    assign _6515 = g_cnt_0 == _1062;
    assign _6519 = _1064 ? _6518 : _6515;
    assign _6513 = ~ _769;
    assign _6514 = _712 & _6513;
    assign _6520 = _6514 & _6519;
    assign _6526 = _6520 & _6525;
    assign _6559 = _6526 & _6558;
    assign _6561 = _6559 ? _2614 : _6512;
    assign _6563 = _769 ? _2703 : _6561;
    assign _6509 = _1109 ? _6507 : _2614;
    assign _6503 = _553 & _551;
    assign _6505 = _6503 ? _3233 : g_mode_0;
    assign _6507 = _1089 ? _3233 : _6505;
    assign _6510 = _1101 ? _6509 : _6507;
    assign _6512 = _727 ? _2703 : _6510;
    assign _689 = _683 == _2409;
    assign _686 = _604 == _683;
    assign _677 = _418[15:2];
    assign _678 = { _2703,
                    _677 };
    assign _674 = _418[15:1];
    assign _675 = { _2869,
                    _674 };
    assign _679 = _675 + _678;
    assign _671 = _418[15:1];
    assign _672 = { _2869,
                    _671 };
    assign _669 = _429 & _555;
    assign _680 = _669 ? _679 : _672;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _683 <= _2409;
        else
            _683 <= _680;
    end
    assign _684 = g_ph_0 == _683;
    assign _668 = ~ _667;
    assign _685 = _668 & _684;
    assign _660 = ~ g_hoff_0;
    assign _637 = _634[17:0];
    assign _633 = 19'b0000000000000000000;
    assign _631 = _567 + _569;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _634 <= _633;
        else
            _634 <= _631;
    end
    assign _635 = _634[18:18];
    assign _636 = ~ _635;
    assign _638 = { _636,
                    _637 };
    assign _629 = _621[17:0];
    assign _627 = _621[18:18];
    assign _628 = ~ _627;
    assign _630 = { _628,
                    _629 };
    assign _639 = _630 < _638;
    assign _624 = _621[17:0];
    assign _619 = ~ _598;
    assign _618 = ~ _617;
    assign _620 = _618 & _619;
    assign _614 = { gnd,
                    g_ph_0 };
    assign _607 = g_ph_0 == _2409;
    assign _608 = { _607,
                    _607 };
    assign _609 = { _608,
                    _608 };
    assign _610 = { _609,
                    _609 };
    assign _611 = { _610,
                    _610 };
    assign _612 = { _611,
                    _607 };
    assign _605 = { gnd,
                    _604 };
    assign _613 = _605 | _612;
    assign _597 = ~ _596;
    assign _6499 = ~ g_hoff_0;
    assign _6496 = _553 & _551;
    assign _6497 = _6496 & _555;
    assign _6498 = _6497 ? _596 : g_hoff_0;
    assign _663 = _647 < g_ph_0;
    assign _664 = ~ _663;
    assign _604 = g_ph_0 - _6684;
    assign _6482 = g_ph_0 + _6684;
    assign _6483 = _667 ? _6482 : g_ph_0;
    assign _6484 = _661 ? _604 : _6483;
    assign _6486 = _558 ? _2409 : _6484;
    assign _6488 = _6486 + _6684;
    assign _4486 = _4482 == _2361;
    assign _4478 = { gnd,
                     _418 };
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4481 <= _2361;
        else
            _4481 <= _4478;
    end
    assign _4473 = 17'b00000000000000001;
    assign _4472 = { gnd,
                     _418 };
    assign _4474 = _4472 - _4473;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4477 <= _2361;
        else
            _4477 <= _4474;
    end
    assign _161 = host_lane0_div_frac;
    assign _4490 = { gnd,
                     _161 };
    assign _4492 = _4491[7:0];
    assign _4493 = _4488 ? _4492 : _4463;
    assign _4494 = _4460 ? _4493 : _4463;
    assign _4496 = _523 ? _496 : _4494;
    assign _162 = _4496;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4463 <= _496;
        else
            _4463 <= _162;
    end
    assign _4489 = { gnd,
                     _4463 };
    assign _4491 = _4489 + _4490;
    assign _4497 = _4491[8:8];
    assign _4498 = _4488 ? _4497 : g_extra;
    assign _4499 = _4460 ? _4498 : g_extra;
    assign _4501 = _523 ? _2869 : _4499;
    assign _163 = _4501;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_extra <= _2869;
        else
            g_extra <= _163;
    end
    assign _4482 = g_extra ? _4481 : _4477;
    assign _4468 = { gnd,
                     g_ph_0 };
    assign _4483 = _4468 == _4482;
    assign _4466 = ~ _667;
    assign _4465 = ~ _661;
    assign _4467 = _4465 & _4466;
    assign _4484 = _4467 & _4483;
    assign _4487 = _558 ? _4486 : _4484;
    assign _4464 = ~ _424;
    assign _4488 = _4464 & _4487;
    assign _6490 = _4488 ? _2409 : _6488;
    assign _4459 = ~ _424;
    assign _6479 = ~ _3110;
    assign _6472 = _4571 ? _2922 : _4566;
    assign _2928 = ~ _2904;
    assign _2898 = g_bitpos_0 == _729;
    assign _165 = host_lane0_stuff_len;
    assign _6461 = g_run_0 + _770;
    assign _6462 = _760 ? _6461 : _729;
    assign _6457 = g_run_0 + _770;
    assign _6453 = _760 == g_last_0;
    assign _6451 = g_run_0 == _729;
    assign _6452 = ~ _6451;
    assign _6454 = _6452 & _6453;
    assign _6458 = _6454 ? _6457 : _770;
    assign _6449 = _406 == _3233;
    assign _6463 = _6449 ? _6462 : _6458;
    assign _6464 = _769 ? _6447 : _6463;
    assign _6443 = g_run_0 + _770;
    assign _6444 = _5377 ? _6443 : _729;
    assign _6439 = g_run_0 + _770;
    assign _6435 = _5377 == g_last_0;
    assign _6433 = g_run_0 == _729;
    assign _6434 = ~ _6433;
    assign _6436 = _6434 & _6435;
    assign _6440 = _6436 ? _6439 : _770;
    assign _6431 = _406 == _3233;
    assign _6445 = _6431 ? _6444 : _6440;
    assign _4520 = _4519 ? _4517 : g_lim;
    assign _4521 = g_len_cap ? _4520 : g_lim;
    assign _166 = _4521;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_lim <= _496;
        else
            g_lim <= _166;
    end
    assign _1061 = { _496,
                     g_lim };
    assign _168 = host_lane0_frame_bits;
    assign _4512 = g_sr_0[3:0];
    assign _170 = host_lane0_len_max;
    assign _4513 = _170 < _4512;
    assign _4514 = _4513 ? _170 : _4512;
    assign _4516 = { _2869,
                     _4514,
                     _729 };
    assign _4507 = { _2703,
                     _383 };
    assign _4517 = _4507 + _4516;
    assign _4518 = { _496,
                     _4517 };
    assign _4519 = _4518 < _168;
    assign _4542 = _4519 ? _2922 : g_len_known;
    assign _4528 = g_cnt_0[5:0];
    assign _4529 = _4528 == _390;
    assign _4524 = g_cnt_0[15:6];
    assign _4526 = _4524 == _3200;
    assign _4522 = ~ _392;
    assign _172 = host_lane0_len_en;
    assign _4523 = _172 & _4522;
    assign _4527 = _4523 & _4526;
    assign _4530 = _4527 & _4529;
    assign _4532 = _4530 ? _2922 : g_len_cap;
    assign _4533 = _1064 ? _4532 : g_len_cap;
    assign _4534 = _1049 ? _4533 : g_len_cap;
    assign _4535 = _769 ? g_len_cap : _4534;
    assign _4536 = _712 ? _4535 : g_len_cap;
    assign _4538 = g_len_cap ? _2869 : _4536;
    assign _4540 = _523 ? _2869 : _4538;
    assign _173 = _4540;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_len_cap <= _2869;
        else
            g_len_cap <= _173;
    end
    assign _4543 = g_len_cap ? _4542 : g_len_known;
    assign _4545 = _523 ? _2869 : _4543;
    assign _174 = _4545;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_len_known <= _2869;
        else
            g_len_known <= _174;
    end
    assign _1062 = g_len_known ? _1061 : _168;
    assign _6423 = g_cnt_0 + _6684;
    assign _6424 = _1064 ? _6423 : _6421;
    assign _6425 = _1049 ? _6424 : _6421;
    assign _6398 = _769 ? _6397 : _760;
    assign _5374 = _5366[7:7];
    assign _5373 = _5366[6:6];
    assign _5372 = _5366[5:5];
    assign _5371 = _5366[4:4];
    assign _5370 = _5366[3:3];
    assign _5369 = _5366[2:2];
    assign _5368 = _5366[1:1];
    assign _5364 = _5356[7:7];
    assign _5363 = _5356[6:6];
    assign _5362 = _5356[5:5];
    assign _5361 = _5356[4:4];
    assign _5360 = _5356[3:3];
    assign _5359 = _5356[2:2];
    assign _5358 = _5356[1:1];
    assign _4579 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4581 = _4553 ? _2869 : _4579;
    assign _4583 = _4551 ? _2869 : _4581;
    assign _175 = _4583;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4571 <= _2869;
        else
            _4571 <= _175;
    end
    assign _4587 = _4571 ? _517 : _4586;
    assign _176 = _4587;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4586 <= _496;
        else
            _4586 <= _176;
    end
    assign _177 = _4586;
    assign _5351 = ~ _429;
    assign _5352 = _431 & _5351;
    assign _5353 = _5352 ? _177 : _4808;
    assign _178 = _4566;
    assign _2903 = ~ _178;
    assign _6299 = _378 + _6523;
    assign _6297 = _378 - _6523;
    assign _6300 = _4613 ? _6299 : _6297;
    assign _1134 = _378 == _2609;
    assign _4612 = ~ _1134;
    assign _4609 = ~ _376;
    assign _180 = host_tx_push;
    assign _4610 = _180 & _4609;
    assign _6293 = _5925 ? _1164 : _2869;
    assign _1244 = _358 & _372;
    assign _1245 = ~ _1244;
    assign _1238 = ~ g_rx_push;
    assign _1232 = g_bitpos + _770;
    assign _1227 = ~ _993;
    assign g_tx_bit = _1217 & _1225;
    assign _1228 = g_tx_bit & _1227;
    assign _1229 = _1228 & g_data_left;
    assign _1230 = _1189 | _1229;
    assign _1233 = _1230 ? _1232 : g_bitpos;
    assign _1235 = _1233 == _729;
    assign _1236 = ~ _1235;
    assign _1201 = _1200 & _372;
    assign _1237 = _1201 & _1236;
    assign _1239 = _1237 & _1238;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1242 <= _2869;
        else
            _1242 <= _1239;
    end
    assign _1194 = g_bitpos == _2998;
    assign _1185 = g_cnt[5:0];
    assign _1186 = _1185 < _195;
    assign _1187 = ~ _1186;
    assign _1181 = g_cnt[15:6];
    assign _1183 = _1181 == _3200;
    assign _1184 = ~ _1183;
    assign _1188 = _1184 | _1187;
    assign _6281 = ~ _368;
    assign _6282 = _372 & _6281;
    assign _6283 = _6282 | _1203;
    assign _6286 = _6283 ? _2642 : _3233;
    assign _6274 = ~ _1225;
    assign _6275 = _1217 & _6274;
    assign _6276 = _816 | _6275;
    assign _6277 = _6276 | _6266;
    assign _6279 = _6277 ? _3233 : _6273;
    assign _6260 = g_run + _770;
    assign _6257 = g_run + _770;
    assign _6253 = vdd == g_last;
    assign _6251 = g_run == _729;
    assign _6252 = ~ _6251;
    assign _6254 = _6252 & _6253;
    assign _6258 = _6254 ? _6257 : _770;
    assign _6249 = _350 == _3233;
    assign _6261 = _6249 ? _6260 : _6258;
    assign _6262 = _6261 == _188;
    assign _6243 = g_run + _770;
    assign _6239 = gnd == g_last;
    assign _6237 = g_run == _729;
    assign _6238 = ~ _6237;
    assign _6240 = _6238 & _6239;
    assign _6244 = _6240 ? _6243 : _770;
    assign _6235 = _350 == _3233;
    assign _6246 = _6235 ? _729 : _6244;
    assign _6247 = _6246 == _188;
    assign _6263 = _1011 ? _6262 : _6247;
    assign _6264 = _988 & _6263;
    assign _6265 = ~ _6264;
    assign _6231 = g_left == _6523;
    assign _6229 = g_left == _1310;
    assign _6232 = _5307 ? _6231 : _6229;
    assign _6224 = g_cnt + _6684;
    assign _6225 = _6224 == _1178;
    assign _6222 = g_cnt == _1178;
    assign _6226 = _1180 ? _6225 : _6222;
    assign _6220 = ~ _1020;
    assign _6221 = _963 & _6220;
    assign _6227 = _6221 & _6226;
    assign _6233 = _6227 & _6232;
    assign _6266 = _6233 & _6265;
    assign _6268 = _6266 ? _2614 : _6219;
    assign _6270 = _1020 ? _2703 : _6268;
    assign _6216 = _1225 ? _6214 : _2614;
    assign _6210 = _808 & _806;
    assign _6212 = _6210 ? _3233 : g_mode;
    assign _6214 = _1205 ? _3233 : _6212;
    assign _6217 = _1217 ? _6216 : _6214;
    assign _4834 = _1225 ? _4833 : _4590;
    assign _4835 = _1217 ? _4834 : _4590;
    assign _181 = _4835;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4590 <= _2869;
        else
            _4590 <= _181;
    end
    assign _4847 = ~ _4833;
    assign _4845 = ~ f_lane1_out;
    assign _4846 = _4833 ? f_lane1_out : _4845;
    always @* begin
        case (_366)
        0:
            _4848 = _4833;
        1:
            _4848 = _4846;
        2:
            _4848 = _4847;
        default:
            _4848 = _4833;
        endcase
    end
    assign _4849 = _1225 ? _4848 : _2922;
    assign _4850 = _1217 ? _4849 : f_lane1_out;
    assign _4842 = ~ _1216;
    assign _4839 = _366 == _3233;
    assign _4836 = ~ _372;
    assign _4837 = _786 & _4836;
    assign _4840 = _4837 & _4839;
    assign _4841 = _4840 & _962;
    assign _4843 = _4841 & _4842;
    assign _4851 = _4843 ? _4590 : _4850;
    assign _4853 = _978 ? _2922 : _4851;
    assign _4855 = _1200 ? _2922 : _4853;
    assign _4857 = _781 ? _2922 : _4855;
    assign _4859 = _779 ? _2922 : _4857;
    assign _182 = _4859;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _182;
    end
    assign _976 = _799 == f_lane1_out;
    assign _977 = ~ _976;
    assign _940 = _934 == _2409;
    assign _937 = _855 == _934;
    assign _928 = _362[15:2];
    assign _929 = { _2703,
                    _928 };
    assign _925 = _362[15:1];
    assign _926 = { _2869,
                    _925 };
    assign _930 = _926 + _929;
    assign _922 = _362[15:1];
    assign _923 = { _2869,
                    _922 };
    assign _920 = _372 & _810;
    assign _931 = _920 ? _930 : _923;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _934 <= _2409;
        else
            _934 <= _931;
    end
    assign _935 = g_ph == _934;
    assign _919 = ~ _918;
    assign _936 = _919 & _935;
    assign _911 = ~ g_hoff;
    assign _888 = _885[17:0];
    assign _882 = _822 + _824;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _885 <= _633;
        else
            _885 <= _882;
    end
    assign _886 = _885[18:18];
    assign _887 = ~ _886;
    assign _889 = { _887,
                    _888 };
    assign _880 = _872[17:0];
    assign _878 = _872[18:18];
    assign _879 = ~ _878;
    assign _881 = { _879,
                    _880 };
    assign _890 = _881 < _889;
    assign _875 = _872[17:0];
    assign _870 = ~ _850;
    assign _869 = ~ _868;
    assign _871 = _869 & _870;
    assign _865 = { gnd,
                    g_ph };
    assign _858 = g_ph == _2409;
    assign _859 = { _858,
                    _858 };
    assign _860 = { _859,
                    _859 };
    assign _861 = { _860,
                    _860 };
    assign _862 = { _861,
                    _861 };
    assign _863 = { _862,
                    _858 };
    assign _856 = { gnd,
                    _855 };
    assign _864 = _856 | _863;
    assign _849 = ~ _848;
    assign _6206 = ~ g_hoff;
    assign _6203 = _808 & _806;
    assign _6204 = _6203 & _810;
    assign _6205 = _6204 ? _848 : g_hoff;
    assign _914 = _898 < g_ph;
    assign _915 = ~ _914;
    assign _855 = g_ph - _6684;
    assign _6189 = g_ph + _6684;
    assign _6190 = _918 ? _6189 : g_ph;
    assign _6191 = _912 ? _855 : _6190;
    assign _6193 = _813 ? _2409 : _6191;
    assign _6195 = _6193 + _6684;
    assign _4891 = _4887 == _2361;
    assign _4883 = { gnd,
                     _362 };
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4886 <= _2361;
        else
            _4886 <= _4883;
    end
    assign _4877 = { gnd,
                     _362 };
    assign _4879 = _4877 - _4473;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4882 <= _2361;
        else
            _4882 <= _4879;
    end
    assign _184 = host_lane1_div_frac;
    assign _4895 = { gnd,
                     _184 };
    assign _4897 = _4896[7:0];
    assign _4898 = _4893 ? _4897 : _4868;
    assign _4899 = _4865 ? _4898 : _4868;
    assign _4901 = _781 ? _496 : _4899;
    assign _185 = _4901;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4868 <= _496;
        else
            _4868 <= _185;
    end
    assign _4894 = { gnd,
                     _4868 };
    assign _4896 = _4894 + _4895;
    assign _4902 = _4896[8:8];
    assign _4903 = _4893 ? _4902 : g_extra_0;
    assign _4904 = _4865 ? _4903 : g_extra_0;
    assign _4906 = _781 ? _2869 : _4904;
    assign _186 = _4906;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_extra_0 <= _2869;
        else
            g_extra_0 <= _186;
    end
    assign _4887 = g_extra_0 ? _4886 : _4882;
    assign _4873 = { gnd,
                     g_ph };
    assign _4888 = _4873 == _4887;
    assign _4871 = ~ _918;
    assign _4870 = ~ _912;
    assign _4872 = _4870 & _4871;
    assign _4889 = _4872 & _4888;
    assign _4892 = _813 ? _4891 : _4889;
    assign _4869 = ~ _368;
    assign _4893 = _4869 & _4892;
    assign _6197 = _4893 ? _2409 : _6195;
    assign _4864 = ~ _368;
    assign _6186 = ~ _3086;
    assign _6179 = _5669 ? _2922 : _5664;
    assign _2935 = ~ _2915;
    assign _2909 = g_bitpos == _729;
    assign _188 = host_lane1_stuff_len;
    assign _6168 = g_run + _770;
    assign _6169 = _1011 ? _6168 : _729;
    assign _6164 = g_run + _770;
    assign _6160 = _1011 == g_last;
    assign _6158 = g_run == _729;
    assign _6159 = ~ _6158;
    assign _6161 = _6159 & _6160;
    assign _6165 = _6161 ? _6164 : _770;
    assign _6156 = _350 == _3233;
    assign _6170 = _6156 ? _6169 : _6165;
    assign _6171 = _1020 ? _6154 : _6170;
    assign _6150 = g_run + _770;
    assign _6151 = _4833 ? _6150 : _729;
    assign _6146 = g_run + _770;
    assign _6142 = _4833 == g_last;
    assign _6140 = g_run == _729;
    assign _6141 = ~ _6140;
    assign _6143 = _6141 & _6142;
    assign _6147 = _6143 ? _6146 : _770;
    assign _6138 = _350 == _3233;
    assign _6152 = _6138 ? _6151 : _6147;
    assign _4925 = _4924 ? _4922 : g_lim_0;
    assign _4926 = g_len_cap_0 ? _4925 : g_lim_0;
    assign _189 = _4926;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_lim_0 <= _496;
        else
            g_lim_0 <= _189;
    end
    assign _1177 = { _496,
                     g_lim_0 };
    assign _191 = host_lane1_frame_bits;
    assign _4917 = g_sr[3:0];
    assign _193 = host_lane1_len_max;
    assign _4918 = _193 < _4917;
    assign _4919 = _4918 ? _193 : _4917;
    assign _4921 = { _2869,
                     _4919,
                     _729 };
    assign _195 = host_lane1_skip;
    assign _4912 = { _2703,
                     _195 };
    assign _4922 = _4912 + _4921;
    assign _4923 = { _496,
                     _4922 };
    assign _4924 = _4923 < _191;
    assign _4947 = _4924 ? _2922 : g_len_known_0;
    assign _4933 = g_cnt[5:0];
    assign _4934 = _4933 == _334;
    assign _4929 = g_cnt[15:6];
    assign _4931 = _4929 == _3200;
    assign _4927 = ~ _336;
    assign _197 = host_lane1_len_en;
    assign _4928 = _197 & _4927;
    assign _4932 = _4928 & _4931;
    assign _4935 = _4932 & _4934;
    assign _4937 = _4935 ? _2922 : g_len_cap_0;
    assign _4938 = _1180 ? _4937 : g_len_cap_0;
    assign _4939 = _1165 ? _4938 : g_len_cap_0;
    assign _4940 = _1020 ? g_len_cap_0 : _4939;
    assign _4941 = _963 ? _4940 : g_len_cap_0;
    assign _4943 = g_len_cap_0 ? _2869 : _4941;
    assign _4945 = _781 ? _2869 : _4943;
    assign _198 = _4945;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_len_cap_0 <= _2869;
        else
            g_len_cap_0 <= _198;
    end
    assign _4948 = g_len_cap_0 ? _4947 : g_len_known_0;
    assign _4950 = _781 ? _2869 : _4948;
    assign _199 = _4950;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_len_known_0 <= _2869;
        else
            g_len_known_0 <= _199;
    end
    assign _1178 = g_len_known_0 ? _1177 : _191;
    assign _6130 = g_cnt + _6684;
    assign _6131 = _1180 ? _6130 : _6128;
    assign _6132 = _1165 ? _6131 : _6128;
    assign _6105 = _1020 ? _6104 : _1011;
    assign _4830 = _4822[7:7];
    assign _4829 = _4822[6:6];
    assign _4828 = _4822[5:5];
    assign _4827 = _4822[4:4];
    assign _4826 = _4822[3:3];
    assign _4825 = _4822[2:2];
    assign _4824 = _4822[1:1];
    assign _4820 = _4812[7:7];
    assign _4819 = _4812[6:6];
    assign _4818 = _4812[5:5];
    assign _4817 = _4812[4:4];
    assign _4816 = _4812[3:3];
    assign _4815 = _4812[2:2];
    assign _4814 = _4812[1:1];
    assign _516 = _264[127:120];
    assign _515 = _264[119:112];
    assign _514 = _264[111:104];
    assign _513 = _264[103:96];
    assign _512 = _264[95:88];
    assign _511 = _264[87:80];
    assign _510 = _264[79:72];
    assign _509 = _264[71:64];
    assign _508 = _264[63:56];
    assign _507 = _264[55:48];
    assign _506 = _264[47:40];
    assign _505 = _264[39:32];
    assign _504 = _264[31:24];
    assign _503 = _264[23:16];
    assign _502 = _264[15:8];
    assign _5814 = f_pkt_g0 | f_pkt_g1;
    assign _5822 = _5814 | f_pkt_gh;
    assign _5813 = f_fetch_rd | f_sweeping;
    assign _5823 = _5813 | _5822;
    assign _5824 = _5823 | _5688;
    assign _5808 = f_store_we | f_rmw_go;
    assign _201 = host_rec_wdata;
    assign _5804 = _264[7:0];
    assign _5801 = _5709[3:0];
    assign _5803 = _5801 == _2605;
    assign _5805 = _5803 ? _5729 : _5804;
    assign _5799 = _264[15:8];
    assign _5796 = _5709[3:0];
    assign _5798 = _5796 == _3771;
    assign _5800 = _5798 ? _5729 : _5799;
    assign _5794 = _264[23:16];
    assign _5792 = 4'b0010;
    assign _5791 = _5709[3:0];
    assign _5793 = _5791 == _5792;
    assign _5795 = _5793 ? _5729 : _5794;
    assign _5789 = _264[31:24];
    assign _5787 = 4'b0011;
    assign _5786 = _5709[3:0];
    assign _5788 = _5786 == _5787;
    assign _5790 = _5788 ? _5729 : _5789;
    assign _5784 = _264[39:32];
    assign _5782 = 4'b0100;
    assign _5781 = _5709[3:0];
    assign _5783 = _5781 == _5782;
    assign _5785 = _5783 ? _5729 : _5784;
    assign _5779 = _264[47:40];
    assign _5777 = 4'b0101;
    assign _5776 = _5709[3:0];
    assign _5778 = _5776 == _5777;
    assign _5780 = _5778 ? _5729 : _5779;
    assign _5774 = _264[55:48];
    assign _5772 = 4'b0110;
    assign _5771 = _5709[3:0];
    assign _5773 = _5771 == _5772;
    assign _5775 = _5773 ? _5729 : _5774;
    assign _5769 = _264[63:56];
    assign _5767 = 4'b0111;
    assign _5766 = _5709[3:0];
    assign _5768 = _5766 == _5767;
    assign _5770 = _5768 ? _5729 : _5769;
    assign _5764 = _264[71:64];
    assign _5761 = _5709[3:0];
    assign _5763 = _5761 == _2488;
    assign _5765 = _5763 ? _5729 : _5764;
    assign _5759 = _264[79:72];
    assign _5757 = 4'b1001;
    assign _5756 = _5709[3:0];
    assign _5758 = _5756 == _5757;
    assign _5760 = _5758 ? _5729 : _5759;
    assign _5754 = _264[87:80];
    assign _5752 = 4'b1010;
    assign _5751 = _5709[3:0];
    assign _5753 = _5751 == _5752;
    assign _5755 = _5753 ? _5729 : _5754;
    assign _5749 = _264[95:88];
    assign _5747 = 4'b1011;
    assign _5746 = _5709[3:0];
    assign _5748 = _5746 == _5747;
    assign _5750 = _5748 ? _5729 : _5749;
    assign _5744 = _264[103:96];
    assign _5742 = 4'b1100;
    assign _5741 = _5709[3:0];
    assign _5743 = _5741 == _5742;
    assign _5745 = _5743 ? _5729 : _5744;
    assign _5739 = _264[111:104];
    assign _5737 = 4'b1101;
    assign _5736 = _5709[3:0];
    assign _5738 = _5736 == _5737;
    assign _5740 = _5738 ? _5729 : _5739;
    assign _5734 = _264[119:112];
    assign _5732 = 4'b1110;
    assign _5731 = _5709[3:0];
    assign _5733 = _5731 == _5732;
    assign _5735 = _5733 ? _5729 : _5734;
    assign _203 = host_pkt_wdata;
    assign _4958 = _4954 ? _203 : _4957;
    assign _204 = _4958;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4957 <= _496;
        else
            _4957 <= _204;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4962 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _206 = _4962;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pkt_wd1 <= _496;
        else
            f_pkt_wd1 <= _206;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4969 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _208 = _4969;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pkt_wd0 <= _496;
        else
            f_pkt_wd0 <= _208;
    end
    always @* begin
        case (_3071)
        0:
            _5729 = f_pkt_wd0;
        1:
            _5729 = f_pkt_wd1;
        2:
            _5729 = _4957;
        default:
            _5729 = _4957;
        endcase
    end
    assign _5728 = _264[127:120];
    assign _5726 = 4'b1111;
    assign _5725 = _5709[3:0];
    assign _5727 = _5725 == _5726;
    assign _5730 = _5727 ? _5729 : _5728;
    assign _5806 = { _5730,
                     _5735,
                     _5740,
                     _5745,
                     _5750,
                     _5755,
                     _5760,
                     _5765,
                     _5770,
                     _5775,
                     _5780,
                     _5785,
                     _5790,
                     _5795,
                     _5800,
                     _5805 };
    assign _5807 = f_store_we ? _201 : _5806;
    always @(posedge _455) begin
        if (_5808)
            _5809[_5724] <= _5807;
    end
    assign _5719 = f_pf_n[1:0];
    assign _5718 = f_beat_r[1:0];
    assign _5720 = _1313 ? _5719 : _5718;
    assign f_beat = { gnd,
                      _5720 };
    assign _5722 = f_beat[1:0];
    assign _5723 = { _1311,
                     _5722 };
    assign _4972 = 13'b0000000000001;
    assign _4973 = f_sw_cnt + _4972;
    assign _4971 = _4130 ? _3203 : f_sw_cnt;
    assign _4974 = f_sweeping ? _4973 : _4971;
    assign _209 = _4974;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_sw_cnt <= _3203;
        else
            f_sw_cnt <= _209;
    end
    assign _5716 = f_sw_cnt[11:4];
    assign _211 = host_rec_waddr;
    assign _5712 = f_pf_n[1:0];
    assign _4441 = _4423 ? _4402 : _4406;
    assign _4440 = _4426 ? _4411 : _4416;
    assign _4442 = _4437 ? _4441 : _4440;
    assign _4438 = _4426 | _4428;
    assign _4437 = _4423 | _4424;
    assign _4439 = _4437 | _4438;
    assign _4443 = _4439 ? _4442 : _4416;
    assign _4434 = _4405 ? _4402 : _4406;
    assign _4433 = _4414 ? _4411 : _4416;
    assign _4435 = _4430 ? _4434 : _4433;
    assign _4431 = _4414 | _4419;
    assign _4430 = _4405 | _4409;
    assign _4432 = _4430 | _4431;
    assign _4436 = _4432 ? _4435 : _4416;
    assign _2374 = _1908[62:62];
    assign _2373 = _2371 == _2605;
    assign _2375 = _2373 & _2374;
    assign _2376 = _2375 & f_tx_last;
    assign _2377 = ~ _2376;
    assign _2371 = _1908[61:58];
    always @* begin
        case (_2371)
        0:
            _2378 = _2377;
        1:
            _2378 = _1773;
        2:
            _2378 = _1777;
        3:
            _2378 = _1781;
        4:
            _2378 = f_tx_empty;
        5:
            _2378 = _1132;
        6:
            _2378 = f_flag6;
        7:
            _2378 = _1823;
        8:
            _2378 = _561;
        9:
            _2378 = _1040;
        10:
            _2378 = _1043;
        11:
            _2378 = _1046;
        12:
            _2378 = _816;
        13:
            _2378 = _1030;
        14:
            _2378 = _1831;
        default:
            _2378 = _1036;
        endcase
    end
    assign _2379 = _2378 ^ _2374;
    assign _4416 = _1908[110:105];
    assign _4417 = _4416 == _1311;
    assign _4418 = ~ _4417;
    assign f_valid3 = _1908[111:111];
    assign _4419 = f_valid3 & _4418;
    assign _4428 = _4419 & _2379;
    assign _2206 = _1902[62:62];
    assign _2205 = _2203 == _2605;
    assign _2207 = _2205 & _2206;
    assign _2208 = _2207 & f_tx_last;
    assign _2209 = ~ _2208;
    assign _2203 = _1902[61:58];
    always @* begin
        case (_2203)
        0:
            _2210 = _2209;
        1:
            _2210 = _1773;
        2:
            _2210 = _1777;
        3:
            _2210 = _1781;
        4:
            _2210 = f_tx_empty;
        5:
            _2210 = _1132;
        6:
            _2210 = f_flag6;
        7:
            _2210 = _1823;
        8:
            _2210 = _561;
        9:
            _2210 = _1040;
        10:
            _2210 = _1043;
        11:
            _2210 = _1046;
        12:
            _2210 = _816;
        13:
            _2210 = _1030;
        14:
            _2210 = _1831;
        default:
            _2210 = _1036;
        endcase
    end
    assign _2211 = _2210 ^ _2206;
    assign _4411 = _1902[110:105];
    assign _4412 = _4411 == _1311;
    assign _4413 = ~ _4412;
    assign f_valid2 = _1902[111:111];
    assign _4414 = f_valid2 & _4413;
    assign _4426 = _4414 & _2211;
    assign _2039 = _1896[62:62];
    assign _2038 = _2036 == _2605;
    assign _2040 = _2038 & _2039;
    assign _2041 = _2040 & f_tx_last;
    assign _2042 = ~ _2041;
    assign _2036 = _1896[61:58];
    always @* begin
        case (_2036)
        0:
            _2043 = _2042;
        1:
            _2043 = _1773;
        2:
            _2043 = _1777;
        3:
            _2043 = _1781;
        4:
            _2043 = f_tx_empty;
        5:
            _2043 = _1132;
        6:
            _2043 = f_flag6;
        7:
            _2043 = _1823;
        8:
            _2043 = _561;
        9:
            _2043 = _1040;
        10:
            _2043 = _1043;
        11:
            _2043 = _1046;
        12:
            _2043 = _816;
        13:
            _2043 = _1030;
        14:
            _2043 = _1831;
        default:
            _2043 = _1036;
        endcase
    end
    assign _2044 = _2043 ^ _2039;
    assign _4406 = _1896[110:105];
    assign _4407 = _4406 == _1311;
    assign _4408 = ~ _4407;
    assign _4409 = f_valid1 & _4408;
    assign _4424 = _4409 & _2044;
    assign _4978 = _1020 ? _2922 : _4976;
    assign _4976 = _978 ? _2922 : _1036;
    assign _4979 = _963 ? _4978 : _4976;
    assign _4981 = _781 ? _2869 : _4979;
    assign _4983 = _779 ? _2869 : _4981;
    assign _212 = _4983;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1036 <= _2869;
        else
            _1036 <= _212;
    end
    assign _5273 = _5002[7:0];
    assign _5274 = _5273 == _5072;
    assign _5239 = _5002[7:0];
    assign _5240 = _5239 + _5072;
    assign _5241 = { _496,
                     _5240 };
    assign _5235 = 16'b1010000000000001;
    assign _5233 = _5227[15:1];
    assign _5234 = { _2869,
                     _5233 };
    assign _5236 = _5234 ^ _5235;
    assign _5230 = _5227[15:1];
    assign _5231 = { _2869,
                     _5230 };
    assign _5223 = _5217[15:1];
    assign _5224 = { _2869,
                     _5223 };
    assign _5226 = _5224 ^ _5235;
    assign _5220 = _5217[15:1];
    assign _5221 = { _2869,
                     _5220 };
    assign _5213 = _5207[15:1];
    assign _5214 = { _2869,
                     _5213 };
    assign _5216 = _5214 ^ _5235;
    assign _5210 = _5207[15:1];
    assign _5211 = { _2869,
                     _5210 };
    assign _5203 = _5197[15:1];
    assign _5204 = { _2869,
                     _5203 };
    assign _5206 = _5204 ^ _5235;
    assign _5200 = _5197[15:1];
    assign _5201 = { _2869,
                     _5200 };
    assign _5193 = _5187[15:1];
    assign _5194 = { _2869,
                     _5193 };
    assign _5196 = _5194 ^ _5235;
    assign _5190 = _5187[15:1];
    assign _5191 = { _2869,
                     _5190 };
    assign _5183 = _5177[15:1];
    assign _5184 = { _2869,
                     _5183 };
    assign _5186 = _5184 ^ _5235;
    assign _5180 = _5177[15:1];
    assign _5181 = { _2869,
                     _5180 };
    assign _5173 = _5167[15:1];
    assign _5174 = { _2869,
                     _5173 };
    assign _5176 = _5174 ^ _5235;
    assign _5170 = _5167[15:1];
    assign _5171 = { _2869,
                     _5170 };
    assign _5163 = _5157[15:1];
    assign _5164 = { _2869,
                     _5163 };
    assign _5166 = _5164 ^ _5235;
    assign _5160 = _5157[15:1];
    assign _5161 = { _2869,
                     _5160 };
    assign _5156 = { _496,
                     _5072 };
    assign _5157 = _5002 ^ _5156;
    assign _5158 = _5157[0:0];
    assign _5167 = _5158 ? _5166 : _5161;
    assign _5168 = _5167[0:0];
    assign _5177 = _5168 ? _5176 : _5171;
    assign _5178 = _5177[0:0];
    assign _5187 = _5178 ? _5186 : _5181;
    assign _5188 = _5187[0:0];
    assign _5197 = _5188 ? _5196 : _5191;
    assign _5198 = _5197[0:0];
    assign _5207 = _5198 ? _5206 : _5201;
    assign _5208 = _5207[0:0];
    assign _5217 = _5208 ? _5216 : _5211;
    assign _5218 = _5217[0:0];
    assign _5227 = _5218 ? _5226 : _5221;
    assign _5228 = _5227[0:0];
    assign _5237 = _5228 ? _5236 : _5231;
    assign _5151 = 8'b00000111;
    assign _5148 = _5143[6:0];
    assign _5150 = { _5148,
                     _2869 };
    assign _5152 = _5150 ^ _5151;
    assign _5145 = _5143[6:0];
    assign _5147 = { _5145,
                     _2869 };
    assign _5138 = _5133[6:0];
    assign _5140 = { _5138,
                     _2869 };
    assign _5142 = _5140 ^ _5151;
    assign _5135 = _5133[6:0];
    assign _5137 = { _5135,
                     _2869 };
    assign _5128 = _5123[6:0];
    assign _5130 = { _5128,
                     _2869 };
    assign _5132 = _5130 ^ _5151;
    assign _5125 = _5123[6:0];
    assign _5127 = { _5125,
                     _2869 };
    assign _5118 = _5113[6:0];
    assign _5120 = { _5118,
                     _2869 };
    assign _5122 = _5120 ^ _5151;
    assign _5115 = _5113[6:0];
    assign _5117 = { _5115,
                     _2869 };
    assign _5108 = _5103[6:0];
    assign _5110 = { _5108,
                     _2869 };
    assign _5112 = _5110 ^ _5151;
    assign _5105 = _5103[6:0];
    assign _5107 = { _5105,
                     _2869 };
    assign _5098 = _5093[6:0];
    assign _5100 = { _5098,
                     _2869 };
    assign _5102 = _5100 ^ _5151;
    assign _5095 = _5093[6:0];
    assign _5097 = { _5095,
                     _2869 };
    assign _5088 = _5083[6:0];
    assign _5090 = { _5088,
                     _2869 };
    assign _5092 = _5090 ^ _5151;
    assign _5085 = _5083[6:0];
    assign _5087 = { _5085,
                     _2869 };
    assign _5078 = _5073[6:0];
    assign _5080 = { _5078,
                     _2869 };
    assign _5082 = _5080 ^ _5151;
    assign _5075 = _5073[6:0];
    assign _5077 = { _5075,
                     _2869 };
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5071 <= _496;
        else
            _5071 <= _5068;
    end
    assign _5005 = _219[2:2];
    assign _5072 = _5005 ? _5071 : f_eng_d;
    assign _5004 = _5002[7:0];
    assign _5073 = _5004 ^ _5072;
    assign _5074 = _5073[7:7];
    assign _5083 = _5074 ? _5082 : _5077;
    assign _5084 = _5083[7:7];
    assign _5093 = _5084 ? _5092 : _5087;
    assign _5094 = _5093[7:7];
    assign _5103 = _5094 ? _5102 : _5097;
    assign _5104 = _5103[7:7];
    assign _5113 = _5104 ? _5112 : _5107;
    assign _5114 = _5113[7:7];
    assign _5123 = _5114 ? _5122 : _5117;
    assign _5124 = _5123[7:7];
    assign _5133 = _5124 ? _5132 : _5127;
    assign _5134 = _5133[7:7];
    assign _5143 = _5134 ? _5142 : _5137;
    assign _5144 = _5143[7:7];
    assign _5153 = _5144 ? _5152 : _5147;
    assign _5154 = { _496,
                     _5153 };
    assign _4998 = _4984 == _3233;
    assign _5001 = _4998 ? _3185 : _2409;
    assign _5245 = _4984 == _2703;
    assign _5247 = _5245 ? _2409 : _5001;
    assign _5243 = _4993 ? _5242 : _481;
    assign _5248 = _4987 ? _5247 : _5243;
    assign _213 = _5248;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _481 <= _2409;
        else
            _481 <= _213;
    end
    assign _5264 = _4993 ? _2869 : _4996;
    assign _5260 = f_w_rx_pin[2:2];
    assign _5258 = f_w_rx_op == _2703;
    assign _5259 = _2426 & _5258;
    assign _5261 = _5259 & _5260;
    assign _5256 = _5255 | _314;
    assign _5262 = _5256 | _5261;
    assign _5266 = _5262 ? _2922 : _5264;
    assign _5268 = _4987 ? _2869 : _5266;
    assign _214 = _5268;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4996 <= _2869;
        else
            _4996 <= _214;
    end
    assign _5002 = _4996 ? _5001 : _481;
    always @* begin
        case (_4984)
        0:
            _5242 = _5002;
        1:
            _5242 = _5154;
        2:
            _5242 = _5237;
        default:
            _5242 = _5241;
        endcase
    end
    assign _5272 = _5242 == _2409;
    assign _5270 = _4984 == _2614;
    assign _5275 = _5270 ? _5274 : _5272;
    assign _4989 = f_act_en & _2892;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4992 <= _2869;
        else
            _4992 <= _4989;
    end
    assign _4988 = _219[2:2];
    assign _4993 = _4988 ? _4992 : f_eng_push;
    assign _5276 = _4993 ? _5275 : _1830;
    assign _4984 = _219[1:0];
    assign _4986 = _4984 == _2703;
    assign _4987 = _2661 | _4986;
    assign _5278 = _4987 ? _2869 : _5276;
    assign _215 = _5278;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1830 <= _2869;
        else
            _1830 <= _215;
    end
    assign _5281 = _1165 ? _5280 : g_sr;
    assign _5282 = _1020 ? g_sr : _5281;
    assign _5283 = _963 ? _5282 : g_sr;
    assign _5285 = _781 ? _2409 : _5283;
    assign _216 = _5285;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_sr <= _2409;
        else
            g_sr <= _216;
    end
    assign _5279 = g_sr[14:0];
    assign _5280 = { _5279,
                     _1011 };
    assign _5287 = _5280 ^ _223;
    assign _5288 = _5287 & _221;
    assign _5290 = _5288 == _2409;
    assign _5286 = ~ _336;
    assign _5291 = _5286 & _5290;
    assign _5293 = _5291 ? _2922 : _1033;
    assign _5294 = _1165 ? _5293 : _1033;
    assign _5295 = _1020 ? _1033 : _5294;
    assign _5296 = _963 ? _5295 : _1033;
    assign _5298 = _781 ? _2869 : _5296;
    assign _5300 = _779 ? _2869 : _5298;
    assign _217 = _5300;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1033 <= _2869;
        else
            _1033 <= _217;
    end
    assign _219 = host_crc_cfg;
    assign _1824 = _219[1:0];
    assign _1826 = _1824 == _2703;
    assign _1827 = ~ _1826;
    assign _1831 = _1827 ? _1830 : _1033;
    assign _221 = host_lane1_sync_mask;
    assign _223 = host_lane1_sync;
    assign _5333 = g_crc[31:16];
    assign _5334 = _5333 ^ _223;
    assign _5335 = _5334 & _221;
    assign _5337 = _5335 == _2409;
    assign _5308 = _1011 == _4595;
    assign _5309 = ~ _5308;
    assign _5311 = _5307 ? _5310 : g_crc_bad;
    assign _5312 = _1165 ? _5311 : g_crc_bad;
    assign _5313 = _1020 ? g_crc_bad : _5312;
    assign _5314 = _963 ? _5313 : g_crc_bad;
    assign _5316 = _781 ? _2869 : _5314;
    assign _224 = _5316;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_crc_bad <= _2869;
        else
            g_crc_bad <= _224;
    end
    assign _5310 = g_crc_bad | _5309;
    assign _5327 = ~ _5310;
    assign _5326 = g_left == _6523;
    assign _5328 = _5326 ? _5327 : _1030;
    assign _5329 = _5307 ? _5328 : _1030;
    assign _5330 = _1165 ? _5329 : _1030;
    assign _5331 = _1020 ? _1030 : _5330;
    assign _5332 = _963 ? _5331 : _1030;
    assign _5320 = ~ _779;
    assign _5318 = ~ _781;
    assign _5317 = g_rx_push & _336;
    assign _5319 = _5317 & _5318;
    assign _5321 = _5319 & _5320;
    assign _225 = _5321;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_resid_chk <= _2869;
        else
            g_resid_chk <= _225;
    end
    assign _5338 = g_resid_chk ? _5337 : _5332;
    assign _5340 = _781 ? _2869 : _5338;
    assign _5342 = _779 ? _2869 : _5340;
    assign _226 = _5342;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1030 <= _2869;
        else
            _1030 <= _226;
    end
    assign _5407 = _769 ? _2922 : _5405;
    assign _5378 = _1109 ? _5377 : _5345;
    assign _5379 = _1101 ? _5378 : _5345;
    assign _227 = _5379;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5345 <= _2869;
        else
            _5345 <= _227;
    end
    assign _5391 = ~ _5377;
    assign _5389 = ~ f_lane0_out;
    assign _5390 = _5377 ? f_lane0_out : _5389;
    always @* begin
        case (_420)
        0:
            _5392 = _5377;
        1:
            _5392 = _5390;
        2:
            _5392 = _5391;
        default:
            _5392 = _5377;
        endcase
    end
    assign _5393 = _1109 ? _5392 : _2922;
    assign _5394 = _1101 ? _5393 : f_lane0_out;
    assign _5386 = ~ _1100;
    assign _5383 = _420 == _3233;
    assign _5380 = ~ _429;
    assign _5381 = _528 & _5380;
    assign _5384 = _5381 & _5383;
    assign _5385 = _5384 & _711;
    assign _5387 = _5385 & _5386;
    assign _5395 = _5387 ? _5345 : _5394;
    assign _5397 = _727 ? _2922 : _5395;
    assign _5399 = _1084 ? _2922 : _5397;
    assign _5401 = _523 ? _2922 : _5399;
    assign _5403 = _521 ? _2922 : _5401;
    assign _228 = _5403;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _228;
    end
    assign _725 = _544 == f_lane0_out;
    assign _726 = ~ _725;
    assign _719 = _420 == _3233;
    assign _720 = ~ _719;
    assign _716 = ~ _424;
    assign _230 = host_lane0_readback;
    assign _713 = ~ _429;
    assign _714 = _528 & _713;
    assign _715 = _714 & _230;
    assign _717 = _715 & _716;
    assign _721 = _717 & _720;
    assign _722 = _721 & _711;
    assign _727 = _722 & _726;
    assign _5405 = _727 ? _2922 : _1046;
    assign _5408 = _712 ? _5407 : _5405;
    assign _5410 = _523 ? _2869 : _5408;
    assign _5412 = _521 ? _2869 : _5410;
    assign _231 = _5412;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1046 <= _2869;
        else
            _1046 <= _231;
    end
    assign _5415 = _1049 ? _5414 : g_sr_0;
    assign _5416 = _769 ? g_sr_0 : _5415;
    assign _5417 = _712 ? _5416 : g_sr_0;
    assign _5419 = _523 ? _2409 : _5417;
    assign _232 = _5419;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_sr_0 <= _2409;
        else
            g_sr_0 <= _232;
    end
    assign _5413 = g_sr_0[14:0];
    assign _5414 = { _5413,
                     _760 };
    assign _5421 = _5414 ^ _237;
    assign _5422 = _5421 & _235;
    assign _5424 = _5422 == _2409;
    assign _5420 = ~ _392;
    assign _5425 = _5420 & _5424;
    assign _5427 = _5425 ? _2922 : _1043;
    assign _5428 = _1049 ? _5427 : _1043;
    assign _5429 = _769 ? _1043 : _5428;
    assign _5430 = _712 ? _5429 : _1043;
    assign _5432 = _523 ? _2869 : _5430;
    assign _5434 = _521 ? _2869 : _5432;
    assign _233 = _5434;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1043 <= _2869;
        else
            _1043 <= _233;
    end
    assign _235 = host_lane0_sync_mask;
    assign _237 = host_lane0_sync;
    assign _5467 = g_crc_0[31:16];
    assign _5468 = _5467 ^ _237;
    assign _5469 = _5468 & _235;
    assign _5471 = _5469 == _2409;
    assign _5442 = _760 == _5350;
    assign _5443 = ~ _5442;
    assign _5445 = _5441 ? _5444 : g_crc_bad_0;
    assign _5446 = _1049 ? _5445 : g_crc_bad_0;
    assign _5447 = _769 ? g_crc_bad_0 : _5446;
    assign _5448 = _712 ? _5447 : g_crc_bad_0;
    assign _5450 = _523 ? _2869 : _5448;
    assign _238 = _5450;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_crc_bad_0 <= _2869;
        else
            g_crc_bad_0 <= _238;
    end
    assign _5444 = g_crc_bad_0 | _5443;
    assign _5461 = ~ _5444;
    assign _5460 = g_left_0 == _6523;
    assign _5462 = _5460 ? _5461 : _1040;
    assign _5463 = _5441 ? _5462 : _1040;
    assign _5464 = _1049 ? _5463 : _1040;
    assign _5465 = _769 ? _1040 : _5464;
    assign _5466 = _712 ? _5465 : _1040;
    assign _5454 = ~ _521;
    assign _5452 = ~ _523;
    assign _5451 = g_rx_push_0 & _392;
    assign _5453 = _5451 & _5452;
    assign _5455 = _5453 & _5454;
    assign _239 = _5455;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_resid_chk_0 <= _2869;
        else
            g_resid_chk_0 <= _239;
    end
    assign _5472 = g_resid_chk_0 ? _5471 : _5466;
    assign _5474 = _523 ? _2869 : _5472;
    assign _5476 = _521 ? _2869 : _5474;
    assign _240 = _5476;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1040 <= _2869;
        else
            _1040 <= _240;
    end
    assign _242 = host_match_addr;
    assign _1822 = f_rx_sr[7:1];
    assign _1823 = _1822 == _242;
    assign _1818 = _1804[7:7];
    assign _1816 = _1804[6:6];
    assign _1814 = _1804[5:5];
    assign _1812 = _1804[4:4];
    assign _1810 = _1804[3:3];
    assign _1808 = _1804[2:2];
    assign _1806 = _1804[1:1];
    assign _5491 = f_w_rx_op == _3233;
    assign _5489 = f_w_rx_op == _2642;
    assign _5492 = _5489 | _5491;
    assign _5493 = _2426 & _5492;
    assign _5540 = _5493 ? _5539 : _496;
    assign _5542 = _5487 ? _496 : _5540;
    assign _243 = _5542;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1804 <= _496;
        else
            _1804 <= _243;
    end
    assign _1805 = _1804[0:0];
    assign _1807 = _1805 ^ _1806;
    assign _1809 = _1807 ^ _1808;
    assign _1811 = _1809 ^ _1810;
    assign _1813 = _1811 ^ _1812;
    assign _1815 = _1813 ^ _1814;
    assign _1817 = _1815 ^ _1816;
    assign _1819 = _1817 ^ _1818;
    assign _5483 = f_w_rx_pin[1:1];
    assign _5482 = f_w_rx_op == _2614;
    assign _5484 = _5482 & _5483;
    assign _5479 = f_w_rx_pin[2:2];
    assign _5478 = f_w_rx_op == _2703;
    assign _5480 = _5478 & _5479;
    assign _5485 = _5480 | _5484;
    assign _5486 = _2426 & _5485;
    assign _5487 = _2661 | _5486;
    assign _5544 = _5487 ? _2869 : _1820;
    assign _244 = _5544;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1801 <= _2869;
        else
            _1801 <= _244;
    end
    assign _1820 = _1801 ^ _1819;
    assign _1797 = f_rx_sr[7:7];
    assign _1795 = f_rx_sr[6:6];
    assign _1793 = f_rx_sr[5:5];
    assign _1791 = f_rx_sr[4:4];
    assign _1789 = f_rx_sr[3:3];
    assign _1787 = f_rx_sr[2:2];
    assign _1785 = f_rx_sr[1:1];
    assign _1784 = f_rx_sr[0:0];
    assign _1786 = _1784 ^ _1785;
    assign _1788 = _1786 ^ _1787;
    assign _1790 = _1788 ^ _1789;
    assign _1792 = _1790 ^ _1791;
    assign _1794 = _1792 ^ _1793;
    assign _1796 = _1794 ^ _1795;
    assign _1798 = _1796 ^ _1797;
    assign _246 = host_par_run;
    assign f_flag6 = _246 ? _1820 : _1798;
    assign _5582 = f_rx_used + _6523;
    assign _5580 = f_rx_used - _6523;
    assign _5583 = _3838 ? _5582 : _5580;
    assign _5576 = f_rx_rc - _6523;
    assign _5577 = _3852 ? _5576 : f_rx_rc;
    assign _5572 = ~ _314;
    assign _5566 = ~ f_eng_push;
    assign _5567 = _5255 & _5566;
    assign _5555 = _5255 & f_eng_push;
    assign _5554 = _5553 | _5255;
    assign _5556 = _2471 ? _5555 : _5554;
    assign _5549 = ~ _2471;
    assign _5550 = _5549 & _5255;
    assign _5557 = f_eng_wait ? _5556 : _5550;
    assign _5546 = ~ f_eng_push;
    assign _5545 = ~ f_eng_wait;
    assign _5547 = _5545 & _5546;
    assign _5548 = _314 | _5547;
    assign _5559 = _5548 ? _2869 : _5557;
    assign _247 = _5559;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5553 <= _2869;
        else
            _5553 <= _247;
    end
    assign _5568 = _5553 | _5567;
    assign _5565 = f_eng_wait & _2471;
    assign _5569 = _5565 & _5568;
    assign _5562 = ~ f_eng_push;
    assign _5563 = _5562 | _2471;
    assign _5251 = f_w_rx_pin[1:1];
    assign _5249 = ~ f_entry_now;
    assign _5250 = _2444 & _5249;
    assign _5252 = _5250 & _5251;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5255 <= _2869;
        else
            _5255 <= _5252;
    end
    assign _5560 = ~ f_eng_wait;
    assign _5561 = _5560 & _5255;
    assign _5564 = _5561 & _5563;
    assign _5570 = _5564 | _5569;
    assign _248 = _5570;
    assign _5573 = _248 & _5572;
    assign _5571 = ~ _312;
    assign _5574 = _5571 | _5573;
    assign _5585 = _5574 ? _5584 : _5577;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5588 <= _1310;
        else
            _5588 <= _5585;
    end
    assign f_rx_rc = _5588;
    assign _3834 = f_rx_rc == _1310;
    assign _3851 = ~ _3834;
    assign _251 = host_rx_pop;
    assign _3852 = _251 & _3851;
    assign _3837 = ~ _314;
    assign _3835 = ~ _1132;
    assign _5595 = ~ _5594;
    assign _5591 = f_eng_wait | f_eng_push;
    assign _5589 = _1164 | _1246;
    assign _5590 = _1130 | _5589;
    assign _5592 = _5590 | _5591;
    assign _5596 = _5592 & _5595;
    assign f_rx_push = _5596;
    assign _3836 = f_rx_push & _3835;
    assign _3838 = _3836 & _3837;
    assign _5578 = _3838 ^ _3852;
    assign _5584 = _5578 ? _5583 : f_rx_used;
    assign _5597 = _314 ? _5577 : _5584;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5600 <= _1310;
        else
            _5600 <= _5597;
    end
    assign f_rx_used = _5600;
    assign _1132 = f_rx_used == _2609;
    assign _1781 = f_rx_sr[0:0];
    assign _5620 = f_tx_sr[7:1];
    assign _5621 = { vdd,
                     _5620 };
    assign _5616 = f_tx_sr[7:4];
    assign _5617 = { _5726,
                     _5616 };
    assign _5613 = f_tx_sr[7:2];
    assign _5614 = { _2614,
                     _5613 };
    assign _5610 = f_tx_sr[7:1];
    assign _5611 = { vdd,
                     _5610 };
    assign _4099 = f_w_rx_pin[1:0];
    assign _4097 = f_w_rx_op == _2703;
    assign _4100 = _4097 ? _4099 : _2703;
    always @* begin
        case (_4100)
        0:
            _5619 = _5611;
        1:
            _5619 = _5614;
        2:
            _5619 = _5617;
        default:
            _5619 = _1153;
        endcase
    end
    assign _5622 = f_entry_now ? _5621 : _5619;
    assign _5608 = _5068[7:7];
    assign _5607 = _5068[6:6];
    assign _5606 = _5068[5:5];
    assign _5605 = _5068[4:4];
    assign _5604 = _5068[3:3];
    assign _5603 = _5068[2:2];
    assign _5602 = _5068[1:1];
    assign _5601 = _5068[0:0];
    assign _5609 = { _5601,
                     _5602,
                     _5603,
                     _5604,
                     _5605,
                     _5606,
                     _5607,
                     _5608 };
    assign _5068 = f_tx_empty ? _1153 : _4808;
    always @* begin
        case (f_a_tx_op)
        0:
            _5623 = f_tx_sr;
        1:
            _5623 = _5068;
        2:
            _5623 = _5609;
        default:
            _5623 = _5622;
        endcase
    end
    assign _5624 = f_act_en ? _5623 : f_tx_sr;
    assign _254 = _5624;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tx_sr <= _496;
        else
            f_tx_sr <= _254;
    end
    assign _1777 = f_tx_sr[0:0];
    assign _256 = host_cnt_b;
    assign _5637 = _484 + _1157;
    assign _258 = host_cnt_a;
    assign _260 = host_cnt_updown;
    assign _5638 = _260 ? _5637 : _258;
    assign _5635 = _484 - _1157;
    assign _5631 = _1430[30:29];
    assign _5630 = _1423[30:29];
    assign _5632 = _1313 ? _5631 : _5630;
    assign _5628 = _1908[99:98];
    assign _5627 = _1902[99:98];
    assign _5626 = _1896[99:98];
    assign _5625 = _1342[99:98];
    always @* begin
        case (f_winner)
        0:
            _5629 = _5625;
        1:
            _5629 = _5626;
        2:
            _5629 = _5627;
        default:
            _5629 = _5628;
        endcase
    end
    assign _5633 = f_entry_now ? _5632 : _5629;
    always @* begin
        case (_5633)
        0:
            _5639 = _484;
        1:
            _5639 = _5635;
        2:
            _5639 = _5638;
        default:
            _5639 = _256;
        endcase
    end
    assign _5640 = f_act_en ? _5639 : _484;
    assign _261 = _5640;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _484 <= _496;
        else
            _484 <= _261;
    end
    assign _1773 = _484 == _496;
    assign f_tx_head_mark = _4807[8:8];
    assign _5647 = ~ f_tx_empty;
    assign _5649 = _5647 & f_tx_head_mark;
    assign _5644 = f_a_tx_op == _3233;
    assign _5642 = f_a_tx_op == _2642;
    assign _5645 = _5642 | _5644;
    assign _5646 = f_act_en & _5645;
    assign _5650 = _5646 ? _5649 : f_tx_last;
    assign _262 = _5650;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_tx_last <= _2869;
        else
            f_tx_last <= _262;
    end
    assign _1765 = _1342[62:62];
    assign _1764 = _1762 == _2605;
    assign _1766 = _1764 & _1765;
    assign _1770 = _1766 & f_tx_last;
    assign _1771 = ~ _1770;
    assign _1762 = _1342[61:58];
    always @* begin
        case (_1762)
        0:
            _1832 = _1771;
        1:
            _1832 = _1773;
        2:
            _1832 = _1777;
        3:
            _1832 = _1781;
        4:
            _1832 = f_tx_empty;
        5:
            _1832 = _1132;
        6:
            _1832 = f_flag6;
        7:
            _1832 = _1823;
        8:
            _1832 = _561;
        9:
            _1832 = _1040;
        10:
            _1832 = _1043;
        11:
            _1832 = _1046;
        12:
            _1832 = _816;
        13:
            _1832 = _1030;
        14:
            _1832 = _1831;
        default:
            _1832 = _1036;
        endcase
    end
    assign _1833 = _1832 ^ _1765;
    assign _4423 = _4405 & _1833;
    assign _4425 = _4423 | _4424;
    assign _4427 = _4425 | _4426;
    assign _4429 = _4427 | _4428;
    assign _4444 = _4429 ? _4443 : _4436;
    assign _5651 = _4448 ? _4444 : f_pf_loc;
    assign _263 = _5651;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pf_loc <= _1310;
        else
            f_pf_loc <= _263;
    end
    assign _5713 = { f_pf_loc,
                     _5712 };
    assign _5711 = _5710[11:4];
    assign _5714 = _5688 ? _5713 : _5711;
    assign _5715 = f_store_we ? _211 : _5714;
    assign _5717 = f_sweeping ? _5716 : _5715;
    assign _5724 = f_fetch_rd ? _5723 : _5717;
    assign _5810 = _5809[_5724];
    always @(posedge _455) begin
        if (_5824)
            _5825 <= _5810;
    end
    assign _264 = _5825;
    assign _501 = _264[7:0];
    always @* begin
        case (_3071)
        0:
            _5709 = f_pkt_wa0;
        1:
            _5709 = f_pkt_wa1;
        2:
            _5709 = _5696;
        default:
            _5709 = _5696;
        endcase
    end
    assign _5706 = f_pkt_addr0[11:0];
    assign _5826 = f_pkt_addr0[11:0];
    assign _5827 = f_pkt_acc0 ? _5826 : f_pkt_wa0;
    assign _265 = _5827;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pkt_wa0 <= _2713;
        else
            f_pkt_wa0 <= _265;
    end
    assign _5707 = f_pkt_tx_req0 ? _5706 : f_pkt_wa0;
    assign _5700 = f_pkt_addr1[11:0];
    assign _5828 = f_pkt_addr1[11:0];
    assign _5829 = f_pkt_acc1 ? _5828 : f_pkt_wa1;
    assign _266 = _5829;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pkt_wa1 <= _2713;
        else
            f_pkt_wa1 <= _266;
    end
    assign _5701 = f_pkt_tx_req1 ? _5700 : f_pkt_wa1;
    assign _4953 = ~ f_sweeping;
    assign _268 = host_pkt_addr;
    assign _2988 = { gnd,
                     _268 };
    assign _2991 = _2988 < _2990;
    assign _2992 = _271 & _2991;
    assign _5833 = ~ _5832;
    assign _5834 = f_pkt_gh & _5833;
    assign _269 = _5834;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _494 <= _2869;
        else
            _494 <= _269;
    end
    assign _5840 = _3071 == _3233;
    assign _5841 = f_rmw_go & _5840;
    assign _271 = host_pkt_we;
    assign _5835 = _4954 ? _271 : _5832;
    assign _272 = _5835;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5832 <= _2869;
        else
            _5832 <= _272;
    end
    assign _5837 = ~ _5832;
    assign _5818 = f_pkt_tx_req1 | _5674;
    assign _5819 = ~ _5818;
    assign _5815 = f_pkt_tx_req0 | _4576;
    assign _5816 = ~ _5815;
    assign _5817 = _4556 & _5816;
    assign _5820 = _5817 & _5819;
    assign f_pkt_gh = _5820 & _5680;
    assign _5838 = f_pkt_gh & _5837;
    assign _5842 = _5838 | _5841;
    assign _5844 = _5842 ? _2869 : _5680;
    assign _5846 = _4954 ? _2922 : _5844;
    assign _5848 = f_spec_we ? _2869 : _5846;
    assign _273 = _5848;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5680 <= _2869;
        else
            _5680 <= _273;
    end
    assign _5849 = _5680 | _494;
    assign _274 = _5849;
    assign _2993 = _274 | _2992;
    assign _2994 = _276 & _2993;
    assign _4951 = ~ _2994;
    assign _276 = host_pkt_req;
    assign _4952 = _276 & _4951;
    assign _4954 = _4952 & _4953;
    assign _5850 = _4954 ? _268 : _5696;
    assign _277 = _5850;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5696 <= _2713;
        else
            _5696 <= _277;
    end
    assign _5702 = f_pkt_g1 ? _5701 : _5696;
    assign _5708 = f_pkt_g0 ? _5707 : _5702;
    assign _5710 = f_rmw_go ? _5709 : _5708;
    assign _5851 = _5710[3:0];
    assign _278 = _5851;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _500 <= _2605;
        else
            _500 <= _278;
    end
    always @* begin
        case (_500)
        0:
            _517 = _501;
        1:
            _517 = _502;
        2:
            _517 = _503;
        3:
            _517 = _504;
        4:
            _517 = _505;
        5:
            _517 = _506;
        6:
            _517 = _507;
        7:
            _517 = _508;
        8:
            _517 = _509;
        9:
            _517 = _510;
        10:
            _517 = _511;
        11:
            _517 = _512;
        12:
            _517 = _513;
        13:
            _517 = _514;
        14:
            _517 = _515;
        default:
            _517 = _516;
        endcase
    end
    assign _5673 = _358 & _372;
    assign _5674 = _5673 & f_pkt_wv1;
    assign _3084 = f_pkt_addr1 < _2990;
    assign _3085 = ~ _3084;
    assign _3079 = { gnd,
                     _487 };
    assign _280 = host_pkt1_start;
    assign _3078 = { gnd,
                     _280 };
    assign f_pkt_addr1 = _3078 + _3079;
    assign _3081 = f_pkt_addr1[12:12];
    assign _3082 = ~ _3081;
    assign _282 = host_pkt1_len;
    assign _5864 = 12'b000000000001;
    assign _5865 = _487 + _5864;
    assign _5862 = _487 + _5864;
    assign _5860 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5863 = _5860 ? _5862 : _487;
    assign _3073 = _3071 == _2642;
    assign f_pkt_wr1 = f_rmw_go & _3073;
    assign _5853 = f_pkt_wr1 ? _2869 : f_pkt_wv1;
    assign _5855 = f_pkt_acc1 ? _2922 : _5853;
    assign _5857 = f_spec_we ? _2869 : _5855;
    assign _283 = _5857;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pkt_wv1 <= _2869;
        else
            f_pkt_wv1 <= _283;
    end
    assign _3049 = ~ f_pkt_wv1;
    assign _3075 = _3049 | f_pkt_wr1;
    assign _3044 = _358 & _372;
    assign f_pkt_push1 = _1243 & _3044;
    assign _3076 = f_pkt_push1 & _3075;
    assign f_pkt_acc1 = _3076 & _3086;
    assign _5866 = f_pkt_acc1 ? _5865 : _5863;
    assign _5868 = _5859 ? _2713 : _5866;
    assign _284 = _5868;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _487 <= _2713;
        else
            _487 <= _284;
    end
    assign _3077 = _487 < _282;
    assign _3083 = _3077 & _3082;
    assign _3086 = _3083 & _3085;
    assign _5670 = ~ _5669;
    assign _5665 = ~ _5664;
    assign _2953 = _808 | _786;
    assign _5876 = _5859 ? _2922 : _5659;
    assign _5878 = _5874 ? _2869 : _5876;
    assign _285 = _5878;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5659 <= _2869;
        else
            _5659 <= _285;
    end
    assign _5655 = ~ _372;
    assign _5656 = _358 & _5655;
    assign _5660 = _5656 & _5659;
    assign _5661 = _5660 & _2953;
    assign _5666 = _5661 & _5665;
    assign _5671 = _5666 & _5670;
    assign f_pkt_tx_req1 = _5671 & _3086;
    assign _5692 = f_pkt_tx_req1 | _5674;
    assign _5902 = f_pkt_wr0 ? _2869 : f_pkt_wv0;
    assign _475 = 7'b1000000;
    assign _5882 = _475 < _287;
    assign _287 = host_spec_locs;
    assign _5880 = _287 == _3228;
    assign _5883 = _5880 | _5882;
    assign _5885 = _5883 ? _475 : _287;
    assign _5886 = f_spec_we ? _5885 : _478;
    assign _288 = _5886;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _478 <= _475;
        else
            _478 <= _288;
    end
    assign _2990 = { _478,
                     _1310 };
    assign _3108 = f_pkt_addr0 < _2990;
    assign _3109 = ~ _3108;
    assign _3103 = { gnd,
                     _490 };
    assign _290 = host_pkt0_start;
    assign _3102 = { gnd,
                     _290 };
    assign f_pkt_addr0 = _3102 + _3103;
    assign _3105 = f_pkt_addr0[12:12];
    assign _3106 = ~ _3105;
    assign _292 = host_pkt0_len;
    assign _5892 = _490 + _5864;
    assign _5889 = _490 + _5864;
    assign _5887 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5890 = _5887 ? _5889 : _490;
    assign _5893 = f_pkt_acc0 ? _5892 : _5890;
    assign _5895 = _4553 ? _2713 : _5893;
    assign _293 = _5895;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _490 <= _2713;
        else
            _490 <= _293;
    end
    assign _3101 = _490 < _292;
    assign _3107 = _3101 & _3106;
    assign _3110 = _3107 & _3109;
    assign _5898 = f_pkt_g1 ? _2642 : _3233;
    assign _5900 = f_pkt_g0 ? _2703 : _5898;
    assign _294 = _5900;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3071 <= _2703;
        else
            _3071 <= _294;
    end
    assign _3097 = _3071 == _2703;
    assign _3067 = ~ _3066;
    assign f_rmw_go = _3052 & _3067;
    assign f_pkt_wr0 = f_rmw_go & _3097;
    assign _3095 = ~ f_pkt_wv0;
    assign _3099 = _3095 | f_pkt_wr0;
    assign _3090 = _431 & _429;
    assign f_pkt_push0 = _1127 & _3090;
    assign _3100 = f_pkt_push0 & _3099;
    assign f_pkt_acc0 = _3100 & _3110;
    assign _5904 = f_pkt_acc0 ? _2922 : _5902;
    assign _5906 = f_spec_we ? _2869 : _5904;
    assign _295 = _5906;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pkt_wv0 <= _2869;
        else
            f_pkt_wv0 <= _295;
    end
    assign _4575 = _431 & _429;
    assign _4576 = _4575 & f_pkt_wv0;
    assign _5689 = f_pkt_tx_req0 | _4576;
    assign _5690 = ~ _5689;
    assign _5691 = _4556 & _5690;
    assign f_pkt_g1 = _5691 & _5692;
    assign _5907 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5909 = _5859 ? _2869 : _5907;
    assign _5911 = _5874 ? _2869 : _5909;
    assign _296 = _5911;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5669 <= _2869;
        else
            _5669 <= _296;
    end
    assign _5915 = _5669 ? _517 : _5914;
    assign _297 = _5915;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5914 <= _496;
        else
            _5914 <= _297;
    end
    assign _298 = _5914;
    assign _4804 = _4616 == _4044;
    assign _4805 = _4613 & _4804;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4806 <= _1454;
        else
            if (_4805)
                _4806 <= _4606;
    end
    assign _4798 = _4616 == _4038;
    assign _4799 = _4613 & _4798;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4800 <= _1454;
        else
            if (_4799)
                _4800 <= _4606;
    end
    assign _4792 = _4616 == _4032;
    assign _4793 = _4613 & _4792;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4794 <= _1454;
        else
            if (_4793)
                _4794 <= _4606;
    end
    assign _4786 = _4616 == _4026;
    assign _4787 = _4613 & _4786;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4788 <= _1454;
        else
            if (_4787)
                _4788 <= _4606;
    end
    assign _4780 = _4616 == _4020;
    assign _4781 = _4613 & _4780;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4782 <= _1454;
        else
            if (_4781)
                _4782 <= _4606;
    end
    assign _4774 = _4616 == _4014;
    assign _4775 = _4613 & _4774;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4776 <= _1454;
        else
            if (_4775)
                _4776 <= _4606;
    end
    assign _4768 = _4616 == _4008;
    assign _4769 = _4613 & _4768;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4770 <= _1454;
        else
            if (_4769)
                _4770 <= _4606;
    end
    assign _4762 = _4616 == _4002;
    assign _4763 = _4613 & _4762;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4764 <= _1454;
        else
            if (_4763)
                _4764 <= _4606;
    end
    assign _4756 = _4616 == _3996;
    assign _4757 = _4613 & _4756;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4758 <= _1454;
        else
            if (_4757)
                _4758 <= _4606;
    end
    assign _4750 = _4616 == _3990;
    assign _4751 = _4613 & _4750;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4752 <= _1454;
        else
            if (_4751)
                _4752 <= _4606;
    end
    assign _4744 = _4616 == _3984;
    assign _4745 = _4613 & _4744;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4746 <= _1454;
        else
            if (_4745)
                _4746 <= _4606;
    end
    assign _4738 = _4616 == _3978;
    assign _4739 = _4613 & _4738;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4740 <= _1454;
        else
            if (_4739)
                _4740 <= _4606;
    end
    assign _4732 = _4616 == _3972;
    assign _4733 = _4613 & _4732;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4734 <= _1454;
        else
            if (_4733)
                _4734 <= _4606;
    end
    assign _4726 = _4616 == _3966;
    assign _4727 = _4613 & _4726;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4728 <= _1454;
        else
            if (_4727)
                _4728 <= _4606;
    end
    assign _4720 = _4616 == _3960;
    assign _4721 = _4613 & _4720;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4722 <= _1454;
        else
            if (_4721)
                _4722 <= _4606;
    end
    assign _4714 = _4616 == _3954;
    assign _4715 = _4613 & _4714;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4716 <= _1454;
        else
            if (_4715)
                _4716 <= _4606;
    end
    assign _4708 = _4616 == _3948;
    assign _4709 = _4613 & _4708;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4710 <= _1454;
        else
            if (_4709)
                _4710 <= _4606;
    end
    assign _4702 = _4616 == _3942;
    assign _4703 = _4613 & _4702;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4704 <= _1454;
        else
            if (_4703)
                _4704 <= _4606;
    end
    assign _4696 = _4616 == _3936;
    assign _4697 = _4613 & _4696;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4698 <= _1454;
        else
            if (_4697)
                _4698 <= _4606;
    end
    assign _4690 = _4616 == _3930;
    assign _4691 = _4613 & _4690;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4692 <= _1454;
        else
            if (_4691)
                _4692 <= _4606;
    end
    assign _4684 = _4616 == _3924;
    assign _4685 = _4613 & _4684;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4686 <= _1454;
        else
            if (_4685)
                _4686 <= _4606;
    end
    assign _4678 = _4616 == _3918;
    assign _4679 = _4613 & _4678;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4680 <= _1454;
        else
            if (_4679)
                _4680 <= _4606;
    end
    assign _4672 = _4616 == _3912;
    assign _4673 = _4613 & _4672;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4674 <= _1454;
        else
            if (_4673)
                _4674 <= _4606;
    end
    assign _4666 = _4616 == _3906;
    assign _4667 = _4613 & _4666;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4668 <= _1454;
        else
            if (_4667)
                _4668 <= _4606;
    end
    assign _4660 = _4616 == _3900;
    assign _4661 = _4613 & _4660;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4662 <= _1454;
        else
            if (_4661)
                _4662 <= _4606;
    end
    assign _4654 = _4616 == _3894;
    assign _4655 = _4613 & _4654;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4656 <= _1454;
        else
            if (_4655)
                _4656 <= _4606;
    end
    assign _4648 = _4616 == _3888;
    assign _4649 = _4613 & _4648;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4650 <= _1454;
        else
            if (_4649)
                _4650 <= _4606;
    end
    assign _4642 = _4616 == _3882;
    assign _4643 = _4613 & _4642;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4644 <= _1454;
        else
            if (_4643)
                _4644 <= _4606;
    end
    assign _4636 = _4616 == _3876;
    assign _4637 = _4613 & _4636;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4638 <= _1454;
        else
            if (_4637)
                _4638 <= _4606;
    end
    assign _4630 = _4616 == _3870;
    assign _4631 = _4613 & _4630;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4632 <= _1454;
        else
            if (_4631)
                _4632 <= _4606;
    end
    assign _4624 = _4616 == _3161;
    assign _4625 = _4613 & _4624;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4626 <= _1454;
        else
            if (_4625)
                _4626 <= _4606;
    end
    assign _5917 = _4616 + _3161;
    assign _5918 = _4613 ? _5917 : _4616;
    assign _299 = _5918;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4616 <= _3159;
        else
            _4616 <= _299;
    end
    assign _4618 = _4616 == _3159;
    assign _4619 = _4613 & _4618;
    assign _5925 = _1164 & _1246;
    assign _5926 = _5925 ? g_byte : _5923;
    assign _5924 = _5920 ? g_byte : _5923;
    assign _5927 = _1250 ? _5926 : _5924;
    assign _300 = _5927;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5923 <= _496;
        else
            _5923 <= _300;
    end
    assign _6002 = _1164 ? _5923 : g_byte;
    assign _5935 = _5934 ? f_eng_d : _5932;
    assign _5933 = _5929 ? f_eng_d : _5932;
    assign _5936 = _2471 ? _5935 : _5933;
    assign _5937 = _314 ? _5932 : _5936;
    assign _301 = _5937;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5932 <= _496;
        else
            _5932 <= _301;
    end
    assign _5058 = f_rx_sr[0:0];
    assign _5060 = { _5058,
                     _3228 };
    assign _5056 = f_rx_sr[7:7];
    assign _5057 = { _3228,
                     _5056 };
    assign _5061 = f_rx_msb ? _5060 : _5057;
    assign _5051 = f_rx_sr[1:0];
    assign _5053 = { _5051,
                     _1310 };
    assign _5049 = f_rx_sr[7:6];
    assign _5050 = { _1310,
                     _5049 };
    assign _5054 = f_rx_msb ? _5053 : _5050;
    assign _5044 = f_rx_sr[2:0];
    assign _5046 = { _5044,
                     _3159 };
    assign _5042 = f_rx_sr[7:5];
    assign _5043 = { _3159,
                     _5042 };
    assign _5047 = f_rx_msb ? _5046 : _5043;
    assign _5037 = f_rx_sr[3:0];
    assign _5039 = { _5037,
                     _2605 };
    assign _5035 = f_rx_sr[7:4];
    assign _5036 = { _2605,
                     _5035 };
    assign _5040 = f_rx_msb ? _5039 : _5036;
    assign _5030 = f_rx_sr[4:0];
    assign _5032 = { _5030,
                     _729 };
    assign _5028 = f_rx_sr[7:3];
    assign _5029 = { _729,
                     _5028 };
    assign _5033 = f_rx_msb ? _5032 : _5029;
    assign _5023 = f_rx_sr[5:0];
    assign _5025 = { _5023,
                     _2703 };
    assign _5021 = f_rx_sr[7:2];
    assign _5022 = { _2703,
                     _5021 };
    assign _5026 = f_rx_msb ? _5025 : _5022;
    assign _5016 = f_rx_sr[6:0];
    assign _5018 = { _5016,
                     _2869 };
    assign _5014 = f_rx_sr[7:1];
    assign _5015 = { _2869,
                     _5014 };
    assign _5019 = f_rx_msb ? _5018 : _5015;
    assign _5941 = f_a_rx_op == _3233;
    assign _5943 = _5941 ? _2922 : f_rx_msb;
    assign _5939 = f_a_rx_op == _2642;
    assign _5945 = _5939 ? _2869 : _5943;
    assign _5946 = f_act_en ? _5945 : f_rx_msb;
    assign _302 = _5946;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_rx_msb <= _2869;
        else
            f_rx_msb <= _302;
    end
    assign _5012 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _5007 = f_rx_n[2:0];
    assign _5008 = _729 - _5007;
    always @* begin
        case (_5008)
        0:
            _5062 = _5012;
        1:
            _5062 = _5019;
        2:
            _5062 = _5026;
        3:
            _5062 = _5033;
        4:
            _5062 = _5040;
        5:
            _5062 = _5047;
        6:
            _5062 = _5054;
        default:
            _5062 = _5061;
        endcase
    end
    assign _5964 = _5539[3:0];
    assign _5963 = f_rx_sr[3:0];
    assign _5965 = { _5963,
                     _5964 };
    assign _5961 = _5539[1:0];
    assign _5960 = f_rx_sr[5:0];
    assign _5962 = { _5960,
                     _5961 };
    assign _5958 = _5539[0:0];
    assign _5957 = f_rx_sr[6:0];
    assign _5959 = { _5957,
                     _5958 };
    always @* begin
        case (_5533)
        0:
            _5966 = _5959;
        1:
            _5966 = _5962;
        2:
            _5966 = _5965;
        default:
            _5966 = _5539;
        endcase
    end
    assign _5954 = f_rx_sr[7:4];
    assign _5953 = _5539[3:0];
    assign _5955 = { _5953,
                     _5954 };
    assign _5951 = f_rx_sr[7:2];
    assign _5950 = _5539[1:0];
    assign _5952 = { _5950,
                     _5951 };
    assign _5948 = f_rx_sr[7:1];
    always @* begin
        case (_5533)
        0:
            _5538 = _1157;
        1:
            _5538 = _4102;
        2:
            _5538 = _4103;
        default:
            _5538 = _1153;
        endcase
    end
    assign _5521 = _5519[7:4];
    assign _5522 = { _2605,
                     _5521 };
    assign _5517 = _5515[7:2];
    assign _5518 = { _2703,
                     _5517 };
    assign _5513 = _5511[7:1];
    assign _5514 = { _2869,
                     _5513 };
    assign _304 = host_rx_inv;
    assign _5508 = { _304,
                     _304 };
    assign _5509 = { _5508,
                     _5508 };
    assign _5510 = { _5509,
                     _5509 };
    assign _5511 = f_pins_s ^ _5510;
    assign _5507 = _5504[0:0];
    assign _5515 = _5507 ? _5514 : _5511;
    assign _5506 = _5504[1:1];
    assign _5519 = _5506 ? _5518 : _5515;
    assign _5505 = _5504[2:2];
    assign _5523 = _5505 ? _5522 : _5519;
    assign _5539 = _5523 & _5538;
    assign _5947 = _5539[0:0];
    assign _5949 = { _5947,
                     _5948 };
    always @* begin
        case (_5533)
        0:
            _5956 = _5949;
        1:
            _5956 = _5952;
        2:
            _5956 = _5955;
        default:
            _5956 = _5539;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5967 = f_rx_sr;
        1:
            _5967 = _5956;
        2:
            _5967 = _5966;
        default:
            _5967 = f_rx_sr;
        endcase
    end
    assign _5968 = f_act_en ? _5967 : f_rx_sr;
    assign _305 = _5968;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_rx_sr <= _496;
        else
            f_rx_sr <= _305;
    end
    assign _5063 = f_partial ? _5062 : f_rx_sr;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_eng_d <= _496;
        else
            f_eng_d <= _5063;
    end
    assign _5934 = f_eng_wait & f_eng_push;
    assign _5997 = _5934 ? f_eng_wait : _2869;
    assign _5928 = ~ f_eng_wait;
    assign _5929 = _5928 & f_eng_push;
    assign _5995 = _5929 ? _2922 : f_eng_wait;
    assign _5984 = _5982[3:0];
    assign _5531 = _307[4:3];
    assign _307 = host_rx_group;
    assign _5528 = _307[2:0];
    assign _5504 = _5503[2:0];
    assign _5529 = _5504 == _5528;
    assign _5532 = _5529 ? _5531 : _2703;
    assign _5502 = _309[39:35];
    assign _5501 = _309[34:30];
    assign _5500 = _309[29:25];
    assign _5499 = _309[24:20];
    assign _5498 = _309[19:15];
    assign _5497 = _309[14:10];
    assign _5496 = _309[9:5];
    assign _309 = host_rx_map;
    assign _5495 = _309[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5503 = _5495;
        1:
            _5503 = _5496;
        2:
            _5503 = _5497;
        3:
            _5503 = _5498;
        4:
            _5503 = _5499;
        5:
            _5503 = _5500;
        6:
            _5503 = _5501;
        default:
            _5503 = _5502;
        endcase
    end
    assign _5524 = _5503[4:3];
    assign _5526 = _5524 == _2703;
    assign _5527 = ~ _5526;
    assign _5533 = _5527 ? _5524 : _5532;
    always @* begin
        case (_5533)
        0:
            _5981 = _3161;
        1:
            _5981 = _3870;
        2:
            _5981 = _3882;
        default:
            _5981 = _3906;
        endcase
    end
    assign _5976 = { gnd,
                     f_rx_n };
    assign _5982 = _5976 + _5981;
    assign _5983 = _3906 < _5982;
    assign _5986 = _5983 ? _2488 : _5984;
    assign _5972 = f_a_rx_op == _2614;
    assign _5974 = _5972 ? _2605 : f_rx_n;
    assign _5970 = f_a_rx_op == _3233;
    assign _5987 = _5970 ? _5986 : _5974;
    assign _5969 = f_a_rx_op == _2642;
    assign _5988 = _5969 ? _5986 : _5987;
    assign _5989 = f_act_en ? _5988 : f_rx_n;
    assign _310 = _5989;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_rx_n <= _2605;
        else
            f_rx_n <= _310;
    end
    assign _2458 = f_rx_n == _2605;
    assign _2459 = ~ _2458;
    assign _2449 = _1908[102:100];
    assign _2448 = _1902[102:100];
    assign _2447 = _1896[102:100];
    assign _2446 = _1342[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2446;
        1:
            f_w_rx_pin = _2447;
        2:
            f_w_rx_pin = _2448;
        default:
            f_w_rx_pin = _2449;
        endcase
    end
    assign _2451 = f_w_rx_pin[0:0];
    assign _2445 = ~ f_entry_now;
    assign f_partial = _2445 & _2451;
    assign _2453 = ~ f_partial;
    assign _2460 = _2453 | _2459;
    assign _2438 = _1908[97:96];
    assign _2437 = _1902[97:96];
    assign _2436 = _1896[97:96];
    assign _2435 = _1342[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2435;
        1:
            f_w_rx_op = _2436;
        2:
            f_w_rx_op = _2437;
        default:
            f_w_rx_op = _2438;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _2703 : f_w_rx_op;
    assign _2443 = f_a_rx_op == _2614;
    assign _2444 = f_act_en & _2443;
    assign _2461 = _2444 & _2460;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_eng_push <= _2869;
        else
            f_eng_push <= _2461;
    end
    assign _2470 = f_eng_wait | f_eng_push;
    assign _2467 = _1164 | _1246;
    assign _2468 = ~ _2467;
    assign _2466 = ~ _1130;
    assign _2469 = _2466 & _2468;
    assign _2471 = _2469 & _2470;
    assign _5998 = _2471 ? _5997 : _5995;
    assign _312 = host_rx_commit;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5992 <= _2869;
        else
            _5992 <= f_viol_now;
    end
    assign _313 = _5992;
    assign _5993 = _313 & _312;
    assign _314 = _5993;
    assign _6000 = _314 ? _2869 : _5998;
    assign _315 = _6000;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_eng_wait <= _2869;
        else
            f_eng_wait <= _315;
    end
    assign _6001 = f_eng_wait ? _5932 : f_eng_d;
    assign _6003 = _1250 ? _6002 : _6001;
    assign _6004 = _1130 ? g_byte_0 : _6003;
    assign _316 = _6004;
    assign _317 = _316;
    assign _4605 = { gnd,
                     _317 };
    assign _319 = host_tx_data;
    assign _321 = host_tx_mark;
    assign _4604 = { _321,
                     _319 };
    assign _4606 = _377 ? _4605 : _4604;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4620 <= _1454;
        else
            if (_4619)
                _4620 <= _4606;
    end
    assign _6010 = _4603 + _3161;
    assign _6007 = ~ f_tx_empty;
    assign _2937 = ~ _372;
    assign _2938 = _358 & _2937;
    assign _2939 = ~ _2938;
    assign _2940 = _2936 & _2939;
    assign _2930 = ~ _429;
    assign _2931 = _431 & _2930;
    assign _2932 = ~ _2931;
    assign _2933 = _2929 & _2932;
    assign _2941 = _2933 | _2940;
    assign _2891 = f_a_tx_op == _3233;
    assign _2885 = _1430[28:27];
    assign _2884 = _1423[28:27];
    assign _2886 = _1313 ? _2885 : _2884;
    assign _2882 = _1908[95:94];
    assign _2881 = _1902[95:94];
    assign _2880 = _1896[95:94];
    assign _2879 = _1342[95:94];
    always @* begin
        case (f_winner)
        0:
            _2883 = _2879;
        1:
            _2883 = _2880;
        2:
            _2883 = _2881;
        default:
            _2883 = _2882;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2886 : _2883;
    assign _2889 = f_a_tx_op == _2642;
    assign _2892 = _2889 | _2891;
    assign _6005 = f_act_en & _2892;
    assign _6006 = _6005 | _2941;
    assign _322 = _6006;
    assign _6008 = _322 & _6007;
    assign _6011 = _6008 ? _6010 : _4603;
    assign _323 = _6011;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4603 <= _3159;
        else
            _4603 <= _323;
    end
    always @* begin
        case (_4603)
        0:
            _4807 = _4620;
        1:
            _4807 = _4626;
        2:
            _4807 = _4632;
        3:
            _4807 = _4638;
        4:
            _4807 = _4644;
        5:
            _4807 = _4650;
        6:
            _4807 = _4656;
        7:
            _4807 = _4662;
        8:
            _4807 = _4668;
        9:
            _4807 = _4674;
        10:
            _4807 = _4680;
        11:
            _4807 = _4686;
        12:
            _4807 = _4692;
        13:
            _4807 = _4698;
        14:
            _4807 = _4704;
        15:
            _4807 = _4710;
        16:
            _4807 = _4716;
        17:
            _4807 = _4722;
        18:
            _4807 = _4728;
        19:
            _4807 = _4734;
        20:
            _4807 = _4740;
        21:
            _4807 = _4746;
        22:
            _4807 = _4752;
        23:
            _4807 = _4758;
        24:
            _4807 = _4764;
        25:
            _4807 = _4770;
        26:
            _4807 = _4776;
        27:
            _4807 = _4782;
        28:
            _4807 = _4788;
        29:
            _4807 = _4794;
        30:
            _4807 = _4800;
        default:
            _4807 = _4806;
        endcase
    end
    assign _4808 = _4807[7:0];
    assign _4599 = ~ _372;
    assign _4600 = _358 & _4599;
    assign _4809 = _4600 ? _298 : _4808;
    assign _324 = _5664;
    assign _2914 = ~ _324;
    assign _2912 = ~ _372;
    assign _2913 = _358 & _2912;
    assign _2915 = _2913 ? _2914 : f_tx_empty;
    assign _4811 = _2915 ? _1153 : _4809;
    assign _6018 = g_byte[7:1];
    assign _6019 = { _1011,
                     _6018 };
    assign _6016 = g_byte[6:0];
    assign _6017 = { _6016,
                     _1011 };
    assign _6020 = _327 ? _6019 : _6017;
    assign _6021 = _1189 ? _6020 : _6015;
    assign _6022 = _1180 ? _6021 : _6015;
    assign _6023 = _1165 ? _6022 : _6015;
    assign _6024 = _1020 ? _6015 : _6023;
    assign _6012 = g_data_left ? _4812 : g_byte;
    assign _6013 = _993 ? g_byte : _6012;
    assign _6014 = _1225 ? _6013 : g_byte;
    assign _6015 = _1217 ? _6014 : g_byte;
    assign _6025 = _963 ? _6024 : _6015;
    assign _325 = _6025;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_byte <= _496;
        else
            g_byte <= _325;
    end
    assign _4812 = _2910 ? _4811 : g_byte;
    assign _4813 = _4812[0:0];
    assign _4821 = { _4813,
                     _4814,
                     _4815,
                     _4816,
                     _4817,
                     _4818,
                     _4819,
                     _4820 };
    assign _327 = host_lane1_lsb_first;
    assign _4822 = _327 ? _4812 : _4821;
    assign _4823 = _4822[0:0];
    assign _6033 = g_bitpos + _770;
    assign _6034 = _1189 ? _6033 : _6031;
    assign _6035 = _1180 ? _6034 : _6031;
    assign _6036 = _1165 ? _6035 : _6031;
    assign _6037 = _1020 ? _6031 : _6036;
    assign _6027 = g_bitpos + _770;
    assign _6028 = g_data_left ? _6027 : g_bitpos;
    assign _6029 = _993 ? g_bitpos : _6028;
    assign _6030 = _1225 ? _6029 : g_bitpos;
    assign _6031 = _1217 ? _6030 : g_bitpos;
    assign _6038 = _963 ? _6037 : _6031;
    assign _6040 = _781 ? _729 : _6038;
    assign _328 = _6040;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_bitpos <= _729;
        else
            g_bitpos <= _328;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4831 = _4823;
        1:
            _4831 = _4824;
        2:
            _4831 = _4825;
        3:
            _4831 = _4826;
        4:
            _4831 = _4827;
        5:
            _4831 = _4828;
        6:
            _4831 = _4829;
        default:
            _4831 = _4830;
        endcase
    end
    assign _330 = host_lane1_crc_inv;
    assign _332 = host_lane1_init;
    assign _6093 = g_crc[30:0];
    assign _6095 = { _6093,
                     _2869 };
    assign _6086 = g_crc[31:31];
    assign _6087 = _1011 ^ _6086;
    assign _6089 = _6087 ? _341 : _2697;
    assign _6083 = g_crc[30:0];
    assign _6085 = { _6083,
                     _2869 };
    assign _6090 = _6085 ^ _6089;
    assign _334 = host_lane1_len_pos;
    assign _6079 = g_cnt[5:0];
    assign _6080 = _6079 < _334;
    assign _6081 = ~ _6080;
    assign _6074 = g_cnt[15:6];
    assign _6076 = _6074 == _3200;
    assign _6077 = ~ _6076;
    assign _336 = host_lane1_crc_resid;
    assign _6073 = ~ _336;
    assign _6078 = _6073 | _6077;
    assign _6082 = _6078 | _6081;
    assign _6091 = _6082 ? _6090 : _6072;
    assign _6092 = _1180 ? _6091 : _6072;
    assign _338 = host_lane1_crc_width;
    assign _6050 = g_left - _6523;
    assign _6051 = _5307 ? _6050 : _6048;
    assign _6052 = _1165 ? _6051 : _6048;
    assign _6053 = _1020 ? _6048 : _6052;
    assign _6044 = g_left - _6523;
    assign _6045 = g_data_left ? g_left : _6044;
    assign _6046 = _993 ? g_left : _6045;
    assign _6047 = _1225 ? _6046 : g_left;
    assign _6048 = _1217 ? _6047 : g_left;
    assign _6054 = _963 ? _6053 : _6048;
    assign _6055 = _6042 ? _338 : _6054;
    assign _6057 = _781 ? _1310 : _6055;
    assign _339 = _6057;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_left <= _1310;
        else
            g_left <= _339;
    end
    assign _1223 = g_left == _1310;
    assign _1224 = ~ _1223;
    assign _5305 = ~ g_data_left;
    assign _5304 = _963 & _1165;
    assign _5306 = _5304 & _5305;
    assign _5307 = _5306 & _1224;
    assign _6096 = _5307 ? _6095 : _6092;
    assign _1165 = ~ _993;
    assign _6097 = _1165 ? _6096 : _6072;
    assign _6098 = _1020 ? _6072 : _6097;
    assign _341 = host_lane1_poly;
    assign _6064 = g_crc[31:31];
    assign _6065 = _4833 ^ _6064;
    assign _6067 = _6065 ? _341 : _2697;
    assign _6061 = g_crc[30:0];
    assign _6063 = { _6061,
                     _2869 };
    assign _6068 = _6063 ^ _6067;
    assign _6058 = g_crc[30:0];
    assign _6060 = { _6058,
                     _2869 };
    assign _6069 = g_data_left ? _6068 : _6060;
    assign _6070 = _993 ? g_crc : _6069;
    assign _6071 = _1225 ? _6070 : g_crc;
    assign _6072 = _1217 ? _6071 : g_crc;
    assign _6099 = _963 ? _6098 : _6072;
    assign _6100 = _781 ? _332 : _6099;
    assign _6102 = _779 ? _2697 : _6100;
    assign _342 = _6102;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_crc <= _2697;
        else
            g_crc <= _342;
    end
    assign _4594 = g_crc[31:31];
    assign _4595 = _4594 ^ _330;
    assign _4832 = g_data_left ? _4831 : _4595;
    assign _4833 = _993 ? _1017 : _4832;
    assign _6103 = _1225 ? _4833 : g_last;
    assign _6104 = _1217 ? _6103 : g_last;
    assign _6106 = _963 ? _6105 : _6104;
    assign _6108 = _781 ? _2922 : _6106;
    assign _343 = _6108;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_last <= vdd;
        else
            g_last <= _343;
    end
    assign _1016 = ~ g_last;
    assign _1013 = _350 == _2642;
    assign _1017 = _1013 ? _1016 : gnd;
    assign _6110 = _366 == _2642;
    assign _6111 = _6110 ? _799 : g_prev;
    assign _6112 = _963 ? _6111 : g_prev;
    assign _6114 = _781 ? _2922 : _6112;
    assign _344 = _6114;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_prev <= vdd;
        else
            g_prev <= _344;
    end
    assign _1010 = _799 == g_prev;
    assign _6115 = _892 ? _799 : _1006;
    assign _6116 = _963 ? _1006 : _6115;
    assign _345 = _6116;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1006 <= _2869;
        else
            _1006 <= _345;
    end
    assign _1002 = ~ _892;
    assign _6118 = _892 ? _2922 : _1000;
    assign _6120 = _963 ? _2869 : _6118;
    assign _6122 = _781 ? _2869 : _6120;
    assign _346 = _6122;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1000 <= _2869;
        else
            _1000 <= _346;
    end
    assign _996 = ~ _368;
    assign _997 = _810 & _996;
    assign _1001 = _997 & _1000;
    assign _1003 = _1001 & _1002;
    assign _1007 = _1003 ? _1006 : _799;
    assign _995 = _366 == _2642;
    assign _1011 = _995 ? _1010 : _1007;
    assign _1018 = _1011 == _1017;
    assign _1019 = ~ _1018;
    assign _1020 = _993 & _1019;
    assign _6133 = _1020 ? _6128 : _6132;
    assign _6124 = g_cnt + _6684;
    assign _6125 = g_data_left ? _6124 : g_cnt;
    assign _6126 = _993 ? g_cnt : _6125;
    assign _6127 = _1225 ? _6126 : g_cnt;
    assign _6128 = _1217 ? _6127 : g_cnt;
    assign _6134 = _963 ? _6133 : _6128;
    assign _6136 = _781 ? _2409 : _6134;
    assign _347 = _6136;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_cnt <= _2409;
        else
            g_cnt <= _347;
    end
    assign g_data_left = g_cnt < _1178;
    assign _1218 = _993 | g_data_left;
    assign _1225 = _1218 | _1224;
    assign _6153 = _1225 ? _6152 : g_run;
    assign _6154 = _1217 ? _6153 : g_run;
    assign _6172 = _963 ? _6171 : _6154;
    assign _6174 = _781 ? _729 : _6172;
    assign _348 = _6174;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_run <= _729;
        else
            g_run <= _348;
    end
    assign _992 = g_run == _188;
    assign _350 = host_lane1_stuff;
    assign _987 = _350 == _2703;
    assign _988 = ~ _987;
    assign _993 = _988 & _992;
    assign _2906 = ~ _993;
    assign _2907 = _2906 & g_data_left;
    assign _2910 = _2907 & _2909;
    assign _959 = ~ _953;
    assign _960 = _956 & _959;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _956 <= _2869;
        else
            _956 <= _953;
    end
    assign _957 = ~ _956;
    assign _949 = _532[7:7];
    assign _948 = _532[6:6];
    assign _947 = _532[5:5];
    assign _946 = _532[4:4];
    assign _945 = _532[3:3];
    assign _944 = _532[2:2];
    assign _943 = _532[1:1];
    assign _942 = _532[0:0];
    assign _352 = host_lane1_clk_pin;
    always @* begin
        case (_352)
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
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _953 <= _2869;
        else
            _953 <= _950;
    end
    assign _958 = _953 & _957;
    assign _354 = host_lane1_clk_edge;
    assign _961 = _354 ? _960 : _958;
    assign _1213 = g_ph == _2409;
    assign _917 = _892 & _916;
    assign _918 = _917 & g_hoff;
    assign _1210 = ~ _918;
    assign _1209 = ~ _912;
    assign _1211 = _1209 & _1210;
    assign _1214 = _1211 & _1213;
    assign _1215 = _813 ? vdd : _1214;
    assign _1216 = _368 ? _961 : _1215;
    assign _1207 = ~ _372;
    assign _1206 = _786 | _1205;
    assign _1208 = _1206 & _1207;
    assign _1217 = _1208 & _1216;
    assign _2934 = _1217 & _2910;
    assign _2936 = _2934 & _2935;
    assign _6175 = ~ _372;
    assign _6176 = _358 & _6175;
    assign _6177 = _6176 & _2936;
    assign _6181 = _6177 ? _2869 : _6179;
    assign _5859 = _426 == _3000;
    assign _6183 = _5859 ? _2869 : _6181;
    assign _5872 = _426 == _732;
    assign _5870 = _426 == _2999;
    assign _5873 = _5870 | _5872;
    assign _5874 = _5873 | _463;
    assign _6185 = _5874 ? _2869 : _6183;
    assign _355 = _6185;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _5664 <= _2869;
        else
            _5664 <= _355;
    end
    assign _6187 = _5664 | _6186;
    assign _356 = _6187;
    assign _1202 = ~ _372;
    assign _358 = host_pkt1_en;
    assign _1203 = _358 & _1202;
    assign _1204 = _808 & _1203;
    assign _1205 = _1204 & _356;
    assign _4861 = _808 & _806;
    assign _4860 = _786 | _816;
    assign _4862 = _4860 | _4861;
    assign _4863 = _4862 | _1205;
    assign _4865 = _4863 & _4864;
    assign _6198 = _4865 ? _6197 : g_ph;
    assign _6200 = _781 ? _2409 : _6198;
    assign _359 = _6200;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_ph <= _2409;
        else
            g_ph <= _359;
    end
    assign _913 = g_ph < _898;
    assign _843 = _583[7:7];
    assign _842 = _583[6:6];
    assign _841 = _583[5:5];
    assign _840 = _583[4:4];
    assign _839 = _583[3:3];
    assign _838 = _583[2:2];
    assign _837 = _583[1:1];
    assign _836 = _583[0:0];
    always @* begin
        case (_364)
        0:
            _844 = _836;
        1:
            _844 = _837;
        2:
            _844 = _838;
        3:
            _844 = _839;
        4:
            _844 = _840;
        5:
            _844 = _841;
        6:
            _844 = _842;
        default:
            _844 = _843;
        endcase
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _847 <= _2869;
        else
            _847 <= _844;
    end
    assign _848 = _847 == _799;
    assign _867 = ~ g_hoff;
    assign _868 = _867 & _848;
    assign _916 = _868 ? _915 : _913;
    assign _907 = _872[17:0];
    assign _905 = _872[18:18];
    assign _906 = ~ _905;
    assign _908 = { _906,
                    _907 };
    assign _903 = _900[17:0];
    assign _894 = _362[15:1];
    assign _895 = { _2869,
                    _894 };
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _898 <= _2409;
        else
            _898 <= _895;
    end
    assign _900 = { gnd,
                    _898,
                    _2642 };
    assign _901 = _900[18:18];
    assign _902 = ~ _901;
    assign _904 = { _902,
                    _903 };
    assign _909 = _904 < _908;
    assign _6201 = _909 | _916;
    assign _6202 = _892 & _6201;
    assign _6207 = _6202 ? _6206 : _6205;
    assign _6209 = _781 ? _2869 : _6207;
    assign _360 = _6209;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_hoff <= _2869;
        else
            g_hoff <= _360;
    end
    assign _850 = g_hoff & _849;
    assign _866 = _850 ? _865 : _864;
    assign _872 = { _866,
                    _871,
                    vdd };
    assign _873 = _872[18:18];
    assign _874 = ~ _873;
    assign _876 = { _874,
                    _875 };
    assign _831 = _828[17:0];
    assign _824 = { _729,
                    _362 };
    assign _362 = host_lane1_div_int;
    assign _820 = _362[15:1];
    assign _822 = { _2703,
                    _820,
                    _2703 };
    assign _825 = _822 - _824;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _828 <= _633;
        else
            _828 <= _825;
    end
    assign _829 = _828[18:18];
    assign _830 = ~ _829;
    assign _832 = { _830,
                    _831 };
    assign _877 = _832 < _876;
    assign _891 = _877 & _890;
    assign _816 = g_mode == _2614;
    assign _817 = _786 | _816;
    assign _814 = _806 & _810;
    assign _818 = _814 & _817;
    assign _892 = _818 & _891;
    assign _910 = _892 & _909;
    assign _912 = _910 & _911;
    assign _938 = _912 ? _937 : _936;
    assign _810 = _366 == _3233;
    assign _811 = ~ _810;
    assign _808 = g_mode == _2642;
    assign _812 = _808 | _811;
    assign _805 = ~ _368;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _802 <= _2869;
        else
            _802 <= _799;
    end
    assign _795 = _532[7:7];
    assign _794 = _532[6:6];
    assign _793 = _532[5:5];
    assign _792 = _532[4:4];
    assign _791 = _532[3:3];
    assign _790 = _532[2:2];
    assign _789 = _532[1:1];
    assign _788 = _532[0:0];
    assign _364 = host_lane1_data_pin;
    always @* begin
        case (_364)
        0:
            _796 = _788;
        1:
            _796 = _789;
        2:
            _796 = _790;
        3:
            _796 = _791;
        4:
            _796 = _792;
        5:
            _796 = _793;
        6:
            _796 = _794;
        default:
            _796 = _795;
        endcase
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _799 <= _2869;
        else
            _799 <= _796;
    end
    assign _803 = _799 ^ _802;
    assign _804 = _372 & _803;
    assign _806 = _804 & _805;
    assign _813 = _806 & _812;
    assign _941 = _813 ? _940 : _938;
    assign _962 = _368 ? _961 : _941;
    assign _366 = host_lane1_code;
    assign _970 = _366 == _3233;
    assign _971 = ~ _970;
    assign _368 = host_lane1_clk_pin_en;
    assign _967 = ~ _368;
    assign _370 = host_lane1_readback;
    assign _372 = host_lane1_dir;
    assign _964 = ~ _372;
    assign _965 = _786 & _964;
    assign _966 = _965 & _370;
    assign _968 = _966 & _967;
    assign _972 = _968 & _971;
    assign _973 = _972 & _962;
    assign _978 = _973 & _977;
    assign _6219 = _978 ? _2703 : _6217;
    assign _6271 = _963 ? _6270 : _6219;
    assign _1200 = _426 == _2999;
    assign _6273 = _1200 ? _2703 : _6271;
    assign _6042 = _426 == _2998;
    assign _6280 = _6042 ? _6279 : _6273;
    assign _781 = _426 == _3000;
    assign _6287 = _781 ? _6286 : _6280;
    assign _778 = _426 == _732;
    assign _779 = _778 | _463;
    assign _6289 = _779 ? _2703 : _6287;
    assign _373 = _6289;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_mode <= _2703;
        else
            g_mode <= _373;
    end
    assign _786 = g_mode == _3233;
    assign _787 = _786 & _372;
    assign _963 = _787 & _962;
    assign _1166 = _963 & _1165;
    assign _1180 = _1166 & g_data_left;
    assign _1189 = _1180 & _1188;
    assign g_rx_push = _1189 & _1194;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_push_r <= _2869;
        else
            g_push_r <= g_rx_push;
    end
    assign _1243 = g_push_r | _1242;
    assign _1246 = _1243 & _1245;
    assign _5919 = ~ _1164;
    assign _5920 = _5919 & _1246;
    assign _6291 = _5920 ? _2922 : _1164;
    assign _6294 = _1250 ? _6293 : _6291;
    assign _374 = _6294;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1164 <= _2869;
        else
            _1164 <= _374;
    end
    assign _1249 = _1164 | _1246;
    assign _1248 = ~ _1130;
    assign _1250 = _1248 & _1249;
    assign _1128 = _431 & _429;
    assign _1129 = ~ _1128;
    assign _1122 = ~ g_rx_push_0;
    assign _1116 = g_bitpos_0 + _770;
    assign _1111 = ~ _742;
    assign g_tx_bit_0 = _1101 & _1109;
    assign _1112 = g_tx_bit_0 & _1111;
    assign _1113 = _1112 & g_data_left_0;
    assign _1114 = _1073 | _1113;
    assign _1117 = _1114 ? _1116 : g_bitpos_0;
    assign _1119 = _1117 == _729;
    assign _1120 = ~ _1119;
    assign _1085 = _1084 & _429;
    assign _1121 = _1085 & _1120;
    assign _1123 = _1121 & _1122;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1126 <= _2869;
        else
            _1126 <= _1123;
    end
    assign _1078 = g_bitpos_0 == _2998;
    assign g_rx_push_0 = _1073 & _1078;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_push_r_0 <= _2869;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1127 = g_push_r_0 | _1126;
    assign _1130 = _1127 & _1129;
    assign _5593 = _1130 | _1250;
    assign _376 = host_rx_to_tx;
    assign _5594 = _376 & _5593;
    assign _377 = _5594;
    assign _4611 = _377 | _4610;
    assign _4613 = _4611 & _4612;
    assign _6295 = _4613 ^ _6008;
    assign _6301 = _6295 ? _6300 : _378;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _6304 <= _1310;
        else
            _6304 <= _6301;
    end
    assign _378 = _6304;
    assign f_tx_empty = _378 == _1310;
    assign _2901 = ~ _429;
    assign _2902 = _431 & _2901;
    assign _2904 = _2902 ? _2903 : f_tx_empty;
    assign _5355 = _2904 ? _1153 : _5353;
    assign _6311 = g_byte_0[7:1];
    assign _6312 = { _760,
                     _6311 };
    assign _6309 = g_byte_0[6:0];
    assign _6310 = { _6309,
                     _760 };
    assign _6313 = _381 ? _6312 : _6310;
    assign _6314 = _1073 ? _6313 : _6308;
    assign _6315 = _1064 ? _6314 : _6308;
    assign _6316 = _1049 ? _6315 : _6308;
    assign _6317 = _769 ? _6308 : _6316;
    assign _6305 = g_data_left_0 ? _5356 : g_byte_0;
    assign _6306 = _742 ? g_byte_0 : _6305;
    assign _6307 = _1109 ? _6306 : g_byte_0;
    assign _6308 = _1101 ? _6307 : g_byte_0;
    assign _6318 = _712 ? _6317 : _6308;
    assign _379 = _6318;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_byte_0 <= _496;
        else
            g_byte_0 <= _379;
    end
    assign _5356 = _2899 ? _5355 : g_byte_0;
    assign _5357 = _5356[0:0];
    assign _5365 = { _5357,
                     _5358,
                     _5359,
                     _5360,
                     _5361,
                     _5362,
                     _5363,
                     _5364 };
    assign _381 = host_lane0_lsb_first;
    assign _5366 = _381 ? _5356 : _5365;
    assign _5367 = _5366[0:0];
    assign _6326 = g_bitpos_0 + _770;
    assign _383 = host_lane0_skip;
    assign _1069 = g_cnt_0[5:0];
    assign _1070 = _1069 < _383;
    assign _1071 = ~ _1070;
    assign _1065 = g_cnt_0[15:6];
    assign _1067 = _1065 == _3200;
    assign _1068 = ~ _1067;
    assign _1072 = _1068 | _1071;
    assign _1073 = _1064 & _1072;
    assign _6327 = _1073 ? _6326 : _6324;
    assign _6328 = _1064 ? _6327 : _6324;
    assign _6329 = _1049 ? _6328 : _6324;
    assign _6330 = _769 ? _6324 : _6329;
    assign _6320 = g_bitpos_0 + _770;
    assign _6321 = g_data_left_0 ? _6320 : g_bitpos_0;
    assign _6322 = _742 ? g_bitpos_0 : _6321;
    assign _6323 = _1109 ? _6322 : g_bitpos_0;
    assign _6324 = _1101 ? _6323 : g_bitpos_0;
    assign _6331 = _712 ? _6330 : _6324;
    assign _6333 = _523 ? _729 : _6331;
    assign _384 = _6333;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_bitpos_0 <= _729;
        else
            g_bitpos_0 <= _384;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5375 = _5367;
        1:
            _5375 = _5368;
        2:
            _5375 = _5369;
        3:
            _5375 = _5370;
        4:
            _5375 = _5371;
        5:
            _5375 = _5372;
        6:
            _5375 = _5373;
        default:
            _5375 = _5374;
        endcase
    end
    assign _386 = host_lane0_crc_inv;
    assign _388 = host_lane0_init;
    assign _6386 = g_crc_0[30:0];
    assign _6388 = { _6386,
                     _2869 };
    assign _6379 = g_crc_0[31:31];
    assign _6380 = _760 ^ _6379;
    assign _6382 = _6380 ? _397 : _2697;
    assign _6376 = g_crc_0[30:0];
    assign _6378 = { _6376,
                     _2869 };
    assign _6383 = _6378 ^ _6382;
    assign _390 = host_lane0_len_pos;
    assign _6372 = g_cnt_0[5:0];
    assign _6373 = _6372 < _390;
    assign _6374 = ~ _6373;
    assign _6367 = g_cnt_0[15:6];
    assign _6369 = _6367 == _3200;
    assign _6370 = ~ _6369;
    assign _392 = host_lane0_crc_resid;
    assign _6366 = ~ _392;
    assign _6371 = _6366 | _6370;
    assign _6375 = _6371 | _6374;
    assign _6384 = _6375 ? _6383 : _6365;
    assign _1050 = _712 & _1049;
    assign _1064 = _1050 & g_data_left_0;
    assign _6385 = _1064 ? _6384 : _6365;
    assign _394 = host_lane0_crc_width;
    assign _6343 = g_left_0 - _6523;
    assign _6344 = _5441 ? _6343 : _6341;
    assign _6345 = _1049 ? _6344 : _6341;
    assign _6346 = _769 ? _6341 : _6345;
    assign _6337 = g_left_0 - _6523;
    assign _6338 = g_data_left_0 ? g_left_0 : _6337;
    assign _6339 = _742 ? g_left_0 : _6338;
    assign _6340 = _1109 ? _6339 : g_left_0;
    assign _6341 = _1101 ? _6340 : g_left_0;
    assign _6347 = _712 ? _6346 : _6341;
    assign _6348 = _6335 ? _394 : _6347;
    assign _6350 = _523 ? _1310 : _6348;
    assign _395 = _6350;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_left_0 <= _1310;
        else
            g_left_0 <= _395;
    end
    assign _1107 = g_left_0 == _1310;
    assign _1108 = ~ _1107;
    assign _5439 = ~ g_data_left_0;
    assign _5438 = _712 & _1049;
    assign _5440 = _5438 & _5439;
    assign _5441 = _5440 & _1108;
    assign _6389 = _5441 ? _6388 : _6385;
    assign _1049 = ~ _742;
    assign _6390 = _1049 ? _6389 : _6365;
    assign _6391 = _769 ? _6365 : _6390;
    assign _397 = host_lane0_poly;
    assign _6357 = g_crc_0[31:31];
    assign _6358 = _5377 ^ _6357;
    assign _6360 = _6358 ? _397 : _2697;
    assign _6354 = g_crc_0[30:0];
    assign _6356 = { _6354,
                     _2869 };
    assign _6361 = _6356 ^ _6360;
    assign _6351 = g_crc_0[30:0];
    assign _6353 = { _6351,
                     _2869 };
    assign _6362 = g_data_left_0 ? _6361 : _6353;
    assign _6363 = _742 ? g_crc_0 : _6362;
    assign _6364 = _1109 ? _6363 : g_crc_0;
    assign _6365 = _1101 ? _6364 : g_crc_0;
    assign _6392 = _712 ? _6391 : _6365;
    assign _6393 = _523 ? _388 : _6392;
    assign _6395 = _521 ? _2697 : _6393;
    assign _398 = _6395;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_crc_0 <= _2697;
        else
            g_crc_0 <= _398;
    end
    assign _5349 = g_crc_0[31:31];
    assign _5350 = _5349 ^ _386;
    assign _5376 = g_data_left_0 ? _5375 : _5350;
    assign _5377 = _742 ? _766 : _5376;
    assign _6396 = _1109 ? _5377 : g_last_0;
    assign _6397 = _1101 ? _6396 : g_last_0;
    assign _6399 = _712 ? _6398 : _6397;
    assign _6401 = _523 ? _2922 : _6399;
    assign _399 = _6401;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_last_0 <= vdd;
        else
            g_last_0 <= _399;
    end
    assign _765 = ~ g_last_0;
    assign _762 = _406 == _2642;
    assign _766 = _762 ? _765 : gnd;
    assign _6403 = _420 == _2642;
    assign _6404 = _6403 ? _544 : g_prev_0;
    assign _6405 = _712 ? _6404 : g_prev_0;
    assign _6407 = _523 ? _2922 : _6405;
    assign _400 = _6407;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _400;
    end
    assign _759 = _544 == g_prev_0;
    assign _6408 = _641 ? _544 : _755;
    assign _6409 = _712 ? _755 : _6408;
    assign _401 = _6409;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _755 <= _2869;
        else
            _755 <= _401;
    end
    assign _751 = ~ _641;
    assign _6411 = _641 ? _2922 : _749;
    assign _6413 = _712 ? _2869 : _6411;
    assign _6415 = _523 ? _2869 : _6413;
    assign _402 = _6415;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _749 <= _2869;
        else
            _749 <= _402;
    end
    assign _745 = ~ _424;
    assign _746 = _555 & _745;
    assign _750 = _746 & _749;
    assign _752 = _750 & _751;
    assign _756 = _752 ? _755 : _544;
    assign _744 = _420 == _2642;
    assign _760 = _744 ? _759 : _756;
    assign _767 = _760 == _766;
    assign _768 = ~ _767;
    assign _769 = _742 & _768;
    assign _6426 = _769 ? _6421 : _6425;
    assign _6417 = g_cnt_0 + _6684;
    assign _6418 = g_data_left_0 ? _6417 : g_cnt_0;
    assign _6419 = _742 ? g_cnt_0 : _6418;
    assign _6420 = _1109 ? _6419 : g_cnt_0;
    assign _6421 = _1101 ? _6420 : g_cnt_0;
    assign _6427 = _712 ? _6426 : _6421;
    assign _6429 = _523 ? _2409 : _6427;
    assign _403 = _6429;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_cnt_0 <= _2409;
        else
            g_cnt_0 <= _403;
    end
    assign g_data_left_0 = g_cnt_0 < _1062;
    assign _1102 = _742 | g_data_left_0;
    assign _1109 = _1102 | _1108;
    assign _6446 = _1109 ? _6445 : g_run_0;
    assign _6447 = _1101 ? _6446 : g_run_0;
    assign _6465 = _712 ? _6464 : _6447;
    assign _6467 = _523 ? _729 : _6465;
    assign _404 = _6467;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_run_0 <= _729;
        else
            g_run_0 <= _404;
    end
    assign _741 = g_run_0 == _165;
    assign _406 = host_lane0_stuff;
    assign _736 = _406 == _2703;
    assign _737 = ~ _736;
    assign _742 = _737 & _741;
    assign _2895 = ~ _742;
    assign _2896 = _2895 & g_data_left_0;
    assign _2899 = _2896 & _2898;
    assign _708 = ~ _702;
    assign _709 = _705 & _708;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _705 <= _2869;
        else
            _705 <= _702;
    end
    assign _706 = ~ _705;
    assign _698 = _532[7:7];
    assign _697 = _532[6:6];
    assign _696 = _532[5:5];
    assign _695 = _532[4:4];
    assign _694 = _532[3:3];
    assign _693 = _532[2:2];
    assign _692 = _532[1:1];
    assign _691 = _532[0:0];
    assign _408 = host_lane0_clk_pin;
    always @* begin
        case (_408)
        0:
            _699 = _691;
        1:
            _699 = _692;
        2:
            _699 = _693;
        3:
            _699 = _694;
        4:
            _699 = _695;
        5:
            _699 = _696;
        6:
            _699 = _697;
        default:
            _699 = _698;
        endcase
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _702 <= _2869;
        else
            _702 <= _699;
    end
    assign _707 = _702 & _706;
    assign _410 = host_lane0_clk_edge;
    assign _710 = _410 ? _709 : _707;
    assign _1097 = g_ph_0 == _2409;
    assign _666 = _641 & _665;
    assign _667 = _666 & g_hoff_0;
    assign _1094 = ~ _667;
    assign _1093 = ~ _661;
    assign _1095 = _1093 & _1094;
    assign _1098 = _1095 & _1097;
    assign _1099 = _558 ? vdd : _1098;
    assign _1100 = _424 ? _710 : _1099;
    assign _1091 = ~ _429;
    assign _1090 = _528 | _1089;
    assign _1092 = _1090 & _1091;
    assign _1101 = _1092 & _1100;
    assign _2927 = _1101 & _2899;
    assign _2929 = _2927 & _2928;
    assign _6468 = ~ _429;
    assign _6469 = _431 & _6468;
    assign _6470 = _6469 & _2929;
    assign _6474 = _6470 ? _2869 : _6472;
    assign _6476 = _4553 ? _2869 : _6474;
    assign _6478 = _4551 ? _2869 : _6476;
    assign _411 = _6478;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4566 <= _2869;
        else
            _4566 <= _411;
    end
    assign _6480 = _4566 | _6479;
    assign _412 = _6480;
    assign _1086 = ~ _429;
    assign _1087 = _431 & _1086;
    assign _1088 = _553 & _1087;
    assign _1089 = _1088 & _412;
    assign _4456 = _553 & _551;
    assign _4455 = _528 | _561;
    assign _4457 = _4455 | _4456;
    assign _4458 = _4457 | _1089;
    assign _4460 = _4458 & _4459;
    assign _6491 = _4460 ? _6490 : g_ph_0;
    assign _6493 = _523 ? _2409 : _6491;
    assign _413 = _6493;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_ph_0 <= _2409;
        else
            g_ph_0 <= _413;
    end
    assign _662 = g_ph_0 < _647;
    assign _591 = _583[7:7];
    assign _590 = _583[6:6];
    assign _589 = _583[5:5];
    assign _588 = _583[4:4];
    assign _587 = _583[3:3];
    assign _586 = _583[2:2];
    assign _585 = _583[1:1];
    assign _415 = pins_hn;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _583 <= _496;
        else
            _583 <= _415;
    end
    assign _584 = _583[0:0];
    always @* begin
        case (_422)
        0:
            _592 = _584;
        1:
            _592 = _585;
        2:
            _592 = _586;
        3:
            _592 = _587;
        4:
            _592 = _588;
        5:
            _592 = _589;
        6:
            _592 = _590;
        default:
            _592 = _591;
        endcase
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _595 <= _2869;
        else
            _595 <= _592;
    end
    assign _596 = _595 == _544;
    assign _616 = ~ g_hoff_0;
    assign _617 = _616 & _596;
    assign _665 = _617 ? _664 : _662;
    assign _656 = _621[17:0];
    assign _654 = _621[18:18];
    assign _655 = ~ _654;
    assign _657 = { _655,
                    _656 };
    assign _652 = _649[17:0];
    assign _643 = _418[15:1];
    assign _644 = { _2869,
                    _643 };
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _647 <= _2409;
        else
            _647 <= _644;
    end
    assign gnd = 1'b0;
    assign _649 = { gnd,
                    _647,
                    _2642 };
    assign _650 = _649[18:18];
    assign _651 = ~ _650;
    assign _653 = { _651,
                    _652 };
    assign _658 = _653 < _657;
    assign _6494 = _658 | _665;
    assign _6495 = _641 & _6494;
    assign _6500 = _6495 ? _6499 : _6498;
    assign _6502 = _523 ? _2869 : _6500;
    assign _416 = _6502;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_hoff_0 <= _2869;
        else
            g_hoff_0 <= _416;
    end
    assign _598 = g_hoff_0 & _597;
    assign _615 = _598 ? _614 : _613;
    assign _621 = { _615,
                    _620,
                    vdd };
    assign _622 = _621[18:18];
    assign _623 = ~ _622;
    assign _625 = { _623,
                    _624 };
    assign _576 = _573[17:0];
    assign _569 = { _729,
                    _418 };
    assign _418 = host_lane0_div_int;
    assign _565 = _418[15:1];
    assign _567 = { _2703,
                    _565,
                    _2703 };
    assign _570 = _567 - _569;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _573 <= _633;
        else
            _573 <= _570;
    end
    assign _574 = _573[18:18];
    assign _575 = ~ _574;
    assign _577 = { _575,
                    _576 };
    assign _626 = _577 < _625;
    assign _640 = _626 & _639;
    assign _561 = g_mode_0 == _2614;
    assign _562 = _528 | _561;
    assign _559 = _551 & _555;
    assign _563 = _559 & _562;
    assign _641 = _563 & _640;
    assign _659 = _641 & _658;
    assign _661 = _659 & _660;
    assign _687 = _661 ? _686 : _685;
    assign _420 = host_lane0_code;
    assign _555 = _420 == _3233;
    assign _556 = ~ _555;
    assign _557 = _553 | _556;
    assign _550 = ~ _424;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _547 <= _2869;
        else
            _547 <= _544;
    end
    assign _540 = _532[7:7];
    assign _539 = _532[6:6];
    assign _538 = _532[5:5];
    assign _537 = _532[4:4];
    assign _536 = _532[3:3];
    assign _535 = _532[2:2];
    assign _534 = _532[1:1];
    assign _533 = _532[0:0];
    assign _422 = host_lane0_data_pin;
    always @* begin
        case (_422)
        0:
            _541 = _533;
        1:
            _541 = _534;
        2:
            _541 = _535;
        3:
            _541 = _536;
        4:
            _541 = _537;
        5:
            _541 = _538;
        6:
            _541 = _539;
        default:
            _541 = _540;
        endcase
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _544 <= _2869;
        else
            _544 <= _541;
    end
    assign _548 = _544 ^ _547;
    assign _549 = _429 & _548;
    assign _551 = _549 & _550;
    assign _558 = _551 & _557;
    assign _690 = _558 ? _689 : _687;
    assign _424 = host_lane0_clk_pin_en;
    assign _711 = _424 ? _710 : _690;
    assign _528 = g_mode_0 == _3233;
    assign _529 = _528 & _429;
    assign _712 = _529 & _711;
    assign _6564 = _712 ? _6563 : _6512;
    assign _1084 = _426 == _731;
    assign _6566 = _1084 ? _2703 : _6564;
    assign _6335 = _426 == _3004;
    assign _6573 = _6335 ? _6572 : _6566;
    assign _523 = _426 == _770;
    assign _6580 = _523 ? _6579 : _6573;
    assign _520 = _426 == _732;
    assign _521 = _520 | _463;
    assign _6582 = _521 ? _2703 : _6580;
    assign _425 = _6582;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            g_mode_0 <= _2703;
        else
            g_mode_0 <= _425;
    end
    assign _553 = g_mode_0 == _2642;
    assign _2954 = _553 | _528;
    assign _4553 = _426 == _770;
    assign _6588 = _4553 ? _2922 : _4561;
    assign _4549 = _426 == _732;
    assign _4091 = _1908[90:88];
    assign _4090 = _1902[90:88];
    assign _4089 = _1896[90:88];
    assign _4088 = _1342[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4088;
        1:
            f_w_tx_pin = _4089;
        2:
            f_w_tx_pin = _4090;
        default:
            f_w_tx_pin = _4091;
        endcase
    end
    assign _4084 = _1908[87:87];
    assign _4083 = _1902[87:87];
    assign _4082 = _1896[87:87];
    assign _4081 = _1342[87:87];
    always @* begin
        case (f_winner)
        0:
            _4085 = _4081;
        1:
            _4085 = _4082;
        2:
            _4085 = _4083;
        default:
            _4085 = _4084;
        endcase
    end
    assign _6583 = ~ _4085;
    assign _6584 = _2426 & _6583;
    assign _6586 = _6584 ? f_w_tx_pin : _729;
    assign _426 = _6586;
    assign _4547 = _426 == _731;
    assign _4550 = _4547 | _4549;
    assign _4551 = _4550 | _463;
    assign _6590 = _4551 ? _2869 : _6588;
    assign _427 = _6590;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _4561 <= _2869;
        else
            _4561 <= _427;
    end
    assign _429 = host_lane0_dir;
    assign _4557 = ~ _429;
    assign _431 = host_pkt0_en;
    assign _4558 = _431 & _4557;
    assign _4562 = _4558 & _4561;
    assign _4563 = _4562 & _2954;
    assign _4568 = _4563 & _4567;
    assign _4573 = _4568 & _4572;
    assign f_pkt_tx_req0 = _4573 & _3110;
    assign _4577 = f_pkt_tx_req0 | _4576;
    assign f_pkt_g0 = _4556 & _4577;
    assign _6591 = f_pkt_g0 & _4576;
    assign _6593 = _6591 | _6592;
    assign _6595 = _6593 | _6594;
    assign _433 = host_spec_locs_we;
    assign f_spec_we = _433 & _2958;
    assign _6597 = f_spec_we ? _2869 : _6595;
    assign _434 = _6597;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _3052 <= _2869;
        else
            _3052 <= _434;
    end
    assign _4555 = ~ _3052;
    assign _3064 = ~ f_sweeping;
    assign _436 = host_rec_we;
    assign _3063 = _436 & _2958;
    assign f_store_we = _3063 & _3064;
    assign _6601 = f_pf_n + _770;
    assign _6602 = _6599 ? _6601 : f_pf_n;
    assign _6604 = _4448 ? _729 : _6602;
    assign _6605 = _4400 ? _729 : _6604;
    assign _437 = _6605;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pf_n <= _729;
        else
            f_pf_n <= _437;
    end
    assign _3058 = f_pf_n[2:2];
    assign _3059 = ~ _3058;
    assign _3054 = f_beat_r < _732;
    assign _3060 = _1313 ? _3059 : _3054;
    assign f_fetch_rd = f_in_fetch & _3060;
    assign _3062 = f_fetch_rd | f_sweeping;
    assign _3066 = _3062 | f_store_we;
    assign _4554 = ~ _3066;
    assign _4556 = _4554 & _4555;
    assign _5654 = _4556 & _5653;
    assign _5677 = _5654 & _5676;
    assign _5682 = _5677 & _5681;
    assign _5683 = _5682 & f_in_eval;
    assign _5684 = _5683 & _458;
    assign _5685 = _5684 & f_pf_on;
    assign _5688 = _5685 & _5687;
    assign _6599 = _5688 | _6598;
    assign _6607 = _4448 ? _2869 : _6599;
    assign _6608 = _4400 ? _2869 : _6607;
    assign _438 = _6608;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pf_infl <= _2869;
        else
            f_pf_infl <= _438;
    end
    assign _6612 = f_pf_infl & _6611;
    assign _6613 = _6612 ? _264 : f_shadow0;
    assign _439 = _6613;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_shadow0 <= _1330;
        else
            f_shadow0 <= _439;
    end
    assign _1430 = f_shadow0[63:0];
    assign _4281 = _1430[26:24];
    assign _4280 = _1423[26:24];
    assign _4282 = _1313 ? _4281 : _4280;
    assign _4278 = _1908[93:91];
    assign _4277 = _1902[93:91];
    assign _4276 = _1896[93:91];
    assign _4275 = _1342[93:91];
    always @* begin
        case (f_winner)
        0:
            _4279 = _4275;
        1:
            _4279 = _4276;
        2:
            _4279 = _4277;
        default:
            _4279 = _4278;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4282 : _4279;
    assign _6614 = f_a_rst[1:1];
    assign _6615 = f_act_en & _6614;
    assign _6631 = _6615 ? _6630 : _6628;
    assign _6633 = _2661 ? _2409 : _6631;
    assign _440 = _6633;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1382 <= _2409;
        else
            _1382 <= _440;
    end
    assign _1940 = _1896[25:24];
    always @* begin
        case (_1940)
        0:
            _1941 = f_clk0;
        1:
            _1941 = _1382;
        2:
            _1941 = _1385;
        default:
            _1941 = _1385;
        endcase
    end
    assign _1943 = _1941 == _3185;
    assign _2034 = _1943 ? _2033 : _2030;
    assign _1365 = { f_in_eval,
                     f_in_eval };
    assign _1366 = { _1365,
                     _1365 };
    assign _1367 = { _1366,
                     _1366 };
    assign _1908 = f_rec[511:400];
    assign f_chgmask3 = _1908[23:16];
    assign _1902 = f_rec[399:288];
    assign f_chgmask2 = _1902[23:16];
    assign f_chgmask0 = _1342[23:16];
    always @* begin
        case (f_winner)
        0:
            _6639 = f_chgmask0;
        1:
            _6639 = f_chgmask1;
        2:
            _6639 = f_chgmask2;
        default:
            _6639 = f_chgmask3;
        endcase
    end
    assign _6640 = _2426 ? _6639 : _496;
    assign _6641 = ~ _6640;
    assign f_watch = _1423[57:50];
    assign _6636 = ~ f_watch;
    assign _6637 = f_changed_all & _6636;
    assign _6642 = _6637 & _6641;
    assign _442 = host_keep_chg;
    assign _6634 = f_in_eval & _442;
    assign _6643 = _6634 ? _6642 : _496;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _6646 <= _496;
        else
            _6646 <= _6643;
    end
    assign f_kept = _6646;
    assign _1368 = f_kept & _1367;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1362 <= _496;
        else
            _1362 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _1362;
    assign _6648 = _1285 == _3233;
    assign _6650 = _6648 ? _496 : f_changed;
    assign _6647 = _1285 == _2642;
    assign _6651 = _6647 ? f_changed_all : _6650;
    assign _6653 = _2661 ? _496 : _6651;
    assign _444 = _6653;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_changed <= _496;
        else
            f_changed <= _444;
    end
    assign _1364 = f_changed | f_chg_now;
    assign f_changed_all = _1364 | _1368;
    assign _1934 = f_changed_all & f_chgmask1;
    assign _1936 = _1934 == _496;
    assign _1937 = ~ _1936;
    assign f_chgmask1 = _1896[23:16];
    assign _1933 = f_chgmask1 == _496;
    assign _1938 = _1933 | _1937;
    assign _1927 = _1896[7:0];
    assign _1925 = _1896[15:8];
    assign _446 = pins_in;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _532 <= _496;
        else
            _532 <= _446;
    end
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pins_s <= _496;
        else
            f_pins_s <= _532;
    end
    assign _1926 = f_pins_s ^ _1925;
    assign _1928 = _1926 & _1927;
    assign _1930 = _1928 == _496;
    assign _1896 = f_rec[287:176];
    assign f_valid1 = _1896[111:111];
    assign _1931 = f_valid1 & _1930;
    assign _1939 = _1931 & _1938;
    assign _2035 = _1939 & _2034;
    assign _2045 = _2035 & _2044;
    assign _2084 = _2045 & _2083;
    assign _2085 = f_in_eval & _2084;
    assign _2089 = _2085 & _2088;
    assign f_fire1 = _2089 & _1923;
    assign _2432 = f_fire1 ? _2642 : _2430;
    assign f_winner = f_fire0 ? _2703 : _2432;
    always @* begin
        case (f_winner)
        0:
            _6663 = _4402;
        1:
            _6663 = _4406;
        2:
            _6663 = _4411;
        default:
            _6663 = _4416;
        endcase
    end
    assign _6664 = _6663 == _1311;
    assign _6665 = ~ _6664;
    assign _6666 = _6665 ? _6663 : _1311;
    assign _448 = host_recover_loc;
    assign _6657 = _2661 ? _448 : _6656;
    assign _449 = _6657;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _6656 <= _1310;
        else
            _6656 <= _449;
    end
    assign f_policy = _1423[59:58];
    assign _6660 = f_policy == _3233;
    assign _6661 = _6660 ? _6656 : _1311;
    assign _6662 = f_viol_now ? _6661 : _1311;
    assign _6667 = _2426 ? _6666 : _6662;
    assign _6658 = _1285 == _3233;
    assign _6668 = _6658 ? _6667 : _1311;
    assign _6669 = _2661 ? _134 : _6668;
    assign _450 = _6669;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1311 <= _1310;
        else
            _1311 <= _450;
    end
    assign _4402 = _1342[110:105];
    assign _4403 = _4402 == _1311;
    assign _4404 = ~ _4403;
    assign _4405 = f_valid0 & _4404;
    assign _4410 = _4405 | _4409;
    assign _4415 = _4410 | _4414;
    assign _4420 = _4415 | _4419;
    assign _4401 = f_in_eval & _458;
    assign _4421 = _4401 & _4420;
    assign _4448 = _4421 & _4447;
    assign _6671 = _4448 ? _2922 : f_pf_on;
    assign _4398 = ~ _1313;
    assign _4399 = f_in_fetch & _4398;
    assign _4397 = _2661 | _1325;
    assign _4400 = _4397 | _4399;
    assign _6673 = _4400 ? _2869 : _6671;
    assign _451 = _6673;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pf_on <= _2869;
        else
            f_pf_on <= _451;
    end
    assign vdd = 1'b1;
    assign _453 = clear;
    assign _455 = clock;
    assign _6674 = ~ _1325;
    assign _6675 = _1313 & _6674;
    assign _456 = _6675;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1299 <= _2869;
        else
            _1299 <= _456;
    end
    assign _458 = host_fetch_ahead;
    assign _1300 = _458 | _1299;
    assign _1295 = f_beat_r == _729;
    assign _1296 = f_in_fetch & _1295;
    assign _1301 = _1296 & _1300;
    assign _1305 = _1301 & f_pf_on;
    assign _1313 = _1305 & _1312;
    assign _1325 = _1313 & _1324;
    assign _1292 = f_beat_r == _732;
    assign _1293 = f_in_fetch & _1292;
    assign f_entry_now = _1293 | _1325;
    assign f_act_en = f_entry_now | _2426;
    assign _6677 = f_act_en & _6676;
    assign _6693 = _6677 ? _6692 : _6690;
    assign _6695 = _2661 ? _2409 : _6693;
    assign _459 = _6695;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_clk0 <= _2409;
        else
            f_clk0 <= _459;
    end
    assign _2674 = _1423[33:32];
    always @* begin
        case (_2674)
        0:
            _2675 = f_clk0;
        1:
            _2675 = _1382;
        2:
            _2675 = _1385;
        default:
            _2675 = _1385;
        endcase
    end
    assign _2673 = _1423[49:34];
    assign _2676 = _2673 < _2675;
    assign _1423 = f_rec[63:0];
    assign _2671 = _1423[31:31];
    assign _2669 = ~ _2426;
    assign _2670 = f_in_eval & _2669;
    assign _2672 = _2670 & _2671;
    assign _2677 = _2672 & _2676;
    assign _2682 = _2677 & _2681;
    assign _2690 = _2682 | f_unexp_now;
    assign f_viol_now = _2690 | f_amb_now;
    assign _6701 = f_viol_now ? _6700 : f_beat_r;
    assign _6704 = _2426 ? _6703 : _6701;
    assign _6697 = _1285 == _3233;
    assign _6705 = _6697 ? _6704 : f_beat_r;
    assign _6696 = _1285 == _2642;
    assign _6710 = _6696 ? _6709 : _6705;
    assign _6712 = _2661 ? _729 : _6710;
    assign _460 = _6712;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_beat_r <= _729;
        else
            f_beat_r <= _460;
    end
    assign _1391 = f_beat_r == _729;
    assign f_in_fetch = _1285 == _2642;
    assign _1392 = f_in_fetch & _1391;
    assign _6717 = _1392 ? _2288 : _6716;
    assign _6713 = _1285 == _2642;
    assign _6718 = _6713 ? _6717 : _1331;
    assign _461 = _6718;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1331 <= _1330;
        else
            _1331 <= _461;
    end
    assign f_rec = { _1331,
                     _1334,
                     _1337,
                     _1340 };
    assign _1342 = f_rec[175:64];
    assign f_valid0 = _1342[111:111];
    assign _1353 = f_valid0 & _1352;
    assign _1375 = _1353 & _1374;
    assign _1761 = _1375 & _1760;
    assign _1834 = _1761 & _1833;
    assign _1881 = _1834 & _1880;
    assign f_in_eval = _1285 == _3233;
    assign _1882 = f_in_eval & _1881;
    assign _1891 = _1882 & _1890;
    assign f_fire0 = _1891 & _1923;
    assign _2091 = f_fire0 | f_fire1;
    assign _2258 = _2091 | f_fire2;
    assign _2426 = _2258 | f_fire3;
    assign _6737 = _2426 ? _6736 : _6734;
    assign _6722 = _1285 == _2614;
    assign _6724 = _6722 ? _2703 : _1285;
    assign _6720 = _1285 == _3233;
    assign _6738 = _6720 ? _6737 : _6724;
    assign _6719 = _1285 == _2642;
    assign _6741 = _6719 ? _6740 : _6738;
    assign _463 = host_stop;
    assign _6743 = _463 ? _2703 : _6741;
    assign _6745 = _2661 ? _2642 : _6743;
    assign _464 = _6745;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            _1285 <= _2703;
        else
            _1285 <= _464;
    end
    assign _2958 = _1285 == _2703;
    assign _466 = host_verify;
    assign _4128 = _466 & _2958;
    assign _4130 = _4128 & _4129;
    assign _6747 = _4130 ? _2922 : f_sweeping;
    assign _6757 = f_sweeping ? _6756 : _6747;
    assign _467 = _6757;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_sweeping <= _2869;
        else
            f_sweeping <= _467;
    end
    assign _6770 = f_sweeping ? _6769 : _6763;
    assign _468 = _6770;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_image_valid <= _2869;
        else
            f_image_valid <= _468;
    end
    assign _470 = host_start;
    assign _2655 = _470 & f_image_valid;
    assign _2661 = _2655 & _2660;
    assign _6805 = _2661 ? _496 : _6803;
    assign _471 = _6805;
    always @(posedge _455 or posedge _453) begin
        if (_453)
            f_pout <= _496;
        else
            f_pout <= _471;
    end
    assign _2532 = f_pout[7:7];
    assign _473 = host_pin_src;
    assign _2528 = _473[23:21];
    always @* begin
        case (_2528)
        0:
            _2539 = _2532;
        1:
            _2539 = f_lane0_out;
        2:
            _2539 = _2533;
        3:
            _2539 = _2534;
        4:
            _2539 = _2536;
        5:
            _2539 = f_lane1_out;
        6:
            _2539 = _2537;
        default:
            _2539 = _2538;
        endcase
    end
    assign _2603 = { _2539,
                     _2548,
                     _2557,
                     _2566,
                     _2575,
                     _2584,
                     _2593,
                     _2602 };
    assign _6807 = _2603 & _6806;
    assign pins_out = _6807;
    assign pins_oe = _4127;
    assign st_running = _4053;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1311;
    assign st_accepting = _4052;
    assign st_taken = _2668;
    assign st_taken_edge = _2707;
    assign st_viol = _2694;
    assign st_viol_kind = _2704;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1134;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4048;
    assign st_rx_empty = _3834;
    assign st_vlog_data = _3832;
    assign st_vlog_empty = _3172;
    assign st_cov_rdata = _3284;
    assign st_irq = _3176;
    assign st_halted_viol = _3130;
    assign st_rx_overflow = _3123;
    assign st_vlog_overflow = _3039;
    assign st_cov_overrun = _3032;
    assign st_host_err = _3017;
    assign st_host_err_cause = _3022;
    assign st_lane_active = _2955;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2945;
    assign st_tx_underrun = _2921;
    assign st_digest = _2698;
    assign st_trip = _2606;
    assign st_drops = _2527;
    assign st_lane_status = _1048;
    assign st_pkt_busy = _274;
    assign st_pkt_rdata = _497;
    assign st_pkt_cnt = _491;
    assign st_cnt = _484;
    assign st_crc = _481;
    assign st_spec_locs = _478;

endmodule
