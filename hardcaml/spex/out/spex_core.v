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
    host_err_clear,
    host_trace_wrap,
    host_trace_mask,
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
    host_crc_expect,
    host_crc_expect_we,
    host_start_loc,
    host_recover_loc,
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
    host_lane1_stuff_len,
    host_lane0_lsb_first,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    host_lane1_readback,
    host_lane1_ck_en,
    host_lane0_samp_dly,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_lane0_ck_en,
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
    host_lane1_stuff,
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_samp_lane,
    host_lane1_clk_pin_en,
    host_lane1_dir,
    host_pkt1_en,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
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
    host_rx_to_tx,
    ram_rec_rdata,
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
    st_trace_wrapped,
    ram_rec_addr,
    ram_rec_re,
    ram_rec_we,
    ram_rec_wdata,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_cov_we;
    input host_err_clear;
    input host_trace_wrap;
    input [7:0] host_trace_mask;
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
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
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
    input [2:0] host_lane1_stuff_len;
    input host_lane0_lsb_first;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input host_lane1_readback;
    input host_lane1_ck_en;
    input [2:0] host_lane0_samp_dly;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input host_lane0_ck_en;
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
    input [1:0] host_lane1_stuff;
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_samp_lane;
    input host_lane1_clk_pin_en;
    input host_lane1_dir;
    input host_pkt1_en;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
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
    input host_rx_to_tx;
    input [127:0] ram_rec_rdata;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _581;
    wire [23:0] _584;
    wire [23:0] _585;
    wire [23:0] _1;
    reg [23:0] _582;
    wire [31:0] _1790;
    wire [11:0] _1784;
    wire _1781;
    wire _1782;
    wire [11:0] _1783;
    wire _1785;
    wire [11:0] _1786;
    wire [11:0] _1787;
    wire [11:0] _1773;
    wire [11:0] _1610;
    wire [11:0] _1607;
    wire [12:0] _1604;
    wire [9:0] _1601;
    wire [12:0] _1602;
    wire [12:0] _1603;
    wire [2:0] _1597;
    reg [2:0] _1577;
    wire [2:0] _2;
    reg [2:0] _1598;
    wire [12:0] _1599;
    wire [12:0] _1584;
    wire [12:0] _1583;
    wire [15:0] _1578;
    wire _1582;
    wire [12:0] _1585;
    wire [12:0] _3;
    reg [12:0] _1594;
    wire _1600;
    wire [12:0] _1605;
    wire [12:0] _1591;
    wire _1606;
    wire [11:0] _1609;
    wire _1589;
    wire [15:0] _1586;
    wire _1587;
    wire _4;
    reg _1590;
    wire [11:0] _1611;
    wire [11:0] _5;
    reg [11:0] _1774;
    wire [11:0] _1614;
    reg [1:0] _1580;
    reg [15:0] _1581;
    wire [15:0] _1612;
    wire _1613;
    wire [11:0] _1616;
    wire [11:0] _6;
    reg [11:0] _1771;
    wire _1775;
    wire _1776;
    wire [11:0] _1777;
    wire [11:0] _1768;
    wire _1778;
    wire [11:0] _1779;
    wire [7:0] _1766;
    wire _1767;
    wire [11:0] _1780;
    wire [7:0] _1764;
    wire [7:0] _1763;
    wire [1:0] _1758;
    wire [1:0] _1757;
    wire _1743;
    wire _1735;
    wire _1744;
    wire _7;
    reg _1756;
    wire [1:0] _1759;
    wire [6:0] _1753;
    wire [8:0] _1760;
    wire [7:0] _1751;
    wire [8:0] _1752;
    wire [8:0] _1761;
    wire _1762;
    wire [7:0] _1765;
    wire [31:0] _1788;
    wire [31:0] _9;
    wire [31:0] _1789;
    wire [31:0] _1791;
    wire _1804;
    wire _1805;
    wire _1809;
    wire _1802;
    wire _1797;
    wire _1795;
    wire _1793;
    wire _1792;
    wire _1794;
    wire _1796;
    wire _1798;
    wire f_host_cov_we;
    wire _1807;
    wire _1806;
    wire _1808;
    wire _1810;
    wire [7:0] _13;
    reg [7:0] _1821;
    wire [7:0] _14;
    reg [7:0] _1817;
    wire [7:0] _16;
    wire [7:0] _1814;
    wire [7:0] _1818;
    wire [7:0] _1822;
    wire [127:0] _19;
    wire [7:0] _2616;
    wire [3:0] _2614;
    wire [3:0] _2613;
    wire _2615;
    wire [7:0] _2617;
    wire [7:0] _2611;
    wire [3:0] _2609;
    wire [3:0] _2608;
    wire _2610;
    wire [7:0] _2612;
    wire [7:0] _2606;
    wire [3:0] _2604;
    wire [3:0] _2603;
    wire _2605;
    wire [7:0] _2607;
    wire [7:0] _2601;
    wire [3:0] _2599;
    wire [3:0] _2598;
    wire _2600;
    wire [7:0] _2602;
    wire [7:0] _2596;
    wire [3:0] _2594;
    wire [3:0] _2593;
    wire _2595;
    wire [7:0] _2597;
    wire [7:0] _2591;
    wire [3:0] _2589;
    wire [3:0] _2588;
    wire _2590;
    wire [7:0] _2592;
    wire [7:0] _2586;
    wire [3:0] _2584;
    wire [3:0] _2583;
    wire _2585;
    wire [7:0] _2587;
    wire [7:0] _2581;
    wire [3:0] _2579;
    wire [3:0] _2578;
    wire _2580;
    wire [7:0] _2582;
    wire [7:0] _2576;
    wire [3:0] _2574;
    wire [3:0] _2573;
    wire _2575;
    wire [7:0] _2577;
    wire [7:0] _2571;
    wire [3:0] _2569;
    wire [3:0] _2568;
    wire _2570;
    wire [7:0] _2572;
    wire [7:0] _2566;
    wire [3:0] _2564;
    wire [3:0] _2563;
    wire _2565;
    wire [7:0] _2567;
    wire [7:0] _2561;
    wire [3:0] _2559;
    wire [3:0] _2558;
    wire _2560;
    wire [7:0] _2562;
    wire [7:0] _2556;
    wire [3:0] _2554;
    wire [3:0] _2553;
    wire _2555;
    wire [7:0] _2557;
    wire [7:0] _2551;
    wire [3:0] _2549;
    wire [3:0] _2548;
    wire _2550;
    wire [7:0] _2552;
    wire [7:0] _2546;
    wire [3:0] _2544;
    wire [3:0] _2543;
    wire _2545;
    wire [7:0] _2547;
    wire [7:0] _21;
    wire [7:0] _1840;
    wire [7:0] _22;
    reg [7:0] _1839;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2194;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2526;
    wire [7:0] _26;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2541;
    wire [7:0] _2540;
    wire [3:0] _2538;
    wire [3:0] _2537;
    wire _2539;
    wire [7:0] _2542;
    wire [127:0] _2618;
    wire [127:0] _2619;
    wire _2620;
    wire _2674;
    wire _2685;
    wire _2621;
    wire _2686;
    wire [1:0] _2701;
    wire [7:0] _2702;
    wire [7:0] _2699;
    wire [7:0] _31;
    wire [7:0] _2694;
    wire [7:0] _2695;
    wire [7:0] _2700;
    wire [7:0] _2703;
    wire _2720;
    wire _2721;
    wire _2722;
    wire _2724;
    wire _33;
    reg _2719;
    wire [23:0] _2728;
    wire [7:0] _2755;
    wire [7:0] _41;
    reg [7:0] _2734;
    wire [2:0] _2808;
    wire [2:0] _2809;
    wire [2:0] _2778;
    wire [2:0] _2777;
    wire [2:0] _2779;
    wire [2:0] _2780;
    wire [2:0] _2810;
    wire [2:0] _2812;
    wire [2:0] _2814;
    wire [2:0] _44;
    reg [2:0] _2776;
    wire [7:0] _2875;
    wire [2:0] _2868;
    wire [2:0] _2838;
    wire [2:0] _2839;
    wire [2:0] _2869;
    wire [2:0] _2871;
    wire [2:0] _2873;
    wire [2:0] _45;
    reg [2:0] _2835;
    wire [7:0] _2874;
    wire [15:0] _2876;
    wire [7:0] _2904;
    wire [7:0] _2905;
    wire _2901;
    wire _2902;
    wire _2893;
    wire _2890;
    wire _2891;
    wire _2887;
    wire _2884;
    wire _2885;
    wire _2886;
    wire _2888;
    wire _2892;
    wire _2894;
    wire _2883;
    wire _2895;
    wire _2896;
    wire _2903;
    wire [7:0] _2906;
    wire [7:0] _2908;
    wire [7:0] _47;
    reg [7:0] _2899;
    wire [7:0] _2944;
    wire _2940;
    wire _2941;
    wire _2932;
    wire _2929;
    wire _2930;
    wire _2926;
    wire _2923;
    wire _2924;
    wire _2925;
    wire _2927;
    wire _2931;
    wire _2933;
    wire _2882;
    wire _2921;
    wire _2922;
    wire _2934;
    wire _2935;
    wire _2942;
    wire [7:0] _2945;
    wire [7:0] _2947;
    wire [7:0] _48;
    reg [7:0] _2938;
    wire [7:0] _3004;
    wire _3000;
    wire _3001;
    wire _2994;
    wire _2995;
    wire _3002;
    wire [7:0] _3005;
    wire [7:0] _3007;
    wire [7:0] _49;
    reg [7:0] _2998;
    wire [7:0] _3019;
    wire _3015;
    wire _3016;
    wire _3017;
    wire [7:0] _3020;
    wire [7:0] _3022;
    wire [7:0] _50;
    reg [7:0] _3013;
    wire [7:0] _3039;
    wire _3035;
    wire _3036;
    wire _3030;
    wire _3037;
    wire [7:0] _3040;
    wire _52;
    wire [7:0] _3042;
    wire [7:0] _53;
    reg [7:0] _3033;
    wire [39:0] _3043;
    wire _3193;
    wire _3194;
    wire _3191;
    wire _3195;
    reg [7:0] _3185;
    wire [7:0] _3176;
    wire [7:0] _3177;
    wire [7:0] _3178;
    reg [7:0] _3181;
    wire [7:0] _3168;
    wire [7:0] _55;
    wire [7:0] _3169;
    reg [7:0] _3172;
    wire [7:0] _3182;
    wire [7:0] _3186;
    wire _3188;
    wire _3189;
    wire _3165;
    wire _3166;
    wire [1:0] _3162;
    wire _3163;
    wire _3167;
    wire _3159;
    wire [5:0] _3157;
    wire _3158;
    wire _3160;
    wire _3156;
    wire _3161;
    wire [3:0] f_trip_now;
    wire [3:0] _3197;
    wire [3:0] _3199;
    wire [3:0] _56;
    reg [3:0] trip_r;
    wire [31:0] _3235;
    wire [31:0] _3411;
    wire _3409;
    wire [31:0] _3412;
    wire _3401;
    wire [31:0] _3404;
    wire _3393;
    wire [31:0] _3396;
    wire _3385;
    wire [31:0] _3388;
    wire _3377;
    wire [31:0] _3380;
    wire _3369;
    wire [31:0] _3372;
    wire _3361;
    wire [31:0] _3364;
    wire _3353;
    wire [31:0] _3356;
    wire _3345;
    wire [31:0] _3348;
    wire _3337;
    wire [31:0] _3340;
    wire _3329;
    wire [31:0] _3332;
    wire _3321;
    wire [31:0] _3324;
    wire _3313;
    wire [31:0] _3316;
    wire _3305;
    wire [31:0] _3308;
    wire _3297;
    wire [31:0] _3300;
    wire _3289;
    wire [31:0] _3292;
    wire _3281;
    wire [31:0] _3284;
    wire _3273;
    wire [31:0] _3276;
    wire _3265;
    wire [31:0] _3268;
    wire _3257;
    wire [31:0] _3260;
    wire [7:0] _3249;
    wire [5:0] _3248;
    wire [1:0] _3246;
    wire [1:0] _3247;
    wire [19:0] _3250;
    wire [31:0] _3252;
    wire [31:0] _3253;
    wire [30:0] _3254;
    wire [31:0] _3256;
    wire [31:0] _3261;
    wire [30:0] _3262;
    wire [31:0] _3264;
    wire [31:0] _3269;
    wire [30:0] _3270;
    wire [31:0] _3272;
    wire [31:0] _3277;
    wire [30:0] _3278;
    wire [31:0] _3280;
    wire [31:0] _3285;
    wire [30:0] _3286;
    wire [31:0] _3288;
    wire [31:0] _3293;
    wire [30:0] _3294;
    wire [31:0] _3296;
    wire [31:0] _3301;
    wire [30:0] _3302;
    wire [31:0] _3304;
    wire [31:0] _3309;
    wire [30:0] _3310;
    wire [31:0] _3312;
    wire [31:0] _3317;
    wire [30:0] _3318;
    wire [31:0] _3320;
    wire [31:0] _3325;
    wire [30:0] _3326;
    wire [31:0] _3328;
    wire [31:0] _3333;
    wire [30:0] _3334;
    wire [31:0] _3336;
    wire [31:0] _3341;
    wire [30:0] _3342;
    wire [31:0] _3344;
    wire [31:0] _3349;
    wire [30:0] _3350;
    wire [31:0] _3352;
    wire [31:0] _3357;
    wire [30:0] _3358;
    wire [31:0] _3360;
    wire [31:0] _3365;
    wire [30:0] _3366;
    wire [31:0] _3368;
    wire [31:0] _3373;
    wire [30:0] _3374;
    wire [31:0] _3376;
    wire [31:0] _3381;
    wire [30:0] _3382;
    wire [31:0] _3384;
    wire [31:0] _3389;
    wire [30:0] _3390;
    wire [31:0] _3392;
    wire [31:0] _3397;
    wire [30:0] _3398;
    wire [31:0] _3400;
    wire [31:0] _3405;
    wire [30:0] _3406;
    wire [31:0] _3408;
    wire [31:0] _3413;
    wire _3233;
    wire [31:0] _3414;
    reg _3202;
    wire _3203;
    wire [31:0] _3416;
    wire [31:0] _58;
    reg [31:0] _3236;
    wire _3447;
    wire _3452;
    wire _3436;
    wire _3441;
    wire _3453;
    wire _3429;
    wire _3430;
    wire _3454;
    wire _3459;
    wire _3461;
    wire _60;
    reg _3457;
    wire _3462;
    wire _3478;
    wire _3483;
    wire _3485;
    wire _62;
    reg _3481;
    wire [1:0] _3486;
    wire [2:0] _3548;
    wire [2:0] _3550;
    wire [2:0] _67;
    reg [2:0] _3547;
    wire _3543;
    wire [2:0] _3533;
    wire [2:0] _3529;
    wire [2:0] _3530;
    wire [2:0] _3534;
    wire [2:0] _3525;
    wire [2:0] _3524;
    wire [2:0] _3526;
    wire [2:0] _3523;
    wire [2:0] _3527;
    wire [2:0] _3535;
    wire _3518;
    wire _3514;
    wire _3515;
    wire _3516;
    wire _3517;
    wire _3519;
    wire _3520;
    wire _3507;
    wire _3508;
    wire _3506;
    wire _3509;
    wire _3510;
    wire _3511;
    wire _3503;
    wire _3504;
    wire [1:0] _70;
    wire _3501;
    wire _3502;
    wire _3505;
    wire _3512;
    wire _71;
    reg f_tw_v;
    wire _3497;
    wire _3498;
    wire _72;
    reg _1750;
    wire _3494;
    wire _3493;
    wire _3495;
    wire _3491;
    wire _74;
    wire _76;
    wire _3490;
    wire _3492;
    wire _3496;
    wire _3499;
    wire _3488;
    wire _3487;
    wire _3489;
    wire _3500;
    wire _3513;
    wire _3521;
    wire [2:0] _3536;
    wire _3538;
    wire _3539;
    wire _3544;
    wire _3552;
    wire _78;
    wire _3554;
    wire _79;
    reg _3542;
    wire _3028;
    wire [7:0] _3556;
    wire [7:0] _3557;
    wire [7:0] _3559;
    wire [7:0] _81;
    reg [7:0] _1813;
    wire _3566;
    wire _3568;
    wire _83;
    wire _577;
    wire _578;
    wire [23:0] _570;
    wire [23:0] _3562;
    wire [23:0] _3561;
    wire [23:0] _3563;
    wire [23:0] _3564;
    wire [23:0] _84;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _571;
    wire _566;
    wire _572;
    wire _573;
    wire _579;
    wire _3569;
    wire _3571;
    wire _85;
    reg tr_full;
    wire [7:0] _87;
    wire [7:0] _561;
    wire _563;
    wire _564;
    wire _3573;
    wire _3575;
    wire _88;
    reg f_tr_first;
    wire _549;
    wire _544;
    wire _545;
    wire _550;
    wire _565;
    wire _3027;
    wire _3029;
    wire [7:0] _89;
    reg [7:0] _1742;
    wire [7:0] _1739;
    wire _3024;
    wire _3025;
    wire _3576;
    wire _3577;
    wire _90;
    reg _1734;
    wire _3578;
    wire _91;
    reg f_tr_on;
    wire _1730;
    wire _1729;
    wire _1731;
    wire _3023;
    wire _3026;
    wire _3579;
    wire _3584;
    wire _3586;
    wire _92;
    reg _3582;
    wire _3010;
    wire _3591;
    wire _3593;
    wire _94;
    reg _3589;
    wire _3594;
    wire f_pkt_drop1;
    wire _96;
    wire _3596;
    wire f_pkt_drop0;
    wire _97;
    wire _3603;
    wire _3601;
    wire _2992;
    wire _2985;
    wire _2993;
    wire _2919;
    wire _2915;
    wire _2920;
    wire _3598;
    wire _98;
    wire _3599;
    wire _3600;
    wire _3602;
    wire _3604;
    wire _3609;
    wire _3611;
    wire _99;
    reg _3607;
    wire _3615;
    wire _3616;
    wire _3621;
    wire _103;
    wire _3623;
    wire _3625;
    wire _104;
    reg _3619;
    wire _3631;
    wire _3633;
    wire _3629;
    wire _3635;
    wire _3636;
    wire _3637;
    wire _3627;
    wire _3638;
    wire _3640;
    wire _105;
    reg _3614;
    wire _3655;
    wire [4:0] _107;
    wire [5:0] _3648;
    wire _3649;
    wire _3650;
    wire _109;
    wire _3651;
    wire [4:0] _3643;
    wire [4:0] _3641;
    wire [4:0] _111;
    wire _3642;
    wire [4:0] _3644;
    wire [5:0] _3645;
    wire _3646;
    wire _3647;
    wire _3652;
    wire _3656;
    wire _3657;
    wire _3658;
    wire [31:0] _114;
    wire _3659;
    wire _3660;
    wire [31:0] _3662;
    wire _4207;
    wire _4208;
    wire [47:0] _4205;
    reg [47:0] _4209;
    wire _4201;
    wire _4202;
    reg [47:0] _4203;
    wire _4195;
    wire _4196;
    reg [47:0] _4197;
    wire _4189;
    wire _4190;
    reg [47:0] _4191;
    wire _4183;
    wire _4184;
    reg [47:0] _4185;
    wire _4177;
    wire _4178;
    reg [47:0] _4179;
    wire _4171;
    wire _4172;
    reg [47:0] _4173;
    wire [2:0] _3669;
    wire [2:0] _3670;
    wire [2:0] _117;
    reg [2:0] _3667;
    wire _4165;
    wire _4166;
    wire [2:0] _4138;
    wire [28:0] _3678;
    wire [28:0] _3680;
    wire [28:0] _3681;
    wire [2:0] _3674;
    wire _3676;
    wire [28:0] _3682;
    wire [28:0] _118;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4135;
    wire [2:0] _3700;
    wire _3696;
    wire _3697;
    wire _3694;
    wire _3698;
    wire [2:0] _3701;
    wire _3691;
    wire _3692;
    wire _3689;
    wire _3688;
    wire _3690;
    wire _3693;
    wire [2:0] _3703;
    wire _3684;
    wire [2:0] _3704;
    wire [2:0] _119;
    reg [2:0] _3687;
    wire _4126;
    wire [2:0] _4128;
    wire [2:0] _3721;
    wire _3717;
    wire _3718;
    wire _3715;
    wire _3719;
    wire [2:0] _3722;
    wire _3712;
    wire _3713;
    wire _3710;
    wire _3709;
    wire _3711;
    wire _3714;
    wire [2:0] _3724;
    wire _3705;
    wire [2:0] _3725;
    wire [2:0] _120;
    reg [2:0] _3708;
    wire _4123;
    wire [2:0] _4125;
    wire [2:0] _4129;
    wire [2:0] _3742;
    wire _3738;
    wire _3739;
    wire _3736;
    wire _3740;
    wire [2:0] _3743;
    wire _3733;
    wire _3734;
    wire _3731;
    wire _3730;
    wire _3732;
    wire _3735;
    wire [2:0] _3745;
    wire _3726;
    wire [2:0] _3746;
    wire [2:0] _121;
    reg [2:0] _3729;
    wire _4119;
    wire [2:0] _4121;
    wire [2:0] _3763;
    wire _3759;
    wire _3760;
    wire _3757;
    wire _3761;
    wire [2:0] _3764;
    wire _3754;
    wire _3755;
    wire _3752;
    wire _3751;
    wire _3753;
    wire _3756;
    wire [2:0] _3766;
    wire _3747;
    wire [2:0] _3767;
    wire [2:0] _122;
    reg [2:0] _3750;
    wire _4116;
    wire [2:0] _4118;
    wire [2:0] _4122;
    wire [2:0] _4130;
    wire [2:0] _3784;
    wire _3780;
    wire _3781;
    wire _3778;
    wire _3782;
    wire [2:0] _3785;
    wire _3775;
    wire _3776;
    wire _3773;
    wire _3772;
    wire _3774;
    wire _3777;
    wire [2:0] _3787;
    wire _3768;
    wire [2:0] _3788;
    wire [2:0] _123;
    reg [2:0] _3771;
    wire _4111;
    wire [2:0] _4113;
    wire [2:0] _3805;
    wire _3801;
    wire _3802;
    wire _3799;
    wire _3803;
    wire [2:0] _3806;
    wire _3796;
    wire _3797;
    wire _3794;
    wire _3793;
    wire _3795;
    wire _3798;
    wire [2:0] _3808;
    wire _3789;
    wire [2:0] _3809;
    wire [2:0] _124;
    reg [2:0] _3792;
    wire _4108;
    wire [2:0] _4110;
    wire [2:0] _4114;
    wire [2:0] _3826;
    wire _3822;
    wire _3823;
    wire _3820;
    wire _3824;
    wire [2:0] _3827;
    wire _3817;
    wire _3818;
    wire _3815;
    wire _3814;
    wire _3816;
    wire _3819;
    wire [2:0] _3829;
    wire _3810;
    wire [2:0] _3830;
    wire [2:0] _125;
    reg [2:0] _3813;
    wire _4104;
    wire [2:0] _4106;
    wire [2:0] _3847;
    wire _3843;
    wire _3844;
    wire _3841;
    wire _3845;
    wire [2:0] _3848;
    wire _3838;
    wire _3839;
    wire _3836;
    wire _3835;
    wire _3837;
    wire _3840;
    wire [2:0] _3850;
    wire _3831;
    wire [2:0] _3851;
    wire [2:0] _126;
    reg [2:0] _3834;
    wire _4101;
    wire [2:0] _4103;
    wire [2:0] _4107;
    wire [2:0] _4115;
    wire [2:0] _4131;
    wire _4096;
    wire _4095;
    wire _4097;
    wire _4093;
    wire _4092;
    wire _4094;
    wire _4098;
    wire _4089;
    wire _4088;
    wire _4090;
    wire _4086;
    wire _4085;
    wire _4087;
    wire _4091;
    wire _4099;
    wire [2:0] _4132;
    wire [2:0] _3869;
    wire _3865;
    wire _3866;
    wire _3863;
    wire _3867;
    wire [2:0] _3870;
    wire _3860;
    wire _3861;
    wire _3859;
    wire _3862;
    wire [2:0] _3872;
    wire _3853;
    wire [2:0] _3858;
    wire _3852;
    wire [2:0] _3873;
    wire [2:0] _127;
    reg [2:0] _3856;
    wire _4074;
    wire _4073;
    wire _4075;
    wire [2:0] _4077;
    wire [2:0] _3891;
    wire _3887;
    wire _3888;
    wire _3885;
    wire _3889;
    wire [2:0] _3892;
    wire _3882;
    wire _3883;
    wire _3881;
    wire _3884;
    wire [2:0] _3894;
    wire _3875;
    wire [2:0] _3880;
    wire _3874;
    wire [2:0] _3895;
    wire [2:0] _128;
    reg [2:0] _3878;
    wire _4069;
    wire _4068;
    wire _4070;
    wire [2:0] _4072;
    wire _4078;
    wire [2:0] _4079;
    wire [2:0] _3913;
    wire _3909;
    wire _3910;
    wire _3907;
    wire _3911;
    wire [2:0] _3914;
    wire _3904;
    wire _3905;
    wire _3903;
    wire _3906;
    wire [2:0] _3916;
    wire _3897;
    wire [2:0] _3902;
    wire _3896;
    wire [2:0] _3917;
    wire [2:0] _129;
    reg [2:0] _3900;
    wire _4062;
    wire _4061;
    wire _4063;
    wire [2:0] _4065;
    wire [2:0] _3935;
    wire _3931;
    wire _3932;
    wire _3929;
    wire _3933;
    wire [2:0] _3936;
    wire _3926;
    wire _3927;
    wire _3925;
    wire _3928;
    wire [2:0] _3938;
    wire _3919;
    wire [2:0] _3924;
    wire _3918;
    wire [2:0] _3939;
    wire [2:0] _130;
    reg [2:0] _3922;
    wire _4057;
    wire _4056;
    wire _4058;
    wire [2:0] _4060;
    wire _4066;
    wire [2:0] _4067;
    wire _4080;
    wire [2:0] _4081;
    wire [2:0] _3957;
    wire _3953;
    wire _3954;
    wire _3951;
    wire _3955;
    wire [2:0] _3958;
    wire _3948;
    wire _3949;
    wire _3947;
    wire _3950;
    wire [2:0] _3960;
    wire _3941;
    wire [2:0] _3946;
    wire _3940;
    wire [2:0] _3961;
    wire [2:0] _131;
    reg [2:0] _3944;
    wire _4048;
    wire _4047;
    wire _4049;
    wire [2:0] _4051;
    wire [2:0] _3979;
    wire _3975;
    wire _3976;
    wire _3973;
    wire _3977;
    wire [2:0] _3980;
    wire _3970;
    wire _3971;
    wire _3969;
    wire _3972;
    wire [2:0] _3982;
    wire _3963;
    wire [2:0] _3968;
    wire _3962;
    wire [2:0] _3983;
    wire [2:0] _132;
    reg [2:0] _3966;
    wire _4043;
    wire _4042;
    wire _4044;
    wire [2:0] _4046;
    wire _4052;
    wire [2:0] _4053;
    wire [2:0] _4001;
    wire _3997;
    wire _3998;
    wire _3995;
    wire _3999;
    wire [2:0] _4002;
    wire _3992;
    wire _3993;
    wire _3991;
    wire _3994;
    wire [2:0] _4004;
    wire _3985;
    wire [2:0] _3990;
    wire _3984;
    wire [2:0] _4005;
    wire [2:0] _133;
    reg [2:0] _3988;
    wire _4036;
    wire _4035;
    wire _4037;
    wire [2:0] _4039;
    wire [2:0] _4023;
    wire _4019;
    wire _4020;
    wire _4017;
    wire _4021;
    wire [2:0] _4024;
    wire _4014;
    wire _4015;
    wire _4013;
    wire _4016;
    wire [2:0] _4026;
    wire _4007;
    wire [2:0] _4012;
    wire _4006;
    wire [2:0] _4027;
    wire [2:0] _134;
    reg [2:0] _4010;
    wire _4031;
    wire _4030;
    wire _4032;
    wire [2:0] _4034;
    wire _4040;
    wire [2:0] _4041;
    wire _4054;
    wire [2:0] _4055;
    wire _4082;
    wire [2:0] _4083;
    wire [2:0] _4084;
    wire [2:0] _4133;
    wire [2:0] _4028;
    wire _4134;
    wire [28:0] _4137;
    wire [31:0] _4139;
    wire [47:0] _4140;
    reg [47:0] _4143;
    wire [47:0] _135;
    reg [47:0] _4167;
    wire [2:0] _4160;
    wire [3:0] _4150;
    wire [3:0] _4148;
    wire [3:0] _4151;
    wire _3009;
    wire _3663;
    wire _3664;
    wire _4146;
    wire [3:0] _4152;
    reg [3:0] _4155;
    wire [3:0] _136;
    wire _3654;
    wire _4144;
    wire _138;
    wire _4145;
    wire [2:0] _4161;
    wire [2:0] _139;
    reg [2:0] _4158;
    reg [47:0] _4210;
    wire [4:0] _4422;
    wire _4423;
    wire _4424;
    reg [7:0] _4425;
    wire [4:0] _4416;
    wire _4417;
    wire _4418;
    reg [7:0] _4419;
    wire [4:0] _4410;
    wire _4411;
    wire _4412;
    reg [7:0] _4413;
    wire [4:0] _4404;
    wire _4405;
    wire _4406;
    reg [7:0] _4407;
    wire [4:0] _4398;
    wire _4399;
    wire _4400;
    reg [7:0] _4401;
    wire [4:0] _4392;
    wire _4393;
    wire _4394;
    reg [7:0] _4395;
    wire [4:0] _4386;
    wire _4387;
    wire _4388;
    reg [7:0] _4389;
    wire [4:0] _4380;
    wire _4381;
    wire _4382;
    reg [7:0] _4383;
    wire [4:0] _4374;
    wire _4375;
    wire _4376;
    reg [7:0] _4377;
    wire [4:0] _4368;
    wire _4369;
    wire _4370;
    reg [7:0] _4371;
    wire [4:0] _4362;
    wire _4363;
    wire _4364;
    reg [7:0] _4365;
    wire [4:0] _4356;
    wire _4357;
    wire _4358;
    reg [7:0] _4359;
    wire [4:0] _4350;
    wire _4351;
    wire _4352;
    reg [7:0] _4353;
    wire [4:0] _4344;
    wire _4345;
    wire _4346;
    reg [7:0] _4347;
    wire [4:0] _4338;
    wire _4339;
    wire _4340;
    reg [7:0] _4341;
    wire [4:0] _4332;
    wire _4333;
    wire _4334;
    reg [7:0] _4335;
    wire [4:0] _4326;
    wire _4327;
    wire _4328;
    reg [7:0] _4329;
    wire [4:0] _4320;
    wire _4321;
    wire _4322;
    reg [7:0] _4323;
    wire [4:0] _4314;
    wire _4315;
    wire _4316;
    reg [7:0] _4317;
    wire [4:0] _4308;
    wire _4309;
    wire _4310;
    reg [7:0] _4311;
    wire [4:0] _4302;
    wire _4303;
    wire _4304;
    reg [7:0] _4305;
    wire [4:0] _4296;
    wire _4297;
    wire _4298;
    reg [7:0] _4299;
    wire [4:0] _4290;
    wire _4291;
    wire _4292;
    reg [7:0] _4293;
    wire [4:0] _4284;
    wire _4285;
    wire _4286;
    reg [7:0] _4287;
    wire [4:0] _4278;
    wire _4279;
    wire _4280;
    reg [7:0] _4281;
    wire [4:0] _4272;
    wire _4273;
    wire _4274;
    reg [7:0] _4275;
    wire [4:0] _4266;
    wire _4267;
    wire _4268;
    reg [7:0] _4269;
    wire [4:0] _4260;
    wire _4261;
    wire _4262;
    reg [7:0] _4263;
    wire [4:0] _4254;
    wire _4255;
    wire _4256;
    reg [7:0] _4257;
    wire [4:0] _4248;
    wire _4249;
    wire _4250;
    reg [7:0] _4251;
    wire _4243;
    wire _4244;
    reg [7:0] _4245;
    wire [4:0] _4223;
    wire [4:0] _4224;
    wire [4:0] _4218;
    wire [4:0] _4219;
    wire [4:0] _4225;
    reg [4:0] _4228;
    wire [4:0] _142;
    wire _4237;
    wire _4238;
    reg [7:0] _4239;
    wire [4:0] _4232;
    wire [4:0] _4233;
    wire [4:0] _143;
    reg [4:0] _4222;
    reg [7:0] _4426;
    wire [31:0] _4427;
    wire [31:0] _4428;
    wire [31:0] _147;
    reg [31:0] ts_reg;
    wire [1:0] _3241;
    wire [1:0] _3237;
    wire [1:0] _3239;
    reg [1:0] _3242;
    reg _3232;
    reg [1:0] _3245;
    reg _3206;
    wire _4429;
    wire _4430;
    wire _4431;
    wire [7:0] _4499;
    wire [7:0] _4500;
    wire [7:0] _4450;
    wire [7:0] _4448;
    wire [7:0] _4447;
    wire [7:0] _4446;
    wire [7:0] _4445;
    reg [7:0] _4449;
    wire [7:0] _4451;
    wire [7:0] _4452;
    wire [7:0] _4443;
    wire [7:0] _4444;
    wire [7:0] _4453;
    wire [7:0] _4493;
    wire [7:0] _4494;
    wire [7:0] _4496;
    wire [7:0] _4498;
    wire [7:0] _157;
    reg [7:0] f_poe;
    wire [7:0] _4501;
    wire [7:0] _160;
    wire [7:0] _6990;
    reg _3149;
    wire _3147;
    wire _3146;
    wire _3144;
    wire _3145;
    wire _3143;
    wire _3142;
    wire _3141;
    wire [2:0] _3140;
    reg _3148;
    wire _3139;
    wire _3150;
    reg _3137;
    wire _3135;
    wire _3134;
    wire _3132;
    wire _3133;
    wire _3131;
    wire _3130;
    wire _3129;
    wire [2:0] _3128;
    reg _3136;
    wire _3127;
    wire _3138;
    reg _3125;
    wire _3123;
    wire _3122;
    wire _3120;
    wire _3121;
    wire _3119;
    wire _3118;
    wire _3117;
    wire [2:0] _3116;
    reg _3124;
    wire _3115;
    wire _3126;
    reg _3113;
    wire _3111;
    wire _3110;
    wire _3108;
    wire _3109;
    wire _3107;
    wire _3106;
    wire _3105;
    wire [2:0] _3104;
    reg _3112;
    wire _3103;
    wire _3114;
    reg _3101;
    wire _3099;
    wire _3098;
    wire _3096;
    wire _3097;
    wire _3095;
    wire _3094;
    wire _3093;
    wire [2:0] _3092;
    reg _3100;
    wire _3091;
    wire _3102;
    reg _3089;
    wire _3087;
    wire _3086;
    wire _3084;
    wire _3085;
    wire _3083;
    wire _3082;
    wire _3081;
    wire [2:0] _3080;
    reg _3088;
    wire _3079;
    wire _3090;
    reg _3077;
    wire _3075;
    wire _3074;
    wire _3072;
    wire _3073;
    wire _3071;
    wire _3070;
    wire _3069;
    wire [2:0] _3068;
    reg _3076;
    wire _3067;
    wire _3078;
    wire _4520;
    wire _162;
    wire _4518;
    wire _4519;
    wire _4521;
    wire _4523;
    wire _163;
    reg _3063;
    wire _165;
    wire f_lane1_ck;
    wire _4542;
    wire _167;
    wire _4540;
    wire _4541;
    wire _4543;
    wire _4545;
    wire _168;
    reg _3059;
    wire _170;
    wire f_lane0_ck;
    reg _3065;
    wire _3055;
    wire _3054;
    wire _3052;
    wire _3053;
    wire _3051;
    wire _3050;
    wire [3:0] _6981;
    wire [7:0] _6983;
    wire [5:0] _6977;
    wire [7:0] _6979;
    wire [6:0] _6973;
    wire [7:0] _6975;
    wire _6972;
    wire [7:0] _6976;
    wire _6971;
    wire [7:0] _6980;
    wire _6970;
    wire [7:0] _6984;
    wire [7:0] _6985;
    wire [3:0] _4488;
    wire [7:0] _4490;
    wire [5:0] _4484;
    wire [7:0] _4486;
    wire [6:0] _4480;
    wire [7:0] _4482;
    wire [7:0] _4477;
    wire [7:0] _4476;
    reg [7:0] _4479;
    wire _4469;
    wire [7:0] _4483;
    wire _4468;
    wire [7:0] _4487;
    wire _4467;
    wire [7:0] _4491;
    wire _4454;
    wire f_a_tx_en;
    wire [7:0] _4492;
    wire [7:0] _6968;
    wire [7:0] _6964;
    wire [7:0] _6962;
    wire [7:0] _6961;
    wire [7:0] _6960;
    wire [7:0] _6959;
    reg [7:0] _6963;
    wire [7:0] _6965;
    wire [7:0] _6966;
    wire [7:0] _4441;
    wire [7:0] _4439;
    wire [7:0] _4438;
    wire [7:0] _4437;
    wire [7:0] _4436;
    reg [7:0] _4440;
    wire [7:0] f_a_mask;
    wire [7:0] _6957;
    wire [7:0] _6958;
    wire [7:0] _6967;
    wire [7:0] _6969;
    wire [7:0] _6986;
    wire _4433;
    wire f_drive;
    wire _4435;
    wire [7:0] _6987;
    wire _172;
    wire _174;
    wire _2714;
    wire _2715;
    wire [6:0] _2710;
    wire _2711;
    wire [6:0] _2708;
    wire _2709;
    wire _2712;
    wire [31:0] _176;
    wire [31:0] _6950;
    wire [31:0] _4657;
    wire [30:0] _4655;
    wire [31:0] _4656;
    wire [31:0] _4658;
    wire [30:0] _4652;
    wire [31:0] _4653;
    wire [30:0] _4645;
    wire [31:0] _4646;
    wire [31:0] _4648;
    wire [30:0] _4642;
    wire [31:0] _4643;
    wire [30:0] _4635;
    wire [31:0] _4636;
    wire [31:0] _4638;
    wire [30:0] _4632;
    wire [31:0] _4633;
    wire [30:0] _4625;
    wire [31:0] _4626;
    wire [31:0] _4628;
    wire [30:0] _4622;
    wire [31:0] _4623;
    wire [30:0] _4615;
    wire [31:0] _4616;
    wire [31:0] _4618;
    wire [30:0] _4612;
    wire [31:0] _4613;
    wire [30:0] _4605;
    wire [31:0] _4606;
    wire [31:0] _4608;
    wire [30:0] _4602;
    wire [31:0] _4603;
    wire [30:0] _4595;
    wire [31:0] _4596;
    wire [31:0] _4598;
    wire [30:0] _4592;
    wire [31:0] _4593;
    wire [30:0] _4585;
    wire [31:0] _4586;
    wire [31:0] _4588;
    wire [30:0] _4582;
    wire [31:0] _4583;
    wire [7:0] _4576;
    wire [7:0] _4575;
    wire [7:0] _4574;
    wire [7:0] _4573;
    wire [7:0] _4572;
    wire [7:0] _4571;
    wire [7:0] _4570;
    wire [7:0] _4569;
    wire [7:0] _4568;
    wire [7:0] _4567;
    wire [7:0] _4566;
    wire [7:0] _4565;
    wire [7:0] _4564;
    wire [7:0] _4563;
    wire [7:0] _4562;
    wire [7:0] _4561;
    wire [3:0] _4558;
    wire [3:0] _4560;
    reg [7:0] _4577;
    wire [31:0] _4578;
    wire _4555;
    wire _4556;
    wire [31:0] _4660;
    wire [31:0] _4553;
    wire [31:0] _4661;
    wire [31:0] _177;
    reg [31:0] _4551;
    wire [31:0] _4579;
    wire _4580;
    wire [31:0] _4589;
    wire _4590;
    wire [31:0] _4599;
    wire _4600;
    wire [31:0] _4609;
    wire _4610;
    wire [31:0] _4619;
    wire _4620;
    wire [31:0] _4629;
    wire _4630;
    wire [31:0] _4639;
    wire _4640;
    wire [31:0] _4649;
    wire _4650;
    wire [31:0] _4659;
    wire [31:0] _6951;
    wire f_sw_match;
    wire _6953;
    wire _6955;
    wire _6944;
    wire _6945;
    wire _6947;
    wire _6949;
    wire [12:0] _4664;
    wire [12:0] _4665;
    wire [12:0] _4663;
    wire [12:0] _4666;
    wire [12:0] _178;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6940;
    wire _180;
    wire _6934;
    wire _6935;
    wire _6936;
    wire _6937;
    wire _6942;
    wire _4547;
    wire [1:0] _6926;
    wire [1:0] _6922;
    wire _6913;
    wire [1:0] _6915;
    wire _6912;
    wire [1:0] _6917;
    wire _6911;
    wire [1:0] _6919;
    wire [1:0] _6920;
    wire [7:0] _1723;
    wire _1725;
    wire _1716;
    wire [15:0] _1711;
    wire _1712;
    wire _1713;
    wire _1710;
    wire _1714;
    wire _1717;
    wire [3:0] _1707;
    wire _1709;
    wire _1718;
    wire _1705;
    wire _1701;
    wire _1702;
    wire _1699;
    wire _1703;
    wire _1706;
    wire _1697;
    wire [15:0] _1692;
    wire _1693;
    wire _1690;
    wire _1694;
    wire _1688;
    wire _1695;
    wire _1698;
    wire [1:0] _1687;
    reg _1719;
    wire _1686;
    wire _1720;
    wire _1679;
    wire _1678;
    wire _1680;
    wire _1681;
    wire _1682;
    wire [3:0] _1676;
    reg _1683;
    wire _1684;
    wire [15:0] _1671;
    wire _1673;
    wire [16:0] _1666;
    wire [15:0] _1661;
    wire [15:0] _1660;
    wire _1658;
    wire _1659;
    wire [15:0] _1662;
    wire [16:0] _1663;
    wire [16:0] _1664;
    reg [16:0] _1667;
    wire _1668;
    wire _1669;
    wire [15:0] _1653;
    wire _1655;
    wire [13:0] _1645;
    wire [16:0] _1646;
    wire [15:0] _1642;
    wire [15:0] _1641;
    wire _1639;
    wire _1640;
    wire [15:0] _1643;
    wire [16:0] _1644;
    wire [16:0] _1647;
    reg [16:0] _1650;
    wire [16:0] _1637;
    wire _1651;
    wire _1652;
    wire _1656;
    wire _1670;
    wire [1:0] _1579;
    reg [15:0] _1634;
    wire _1636;
    wire _1674;
    wire [7:0] _1628;
    wire _1630;
    wire _1631;
    wire _1627;
    wire _1632;
    wire [7:0] _1621;
    wire [7:0] _1619;
    wire [7:0] _1620;
    wire [7:0] _1622;
    wire _1624;
    wire _1625;
    wire _1633;
    wire _1675;
    wire _1685;
    wire _1721;
    wire _1722;
    wire _1726;
    wire f_fire3;
    wire [7:0] _1172;
    wire _1174;
    wire _1160;
    wire _1156;
    wire _1157;
    wire _1154;
    wire _1158;
    wire _1161;
    wire [3:0] _1151;
    wire _1153;
    wire _1162;
    wire _1146;
    wire _1142;
    wire _1143;
    wire _1140;
    wire _1144;
    wire _1147;
    wire _1138;
    wire [15:0] _1133;
    wire _1134;
    wire _1128;
    wire _1135;
    wire _1126;
    wire _1136;
    wire _1139;
    wire [1:0] _1125;
    reg _1163;
    wire _1124;
    wire _1164;
    wire _995;
    wire _994;
    wire _996;
    wire _1000;
    wire _1001;
    wire [3:0] _992;
    reg _1116;
    wire _1117;
    wire [15:0] _987;
    wire _989;
    wire [15:0] _977;
    wire [15:0] _976;
    wire _974;
    wire _975;
    wire [15:0] _978;
    wire [16:0] _979;
    wire [16:0] _980;
    reg [16:0] _983;
    wire _984;
    wire _985;
    wire [15:0] _969;
    wire _971;
    wire [16:0] _962;
    wire [15:0] _652;
    wire [15:0] _651;
    wire _649;
    wire _650;
    wire [15:0] _653;
    wire [16:0] _654;
    wire [16:0] _963;
    reg [16:0] _966;
    wire [16:0] _642;
    wire _967;
    wire _968;
    wire _972;
    wire _986;
    wire [1:0] _628;
    reg [15:0] _638;
    wire _640;
    wire _990;
    wire [7:0] _622;
    wire _624;
    wire _625;
    wire _612;
    wire _626;
    wire [7:0] _605;
    wire [7:0] _603;
    wire [7:0] _604;
    wire [7:0] _606;
    wire _608;
    wire [127:0] _589;
    wire [2:0] _6896;
    wire [5:0] _1737;
    wire [5:0] _182;
    wire [5:0] _4683;
    wire [5:0] _184;
    wire [5:0] _4670;
    wire [5:0] _185;
    reg [5:0] _4669;
    wire _4673;
    wire [5:0] _4674;
    wire [5:0] _4675;
    wire [5:0] _4684;
    wire _4671;
    wire [5:0] _4685;
    wire [5:0] _4686;
    wire [5:0] _186;
    reg [5:0] _1738;
    wire [5:0] _4679;
    wire [5:0] _4678;
    wire [5:0] _4677;
    wire [5:0] _4676;
    reg [5:0] _4680;
    wire _4681;
    wire _4682;
    wire [2:0] _6892;
    wire _6887;
    wire [2:0] _6889;
    wire [7:0] _3223;
    wire _3225;
    wire _3226;
    wire _3221;
    wire _3222;
    wire f_unexp_now;
    wire _4690;
    wire _4691;
    wire _4693;
    wire _4694;
    wire _4689;
    wire _4687;
    wire _4695;
    wire _187;
    reg _3218;
    wire _3219;
    wire [15:0] _6881;
    wire _6877;
    wire [14:0] _6876;
    wire [15:0] _6878;
    wire [15:0] _6873;
    wire [15:0] _6874;
    wire _6870;
    wire _6871;
    wire _6872;
    wire [15:0] _6875;
    wire _6867;
    wire _6868;
    wire [15:0] _6879;
    wire [2:0] _6733;
    wire [2:0] _6731;
    wire [2:0] _6730;
    wire [2:0] _6729;
    wire [2:0] _6728;
    wire [7:0] _1518;
    wire _1520;
    wire _1511;
    wire _1507;
    wire _1508;
    wire _1505;
    wire _1509;
    wire _1512;
    wire [3:0] _1502;
    wire _1504;
    wire _1513;
    wire _1500;
    wire _1496;
    wire _1497;
    wire _1494;
    wire _1498;
    wire _1501;
    wire _1492;
    wire [15:0] _1487;
    wire _1488;
    wire _1482;
    wire _1489;
    wire _1480;
    wire _1490;
    wire _1493;
    wire [1:0] _1479;
    reg _1514;
    wire _1478;
    wire _1515;
    wire _1471;
    wire _1470;
    wire _1472;
    wire _1473;
    wire _1474;
    wire [3:0] _1468;
    reg _1475;
    wire _1476;
    wire [15:0] _1463;
    wire _1465;
    wire [15:0] _1453;
    wire [15:0] _1452;
    wire _1450;
    wire _1451;
    wire [15:0] _1454;
    wire [16:0] _1455;
    wire [16:0] _1456;
    reg [16:0] _1459;
    wire _1460;
    wire _1461;
    wire [15:0] _1445;
    wire _1447;
    wire [16:0] _1438;
    wire [15:0] _1390;
    wire [15:0] _1389;
    wire _1387;
    wire _1388;
    wire [15:0] _1391;
    wire [16:0] _1392;
    wire [16:0] _1439;
    reg [16:0] _1442;
    wire [16:0] _1385;
    wire _1443;
    wire _1444;
    wire _1448;
    wire _1462;
    wire [1:0] _1381;
    reg [15:0] _1382;
    wire _1384;
    wire _1466;
    wire [7:0] _1375;
    wire _1377;
    wire _1378;
    wire _1374;
    wire _1379;
    wire [7:0] _1368;
    wire [7:0] _1366;
    wire [7:0] _1367;
    wire [7:0] _1369;
    wire _1371;
    wire _1372;
    wire _1380;
    wire _1467;
    wire _1477;
    wire _1516;
    wire _1517;
    wire _1521;
    wire f_fire2;
    wire [1:0] _1525;
    wire [1:0] f_policy;
    wire _1206;
    wire f_valid3;
    wire [7:0] _1196;
    wire f_valid2;
    wire [7:0] _1190;
    wire [7:0] _1184;
    wire [7:0] _1178;
    wire [7:0] _1179;
    wire [7:0] _1185;
    wire [7:0] _1191;
    wire [7:0] f_relevant;
    wire [7:0] _1198;
    wire _1200;
    wire _1201;
    wire f_amb_now;
    wire _1203;
    wire _1207;
    wire [7:0] _1170;
    wire [7:0] _4700;
    wire [7:0] _4701;
    wire _4697;
    wire [7:0] _4699;
    wire _4696;
    wire [7:0] _4702;
    wire [7:0] _4704;
    wire [7:0] _188;
    reg [7:0] _1169;
    wire [7:0] f_multi_eff;
    wire [7:0] _1361;
    wire _1363;
    wire _1354;
    wire _1350;
    wire _1351;
    wire _1348;
    wire _1352;
    wire _1355;
    wire [15:0] _1148;
    wire _4709;
    wire _4708;
    wire _4710;
    wire _4707;
    wire _4711;
    wire _4706;
    wire _4712;
    wire [14:0] _4705;
    wire [15:0] _4713;
    wire [15:0] _189;
    reg [15:0] _1150;
    wire [3:0] _1345;
    wire _1347;
    wire _1356;
    wire _1343;
    wire _1339;
    wire _1340;
    wire _1337;
    wire _1341;
    wire _1344;
    wire _1335;
    wire [15:0] _1330;
    wire _1331;
    wire _1325;
    wire _1332;
    wire _1323;
    wire _1333;
    wire _1336;
    wire [1:0] _1322;
    reg _1357;
    wire [1:0] _191;
    wire [1:0] _4714;
    wire [1:0] _192;
    reg [1:0] _1121;
    wire _1123;
    wire _1321;
    wire _1358;
    wire [7:0] _194;
    wire [7:0] _1111;
    wire [7:0] _1112;
    wire _1114;
    wire _4718;
    wire _4716;
    wire _4719;
    wire _4721;
    wire _4723;
    wire _195;
    reg _1110;
    wire f_flag15;
    wire [7:0] _5221;
    wire _5222;
    wire [7:0] _5187;
    wire [7:0] _5188;
    wire [15:0] _5189;
    wire [15:0] _5183;
    wire [14:0] _5181;
    wire [15:0] _5182;
    wire [15:0] _5184;
    wire [14:0] _5178;
    wire [15:0] _5179;
    wire [14:0] _5171;
    wire [15:0] _5172;
    wire [15:0] _5174;
    wire [14:0] _5168;
    wire [15:0] _5169;
    wire [14:0] _5161;
    wire [15:0] _5162;
    wire [15:0] _5164;
    wire [14:0] _5158;
    wire [15:0] _5159;
    wire [14:0] _5151;
    wire [15:0] _5152;
    wire [15:0] _5154;
    wire [14:0] _5148;
    wire [15:0] _5149;
    wire [14:0] _5141;
    wire [15:0] _5142;
    wire [15:0] _5144;
    wire [14:0] _5138;
    wire [15:0] _5139;
    wire [14:0] _5131;
    wire [15:0] _5132;
    wire [15:0] _5134;
    wire [14:0] _5128;
    wire [15:0] _5129;
    wire [14:0] _5121;
    wire [15:0] _5122;
    wire [15:0] _5124;
    wire [14:0] _5118;
    wire [15:0] _5119;
    wire [14:0] _5111;
    wire [15:0] _5112;
    wire [15:0] _5114;
    wire [14:0] _5108;
    wire [15:0] _5109;
    wire [15:0] _5104;
    wire [15:0] _5105;
    wire _5106;
    wire [15:0] _5115;
    wire _5116;
    wire [15:0] _5125;
    wire _5126;
    wire [15:0] _5135;
    wire _5136;
    wire [15:0] _5145;
    wire _5146;
    wire [15:0] _5155;
    wire _5156;
    wire [15:0] _5165;
    wire _5166;
    wire [15:0] _5175;
    wire _5176;
    wire [15:0] _5185;
    wire [7:0] _5099;
    wire [6:0] _5096;
    wire [7:0] _5098;
    wire [7:0] _5100;
    wire [6:0] _5093;
    wire [7:0] _5095;
    wire [6:0] _5086;
    wire [7:0] _5088;
    wire [7:0] _5090;
    wire [6:0] _5083;
    wire [7:0] _5085;
    wire [6:0] _5076;
    wire [7:0] _5078;
    wire [7:0] _5080;
    wire [6:0] _5073;
    wire [7:0] _5075;
    wire [6:0] _5066;
    wire [7:0] _5068;
    wire [7:0] _5070;
    wire [6:0] _5063;
    wire [7:0] _5065;
    wire [6:0] _5056;
    wire [7:0] _5058;
    wire [7:0] _5060;
    wire [6:0] _5053;
    wire [7:0] _5055;
    wire [6:0] _5046;
    wire [7:0] _5048;
    wire [7:0] _5050;
    wire [6:0] _5043;
    wire [7:0] _5045;
    wire [6:0] _5036;
    wire [7:0] _5038;
    wire [7:0] _5040;
    wire [6:0] _5033;
    wire [7:0] _5035;
    wire [6:0] _5026;
    wire [7:0] _5028;
    wire [7:0] _5030;
    wire [6:0] _5023;
    wire [7:0] _5025;
    reg [7:0] _5019;
    wire _4745;
    wire [7:0] _5020;
    wire [7:0] _4744;
    wire [7:0] _5021;
    wire _5022;
    wire [7:0] _5031;
    wire _5032;
    wire [7:0] _5041;
    wire _5042;
    wire [7:0] _5051;
    wire _5052;
    wire [7:0] _5061;
    wire _5062;
    wire [7:0] _5071;
    wire _5072;
    wire [7:0] _5081;
    wire _5082;
    wire [7:0] _5091;
    wire _5092;
    wire [7:0] _5101;
    wire [15:0] _5102;
    wire _4738;
    wire [15:0] _4741;
    wire _5193;
    wire [15:0] _5195;
    wire [15:0] _5191;
    wire [15:0] _5196;
    wire [15:0] _196;
    reg [15:0] _2727;
    wire _5212;
    wire _5208;
    wire _5206;
    wire _5207;
    wire _5209;
    wire _5204;
    wire _5210;
    wire _5214;
    wire _5216;
    wire _197;
    reg _4736;
    wire [15:0] _4742;
    reg [15:0] _5190;
    wire _5220;
    wire _5218;
    wire _5223;
    wire _4729;
    reg _4732;
    wire _4728;
    wire _4733;
    wire _5224;
    wire [1:0] _4724;
    wire _4726;
    wire _4727;
    wire _5226;
    wire _198;
    reg _1106;
    wire _5240;
    wire _5241;
    wire _5242;
    wire _5243;
    wire _5245;
    wire _5247;
    wire _199;
    reg _1103;
    wire [2:0] _201;
    wire [1:0] _1097;
    wire _1099;
    wire _1100;
    wire _1107;
    wire [7:0] _5248;
    wire [7:0] _5250;
    wire [7:0] _202;
    reg [7:0] f_prev_rx;
    wire [7:0] _1091;
    wire [7:0] _1092;
    wire [7:0] _1093;
    wire _1095;
    wire [31:0] _5295;
    wire _5296;
    wire [15:0] _5290;
    wire [15:0] _5291;
    wire [15:0] _5292;
    wire _5294;
    wire _5297;
    wire _5265;
    wire _5266;
    wire _5268;
    wire _5269;
    wire _5270;
    wire _5271;
    wire _5273;
    wire _203;
    reg g_crc_bad;
    wire _5267;
    wire _5284;
    wire [5:0] _5282;
    wire _5283;
    wire _5285;
    wire _5286;
    wire _5287;
    wire _5288;
    wire _5289;
    wire _5277;
    wire _5275;
    wire _5274;
    wire _5276;
    wire _5278;
    wire _204;
    reg g_resid_chk;
    wire _5298;
    wire _5300;
    wire _5302;
    wire _205;
    reg _1087;
    wire f_flag13;
    wire _5306;
    wire _5304;
    wire _5307;
    wire _5309;
    wire _5311;
    wire _206;
    reg _1079;
    wire _5325;
    wire _5326;
    wire _5327;
    wire _5328;
    wire _5330;
    wire _5332;
    wire _207;
    reg _1076;
    wire _5378;
    wire [15:0] _5372;
    wire [15:0] _5373;
    wire [15:0] _5374;
    wire _5376;
    wire _5379;
    wire _5347;
    wire _5348;
    wire _5350;
    wire _5351;
    wire _5352;
    wire _5353;
    wire _5355;
    wire _208;
    reg g_crc_bad_0;
    wire _5349;
    wire _5366;
    wire _5365;
    wire _5367;
    wire _5368;
    wire _5369;
    wire _5370;
    wire _5371;
    wire _5359;
    wire _5357;
    wire _5356;
    wire _5358;
    wire _5360;
    wire _209;
    reg g_resid_chk_0;
    wire _5380;
    wire _5382;
    wire _5384;
    wire _210;
    reg _1073;
    wire [7:0] _212;
    wire [7:0] _1061;
    wire [7:0] _1062;
    wire [7:0] _214;
    wire [6:0] _1057;
    wire [7:0] _1058;
    wire _216;
    wire [7:0] _1059;
    wire [7:0] _1060;
    wire [7:0] _1063;
    wire f_match_a;
    wire _1053;
    wire _1051;
    wire _1049;
    wire _1047;
    wire _1045;
    wire _1043;
    wire _1041;
    wire _5399;
    wire _5397;
    wire _5400;
    wire _5401;
    wire [7:0] _5448;
    wire [7:0] _5450;
    wire [7:0] _217;
    reg [7:0] _1039;
    wire _1040;
    wire _1042;
    wire _1044;
    wire _1046;
    wire _1048;
    wire _1050;
    wire _1052;
    wire _1054;
    wire _5391;
    wire _5390;
    wire _5392;
    wire _5387;
    wire _5386;
    wire _5388;
    wire _5393;
    wire _5394;
    wire _5395;
    wire _5452;
    wire _218;
    reg _1036;
    wire _1055;
    wire _1032;
    wire _1030;
    wire _1028;
    wire _1026;
    wire _1024;
    wire _1022;
    wire _1020;
    wire _1019;
    wire _1021;
    wire _1023;
    wire _1025;
    wire _1027;
    wire _1029;
    wire _1031;
    wire _1033;
    wire _220;
    wire f_flag6;
    wire [5:0] _5490;
    wire [5:0] _5488;
    wire [5:0] _5491;
    wire [5:0] _5484;
    wire [5:0] _5485;
    wire _5480;
    wire _5474;
    wire _5475;
    wire _5463;
    wire _5462;
    wire _5464;
    wire _5457;
    wire _5458;
    wire _5465;
    wire _5454;
    wire _5453;
    wire _5455;
    wire _5456;
    wire _5467;
    wire _221;
    reg _5461;
    wire _5476;
    wire _5473;
    wire _5477;
    wire _5470;
    wire _5471;
    wire _5199;
    wire _5197;
    wire _5198;
    wire _5200;
    reg _5203;
    wire _5468;
    wire _5469;
    wire _5472;
    wire _5478;
    wire _222;
    wire _5481;
    wire _5479;
    wire _5482;
    wire [5:0] _5493;
    reg [5:0] _5496;
    wire [5:0] f_rx_rc;
    wire _4212;
    wire _4229;
    wire _225;
    wire _4230;
    wire _4215;
    wire _4213;
    wire _5503;
    wire _5499;
    wire _5497;
    wire _5498;
    wire _5500;
    wire _5504;
    wire f_rx_push;
    wire _4214;
    wire _4216;
    wire _5486;
    wire [5:0] _5492;
    wire [5:0] _5505;
    reg [5:0] _5508;
    wire [5:0] f_rx_used;
    wire _1018;
    wire _1014;
    wire [6:0] _5528;
    wire [7:0] _5529;
    wire [3:0] _5524;
    wire [7:0] _5525;
    wire [5:0] _5521;
    wire [7:0] _5522;
    wire [6:0] _5518;
    wire [7:0] _5519;
    wire [1:0] _4473;
    wire _4471;
    wire [1:0] _4474;
    reg [7:0] _5527;
    wire [7:0] _5530;
    wire _5516;
    wire _5515;
    wire _5514;
    wire _5513;
    wire _5512;
    wire _5511;
    wire _5510;
    wire _5509;
    wire [7:0] _5517;
    wire [7:0] _5016;
    reg [7:0] _5531;
    wire [7:0] _5532;
    wire [7:0] _228;
    reg [7:0] f_tx_sr;
    wire _1010;
    wire [7:0] _230;
    wire [7:0] _5543;
    wire [7:0] _232;
    wire _234;
    wire [7:0] _5544;
    wire [7:0] _5541;
    wire [1:0] _5538;
    wire [1:0] _5536;
    wire [1:0] _5535;
    wire [1:0] _5534;
    wire [1:0] _5533;
    reg [1:0] _5537;
    wire [1:0] _5539;
    reg [7:0] _5545;
    wire [7:0] _5546;
    wire [7:0] _235;
    reg [7:0] _1004;
    wire _1006;
    wire f_tx_head_mark;
    wire [5:0] _6712;
    wire [5:0] _6710;
    wire [5:0] _6713;
    wire _2881;
    wire _4818;
    wire _4815;
    wire _237;
    wire _4816;
    wire _2877;
    wire _2878;
    wire _2492;
    wire [2:0] _2486;
    wire _2481;
    wire g_tx_bit;
    wire _2482;
    wire _2483;
    wire _2484;
    wire [2:0] _2487;
    wire _2489;
    wire _2490;
    wire _2452;
    wire _2451;
    wire _2453;
    wire _2491;
    wire _2493;
    reg _2496;
    wire _2443;
    wire _2444;
    wire _2439;
    wire [5:0] _2430;
    wire _2431;
    wire _2432;
    wire [9:0] _2426;
    wire _2428;
    wire _2429;
    wire _2433;
    wire _2410;
    wire _6699;
    wire _6700;
    wire _6701;
    wire [1:0] _6704;
    wire _6692;
    wire _6693;
    wire _6694;
    wire _6695;
    wire [1:0] _6697;
    wire [2:0] _6678;
    wire [2:0] _6675;
    wire _6671;
    wire _6669;
    wire _6670;
    wire _6672;
    wire [2:0] _6676;
    wire _6667;
    wire [2:0] _6679;
    wire _6680;
    wire [2:0] _6661;
    wire _6657;
    wire _6655;
    wire _6656;
    wire _6658;
    wire [2:0] _6662;
    wire _6653;
    wire [2:0] _6664;
    wire _6665;
    wire _6681;
    wire _6682;
    wire _6683;
    wire _6649;
    wire _6647;
    wire _6650;
    wire [15:0] _6642;
    wire _6643;
    wire _6640;
    wire _6644;
    wire _6638;
    wire _6636;
    wire _6637;
    wire _6639;
    wire _6645;
    wire _6651;
    wire _6684;
    wire [1:0] _6686;
    wire [1:0] _6688;
    wire [1:0] _6632;
    wire _6626;
    wire [1:0] _6628;
    wire [1:0] _6630;
    wire [1:0] _6633;
    wire _5577;
    wire _5578;
    wire _238;
    reg _5549;
    wire _5590;
    wire _5588;
    wire _5589;
    reg _5591;
    wire _5592;
    wire _5593;
    wire _5585;
    wire _5582;
    wire _5579;
    wire _5580;
    wire _5583;
    wire _5584;
    wire _5586;
    wire _5594;
    wire _5596;
    wire _5598;
    wire _5600;
    wire _5602;
    wire _239;
    reg f_lane0_out;
    wire _2771;
    wire _2772;
    wire _2362;
    wire _2359;
    wire [13:0] _2350;
    wire [15:0] _2351;
    wire [14:0] _2347;
    wire [15:0] _2348;
    wire [15:0] _2352;
    wire [14:0] _2344;
    wire [15:0] _2345;
    wire _2342;
    wire [15:0] _2353;
    reg [15:0] _2356;
    wire _2357;
    wire _2341;
    wire _2358;
    wire _2360;
    wire _2363;
    wire _6614;
    wire _6612;
    wire _6610;
    wire _6611;
    wire _6613;
    wire _6615;
    wire _6608;
    wire _6609;
    wire _6616;
    wire _6617;
    wire _2805;
    wire _2806;
    wire [2:0] _241;
    wire [2:0] _6599;
    wire [2:0] _6600;
    wire [2:0] _6595;
    wire _6591;
    wire _6589;
    wire _6590;
    wire _6592;
    wire [2:0] _6596;
    wire _6587;
    wire [2:0] _6601;
    wire [2:0] _6602;
    wire [2:0] _6581;
    wire [2:0] _6582;
    wire [2:0] _6577;
    wire _5605;
    wire _5603;
    wire _5604;
    wire _5606;
    wire _5608;
    wire _242;
    reg g_last;
    wire _2803;
    wire _2800;
    wire _2804;
    wire _5573;
    wire _5572;
    wire _5571;
    wire _5570;
    wire _5569;
    wire _5568;
    wire _5567;
    wire _5563;
    wire _5562;
    wire _5561;
    wire _5560;
    wire _5559;
    wire _5558;
    wire _5557;
    wire _5556;
    wire [7:0] _5564;
    wire [7:0] _5565;
    wire _5566;
    reg _5574;
    wire _244;
    wire [31:0] _246;
    wire [30:0] _5644;
    wire [31:0] _5646;
    wire _5637;
    wire _5638;
    wire [31:0] _5640;
    wire [30:0] _5634;
    wire [31:0] _5636;
    wire [31:0] _5641;
    wire [5:0] _5630;
    wire _5631;
    wire _5632;
    wire [9:0] _5625;
    wire _5627;
    wire _5628;
    wire _5624;
    wire _5629;
    wire _5633;
    wire [31:0] _5642;
    wire [31:0] _5643;
    wire [31:0] _5647;
    wire [31:0] _5648;
    wire [31:0] _5649;
    wire [31:0] _248;
    wire _5615;
    wire _5616;
    wire [31:0] _5618;
    wire [30:0] _5612;
    wire [31:0] _5614;
    wire [31:0] _5619;
    wire [30:0] _5609;
    wire [31:0] _5611;
    wire [31:0] _5620;
    wire [31:0] _5621;
    wire [31:0] _5622;
    wire [31:0] _5623;
    wire [31:0] _5650;
    wire [31:0] _5651;
    wire [31:0] _5653;
    wire [31:0] _249;
    reg [31:0] g_crc;
    wire _5345;
    wire _5346;
    wire _5575;
    wire _5576;
    wire _6573;
    wire _6571;
    wire _6572;
    wire _6574;
    wire [2:0] _6578;
    wire _6569;
    wire [2:0] _6583;
    wire [2:0] _6584;
    wire _2459;
    wire _6566;
    wire _2646;
    wire _6359;
    wire _6357;
    wire _6351;
    wire _2667;
    wire _2662;
    wire _6303;
    wire _6304;
    wire _6305;
    wire [1:0] _6308;
    wire _6296;
    wire _6297;
    wire _6298;
    wire _6299;
    wire [1:0] _6301;
    wire [2:0] _6282;
    wire [2:0] _6279;
    wire _6275;
    wire _6273;
    wire _6274;
    wire _6276;
    wire [2:0] _6280;
    wire _6271;
    wire [2:0] _6283;
    wire _6284;
    wire [2:0] _6265;
    wire _6261;
    wire _6259;
    wire _6260;
    wire _6262;
    wire [2:0] _6266;
    wire _6257;
    wire [2:0] _6268;
    wire _6269;
    wire _6285;
    wire _6286;
    wire _6287;
    wire _6253;
    wire _6251;
    wire _6254;
    wire [15:0] _6246;
    wire _6247;
    wire _6244;
    wire _6248;
    wire _6242;
    wire _6240;
    wire _6241;
    wire _6243;
    wire _6249;
    wire _6255;
    wire _6288;
    wire [1:0] _6290;
    wire [1:0] _6292;
    wire [1:0] _6236;
    wire _6230;
    wire [1:0] _6232;
    wire [1:0] _6234;
    wire [1:0] _6237;
    wire [1:0] _6239;
    wire _2011;
    wire _2008;
    wire [13:0] _1999;
    wire [15:0] _2000;
    wire [14:0] _1996;
    wire [15:0] _1997;
    wire [15:0] _2001;
    wire [14:0] _1993;
    wire [15:0] _1994;
    wire _1991;
    wire [15:0] _2002;
    reg [15:0] _2005;
    wire _2006;
    wire _1990;
    wire _2007;
    wire _2009;
    wire _2012;
    wire _6222;
    wire _6220;
    wire _6218;
    wire _6219;
    wire _6221;
    wire _6223;
    wire _6216;
    wire _6217;
    wire _6224;
    wire _6225;
    wire _2864;
    wire _2865;
    wire [2:0] _251;
    wire [2:0] _6207;
    wire [2:0] _6208;
    wire [2:0] _6203;
    wire _6199;
    wire _6197;
    wire _6198;
    wire _6200;
    wire [2:0] _6204;
    wire _6195;
    wire [2:0] _6209;
    wire [2:0] _6210;
    wire [2:0] _6189;
    wire [2:0] _6190;
    wire [2:0] _6185;
    wire _6181;
    wire _6179;
    wire _6180;
    wire _6182;
    wire [2:0] _6186;
    wire _6177;
    wire [2:0] _6191;
    wire [2:0] _6192;
    wire _2044;
    wire _2043;
    wire _2042;
    wire _2041;
    wire _2040;
    wire _2039;
    wire _2038;
    wire _4516;
    wire _4509;
    wire _5924;
    wire _5684;
    wire _5685;
    wire _252;
    reg _5656;
    wire _5911;
    wire _5909;
    wire _5910;
    wire _5688;
    wire _5686;
    wire _5687;
    wire _5689;
    wire _5691;
    wire _253;
    reg g_last_0;
    wire _2862;
    wire _2859;
    wire _2863;
    wire _5680;
    wire _5679;
    wire _5678;
    wire _5677;
    wire _5676;
    wire _5675;
    wire _5674;
    wire _5670;
    wire _5669;
    wire _5668;
    wire _5667;
    wire _5666;
    wire _5665;
    wire _5664;
    wire [7:0] _5695;
    wire [7:0] _254;
    reg [7:0] _5694;
    wire [7:0] _255;
    wire _5010;
    wire _5011;
    wire [8:0] _5008;
    reg [8:0] _5012;
    wire _5004;
    wire _5005;
    reg [8:0] _5006;
    wire _4998;
    wire _4999;
    reg [8:0] _5000;
    wire _4992;
    wire _4993;
    reg [8:0] _4994;
    wire _4986;
    wire _4987;
    reg [8:0] _4988;
    wire _4980;
    wire _4981;
    reg [8:0] _4982;
    wire _4974;
    wire _4975;
    reg [8:0] _4976;
    wire _4968;
    wire _4969;
    reg [8:0] _4970;
    wire _4962;
    wire _4963;
    reg [8:0] _4964;
    wire _4956;
    wire _4957;
    reg [8:0] _4958;
    wire _4950;
    wire _4951;
    reg [8:0] _4952;
    wire _4944;
    wire _4945;
    reg [8:0] _4946;
    wire _4938;
    wire _4939;
    reg [8:0] _4940;
    wire _4932;
    wire _4933;
    reg [8:0] _4934;
    wire _4926;
    wire _4927;
    reg [8:0] _4928;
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
    wire [4:0] _5697;
    wire [4:0] _5698;
    wire [4:0] _256;
    reg [4:0] _4822;
    wire _4824;
    wire _4825;
    wire [6:0] _5735;
    wire [7:0] _5736;
    wire [6:0] _5733;
    wire [7:0] _5734;
    wire _258;
    wire [7:0] _5737;
    wire [7:0] _5738;
    wire [7:0] _5739;
    wire [7:0] _5740;
    wire [7:0] _5741;
    wire [7:0] _2753;
    wire [7:0] _2752;
    wire [7:0] _2751;
    wire [7:0] _2750;
    wire [7:0] _2749;
    wire [7:0] _2748;
    wire [7:0] _2747;
    wire [7:0] _2746;
    wire [7:0] _2745;
    wire [7:0] _2744;
    wire [7:0] _2743;
    wire [7:0] _2742;
    wire [7:0] _2741;
    wire [7:0] _2740;
    wire [7:0] _2739;
    wire [7:0] _2738;
    reg [11:0] _2536;
    wire [11:0] _2690;
    wire [11:0] _5699;
    wire [11:0] _5700;
    wire [11:0] _259;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2691;
    wire [11:0] _2687;
    wire [11:0] _5701;
    wire [11:0] _5702;
    wire [11:0] _260;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2688;
    wire _1835;
    wire [11:0] _262;
    wire [12:0] _1823;
    wire _1829;
    wire _1830;
    wire _5706;
    wire _5707;
    wire _263;
    reg _2731;
    wire _5713;
    wire _5714;
    wire _265;
    wire _5708;
    wire _266;
    reg _5705;
    wire _5710;
    wire _2670;
    wire _2671;
    wire _2678;
    wire _2679;
    wire _2675;
    wire _2676;
    wire _2677;
    wire _2680;
    wire f_pkt_gh;
    wire _5711;
    wire _5715;
    wire _5717;
    wire _5719;
    wire _5721;
    wire _267;
    reg _2683;
    wire _5722;
    wire _268;
    wire _1831;
    wire _1832;
    wire _1833;
    wire _270;
    wire _1834;
    wire _1836;
    wire [11:0] _5723;
    wire [11:0] _271;
    reg [11:0] _2535;
    wire [11:0] _2689;
    wire [11:0] _2692;
    wire [11:0] _2693;
    wire [3:0] _5724;
    wire [3:0] _272;
    reg [3:0] _2737;
    reg [7:0] _2754;
    wire [7:0] _5728;
    wire [7:0] _273;
    reg [7:0] _5727;
    wire [7:0] _274;
    wire _5550;
    wire _5551;
    wire [7:0] _5552;
    wire [7:0] _5554;
    wire [7:0] _5555;
    wire [7:0] _5729;
    wire [7:0] _5730;
    wire [7:0] _5731;
    wire [7:0] _5732;
    wire [7:0] _5742;
    wire [7:0] _275;
    reg [7:0] g_byte;
    wire [7:0] _5750;
    wire [7:0] _5748;
    wire [7:0] _5751;
    wire [7:0] _276;
    reg [7:0] _5747;
    wire [7:0] _5831;
    wire [7:0] _5759;
    wire [7:0] _5757;
    wire [7:0] _5760;
    wire [7:0] _5761;
    wire [7:0] _277;
    reg [7:0] _5756;
    wire _4798;
    wire [7:0] _4800;
    wire _4796;
    wire [7:0] _4797;
    wire [7:0] _4801;
    wire [1:0] _4791;
    wire [7:0] _4793;
    wire [1:0] _4789;
    wire [7:0] _4790;
    wire [7:0] _4794;
    wire [2:0] _4784;
    wire [7:0] _4786;
    wire [2:0] _4782;
    wire [7:0] _4783;
    wire [7:0] _4787;
    wire [3:0] _4777;
    wire [7:0] _4779;
    wire [3:0] _4775;
    wire [7:0] _4776;
    wire [7:0] _4780;
    wire [4:0] _4770;
    wire [7:0] _4772;
    wire [4:0] _4768;
    wire [7:0] _4769;
    wire [7:0] _4773;
    wire [5:0] _4763;
    wire [7:0] _4765;
    wire [5:0] _4761;
    wire [7:0] _4762;
    wire [7:0] _4766;
    wire [6:0] _4756;
    wire [7:0] _4758;
    wire [6:0] _4754;
    wire [7:0] _4755;
    wire [7:0] _4759;
    wire _5765;
    wire _5767;
    wire _5763;
    wire _5769;
    wire _5770;
    wire _278;
    reg f_rx_msb;
    wire [7:0] _4752;
    wire [2:0] _4747;
    wire [2:0] _4748;
    reg [7:0] _4802;
    wire [3:0] _5788;
    wire [3:0] _5787;
    wire [7:0] _5789;
    wire [1:0] _5785;
    wire [5:0] _5784;
    wire [7:0] _5786;
    wire _5782;
    wire [6:0] _5781;
    wire [7:0] _5783;
    reg [7:0] _5790;
    wire [3:0] _5778;
    wire [3:0] _5777;
    wire [7:0] _5779;
    wire [5:0] _5775;
    wire [1:0] _5774;
    wire [7:0] _5776;
    wire [6:0] _5772;
    reg [7:0] _5446;
    wire [3:0] _5429;
    wire [7:0] _5430;
    wire [5:0] _5425;
    wire [7:0] _5426;
    wire [6:0] _5421;
    wire [7:0] _5422;
    wire _280;
    wire [1:0] _5416;
    wire [3:0] _5417;
    wire [7:0] _5418;
    wire [7:0] _5419;
    wire _5415;
    wire [7:0] _5423;
    wire _5414;
    wire [7:0] _5427;
    wire _5413;
    wire [7:0] _5431;
    wire [7:0] _5447;
    wire _5771;
    wire [7:0] _5773;
    reg [7:0] _5780;
    reg [7:0] _5791;
    wire [7:0] _5792;
    wire [7:0] _281;
    reg [7:0] f_rx_sr;
    wire [7:0] _4803;
    reg [7:0] f_eng_d;
    wire _5758;
    wire _5821;
    wire _5752;
    wire _5753;
    wire _5819;
    wire [3:0] _5808;
    wire [1:0] _5439;
    wire [4:0] _283;
    wire [2:0] _5436;
    wire [2:0] _5412;
    wire _5437;
    wire [1:0] _5440;
    wire [4:0] _5410;
    wire [4:0] _5409;
    wire [4:0] _5408;
    wire [4:0] _5407;
    wire [4:0] _5406;
    wire [4:0] _5405;
    wire [4:0] _5404;
    wire [39:0] _285;
    wire [4:0] _5403;
    reg [4:0] _5411;
    wire [1:0] _5432;
    wire _5434;
    wire _5435;
    wire [1:0] _5441;
    reg [4:0] _5805;
    wire [4:0] _5800;
    wire [4:0] _5806;
    wire _5807;
    wire [3:0] _5810;
    wire _5796;
    wire [3:0] _5798;
    wire _5794;
    wire [3:0] _5811;
    wire _5793;
    wire [3:0] _5812;
    wire [3:0] _5813;
    wire [3:0] _286;
    reg [3:0] f_rx_n;
    wire _2978;
    wire _2979;
    wire [2:0] _2969;
    wire [2:0] _2968;
    wire [2:0] _2967;
    wire [2:0] _2966;
    reg [2:0] f_w_rx_pin;
    wire _2971;
    wire _2965;
    wire f_partial;
    wire _2973;
    wire _2980;
    wire [1:0] _2958;
    wire [1:0] _2957;
    wire [1:0] _2956;
    wire [1:0] _2955;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2963;
    wire _2964;
    wire _2981;
    reg f_eng_push;
    wire _2990;
    wire _2987;
    wire _2988;
    wire _2986;
    wire _2989;
    wire _2991;
    wire _5822;
    wire _288;
    reg _5816;
    wire _289;
    wire _5817;
    wire _290;
    wire _5824;
    wire _291;
    reg f_eng_wait;
    wire [7:0] _5830;
    wire _5749;
    wire _5828;
    wire _2912;
    wire _2913;
    wire _2914;
    wire _5743;
    wire _5744;
    wire _5826;
    wire _5829;
    wire _292;
    reg _2911;
    wire _2917;
    wire _2916;
    wire _2918;
    wire [7:0] _5832;
    wire [7:0] _5833;
    wire [7:0] _293;
    wire [7:0] _294;
    wire [8:0] _4811;
    wire [7:0] _296;
    wire _298;
    wire [8:0] _4810;
    wire [8:0] _4812;
    reg [8:0] _4826;
    wire [4:0] _5839;
    wire _5836;
    wire _3473;
    wire _3474;
    wire _3475;
    wire _3476;
    wire _3466;
    wire _3467;
    wire _3468;
    wire _3469;
    wire _3477;
    wire _3427;
    wire _3425;
    wire _3428;
    wire _5834;
    wire _5835;
    wire _299;
    wire _5837;
    wire [4:0] _5840;
    wire [4:0] _300;
    reg [4:0] _4809;
    reg [8:0] _5013;
    wire [7:0] _5014;
    wire _5657;
    wire _5658;
    wire [7:0] _5659;
    wire [7:0] _5661;
    wire [6:0] _5847;
    wire [7:0] _5848;
    wire [6:0] _5845;
    wire [7:0] _5846;
    wire [7:0] _5849;
    wire [7:0] _5850;
    wire [7:0] _5851;
    wire [7:0] _5852;
    wire [7:0] _5853;
    wire [7:0] _5841;
    wire [7:0] _5842;
    wire [7:0] _5843;
    wire [7:0] _5844;
    wire [7:0] _5854;
    wire [7:0] _301;
    reg [7:0] g_byte_0;
    wire [7:0] _5662;
    wire _5663;
    wire [7:0] _5671;
    wire _303;
    wire [7:0] _5672;
    wire _5673;
    reg _5681;
    wire _305;
    wire [31:0] _307;
    wire [30:0] _5890;
    wire [31:0] _5892;
    wire _5883;
    wire _5884;
    wire [31:0] _5886;
    wire [30:0] _5880;
    wire [31:0] _5882;
    wire [31:0] _5887;
    wire [5:0] _5876;
    wire _5877;
    wire _5878;
    wire [9:0] _5871;
    wire _5873;
    wire _5874;
    wire _5870;
    wire _5875;
    wire _5879;
    wire [31:0] _5888;
    wire [31:0] _5889;
    wire [31:0] _5893;
    wire [31:0] _5894;
    wire [31:0] _5895;
    wire [31:0] _309;
    wire _5861;
    wire _5862;
    wire [31:0] _5864;
    wire [30:0] _5858;
    wire [31:0] _5860;
    wire [31:0] _5865;
    wire [30:0] _5855;
    wire [31:0] _5857;
    wire [31:0] _5866;
    wire [31:0] _5867;
    wire [31:0] _5868;
    wire [31:0] _5869;
    wire [31:0] _5896;
    wire [31:0] _5897;
    wire [31:0] _5899;
    wire [31:0] _310;
    reg [31:0] g_crc_0;
    wire _5263;
    wire _5264;
    wire _5682;
    wire _5683;
    reg _5912;
    wire _5913;
    wire _5914;
    wire _5906;
    wire _5903;
    wire _5900;
    wire _5901;
    wire _5904;
    wire _5905;
    wire _5907;
    wire _5915;
    wire _5917;
    wire _5919;
    wire _5921;
    wire _5923;
    wire _311;
    reg f_lane1_out;
    wire _2830;
    wire _2831;
    wire _2824;
    wire _2825;
    wire _2821;
    wire _313;
    wire _2818;
    wire _2819;
    wire _2820;
    wire _2822;
    wire _2826;
    wire _2827;
    wire _2832;
    wire _4502;
    wire _4503;
    wire _4504;
    wire _5926;
    wire _314;
    reg g_ck_slot;
    wire _4507;
    wire _316;
    wire _4505;
    wire _4506;
    wire _4508;
    wire _4510;
    wire _4514;
    wire _4515;
    wire f_strobe1;
    wire _2392;
    wire _2391;
    wire _2390;
    wire _2389;
    wire _2388;
    wire _2387;
    wire _2386;
    wire _2385;
    wire [2:0] _318;
    reg f_samp0;
    wire _2382;
    wire _2383;
    reg _2379;
    wire _2380;
    wire _2372;
    wire _2371;
    wire _2370;
    wire _2369;
    wire _2368;
    wire _2367;
    wire _2366;
    wire _2365;
    wire [2:0] _320;
    reg _2373;
    reg _2376;
    wire _2381;
    wire _322;
    wire _2384;
    wire _2394;
    wire _2466;
    wire _2463;
    wire _2462;
    wire _2464;
    wire _2467;
    wire _2468;
    wire _2461;
    wire _2469;
    wire _2470;
    wire _4538;
    wire _4531;
    wire _5927;
    wire _4524;
    wire _4525;
    wire _4526;
    wire _5929;
    wire _323;
    reg g_ck_slot_0;
    wire _4529;
    wire _325;
    wire _4527;
    wire _4528;
    wire _4530;
    wire _4532;
    wire _4536;
    wire _4537;
    wire f_strobe0;
    wire _5930;
    wire _326;
    wire [6:0] _5944;
    wire [7:0] _5945;
    wire _5939;
    wire _5940;
    wire _5941;
    wire _5935;
    wire _5936;
    wire _5937;
    wire _5942;
    wire _5932;
    wire _5933;
    wire _5943;
    wire _327;
    wire [7:0] _5947;
    wire [7:0] _328;
    reg [7:0] f_strobes;
    wire _2037;
    wire [2:0] _330;
    reg f_samp1;
    wire _2031;
    wire _2032;
    reg _2028;
    wire _2029;
    wire _2021;
    wire _2020;
    wire _2019;
    wire _2018;
    wire _2017;
    wire _2016;
    wire _2015;
    wire _2014;
    wire [2:0] _332;
    reg _2022;
    reg _2025;
    wire _2030;
    wire _334;
    wire _2033;
    wire _2046;
    wire _2118;
    wire _2115;
    wire _2114;
    wire _2116;
    wire _2119;
    wire _2120;
    wire _2113;
    wire _2121;
    wire _2122;
    wire _2111;
    wire _2187;
    wire _2188;
    wire [12:0] _2182;
    wire [11:0] _336;
    wire [12:0] _2181;
    wire [12:0] f_pkt_addr1;
    wire _2184;
    wire _2185;
    wire [11:0] _338;
    wire [11:0] _5960;
    wire [11:0] _5961;
    wire [11:0] _5958;
    wire _5956;
    wire [11:0] _5959;
    wire _2173;
    wire f_pkt_wr1;
    wire _5949;
    wire _5951;
    wire _5953;
    wire _339;
    reg f_pkt_wv1;
    wire _2155;
    wire _2175;
    wire _2150;
    wire _2144;
    wire [2:0] _2138;
    wire _2133;
    wire g_tx_bit_0;
    wire _2134;
    wire _2135;
    wire _2136;
    wire [2:0] _2139;
    wire _2141;
    wire _2142;
    wire _2104;
    wire _2103;
    wire _2105;
    wire _2143;
    wire _2145;
    reg _2148;
    wire _2095;
    wire _2096;
    wire _2091;
    wire g_rx_push;
    wire _2097;
    reg g_push_r;
    wire _2149;
    wire f_pkt_push1;
    wire _2176;
    wire f_pkt_acc1;
    wire [11:0] _5962;
    wire [11:0] _5964;
    wire [11:0] _340;
    reg [11:0] _2179;
    wire _2180;
    wire _2186;
    wire _2189;
    wire _6174;
    wire _5971;
    wire _5973;
    wire _5975;
    wire _341;
    reg _2666;
    wire _6167;
    wire _342;
    wire _3450;
    wire _3448;
    wire _3449;
    wire _3451;
    wire _3471;
    wire [2:0] _5983;
    wire [5:0] _2082;
    wire _2083;
    wire _2084;
    wire [9:0] _2078;
    wire _2080;
    wire _2081;
    wire _2085;
    wire _2086;
    wire [2:0] _5984;
    wire [2:0] _5985;
    wire [2:0] _5986;
    wire [2:0] _5987;
    wire [2:0] _5977;
    wire [2:0] _5978;
    wire [2:0] _5979;
    wire [2:0] _5980;
    wire [2:0] _5981;
    wire [2:0] _5988;
    wire [2:0] _5990;
    wire [2:0] _343;
    reg [2:0] g_bitpos;
    wire _3445;
    wire [7:0] _6006;
    wire [7:0] _6007;
    wire [7:0] _344;
    reg [7:0] g_lim;
    wire [15:0] _2074;
    wire [15:0] _346;
    wire [3:0] _5998;
    wire [3:0] _348;
    wire _5999;
    wire [3:0] _6000;
    wire [7:0] _6002;
    wire [5:0] _350;
    wire [7:0] _5996;
    wire [7:0] _6003;
    wire [15:0] _6004;
    wire _6005;
    wire _6028;
    wire [5:0] _352;
    wire [5:0] _6014;
    wire _6015;
    wire [9:0] _6010;
    wire _6012;
    wire _6008;
    wire _354;
    wire _6009;
    wire _6013;
    wire _6016;
    wire _6018;
    wire _6019;
    wire _6020;
    wire _6021;
    wire _6022;
    wire _6024;
    wire _6026;
    wire _355;
    reg g_len_cap;
    wire _6029;
    wire _6031;
    wire _356;
    reg g_len_known;
    wire [15:0] _2075;
    wire [15:0] _6156;
    wire _2062;
    wire _2058;
    wire _2063;
    wire _2077;
    wire [15:0] _6157;
    wire [15:0] _6158;
    wire [15:0] _6159;
    wire [15:0] _6150;
    wire [15:0] _6151;
    wire [15:0] _6152;
    wire [5:0] _358;
    wire [5:0] _6141;
    wire _5257;
    wire _360;
    wire _6130;
    wire [15:0] _362;
    wire [15:0] _364;
    wire _6033;
    wire _6034;
    wire _6035;
    wire _6037;
    wire _365;
    reg g_prev;
    wire _2856;
    wire _6039;
    wire _6040;
    wire _366;
    reg _2852;
    wire _2848;
    wire _1962;
    wire [17:0] _1957;
    wire [18:0] _1953;
    wire [18:0] _1951;
    reg [18:0] _1954;
    wire _1955;
    wire _1956;
    wire [18:0] _1958;
    wire [17:0] _1949;
    wire _1947;
    wire _1948;
    wire [18:0] _1950;
    wire _1959;
    wire [17:0] _1944;
    wire _1939;
    wire _1938;
    wire _1940;
    wire [16:0] _1934;
    wire _1927;
    wire [1:0] _1928;
    wire [3:0] _1929;
    wire [7:0] _1930;
    wire [15:0] _1931;
    wire [16:0] _1932;
    wire [16:0] _1925;
    wire [16:0] _1933;
    wire _1918;
    wire _6109;
    wire _6106;
    wire _6107;
    wire _6108;
    wire _1985;
    wire _1986;
    wire [15:0] _1924;
    wire [15:0] _6091;
    wire [15:0] _6092;
    wire [15:0] _6093;
    wire [15:0] _6095;
    wire [15:0] _6096;
    wire [15:0] _6098;
    wire _6074;
    wire [16:0] _6066;
    reg [16:0] _6069;
    wire [16:0] _6061;
    wire [16:0] _6060;
    wire [16:0] _6062;
    reg [16:0] _6065;
    wire [7:0] _368;
    wire [8:0] _6078;
    wire [7:0] _6080;
    wire [7:0] _6081;
    wire [7:0] _6082;
    wire [7:0] _6084;
    wire [7:0] _369;
    reg [7:0] _6049;
    wire [8:0] _6077;
    wire [8:0] _6079;
    wire _6085;
    wire _6086;
    wire _6087;
    wire _6089;
    wire _370;
    reg g_extra;
    wire [16:0] _6070;
    wire [16:0] _6056;
    wire _6071;
    wire _1988;
    wire _1989;
    wire _6054;
    wire _1982;
    wire _1981;
    wire _1983;
    wire _6053;
    wire _6055;
    wire _6072;
    wire _1879;
    wire _1880;
    wire _1881;
    wire _6075;
    wire _6051;
    wire _6050;
    wire _6052;
    wire _6076;
    wire [15:0] _6100;
    wire _6045;
    wire _6042;
    wire _6041;
    wire _6043;
    wire _6044;
    wire _6046;
    wire [15:0] _6101;
    wire [15:0] _6103;
    wire [15:0] _371;
    reg [15:0] g_ph;
    wire _1984;
    wire _1912;
    wire _1911;
    wire _1910;
    wire _1909;
    wire _1908;
    wire _1907;
    wire _1906;
    wire _1905;
    reg _1913;
    reg _1916;
    wire _1917;
    wire _1936;
    wire _1937;
    wire _1987;
    wire [17:0] _1978;
    wire _1976;
    wire _1977;
    wire [18:0] _1979;
    wire [17:0] _1974;
    wire [14:0] _1965;
    wire [15:0] _1966;
    reg [15:0] _1969;
    wire [18:0] _1971;
    wire _1972;
    wire _1973;
    wire [18:0] _1975;
    wire _1980;
    wire _6104;
    wire _6105;
    wire _6110;
    wire _6111;
    wire _6113;
    wire _372;
    reg g_hoff;
    wire _1919;
    wire [16:0] _1935;
    wire [18:0] _1941;
    wire _1942;
    wire _1943;
    wire [18:0] _1945;
    wire [17:0] _1897;
    wire [18:0] _1890;
    wire [15:0] _374;
    wire [14:0] _1886;
    wire [18:0] _1888;
    wire [18:0] _1891;
    reg [18:0] _1894;
    wire _1895;
    wire _1896;
    wire [18:0] _1898;
    wire _1946;
    wire _1960;
    wire _1084;
    wire _1883;
    wire _1882;
    wire _1884;
    wire _1961;
    wire _1963;
    wire _6038;
    wire _6115;
    wire _6117;
    wire _6119;
    wire _375;
    reg _2846;
    wire _2842;
    wire _2843;
    wire _2847;
    wire _2849;
    wire _2853;
    wire _2841;
    wire _2857;
    wire [15:0] _6120;
    wire [15:0] _6121;
    wire [15:0] _6122;
    wire [15:0] _6124;
    wire [15:0] _376;
    reg [15:0] g_sr;
    wire [14:0] _5232;
    wire [15:0] _5233;
    wire [15:0] _5234;
    wire [15:0] _5235;
    wire _5237;
    wire _378;
    wire _5227;
    wire _5228;
    wire _5238;
    wire _6126;
    wire _6127;
    wire _6128;
    wire _6129;
    wire _6131;
    wire _379;
    reg g_hunt;
    wire _5255;
    wire _5254;
    wire _5256;
    wire _5258;
    wire _5259;
    wire [5:0] _6142;
    wire _2057;
    wire [5:0] _6143;
    wire [5:0] _6144;
    wire [5:0] _6135;
    wire [5:0] _6136;
    wire [5:0] _6137;
    wire [5:0] _6138;
    wire [5:0] _6139;
    wire [5:0] _6145;
    wire [5:0] _6146;
    wire [5:0] _6148;
    wire [5:0] _380;
    reg [5:0] g_left;
    wire _2129;
    wire _2130;
    wire _2124;
    wire _2131;
    wire [15:0] _6153;
    wire [15:0] _6154;
    wire [15:0] _6160;
    wire [15:0] _6162;
    wire [15:0] _381;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3442;
    wire _3443;
    wire _3446;
    wire _3470;
    wire _3472;
    wire _6163;
    wire _6164;
    wire _6165;
    wire _6169;
    wire _6171;
    wire _6173;
    wire _382;
    reg _2661;
    wire _6175;
    wire _383;
    wire _2106;
    wire _2107;
    wire _2108;
    wire _2109;
    wire _2110;
    wire _2112;
    wire _2123;
    wire [2:0] _6193;
    wire [2:0] _6211;
    wire [2:0] _6213;
    wire [2:0] _384;
    reg [2:0] g_run;
    wire _2055;
    wire [1:0] _386;
    wire _2050;
    wire _2051;
    wire _2056;
    wire _2866;
    wire _6226;
    wire _6215;
    wire _6227;
    wire _6229;
    wire _387;
    reg g_slip;
    wire [1:0] _389;
    wire _1869;
    wire _1866;
    reg _1863;
    wire _1856;
    wire _1855;
    wire _1854;
    wire _1853;
    wire _1852;
    wire _1851;
    wire _1850;
    wire _1849;
    wire [2:0] _391;
    reg _1857;
    reg _1860;
    wire _1864;
    wire _1865;
    wire _1867;
    wire _1870;
    wire _1871;
    wire _1875;
    wire _1876;
    wire _2013;
    wire _393;
    wire _1847;
    wire _395;
    wire _1848;
    wire _2047;
    wire _1845;
    wire _1846;
    wire _2048;
    wire [1:0] _6293;
    wire _2102;
    wire [1:0] _6295;
    wire _6133;
    wire [1:0] _6302;
    wire _2094;
    wire [1:0] _6309;
    wire _2816;
    wire _2817;
    wire [1:0] _6311;
    wire [1:0] _396;
    reg [1:0] g_mode;
    wire _1878;
    wire _2657;
    wire _5955;
    wire _6313;
    wire _5968;
    wire _5966;
    wire _5969;
    wire _5970;
    wire _6315;
    wire _397;
    reg _2655;
    wire _399;
    wire _2651;
    wire _401;
    wire _2652;
    wire _2656;
    wire _2658;
    wire _2663;
    wire _2668;
    wire f_pkt_tx_req1;
    wire _2672;
    wire [6:0] _1824;
    wire _6319;
    wire [6:0] _403;
    wire _6317;
    wire _6320;
    wire [6:0] _6322;
    wire [6:0] _6323;
    wire [6:0] _404;
    reg [6:0] _1826;
    wire [12:0] _1828;
    wire _2519;
    wire _2520;
    wire [12:0] _2514;
    wire [11:0] _406;
    wire [12:0] _2513;
    wire [12:0] f_pkt_addr0;
    wire _2516;
    wire _2517;
    wire [11:0] _408;
    wire [11:0] _6331;
    wire [11:0] _6328;
    wire _6326;
    wire [11:0] _6329;
    wire [11:0] _6332;
    wire [11:0] _6334;
    wire [11:0] _409;
    reg [11:0] _2511;
    wire _2512;
    wire _2518;
    wire _2521;
    wire _2641;
    wire _2636;
    wire _2631;
    wire _6342;
    wire _6344;
    wire _410;
    reg _2629;
    wire _2625;
    wire _2626;
    wire _2630;
    wire _2632;
    wire _2637;
    wire _2642;
    wire f_pkt_tx_req0;
    wire _2648;
    wire _2649;
    wire _2650;
    wire f_pkt_g1;
    wire [1:0] _6347;
    wire [1:0] _6349;
    wire [1:0] _411;
    reg [1:0] _2171;
    wire _2505;
    wire _2167;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2503;
    wire _2507;
    wire _2498;
    wire f_pkt_push0;
    wire _2508;
    wire f_pkt_acc0;
    wire _6353;
    wire _6355;
    wire _412;
    reg f_pkt_wv0;
    wire _2644;
    wire _2645;
    wire _6356;
    wire _6358;
    wire _6360;
    wire _414;
    wire f_spec_we;
    wire _6362;
    wire _415;
    reg _2158;
    wire _2623;
    wire _2164;
    wire _417;
    wire _2163;
    wire f_store_we;
    wire _2160;
    wire f_fetch_rd;
    wire _2162;
    wire _2166;
    wire _2622;
    wire _2624;
    wire f_pkt_g0;
    wire _6363;
    wire _6365;
    wire _6367;
    wire _418;
    reg _2640;
    wire _6559;
    wire _419;
    wire _3439;
    wire _3437;
    wire _3438;
    wire _3440;
    wire _3464;
    wire [2:0] _6375;
    wire [2:0] _6376;
    wire [2:0] _6377;
    wire [2:0] _6378;
    wire [2:0] _6379;
    wire [2:0] _6369;
    wire [2:0] _6370;
    wire [2:0] _6371;
    wire [2:0] _6372;
    wire [2:0] _6373;
    wire [2:0] _6380;
    wire [2:0] _6382;
    wire [2:0] _420;
    reg [2:0] g_bitpos_0;
    wire _3434;
    wire [7:0] _6398;
    wire [7:0] _6399;
    wire [7:0] _421;
    reg [7:0] g_lim_0;
    wire [15:0] _2422;
    wire [15:0] _423;
    wire [3:0] _6390;
    wire [3:0] _425;
    wire _6391;
    wire [3:0] _6392;
    wire [7:0] _6394;
    wire [5:0] _427;
    wire [7:0] _6388;
    wire [7:0] _6395;
    wire [15:0] _6396;
    wire _6397;
    wire _6420;
    wire [5:0] _429;
    wire [5:0] _6406;
    wire _6407;
    wire [9:0] _6402;
    wire _6404;
    wire _6400;
    wire _431;
    wire _6401;
    wire _6405;
    wire _6408;
    wire _6410;
    wire _6411;
    wire _6412;
    wire _6413;
    wire _6414;
    wire _6416;
    wire _6418;
    wire _432;
    reg g_len_cap_0;
    wire _6421;
    wire _6423;
    wire _433;
    reg g_len_known_0;
    wire [15:0] _2423;
    wire [15:0] _6548;
    wire [15:0] _6549;
    wire [15:0] _6550;
    wire [15:0] _6551;
    wire [15:0] _6542;
    wire [15:0] _6543;
    wire [15:0] _6544;
    wire [5:0] _435;
    wire [5:0] _6533;
    wire _5339;
    wire _437;
    wire _6522;
    wire [15:0] _439;
    wire [15:0] _441;
    wire _6425;
    wire _6426;
    wire _6427;
    wire _6429;
    wire _442;
    reg g_prev_0;
    wire _2797;
    wire _6431;
    wire _6432;
    wire _443;
    reg _2793;
    wire _2789;
    wire _2313;
    wire [17:0] _2308;
    wire [18:0] _2302;
    reg [18:0] _2305;
    wire _2306;
    wire _2307;
    wire [18:0] _2309;
    wire [17:0] _2300;
    wire _2298;
    wire _2299;
    wire [18:0] _2301;
    wire _2310;
    wire [17:0] _2295;
    wire _2290;
    wire _2289;
    wire _2291;
    wire [16:0] _2285;
    wire _2278;
    wire [1:0] _2279;
    wire [3:0] _2280;
    wire [7:0] _2281;
    wire [15:0] _2282;
    wire [16:0] _2283;
    wire [16:0] _2276;
    wire [16:0] _2284;
    wire _2269;
    wire _6501;
    wire _6498;
    wire _6499;
    wire _6500;
    wire _2336;
    wire _2337;
    wire [15:0] _2275;
    wire [15:0] _6483;
    wire [15:0] _6484;
    wire [15:0] _6485;
    wire [15:0] _6487;
    wire [15:0] _6488;
    wire [15:0] _6490;
    wire _6466;
    wire [16:0] _6458;
    reg [16:0] _6461;
    wire [16:0] _6452;
    wire [16:0] _6454;
    reg [16:0] _6457;
    wire [7:0] _445;
    wire [8:0] _6470;
    wire [7:0] _6472;
    wire [7:0] _6473;
    wire [7:0] _6474;
    wire [7:0] _6476;
    wire [7:0] _446;
    reg [7:0] _6441;
    wire [8:0] _6469;
    wire [8:0] _6471;
    wire _6477;
    wire _6478;
    wire _6479;
    wire _6481;
    wire _447;
    reg g_extra_0;
    wire [16:0] _6462;
    wire [16:0] _6448;
    wire _6463;
    wire _2339;
    wire _2340;
    wire _6446;
    wire _2333;
    wire _2332;
    wire _2334;
    wire _6445;
    wire _6447;
    wire _6464;
    wire _2233;
    wire _2234;
    wire _2235;
    wire _6467;
    wire _6443;
    wire _6442;
    wire _6444;
    wire _6468;
    wire [15:0] _6492;
    wire _6437;
    wire _6434;
    wire _6433;
    wire _6435;
    wire _6436;
    wire _6438;
    wire [15:0] _6493;
    wire [15:0] _6495;
    wire [15:0] _448;
    reg [15:0] g_ph_0;
    wire _2335;
    wire _2263;
    wire _2262;
    wire _2261;
    wire _2260;
    wire _2259;
    wire _2258;
    wire _2257;
    wire [7:0] _450;
    reg [7:0] _1904;
    wire _2256;
    reg _2264;
    reg _2267;
    wire _2268;
    wire _2287;
    wire _2288;
    wire _2338;
    wire [17:0] _2329;
    wire _2327;
    wire _2328;
    wire [18:0] _2330;
    wire [17:0] _2325;
    wire [14:0] _2316;
    wire [15:0] _2317;
    reg [15:0] _2320;
    wire [18:0] _2322;
    wire _2323;
    wire _2324;
    wire [18:0] _2326;
    wire _2331;
    wire _6496;
    wire _6497;
    wire _6502;
    wire _6503;
    wire _6505;
    wire _451;
    reg g_hoff_0;
    wire _2270;
    wire [16:0] _2286;
    wire [18:0] _2292;
    wire _2293;
    wire _2294;
    wire [18:0] _2296;
    wire [17:0] _2251;
    wire [18:0] _2244;
    wire [15:0] _453;
    wire [14:0] _2240;
    wire [18:0] _2242;
    wire [18:0] _2245;
    reg [18:0] _2248;
    wire _2249;
    wire _2250;
    wire [18:0] _2252;
    wire _2297;
    wire _2311;
    wire _1070;
    wire _2237;
    wire _2236;
    wire _2238;
    wire _2312;
    wire _2314;
    wire _6430;
    wire _6507;
    wire _6509;
    wire _6511;
    wire _454;
    reg _2787;
    wire _2783;
    wire _2784;
    wire _2788;
    wire _2790;
    wire _2794;
    wire _2782;
    wire _2798;
    wire [15:0] _6512;
    wire [15:0] _6513;
    wire [15:0] _6514;
    wire [15:0] _6516;
    wire [15:0] _455;
    reg [15:0] g_sr_0;
    wire [14:0] _5317;
    wire [15:0] _5318;
    wire [15:0] _5319;
    wire [15:0] _5320;
    wire _5322;
    wire _457;
    wire _5312;
    wire _5313;
    wire _5323;
    wire _6518;
    wire _6519;
    wire _6520;
    wire _6521;
    wire _6523;
    wire _458;
    reg g_hunt_0;
    wire _5337;
    wire _5336;
    wire _5338;
    wire _5340;
    wire _5341;
    wire [5:0] _6534;
    wire _2405;
    wire [5:0] _6535;
    wire [5:0] _6536;
    wire [5:0] _6527;
    wire [5:0] _6528;
    wire [5:0] _6529;
    wire [5:0] _6530;
    wire [5:0] _6531;
    wire [5:0] _6537;
    wire [5:0] _6538;
    wire [5:0] _6540;
    wire [5:0] _459;
    reg [5:0] g_left_0;
    wire _2477;
    wire _2478;
    wire _2472;
    wire _2479;
    wire [15:0] _6545;
    wire [15:0] _6546;
    wire [15:0] _6552;
    wire [15:0] _6554;
    wire [15:0] _460;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3431;
    wire _3432;
    wire _3435;
    wire _3463;
    wire _3465;
    wire _6555;
    wire _6556;
    wire _6557;
    wire _6561;
    wire _6325;
    wire _6563;
    wire _6338;
    wire _6336;
    wire _6339;
    wire _6340;
    wire _6565;
    wire _461;
    reg _2635;
    wire _6567;
    wire _462;
    wire _2454;
    wire _464;
    wire _2455;
    wire _2232;
    wire _2456;
    wire _2457;
    wire _2458;
    wire _2460;
    wire _2471;
    wire [2:0] _6585;
    wire [2:0] _6603;
    wire [2:0] _6605;
    wire [2:0] _465;
    reg [2:0] g_run_0;
    wire _2403;
    wire [1:0] _467;
    wire _2398;
    wire _2399;
    wire _2404;
    wire _2807;
    wire _6618;
    wire _6607;
    wire _6619;
    wire _6621;
    wire _468;
    reg g_slip_0;
    wire _2223;
    wire _2220;
    reg _2217;
    wire _2210;
    wire _2209;
    wire _2208;
    wire _2207;
    wire _2206;
    wire _2205;
    wire _2204;
    wire _2203;
    wire [2:0] _470;
    reg _2211;
    reg _2214;
    wire _2218;
    wire _2219;
    wire _2221;
    wire _2224;
    wire _2225;
    wire _2229;
    wire _2230;
    wire _2364;
    wire _472;
    wire _2201;
    wire _2202;
    wire _2395;
    wire [1:0] _474;
    wire _2765;
    wire _2766;
    wire _476;
    wire _2762;
    wire _478;
    wire _480;
    wire _2759;
    wire _2760;
    wire _2761;
    wire _2763;
    wire _2767;
    wire _2768;
    wire _2773;
    wire [1:0] _6635;
    wire [1:0] _6689;
    wire _2450;
    wire [1:0] _6691;
    wire _6525;
    wire [1:0] _6698;
    wire _2442;
    wire [1:0] _6705;
    wire [2:0] _4465;
    wire [2:0] _4464;
    wire [2:0] _4463;
    wire [2:0] _4462;
    reg [2:0] f_w_tx_pin;
    wire _4458;
    wire _4457;
    wire _4456;
    wire _4455;
    reg _4459;
    wire _6622;
    wire _6623;
    wire [2:0] _6625;
    wire [2:0] f_lane_cmd;
    wire _2757;
    wire _2758;
    wire [1:0] _6707;
    wire [1:0] _482;
    reg [1:0] g_mode_0;
    wire _2199;
    wire _2200;
    wire _2396;
    wire _2406;
    wire _2411;
    wire _2425;
    wire _2434;
    wire g_rx_push_0;
    wire _2445;
    reg g_push_r_0;
    wire _2497;
    wire _2879;
    wire _5501;
    wire _484;
    wire _5502;
    wire _485;
    wire _4817;
    wire _4819;
    wire _6708;
    wire [5:0] _6714;
    reg [5:0] _6717;
    wire [5:0] _486;
    wire f_tx_empty;
    wire _6724;
    wire _6726;
    wire _6721;
    wire [1:0] _3422;
    wire [1:0] _3420;
    wire [1:0] _3419;
    wire [1:0] _3418;
    wire [1:0] _3417;
    reg [1:0] _3421;
    wire [1:0] f_a_tx_op;
    wire _6719;
    wire _6722;
    wire _6723;
    wire _6727;
    wire _487;
    reg f_tx_last;
    wire _1314;
    wire _1313;
    wire _1315;
    wire _1316;
    wire _1317;
    wire [3:0] _1311;
    reg _1318;
    wire _1319;
    wire [15:0] _1306;
    wire _1308;
    wire [15:0] _1296;
    wire [15:0] _1295;
    wire _1293;
    wire _1294;
    wire [15:0] _1297;
    wire [16:0] _1298;
    wire [16:0] _1299;
    reg [16:0] _1302;
    wire _1303;
    wire _1304;
    wire [15:0] _1288;
    wire _1290;
    wire [16:0] _1281;
    wire [15:0] _1233;
    wire [15:0] _1232;
    wire _1230;
    wire _1231;
    wire [15:0] _1234;
    wire [16:0] _1235;
    wire [16:0] _1282;
    reg [16:0] _1285;
    wire gnd;
    wire [16:0] _1228;
    wire _1286;
    wire _1287;
    wire _1291;
    wire _1305;
    wire [15:0] _6757;
    wire _6750;
    wire [15:0] _6751;
    wire [15:0] _6747;
    wire _6743;
    wire _6744;
    wire _6745;
    wire [15:0] _6748;
    wire _6740;
    wire _6741;
    wire [15:0] _6752;
    wire _6735;
    wire _6736;
    wire [15:0] _6758;
    wire [15:0] _6760;
    wire [15:0] _488;
    reg [15:0] _637;
    wire _1565;
    wire [2:0] _1567;
    wire _1562;
    wire [2:0] _1564;
    wire _1568;
    wire [2:0] _1569;
    wire _1557;
    wire [2:0] _1559;
    wire _1554;
    wire [2:0] _1556;
    wire _1560;
    wire [2:0] _1561;
    wire _1570;
    wire [2:0] _1571;
    wire _1547;
    wire [2:0] _1549;
    wire _1544;
    wire [2:0] _1546;
    wire _1550;
    wire [2:0] _1551;
    wire _1539;
    wire [2:0] _1541;
    wire [7:0] _1534;
    wire [7:0] _1533;
    wire _1531;
    wire _1532;
    wire [7:0] _1535;
    wire _1536;
    wire [2:0] _1538;
    wire _1542;
    wire [2:0] _1543;
    wire _1552;
    wire [2:0] _1553;
    wire _1572;
    wire [2:0] _1573;
    reg [2:0] f_adjage3;
    wire _1429;
    wire [2:0] _1431;
    wire _1426;
    wire [2:0] _1428;
    wire _1432;
    wire [2:0] _1433;
    wire _1421;
    wire [2:0] _1423;
    wire _1418;
    wire [2:0] _1420;
    wire _1424;
    wire [2:0] _1425;
    wire _1434;
    wire [2:0] _1435;
    wire _1411;
    wire [2:0] _1413;
    wire _1408;
    wire [2:0] _1410;
    wire _1414;
    wire [2:0] _1415;
    wire _1403;
    wire [2:0] _1405;
    wire [7:0] _1398;
    wire _6763;
    wire [127:0] _6764;
    wire _6761;
    wire [127:0] _6765;
    wire [127:0] _489;
    reg [127:0] _593;
    wire [7:0] _1397;
    wire _1395;
    wire _1396;
    wire [7:0] _1399;
    wire _1400;
    wire [2:0] _1402;
    wire _1406;
    wire [2:0] _1407;
    wire _1416;
    wire [2:0] _1417;
    wire _1436;
    wire [2:0] _1437;
    reg [2:0] f_adjage2;
    wire _1272;
    wire [2:0] _1274;
    wire _1269;
    wire [2:0] _1271;
    wire _1275;
    wire [2:0] _1276;
    wire _1264;
    wire [2:0] _1266;
    wire _1261;
    wire [2:0] _1263;
    wire _1267;
    wire [2:0] _1268;
    wire _1277;
    wire [2:0] _1278;
    wire _1254;
    wire [2:0] _1256;
    wire _1251;
    wire [2:0] _1253;
    wire _1257;
    wire [2:0] _1258;
    wire _1246;
    wire [2:0] _1248;
    wire [7:0] _1241;
    wire _6768;
    wire [127:0] _6769;
    wire _6766;
    wire [127:0] _6770;
    wire [127:0] _490;
    reg [127:0] _596;
    wire [7:0] _1240;
    wire _1238;
    wire _1239;
    wire [7:0] _1242;
    wire _1243;
    wire [2:0] _1245;
    wire _1249;
    wire [2:0] _1250;
    wire _1259;
    wire [2:0] _1260;
    wire _1279;
    wire [2:0] _1280;
    reg [2:0] f_adjage1;
    wire [2:0] _952;
    wire [2:0] _949;
    wire [2:0] _946;
    wire _6772;
    wire [2:0] _6774;
    wire _6771;
    wire [2:0] _6775;
    wire [2:0] _491;
    reg [2:0] f_tage0;
    wire _941;
    wire _942;
    wire _936;
    wire _943;
    wire _944;
    wire [2:0] _947;
    wire _933;
    wire _934;
    wire _932;
    wire _935;
    wire [2:0] _950;
    wire _929;
    wire _928;
    wire _930;
    wire _931;
    wire [2:0] _953;
    wire _925;
    wire _926;
    wire [2:0] _954;
    wire _923;
    wire [2:0] _955;
    wire [2:0] _919;
    wire [2:0] _916;
    wire [2:0] _913;
    wire _6777;
    wire [2:0] _6779;
    wire _6776;
    wire [2:0] _6780;
    wire [2:0] _492;
    reg [2:0] f_tage1;
    wire _908;
    wire _909;
    wire _903;
    wire _910;
    wire _911;
    wire [2:0] _914;
    wire _900;
    wire _901;
    wire _899;
    wire _902;
    wire [2:0] _917;
    wire _896;
    wire _895;
    wire _897;
    wire _898;
    wire [2:0] _920;
    wire _892;
    wire _893;
    wire [2:0] _921;
    wire _890;
    wire [2:0] _922;
    wire _956;
    wire [2:0] _957;
    wire [2:0] _884;
    wire [2:0] _881;
    wire [2:0] _878;
    wire _6782;
    wire [2:0] _6784;
    wire _6781;
    wire [2:0] _6785;
    wire [2:0] _493;
    reg [2:0] f_tage2;
    wire _873;
    wire _874;
    wire _868;
    wire _875;
    wire _876;
    wire [2:0] _879;
    wire _865;
    wire _866;
    wire _864;
    wire _867;
    wire [2:0] _882;
    wire _861;
    wire _860;
    wire _862;
    wire _863;
    wire [2:0] _885;
    wire _857;
    wire _858;
    wire [2:0] _886;
    wire _855;
    wire [2:0] _887;
    wire [2:0] _851;
    wire [2:0] _848;
    wire [2:0] _845;
    wire _6787;
    wire [2:0] _6789;
    wire _6786;
    wire [2:0] _6790;
    wire [2:0] _494;
    reg [2:0] f_tage3;
    wire _840;
    wire _841;
    wire _835;
    wire _842;
    wire _843;
    wire [2:0] _846;
    wire _832;
    wire _833;
    wire _831;
    wire _834;
    wire [2:0] _849;
    wire _828;
    wire _827;
    wire _829;
    wire _830;
    wire [2:0] _852;
    wire _824;
    wire _825;
    wire [2:0] _853;
    wire _822;
    wire [2:0] _854;
    wire _888;
    wire [2:0] _889;
    wire _958;
    wire [2:0] _959;
    wire [2:0] _814;
    wire [2:0] _811;
    wire [2:0] _808;
    wire _6792;
    wire [2:0] _6794;
    wire _6791;
    wire [2:0] _6795;
    wire [2:0] _495;
    reg [2:0] f_tage4;
    wire _803;
    wire _804;
    wire _798;
    wire _805;
    wire _806;
    wire [2:0] _809;
    wire _795;
    wire _796;
    wire _794;
    wire _797;
    wire [2:0] _812;
    wire _791;
    wire _790;
    wire _792;
    wire _793;
    wire [2:0] _815;
    wire _787;
    wire _788;
    wire [2:0] _816;
    wire _785;
    wire [2:0] _817;
    wire [2:0] _781;
    wire [2:0] _778;
    wire [2:0] _775;
    wire _6797;
    wire [2:0] _6799;
    wire _6796;
    wire [2:0] _6800;
    wire [2:0] _496;
    reg [2:0] f_tage5;
    wire _770;
    wire _771;
    wire _765;
    wire _772;
    wire _773;
    wire [2:0] _776;
    wire _762;
    wire _763;
    wire _761;
    wire _764;
    wire [2:0] _779;
    wire _758;
    wire _757;
    wire _759;
    wire _760;
    wire [2:0] _782;
    wire _754;
    wire _755;
    wire [2:0] _783;
    wire _752;
    wire [2:0] _784;
    wire _818;
    wire [2:0] _819;
    wire [2:0] _746;
    wire [2:0] _743;
    wire [2:0] _740;
    wire _6802;
    wire [2:0] _6804;
    wire _6801;
    wire [2:0] _6805;
    wire [2:0] _497;
    reg [2:0] f_tage6;
    wire _735;
    wire _736;
    wire _730;
    wire _737;
    wire _738;
    wire [2:0] _741;
    wire _727;
    wire _728;
    wire _726;
    wire _729;
    wire [2:0] _744;
    wire _723;
    wire _722;
    wire _724;
    wire _725;
    wire [2:0] _747;
    wire _719;
    wire _720;
    wire [2:0] _748;
    wire _717;
    wire [2:0] _749;
    wire [2:0] _713;
    wire [2:0] _710;
    wire [2:0] _707;
    wire _6807;
    wire [2:0] _6809;
    wire _6806;
    wire [2:0] _6810;
    wire [2:0] _498;
    reg [2:0] f_tage7;
    wire _690;
    wire _691;
    wire _685;
    wire _692;
    wire _705;
    wire [2:0] _708;
    wire _682;
    wire _683;
    wire _681;
    wire _684;
    wire [2:0] _711;
    wire _678;
    wire _677;
    wire _679;
    wire _680;
    wire [2:0] _714;
    wire _664;
    wire _665;
    wire [2:0] _715;
    wire [7:0] _660;
    wire [127:0] _500;
    wire _6813;
    wire [127:0] _6814;
    wire _6811;
    wire [127:0] _6815;
    wire [127:0] _501;
    reg [127:0] _599;
    wire [7:0] _659;
    wire _657;
    wire _658;
    wire [7:0] _661;
    wire _662;
    wire [2:0] _716;
    wire _750;
    wire [2:0] _751;
    wire _820;
    wire [2:0] _821;
    wire _960;
    wire [2:0] _961;
    reg [2:0] f_adjage0;
    reg [2:0] _6754;
    wire [2:0] _6756;
    wire [15:0] _6841;
    wire _6837;
    wire [15:0] _6838;
    wire [15:0] _6834;
    wire _6830;
    wire _6831;
    wire [8:0] _702;
    wire _703;
    wire [5:0] _700;
    wire [5:0] _699;
    wire _701;
    wire [8:0] _6816;
    wire [8:0] _6817;
    wire [8:0] _6819;
    wire [8:0] _502;
    reg [8:0] _695;
    wire [2:0] _696;
    wire _698;
    reg f_tick;
    wire _6832;
    wire [15:0] _6835;
    wire [2:0] _6821;
    wire [2:0] _6822;
    wire [2:0] _6824;
    wire [2:0] _503;
    reg [2:0] f_ent_rst;
    wire _6827;
    wire [1:0] _672;
    wire _674;
    wire _675;
    wire _669;
    wire _505;
    wire _667;
    wire _670;
    wire f_pre_fix;
    wire _6828;
    wire [15:0] _6839;
    wire _6825;
    wire _6826;
    wire [15:0] _6842;
    wire [15:0] _6844;
    wire [15:0] _506;
    reg [15:0] _634;
    wire [1:0] _1224;
    reg [15:0] _1225;
    wire _1227;
    wire _1309;
    wire [1:0] _617;
    wire [3:0] _618;
    wire [7:0] _619;
    wire [111:0] _1192;
    wire [7:0] f_chgmask3;
    wire [111:0] _1186;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6850;
    wire [7:0] _6851;
    wire [7:0] _6852;
    wire [7:0] f_watch;
    wire [7:0] _6847;
    wire [7:0] _6848;
    wire [7:0] _6853;
    wire _508;
    wire _6845;
    wire [7:0] _6854;
    reg [7:0] _6857;
    wire [7:0] f_kept;
    wire [7:0] _620;
    reg [7:0] _559;
    wire [7:0] f_chg_now;
    wire _6859;
    wire [7:0] _6861;
    wire _6858;
    wire [7:0] _6862;
    wire [7:0] _6864;
    wire [7:0] _510;
    reg [7:0] f_changed;
    wire [7:0] _616;
    wire [7:0] f_changed_all;
    wire [7:0] _1218;
    wire _1220;
    wire _1221;
    wire [7:0] f_chgmask1;
    wire _1217;
    wire _1222;
    wire [7:0] _1211;
    wire [7:0] _1209;
    wire vdd;
    wire _512;
    wire _514;
    wire [7:0] _516;
    reg [7:0] _553;
    reg [7:0] f_pins_s;
    wire [7:0] _1210;
    wire [7:0] _1212;
    wire _1214;
    wire [111:0] _1180;
    wire f_valid1;
    wire _1215;
    wire _1223;
    wire _1310;
    wire _1320;
    wire _1359;
    wire _1360;
    wire _1364;
    wire f_fire1;
    wire [1:0] _1527;
    wire [1:0] f_winner;
    reg [2:0] _6732;
    wire [2:0] f_a_rst;
    wire _6865;
    wire _2952;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6866;
    wire [15:0] _6882;
    wire [15:0] _6884;
    wire [15:0] _517;
    reg [15:0] f_clk0;
    wire [1:0] _3212;
    reg [15:0] _3213;
    wire [15:0] _3211;
    wire _3214;
    wire [63:0] _671;
    wire _3209;
    wire _3207;
    wire _3208;
    wire _3210;
    wire _3215;
    wire _3220;
    wire _3228;
    wire f_viol_now;
    wire [2:0] _6890;
    wire [2:0] _6893;
    wire _6886;
    wire [2:0] _6894;
    wire _6885;
    wire [2:0] _6897;
    wire [2:0] _6899;
    wire [2:0] _518;
    reg [2:0] f_beat;
    wire _6902;
    wire [127:0] _6903;
    wire _6900;
    wire [127:0] _6904;
    wire [127:0] _519;
    reg [127:0] _590;
    wire [511:0] f_rec;
    wire [111:0] _601;
    wire f_valid0;
    wire _609;
    wire _627;
    wire _991;
    wire _1118;
    wire _1165;
    wire f_in_eval;
    wire _1166;
    wire _1175;
    wire f_fire0;
    wire _1617;
    wire _1618;
    wire _1728;
    wire [1:0] _6923;
    wire _6908;
    wire [1:0] _6910;
    wire _6906;
    wire [1:0] _6924;
    wire _6905;
    wire [1:0] _6927;
    wire _521;
    wire [1:0] _6929;
    wire [1:0] _6931;
    wire [1:0] _522;
    reg [1:0] _541;
    wire _543;
    wire _524;
    wire _4546;
    wire _4548;
    wire _6933;
    wire _6943;
    wire _525;
    reg f_sweeping;
    wire _6956;
    wire _526;
    reg f_image_valid;
    wire _528;
    wire _2707;
    wire _2713;
    wire _2716;
    wire [7:0] _6989;
    wire [7:0] _529;
    reg [7:0] f_pout;
    wire _3049;
    wire [23:0] _531;
    wire [2:0] _3045;
    reg _3056;
    wire [7:0] _533;
    wire _3044;
    wire _3066;
    wire [7:0] _3151;
    wire [7:0] _6991;
    assign _581 = 24'b000000000000000000000000;
    assign _584 = f_tr_first ? _581 : f_tr_gap;
    assign _585 = _579 ? _584 : _582;
    assign _1 = _585;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _582 <= _581;
        else
            _582 <= _1;
    end
    assign _1790 = { _582,
                     _559 };
    assign _1784 = _114[11:0];
    assign _1781 = _1774 < _1771;
    assign _1782 = _1756 & _1781;
    assign _1783 = _1782 ? _1771 : _1774;
    assign _1785 = _1783 < _1784;
    assign _1786 = _1785 ? _1784 : _1783;
    assign _1787 = _1767 ? _1783 : _1786;
    assign _1773 = 12'b000000000000;
    assign _1610 = 12'b111111111111;
    assign _1607 = _1605[11:0];
    assign _1604 = 13'b0000000000000;
    assign _1601 = 10'b0000000000;
    assign _1602 = { _1601,
                     _1598 };
    assign _1603 = _1594 - _1602;
    assign _1597 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1577 = f_adjage0;
        1:
            _1577 = f_adjage1;
        2:
            _1577 = f_adjage2;
        default:
            _1577 = f_adjage3;
        endcase
    end
    assign _2 = _1577;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1598 <= _1597;
        else
            _1598 <= _2;
    end
    assign _1599 = { _1601,
                     _1598 };
    assign _1584 = 13'b1111111111111;
    assign _1583 = _1581[12:0];
    assign _1578 = 16'b0001111111111111;
    assign _1582 = _1578 < _1581;
    assign _1585 = _1582 ? _1584 : _1583;
    assign _3 = _1585;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1594 <= _1604;
        else
            _1594 <= _3;
    end
    assign _1600 = _1594 < _1599;
    assign _1605 = _1600 ? _1604 : _1603;
    assign _1591 = 13'b0111111111111;
    assign _1606 = _1591 < _1605;
    assign _1609 = _1606 ? _1610 : _1607;
    assign _1589 = 1'b0;
    assign _1586 = 16'b1111111111111111;
    assign _1587 = _1581 == _1586;
    assign _4 = _1587;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1590 <= _1589;
        else
            _1590 <= _4;
    end
    assign _1611 = _1590 ? _1610 : _1609;
    assign _5 = _1611;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1774 <= _1773;
        else
            _1774 <= _5;
    end
    assign _1614 = _1581[11:0];
    always @* begin
        case (f_winner)
        0:
            _1580 = _628;
        1:
            _1580 = _1224;
        2:
            _1580 = _1381;
        default:
            _1580 = _1579;
        endcase
    end
    always @* begin
        case (_1580)
        0:
            _1581 = f_clk0;
        1:
            _1581 = _634;
        2:
            _1581 = _637;
        default:
            _1581 = _637;
        endcase
    end
    assign _1612 = 16'b0000111111111111;
    assign _1613 = _1612 < _1581;
    assign _1616 = _1613 ? _1610 : _1614;
    assign _6 = _1616;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1771 <= _1773;
        else
            _1771 <= _6;
    end
    assign _1775 = _1771 < _1774;
    assign _1776 = _1756 & _1775;
    assign _1777 = _1776 ? _1771 : _1774;
    assign _1768 = _114[23:12];
    assign _1778 = _1768 < _1777;
    assign _1779 = _1778 ? _1768 : _1777;
    assign _1766 = 8'b00000000;
    assign _1767 = _1751 == _1766;
    assign _1780 = _1767 ? _1777 : _1779;
    assign _1764 = 8'b11111111;
    assign _1763 = _1761[7:0];
    assign _1758 = 2'b10;
    assign _1757 = 2'b01;
    assign _1743 = _1739 == _1742;
    assign _1735 = _1731 & _1734;
    assign _1744 = _1735 & _1743;
    assign _7 = _1744;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1756 <= _1589;
        else
            _1756 <= _7;
    end
    assign _1759 = _1756 ? _1758 : _1757;
    assign _1753 = 7'b0000000;
    assign _1760 = { _1753,
                     _1759 };
    assign _1751 = _114[31:24];
    assign _1752 = { gnd,
                     _1751 };
    assign _1761 = _1752 + _1760;
    assign _1762 = _1761[8:8];
    assign _1765 = _1762 ? _1764 : _1763;
    assign _1788 = { _1765,
                     _1780,
                     _1787 };
    assign _9 = host_cov_wdata;
    assign _1789 = _1750 ? _1788 : _9;
    assign _1791 = f_tw_v ? _1790 : _1789;
    assign _1804 = _1750 | f_host_cov_we;
    assign _1805 = _1804 | f_tw_v;
    assign _1809 = ~ f_tw_v;
    assign _1802 = ~ f_sweeping;
    assign _1797 = ~ f_tw_v;
    assign _1795 = ~ _1734;
    assign _1793 = ~ _1750;
    assign _1792 = _76 & _543;
    assign _1794 = _1792 & _1793;
    assign _1796 = _1794 & _1795;
    assign _1798 = _1796 & _1797;
    assign f_host_cov_we = _1798 & _1802;
    assign _1807 = ~ f_host_cov_we;
    assign _1806 = ~ _1750;
    assign _1808 = _1806 & _1807;
    assign _1810 = _1808 & _1809;
    assign _13 = _1813;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1821 <= _1766;
        else
            _1821 <= _13;
    end
    assign _14 = _1742;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1817 <= _1766;
        else
            _1817 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1814 = _1734 ? _1742 : _16;
    assign _1818 = _1750 ? _1817 : _1814;
    assign _1822 = f_tw_v ? _1821 : _1818;
    assign _19 = host_rec_wdata;
    assign _2616 = _500[7:0];
    assign _2614 = 4'b0000;
    assign _2613 = _2536[3:0];
    assign _2615 = _2613 == _2614;
    assign _2617 = _2615 ? _2541 : _2616;
    assign _2611 = _500[15:8];
    assign _2609 = 4'b0001;
    assign _2608 = _2536[3:0];
    assign _2610 = _2608 == _2609;
    assign _2612 = _2610 ? _2541 : _2611;
    assign _2606 = _500[23:16];
    assign _2604 = 4'b0010;
    assign _2603 = _2536[3:0];
    assign _2605 = _2603 == _2604;
    assign _2607 = _2605 ? _2541 : _2606;
    assign _2601 = _500[31:24];
    assign _2599 = 4'b0011;
    assign _2598 = _2536[3:0];
    assign _2600 = _2598 == _2599;
    assign _2602 = _2600 ? _2541 : _2601;
    assign _2596 = _500[39:32];
    assign _2594 = 4'b0100;
    assign _2593 = _2536[3:0];
    assign _2595 = _2593 == _2594;
    assign _2597 = _2595 ? _2541 : _2596;
    assign _2591 = _500[47:40];
    assign _2589 = 4'b0101;
    assign _2588 = _2536[3:0];
    assign _2590 = _2588 == _2589;
    assign _2592 = _2590 ? _2541 : _2591;
    assign _2586 = _500[55:48];
    assign _2584 = 4'b0110;
    assign _2583 = _2536[3:0];
    assign _2585 = _2583 == _2584;
    assign _2587 = _2585 ? _2541 : _2586;
    assign _2581 = _500[63:56];
    assign _2579 = 4'b0111;
    assign _2578 = _2536[3:0];
    assign _2580 = _2578 == _2579;
    assign _2582 = _2580 ? _2541 : _2581;
    assign _2576 = _500[71:64];
    assign _2574 = 4'b1000;
    assign _2573 = _2536[3:0];
    assign _2575 = _2573 == _2574;
    assign _2577 = _2575 ? _2541 : _2576;
    assign _2571 = _500[79:72];
    assign _2569 = 4'b1001;
    assign _2568 = _2536[3:0];
    assign _2570 = _2568 == _2569;
    assign _2572 = _2570 ? _2541 : _2571;
    assign _2566 = _500[87:80];
    assign _2564 = 4'b1010;
    assign _2563 = _2536[3:0];
    assign _2565 = _2563 == _2564;
    assign _2567 = _2565 ? _2541 : _2566;
    assign _2561 = _500[95:88];
    assign _2559 = 4'b1011;
    assign _2558 = _2536[3:0];
    assign _2560 = _2558 == _2559;
    assign _2562 = _2560 ? _2541 : _2561;
    assign _2556 = _500[103:96];
    assign _2554 = 4'b1100;
    assign _2553 = _2536[3:0];
    assign _2555 = _2553 == _2554;
    assign _2557 = _2555 ? _2541 : _2556;
    assign _2551 = _500[111:104];
    assign _2549 = 4'b1101;
    assign _2548 = _2536[3:0];
    assign _2550 = _2548 == _2549;
    assign _2552 = _2550 ? _2541 : _2551;
    assign _2546 = _500[119:112];
    assign _2544 = 4'b1110;
    assign _2543 = _2536[3:0];
    assign _2545 = _2543 == _2544;
    assign _2547 = _2545 ? _2541 : _2546;
    assign _21 = host_pkt_wdata;
    assign _1840 = _1836 ? _21 : _1839;
    assign _22 = _1840;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1839 <= _1766;
        else
            _1839 <= _22;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2194 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2194;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pkt_wd1 <= _1766;
        else
            f_pkt_wd1 <= _24;
    end
    assign f_pkt_pd0 = g_byte;
    assign _2526 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _26 = _2526;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pkt_wd0 <= _1766;
        else
            f_pkt_wd0 <= _26;
    end
    always @* begin
        case (_2171)
        0:
            _2541 = f_pkt_wd0;
        1:
            _2541 = f_pkt_wd1;
        2:
            _2541 = _1839;
        default:
            _2541 = _1839;
        endcase
    end
    assign _2540 = _500[127:120];
    assign _2538 = 4'b1111;
    assign _2537 = _2536[3:0];
    assign _2539 = _2537 == _2538;
    assign _2542 = _2539 ? _2541 : _2540;
    assign _2618 = { _2542,
                     _2547,
                     _2552,
                     _2557,
                     _2562,
                     _2567,
                     _2572,
                     _2577,
                     _2582,
                     _2587,
                     _2592,
                     _2597,
                     _2602,
                     _2607,
                     _2612,
                     _2617 };
    assign _2619 = f_store_we ? _19 : _2618;
    assign _2620 = f_store_we | f_rmw_go;
    assign _2674 = f_pkt_g0 | f_pkt_g1;
    assign _2685 = _2674 | f_pkt_gh;
    assign _2621 = f_fetch_rd | f_sweeping;
    assign _2686 = _2621 | _2685;
    assign _2701 = f_beat[1:0];
    assign _2702 = { _1738,
                     _2701 };
    assign _2699 = f_sw_cnt[11:4];
    assign _31 = host_rec_waddr;
    assign _2694 = _2693[11:4];
    assign _2695 = f_store_we ? _31 : _2694;
    assign _2700 = f_sweeping ? _2699 : _2695;
    assign _2703 = f_fetch_rd ? _2702 : _2700;
    assign _2720 = 1'b1;
    assign _2721 = tr_full ? _2720 : _2719;
    assign _2722 = _579 ? _2721 : _2719;
    assign _2724 = _2716 ? _1589 : _2722;
    assign _33 = _2724;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2719 <= _1589;
        else
            _2719 <= _33;
    end
    assign _2728 = { _2179,
                     _2511 };
    assign _2755 = _2731 ? _2754 : _2734;
    assign _41 = _2755;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2734 <= _1766;
        else
            _2734 <= _41;
    end
    assign _2808 = 3'b001;
    assign _2809 = _2807 ? _2808 : _2780;
    assign _2778 = 3'b100;
    assign _2777 = 3'b010;
    assign _2779 = f_lane0_out ? _2778 : _2777;
    assign _2780 = _2773 ? _2779 : _2776;
    assign _2810 = _2396 ? _2809 : _2780;
    assign _2812 = _2442 ? _1597 : _2810;
    assign _2814 = _2758 ? _1597 : _2812;
    assign _44 = _2814;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2776 <= _1597;
        else
            _2776 <= _44;
    end
    assign _2875 = { _1070,
                     _1073,
                     _1076,
                     _1079,
                     gnd,
                     _2776 };
    assign _2868 = _2866 ? _2808 : _2839;
    assign _2838 = f_lane1_out ? _2778 : _2777;
    assign _2839 = _2832 ? _2838 : _2835;
    assign _2869 = _2048 ? _2868 : _2839;
    assign _2871 = _2094 ? _1597 : _2869;
    assign _2873 = _2817 ? _1597 : _2871;
    assign _45 = _2873;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2835 <= _1597;
        else
            _2835 <= _45;
    end
    assign _2874 = { _1084,
                     _1087,
                     _1103,
                     _1110,
                     gnd,
                     _2835 };
    assign _2876 = { _2874,
                     _2875 };
    assign _2904 = 8'b00000001;
    assign _2905 = _2899 + _2904;
    assign _2901 = _2899 == _1764;
    assign _2902 = ~ _2901;
    assign _2893 = ~ g_rx_push_0;
    assign _2890 = _2487 == _1597;
    assign _2891 = ~ _2890;
    assign _2887 = _2199 | _1070;
    assign _2884 = ~ _2450;
    assign _2885 = _2758 & _2884;
    assign _2886 = _2885 & _480;
    assign _2888 = _2886 & _2887;
    assign _2892 = _2888 & _2891;
    assign _2894 = _2892 & _2893;
    assign _2883 = _2879 & _2882;
    assign _2895 = _2883 | _2894;
    assign _2896 = _2895 | _97;
    assign _2903 = _2896 & _2902;
    assign _2906 = _2903 ? _2905 : _2899;
    assign _2908 = _52 ? _1766 : _2906;
    assign _47 = _2908;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2899 <= _1766;
        else
            _2899 <= _47;
    end
    assign _2944 = _2938 + _2904;
    assign _2940 = _2938 == _1764;
    assign _2941 = ~ _2940;
    assign _2932 = ~ g_rx_push;
    assign _2929 = _2139 == _1597;
    assign _2930 = ~ _2929;
    assign _2926 = _1845 | _1084;
    assign _2923 = ~ _2102;
    assign _2924 = _2817 & _2923;
    assign _2925 = _2924 & _399;
    assign _2927 = _2925 & _2926;
    assign _2931 = _2927 & _2930;
    assign _2933 = _2931 & _2932;
    assign _2882 = _484 ? _2881 : _1018;
    assign _2921 = _2918 & _2882;
    assign _2922 = _2920 | _2921;
    assign _2934 = _2922 | _2933;
    assign _2935 = _2934 | _96;
    assign _2942 = _2935 & _2941;
    assign _2945 = _2942 ? _2944 : _2938;
    assign _2947 = _52 ? _1766 : _2945;
    assign _48 = _2947;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2938 <= _1766;
        else
            _2938 <= _48;
    end
    assign _3004 = _2998 + _2904;
    assign _3000 = _2998 == _1764;
    assign _3001 = ~ _3000;
    assign _2994 = _2991 & _1018;
    assign _2995 = _2993 | _2994;
    assign _3002 = _2995 & _3001;
    assign _3005 = _3002 ? _3004 : _2998;
    assign _3007 = _52 ? _1766 : _3005;
    assign _49 = _3007;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2998 <= _1766;
        else
            _2998 <= _49;
    end
    assign _3019 = _3013 + _2904;
    assign _3015 = _3013 == _1764;
    assign _3016 = ~ _3015;
    assign _3017 = _3010 & _3016;
    assign _3020 = _3017 ? _3019 : _3013;
    assign _3022 = _52 ? _1766 : _3020;
    assign _50 = _3022;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3013 <= _1766;
        else
            _3013 <= _50;
    end
    assign _3039 = _3033 + _2904;
    assign _3035 = _3033 == _1764;
    assign _3036 = ~ _3035;
    assign _3030 = _3026 | _3029;
    assign _3037 = _3030 & _3036;
    assign _3040 = _3037 ? _3039 : _3033;
    assign _52 = host_drop_clear;
    assign _3042 = _52 ? _1766 : _3040;
    assign _53 = _3042;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3033 <= _1766;
        else
            _3033 <= _53;
    end
    assign _3043 = { _3033,
                     _3013,
                     _2998,
                     _2938,
                     _2899 };
    assign _3193 = f_poe == _1766;
    assign _3194 = ~ _3193;
    assign _3191 = _1121 == _1757;
    assign _3195 = _3191 & _3194;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3185 <= _1766;
        else
            _3185 <= _160;
    end
    assign _3176 = _160 & _55;
    assign _3177 = ~ _3176;
    assign _3178 = f_poe & _3177;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3181 <= _1766;
        else
            _3181 <= _3178;
    end
    assign _3168 = ~ _160;
    assign _55 = _3151;
    assign _3169 = _55 & _3168;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3172 <= _1766;
        else
            _3172 <= _3169;
    end
    assign _3182 = _3172 & _3181;
    assign _3186 = _3182 & _3185;
    assign _3188 = _3186 == _1766;
    assign _3189 = ~ _3188;
    assign _3165 = _2778 < f_beat;
    assign _3166 = f_in_fetch & _3165;
    assign _3162 = 2'b11;
    assign _3163 = _541 == _3162;
    assign _3167 = _3163 | _3166;
    assign _3159 = f_rx_used < f_rx_rc;
    assign _3157 = 6'b100000;
    assign _3158 = _3157 < f_rx_used;
    assign _3160 = _3158 | _3159;
    assign _3156 = _3157 < _486;
    assign _3161 = _3156 | _3160;
    assign f_trip_now = { _3161,
                          _3167,
                          _3189,
                          _3195 };
    assign _3197 = trip_r | f_trip_now;
    assign _3199 = _78 ? _2614 : _3197;
    assign _56 = _3199;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            trip_r <= _2614;
        else
            trip_r <= _56;
    end
    assign _3235 = 32'b00000000000000000000000000000000;
    assign _3411 = 32'b00000000010000000000000000000111;
    assign _3409 = _3405[31:31];
    assign _3412 = _3409 ? _3411 : _3235;
    assign _3401 = _3397[31:31];
    assign _3404 = _3401 ? _3411 : _3235;
    assign _3393 = _3389[31:31];
    assign _3396 = _3393 ? _3411 : _3235;
    assign _3385 = _3381[31:31];
    assign _3388 = _3385 ? _3411 : _3235;
    assign _3377 = _3373[31:31];
    assign _3380 = _3377 ? _3411 : _3235;
    assign _3369 = _3365[31:31];
    assign _3372 = _3369 ? _3411 : _3235;
    assign _3361 = _3357[31:31];
    assign _3364 = _3361 ? _3411 : _3235;
    assign _3353 = _3349[31:31];
    assign _3356 = _3353 ? _3411 : _3235;
    assign _3345 = _3341[31:31];
    assign _3348 = _3345 ? _3411 : _3235;
    assign _3337 = _3333[31:31];
    assign _3340 = _3337 ? _3411 : _3235;
    assign _3329 = _3325[31:31];
    assign _3332 = _3329 ? _3411 : _3235;
    assign _3321 = _3317[31:31];
    assign _3324 = _3321 ? _3411 : _3235;
    assign _3313 = _3309[31:31];
    assign _3316 = _3313 ? _3411 : _3235;
    assign _3305 = _3301[31:31];
    assign _3308 = _3305 ? _3411 : _3235;
    assign _3297 = _3293[31:31];
    assign _3300 = _3297 ? _3411 : _3235;
    assign _3289 = _3285[31:31];
    assign _3292 = _3289 ? _3411 : _3235;
    assign _3281 = _3277[31:31];
    assign _3284 = _3281 ? _3411 : _3235;
    assign _3273 = _3269[31:31];
    assign _3276 = _3273 ? _3411 : _3235;
    assign _3265 = _3261[31:31];
    assign _3268 = _3265 ? _3411 : _3235;
    assign _3257 = _3253[31:31];
    assign _3260 = _3257 ? _3411 : _3235;
    assign _3249 = _135[7:0];
    assign _3248 = _135[15:10];
    assign _3246 = { _3206,
                     _3206 };
    assign _3247 = _3245 & _3246;
    assign _3250 = { _3206,
                     _3232,
                     _3242,
                     _3247,
                     _3248,
                     _3249 };
    assign _3252 = { _3250,
                     _1773 };
    assign _3253 = _3236 ^ _3252;
    assign _3254 = _3253[30:0];
    assign _3256 = { _3254,
                     _1589 };
    assign _3261 = _3256 ^ _3260;
    assign _3262 = _3261[30:0];
    assign _3264 = { _3262,
                     _1589 };
    assign _3269 = _3264 ^ _3268;
    assign _3270 = _3269[30:0];
    assign _3272 = { _3270,
                     _1589 };
    assign _3277 = _3272 ^ _3276;
    assign _3278 = _3277[30:0];
    assign _3280 = { _3278,
                     _1589 };
    assign _3285 = _3280 ^ _3284;
    assign _3286 = _3285[30:0];
    assign _3288 = { _3286,
                     _1589 };
    assign _3293 = _3288 ^ _3292;
    assign _3294 = _3293[30:0];
    assign _3296 = { _3294,
                     _1589 };
    assign _3301 = _3296 ^ _3300;
    assign _3302 = _3301[30:0];
    assign _3304 = { _3302,
                     _1589 };
    assign _3309 = _3304 ^ _3308;
    assign _3310 = _3309[30:0];
    assign _3312 = { _3310,
                     _1589 };
    assign _3317 = _3312 ^ _3316;
    assign _3318 = _3317[30:0];
    assign _3320 = { _3318,
                     _1589 };
    assign _3325 = _3320 ^ _3324;
    assign _3326 = _3325[30:0];
    assign _3328 = { _3326,
                     _1589 };
    assign _3333 = _3328 ^ _3332;
    assign _3334 = _3333[30:0];
    assign _3336 = { _3334,
                     _1589 };
    assign _3341 = _3336 ^ _3340;
    assign _3342 = _3341[30:0];
    assign _3344 = { _3342,
                     _1589 };
    assign _3349 = _3344 ^ _3348;
    assign _3350 = _3349[30:0];
    assign _3352 = { _3350,
                     _1589 };
    assign _3357 = _3352 ^ _3356;
    assign _3358 = _3357[30:0];
    assign _3360 = { _3358,
                     _1589 };
    assign _3365 = _3360 ^ _3364;
    assign _3366 = _3365[30:0];
    assign _3368 = { _3366,
                     _1589 };
    assign _3373 = _3368 ^ _3372;
    assign _3374 = _3373[30:0];
    assign _3376 = { _3374,
                     _1589 };
    assign _3381 = _3376 ^ _3380;
    assign _3382 = _3381[30:0];
    assign _3384 = { _3382,
                     _1589 };
    assign _3389 = _3384 ^ _3388;
    assign _3390 = _3389[30:0];
    assign _3392 = { _3390,
                     _1589 };
    assign _3397 = _3392 ^ _3396;
    assign _3398 = _3397[30:0];
    assign _3400 = { _3398,
                     _1589 };
    assign _3405 = _3400 ^ _3404;
    assign _3406 = _3405[30:0];
    assign _3408 = { _3406,
                     _1589 };
    assign _3413 = _3408 ^ _3412;
    assign _3233 = _3206 | _3232;
    assign _3414 = _3233 ? _3413 : _3236;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3202 <= _1589;
        else
            _3202 <= _2716;
    end
    assign _3203 = _2716 | _3202;
    assign _3416 = _3203 ? _3235 : _3414;
    assign _58 = _3416;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3236 <= _3235;
        else
            _3236 <= _58;
    end
    assign _3447 = _2123 & _3446;
    assign _3452 = _3447 & _3451;
    assign _3436 = _2471 & _3435;
    assign _3441 = _3436 & _3440;
    assign _3453 = _3441 | _3452;
    assign _3429 = f_act_en & _3428;
    assign _3430 = _3429 & f_tx_empty;
    assign _3454 = _3430 | _3453;
    assign _3459 = _3454 ? _2720 : _3457;
    assign _3461 = _78 ? _1589 : _3459;
    assign _60 = _3461;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3457 <= _1589;
        else
            _3457 <= _60;
    end
    assign _3462 = f_act_en & _3428;
    assign _3478 = _3462 & _3477;
    assign _3483 = _3478 ? _2720 : _3481;
    assign _3485 = _78 ? _1589 : _3483;
    assign _62 = _3485;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3481 <= _1589;
        else
            _3481 <= _62;
    end
    assign _3486 = { _2657,
                     _2631 };
    assign _3548 = _3544 ? _3536 : _3547;
    assign _3550 = _78 ? _1597 : _3548;
    assign _67 = _3550;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3547 <= _1597;
        else
            _3547 <= _67;
    end
    assign _3543 = ~ _3542;
    assign _3533 = _3489 ? _2808 : _2777;
    assign _3529 = 3'b011;
    assign _3530 = _3505 ? _3529 : _2778;
    assign _3534 = _3500 ? _3533 : _3530;
    assign _3525 = 3'b101;
    assign _3524 = 3'b110;
    assign _3526 = _3517 ? _3525 : _3524;
    assign _3523 = 3'b111;
    assign _3527 = _3519 ? _3526 : _3523;
    assign _3535 = _3513 ? _3534 : _3527;
    assign _3518 = _237 & _484;
    assign _3514 = _417 | _76;
    assign _3515 = _3514 | _74;
    assign _3516 = _3515 | _270;
    assign _3517 = f_sweeping & _3516;
    assign _3519 = _3517 | _3518;
    assign _3520 = _3519 | _1832;
    assign _3507 = _174 & _172;
    assign _3508 = ~ _3507;
    assign _3506 = f_image_valid & _2712;
    assign _3509 = _3506 & _3508;
    assign _3510 = ~ _3509;
    assign _3511 = _528 & _3510;
    assign _3503 = _70[1:1];
    assign _3504 = _3503 & _2657;
    assign _70 = host_lane_we;
    assign _3501 = _70[0:0];
    assign _3502 = _3501 & _2631;
    assign _3505 = _3502 | _3504;
    assign _3512 = _3505 | _3511;
    assign _71 = _579;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tw_v <= _1589;
        else
            f_tw_v <= _71;
    end
    assign _3497 = _76 | _74;
    assign _3498 = _3497 & f_tw_v;
    assign _72 = _1734;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1750 <= _1589;
        else
            _1750 <= _72;
    end
    assign _3494 = _1734 | _1750;
    assign _3493 = _76 & _543;
    assign _3495 = _3493 & _3494;
    assign _3491 = ~ _543;
    assign _74 = host_cov_re;
    assign _76 = host_cov_we;
    assign _3490 = _76 | _74;
    assign _3492 = _3490 & _3491;
    assign _3496 = _3492 | _3495;
    assign _3499 = _3496 | _3498;
    assign _3488 = ~ _543;
    assign _3487 = _417 | _414;
    assign _3489 = _3487 & _3488;
    assign _3500 = _3489 | _3499;
    assign _3513 = _3500 | _3512;
    assign _3521 = _3513 | _3520;
    assign _3536 = _3521 ? _3535 : _1597;
    assign _3538 = _3536 == _1597;
    assign _3539 = ~ _3538;
    assign _3544 = _3539 & _3543;
    assign _3552 = _3544 ? _2720 : _3542;
    assign _78 = host_err_clear;
    assign _3554 = _78 ? _1589 : _3552;
    assign _79 = _3554;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3542 <= _1589;
        else
            _3542 <= _79;
    end
    assign _3028 = ~ _83;
    assign _3556 = _1813 + _2904;
    assign _3557 = _579 ? _3556 : _1813;
    assign _3559 = _2716 ? _1766 : _3557;
    assign _81 = _3559;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1813 <= _1766;
        else
            _1813 <= _81;
    end
    assign _3566 = _1813 == _1764;
    assign _3568 = _3566 ? _2720 : tr_full;
    assign _83 = host_trace_wrap;
    assign _577 = ~ tr_full;
    assign _578 = _577 | _83;
    assign _570 = 24'b111111111111111111111111;
    assign _3562 = 24'b000000000000000000000001;
    assign _3561 = f_tr_gap + _3562;
    assign _3563 = _573 ? _3562 : _3561;
    assign _3564 = _545 ? _3563 : f_tr_gap;
    assign _84 = _3564;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tr_gap <= _581;
        else
            f_tr_gap <= _84;
    end
    assign _571 = f_tr_gap == _570;
    assign _566 = f_tr_first | _565;
    assign _572 = _566 | _571;
    assign _573 = _545 & _572;
    assign _579 = _573 & _578;
    assign _3569 = _579 ? _3568 : tr_full;
    assign _3571 = _2716 ? _1589 : _3569;
    assign _85 = _3571;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            tr_full <= _1589;
        else
            tr_full <= _85;
    end
    assign _87 = host_trace_mask;
    assign _561 = f_chg_now & _87;
    assign _563 = _561 == _1766;
    assign _564 = ~ _563;
    assign _3573 = _545 ? _1589 : f_tr_first;
    assign _3575 = _2716 ? _2720 : _3573;
    assign _88 = _3575;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tr_first <= _1589;
        else
            f_tr_first <= _88;
    end
    assign _549 = ~ f_tr_first;
    assign _544 = ~ _543;
    assign _545 = f_tr_on & _544;
    assign _550 = _545 & _549;
    assign _565 = _550 & _564;
    assign _3027 = _565 & tr_full;
    assign _3029 = _3027 & _3028;
    assign _89 = _1739;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1742 <= _1766;
        else
            _1742 <= _89;
    end
    assign _1739 = { _1738,
                     f_winner };
    assign _3024 = _1739 == _1742;
    assign _3025 = ~ _3024;
    assign _3576 = ~ _1734;
    assign _3577 = _1731 & _3576;
    assign _90 = _3577;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1734 <= _1589;
        else
            _1734 <= _90;
    end
    assign _3578 = _2716 ? _174 : f_tr_on;
    assign _91 = _3578;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tr_on <= _1589;
        else
            f_tr_on <= _91;
    end
    assign _1730 = ~ f_tr_on;
    assign _1729 = _1728 & _172;
    assign _1731 = _1729 & _1730;
    assign _3023 = _1731 & _1734;
    assign _3026 = _3023 & _3025;
    assign _3579 = _3026 | _3029;
    assign _3584 = _3579 ? _2720 : _3582;
    assign _3586 = _2716 ? _1589 : _3584;
    assign _92 = _3586;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3582 <= _1589;
        else
            _3582 <= _92;
    end
    assign _3010 = _289 & _3009;
    assign _3591 = _3010 ? _2720 : _3589;
    assign _3593 = _2716 ? _1589 : _3591;
    assign _94 = _3593;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3589 <= _1589;
        else
            _3589 <= _94;
    end
    assign _3594 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3594;
    assign _96 = f_pkt_drop1;
    assign _3596 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3596;
    assign _97 = f_pkt_drop0;
    assign _3603 = _97 | _96;
    assign _3601 = _485 & _2881;
    assign _2992 = ~ _2991;
    assign _2985 = f_eng_wait & f_eng_push;
    assign _2993 = _2985 & _2992;
    assign _2919 = ~ _2918;
    assign _2915 = _2911 & _2914;
    assign _2920 = _2915 & _2919;
    assign _3598 = _2920 | _2993;
    assign _98 = _3598;
    assign _3599 = f_rx_push & _1018;
    assign _3600 = _3599 | _98;
    assign _3602 = _3600 | _3601;
    assign _3604 = _3602 | _3603;
    assign _3609 = _3604 ? _2720 : _3607;
    assign _3611 = _2716 ? _1589 : _3609;
    assign _99 = _3611;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3607 <= _1589;
        else
            _3607 <= _99;
    end
    assign _3615 = _671[61:61];
    assign _3616 = f_entry_now & _3615;
    assign _3621 = _3616 ? _2720 : _3619;
    assign _103 = host_irq_ack;
    assign _3623 = _103 ? _1589 : _3621;
    assign _3625 = _2716 ? _1589 : _3623;
    assign _104 = _3625;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3619 <= _1589;
        else
            _3619 <= _104;
    end
    assign _3631 = f_policy == _3162;
    assign _3633 = _3631 ? _2720 : _3614;
    assign _3629 = f_policy == _3241;
    assign _3635 = _3629 ? _2720 : _3633;
    assign _3636 = f_viol_now ? _3635 : _3614;
    assign _3637 = _1728 ? _3614 : _3636;
    assign _3627 = _541 == _1758;
    assign _3638 = _3627 ? _3637 : _3614;
    assign _3640 = _2716 ? _1589 : _3638;
    assign _105 = _3640;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3614 <= _1589;
        else
            _3614 <= _105;
    end
    assign _3655 = ~ _3654;
    assign _107 = host_tx_wm;
    assign _3648 = { gnd,
                     _107 };
    assign _3649 = _3648 < _486;
    assign _3650 = ~ _3649;
    assign _109 = host_tx_wm_en;
    assign _3651 = _109 & _3650;
    assign _3643 = 5'b00001;
    assign _3641 = 5'b00000;
    assign _111 = host_rx_wm;
    assign _3642 = _111 == _3641;
    assign _3644 = _3642 ? _3643 : _111;
    assign _3645 = { gnd,
                     _3644 };
    assign _3646 = f_rx_rc < _3645;
    assign _3647 = ~ _3646;
    assign _3652 = _3647 | _3651;
    assign _3656 = _3652 | _3655;
    assign _3657 = _3656 | _3614;
    assign _3658 = _3657 | _3619;
    assign _114 = ram_cov_rdata;
    assign _3659 = ~ f_sweeping;
    assign _3660 = _543 & _3659;
    assign _3662 = _3660 ? _114 : _3235;
    assign _4207 = _3667 == _3523;
    assign _4208 = _3664 & _4207;
    assign _4205 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4209 <= _4205;
        else
            if (_4208)
                _4209 <= _135;
    end
    assign _4201 = _3667 == _3524;
    assign _4202 = _3664 & _4201;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4203 <= _4205;
        else
            if (_4202)
                _4203 <= _135;
    end
    assign _4195 = _3667 == _3525;
    assign _4196 = _3664 & _4195;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4197 <= _4205;
        else
            if (_4196)
                _4197 <= _135;
    end
    assign _4189 = _3667 == _2778;
    assign _4190 = _3664 & _4189;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4191 <= _4205;
        else
            if (_4190)
                _4191 <= _135;
    end
    assign _4183 = _3667 == _3529;
    assign _4184 = _3664 & _4183;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4185 <= _4205;
        else
            if (_4184)
                _4185 <= _135;
    end
    assign _4177 = _3667 == _2777;
    assign _4178 = _3664 & _4177;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4179 <= _4205;
        else
            if (_4178)
                _4179 <= _135;
    end
    assign _4171 = _3667 == _2808;
    assign _4172 = _3664 & _4171;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4173 <= _4205;
        else
            if (_4172)
                _4173 <= _135;
    end
    assign _3669 = _3667 + _2808;
    assign _3670 = _3664 ? _3669 : _3667;
    assign _117 = _3670;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3667 <= _1597;
        else
            _3667 <= _117;
    end
    assign _4165 = _3667 == _1597;
    assign _4166 = _3664 & _4165;
    assign _4138 = _4028 - _4133;
    assign _3678 = 29'b00000000000000000000000000000;
    assign _3680 = 29'b00000000000000000000000000001;
    assign _3681 = ts_hi_m1_n - _3680;
    assign _3674 = ts_reg[2:0];
    assign _3676 = _3674 == _3523;
    assign _3682 = _3676 ? _3681 : ts_hi_m1_n;
    assign _118 = _3682;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            ts_hi_m1_n <= _3678;
        else
            ts_hi_m1_n <= _118;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4135 = ts_reg[31:3];
    assign _3700 = _3687 + _2808;
    assign _3696 = _3687 == _3523;
    assign _3697 = ~ _3696;
    assign _3694 = _1169[0:0];
    assign _3698 = _3694 & _3697;
    assign _3701 = _3698 ? _3700 : _3687;
    assign _3691 = _1169[0:0];
    assign _3692 = ~ _3691;
    assign _3689 = f_changed[0:0];
    assign _3688 = f_chg_now[0:0];
    assign _3690 = _3688 & _3689;
    assign _3693 = _3690 & _3692;
    assign _3703 = _3693 ? _2808 : _3701;
    assign _3684 = _541 == _1757;
    assign _3704 = _3684 ? _3703 : _3687;
    assign _119 = _3704;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3687 <= _1597;
        else
            _3687 <= _119;
    end
    assign _4126 = _1169[0:0];
    assign _4128 = _4126 ? _3687 : _1597;
    assign _3721 = _3708 + _2808;
    assign _3717 = _3708 == _3523;
    assign _3718 = ~ _3717;
    assign _3715 = _1169[1:1];
    assign _3719 = _3715 & _3718;
    assign _3722 = _3719 ? _3721 : _3708;
    assign _3712 = _1169[1:1];
    assign _3713 = ~ _3712;
    assign _3710 = f_changed[1:1];
    assign _3709 = f_chg_now[1:1];
    assign _3711 = _3709 & _3710;
    assign _3714 = _3711 & _3713;
    assign _3724 = _3714 ? _2808 : _3722;
    assign _3705 = _541 == _1757;
    assign _3725 = _3705 ? _3724 : _3708;
    assign _120 = _3725;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3708 <= _1597;
        else
            _3708 <= _120;
    end
    assign _4123 = _1169[1:1];
    assign _4125 = _4123 ? _3708 : _1597;
    assign _4129 = _4085 ? _4128 : _4125;
    assign _3742 = _3729 + _2808;
    assign _3738 = _3729 == _3523;
    assign _3739 = ~ _3738;
    assign _3736 = _1169[2:2];
    assign _3740 = _3736 & _3739;
    assign _3743 = _3740 ? _3742 : _3729;
    assign _3733 = _1169[2:2];
    assign _3734 = ~ _3733;
    assign _3731 = f_changed[2:2];
    assign _3730 = f_chg_now[2:2];
    assign _3732 = _3730 & _3731;
    assign _3735 = _3732 & _3734;
    assign _3745 = _3735 ? _2808 : _3743;
    assign _3726 = _541 == _1757;
    assign _3746 = _3726 ? _3745 : _3729;
    assign _121 = _3746;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3729 <= _1597;
        else
            _3729 <= _121;
    end
    assign _4119 = _1169[2:2];
    assign _4121 = _4119 ? _3729 : _1597;
    assign _3763 = _3750 + _2808;
    assign _3759 = _3750 == _3523;
    assign _3760 = ~ _3759;
    assign _3757 = _1169[3:3];
    assign _3761 = _3757 & _3760;
    assign _3764 = _3761 ? _3763 : _3750;
    assign _3754 = _1169[3:3];
    assign _3755 = ~ _3754;
    assign _3752 = f_changed[3:3];
    assign _3751 = f_chg_now[3:3];
    assign _3753 = _3751 & _3752;
    assign _3756 = _3753 & _3755;
    assign _3766 = _3756 ? _2808 : _3764;
    assign _3747 = _541 == _1757;
    assign _3767 = _3747 ? _3766 : _3750;
    assign _122 = _3767;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3750 <= _1597;
        else
            _3750 <= _122;
    end
    assign _4116 = _1169[3:3];
    assign _4118 = _4116 ? _3750 : _1597;
    assign _4122 = _4088 ? _4121 : _4118;
    assign _4130 = _4087 ? _4129 : _4122;
    assign _3784 = _3771 + _2808;
    assign _3780 = _3771 == _3523;
    assign _3781 = ~ _3780;
    assign _3778 = _1169[4:4];
    assign _3782 = _3778 & _3781;
    assign _3785 = _3782 ? _3784 : _3771;
    assign _3775 = _1169[4:4];
    assign _3776 = ~ _3775;
    assign _3773 = f_changed[4:4];
    assign _3772 = f_chg_now[4:4];
    assign _3774 = _3772 & _3773;
    assign _3777 = _3774 & _3776;
    assign _3787 = _3777 ? _2808 : _3785;
    assign _3768 = _541 == _1757;
    assign _3788 = _3768 ? _3787 : _3771;
    assign _123 = _3788;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3771 <= _1597;
        else
            _3771 <= _123;
    end
    assign _4111 = _1169[4:4];
    assign _4113 = _4111 ? _3771 : _1597;
    assign _3805 = _3792 + _2808;
    assign _3801 = _3792 == _3523;
    assign _3802 = ~ _3801;
    assign _3799 = _1169[5:5];
    assign _3803 = _3799 & _3802;
    assign _3806 = _3803 ? _3805 : _3792;
    assign _3796 = _1169[5:5];
    assign _3797 = ~ _3796;
    assign _3794 = f_changed[5:5];
    assign _3793 = f_chg_now[5:5];
    assign _3795 = _3793 & _3794;
    assign _3798 = _3795 & _3797;
    assign _3808 = _3798 ? _2808 : _3806;
    assign _3789 = _541 == _1757;
    assign _3809 = _3789 ? _3808 : _3792;
    assign _124 = _3809;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3792 <= _1597;
        else
            _3792 <= _124;
    end
    assign _4108 = _1169[5:5];
    assign _4110 = _4108 ? _3792 : _1597;
    assign _4114 = _4092 ? _4113 : _4110;
    assign _3826 = _3813 + _2808;
    assign _3822 = _3813 == _3523;
    assign _3823 = ~ _3822;
    assign _3820 = _1169[6:6];
    assign _3824 = _3820 & _3823;
    assign _3827 = _3824 ? _3826 : _3813;
    assign _3817 = _1169[6:6];
    assign _3818 = ~ _3817;
    assign _3815 = f_changed[6:6];
    assign _3814 = f_chg_now[6:6];
    assign _3816 = _3814 & _3815;
    assign _3819 = _3816 & _3818;
    assign _3829 = _3819 ? _2808 : _3827;
    assign _3810 = _541 == _1757;
    assign _3830 = _3810 ? _3829 : _3813;
    assign _125 = _3830;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3813 <= _1597;
        else
            _3813 <= _125;
    end
    assign _4104 = _1169[6:6];
    assign _4106 = _4104 ? _3813 : _1597;
    assign _3847 = _3834 + _2808;
    assign _3843 = _3834 == _3523;
    assign _3844 = ~ _3843;
    assign _3841 = _1169[7:7];
    assign _3845 = _3841 & _3844;
    assign _3848 = _3845 ? _3847 : _3834;
    assign _3838 = _1169[7:7];
    assign _3839 = ~ _3838;
    assign _3836 = f_changed[7:7];
    assign _3835 = f_chg_now[7:7];
    assign _3837 = _3835 & _3836;
    assign _3840 = _3837 & _3839;
    assign _3850 = _3840 ? _2808 : _3848;
    assign _3831 = _541 == _1757;
    assign _3851 = _3831 ? _3850 : _3834;
    assign _126 = _3851;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3834 <= _1597;
        else
            _3834 <= _126;
    end
    assign _4101 = _1169[7:7];
    assign _4103 = _4101 ? _3834 : _1597;
    assign _4107 = _4095 ? _4106 : _4103;
    assign _4115 = _4094 ? _4114 : _4107;
    assign _4131 = _4091 ? _4130 : _4115;
    assign _4096 = _1198[7:7];
    assign _4095 = _1198[6:6];
    assign _4097 = _4095 | _4096;
    assign _4093 = _1198[5:5];
    assign _4092 = _1198[4:4];
    assign _4094 = _4092 | _4093;
    assign _4098 = _4094 | _4097;
    assign _4089 = _1198[3:3];
    assign _4088 = _1198[2:2];
    assign _4090 = _4088 | _4089;
    assign _4086 = _1198[1:1];
    assign _4085 = _1198[0:0];
    assign _4087 = _4085 | _4086;
    assign _4091 = _4087 | _4090;
    assign _4099 = _4091 | _4098;
    assign _4132 = _4099 ? _4131 : _1597;
    assign _3869 = _3856 + _2808;
    assign _3865 = _3856 == _3523;
    assign _3866 = ~ _3865;
    assign _3863 = f_changed[0:0];
    assign _3867 = _3863 & _3866;
    assign _3870 = _3867 ? _3869 : _3856;
    assign _3860 = f_changed[0:0];
    assign _3861 = ~ _3860;
    assign _3859 = f_chg_now[0:0];
    assign _3862 = _3859 & _3861;
    assign _3872 = _3862 ? _2808 : _3870;
    assign _3853 = _541 == _1758;
    assign _3858 = _3853 ? _1597 : _3856;
    assign _3852 = _541 == _1757;
    assign _3873 = _3852 ? _3872 : _3858;
    assign _127 = _3873;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3856 <= _1597;
        else
            _3856 <= _127;
    end
    assign _4074 = f_watch[0:0];
    assign _4073 = f_changed[0:0];
    assign _4075 = _4073 & _4074;
    assign _4077 = _4075 ? _3856 : _1597;
    assign _3891 = _3878 + _2808;
    assign _3887 = _3878 == _3523;
    assign _3888 = ~ _3887;
    assign _3885 = f_changed[1:1];
    assign _3889 = _3885 & _3888;
    assign _3892 = _3889 ? _3891 : _3878;
    assign _3882 = f_changed[1:1];
    assign _3883 = ~ _3882;
    assign _3881 = f_chg_now[1:1];
    assign _3884 = _3881 & _3883;
    assign _3894 = _3884 ? _2808 : _3892;
    assign _3875 = _541 == _1758;
    assign _3880 = _3875 ? _1597 : _3878;
    assign _3874 = _541 == _1757;
    assign _3895 = _3874 ? _3894 : _3880;
    assign _128 = _3895;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3878 <= _1597;
        else
            _3878 <= _128;
    end
    assign _4069 = f_watch[1:1];
    assign _4068 = f_changed[1:1];
    assign _4070 = _4068 & _4069;
    assign _4072 = _4070 ? _3878 : _1597;
    assign _4078 = _4072 < _4077;
    assign _4079 = _4078 ? _4077 : _4072;
    assign _3913 = _3900 + _2808;
    assign _3909 = _3900 == _3523;
    assign _3910 = ~ _3909;
    assign _3907 = f_changed[2:2];
    assign _3911 = _3907 & _3910;
    assign _3914 = _3911 ? _3913 : _3900;
    assign _3904 = f_changed[2:2];
    assign _3905 = ~ _3904;
    assign _3903 = f_chg_now[2:2];
    assign _3906 = _3903 & _3905;
    assign _3916 = _3906 ? _2808 : _3914;
    assign _3897 = _541 == _1758;
    assign _3902 = _3897 ? _1597 : _3900;
    assign _3896 = _541 == _1757;
    assign _3917 = _3896 ? _3916 : _3902;
    assign _129 = _3917;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3900 <= _1597;
        else
            _3900 <= _129;
    end
    assign _4062 = f_watch[2:2];
    assign _4061 = f_changed[2:2];
    assign _4063 = _4061 & _4062;
    assign _4065 = _4063 ? _3900 : _1597;
    assign _3935 = _3922 + _2808;
    assign _3931 = _3922 == _3523;
    assign _3932 = ~ _3931;
    assign _3929 = f_changed[3:3];
    assign _3933 = _3929 & _3932;
    assign _3936 = _3933 ? _3935 : _3922;
    assign _3926 = f_changed[3:3];
    assign _3927 = ~ _3926;
    assign _3925 = f_chg_now[3:3];
    assign _3928 = _3925 & _3927;
    assign _3938 = _3928 ? _2808 : _3936;
    assign _3919 = _541 == _1758;
    assign _3924 = _3919 ? _1597 : _3922;
    assign _3918 = _541 == _1757;
    assign _3939 = _3918 ? _3938 : _3924;
    assign _130 = _3939;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3922 <= _1597;
        else
            _3922 <= _130;
    end
    assign _4057 = f_watch[3:3];
    assign _4056 = f_changed[3:3];
    assign _4058 = _4056 & _4057;
    assign _4060 = _4058 ? _3922 : _1597;
    assign _4066 = _4060 < _4065;
    assign _4067 = _4066 ? _4065 : _4060;
    assign _4080 = _4067 < _4079;
    assign _4081 = _4080 ? _4079 : _4067;
    assign _3957 = _3944 + _2808;
    assign _3953 = _3944 == _3523;
    assign _3954 = ~ _3953;
    assign _3951 = f_changed[4:4];
    assign _3955 = _3951 & _3954;
    assign _3958 = _3955 ? _3957 : _3944;
    assign _3948 = f_changed[4:4];
    assign _3949 = ~ _3948;
    assign _3947 = f_chg_now[4:4];
    assign _3950 = _3947 & _3949;
    assign _3960 = _3950 ? _2808 : _3958;
    assign _3941 = _541 == _1758;
    assign _3946 = _3941 ? _1597 : _3944;
    assign _3940 = _541 == _1757;
    assign _3961 = _3940 ? _3960 : _3946;
    assign _131 = _3961;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3944 <= _1597;
        else
            _3944 <= _131;
    end
    assign _4048 = f_watch[4:4];
    assign _4047 = f_changed[4:4];
    assign _4049 = _4047 & _4048;
    assign _4051 = _4049 ? _3944 : _1597;
    assign _3979 = _3966 + _2808;
    assign _3975 = _3966 == _3523;
    assign _3976 = ~ _3975;
    assign _3973 = f_changed[5:5];
    assign _3977 = _3973 & _3976;
    assign _3980 = _3977 ? _3979 : _3966;
    assign _3970 = f_changed[5:5];
    assign _3971 = ~ _3970;
    assign _3969 = f_chg_now[5:5];
    assign _3972 = _3969 & _3971;
    assign _3982 = _3972 ? _2808 : _3980;
    assign _3963 = _541 == _1758;
    assign _3968 = _3963 ? _1597 : _3966;
    assign _3962 = _541 == _1757;
    assign _3983 = _3962 ? _3982 : _3968;
    assign _132 = _3983;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3966 <= _1597;
        else
            _3966 <= _132;
    end
    assign _4043 = f_watch[5:5];
    assign _4042 = f_changed[5:5];
    assign _4044 = _4042 & _4043;
    assign _4046 = _4044 ? _3966 : _1597;
    assign _4052 = _4046 < _4051;
    assign _4053 = _4052 ? _4051 : _4046;
    assign _4001 = _3988 + _2808;
    assign _3997 = _3988 == _3523;
    assign _3998 = ~ _3997;
    assign _3995 = f_changed[6:6];
    assign _3999 = _3995 & _3998;
    assign _4002 = _3999 ? _4001 : _3988;
    assign _3992 = f_changed[6:6];
    assign _3993 = ~ _3992;
    assign _3991 = f_chg_now[6:6];
    assign _3994 = _3991 & _3993;
    assign _4004 = _3994 ? _2808 : _4002;
    assign _3985 = _541 == _1758;
    assign _3990 = _3985 ? _1597 : _3988;
    assign _3984 = _541 == _1757;
    assign _4005 = _3984 ? _4004 : _3990;
    assign _133 = _4005;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3988 <= _1597;
        else
            _3988 <= _133;
    end
    assign _4036 = f_watch[6:6];
    assign _4035 = f_changed[6:6];
    assign _4037 = _4035 & _4036;
    assign _4039 = _4037 ? _3988 : _1597;
    assign _4023 = _4010 + _2808;
    assign _4019 = _4010 == _3523;
    assign _4020 = ~ _4019;
    assign _4017 = f_changed[7:7];
    assign _4021 = _4017 & _4020;
    assign _4024 = _4021 ? _4023 : _4010;
    assign _4014 = f_changed[7:7];
    assign _4015 = ~ _4014;
    assign _4013 = f_chg_now[7:7];
    assign _4016 = _4013 & _4015;
    assign _4026 = _4016 ? _2808 : _4024;
    assign _4007 = _541 == _1758;
    assign _4012 = _4007 ? _1597 : _4010;
    assign _4006 = _541 == _1757;
    assign _4027 = _4006 ? _4026 : _4012;
    assign _134 = _4027;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4010 <= _1597;
        else
            _4010 <= _134;
    end
    assign _4031 = f_watch[7:7];
    assign _4030 = f_changed[7:7];
    assign _4032 = _4030 & _4031;
    assign _4034 = _4032 ? _4010 : _1597;
    assign _4040 = _4034 < _4039;
    assign _4041 = _4040 ? _4039 : _4034;
    assign _4054 = _4041 < _4053;
    assign _4055 = _4054 ? _4053 : _4041;
    assign _4082 = _4055 < _4081;
    assign _4083 = _4082 ? _4081 : _4055;
    assign _4084 = f_unexp_now ? _4083 : _1597;
    assign _4133 = f_amb_now ? _4132 : _4084;
    assign _4028 = ts_reg[2:0];
    assign _4134 = _4028 < _4133;
    assign _4137 = _4134 ? ts_hi_m1 : _4135;
    assign _4139 = { _4137,
                     _4138 };
    assign _4140 = { _4139,
                     _1738,
                     _3239,
                     f_pins_s };
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4143 <= _4205;
        else
            _4143 <= _4140;
    end
    assign _135 = _4143;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4167 <= _4205;
        else
            if (_4166)
                _4167 <= _135;
    end
    assign _4160 = _4158 + _2808;
    assign _4150 = _136 + _2609;
    assign _4148 = _136 - _2609;
    assign _4151 = _3664 ? _4150 : _4148;
    assign _3009 = _136 == _2574;
    assign _3663 = ~ _3009;
    assign _3664 = _289 & _3663;
    assign _4146 = _3664 ^ _4145;
    assign _4152 = _4146 ? _4151 : _136;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4155 <= _2614;
        else
            _4155 <= _4152;
    end
    assign _136 = _4155;
    assign _3654 = _136 == _2614;
    assign _4144 = ~ _3654;
    assign _138 = host_vlog_pop;
    assign _4145 = _138 & _4144;
    assign _4161 = _4145 ? _4160 : _4158;
    assign _139 = _4161;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4158 <= _1597;
        else
            _4158 <= _139;
    end
    always @* begin
        case (_4158)
        0:
            _4210 = _4167;
        1:
            _4210 = _4173;
        2:
            _4210 = _4179;
        3:
            _4210 = _4185;
        4:
            _4210 = _4191;
        5:
            _4210 = _4197;
        6:
            _4210 = _4203;
        default:
            _4210 = _4209;
        endcase
    end
    assign _4422 = 5'b11111;
    assign _4423 = _142 == _4422;
    assign _4424 = _4216 & _4423;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4425 <= _1766;
        else
            if (_4424)
                _4425 <= _293;
    end
    assign _4416 = 5'b11110;
    assign _4417 = _142 == _4416;
    assign _4418 = _4216 & _4417;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4419 <= _1766;
        else
            if (_4418)
                _4419 <= _293;
    end
    assign _4410 = 5'b11101;
    assign _4411 = _142 == _4410;
    assign _4412 = _4216 & _4411;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4413 <= _1766;
        else
            if (_4412)
                _4413 <= _293;
    end
    assign _4404 = 5'b11100;
    assign _4405 = _142 == _4404;
    assign _4406 = _4216 & _4405;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4407 <= _1766;
        else
            if (_4406)
                _4407 <= _293;
    end
    assign _4398 = 5'b11011;
    assign _4399 = _142 == _4398;
    assign _4400 = _4216 & _4399;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4401 <= _1766;
        else
            if (_4400)
                _4401 <= _293;
    end
    assign _4392 = 5'b11010;
    assign _4393 = _142 == _4392;
    assign _4394 = _4216 & _4393;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4395 <= _1766;
        else
            if (_4394)
                _4395 <= _293;
    end
    assign _4386 = 5'b11001;
    assign _4387 = _142 == _4386;
    assign _4388 = _4216 & _4387;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4389 <= _1766;
        else
            if (_4388)
                _4389 <= _293;
    end
    assign _4380 = 5'b11000;
    assign _4381 = _142 == _4380;
    assign _4382 = _4216 & _4381;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4383 <= _1766;
        else
            if (_4382)
                _4383 <= _293;
    end
    assign _4374 = 5'b10111;
    assign _4375 = _142 == _4374;
    assign _4376 = _4216 & _4375;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4377 <= _1766;
        else
            if (_4376)
                _4377 <= _293;
    end
    assign _4368 = 5'b10110;
    assign _4369 = _142 == _4368;
    assign _4370 = _4216 & _4369;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4371 <= _1766;
        else
            if (_4370)
                _4371 <= _293;
    end
    assign _4362 = 5'b10101;
    assign _4363 = _142 == _4362;
    assign _4364 = _4216 & _4363;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4365 <= _1766;
        else
            if (_4364)
                _4365 <= _293;
    end
    assign _4356 = 5'b10100;
    assign _4357 = _142 == _4356;
    assign _4358 = _4216 & _4357;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4359 <= _1766;
        else
            if (_4358)
                _4359 <= _293;
    end
    assign _4350 = 5'b10011;
    assign _4351 = _142 == _4350;
    assign _4352 = _4216 & _4351;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4353 <= _1766;
        else
            if (_4352)
                _4353 <= _293;
    end
    assign _4344 = 5'b10010;
    assign _4345 = _142 == _4344;
    assign _4346 = _4216 & _4345;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4347 <= _1766;
        else
            if (_4346)
                _4347 <= _293;
    end
    assign _4338 = 5'b10001;
    assign _4339 = _142 == _4338;
    assign _4340 = _4216 & _4339;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4341 <= _1766;
        else
            if (_4340)
                _4341 <= _293;
    end
    assign _4332 = 5'b10000;
    assign _4333 = _142 == _4332;
    assign _4334 = _4216 & _4333;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4335 <= _1766;
        else
            if (_4334)
                _4335 <= _293;
    end
    assign _4326 = 5'b01111;
    assign _4327 = _142 == _4326;
    assign _4328 = _4216 & _4327;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4329 <= _1766;
        else
            if (_4328)
                _4329 <= _293;
    end
    assign _4320 = 5'b01110;
    assign _4321 = _142 == _4320;
    assign _4322 = _4216 & _4321;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4323 <= _1766;
        else
            if (_4322)
                _4323 <= _293;
    end
    assign _4314 = 5'b01101;
    assign _4315 = _142 == _4314;
    assign _4316 = _4216 & _4315;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4317 <= _1766;
        else
            if (_4316)
                _4317 <= _293;
    end
    assign _4308 = 5'b01100;
    assign _4309 = _142 == _4308;
    assign _4310 = _4216 & _4309;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4311 <= _1766;
        else
            if (_4310)
                _4311 <= _293;
    end
    assign _4302 = 5'b01011;
    assign _4303 = _142 == _4302;
    assign _4304 = _4216 & _4303;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4305 <= _1766;
        else
            if (_4304)
                _4305 <= _293;
    end
    assign _4296 = 5'b01010;
    assign _4297 = _142 == _4296;
    assign _4298 = _4216 & _4297;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4299 <= _1766;
        else
            if (_4298)
                _4299 <= _293;
    end
    assign _4290 = 5'b01001;
    assign _4291 = _142 == _4290;
    assign _4292 = _4216 & _4291;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4293 <= _1766;
        else
            if (_4292)
                _4293 <= _293;
    end
    assign _4284 = 5'b01000;
    assign _4285 = _142 == _4284;
    assign _4286 = _4216 & _4285;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4287 <= _1766;
        else
            if (_4286)
                _4287 <= _293;
    end
    assign _4278 = 5'b00111;
    assign _4279 = _142 == _4278;
    assign _4280 = _4216 & _4279;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4281 <= _1766;
        else
            if (_4280)
                _4281 <= _293;
    end
    assign _4272 = 5'b00110;
    assign _4273 = _142 == _4272;
    assign _4274 = _4216 & _4273;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4275 <= _1766;
        else
            if (_4274)
                _4275 <= _293;
    end
    assign _4266 = 5'b00101;
    assign _4267 = _142 == _4266;
    assign _4268 = _4216 & _4267;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4269 <= _1766;
        else
            if (_4268)
                _4269 <= _293;
    end
    assign _4260 = 5'b00100;
    assign _4261 = _142 == _4260;
    assign _4262 = _4216 & _4261;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4263 <= _1766;
        else
            if (_4262)
                _4263 <= _293;
    end
    assign _4254 = 5'b00011;
    assign _4255 = _142 == _4254;
    assign _4256 = _4216 & _4255;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4257 <= _1766;
        else
            if (_4256)
                _4257 <= _293;
    end
    assign _4248 = 5'b00010;
    assign _4249 = _142 == _4248;
    assign _4250 = _4216 & _4249;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4251 <= _1766;
        else
            if (_4250)
                _4251 <= _293;
    end
    assign _4243 = _142 == _3643;
    assign _4244 = _4216 & _4243;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4245 <= _1766;
        else
            if (_4244)
                _4245 <= _293;
    end
    assign _4223 = f_rx_rc[4:0];
    assign _4224 = _4222 + _4223;
    assign _4218 = _142 + _3643;
    assign _4219 = _4216 ? _4218 : _142;
    assign _4225 = _290 ? _4224 : _4219;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4228 <= _3641;
        else
            _4228 <= _4225;
    end
    assign _142 = _4228;
    assign _4237 = _142 == _3641;
    assign _4238 = _4216 & _4237;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4239 <= _1766;
        else
            if (_4238)
                _4239 <= _293;
    end
    assign _4232 = _4222 + _3643;
    assign _4233 = _4230 ? _4232 : _4222;
    assign _143 = _4233;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4222 <= _3641;
        else
            _4222 <= _143;
    end
    always @* begin
        case (_4222)
        0:
            _4426 = _4239;
        1:
            _4426 = _4245;
        2:
            _4426 = _4251;
        3:
            _4426 = _4257;
        4:
            _4426 = _4263;
        5:
            _4426 = _4269;
        6:
            _4426 = _4275;
        7:
            _4426 = _4281;
        8:
            _4426 = _4287;
        9:
            _4426 = _4293;
        10:
            _4426 = _4299;
        11:
            _4426 = _4305;
        12:
            _4426 = _4311;
        13:
            _4426 = _4317;
        14:
            _4426 = _4323;
        15:
            _4426 = _4329;
        16:
            _4426 = _4335;
        17:
            _4426 = _4341;
        18:
            _4426 = _4347;
        19:
            _4426 = _4353;
        20:
            _4426 = _4359;
        21:
            _4426 = _4365;
        22:
            _4426 = _4371;
        23:
            _4426 = _4377;
        24:
            _4426 = _4383;
        25:
            _4426 = _4389;
        26:
            _4426 = _4395;
        27:
            _4426 = _4401;
        28:
            _4426 = _4407;
        29:
            _4426 = _4413;
        30:
            _4426 = _4419;
        default:
            _4426 = _4425;
        endcase
    end
    assign _4427 = 32'b00000000000000000000000000000001;
    assign _4428 = ts_reg + _4427;
    assign _147 = _4428;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            ts_reg <= _3235;
        else
            ts_reg <= _147;
    end
    assign _3241 = 2'b00;
    assign _3237 = { _3220,
                     f_unexp_now };
    assign _3239 = f_amb_now ? _3241 : _3237;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3242 <= _3241;
        else
            _3242 <= _3239;
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3232 <= _1589;
        else
            _3232 <= f_viol_now;
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3245 <= _3241;
        else
            _3245 <= f_winner;
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3206 <= _1589;
        else
            _3206 <= _1728;
    end
    assign _4429 = _671[60:60];
    assign _4430 = f_in_eval & _4429;
    assign _4431 = ~ _543;
    assign _4499 = _160 & _3151;
    assign _4500 = ~ _4499;
    assign _4450 = _671[23:16];
    assign _4448 = _1192[86:79];
    assign _4447 = _1186[86:79];
    assign _4446 = _1180[86:79];
    assign _4445 = _601[86:79];
    always @* begin
        case (f_winner)
        0:
            _4449 = _4445;
        1:
            _4449 = _4446;
        2:
            _4449 = _4447;
        default:
            _4449 = _4448;
        endcase
    end
    assign _4451 = f_entry_now ? _4450 : _4449;
    assign _4452 = _4451 & f_a_mask;
    assign _4443 = ~ f_a_mask;
    assign _4444 = f_poe & _4443;
    assign _4453 = _4444 | _4452;
    assign _4493 = _4453 | _4492;
    assign _4494 = _4435 ? _4493 : f_poe;
    assign _4496 = _521 ? _1766 : _4494;
    assign _4498 = _2716 ? _1766 : _4496;
    assign _157 = _4498;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_poe <= _1766;
        else
            f_poe <= _157;
    end
    assign _4501 = f_poe & _4500;
    assign _160 = host_open_drain;
    assign _6990 = ~ _160;
    always @* begin
        case (_3140)
        0:
            _3149 = f_lane0_ck;
        1:
            _3149 = f_lane1_ck;
        default:
            _3149 = _3141;
        endcase
    end
    assign _3147 = f_lane1_out & _3141;
    assign _3146 = ~ f_lane1_out;
    assign _3144 = ~ f_lane0_out;
    assign _3145 = _3144 & _3141;
    assign _3143 = f_lane0_out & _3141;
    assign _3142 = ~ f_lane0_out;
    assign _3141 = f_pout[0:0];
    assign _3140 = _531[2:0];
    always @* begin
        case (_3140)
        0:
            _3148 = _3141;
        1:
            _3148 = f_lane0_out;
        2:
            _3148 = _3142;
        3:
            _3148 = _3143;
        4:
            _3148 = _3145;
        5:
            _3148 = f_lane1_out;
        6:
            _3148 = _3146;
        default:
            _3148 = _3147;
        endcase
    end
    assign _3139 = _533[0:0];
    assign _3150 = _3139 ? _3149 : _3148;
    always @* begin
        case (_3128)
        0:
            _3137 = f_lane0_ck;
        1:
            _3137 = f_lane1_ck;
        default:
            _3137 = _3129;
        endcase
    end
    assign _3135 = f_lane1_out & _3129;
    assign _3134 = ~ f_lane1_out;
    assign _3132 = ~ f_lane0_out;
    assign _3133 = _3132 & _3129;
    assign _3131 = f_lane0_out & _3129;
    assign _3130 = ~ f_lane0_out;
    assign _3129 = f_pout[1:1];
    assign _3128 = _531[5:3];
    always @* begin
        case (_3128)
        0:
            _3136 = _3129;
        1:
            _3136 = f_lane0_out;
        2:
            _3136 = _3130;
        3:
            _3136 = _3131;
        4:
            _3136 = _3133;
        5:
            _3136 = f_lane1_out;
        6:
            _3136 = _3134;
        default:
            _3136 = _3135;
        endcase
    end
    assign _3127 = _533[1:1];
    assign _3138 = _3127 ? _3137 : _3136;
    always @* begin
        case (_3116)
        0:
            _3125 = f_lane0_ck;
        1:
            _3125 = f_lane1_ck;
        default:
            _3125 = _3117;
        endcase
    end
    assign _3123 = f_lane1_out & _3117;
    assign _3122 = ~ f_lane1_out;
    assign _3120 = ~ f_lane0_out;
    assign _3121 = _3120 & _3117;
    assign _3119 = f_lane0_out & _3117;
    assign _3118 = ~ f_lane0_out;
    assign _3117 = f_pout[2:2];
    assign _3116 = _531[8:6];
    always @* begin
        case (_3116)
        0:
            _3124 = _3117;
        1:
            _3124 = f_lane0_out;
        2:
            _3124 = _3118;
        3:
            _3124 = _3119;
        4:
            _3124 = _3121;
        5:
            _3124 = f_lane1_out;
        6:
            _3124 = _3122;
        default:
            _3124 = _3123;
        endcase
    end
    assign _3115 = _533[2:2];
    assign _3126 = _3115 ? _3125 : _3124;
    always @* begin
        case (_3104)
        0:
            _3113 = f_lane0_ck;
        1:
            _3113 = f_lane1_ck;
        default:
            _3113 = _3105;
        endcase
    end
    assign _3111 = f_lane1_out & _3105;
    assign _3110 = ~ f_lane1_out;
    assign _3108 = ~ f_lane0_out;
    assign _3109 = _3108 & _3105;
    assign _3107 = f_lane0_out & _3105;
    assign _3106 = ~ f_lane0_out;
    assign _3105 = f_pout[3:3];
    assign _3104 = _531[11:9];
    always @* begin
        case (_3104)
        0:
            _3112 = _3105;
        1:
            _3112 = f_lane0_out;
        2:
            _3112 = _3106;
        3:
            _3112 = _3107;
        4:
            _3112 = _3109;
        5:
            _3112 = f_lane1_out;
        6:
            _3112 = _3110;
        default:
            _3112 = _3111;
        endcase
    end
    assign _3103 = _533[3:3];
    assign _3114 = _3103 ? _3113 : _3112;
    always @* begin
        case (_3092)
        0:
            _3101 = f_lane0_ck;
        1:
            _3101 = f_lane1_ck;
        default:
            _3101 = _3093;
        endcase
    end
    assign _3099 = f_lane1_out & _3093;
    assign _3098 = ~ f_lane1_out;
    assign _3096 = ~ f_lane0_out;
    assign _3097 = _3096 & _3093;
    assign _3095 = f_lane0_out & _3093;
    assign _3094 = ~ f_lane0_out;
    assign _3093 = f_pout[4:4];
    assign _3092 = _531[14:12];
    always @* begin
        case (_3092)
        0:
            _3100 = _3093;
        1:
            _3100 = f_lane0_out;
        2:
            _3100 = _3094;
        3:
            _3100 = _3095;
        4:
            _3100 = _3097;
        5:
            _3100 = f_lane1_out;
        6:
            _3100 = _3098;
        default:
            _3100 = _3099;
        endcase
    end
    assign _3091 = _533[4:4];
    assign _3102 = _3091 ? _3101 : _3100;
    always @* begin
        case (_3080)
        0:
            _3089 = f_lane0_ck;
        1:
            _3089 = f_lane1_ck;
        default:
            _3089 = _3081;
        endcase
    end
    assign _3087 = f_lane1_out & _3081;
    assign _3086 = ~ f_lane1_out;
    assign _3084 = ~ f_lane0_out;
    assign _3085 = _3084 & _3081;
    assign _3083 = f_lane0_out & _3081;
    assign _3082 = ~ f_lane0_out;
    assign _3081 = f_pout[5:5];
    assign _3080 = _531[17:15];
    always @* begin
        case (_3080)
        0:
            _3088 = _3081;
        1:
            _3088 = f_lane0_out;
        2:
            _3088 = _3082;
        3:
            _3088 = _3083;
        4:
            _3088 = _3085;
        5:
            _3088 = f_lane1_out;
        6:
            _3088 = _3086;
        default:
            _3088 = _3087;
        endcase
    end
    assign _3079 = _533[5:5];
    assign _3090 = _3079 ? _3089 : _3088;
    always @* begin
        case (_3068)
        0:
            _3077 = f_lane0_ck;
        1:
            _3077 = f_lane1_ck;
        default:
            _3077 = _3069;
        endcase
    end
    assign _3075 = f_lane1_out & _3069;
    assign _3074 = ~ f_lane1_out;
    assign _3072 = ~ f_lane0_out;
    assign _3073 = _3072 & _3069;
    assign _3071 = f_lane0_out & _3069;
    assign _3070 = ~ f_lane0_out;
    assign _3069 = f_pout[6:6];
    assign _3068 = _531[20:18];
    always @* begin
        case (_3068)
        0:
            _3076 = _3069;
        1:
            _3076 = f_lane0_out;
        2:
            _3076 = _3070;
        3:
            _3076 = _3071;
        4:
            _3076 = _3073;
        5:
            _3076 = f_lane1_out;
        6:
            _3076 = _3074;
        default:
            _3076 = _3075;
        endcase
    end
    assign _3067 = _533[6:6];
    assign _3078 = _3067 ? _3077 : _3076;
    assign _4520 = _2131 & _162;
    assign _162 = host_lane1_cpha;
    assign _4518 = ~ _162;
    assign _4519 = f_strobe1 ? _4518 : _3063;
    assign _4521 = _4509 ? _4520 : _4519;
    assign _4523 = _4504 ? _1589 : _4521;
    assign _163 = _4523;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3063 <= _1589;
        else
            _3063 <= _163;
    end
    assign _165 = host_lane1_cpol;
    assign f_lane1_ck = _165 ^ _3063;
    assign _4542 = _2479 & _167;
    assign _167 = host_lane0_cpha;
    assign _4540 = ~ _167;
    assign _4541 = f_strobe0 ? _4540 : _3059;
    assign _4543 = _4531 ? _4542 : _4541;
    assign _4545 = _4526 ? _1589 : _4543;
    assign _168 = _4545;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3059 <= _1589;
        else
            _3059 <= _168;
    end
    assign _170 = host_lane0_cpol;
    assign f_lane0_ck = _170 ^ _3059;
    always @* begin
        case (_3045)
        0:
            _3065 = f_lane0_ck;
        1:
            _3065 = f_lane1_ck;
        default:
            _3065 = _3049;
        endcase
    end
    assign _3055 = f_lane1_out & _3049;
    assign _3054 = ~ f_lane1_out;
    assign _3052 = ~ f_lane0_out;
    assign _3053 = _3052 & _3049;
    assign _3051 = f_lane0_out & _3049;
    assign _3050 = ~ f_lane0_out;
    assign _6981 = _6980[3:0];
    assign _6983 = { _6981,
                     _2614 };
    assign _6977 = _6976[5:0];
    assign _6979 = { _6977,
                     _3241 };
    assign _6973 = f_tx_sr[6:0];
    assign _6975 = { _6973,
                     _1589 };
    assign _6972 = f_w_tx_pin[0:0];
    assign _6976 = _6972 ? _6975 : f_tx_sr;
    assign _6971 = f_w_tx_pin[1:1];
    assign _6980 = _6971 ? _6979 : _6976;
    assign _6970 = f_w_tx_pin[2:2];
    assign _6984 = _6970 ? _6983 : _6980;
    assign _6985 = _6984 & _4492;
    assign _4488 = _4487[3:0];
    assign _4490 = { _4488,
                     _2614 };
    assign _4484 = _4483[5:0];
    assign _4486 = { _4484,
                     _3241 };
    assign _4480 = _4479[6:0];
    assign _4482 = { _4480,
                     _1589 };
    assign _4477 = 8'b00001111;
    assign _4476 = 8'b00000011;
    always @* begin
        case (_4474)
        0:
            _4479 = _2904;
        1:
            _4479 = _4476;
        2:
            _4479 = _4477;
        default:
            _4479 = _1764;
        endcase
    end
    assign _4469 = f_w_tx_pin[0:0];
    assign _4483 = _4469 ? _4482 : _4479;
    assign _4468 = f_w_tx_pin[1:1];
    assign _4487 = _4468 ? _4486 : _4483;
    assign _4467 = f_w_tx_pin[2:2];
    assign _4491 = _4467 ? _4490 : _4487;
    assign _4454 = ~ f_entry_now;
    assign f_a_tx_en = _4454 & _4459;
    assign _4492 = f_a_tx_en ? _4491 : _1766;
    assign _6968 = ~ _4492;
    assign _6964 = _671[15:8];
    assign _6962 = _1192[78:71];
    assign _6961 = _1186[78:71];
    assign _6960 = _1180[78:71];
    assign _6959 = _601[78:71];
    always @* begin
        case (f_winner)
        0:
            _6963 = _6959;
        1:
            _6963 = _6960;
        2:
            _6963 = _6961;
        default:
            _6963 = _6962;
        endcase
    end
    assign _6965 = f_entry_now ? _6964 : _6963;
    assign _6966 = _6965 & f_a_mask;
    assign _4441 = _671[7:0];
    assign _4439 = _1192[70:63];
    assign _4438 = _1186[70:63];
    assign _4437 = _1180[70:63];
    assign _4436 = _601[70:63];
    always @* begin
        case (f_winner)
        0:
            _4440 = _4436;
        1:
            _4440 = _4437;
        2:
            _4440 = _4438;
        default:
            _4440 = _4439;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4441 : _4440;
    assign _6957 = ~ f_a_mask;
    assign _6958 = f_pout & _6957;
    assign _6967 = _6958 | _6966;
    assign _6969 = _6967 & _6968;
    assign _6986 = _6969 | _6985;
    assign _4433 = _1121 == _3241;
    assign f_drive = _4433 | _1123;
    assign _4435 = f_act_en & f_drive;
    assign _6987 = _4435 ? _6986 : f_pout;
    assign _172 = host_cover_en;
    assign _174 = host_trace_en;
    assign _2714 = _174 & _172;
    assign _2715 = ~ _2714;
    assign _2710 = { gnd,
                     _184 };
    assign _2711 = _2710 < _1826;
    assign _2708 = { gnd,
                     _182 };
    assign _2709 = _2708 < _1826;
    assign _2712 = _2709 & _2711;
    assign _176 = host_crc_expect;
    assign _6950 = 32'b11111111111111111111111111111111;
    assign _4657 = 32'b11101101101110001000001100100000;
    assign _4655 = _4649[31:1];
    assign _4656 = { _1589,
                     _4655 };
    assign _4658 = _4656 ^ _4657;
    assign _4652 = _4649[31:1];
    assign _4653 = { _1589,
                     _4652 };
    assign _4645 = _4639[31:1];
    assign _4646 = { _1589,
                     _4645 };
    assign _4648 = _4646 ^ _4657;
    assign _4642 = _4639[31:1];
    assign _4643 = { _1589,
                     _4642 };
    assign _4635 = _4629[31:1];
    assign _4636 = { _1589,
                     _4635 };
    assign _4638 = _4636 ^ _4657;
    assign _4632 = _4629[31:1];
    assign _4633 = { _1589,
                     _4632 };
    assign _4625 = _4619[31:1];
    assign _4626 = { _1589,
                     _4625 };
    assign _4628 = _4626 ^ _4657;
    assign _4622 = _4619[31:1];
    assign _4623 = { _1589,
                     _4622 };
    assign _4615 = _4609[31:1];
    assign _4616 = { _1589,
                     _4615 };
    assign _4618 = _4616 ^ _4657;
    assign _4612 = _4609[31:1];
    assign _4613 = { _1589,
                     _4612 };
    assign _4605 = _4599[31:1];
    assign _4606 = { _1589,
                     _4605 };
    assign _4608 = _4606 ^ _4657;
    assign _4602 = _4599[31:1];
    assign _4603 = { _1589,
                     _4602 };
    assign _4595 = _4589[31:1];
    assign _4596 = { _1589,
                     _4595 };
    assign _4598 = _4596 ^ _4657;
    assign _4592 = _4589[31:1];
    assign _4593 = { _1589,
                     _4592 };
    assign _4585 = _4579[31:1];
    assign _4586 = { _1589,
                     _4585 };
    assign _4588 = _4586 ^ _4657;
    assign _4582 = _4579[31:1];
    assign _4583 = { _1589,
                     _4582 };
    assign _4576 = _500[127:120];
    assign _4575 = _500[119:112];
    assign _4574 = _500[111:104];
    assign _4573 = _500[103:96];
    assign _4572 = _500[95:88];
    assign _4571 = _500[87:80];
    assign _4570 = _500[79:72];
    assign _4569 = _500[71:64];
    assign _4568 = _500[63:56];
    assign _4567 = _500[55:48];
    assign _4566 = _500[47:40];
    assign _4565 = _500[39:32];
    assign _4564 = _500[31:24];
    assign _4563 = _500[23:16];
    assign _4562 = _500[15:8];
    assign _4561 = _500[7:0];
    assign _4558 = f_sw_cnt[3:0];
    assign _4560 = _4558 - _2609;
    always @* begin
        case (_4560)
        0:
            _4577 = _4561;
        1:
            _4577 = _4562;
        2:
            _4577 = _4563;
        3:
            _4577 = _4564;
        4:
            _4577 = _4565;
        5:
            _4577 = _4566;
        6:
            _4577 = _4567;
        7:
            _4577 = _4568;
        8:
            _4577 = _4569;
        9:
            _4577 = _4570;
        10:
            _4577 = _4571;
        11:
            _4577 = _4572;
        12:
            _4577 = _4573;
        13:
            _4577 = _4574;
        14:
            _4577 = _4575;
        default:
            _4577 = _4576;
        endcase
    end
    assign _4578 = { _581,
                     _4577 };
    assign _4555 = f_sw_cnt == _1604;
    assign _4556 = ~ _4555;
    assign _4660 = _4556 ? _4659 : _4553;
    assign _4553 = _4548 ? _6950 : _4551;
    assign _4661 = f_sweeping ? _4660 : _4553;
    assign _177 = _4661;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4551 <= _6950;
        else
            _4551 <= _177;
    end
    assign _4579 = _4551 ^ _4578;
    assign _4580 = _4579[0:0];
    assign _4589 = _4580 ? _4588 : _4583;
    assign _4590 = _4589[0:0];
    assign _4599 = _4590 ? _4598 : _4593;
    assign _4600 = _4599[0:0];
    assign _4609 = _4600 ? _4608 : _4603;
    assign _4610 = _4609[0:0];
    assign _4619 = _4610 ? _4618 : _4613;
    assign _4620 = _4619[0:0];
    assign _4629 = _4620 ? _4628 : _4623;
    assign _4630 = _4629[0:0];
    assign _4639 = _4630 ? _4638 : _4633;
    assign _4640 = _4639[0:0];
    assign _4649 = _4640 ? _4648 : _4643;
    assign _4650 = _4649[0:0];
    assign _4659 = _4650 ? _4658 : _4653;
    assign _6951 = _4659 ^ _6950;
    assign f_sw_match = _6951 == _176;
    assign _6953 = f_sw_last ? f_sw_match : _6949;
    assign _6955 = _6937 ? _1589 : _6953;
    assign _6944 = f_store_we | _180;
    assign _6945 = _6944 | f_spec_we;
    assign _6947 = _6945 ? _1589 : f_image_valid;
    assign _6949 = _4548 ? _1589 : _6947;
    assign _4664 = 13'b0000000000001;
    assign _4665 = f_sw_cnt + _4664;
    assign _4663 = _4548 ? _1604 : f_sw_cnt;
    assign _4666 = f_sweeping ? _4665 : _4663;
    assign _178 = _4666;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_sw_cnt <= _1604;
        else
            f_sw_cnt <= _178;
    end
    assign f_sw_last = f_sw_cnt == _1828;
    assign _6940 = f_sw_last ? _1589 : _6933;
    assign _180 = host_crc_expect_we;
    assign _6934 = _528 | _417;
    assign _6935 = _6934 | _180;
    assign _6936 = _6935 | f_spec_we;
    assign _6937 = f_sweeping & _6936;
    assign _6942 = _6937 ? _1589 : _6940;
    assign _4547 = ~ f_sweeping;
    assign _6926 = f_entry_now ? _1758 : _541;
    assign _6922 = _4682 ? _1757 : _541;
    assign _6913 = f_policy == _3162;
    assign _6915 = _6913 ? _3241 : _541;
    assign _6912 = f_policy == _1758;
    assign _6917 = _6912 ? _1757 : _6915;
    assign _6911 = f_policy == _3241;
    assign _6919 = _6911 ? _3241 : _6917;
    assign _6920 = f_viol_now ? _6919 : _541;
    assign _1723 = f_chgmask3 & f_multi_eff;
    assign _1725 = _1723 == _1766;
    assign _1716 = _1671 == _1586;
    assign _1711 = 16'b0000000000000000;
    assign _1712 = _1671 == _1711;
    assign _1713 = _1712 & _1693;
    assign _1710 = _1637 == _1667;
    assign _1714 = _1710 | _1713;
    assign _1717 = _1636 ? _1716 : _1714;
    assign _1707 = _1150[3:0];
    assign _1709 = _1707 == _2614;
    assign _1718 = _1709 | _1717;
    assign _1705 = _1671 == _1586;
    assign _1701 = _1671 == _1711;
    assign _1702 = _1701 & _1693;
    assign _1699 = _1637 == _1667;
    assign _1703 = _1699 | _1702;
    assign _1706 = _1636 ? _1705 : _1703;
    assign _1697 = _1653 == _1586;
    assign _1692 = { _1604,
                     f_adjage3 };
    assign _1693 = _1634 < _1692;
    assign _1690 = _1653 == _1711;
    assign _1694 = _1690 & _1693;
    assign _1688 = _1637 == _1650;
    assign _1695 = _1688 | _1694;
    assign _1698 = _1636 ? _1697 : _1695;
    assign _1687 = _1192[104:103];
    always @* begin
        case (_1687)
        0:
            _1719 = vdd;
        1:
            _1719 = _1698;
        2:
            _1719 = _1706;
        default:
            _1719 = _1718;
        endcase
    end
    assign _1686 = ~ _1123;
    assign _1720 = _1686 | _1719;
    assign _1679 = _1192[62:62];
    assign _1678 = _1676 == _2614;
    assign _1680 = _1678 & _1679;
    assign _1681 = _1680 & f_tx_last;
    assign _1682 = ~ _1681;
    assign _1676 = _1192[61:58];
    always @* begin
        case (_1676)
        0:
            _1683 = _1682;
        1:
            _1683 = _1006;
        2:
            _1683 = _1010;
        3:
            _1683 = _1014;
        4:
            _1683 = f_tx_empty;
        5:
            _1683 = _1018;
        6:
            _1683 = f_flag6;
        7:
            _1683 = f_match_a;
        8:
            _1683 = _1070;
        9:
            _1683 = _1073;
        10:
            _1683 = _1076;
        11:
            _1683 = _1079;
        12:
            _1683 = _1084;
        13:
            _1683 = f_flag13;
        14:
            _1683 = _1107;
        default:
            _1683 = f_flag15;
        endcase
    end
    assign _1684 = _1683 ^ _1679;
    assign _1671 = _1192[57:42];
    assign _1673 = _1671 == _1586;
    assign _1666 = 17'b00000000000000000;
    assign _1661 = _500[73:58];
    assign _1660 = _590[73:58];
    assign _1658 = f_beat == _2778;
    assign _1659 = f_in_fetch & _1658;
    assign _1662 = _1659 ? _1661 : _1660;
    assign _1663 = { gnd,
                     _1662 };
    assign _1664 = _1663 + _1646;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1667 <= _1666;
        else
            _1667 <= _1664;
    end
    assign _1668 = _1667 < _1637;
    assign _1669 = ~ _1668;
    assign _1653 = _1192[41:26];
    assign _1655 = _1653 == _1711;
    assign _1645 = 14'b00000000000000;
    assign _1646 = { _1645,
                     _1573 };
    assign _1642 = _500[57:42];
    assign _1641 = _590[57:42];
    assign _1639 = f_beat == _2778;
    assign _1640 = f_in_fetch & _1639;
    assign _1643 = _1640 ? _1642 : _1641;
    assign _1644 = { gnd,
                     _1643 };
    assign _1647 = _1644 + _1646;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1650 <= _1666;
        else
            _1650 <= _1647;
    end
    assign _1637 = { gnd,
                     _1634 };
    assign _1651 = _1637 < _1650;
    assign _1652 = ~ _1651;
    assign _1656 = _1652 | _1655;
    assign _1670 = _1656 & _1669;
    assign _1579 = _1192[25:24];
    always @* begin
        case (_1579)
        0:
            _1634 = f_clk0;
        1:
            _1634 = _634;
        2:
            _1634 = _637;
        default:
            _1634 = _637;
        endcase
    end
    assign _1636 = _1634 == _1586;
    assign _1674 = _1636 ? _1673 : _1670;
    assign _1628 = f_changed_all & f_chgmask3;
    assign _1630 = _1628 == _1766;
    assign _1631 = ~ _1630;
    assign _1627 = f_chgmask3 == _1766;
    assign _1632 = _1627 | _1631;
    assign _1621 = _1192[7:0];
    assign _1619 = _1192[15:8];
    assign _1620 = f_pins_s ^ _1619;
    assign _1622 = _1620 & _1621;
    assign _1624 = _1622 == _1766;
    assign _1625 = f_valid3 & _1624;
    assign _1633 = _1625 & _1632;
    assign _1675 = _1633 & _1674;
    assign _1685 = _1675 & _1684;
    assign _1721 = _1685 & _1720;
    assign _1722 = f_in_eval & _1721;
    assign _1726 = _1722 & _1725;
    assign f_fire3 = _1726 & _1207;
    assign _1172 = f_chgmask0 & f_multi_eff;
    assign _1174 = _1172 == _1766;
    assign _1160 = _987 == _1586;
    assign _1156 = _987 == _1711;
    assign _1157 = _1156 & _1134;
    assign _1154 = _642 == _983;
    assign _1158 = _1154 | _1157;
    assign _1161 = _640 ? _1160 : _1158;
    assign _1151 = _1150[3:0];
    assign _1153 = _1151 == _2614;
    assign _1162 = _1153 | _1161;
    assign _1146 = _987 == _1586;
    assign _1142 = _987 == _1711;
    assign _1143 = _1142 & _1134;
    assign _1140 = _642 == _983;
    assign _1144 = _1140 | _1143;
    assign _1147 = _640 ? _1146 : _1144;
    assign _1138 = _969 == _1586;
    assign _1133 = { _1604,
                     f_adjage0 };
    assign _1134 = _638 < _1133;
    assign _1128 = _969 == _1711;
    assign _1135 = _1128 & _1134;
    assign _1126 = _642 == _966;
    assign _1136 = _1126 | _1135;
    assign _1139 = _640 ? _1138 : _1136;
    assign _1125 = _601[104:103];
    always @* begin
        case (_1125)
        0:
            _1163 = vdd;
        1:
            _1163 = _1139;
        2:
            _1163 = _1147;
        default:
            _1163 = _1162;
        endcase
    end
    assign _1124 = ~ _1123;
    assign _1164 = _1124 | _1163;
    assign _995 = _601[62:62];
    assign _994 = _992 == _2614;
    assign _996 = _994 & _995;
    assign _1000 = _996 & f_tx_last;
    assign _1001 = ~ _1000;
    assign _992 = _601[61:58];
    always @* begin
        case (_992)
        0:
            _1116 = _1001;
        1:
            _1116 = _1006;
        2:
            _1116 = _1010;
        3:
            _1116 = _1014;
        4:
            _1116 = f_tx_empty;
        5:
            _1116 = _1018;
        6:
            _1116 = f_flag6;
        7:
            _1116 = f_match_a;
        8:
            _1116 = _1070;
        9:
            _1116 = _1073;
        10:
            _1116 = _1076;
        11:
            _1116 = _1079;
        12:
            _1116 = _1084;
        13:
            _1116 = f_flag13;
        14:
            _1116 = _1107;
        default:
            _1116 = f_flag15;
        endcase
    end
    assign _1117 = _1116 ^ _995;
    assign _987 = _601[57:42];
    assign _989 = _987 == _1586;
    assign _977 = _500[121:106];
    assign _976 = _599[121:106];
    assign _974 = f_beat == _2808;
    assign _975 = f_in_fetch & _974;
    assign _978 = _975 ? _977 : _976;
    assign _979 = { gnd,
                    _978 };
    assign _980 = _979 + _962;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _983 <= _1666;
        else
            _983 <= _980;
    end
    assign _984 = _983 < _642;
    assign _985 = ~ _984;
    assign _969 = _601[41:26];
    assign _971 = _969 == _1711;
    assign _962 = { _1645,
                    _961 };
    assign _652 = _500[105:90];
    assign _651 = _599[105:90];
    assign _649 = f_beat == _2808;
    assign _650 = f_in_fetch & _649;
    assign _653 = _650 ? _652 : _651;
    assign _654 = { gnd,
                    _653 };
    assign _963 = _654 + _962;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _966 <= _1666;
        else
            _966 <= _963;
    end
    assign _642 = { gnd,
                    _638 };
    assign _967 = _642 < _966;
    assign _968 = ~ _967;
    assign _972 = _968 | _971;
    assign _986 = _972 & _985;
    assign _628 = _601[25:24];
    always @* begin
        case (_628)
        0:
            _638 = f_clk0;
        1:
            _638 = _634;
        2:
            _638 = _637;
        default:
            _638 = _637;
        endcase
    end
    assign _640 = _638 == _1586;
    assign _990 = _640 ? _989 : _986;
    assign _622 = f_changed_all & f_chgmask0;
    assign _624 = _622 == _1766;
    assign _625 = ~ _624;
    assign _612 = f_chgmask0 == _1766;
    assign _626 = _612 | _625;
    assign _605 = _601[7:0];
    assign _603 = _601[15:8];
    assign _604 = f_pins_s ^ _603;
    assign _606 = _604 & _605;
    assign _608 = _606 == _1766;
    assign _589 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6896 = f_beat + _2808;
    assign _1737 = 6'b000000;
    assign _182 = host_start_loc;
    assign _4683 = _4682 ? _4680 : _1738;
    assign _184 = host_recover_loc;
    assign _4670 = _2716 ? _184 : _4669;
    assign _185 = _4670;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4669 <= _1737;
        else
            _4669 <= _185;
    end
    assign _4673 = f_policy == _1758;
    assign _4674 = _4673 ? _4669 : _1738;
    assign _4675 = f_viol_now ? _4674 : _1738;
    assign _4684 = _1728 ? _4683 : _4675;
    assign _4671 = _541 == _1758;
    assign _4685 = _4671 ? _4684 : _1738;
    assign _4686 = _2716 ? _182 : _4685;
    assign _186 = _4686;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1738 <= _1737;
        else
            _1738 <= _186;
    end
    assign _4679 = _1192[110:105];
    assign _4678 = _1186[110:105];
    assign _4677 = _1180[110:105];
    assign _4676 = _601[110:105];
    always @* begin
        case (f_winner)
        0:
            _4680 = _4676;
        1:
            _4680 = _4677;
        2:
            _4680 = _4678;
        default:
            _4680 = _4679;
        endcase
    end
    assign _4681 = _4680 == _1738;
    assign _4682 = ~ _4681;
    assign _6892 = _4682 ? _1597 : f_beat;
    assign _6887 = f_policy == _1758;
    assign _6889 = _6887 ? _1597 : f_beat;
    assign _3223 = f_changed_all & f_watch;
    assign _3225 = _3223 == _1766;
    assign _3226 = ~ _3225;
    assign _3221 = ~ _1728;
    assign _3222 = f_in_eval & _3221;
    assign f_unexp_now = _3222 & _3226;
    assign _4690 = ~ f_amb_now;
    assign _4691 = _3220 & _4690;
    assign _4693 = _4691 ? _2720 : _4689;
    assign _4694 = _1728 ? _4689 : _4693;
    assign _4689 = f_act_en ? _1589 : _3218;
    assign _4687 = _541 == _1758;
    assign _4695 = _4687 ? _4694 : _4689;
    assign _187 = _4695;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _3218 <= _1589;
        else
            _3218 <= _187;
    end
    assign _3219 = ~ _3218;
    assign _6881 = { _1604,
                     _6756 };
    assign _6877 = f_pre_fix & f_tick;
    assign _6876 = 15'b000000000000000;
    assign _6878 = { _6876,
                     _6877 };
    assign _6873 = 16'b0000000000000001;
    assign _6874 = f_clk0 + _6873;
    assign _6870 = f_clk0 == _1586;
    assign _6871 = ~ _6870;
    assign _6872 = f_tick & _6871;
    assign _6875 = _6872 ? _6874 : f_clk0;
    assign _6867 = f_ent_rst[0:0];
    assign _6868 = f_pre_fix & _6867;
    assign _6879 = _6868 ? _6878 : _6875;
    assign _6733 = _671[26:24];
    assign _6731 = _1192[93:91];
    assign _6730 = _1186[93:91];
    assign _6729 = _1180[93:91];
    assign _6728 = _601[93:91];
    assign _1518 = f_chgmask2 & f_multi_eff;
    assign _1520 = _1518 == _1766;
    assign _1511 = _1463 == _1586;
    assign _1507 = _1463 == _1711;
    assign _1508 = _1507 & _1488;
    assign _1505 = _1385 == _1459;
    assign _1509 = _1505 | _1508;
    assign _1512 = _1384 ? _1511 : _1509;
    assign _1502 = _1150[3:0];
    assign _1504 = _1502 == _2614;
    assign _1513 = _1504 | _1512;
    assign _1500 = _1463 == _1586;
    assign _1496 = _1463 == _1711;
    assign _1497 = _1496 & _1488;
    assign _1494 = _1385 == _1459;
    assign _1498 = _1494 | _1497;
    assign _1501 = _1384 ? _1500 : _1498;
    assign _1492 = _1445 == _1586;
    assign _1487 = { _1604,
                     f_adjage2 };
    assign _1488 = _1382 < _1487;
    assign _1482 = _1445 == _1711;
    assign _1489 = _1482 & _1488;
    assign _1480 = _1385 == _1442;
    assign _1490 = _1480 | _1489;
    assign _1493 = _1384 ? _1492 : _1490;
    assign _1479 = _1186[104:103];
    always @* begin
        case (_1479)
        0:
            _1514 = vdd;
        1:
            _1514 = _1493;
        2:
            _1514 = _1501;
        default:
            _1514 = _1513;
        endcase
    end
    assign _1478 = ~ _1123;
    assign _1515 = _1478 | _1514;
    assign _1471 = _1186[62:62];
    assign _1470 = _1468 == _2614;
    assign _1472 = _1470 & _1471;
    assign _1473 = _1472 & f_tx_last;
    assign _1474 = ~ _1473;
    assign _1468 = _1186[61:58];
    always @* begin
        case (_1468)
        0:
            _1475 = _1474;
        1:
            _1475 = _1006;
        2:
            _1475 = _1010;
        3:
            _1475 = _1014;
        4:
            _1475 = f_tx_empty;
        5:
            _1475 = _1018;
        6:
            _1475 = f_flag6;
        7:
            _1475 = f_match_a;
        8:
            _1475 = _1070;
        9:
            _1475 = _1073;
        10:
            _1475 = _1076;
        11:
            _1475 = _1079;
        12:
            _1475 = _1084;
        13:
            _1475 = f_flag13;
        14:
            _1475 = _1107;
        default:
            _1475 = f_flag15;
        endcase
    end
    assign _1476 = _1475 ^ _1471;
    assign _1463 = _1186[57:42];
    assign _1465 = _1463 == _1586;
    assign _1453 = _500[89:74];
    assign _1452 = _593[89:74];
    assign _1450 = f_beat == _3529;
    assign _1451 = f_in_fetch & _1450;
    assign _1454 = _1451 ? _1453 : _1452;
    assign _1455 = { gnd,
                     _1454 };
    assign _1456 = _1455 + _1438;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1459 <= _1666;
        else
            _1459 <= _1456;
    end
    assign _1460 = _1459 < _1385;
    assign _1461 = ~ _1460;
    assign _1445 = _1186[41:26];
    assign _1447 = _1445 == _1711;
    assign _1438 = { _1645,
                     _1437 };
    assign _1390 = _500[73:58];
    assign _1389 = _593[73:58];
    assign _1387 = f_beat == _3529;
    assign _1388 = f_in_fetch & _1387;
    assign _1391 = _1388 ? _1390 : _1389;
    assign _1392 = { gnd,
                     _1391 };
    assign _1439 = _1392 + _1438;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1442 <= _1666;
        else
            _1442 <= _1439;
    end
    assign _1385 = { gnd,
                     _1382 };
    assign _1443 = _1385 < _1442;
    assign _1444 = ~ _1443;
    assign _1448 = _1444 | _1447;
    assign _1462 = _1448 & _1461;
    assign _1381 = _1186[25:24];
    always @* begin
        case (_1381)
        0:
            _1382 = f_clk0;
        1:
            _1382 = _634;
        2:
            _1382 = _637;
        default:
            _1382 = _637;
        endcase
    end
    assign _1384 = _1382 == _1586;
    assign _1466 = _1384 ? _1465 : _1462;
    assign _1375 = f_changed_all & f_chgmask2;
    assign _1377 = _1375 == _1766;
    assign _1378 = ~ _1377;
    assign _1374 = f_chgmask2 == _1766;
    assign _1379 = _1374 | _1378;
    assign _1368 = _1186[7:0];
    assign _1366 = _1186[15:8];
    assign _1367 = f_pins_s ^ _1366;
    assign _1369 = _1367 & _1368;
    assign _1371 = _1369 == _1766;
    assign _1372 = f_valid2 & _1371;
    assign _1380 = _1372 & _1379;
    assign _1467 = _1380 & _1466;
    assign _1477 = _1467 & _1476;
    assign _1516 = _1477 & _1515;
    assign _1517 = f_in_eval & _1516;
    assign _1521 = _1517 & _1520;
    assign f_fire2 = _1521 & _1207;
    assign _1525 = f_fire2 ? _1758 : _3162;
    assign f_policy = _671[59:58];
    assign _1206 = f_policy == _1757;
    assign f_valid3 = _1192[111:111];
    assign _1196 = f_valid3 ? f_chgmask3 : _1766;
    assign f_valid2 = _1186[111:111];
    assign _1190 = f_valid2 ? f_chgmask2 : _1766;
    assign _1184 = f_valid1 ? f_chgmask1 : _1766;
    assign _1178 = f_valid0 ? f_chgmask0 : _1766;
    assign _1179 = f_watch | _1178;
    assign _1185 = _1179 | _1184;
    assign _1191 = _1185 | _1190;
    assign f_relevant = _1191 | _1196;
    assign _1198 = f_multi_eff & f_relevant;
    assign _1200 = _1198 == _1766;
    assign _1201 = ~ _1200;
    assign f_amb_now = f_in_eval & _1201;
    assign _1203 = ~ f_amb_now;
    assign _1207 = _1203 | _1206;
    assign _1170 = f_changed & f_chg_now;
    assign _4700 = f_changed & f_chg_now;
    assign _4701 = _1169 | _4700;
    assign _4697 = _541 == _1758;
    assign _4699 = _4697 ? _1766 : _1169;
    assign _4696 = _541 == _1757;
    assign _4702 = _4696 ? _4701 : _4699;
    assign _4704 = _2716 ? _1766 : _4702;
    assign _188 = _4704;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1169 <= _1766;
        else
            _1169 <= _188;
    end
    assign f_multi_eff = _1169 | _1170;
    assign _1361 = f_chgmask1 & f_multi_eff;
    assign _1363 = _1361 == _1766;
    assign _1354 = _1306 == _1586;
    assign _1350 = _1306 == _1711;
    assign _1351 = _1350 & _1331;
    assign _1348 = _1228 == _1302;
    assign _1352 = _1348 | _1351;
    assign _1355 = _1227 ? _1354 : _1352;
    assign _1148 = 16'b1010110011100001;
    assign _4709 = _1150[10:10];
    assign _4708 = _1150[12:12];
    assign _4710 = _4708 ^ _4709;
    assign _4707 = _1150[13:13];
    assign _4711 = _4707 ^ _4710;
    assign _4706 = _1150[15:15];
    assign _4712 = _4706 ^ _4711;
    assign _4705 = _1150[14:0];
    assign _4713 = { _4705,
                     _4712 };
    assign _189 = _4713;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1150 <= _1148;
        else
            _1150 <= _189;
    end
    assign _1345 = _1150[3:0];
    assign _1347 = _1345 == _2614;
    assign _1356 = _1347 | _1355;
    assign _1343 = _1306 == _1586;
    assign _1339 = _1306 == _1711;
    assign _1340 = _1339 & _1331;
    assign _1337 = _1228 == _1302;
    assign _1341 = _1337 | _1340;
    assign _1344 = _1227 ? _1343 : _1341;
    assign _1335 = _1288 == _1586;
    assign _1330 = { _1604,
                     f_adjage1 };
    assign _1331 = _1225 < _1330;
    assign _1325 = _1288 == _1711;
    assign _1332 = _1325 & _1331;
    assign _1323 = _1228 == _1285;
    assign _1333 = _1323 | _1332;
    assign _1336 = _1227 ? _1335 : _1333;
    assign _1322 = _1180[104:103];
    always @* begin
        case (_1322)
        0:
            _1357 = vdd;
        1:
            _1357 = _1336;
        2:
            _1357 = _1344;
        default:
            _1357 = _1356;
        endcase
    end
    assign _191 = host_role;
    assign _4714 = _2716 ? _191 : _1121;
    assign _192 = _4714;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1121 <= _3241;
        else
            _1121 <= _192;
    end
    assign _1123 = _1121 == _1758;
    assign _1321 = ~ _1123;
    assign _1358 = _1321 | _1357;
    assign _194 = host_match_b;
    assign _1111 = f_rx_sr ^ _194;
    assign _1112 = _1111 & _212;
    assign _1114 = _1112 == _1766;
    assign _4718 = _2866 ? _2720 : _4716;
    assign _4716 = _2832 ? _2720 : _1110;
    assign _4719 = _2048 ? _4718 : _4716;
    assign _4721 = _2094 ? _1589 : _4719;
    assign _4723 = _2817 ? _1589 : _4721;
    assign _195 = _4723;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1110 <= _1589;
        else
            _1110 <= _195;
    end
    assign f_flag15 = _216 ? _1114 : _1110;
    assign _5221 = _4742[7:0];
    assign _5222 = _5221 == _5020;
    assign _5187 = _4742[7:0];
    assign _5188 = _5187 + _5020;
    assign _5189 = { _1766,
                     _5188 };
    assign _5183 = 16'b1010000000000001;
    assign _5181 = _5175[15:1];
    assign _5182 = { _1589,
                     _5181 };
    assign _5184 = _5182 ^ _5183;
    assign _5178 = _5175[15:1];
    assign _5179 = { _1589,
                     _5178 };
    assign _5171 = _5165[15:1];
    assign _5172 = { _1589,
                     _5171 };
    assign _5174 = _5172 ^ _5183;
    assign _5168 = _5165[15:1];
    assign _5169 = { _1589,
                     _5168 };
    assign _5161 = _5155[15:1];
    assign _5162 = { _1589,
                     _5161 };
    assign _5164 = _5162 ^ _5183;
    assign _5158 = _5155[15:1];
    assign _5159 = { _1589,
                     _5158 };
    assign _5151 = _5145[15:1];
    assign _5152 = { _1589,
                     _5151 };
    assign _5154 = _5152 ^ _5183;
    assign _5148 = _5145[15:1];
    assign _5149 = { _1589,
                     _5148 };
    assign _5141 = _5135[15:1];
    assign _5142 = { _1589,
                     _5141 };
    assign _5144 = _5142 ^ _5183;
    assign _5138 = _5135[15:1];
    assign _5139 = { _1589,
                     _5138 };
    assign _5131 = _5125[15:1];
    assign _5132 = { _1589,
                     _5131 };
    assign _5134 = _5132 ^ _5183;
    assign _5128 = _5125[15:1];
    assign _5129 = { _1589,
                     _5128 };
    assign _5121 = _5115[15:1];
    assign _5122 = { _1589,
                     _5121 };
    assign _5124 = _5122 ^ _5183;
    assign _5118 = _5115[15:1];
    assign _5119 = { _1589,
                     _5118 };
    assign _5111 = _5105[15:1];
    assign _5112 = { _1589,
                     _5111 };
    assign _5114 = _5112 ^ _5183;
    assign _5108 = _5105[15:1];
    assign _5109 = { _1589,
                     _5108 };
    assign _5104 = { _1766,
                     _5020 };
    assign _5105 = _4742 ^ _5104;
    assign _5106 = _5105[0:0];
    assign _5115 = _5106 ? _5114 : _5109;
    assign _5116 = _5115[0:0];
    assign _5125 = _5116 ? _5124 : _5119;
    assign _5126 = _5125[0:0];
    assign _5135 = _5126 ? _5134 : _5129;
    assign _5136 = _5135[0:0];
    assign _5145 = _5136 ? _5144 : _5139;
    assign _5146 = _5145[0:0];
    assign _5155 = _5146 ? _5154 : _5149;
    assign _5156 = _5155[0:0];
    assign _5165 = _5156 ? _5164 : _5159;
    assign _5166 = _5165[0:0];
    assign _5175 = _5166 ? _5174 : _5169;
    assign _5176 = _5175[0:0];
    assign _5185 = _5176 ? _5184 : _5179;
    assign _5099 = 8'b00000111;
    assign _5096 = _5091[6:0];
    assign _5098 = { _5096,
                     _1589 };
    assign _5100 = _5098 ^ _5099;
    assign _5093 = _5091[6:0];
    assign _5095 = { _5093,
                     _1589 };
    assign _5086 = _5081[6:0];
    assign _5088 = { _5086,
                     _1589 };
    assign _5090 = _5088 ^ _5099;
    assign _5083 = _5081[6:0];
    assign _5085 = { _5083,
                     _1589 };
    assign _5076 = _5071[6:0];
    assign _5078 = { _5076,
                     _1589 };
    assign _5080 = _5078 ^ _5099;
    assign _5073 = _5071[6:0];
    assign _5075 = { _5073,
                     _1589 };
    assign _5066 = _5061[6:0];
    assign _5068 = { _5066,
                     _1589 };
    assign _5070 = _5068 ^ _5099;
    assign _5063 = _5061[6:0];
    assign _5065 = { _5063,
                     _1589 };
    assign _5056 = _5051[6:0];
    assign _5058 = { _5056,
                     _1589 };
    assign _5060 = _5058 ^ _5099;
    assign _5053 = _5051[6:0];
    assign _5055 = { _5053,
                     _1589 };
    assign _5046 = _5041[6:0];
    assign _5048 = { _5046,
                     _1589 };
    assign _5050 = _5048 ^ _5099;
    assign _5043 = _5041[6:0];
    assign _5045 = { _5043,
                     _1589 };
    assign _5036 = _5031[6:0];
    assign _5038 = { _5036,
                     _1589 };
    assign _5040 = _5038 ^ _5099;
    assign _5033 = _5031[6:0];
    assign _5035 = { _5033,
                     _1589 };
    assign _5026 = _5021[6:0];
    assign _5028 = { _5026,
                     _1589 };
    assign _5030 = _5028 ^ _5099;
    assign _5023 = _5021[6:0];
    assign _5025 = { _5023,
                     _1589 };
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5019 <= _1766;
        else
            _5019 <= _5016;
    end
    assign _4745 = _201[2:2];
    assign _5020 = _4745 ? _5019 : f_eng_d;
    assign _4744 = _4742[7:0];
    assign _5021 = _4744 ^ _5020;
    assign _5022 = _5021[7:7];
    assign _5031 = _5022 ? _5030 : _5025;
    assign _5032 = _5031[7:7];
    assign _5041 = _5032 ? _5040 : _5035;
    assign _5042 = _5041[7:7];
    assign _5051 = _5042 ? _5050 : _5045;
    assign _5052 = _5051[7:7];
    assign _5061 = _5052 ? _5060 : _5055;
    assign _5062 = _5061[7:7];
    assign _5071 = _5062 ? _5070 : _5065;
    assign _5072 = _5071[7:7];
    assign _5081 = _5072 ? _5080 : _5075;
    assign _5082 = _5081[7:7];
    assign _5091 = _5082 ? _5090 : _5085;
    assign _5092 = _5091[7:7];
    assign _5101 = _5092 ? _5100 : _5095;
    assign _5102 = { _1766,
                     _5101 };
    assign _4738 = _4724 == _1758;
    assign _4741 = _4738 ? _1586 : _1711;
    assign _5193 = _4724 == _3241;
    assign _5195 = _5193 ? _1711 : _4741;
    assign _5191 = _4733 ? _5190 : _2727;
    assign _5196 = _4727 ? _5195 : _5191;
    assign _196 = _5196;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2727 <= _1711;
        else
            _2727 <= _196;
    end
    assign _5212 = _4733 ? _1589 : _4736;
    assign _5208 = f_w_rx_pin[2:2];
    assign _5206 = f_w_rx_op == _3241;
    assign _5207 = _1728 & _5206;
    assign _5209 = _5207 & _5208;
    assign _5204 = _5203 | _290;
    assign _5210 = _5204 | _5209;
    assign _5214 = _5210 ? _2720 : _5212;
    assign _5216 = _4727 ? _1589 : _5214;
    assign _197 = _5216;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4736 <= _1589;
        else
            _4736 <= _197;
    end
    assign _4742 = _4736 ? _4741 : _2727;
    always @* begin
        case (_4724)
        0:
            _5190 = _4742;
        1:
            _5190 = _5102;
        2:
            _5190 = _5185;
        default:
            _5190 = _5189;
        endcase
    end
    assign _5220 = _5190 == _1711;
    assign _5218 = _4724 == _3162;
    assign _5223 = _5218 ? _5222 : _5220;
    assign _4729 = f_act_en & _3428;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4732 <= _1589;
        else
            _4732 <= _4729;
    end
    assign _4728 = _201[2:2];
    assign _4733 = _4728 ? _4732 : f_eng_push;
    assign _5224 = _4733 ? _5223 : _1106;
    assign _4724 = _201[1:0];
    assign _4726 = _4724 == _3241;
    assign _4727 = _2716 | _4726;
    assign _5226 = _4727 ? _1589 : _5224;
    assign _198 = _5226;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1106 <= _1589;
        else
            _1106 <= _198;
    end
    assign _5240 = _5238 ? _2720 : _1103;
    assign _5241 = _2057 ? _5240 : _1103;
    assign _5242 = _2866 ? _1103 : _5241;
    assign _5243 = _2048 ? _5242 : _1103;
    assign _5245 = _2094 ? _1589 : _5243;
    assign _5247 = _2817 ? _1589 : _5245;
    assign _199 = _5247;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1103 <= _1589;
        else
            _1103 <= _199;
    end
    assign _201 = host_crc_cfg;
    assign _1097 = _201[1:0];
    assign _1099 = _1097 == _3241;
    assign _1100 = ~ _1099;
    assign _1107 = _1100 ? _1106 : _1103;
    assign _5248 = _2981 ? _4803 : f_prev_rx;
    assign _5250 = _2716 ? _1766 : _5248;
    assign _202 = _5250;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_prev_rx <= _1766;
        else
            f_prev_rx <= _202;
    end
    assign _1091 = ~ f_prev_rx;
    assign _1092 = f_rx_sr ^ _1091;
    assign _1093 = _1092 & _212;
    assign _1095 = _1093 == _1766;
    assign _5295 = 32'b11000111000001001101110101111011;
    assign _5296 = g_crc_0 == _5295;
    assign _5290 = g_crc_0[31:16];
    assign _5291 = _5290 ^ _364;
    assign _5292 = _5291 & _362;
    assign _5294 = _5292 == _1711;
    assign _5297 = _360 ? _5296 : _5294;
    assign _5265 = _2857 == _5264;
    assign _5266 = ~ _5265;
    assign _5268 = _5259 ? _5267 : g_crc_bad;
    assign _5269 = _2057 ? _5268 : g_crc_bad;
    assign _5270 = _2866 ? g_crc_bad : _5269;
    assign _5271 = _2048 ? _5270 : g_crc_bad;
    assign _5273 = _2094 ? _1589 : _5271;
    assign _203 = _5273;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_crc_bad <= _1589;
        else
            g_crc_bad <= _203;
    end
    assign _5267 = g_crc_bad | _5266;
    assign _5284 = ~ _5267;
    assign _5282 = 6'b000001;
    assign _5283 = g_left == _5282;
    assign _5285 = _5283 ? _5284 : _1087;
    assign _5286 = _5259 ? _5285 : _1087;
    assign _5287 = _2057 ? _5286 : _1087;
    assign _5288 = _2866 ? _1087 : _5287;
    assign _5289 = _2048 ? _5288 : _1087;
    assign _5277 = ~ _2817;
    assign _5275 = ~ _2094;
    assign _5274 = g_rx_push & _378;
    assign _5276 = _5274 & _5275;
    assign _5278 = _5276 & _5277;
    assign _204 = _5278;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_resid_chk <= _1589;
        else
            g_resid_chk <= _204;
    end
    assign _5298 = g_resid_chk ? _5297 : _5289;
    assign _5300 = _2094 ? _1589 : _5298;
    assign _5302 = _2817 ? _1589 : _5300;
    assign _205 = _5302;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1087 <= _1589;
        else
            _1087 <= _205;
    end
    assign f_flag13 = _216 ? _1095 : _1087;
    assign _5306 = _2807 ? _2720 : _5304;
    assign _5304 = _2773 ? _2720 : _1079;
    assign _5307 = _2396 ? _5306 : _5304;
    assign _5309 = _2442 ? _1589 : _5307;
    assign _5311 = _2758 ? _1589 : _5309;
    assign _206 = _5311;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1079 <= _1589;
        else
            _1079 <= _206;
    end
    assign _5325 = _5323 ? _2720 : _1076;
    assign _5326 = _2405 ? _5325 : _1076;
    assign _5327 = _2807 ? _1076 : _5326;
    assign _5328 = _2396 ? _5327 : _1076;
    assign _5330 = _2442 ? _1589 : _5328;
    assign _5332 = _2758 ? _1589 : _5330;
    assign _207 = _5332;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1076 <= _1589;
        else
            _1076 <= _207;
    end
    assign _5378 = g_crc == _5295;
    assign _5372 = g_crc[31:16];
    assign _5373 = _5372 ^ _441;
    assign _5374 = _5373 & _439;
    assign _5376 = _5374 == _1711;
    assign _5379 = _437 ? _5378 : _5376;
    assign _5347 = _2798 == _5346;
    assign _5348 = ~ _5347;
    assign _5350 = _5341 ? _5349 : g_crc_bad_0;
    assign _5351 = _2405 ? _5350 : g_crc_bad_0;
    assign _5352 = _2807 ? g_crc_bad_0 : _5351;
    assign _5353 = _2396 ? _5352 : g_crc_bad_0;
    assign _5355 = _2442 ? _1589 : _5353;
    assign _208 = _5355;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_crc_bad_0 <= _1589;
        else
            g_crc_bad_0 <= _208;
    end
    assign _5349 = g_crc_bad_0 | _5348;
    assign _5366 = ~ _5349;
    assign _5365 = g_left_0 == _5282;
    assign _5367 = _5365 ? _5366 : _1073;
    assign _5368 = _5341 ? _5367 : _1073;
    assign _5369 = _2405 ? _5368 : _1073;
    assign _5370 = _2807 ? _1073 : _5369;
    assign _5371 = _2396 ? _5370 : _1073;
    assign _5359 = ~ _2758;
    assign _5357 = ~ _2442;
    assign _5356 = g_rx_push_0 & _457;
    assign _5358 = _5356 & _5357;
    assign _5360 = _5358 & _5359;
    assign _209 = _5360;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_resid_chk_0 <= _1589;
        else
            g_resid_chk_0 <= _209;
    end
    assign _5380 = g_resid_chk_0 ? _5379 : _5371;
    assign _5382 = _2442 ? _1589 : _5380;
    assign _5384 = _2758 ? _1589 : _5382;
    assign _210 = _5384;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1073 <= _1589;
        else
            _1073 <= _210;
    end
    assign _212 = host_match_mask;
    assign _1061 = 8'b11111110;
    assign _1062 = _216 ? _212 : _1061;
    assign _214 = host_match_addr;
    assign _1057 = _214[6:0];
    assign _1058 = { _1057,
                     gnd };
    assign _216 = host_match8;
    assign _1059 = _216 ? _214 : _1058;
    assign _1060 = f_rx_sr ^ _1059;
    assign _1063 = _1060 & _1062;
    assign f_match_a = _1063 == _1766;
    assign _1053 = _1039[7:7];
    assign _1051 = _1039[6:6];
    assign _1049 = _1039[5:5];
    assign _1047 = _1039[4:4];
    assign _1045 = _1039[3:3];
    assign _1043 = _1039[2:2];
    assign _1041 = _1039[1:1];
    assign _5399 = f_w_rx_op == _1758;
    assign _5397 = f_w_rx_op == _1757;
    assign _5400 = _5397 | _5399;
    assign _5401 = _1728 & _5400;
    assign _5448 = _5401 ? _5447 : _1766;
    assign _5450 = _5395 ? _1766 : _5448;
    assign _217 = _5450;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1039 <= _1766;
        else
            _1039 <= _217;
    end
    assign _1040 = _1039[0:0];
    assign _1042 = _1040 ^ _1041;
    assign _1044 = _1042 ^ _1043;
    assign _1046 = _1044 ^ _1045;
    assign _1048 = _1046 ^ _1047;
    assign _1050 = _1048 ^ _1049;
    assign _1052 = _1050 ^ _1051;
    assign _1054 = _1052 ^ _1053;
    assign _5391 = f_w_rx_pin[1:1];
    assign _5390 = f_w_rx_op == _3162;
    assign _5392 = _5390 & _5391;
    assign _5387 = f_w_rx_pin[2:2];
    assign _5386 = f_w_rx_op == _3241;
    assign _5388 = _5386 & _5387;
    assign _5393 = _5388 | _5392;
    assign _5394 = _1728 & _5393;
    assign _5395 = _2716 | _5394;
    assign _5452 = _5395 ? _1589 : _1055;
    assign _218 = _5452;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1036 <= _1589;
        else
            _1036 <= _218;
    end
    assign _1055 = _1036 ^ _1054;
    assign _1032 = f_rx_sr[7:7];
    assign _1030 = f_rx_sr[6:6];
    assign _1028 = f_rx_sr[5:5];
    assign _1026 = f_rx_sr[4:4];
    assign _1024 = f_rx_sr[3:3];
    assign _1022 = f_rx_sr[2:2];
    assign _1020 = f_rx_sr[1:1];
    assign _1019 = f_rx_sr[0:0];
    assign _1021 = _1019 ^ _1020;
    assign _1023 = _1021 ^ _1022;
    assign _1025 = _1023 ^ _1024;
    assign _1027 = _1025 ^ _1026;
    assign _1029 = _1027 ^ _1028;
    assign _1031 = _1029 ^ _1030;
    assign _1033 = _1031 ^ _1032;
    assign _220 = host_par_run;
    assign f_flag6 = _220 ? _1055 : _1033;
    assign _5490 = f_rx_used + _5282;
    assign _5488 = f_rx_used - _5282;
    assign _5491 = _4216 ? _5490 : _5488;
    assign _5484 = f_rx_rc - _5282;
    assign _5485 = _4230 ? _5484 : f_rx_rc;
    assign _5480 = ~ _290;
    assign _5474 = ~ f_eng_push;
    assign _5475 = _5203 & _5474;
    assign _5463 = _5203 & f_eng_push;
    assign _5462 = _5461 | _5203;
    assign _5464 = _2991 ? _5463 : _5462;
    assign _5457 = ~ _2991;
    assign _5458 = _5457 & _5203;
    assign _5465 = f_eng_wait ? _5464 : _5458;
    assign _5454 = ~ f_eng_push;
    assign _5453 = ~ f_eng_wait;
    assign _5455 = _5453 & _5454;
    assign _5456 = _290 | _5455;
    assign _5467 = _5456 ? _1589 : _5465;
    assign _221 = _5467;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5461 <= _1589;
        else
            _5461 <= _221;
    end
    assign _5476 = _5461 | _5475;
    assign _5473 = f_eng_wait & _2991;
    assign _5477 = _5473 & _5476;
    assign _5470 = ~ f_eng_push;
    assign _5471 = _5470 | _2991;
    assign _5199 = f_w_rx_pin[1:1];
    assign _5197 = ~ f_entry_now;
    assign _5198 = _2964 & _5197;
    assign _5200 = _5198 & _5199;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5203 <= _1589;
        else
            _5203 <= _5200;
    end
    assign _5468 = ~ f_eng_wait;
    assign _5469 = _5468 & _5203;
    assign _5472 = _5469 & _5471;
    assign _5478 = _5472 | _5477;
    assign _222 = _5478;
    assign _5481 = _222 & _5480;
    assign _5479 = ~ _288;
    assign _5482 = _5479 | _5481;
    assign _5493 = _5482 ? _5492 : _5485;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5496 <= _1737;
        else
            _5496 <= _5493;
    end
    assign f_rx_rc = _5496;
    assign _4212 = f_rx_rc == _1737;
    assign _4229 = ~ _4212;
    assign _225 = host_rx_pop;
    assign _4230 = _225 & _4229;
    assign _4215 = ~ _290;
    assign _4213 = ~ _1018;
    assign _5503 = ~ _5502;
    assign _5499 = f_eng_wait | f_eng_push;
    assign _5497 = _2911 | _2914;
    assign _5498 = _2879 | _5497;
    assign _5500 = _5498 | _5499;
    assign _5504 = _5500 & _5503;
    assign f_rx_push = _5504;
    assign _4214 = f_rx_push & _4213;
    assign _4216 = _4214 & _4215;
    assign _5486 = _4216 ^ _4230;
    assign _5492 = _5486 ? _5491 : f_rx_used;
    assign _5505 = _290 ? _5485 : _5492;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5508 <= _1737;
        else
            _5508 <= _5505;
    end
    assign f_rx_used = _5508;
    assign _1018 = f_rx_used == _3157;
    assign _1014 = f_rx_sr[0:0];
    assign _5528 = f_tx_sr[7:1];
    assign _5529 = { vdd,
                     _5528 };
    assign _5524 = f_tx_sr[7:4];
    assign _5525 = { _2538,
                     _5524 };
    assign _5521 = f_tx_sr[7:2];
    assign _5522 = { _3162,
                     _5521 };
    assign _5518 = f_tx_sr[7:1];
    assign _5519 = { vdd,
                     _5518 };
    assign _4473 = f_w_rx_pin[1:0];
    assign _4471 = f_w_rx_op == _3241;
    assign _4474 = _4471 ? _4473 : _3241;
    always @* begin
        case (_4474)
        0:
            _5527 = _5519;
        1:
            _5527 = _5522;
        2:
            _5527 = _5525;
        default:
            _5527 = _1764;
        endcase
    end
    assign _5530 = f_entry_now ? _5529 : _5527;
    assign _5516 = _5016[7:7];
    assign _5515 = _5016[6:6];
    assign _5514 = _5016[5:5];
    assign _5513 = _5016[4:4];
    assign _5512 = _5016[3:3];
    assign _5511 = _5016[2:2];
    assign _5510 = _5016[1:1];
    assign _5509 = _5016[0:0];
    assign _5517 = { _5509,
                     _5510,
                     _5511,
                     _5512,
                     _5513,
                     _5514,
                     _5515,
                     _5516 };
    assign _5016 = f_tx_empty ? _1764 : _5014;
    always @* begin
        case (f_a_tx_op)
        0:
            _5531 = f_tx_sr;
        1:
            _5531 = _5016;
        2:
            _5531 = _5517;
        default:
            _5531 = _5530;
        endcase
    end
    assign _5532 = f_act_en ? _5531 : f_tx_sr;
    assign _228 = _5532;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tx_sr <= _1766;
        else
            f_tx_sr <= _228;
    end
    assign _1010 = f_tx_sr[0:0];
    assign _230 = host_cnt_b;
    assign _5543 = _1004 + _2904;
    assign _232 = host_cnt_a;
    assign _234 = host_cnt_updown;
    assign _5544 = _234 ? _5543 : _232;
    assign _5541 = _1004 - _2904;
    assign _5538 = _671[30:29];
    assign _5536 = _1192[99:98];
    assign _5535 = _1186[99:98];
    assign _5534 = _1180[99:98];
    assign _5533 = _601[99:98];
    always @* begin
        case (f_winner)
        0:
            _5537 = _5533;
        1:
            _5537 = _5534;
        2:
            _5537 = _5535;
        default:
            _5537 = _5536;
        endcase
    end
    assign _5539 = f_entry_now ? _5538 : _5537;
    always @* begin
        case (_5539)
        0:
            _5545 = _1004;
        1:
            _5545 = _5541;
        2:
            _5545 = _5544;
        default:
            _5545 = _230;
        endcase
    end
    assign _5546 = f_act_en ? _5545 : _1004;
    assign _235 = _5546;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1004 <= _1766;
        else
            _1004 <= _235;
    end
    assign _1006 = _1004 == _1766;
    assign f_tx_head_mark = _5013[8:8];
    assign _6712 = _486 + _5282;
    assign _6710 = _486 - _5282;
    assign _6713 = _4819 ? _6712 : _6710;
    assign _2881 = _486 == _3157;
    assign _4818 = ~ _2881;
    assign _4815 = ~ _484;
    assign _237 = host_tx_push;
    assign _4816 = _237 & _4815;
    assign _2877 = _464 & _480;
    assign _2878 = ~ _2877;
    assign _2492 = ~ g_rx_push_0;
    assign _2486 = g_bitpos_0 + _2808;
    assign _2481 = ~ _2404;
    assign g_tx_bit = _2471 & _2479;
    assign _2482 = g_tx_bit & _2481;
    assign _2483 = _2482 & g_data_left_0;
    assign _2484 = _2434 | _2483;
    assign _2487 = _2484 ? _2486 : g_bitpos_0;
    assign _2489 = _2487 == _1597;
    assign _2490 = ~ _2489;
    assign _2452 = ~ _437;
    assign _2451 = _2450 & _480;
    assign _2453 = _2451 & _2452;
    assign _2491 = _2453 & _2490;
    assign _2493 = _2491 & _2492;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2496 <= _1589;
        else
            _2496 <= _2493;
    end
    assign _2443 = _2442 & _437;
    assign _2444 = ~ _2443;
    assign _2439 = g_bitpos_0 == _3523;
    assign _2430 = g_cnt_0[5:0];
    assign _2431 = _2430 < _427;
    assign _2432 = ~ _2431;
    assign _2426 = g_cnt_0[15:6];
    assign _2428 = _2426 == _1601;
    assign _2429 = ~ _2428;
    assign _2433 = _2429 | _2432;
    assign _2410 = ~ g_hunt_0;
    assign _6699 = ~ _2202;
    assign _6700 = _480 & _6699;
    assign _6701 = _6700 | _2455;
    assign _6704 = _6701 ? _1757 : _1758;
    assign _6692 = ~ _2479;
    assign _6693 = _2471 & _6692;
    assign _6694 = _1070 | _6693;
    assign _6695 = _6694 | _6684;
    assign _6697 = _6695 ? _1758 : _6691;
    assign _6678 = g_run_0 + _2808;
    assign _6675 = g_run_0 + _2808;
    assign _6671 = vdd == g_last;
    assign _6669 = g_run_0 == _1597;
    assign _6670 = ~ _6669;
    assign _6672 = _6670 & _6671;
    assign _6676 = _6672 ? _6675 : _2808;
    assign _6667 = _467 == _1758;
    assign _6679 = _6667 ? _6678 : _6676;
    assign _6680 = _6679 == _241;
    assign _6661 = g_run_0 + _2808;
    assign _6657 = gnd == g_last;
    assign _6655 = g_run_0 == _1597;
    assign _6656 = ~ _6655;
    assign _6658 = _6656 & _6657;
    assign _6662 = _6658 ? _6661 : _2808;
    assign _6653 = _467 == _1758;
    assign _6664 = _6653 ? _1597 : _6662;
    assign _6665 = _6664 == _241;
    assign _6681 = _2798 ? _6680 : _6665;
    assign _6682 = _2399 & _6681;
    assign _6683 = ~ _6682;
    assign _6649 = g_left_0 == _5282;
    assign _6647 = g_left_0 == _1737;
    assign _6650 = _5341 ? _6649 : _6647;
    assign _6642 = g_cnt_0 + _6873;
    assign _6643 = _6642 == _2423;
    assign _6640 = g_cnt_0 == _2423;
    assign _6644 = _2425 ? _6643 : _6640;
    assign _6638 = ~ _2807;
    assign _6636 = ~ g_hunt_0;
    assign _6637 = _2396 & _6636;
    assign _6639 = _6637 & _6638;
    assign _6645 = _6639 & _6644;
    assign _6651 = _6645 & _6650;
    assign _6684 = _6651 & _6683;
    assign _6686 = _6684 ? _3162 : _6635;
    assign _6688 = _2807 ? _3241 : _6686;
    assign _6632 = _2479 ? _6630 : _3162;
    assign _6626 = _2232 & _2221;
    assign _6628 = _6626 ? _1758 : g_mode_0;
    assign _6630 = _2457 ? _1758 : _6628;
    assign _6633 = _2471 ? _6632 : _6630;
    assign _5577 = _2479 ? _5576 : _5549;
    assign _5578 = _2471 ? _5577 : _5549;
    assign _238 = _5578;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5549 <= _1589;
        else
            _5549 <= _238;
    end
    assign _5590 = ~ _5576;
    assign _5588 = ~ f_lane0_out;
    assign _5589 = _5576 ? f_lane0_out : _5588;
    always @* begin
        case (_474)
        0:
            _5591 = _5576;
        1:
            _5591 = _5589;
        2:
            _5591 = _5590;
        default:
            _5591 = _5576;
        endcase
    end
    assign _5592 = _2479 ? _5591 : _2720;
    assign _5593 = _2471 ? _5592 : f_lane0_out;
    assign _5585 = ~ _2470;
    assign _5582 = _474 == _1758;
    assign _5579 = ~ _480;
    assign _5580 = _2199 & _5579;
    assign _5583 = _5580 & _5582;
    assign _5584 = _5583 & _2395;
    assign _5586 = _5584 & _5585;
    assign _5594 = _5586 ? _5549 : _5593;
    assign _5596 = _2773 ? _2720 : _5594;
    assign _5598 = _2450 ? _2720 : _5596;
    assign _5600 = _2442 ? _2720 : _5598;
    assign _5602 = _2758 ? _2720 : _5600;
    assign _239 = _5602;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _239;
    end
    assign _2771 = _2214 == f_lane0_out;
    assign _2772 = ~ _2771;
    assign _2362 = _2356 == _1711;
    assign _2359 = _2275 == _2356;
    assign _2350 = _453[15:2];
    assign _2351 = { _3241,
                     _2350 };
    assign _2347 = _453[15:1];
    assign _2348 = { _1589,
                     _2347 };
    assign _2352 = _2348 + _2351;
    assign _2344 = _453[15:1];
    assign _2345 = { _1589,
                     _2344 };
    assign _2342 = _480 & _2223;
    assign _2353 = _2342 ? _2352 : _2345;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2356 <= _1711;
        else
            _2356 <= _2353;
    end
    assign _2357 = g_ph_0 == _2356;
    assign _2341 = ~ _2340;
    assign _2358 = _2341 & _2357;
    assign _2360 = _2334 ? _2359 : _2358;
    assign _2363 = _2235 ? _2362 : _2360;
    assign _6614 = ~ _2314;
    assign _6612 = ~ _2787;
    assign _6610 = ~ _2202;
    assign _6611 = _2223 & _6610;
    assign _6613 = _6611 & _6612;
    assign _6615 = _6613 & _6614;
    assign _6608 = ~ _5322;
    assign _6609 = g_hunt_0 & _6608;
    assign _6616 = _6609 & _6615;
    assign _6617 = _2405 ? _6616 : _6607;
    assign _2805 = _2798 == _2804;
    assign _2806 = ~ _2805;
    assign _241 = host_lane0_stuff_len;
    assign _6599 = g_run_0 + _2808;
    assign _6600 = _2798 ? _6599 : _1597;
    assign _6595 = g_run_0 + _2808;
    assign _6591 = _2798 == g_last;
    assign _6589 = g_run_0 == _1597;
    assign _6590 = ~ _6589;
    assign _6592 = _6590 & _6591;
    assign _6596 = _6592 ? _6595 : _2808;
    assign _6587 = _467 == _1758;
    assign _6601 = _6587 ? _6600 : _6596;
    assign _6602 = _2807 ? _6585 : _6601;
    assign _6581 = g_run_0 + _2808;
    assign _6582 = _5576 ? _6581 : _1597;
    assign _6577 = g_run_0 + _2808;
    assign _5605 = _2807 ? _5604 : _2798;
    assign _5603 = _2479 ? _5576 : g_last;
    assign _5604 = _2471 ? _5603 : g_last;
    assign _5606 = _2396 ? _5605 : _5604;
    assign _5608 = _2442 ? _2720 : _5606;
    assign _242 = _5608;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_last <= vdd;
        else
            g_last <= _242;
    end
    assign _2803 = ~ g_last;
    assign _2800 = _467 == _1757;
    assign _2804 = _2800 ? _2803 : gnd;
    assign _5573 = _5565[7:7];
    assign _5572 = _5565[6:6];
    assign _5571 = _5565[5:5];
    assign _5570 = _5565[4:4];
    assign _5569 = _5565[3:3];
    assign _5568 = _5565[2:2];
    assign _5567 = _5565[1:1];
    assign _5563 = _5555[7:7];
    assign _5562 = _5555[6:6];
    assign _5561 = _5555[5:5];
    assign _5560 = _5555[4:4];
    assign _5559 = _5555[3:3];
    assign _5558 = _5555[2:2];
    assign _5557 = _5555[1:1];
    assign _5556 = _5555[0:0];
    assign _5564 = { _5556,
                     _5557,
                     _5558,
                     _5559,
                     _5560,
                     _5561,
                     _5562,
                     _5563 };
    assign _5565 = _258 ? _5555 : _5564;
    assign _5566 = _5565[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5574 = _5566;
        1:
            _5574 = _5567;
        2:
            _5574 = _5568;
        3:
            _5574 = _5569;
        4:
            _5574 = _5570;
        5:
            _5574 = _5571;
        6:
            _5574 = _5572;
        default:
            _5574 = _5573;
        endcase
    end
    assign _244 = host_lane0_crc_inv;
    assign _246 = host_lane0_init;
    assign _5644 = g_crc[30:0];
    assign _5646 = { _5644,
                     _1589 };
    assign _5637 = g_crc[31:31];
    assign _5638 = _2798 ^ _5637;
    assign _5640 = _5638 ? _248 : _3235;
    assign _5634 = g_crc[30:0];
    assign _5636 = { _5634,
                     _1589 };
    assign _5641 = _5636 ^ _5640;
    assign _5630 = g_cnt_0[5:0];
    assign _5631 = _5630 < _429;
    assign _5632 = ~ _5631;
    assign _5625 = g_cnt_0[15:6];
    assign _5627 = _5625 == _1601;
    assign _5628 = ~ _5627;
    assign _5624 = ~ _457;
    assign _5629 = _5624 | _5628;
    assign _5633 = _5629 | _5632;
    assign _5642 = _5633 ? _5641 : _5623;
    assign _5643 = _2425 ? _5642 : _5623;
    assign _5647 = _5341 ? _5646 : _5643;
    assign _5648 = _2405 ? _5647 : _5623;
    assign _5649 = _2807 ? _5623 : _5648;
    assign _248 = host_lane0_poly;
    assign _5615 = g_crc[31:31];
    assign _5616 = _5576 ^ _5615;
    assign _5618 = _5616 ? _248 : _3235;
    assign _5612 = g_crc[30:0];
    assign _5614 = { _5612,
                     _1589 };
    assign _5619 = _5614 ^ _5618;
    assign _5609 = g_crc[30:0];
    assign _5611 = { _5609,
                     _1589 };
    assign _5620 = g_data_left_0 ? _5619 : _5611;
    assign _5621 = _2404 ? g_crc : _5620;
    assign _5622 = _2479 ? _5621 : g_crc;
    assign _5623 = _2471 ? _5622 : g_crc;
    assign _5650 = _2396 ? _5649 : _5623;
    assign _5651 = _2442 ? _246 : _5650;
    assign _5653 = _2758 ? _3235 : _5651;
    assign _249 = _5653;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_crc <= _3235;
        else
            g_crc <= _249;
    end
    assign _5345 = g_crc[31:31];
    assign _5346 = _5345 ^ _244;
    assign _5575 = g_data_left_0 ? _5574 : _5346;
    assign _5576 = _2404 ? _2804 : _5575;
    assign _6573 = _5576 == g_last;
    assign _6571 = g_run_0 == _1597;
    assign _6572 = ~ _6571;
    assign _6574 = _6572 & _6573;
    assign _6578 = _6574 ? _6577 : _2808;
    assign _6569 = _467 == _1758;
    assign _6583 = _6569 ? _6582 : _6578;
    assign _6584 = _2479 ? _6583 : g_run_0;
    assign _2459 = ~ _480;
    assign _6566 = ~ _2521;
    assign _2646 = f_pkt_tx_req0 | _2645;
    assign _6359 = f_pkt_gh & _5705;
    assign _6357 = f_pkt_g1 & _2671;
    assign _6351 = f_pkt_wr0 ? _1589 : f_pkt_wv0;
    assign _2667 = ~ _2666;
    assign _2662 = ~ _2661;
    assign _6303 = ~ _1848;
    assign _6304 = _399 & _6303;
    assign _6305 = _6304 | _2107;
    assign _6308 = _6305 ? _1757 : _1758;
    assign _6296 = ~ _2131;
    assign _6297 = _2123 & _6296;
    assign _6298 = _1084 | _6297;
    assign _6299 = _6298 | _6288;
    assign _6301 = _6299 ? _1758 : _6295;
    assign _6282 = g_run + _2808;
    assign _6279 = g_run + _2808;
    assign _6275 = vdd == g_last_0;
    assign _6273 = g_run == _1597;
    assign _6274 = ~ _6273;
    assign _6276 = _6274 & _6275;
    assign _6280 = _6276 ? _6279 : _2808;
    assign _6271 = _386 == _1758;
    assign _6283 = _6271 ? _6282 : _6280;
    assign _6284 = _6283 == _251;
    assign _6265 = g_run + _2808;
    assign _6261 = gnd == g_last_0;
    assign _6259 = g_run == _1597;
    assign _6260 = ~ _6259;
    assign _6262 = _6260 & _6261;
    assign _6266 = _6262 ? _6265 : _2808;
    assign _6257 = _386 == _1758;
    assign _6268 = _6257 ? _1597 : _6266;
    assign _6269 = _6268 == _251;
    assign _6285 = _2857 ? _6284 : _6269;
    assign _6286 = _2051 & _6285;
    assign _6287 = ~ _6286;
    assign _6253 = g_left == _5282;
    assign _6251 = g_left == _1737;
    assign _6254 = _5259 ? _6253 : _6251;
    assign _6246 = g_cnt + _6873;
    assign _6247 = _6246 == _2075;
    assign _6244 = g_cnt == _2075;
    assign _6248 = _2077 ? _6247 : _6244;
    assign _6242 = ~ _2866;
    assign _6240 = ~ g_hunt;
    assign _6241 = _2048 & _6240;
    assign _6243 = _6241 & _6242;
    assign _6249 = _6243 & _6248;
    assign _6255 = _6249 & _6254;
    assign _6288 = _6255 & _6287;
    assign _6290 = _6288 ? _3162 : _6239;
    assign _6292 = _2866 ? _3241 : _6290;
    assign _6236 = _2131 ? _6234 : _3162;
    assign _6230 = _1878 & _1867;
    assign _6232 = _6230 ? _1758 : g_mode;
    assign _6234 = _2109 ? _1758 : _6232;
    assign _6237 = _2123 ? _6236 : _6234;
    assign _6239 = _2832 ? _3241 : _6237;
    assign _2011 = _2005 == _1711;
    assign _2008 = _1924 == _2005;
    assign _1999 = _374[15:2];
    assign _2000 = { _3241,
                     _1999 };
    assign _1996 = _374[15:1];
    assign _1997 = { _1589,
                     _1996 };
    assign _2001 = _1997 + _2000;
    assign _1993 = _374[15:1];
    assign _1994 = { _1589,
                     _1993 };
    assign _1991 = _399 & _1869;
    assign _2002 = _1991 ? _2001 : _1994;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2005 <= _1711;
        else
            _2005 <= _2002;
    end
    assign _2006 = g_ph == _2005;
    assign _1990 = ~ _1989;
    assign _2007 = _1990 & _2006;
    assign _2009 = _1983 ? _2008 : _2007;
    assign _2012 = _1881 ? _2011 : _2009;
    assign _6222 = ~ _1963;
    assign _6220 = ~ _2846;
    assign _6218 = ~ _1848;
    assign _6219 = _1869 & _6218;
    assign _6221 = _6219 & _6220;
    assign _6223 = _6221 & _6222;
    assign _6216 = ~ _5237;
    assign _6217 = g_hunt & _6216;
    assign _6224 = _6217 & _6223;
    assign _6225 = _2057 ? _6224 : _6215;
    assign _2864 = _2857 == _2863;
    assign _2865 = ~ _2864;
    assign _251 = host_lane1_stuff_len;
    assign _6207 = g_run + _2808;
    assign _6208 = _2857 ? _6207 : _1597;
    assign _6203 = g_run + _2808;
    assign _6199 = _2857 == g_last_0;
    assign _6197 = g_run == _1597;
    assign _6198 = ~ _6197;
    assign _6200 = _6198 & _6199;
    assign _6204 = _6200 ? _6203 : _2808;
    assign _6195 = _386 == _1758;
    assign _6209 = _6195 ? _6208 : _6204;
    assign _6210 = _2866 ? _6193 : _6209;
    assign _6189 = g_run + _2808;
    assign _6190 = _5683 ? _6189 : _1597;
    assign _6185 = g_run + _2808;
    assign _6181 = _5683 == g_last_0;
    assign _6179 = g_run == _1597;
    assign _6180 = ~ _6179;
    assign _6182 = _6180 & _6181;
    assign _6186 = _6182 ? _6185 : _2808;
    assign _6177 = _386 == _1758;
    assign _6191 = _6177 ? _6190 : _6186;
    assign _6192 = _2131 ? _6191 : g_run;
    assign _2044 = f_strobes[7:7];
    assign _2043 = f_strobes[6:6];
    assign _2042 = f_strobes[5:5];
    assign _2041 = f_strobes[4:4];
    assign _2040 = f_strobes[3:3];
    assign _2039 = f_strobes[2:2];
    assign _2038 = f_strobes[1:1];
    assign _4516 = ~ _2122;
    assign _4509 = _2123 & _4508;
    assign _5924 = _4509 ? _2131 : g_ck_slot;
    assign _5684 = _2131 ? _5683 : _5656;
    assign _5685 = _2123 ? _5684 : _5656;
    assign _252 = _5685;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5656 <= _1589;
        else
            _5656 <= _252;
    end
    assign _5911 = ~ _5683;
    assign _5909 = ~ f_lane1_out;
    assign _5910 = _5683 ? f_lane1_out : _5909;
    assign _5688 = _2866 ? _5687 : _2857;
    assign _5686 = _2131 ? _5683 : g_last_0;
    assign _5687 = _2123 ? _5686 : g_last_0;
    assign _5689 = _2048 ? _5688 : _5687;
    assign _5691 = _2094 ? _2720 : _5689;
    assign _253 = _5691;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_last_0 <= vdd;
        else
            g_last_0 <= _253;
    end
    assign _2862 = ~ g_last_0;
    assign _2859 = _386 == _1757;
    assign _2863 = _2859 ? _2862 : gnd;
    assign _5680 = _5672[7:7];
    assign _5679 = _5672[6:6];
    assign _5678 = _5672[5:5];
    assign _5677 = _5672[4:4];
    assign _5676 = _5672[3:3];
    assign _5675 = _5672[2:2];
    assign _5674 = _5672[1:1];
    assign _5670 = _5662[7:7];
    assign _5669 = _5662[6:6];
    assign _5668 = _5662[5:5];
    assign _5667 = _5662[4:4];
    assign _5666 = _5662[3:3];
    assign _5665 = _5662[2:2];
    assign _5664 = _5662[1:1];
    assign _5695 = _2666 ? _2754 : _5694;
    assign _254 = _5695;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5694 <= _1766;
        else
            _5694 <= _254;
    end
    assign _255 = _5694;
    assign _5010 = _4822 == _4422;
    assign _5011 = _4819 & _5010;
    assign _5008 = 9'b000000000;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5012 <= _5008;
        else
            if (_5011)
                _5012 <= _4812;
    end
    assign _5004 = _4822 == _4416;
    assign _5005 = _4819 & _5004;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5006 <= _5008;
        else
            if (_5005)
                _5006 <= _4812;
    end
    assign _4998 = _4822 == _4410;
    assign _4999 = _4819 & _4998;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5000 <= _5008;
        else
            if (_4999)
                _5000 <= _4812;
    end
    assign _4992 = _4822 == _4404;
    assign _4993 = _4819 & _4992;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4994 <= _5008;
        else
            if (_4993)
                _4994 <= _4812;
    end
    assign _4986 = _4822 == _4398;
    assign _4987 = _4819 & _4986;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4988 <= _5008;
        else
            if (_4987)
                _4988 <= _4812;
    end
    assign _4980 = _4822 == _4392;
    assign _4981 = _4819 & _4980;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4982 <= _5008;
        else
            if (_4981)
                _4982 <= _4812;
    end
    assign _4974 = _4822 == _4386;
    assign _4975 = _4819 & _4974;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4976 <= _5008;
        else
            if (_4975)
                _4976 <= _4812;
    end
    assign _4968 = _4822 == _4380;
    assign _4969 = _4819 & _4968;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4970 <= _5008;
        else
            if (_4969)
                _4970 <= _4812;
    end
    assign _4962 = _4822 == _4374;
    assign _4963 = _4819 & _4962;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4964 <= _5008;
        else
            if (_4963)
                _4964 <= _4812;
    end
    assign _4956 = _4822 == _4368;
    assign _4957 = _4819 & _4956;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4958 <= _5008;
        else
            if (_4957)
                _4958 <= _4812;
    end
    assign _4950 = _4822 == _4362;
    assign _4951 = _4819 & _4950;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4952 <= _5008;
        else
            if (_4951)
                _4952 <= _4812;
    end
    assign _4944 = _4822 == _4356;
    assign _4945 = _4819 & _4944;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4946 <= _5008;
        else
            if (_4945)
                _4946 <= _4812;
    end
    assign _4938 = _4822 == _4350;
    assign _4939 = _4819 & _4938;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4940 <= _5008;
        else
            if (_4939)
                _4940 <= _4812;
    end
    assign _4932 = _4822 == _4344;
    assign _4933 = _4819 & _4932;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4934 <= _5008;
        else
            if (_4933)
                _4934 <= _4812;
    end
    assign _4926 = _4822 == _4338;
    assign _4927 = _4819 & _4926;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4928 <= _5008;
        else
            if (_4927)
                _4928 <= _4812;
    end
    assign _4920 = _4822 == _4332;
    assign _4921 = _4819 & _4920;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4922 <= _5008;
        else
            if (_4921)
                _4922 <= _4812;
    end
    assign _4914 = _4822 == _4326;
    assign _4915 = _4819 & _4914;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4916 <= _5008;
        else
            if (_4915)
                _4916 <= _4812;
    end
    assign _4908 = _4822 == _4320;
    assign _4909 = _4819 & _4908;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4910 <= _5008;
        else
            if (_4909)
                _4910 <= _4812;
    end
    assign _4902 = _4822 == _4314;
    assign _4903 = _4819 & _4902;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4904 <= _5008;
        else
            if (_4903)
                _4904 <= _4812;
    end
    assign _4896 = _4822 == _4308;
    assign _4897 = _4819 & _4896;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4898 <= _5008;
        else
            if (_4897)
                _4898 <= _4812;
    end
    assign _4890 = _4822 == _4302;
    assign _4891 = _4819 & _4890;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4892 <= _5008;
        else
            if (_4891)
                _4892 <= _4812;
    end
    assign _4884 = _4822 == _4296;
    assign _4885 = _4819 & _4884;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4886 <= _5008;
        else
            if (_4885)
                _4886 <= _4812;
    end
    assign _4878 = _4822 == _4290;
    assign _4879 = _4819 & _4878;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4880 <= _5008;
        else
            if (_4879)
                _4880 <= _4812;
    end
    assign _4872 = _4822 == _4284;
    assign _4873 = _4819 & _4872;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4874 <= _5008;
        else
            if (_4873)
                _4874 <= _4812;
    end
    assign _4866 = _4822 == _4278;
    assign _4867 = _4819 & _4866;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4868 <= _5008;
        else
            if (_4867)
                _4868 <= _4812;
    end
    assign _4860 = _4822 == _4272;
    assign _4861 = _4819 & _4860;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4862 <= _5008;
        else
            if (_4861)
                _4862 <= _4812;
    end
    assign _4854 = _4822 == _4266;
    assign _4855 = _4819 & _4854;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4856 <= _5008;
        else
            if (_4855)
                _4856 <= _4812;
    end
    assign _4848 = _4822 == _4260;
    assign _4849 = _4819 & _4848;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4850 <= _5008;
        else
            if (_4849)
                _4850 <= _4812;
    end
    assign _4842 = _4822 == _4254;
    assign _4843 = _4819 & _4842;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4844 <= _5008;
        else
            if (_4843)
                _4844 <= _4812;
    end
    assign _4836 = _4822 == _4248;
    assign _4837 = _4819 & _4836;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4838 <= _5008;
        else
            if (_4837)
                _4838 <= _4812;
    end
    assign _4830 = _4822 == _3643;
    assign _4831 = _4819 & _4830;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4832 <= _5008;
        else
            if (_4831)
                _4832 <= _4812;
    end
    assign _5697 = _4822 + _3643;
    assign _5698 = _4819 ? _5697 : _4822;
    assign _256 = _5698;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4822 <= _3641;
        else
            _4822 <= _256;
    end
    assign _4824 = _4822 == _3641;
    assign _4825 = _4819 & _4824;
    assign _5735 = g_byte[7:1];
    assign _5736 = { _2798,
                     _5735 };
    assign _5733 = g_byte[6:0];
    assign _5734 = { _5733,
                     _2798 };
    assign _258 = host_lane0_lsb_first;
    assign _5737 = _258 ? _5736 : _5734;
    assign _5738 = _2434 ? _5737 : _5732;
    assign _5739 = _2425 ? _5738 : _5732;
    assign _5740 = _2405 ? _5739 : _5732;
    assign _5741 = _2807 ? _5732 : _5740;
    assign _2753 = _500[127:120];
    assign _2752 = _500[119:112];
    assign _2751 = _500[111:104];
    assign _2750 = _500[103:96];
    assign _2749 = _500[95:88];
    assign _2748 = _500[87:80];
    assign _2747 = _500[79:72];
    assign _2746 = _500[71:64];
    assign _2745 = _500[63:56];
    assign _2744 = _500[55:48];
    assign _2743 = _500[47:40];
    assign _2742 = _500[39:32];
    assign _2741 = _500[31:24];
    assign _2740 = _500[23:16];
    assign _2739 = _500[15:8];
    assign _2738 = _500[7:0];
    always @* begin
        case (_2171)
        0:
            _2536 = f_pkt_wa0;
        1:
            _2536 = f_pkt_wa1;
        2:
            _2536 = _2535;
        default:
            _2536 = _2535;
        endcase
    end
    assign _2690 = f_pkt_addr0[11:0];
    assign _5699 = f_pkt_addr0[11:0];
    assign _5700 = f_pkt_acc0 ? _5699 : f_pkt_wa0;
    assign _259 = _5700;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pkt_wa0 <= _1773;
        else
            f_pkt_wa0 <= _259;
    end
    assign _2691 = f_pkt_tx_req0 ? _2690 : f_pkt_wa0;
    assign _2687 = f_pkt_addr1[11:0];
    assign _5701 = f_pkt_addr1[11:0];
    assign _5702 = f_pkt_acc1 ? _5701 : f_pkt_wa1;
    assign _260 = _5702;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pkt_wa1 <= _1773;
        else
            f_pkt_wa1 <= _260;
    end
    assign _2688 = f_pkt_tx_req1 ? _2687 : f_pkt_wa1;
    assign _1835 = ~ f_sweeping;
    assign _262 = host_pkt_addr;
    assign _1823 = { gnd,
                     _262 };
    assign _1829 = _1823 < _1828;
    assign _1830 = _265 & _1829;
    assign _5706 = ~ _5705;
    assign _5707 = f_pkt_gh & _5706;
    assign _263 = _5707;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2731 <= _1589;
        else
            _2731 <= _263;
    end
    assign _5713 = _2171 == _1758;
    assign _5714 = f_rmw_go & _5713;
    assign _265 = host_pkt_we;
    assign _5708 = _1836 ? _265 : _5705;
    assign _266 = _5708;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5705 <= _1589;
        else
            _5705 <= _266;
    end
    assign _5710 = ~ _5705;
    assign _2670 = _401 & _399;
    assign _2671 = _2670 & f_pkt_wv1;
    assign _2678 = f_pkt_tx_req1 | _2671;
    assign _2679 = ~ _2678;
    assign _2675 = f_pkt_tx_req0 | _2645;
    assign _2676 = ~ _2675;
    assign _2677 = _2624 & _2676;
    assign _2680 = _2677 & _2679;
    assign f_pkt_gh = _2680 & _2683;
    assign _5711 = f_pkt_gh & _5710;
    assign _5715 = _5711 | _5714;
    assign _5717 = _5715 ? _1589 : _2683;
    assign _5719 = _1836 ? _2720 : _5717;
    assign _5721 = f_spec_we ? _1589 : _5719;
    assign _267 = _5721;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2683 <= _1589;
        else
            _2683 <= _267;
    end
    assign _5722 = _2683 | _2731;
    assign _268 = _5722;
    assign _1831 = _268 | _1830;
    assign _1832 = _270 & _1831;
    assign _1833 = ~ _1832;
    assign _270 = host_pkt_req;
    assign _1834 = _270 & _1833;
    assign _1836 = _1834 & _1835;
    assign _5723 = _1836 ? _262 : _2535;
    assign _271 = _5723;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2535 <= _1773;
        else
            _2535 <= _271;
    end
    assign _2689 = f_pkt_g1 ? _2688 : _2535;
    assign _2692 = f_pkt_g0 ? _2691 : _2689;
    assign _2693 = f_rmw_go ? _2536 : _2692;
    assign _5724 = _2693[3:0];
    assign _272 = _5724;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2737 <= _2614;
        else
            _2737 <= _272;
    end
    always @* begin
        case (_2737)
        0:
            _2754 = _2738;
        1:
            _2754 = _2739;
        2:
            _2754 = _2740;
        3:
            _2754 = _2741;
        4:
            _2754 = _2742;
        5:
            _2754 = _2743;
        6:
            _2754 = _2744;
        7:
            _2754 = _2745;
        8:
            _2754 = _2746;
        9:
            _2754 = _2747;
        10:
            _2754 = _2748;
        11:
            _2754 = _2749;
        12:
            _2754 = _2750;
        13:
            _2754 = _2751;
        14:
            _2754 = _2752;
        default:
            _2754 = _2753;
        endcase
    end
    assign _5728 = _2640 ? _2754 : _5727;
    assign _273 = _5728;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5727 <= _1766;
        else
            _5727 <= _273;
    end
    assign _274 = _5727;
    assign _5550 = ~ _480;
    assign _5551 = _464 & _5550;
    assign _5552 = _5551 ? _274 : _5014;
    assign _5554 = _3440 ? _1764 : _5552;
    assign _5555 = _3435 ? _5554 : g_byte;
    assign _5729 = g_data_left_0 ? _5555 : g_byte;
    assign _5730 = _2404 ? g_byte : _5729;
    assign _5731 = _2479 ? _5730 : g_byte;
    assign _5732 = _2471 ? _5731 : g_byte;
    assign _5742 = _2396 ? _5741 : _5732;
    assign _275 = _5742;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_byte <= _1766;
        else
            g_byte <= _275;
    end
    assign _5750 = _5749 ? g_byte_0 : _5747;
    assign _5748 = _5744 ? g_byte_0 : _5747;
    assign _5751 = _2918 ? _5750 : _5748;
    assign _276 = _5751;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5747 <= _1766;
        else
            _5747 <= _276;
    end
    assign _5831 = _2911 ? _5747 : g_byte_0;
    assign _5759 = _5758 ? f_eng_d : _5756;
    assign _5757 = _5753 ? f_eng_d : _5756;
    assign _5760 = _2991 ? _5759 : _5757;
    assign _5761 = _290 ? _5756 : _5760;
    assign _277 = _5761;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5756 <= _1766;
        else
            _5756 <= _277;
    end
    assign _4798 = f_rx_sr[0:0];
    assign _4800 = { _4798,
                     _1753 };
    assign _4796 = f_rx_sr[7:7];
    assign _4797 = { _1753,
                     _4796 };
    assign _4801 = f_rx_msb ? _4800 : _4797;
    assign _4791 = f_rx_sr[1:0];
    assign _4793 = { _4791,
                     _1737 };
    assign _4789 = f_rx_sr[7:6];
    assign _4790 = { _1737,
                     _4789 };
    assign _4794 = f_rx_msb ? _4793 : _4790;
    assign _4784 = f_rx_sr[2:0];
    assign _4786 = { _4784,
                     _3641 };
    assign _4782 = f_rx_sr[7:5];
    assign _4783 = { _3641,
                     _4782 };
    assign _4787 = f_rx_msb ? _4786 : _4783;
    assign _4777 = f_rx_sr[3:0];
    assign _4779 = { _4777,
                     _2614 };
    assign _4775 = f_rx_sr[7:4];
    assign _4776 = { _2614,
                     _4775 };
    assign _4780 = f_rx_msb ? _4779 : _4776;
    assign _4770 = f_rx_sr[4:0];
    assign _4772 = { _4770,
                     _1597 };
    assign _4768 = f_rx_sr[7:3];
    assign _4769 = { _1597,
                     _4768 };
    assign _4773 = f_rx_msb ? _4772 : _4769;
    assign _4763 = f_rx_sr[5:0];
    assign _4765 = { _4763,
                     _3241 };
    assign _4761 = f_rx_sr[7:2];
    assign _4762 = { _3241,
                     _4761 };
    assign _4766 = f_rx_msb ? _4765 : _4762;
    assign _4756 = f_rx_sr[6:0];
    assign _4758 = { _4756,
                     _1589 };
    assign _4754 = f_rx_sr[7:1];
    assign _4755 = { _1589,
                     _4754 };
    assign _4759 = f_rx_msb ? _4758 : _4755;
    assign _5765 = f_a_rx_op == _1758;
    assign _5767 = _5765 ? _2720 : f_rx_msb;
    assign _5763 = f_a_rx_op == _1757;
    assign _5769 = _5763 ? _1589 : _5767;
    assign _5770 = f_act_en ? _5769 : f_rx_msb;
    assign _278 = _5770;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_rx_msb <= _1589;
        else
            f_rx_msb <= _278;
    end
    assign _4752 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4747 = f_rx_n[2:0];
    assign _4748 = _1597 - _4747;
    always @* begin
        case (_4748)
        0:
            _4802 = _4752;
        1:
            _4802 = _4759;
        2:
            _4802 = _4766;
        3:
            _4802 = _4773;
        4:
            _4802 = _4780;
        5:
            _4802 = _4787;
        6:
            _4802 = _4794;
        default:
            _4802 = _4801;
        endcase
    end
    assign _5788 = _5447[3:0];
    assign _5787 = f_rx_sr[3:0];
    assign _5789 = { _5787,
                     _5788 };
    assign _5785 = _5447[1:0];
    assign _5784 = f_rx_sr[5:0];
    assign _5786 = { _5784,
                     _5785 };
    assign _5782 = _5447[0:0];
    assign _5781 = f_rx_sr[6:0];
    assign _5783 = { _5781,
                     _5782 };
    always @* begin
        case (_5441)
        0:
            _5790 = _5783;
        1:
            _5790 = _5786;
        2:
            _5790 = _5789;
        default:
            _5790 = _5447;
        endcase
    end
    assign _5778 = f_rx_sr[7:4];
    assign _5777 = _5447[3:0];
    assign _5779 = { _5777,
                     _5778 };
    assign _5775 = f_rx_sr[7:2];
    assign _5774 = _5447[1:0];
    assign _5776 = { _5774,
                     _5775 };
    assign _5772 = f_rx_sr[7:1];
    always @* begin
        case (_5441)
        0:
            _5446 = _2904;
        1:
            _5446 = _4476;
        2:
            _5446 = _4477;
        default:
            _5446 = _1764;
        endcase
    end
    assign _5429 = _5427[7:4];
    assign _5430 = { _2614,
                     _5429 };
    assign _5425 = _5423[7:2];
    assign _5426 = { _3241,
                     _5425 };
    assign _5421 = _5419[7:1];
    assign _5422 = { _1589,
                     _5421 };
    assign _280 = host_rx_inv;
    assign _5416 = { _280,
                     _280 };
    assign _5417 = { _5416,
                     _5416 };
    assign _5418 = { _5417,
                     _5417 };
    assign _5419 = f_pins_s ^ _5418;
    assign _5415 = _5412[0:0];
    assign _5423 = _5415 ? _5422 : _5419;
    assign _5414 = _5412[1:1];
    assign _5427 = _5414 ? _5426 : _5423;
    assign _5413 = _5412[2:2];
    assign _5431 = _5413 ? _5430 : _5427;
    assign _5447 = _5431 & _5446;
    assign _5771 = _5447[0:0];
    assign _5773 = { _5771,
                     _5772 };
    always @* begin
        case (_5441)
        0:
            _5780 = _5773;
        1:
            _5780 = _5776;
        2:
            _5780 = _5779;
        default:
            _5780 = _5447;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5791 = f_rx_sr;
        1:
            _5791 = _5780;
        2:
            _5791 = _5790;
        default:
            _5791 = f_rx_sr;
        endcase
    end
    assign _5792 = f_act_en ? _5791 : f_rx_sr;
    assign _281 = _5792;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_rx_sr <= _1766;
        else
            f_rx_sr <= _281;
    end
    assign _4803 = f_partial ? _4802 : f_rx_sr;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_eng_d <= _1766;
        else
            f_eng_d <= _4803;
    end
    assign _5758 = f_eng_wait & f_eng_push;
    assign _5821 = _5758 ? f_eng_wait : _1589;
    assign _5752 = ~ f_eng_wait;
    assign _5753 = _5752 & f_eng_push;
    assign _5819 = _5753 ? _2720 : f_eng_wait;
    assign _5808 = _5806[3:0];
    assign _5439 = _283[4:3];
    assign _283 = host_rx_group;
    assign _5436 = _283[2:0];
    assign _5412 = _5411[2:0];
    assign _5437 = _5412 == _5436;
    assign _5440 = _5437 ? _5439 : _3241;
    assign _5410 = _285[39:35];
    assign _5409 = _285[34:30];
    assign _5408 = _285[29:25];
    assign _5407 = _285[24:20];
    assign _5406 = _285[19:15];
    assign _5405 = _285[14:10];
    assign _5404 = _285[9:5];
    assign _285 = host_rx_map;
    assign _5403 = _285[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5411 = _5403;
        1:
            _5411 = _5404;
        2:
            _5411 = _5405;
        3:
            _5411 = _5406;
        4:
            _5411 = _5407;
        5:
            _5411 = _5408;
        6:
            _5411 = _5409;
        default:
            _5411 = _5410;
        endcase
    end
    assign _5432 = _5411[4:3];
    assign _5434 = _5432 == _3241;
    assign _5435 = ~ _5434;
    assign _5441 = _5435 ? _5432 : _5440;
    always @* begin
        case (_5441)
        0:
            _5805 = _3643;
        1:
            _5805 = _4248;
        2:
            _5805 = _4260;
        default:
            _5805 = _4284;
        endcase
    end
    assign _5800 = { gnd,
                     f_rx_n };
    assign _5806 = _5800 + _5805;
    assign _5807 = _4284 < _5806;
    assign _5810 = _5807 ? _2574 : _5808;
    assign _5796 = f_a_rx_op == _3162;
    assign _5798 = _5796 ? _2614 : f_rx_n;
    assign _5794 = f_a_rx_op == _1758;
    assign _5811 = _5794 ? _5810 : _5798;
    assign _5793 = f_a_rx_op == _1757;
    assign _5812 = _5793 ? _5810 : _5811;
    assign _5813 = f_act_en ? _5812 : f_rx_n;
    assign _286 = _5813;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_rx_n <= _2614;
        else
            f_rx_n <= _286;
    end
    assign _2978 = f_rx_n == _2614;
    assign _2979 = ~ _2978;
    assign _2969 = _1192[102:100];
    assign _2968 = _1186[102:100];
    assign _2967 = _1180[102:100];
    assign _2966 = _601[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2966;
        1:
            f_w_rx_pin = _2967;
        2:
            f_w_rx_pin = _2968;
        default:
            f_w_rx_pin = _2969;
        endcase
    end
    assign _2971 = f_w_rx_pin[0:0];
    assign _2965 = ~ f_entry_now;
    assign f_partial = _2965 & _2971;
    assign _2973 = ~ f_partial;
    assign _2980 = _2973 | _2979;
    assign _2958 = _1192[97:96];
    assign _2957 = _1186[97:96];
    assign _2956 = _1180[97:96];
    assign _2955 = _601[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2955;
        1:
            f_w_rx_op = _2956;
        2:
            f_w_rx_op = _2957;
        default:
            f_w_rx_op = _2958;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3241 : f_w_rx_op;
    assign _2963 = f_a_rx_op == _3162;
    assign _2964 = f_act_en & _2963;
    assign _2981 = _2964 & _2980;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_eng_push <= _1589;
        else
            f_eng_push <= _2981;
    end
    assign _2990 = f_eng_wait | f_eng_push;
    assign _2987 = _2911 | _2914;
    assign _2988 = ~ _2987;
    assign _2986 = ~ _2879;
    assign _2989 = _2986 & _2988;
    assign _2991 = _2989 & _2990;
    assign _5822 = _2991 ? _5821 : _5819;
    assign _288 = host_rx_commit;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _5816 <= _1589;
        else
            _5816 <= f_viol_now;
    end
    assign _289 = _5816;
    assign _5817 = _289 & _288;
    assign _290 = _5817;
    assign _5824 = _290 ? _1589 : _5822;
    assign _291 = _5824;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_eng_wait <= _1589;
        else
            f_eng_wait <= _291;
    end
    assign _5830 = f_eng_wait ? _5756 : f_eng_d;
    assign _5749 = _2911 & _2914;
    assign _5828 = _5749 ? _2911 : _1589;
    assign _2912 = _401 & _399;
    assign _2913 = ~ _2912;
    assign _2914 = _2149 & _2913;
    assign _5743 = ~ _2911;
    assign _5744 = _5743 & _2914;
    assign _5826 = _5744 ? _2720 : _2911;
    assign _5829 = _2918 ? _5828 : _5826;
    assign _292 = _5829;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2911 <= _1589;
        else
            _2911 <= _292;
    end
    assign _2917 = _2911 | _2914;
    assign _2916 = ~ _2879;
    assign _2918 = _2916 & _2917;
    assign _5832 = _2918 ? _5831 : _5830;
    assign _5833 = _2879 ? g_byte : _5832;
    assign _293 = _5833;
    assign _294 = _293;
    assign _4811 = { gnd,
                     _294 };
    assign _296 = host_tx_data;
    assign _298 = host_tx_mark;
    assign _4810 = { _298,
                     _296 };
    assign _4812 = _485 ? _4811 : _4810;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4826 <= _5008;
        else
            if (_4825)
                _4826 <= _4812;
    end
    assign _5839 = _4809 + _3643;
    assign _5836 = ~ f_tx_empty;
    assign _3473 = ~ _399;
    assign _3474 = _401 & _3473;
    assign _3475 = ~ _3474;
    assign _3476 = _3472 & _3475;
    assign _3466 = ~ _480;
    assign _3467 = _464 & _3466;
    assign _3468 = ~ _3467;
    assign _3469 = _3465 & _3468;
    assign _3477 = _3469 | _3476;
    assign _3427 = f_a_tx_op == _1758;
    assign _3425 = f_a_tx_op == _1757;
    assign _3428 = _3425 | _3427;
    assign _5834 = f_act_en & _3428;
    assign _5835 = _5834 | _3477;
    assign _299 = _5835;
    assign _5837 = _299 & _5836;
    assign _5840 = _5837 ? _5839 : _4809;
    assign _300 = _5840;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _4809 <= _3641;
        else
            _4809 <= _300;
    end
    always @* begin
        case (_4809)
        0:
            _5013 = _4826;
        1:
            _5013 = _4832;
        2:
            _5013 = _4838;
        3:
            _5013 = _4844;
        4:
            _5013 = _4850;
        5:
            _5013 = _4856;
        6:
            _5013 = _4862;
        7:
            _5013 = _4868;
        8:
            _5013 = _4874;
        9:
            _5013 = _4880;
        10:
            _5013 = _4886;
        11:
            _5013 = _4892;
        12:
            _5013 = _4898;
        13:
            _5013 = _4904;
        14:
            _5013 = _4910;
        15:
            _5013 = _4916;
        16:
            _5013 = _4922;
        17:
            _5013 = _4928;
        18:
            _5013 = _4934;
        19:
            _5013 = _4940;
        20:
            _5013 = _4946;
        21:
            _5013 = _4952;
        22:
            _5013 = _4958;
        23:
            _5013 = _4964;
        24:
            _5013 = _4970;
        25:
            _5013 = _4976;
        26:
            _5013 = _4982;
        27:
            _5013 = _4988;
        28:
            _5013 = _4994;
        29:
            _5013 = _5000;
        30:
            _5013 = _5006;
        default:
            _5013 = _5012;
        endcase
    end
    assign _5014 = _5013[7:0];
    assign _5657 = ~ _399;
    assign _5658 = _401 & _5657;
    assign _5659 = _5658 ? _255 : _5014;
    assign _5661 = _3451 ? _1764 : _5659;
    assign _5847 = g_byte_0[7:1];
    assign _5848 = { _2857,
                     _5847 };
    assign _5845 = g_byte_0[6:0];
    assign _5846 = { _5845,
                     _2857 };
    assign _5849 = _303 ? _5848 : _5846;
    assign _5850 = _2086 ? _5849 : _5844;
    assign _5851 = _2077 ? _5850 : _5844;
    assign _5852 = _2057 ? _5851 : _5844;
    assign _5853 = _2866 ? _5844 : _5852;
    assign _5841 = g_data_left ? _5662 : g_byte_0;
    assign _5842 = _2056 ? g_byte_0 : _5841;
    assign _5843 = _2131 ? _5842 : g_byte_0;
    assign _5844 = _2123 ? _5843 : g_byte_0;
    assign _5854 = _2048 ? _5853 : _5844;
    assign _301 = _5854;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_byte_0 <= _1766;
        else
            g_byte_0 <= _301;
    end
    assign _5662 = _3446 ? _5661 : g_byte_0;
    assign _5663 = _5662[0:0];
    assign _5671 = { _5663,
                     _5664,
                     _5665,
                     _5666,
                     _5667,
                     _5668,
                     _5669,
                     _5670 };
    assign _303 = host_lane1_lsb_first;
    assign _5672 = _303 ? _5662 : _5671;
    assign _5673 = _5672[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5681 = _5673;
        1:
            _5681 = _5674;
        2:
            _5681 = _5675;
        3:
            _5681 = _5676;
        4:
            _5681 = _5677;
        5:
            _5681 = _5678;
        6:
            _5681 = _5679;
        default:
            _5681 = _5680;
        endcase
    end
    assign _305 = host_lane1_crc_inv;
    assign _307 = host_lane1_init;
    assign _5890 = g_crc_0[30:0];
    assign _5892 = { _5890,
                     _1589 };
    assign _5883 = g_crc_0[31:31];
    assign _5884 = _2857 ^ _5883;
    assign _5886 = _5884 ? _309 : _3235;
    assign _5880 = g_crc_0[30:0];
    assign _5882 = { _5880,
                     _1589 };
    assign _5887 = _5882 ^ _5886;
    assign _5876 = g_cnt[5:0];
    assign _5877 = _5876 < _352;
    assign _5878 = ~ _5877;
    assign _5871 = g_cnt[15:6];
    assign _5873 = _5871 == _1601;
    assign _5874 = ~ _5873;
    assign _5870 = ~ _378;
    assign _5875 = _5870 | _5874;
    assign _5879 = _5875 | _5878;
    assign _5888 = _5879 ? _5887 : _5869;
    assign _5889 = _2077 ? _5888 : _5869;
    assign _5893 = _5259 ? _5892 : _5889;
    assign _5894 = _2057 ? _5893 : _5869;
    assign _5895 = _2866 ? _5869 : _5894;
    assign _309 = host_lane1_poly;
    assign _5861 = g_crc_0[31:31];
    assign _5862 = _5683 ^ _5861;
    assign _5864 = _5862 ? _309 : _3235;
    assign _5858 = g_crc_0[30:0];
    assign _5860 = { _5858,
                     _1589 };
    assign _5865 = _5860 ^ _5864;
    assign _5855 = g_crc_0[30:0];
    assign _5857 = { _5855,
                     _1589 };
    assign _5866 = g_data_left ? _5865 : _5857;
    assign _5867 = _2056 ? g_crc_0 : _5866;
    assign _5868 = _2131 ? _5867 : g_crc_0;
    assign _5869 = _2123 ? _5868 : g_crc_0;
    assign _5896 = _2048 ? _5895 : _5869;
    assign _5897 = _2094 ? _307 : _5896;
    assign _5899 = _2817 ? _3235 : _5897;
    assign _310 = _5899;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_crc_0 <= _3235;
        else
            g_crc_0 <= _310;
    end
    assign _5263 = g_crc_0[31:31];
    assign _5264 = _5263 ^ _305;
    assign _5682 = g_data_left ? _5681 : _5264;
    assign _5683 = _2056 ? _2863 : _5682;
    always @* begin
        case (_389)
        0:
            _5912 = _5683;
        1:
            _5912 = _5910;
        2:
            _5912 = _5911;
        default:
            _5912 = _5683;
        endcase
    end
    assign _5913 = _2131 ? _5912 : _2720;
    assign _5914 = _2123 ? _5913 : f_lane1_out;
    assign _5906 = ~ _2122;
    assign _5903 = _389 == _1758;
    assign _5900 = ~ _399;
    assign _5901 = _1845 & _5900;
    assign _5904 = _5901 & _5903;
    assign _5905 = _5904 & _2047;
    assign _5907 = _5905 & _5906;
    assign _5915 = _5907 ? _5656 : _5914;
    assign _5917 = _2832 ? _2720 : _5915;
    assign _5919 = _2102 ? _2720 : _5917;
    assign _5921 = _2094 ? _2720 : _5919;
    assign _5923 = _2817 ? _2720 : _5921;
    assign _311 = _5923;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _311;
    end
    assign _2830 = _1860 == f_lane1_out;
    assign _2831 = ~ _2830;
    assign _2824 = _389 == _1758;
    assign _2825 = ~ _2824;
    assign _2821 = ~ _395;
    assign _313 = host_lane1_readback;
    assign _2818 = ~ _399;
    assign _2819 = _1845 & _2818;
    assign _2820 = _2819 & _313;
    assign _2822 = _2820 & _2821;
    assign _2826 = _2822 & _2825;
    assign _2827 = _2826 & _2047;
    assign _2832 = _2827 & _2831;
    assign _4502 = _2832 | _2102;
    assign _4503 = _4502 | _2094;
    assign _4504 = _4503 | _2817;
    assign _5926 = _4504 ? _1589 : _5924;
    assign _314 = _5926;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_ck_slot <= _1589;
        else
            g_ck_slot <= _314;
    end
    assign _4507 = ~ _395;
    assign _316 = host_lane1_ck_en;
    assign _4505 = ~ _399;
    assign _4506 = _4505 & _316;
    assign _4508 = _4506 & _4507;
    assign _4510 = _4508 & _1845;
    assign _4514 = _4510 & g_ck_slot;
    assign _4515 = _4514 & _2047;
    assign f_strobe1 = _4515 & _4516;
    assign _2392 = f_strobes[7:7];
    assign _2391 = f_strobes[6:6];
    assign _2390 = f_strobes[5:5];
    assign _2389 = f_strobes[4:4];
    assign _2388 = f_strobes[3:3];
    assign _2387 = f_strobes[2:2];
    assign _2386 = f_strobes[1:1];
    assign _2385 = f_strobes[0:0];
    assign _318 = host_lane0_samp_dly;
    always @* begin
        case (_318)
        0:
            f_samp0 = _2385;
        1:
            f_samp0 = _2386;
        2:
            f_samp0 = _2387;
        3:
            f_samp0 = _2388;
        4:
            f_samp0 = _2389;
        5:
            f_samp0 = _2390;
        6:
            f_samp0 = _2391;
        default:
            f_samp0 = _2392;
        endcase
    end
    assign _2382 = ~ _2376;
    assign _2383 = _2379 & _2382;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2379 <= _1589;
        else
            _2379 <= _2376;
    end
    assign _2380 = ~ _2379;
    assign _2372 = _553[7:7];
    assign _2371 = _553[6:6];
    assign _2370 = _553[5:5];
    assign _2369 = _553[4:4];
    assign _2368 = _553[3:3];
    assign _2367 = _553[2:2];
    assign _2366 = _553[1:1];
    assign _2365 = _553[0:0];
    assign _320 = host_lane0_clk_pin;
    always @* begin
        case (_320)
        0:
            _2373 = _2365;
        1:
            _2373 = _2366;
        2:
            _2373 = _2367;
        3:
            _2373 = _2368;
        4:
            _2373 = _2369;
        5:
            _2373 = _2370;
        6:
            _2373 = _2371;
        default:
            _2373 = _2372;
        endcase
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2376 <= _1589;
        else
            _2376 <= _2373;
    end
    assign _2381 = _2376 & _2380;
    assign _322 = host_lane0_clk_edge;
    assign _2384 = _322 ? _2383 : _2381;
    assign _2394 = _2201 ? f_samp0 : _2384;
    assign _2466 = g_ph_0 == _1711;
    assign _2463 = ~ _2340;
    assign _2462 = ~ _2334;
    assign _2464 = _2462 & _2463;
    assign _2467 = _2464 & _2466;
    assign _2468 = _2235 ? vdd : _2467;
    assign _2461 = ~ _2229;
    assign _2469 = _2461 & _2468;
    assign _2470 = _2202 ? _2394 : _2469;
    assign _4538 = ~ _2470;
    assign _4531 = _2471 & _4530;
    assign _5927 = _4531 ? _2479 : g_ck_slot_0;
    assign _4524 = _2773 | _2450;
    assign _4525 = _4524 | _2442;
    assign _4526 = _4525 | _2758;
    assign _5929 = _4526 ? _1589 : _5927;
    assign _323 = _5929;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_ck_slot_0 <= _1589;
        else
            g_ck_slot_0 <= _323;
    end
    assign _4529 = ~ _476;
    assign _325 = host_lane0_ck_en;
    assign _4527 = ~ _480;
    assign _4528 = _4527 & _325;
    assign _4530 = _4528 & _4529;
    assign _4532 = _4530 & _2199;
    assign _4536 = _4532 & g_ck_slot_0;
    assign _4537 = _4536 & _2395;
    assign f_strobe0 = _4537 & _4538;
    assign _5930 = f_strobe0 | f_strobe1;
    assign _326 = _5930;
    assign _5944 = f_strobes[6:0];
    assign _5945 = { _5944,
                     _326 };
    assign _5939 = f_lane_cmd == _3525;
    assign _5940 = _5939 & _399;
    assign _5941 = _5940 & _393;
    assign _5935 = f_lane_cmd == _2808;
    assign _5936 = _5935 & _480;
    assign _5937 = _5936 & _472;
    assign _5942 = _5937 | _5941;
    assign _5932 = f_lane_cmd == _2778;
    assign _5933 = _5932 | _521;
    assign _5943 = _5933 | _5942;
    assign _327 = _5943;
    assign _5947 = _327 ? _1766 : _5945;
    assign _328 = _5947;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_strobes <= _1766;
        else
            f_strobes <= _328;
    end
    assign _2037 = f_strobes[0:0];
    assign _330 = host_lane1_samp_dly;
    always @* begin
        case (_330)
        0:
            f_samp1 = _2037;
        1:
            f_samp1 = _2038;
        2:
            f_samp1 = _2039;
        3:
            f_samp1 = _2040;
        4:
            f_samp1 = _2041;
        5:
            f_samp1 = _2042;
        6:
            f_samp1 = _2043;
        default:
            f_samp1 = _2044;
        endcase
    end
    assign _2031 = ~ _2025;
    assign _2032 = _2028 & _2031;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2028 <= _1589;
        else
            _2028 <= _2025;
    end
    assign _2029 = ~ _2028;
    assign _2021 = _553[7:7];
    assign _2020 = _553[6:6];
    assign _2019 = _553[5:5];
    assign _2018 = _553[4:4];
    assign _2017 = _553[3:3];
    assign _2016 = _553[2:2];
    assign _2015 = _553[1:1];
    assign _2014 = _553[0:0];
    assign _332 = host_lane1_clk_pin;
    always @* begin
        case (_332)
        0:
            _2022 = _2014;
        1:
            _2022 = _2015;
        2:
            _2022 = _2016;
        3:
            _2022 = _2017;
        4:
            _2022 = _2018;
        5:
            _2022 = _2019;
        6:
            _2022 = _2020;
        default:
            _2022 = _2021;
        endcase
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2025 <= _1589;
        else
            _2025 <= _2022;
    end
    assign _2030 = _2025 & _2029;
    assign _334 = host_lane1_clk_edge;
    assign _2033 = _334 ? _2032 : _2030;
    assign _2046 = _1847 ? f_samp1 : _2033;
    assign _2118 = g_ph == _1711;
    assign _2115 = ~ _1989;
    assign _2114 = ~ _1983;
    assign _2116 = _2114 & _2115;
    assign _2119 = _2116 & _2118;
    assign _2120 = _1881 ? vdd : _2119;
    assign _2113 = ~ _1875;
    assign _2121 = _2113 & _2120;
    assign _2122 = _1848 ? _2046 : _2121;
    assign _2111 = ~ _399;
    assign _2187 = f_pkt_addr1 < _1828;
    assign _2188 = ~ _2187;
    assign _2182 = { gnd,
                     _2179 };
    assign _336 = host_pkt1_start;
    assign _2181 = { gnd,
                     _336 };
    assign f_pkt_addr1 = _2181 + _2182;
    assign _2184 = f_pkt_addr1[12:12];
    assign _2185 = ~ _2184;
    assign _338 = host_pkt1_len;
    assign _5960 = 12'b000000000001;
    assign _5961 = _2179 + _5960;
    assign _5958 = _2179 + _5960;
    assign _5956 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5959 = _5956 ? _5958 : _2179;
    assign _2173 = _2171 == _1757;
    assign f_pkt_wr1 = f_rmw_go & _2173;
    assign _5949 = f_pkt_wr1 ? _1589 : f_pkt_wv1;
    assign _5951 = f_pkt_acc1 ? _2720 : _5949;
    assign _5953 = f_spec_we ? _1589 : _5951;
    assign _339 = _5953;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pkt_wv1 <= _1589;
        else
            f_pkt_wv1 <= _339;
    end
    assign _2155 = ~ f_pkt_wv1;
    assign _2175 = _2155 | f_pkt_wr1;
    assign _2150 = _401 & _399;
    assign _2144 = ~ g_rx_push;
    assign _2138 = g_bitpos + _2808;
    assign _2133 = ~ _2056;
    assign g_tx_bit_0 = _2123 & _2131;
    assign _2134 = g_tx_bit_0 & _2133;
    assign _2135 = _2134 & g_data_left;
    assign _2136 = _2086 | _2135;
    assign _2139 = _2136 ? _2138 : g_bitpos;
    assign _2141 = _2139 == _1597;
    assign _2142 = ~ _2141;
    assign _2104 = ~ _360;
    assign _2103 = _2102 & _399;
    assign _2105 = _2103 & _2104;
    assign _2143 = _2105 & _2142;
    assign _2145 = _2143 & _2144;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2148 <= _1589;
        else
            _2148 <= _2145;
    end
    assign _2095 = _2094 & _360;
    assign _2096 = ~ _2095;
    assign _2091 = g_bitpos == _3523;
    assign g_rx_push = _2086 & _2091;
    assign _2097 = g_rx_push & _2096;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_push_r <= _1589;
        else
            g_push_r <= _2097;
    end
    assign _2149 = g_push_r | _2148;
    assign f_pkt_push1 = _2149 & _2150;
    assign _2176 = f_pkt_push1 & _2175;
    assign f_pkt_acc1 = _2176 & _2189;
    assign _5962 = f_pkt_acc1 ? _5961 : _5959;
    assign _5964 = _5955 ? _1773 : _5962;
    assign _340 = _5964;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2179 <= _1773;
        else
            _2179 <= _340;
    end
    assign _2180 = _2179 < _338;
    assign _2186 = _2180 & _2185;
    assign _2189 = _2186 & _2188;
    assign _6174 = ~ _2189;
    assign _5971 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5973 = _5955 ? _1589 : _5971;
    assign _5975 = _5970 ? _1589 : _5973;
    assign _341 = _5975;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2666 <= _1589;
        else
            _2666 <= _341;
    end
    assign _6167 = _2666 ? _2720 : _2661;
    assign _342 = _2661;
    assign _3450 = ~ _342;
    assign _3448 = ~ _399;
    assign _3449 = _401 & _3448;
    assign _3451 = _3449 ? _3450 : f_tx_empty;
    assign _3471 = ~ _3451;
    assign _5983 = g_bitpos + _2808;
    assign _2082 = g_cnt[5:0];
    assign _2083 = _2082 < _350;
    assign _2084 = ~ _2083;
    assign _2078 = g_cnt[15:6];
    assign _2080 = _2078 == _1601;
    assign _2081 = ~ _2080;
    assign _2085 = _2081 | _2084;
    assign _2086 = _2077 & _2085;
    assign _5984 = _2086 ? _5983 : _5981;
    assign _5985 = _2077 ? _5984 : _5981;
    assign _5986 = _2057 ? _5985 : _5981;
    assign _5987 = _2866 ? _5981 : _5986;
    assign _5977 = g_bitpos + _2808;
    assign _5978 = g_data_left ? _5977 : g_bitpos;
    assign _5979 = _2056 ? g_bitpos : _5978;
    assign _5980 = _2131 ? _5979 : g_bitpos;
    assign _5981 = _2123 ? _5980 : g_bitpos;
    assign _5988 = _2048 ? _5987 : _5981;
    assign _5990 = _2094 ? _1597 : _5988;
    assign _343 = _5990;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_bitpos <= _1597;
        else
            g_bitpos <= _343;
    end
    assign _3445 = g_bitpos == _1597;
    assign _6006 = _6005 ? _6003 : g_lim;
    assign _6007 = g_len_cap ? _6006 : g_lim;
    assign _344 = _6007;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_lim <= _1766;
        else
            g_lim <= _344;
    end
    assign _2074 = { _1766,
                     g_lim };
    assign _346 = host_lane1_frame_bits;
    assign _5998 = g_sr[3:0];
    assign _348 = host_lane1_len_max;
    assign _5999 = _348 < _5998;
    assign _6000 = _5999 ? _348 : _5998;
    assign _6002 = { _1589,
                     _6000,
                     _1597 };
    assign _350 = host_lane1_skip;
    assign _5996 = { _3241,
                     _350 };
    assign _6003 = _5996 + _6002;
    assign _6004 = { _1766,
                     _6003 };
    assign _6005 = _6004 < _346;
    assign _6028 = _6005 ? _2720 : g_len_known;
    assign _352 = host_lane1_len_pos;
    assign _6014 = g_cnt[5:0];
    assign _6015 = _6014 == _352;
    assign _6010 = g_cnt[15:6];
    assign _6012 = _6010 == _1601;
    assign _6008 = ~ _378;
    assign _354 = host_lane1_len_en;
    assign _6009 = _354 & _6008;
    assign _6013 = _6009 & _6012;
    assign _6016 = _6013 & _6015;
    assign _6018 = _6016 ? _2720 : g_len_cap;
    assign _6019 = _2077 ? _6018 : g_len_cap;
    assign _6020 = _2057 ? _6019 : g_len_cap;
    assign _6021 = _2866 ? g_len_cap : _6020;
    assign _6022 = _2048 ? _6021 : g_len_cap;
    assign _6024 = g_len_cap ? _1589 : _6022;
    assign _6026 = _2094 ? _1589 : _6024;
    assign _355 = _6026;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_len_cap <= _1589;
        else
            g_len_cap <= _355;
    end
    assign _6029 = g_len_cap ? _6028 : g_len_known;
    assign _6031 = _2094 ? _1589 : _6029;
    assign _356 = _6031;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_len_known <= _1589;
        else
            g_len_known <= _356;
    end
    assign _2075 = g_len_known ? _2074 : _346;
    assign _6156 = g_cnt + _6873;
    assign _2062 = ~ g_hunt;
    assign _2058 = _2048 & _2057;
    assign _2063 = _2058 & _2062;
    assign _2077 = _2063 & g_data_left;
    assign _6157 = _2077 ? _6156 : _6154;
    assign _6158 = _2057 ? _6157 : _6154;
    assign _6159 = _2866 ? _6154 : _6158;
    assign _6150 = g_cnt + _6873;
    assign _6151 = g_data_left ? _6150 : g_cnt;
    assign _6152 = _2056 ? g_cnt : _6151;
    assign _358 = host_lane1_crc_width;
    assign _6141 = g_left - _5282;
    assign _5257 = ~ g_data_left;
    assign _360 = host_lane1_align;
    assign _6130 = _399 & _360;
    assign _362 = host_lane1_sync_mask;
    assign _364 = host_lane1_sync;
    assign _6033 = _389 == _1757;
    assign _6034 = _6033 ? _1860 : g_prev;
    assign _6035 = _2048 ? _6034 : g_prev;
    assign _6037 = _2094 ? _2720 : _6035;
    assign _365 = _6037;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_prev <= vdd;
        else
            g_prev <= _365;
    end
    assign _2856 = _1860 == g_prev;
    assign _6039 = _6038 ? _1860 : _2852;
    assign _6040 = _2048 ? _2852 : _6039;
    assign _366 = _6040;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2852 <= _1589;
        else
            _2852 <= _366;
    end
    assign _2848 = ~ _1963;
    assign _1962 = ~ g_slip;
    assign _1957 = _1954[17:0];
    assign _1953 = 19'b0000000000000000000;
    assign _1951 = _1888 + _1890;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1954 <= _1953;
        else
            _1954 <= _1951;
    end
    assign _1955 = _1954[18:18];
    assign _1956 = ~ _1955;
    assign _1958 = { _1956,
                     _1957 };
    assign _1949 = _1941[17:0];
    assign _1947 = _1941[18:18];
    assign _1948 = ~ _1947;
    assign _1950 = { _1948,
                     _1949 };
    assign _1959 = _1950 < _1958;
    assign _1944 = _1941[17:0];
    assign _1939 = ~ _1919;
    assign _1938 = ~ _1937;
    assign _1940 = _1938 & _1939;
    assign _1934 = { gnd,
                     g_ph };
    assign _1927 = g_ph == _1711;
    assign _1928 = { _1927,
                     _1927 };
    assign _1929 = { _1928,
                     _1928 };
    assign _1930 = { _1929,
                     _1929 };
    assign _1931 = { _1930,
                     _1930 };
    assign _1932 = { _1931,
                     _1927 };
    assign _1925 = { gnd,
                     _1924 };
    assign _1933 = _1925 | _1932;
    assign _1918 = ~ _1917;
    assign _6109 = ~ g_hoff;
    assign _6106 = _1878 & _1867;
    assign _6107 = _6106 & _1869;
    assign _6108 = _6107 ? _1917 : g_hoff;
    assign _1985 = _1969 < g_ph;
    assign _1986 = ~ _1985;
    assign _1924 = g_ph - _6873;
    assign _6091 = g_ph + _6873;
    assign _6092 = _1989 ? _6091 : g_ph;
    assign _6093 = _1983 ? _1924 : _6092;
    assign _6095 = _1881 ? _1711 : _6093;
    assign _6096 = _1875 ? _1969 : _6095;
    assign _6098 = _6096 + _6873;
    assign _6074 = _6070 == _1666;
    assign _6066 = { gnd,
                     _374 };
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6069 <= _1666;
        else
            _6069 <= _6066;
    end
    assign _6061 = 17'b00000000000000001;
    assign _6060 = { gnd,
                     _374 };
    assign _6062 = _6060 - _6061;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6065 <= _1666;
        else
            _6065 <= _6062;
    end
    assign _368 = host_lane1_div_frac;
    assign _6078 = { gnd,
                     _368 };
    assign _6080 = _6079[7:0];
    assign _6081 = _6076 ? _6080 : _6049;
    assign _6082 = _6046 ? _6081 : _6049;
    assign _6084 = _2094 ? _1766 : _6082;
    assign _369 = _6084;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6049 <= _1766;
        else
            _6049 <= _369;
    end
    assign _6077 = { gnd,
                     _6049 };
    assign _6079 = _6077 + _6078;
    assign _6085 = _6079[8:8];
    assign _6086 = _6076 ? _6085 : g_extra;
    assign _6087 = _6046 ? _6086 : g_extra;
    assign _6089 = _2094 ? _1589 : _6087;
    assign _370 = _6089;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_extra <= _1589;
        else
            g_extra <= _370;
    end
    assign _6070 = g_extra ? _6069 : _6065;
    assign _6056 = { gnd,
                     g_ph };
    assign _6071 = _6056 == _6070;
    assign _1988 = _1963 & _1987;
    assign _1989 = _1988 & g_hoff;
    assign _6054 = ~ _1989;
    assign _1982 = ~ g_hoff;
    assign _1981 = _1963 & _1980;
    assign _1983 = _1981 & _1982;
    assign _6053 = ~ _1983;
    assign _6055 = _6053 & _6054;
    assign _6072 = _6055 & _6071;
    assign _1879 = ~ _1869;
    assign _1880 = _1878 | _1879;
    assign _1881 = _1867 & _1880;
    assign _6075 = _1881 ? _6074 : _6072;
    assign _6051 = ~ _1875;
    assign _6050 = ~ _1848;
    assign _6052 = _6050 & _6051;
    assign _6076 = _6052 & _6075;
    assign _6100 = _6076 ? _1711 : _6098;
    assign _6045 = ~ _1848;
    assign _6042 = _1878 & _1867;
    assign _6041 = _1845 | _1084;
    assign _6043 = _6041 | _6042;
    assign _6044 = _6043 | _2109;
    assign _6046 = _6044 & _6045;
    assign _6101 = _6046 ? _6100 : g_ph;
    assign _6103 = _2094 ? _1711 : _6101;
    assign _371 = _6103;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_ph <= _1711;
        else
            g_ph <= _371;
    end
    assign _1984 = g_ph < _1969;
    assign _1912 = _1904[7:7];
    assign _1911 = _1904[6:6];
    assign _1910 = _1904[5:5];
    assign _1909 = _1904[4:4];
    assign _1908 = _1904[3:3];
    assign _1907 = _1904[2:2];
    assign _1906 = _1904[1:1];
    assign _1905 = _1904[0:0];
    always @* begin
        case (_391)
        0:
            _1913 = _1905;
        1:
            _1913 = _1906;
        2:
            _1913 = _1907;
        3:
            _1913 = _1908;
        4:
            _1913 = _1909;
        5:
            _1913 = _1910;
        6:
            _1913 = _1911;
        default:
            _1913 = _1912;
        endcase
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1916 <= _1589;
        else
            _1916 <= _1913;
    end
    assign _1917 = _1916 == _1860;
    assign _1936 = ~ g_hoff;
    assign _1937 = _1936 & _1917;
    assign _1987 = _1937 ? _1986 : _1984;
    assign _1978 = _1941[17:0];
    assign _1976 = _1941[18:18];
    assign _1977 = ~ _1976;
    assign _1979 = { _1977,
                     _1978 };
    assign _1974 = _1971[17:0];
    assign _1965 = _374[15:1];
    assign _1966 = { _1589,
                     _1965 };
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1969 <= _1711;
        else
            _1969 <= _1966;
    end
    assign _1971 = { gnd,
                     _1969,
                     _1757 };
    assign _1972 = _1971[18:18];
    assign _1973 = ~ _1972;
    assign _1975 = { _1973,
                     _1974 };
    assign _1980 = _1975 < _1979;
    assign _6104 = _1980 | _1987;
    assign _6105 = _1963 & _6104;
    assign _6110 = _6105 ? _6109 : _6108;
    assign _6111 = _1875 ? _1917 : _6110;
    assign _6113 = _2094 ? _1589 : _6111;
    assign _372 = _6113;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_hoff <= _1589;
        else
            g_hoff <= _372;
    end
    assign _1919 = g_hoff & _1918;
    assign _1935 = _1919 ? _1934 : _1933;
    assign _1941 = { _1935,
                     _1940,
                     vdd };
    assign _1942 = _1941[18:18];
    assign _1943 = ~ _1942;
    assign _1945 = { _1943,
                     _1944 };
    assign _1897 = _1894[17:0];
    assign _1890 = { _1597,
                     _374 };
    assign _374 = host_lane1_div_int;
    assign _1886 = _374[15:1];
    assign _1888 = { _3241,
                     _1886,
                     _3241 };
    assign _1891 = _1888 - _1890;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1894 <= _1953;
        else
            _1894 <= _1891;
    end
    assign _1895 = _1894[18:18];
    assign _1896 = ~ _1895;
    assign _1898 = { _1896,
                     _1897 };
    assign _1946 = _1898 < _1945;
    assign _1960 = _1946 & _1959;
    assign _1084 = g_mode == _3162;
    assign _1883 = _1845 | _1084;
    assign _1882 = _1867 & _1869;
    assign _1884 = _1882 & _1883;
    assign _1961 = _1884 & _1960;
    assign _1963 = _1961 & _1962;
    assign _6038 = _1963 | _1875;
    assign _6115 = _6038 ? _2720 : _2846;
    assign _6117 = _2048 ? _1589 : _6115;
    assign _6119 = _2094 ? _1589 : _6117;
    assign _375 = _6119;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2846 <= _1589;
        else
            _2846 <= _375;
    end
    assign _2842 = ~ _1848;
    assign _2843 = _1869 & _2842;
    assign _2847 = _2843 & _2846;
    assign _2849 = _2847 & _2848;
    assign _2853 = _2849 ? _2852 : _1860;
    assign _2841 = _389 == _1757;
    assign _2857 = _2841 ? _2856 : _2853;
    assign _6120 = _2057 ? _5233 : g_sr;
    assign _6121 = _2866 ? g_sr : _6120;
    assign _6122 = _2048 ? _6121 : g_sr;
    assign _6124 = _2094 ? _1711 : _6122;
    assign _376 = _6124;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_sr <= _1711;
        else
            g_sr <= _376;
    end
    assign _5232 = g_sr[14:0];
    assign _5233 = { _5232,
                     _2857 };
    assign _5234 = _5233 ^ _364;
    assign _5235 = _5234 & _362;
    assign _5237 = _5235 == _1711;
    assign _378 = host_lane1_crc_resid;
    assign _5227 = ~ _378;
    assign _5228 = _5227 | g_hunt;
    assign _5238 = _5228 & _5237;
    assign _6126 = _5238 ? _1589 : g_hunt;
    assign _6127 = _2057 ? _6126 : g_hunt;
    assign _6128 = _2866 ? g_hunt : _6127;
    assign _6129 = _2048 ? _6128 : g_hunt;
    assign _6131 = _2094 ? _6130 : _6129;
    assign _379 = _6131;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_hunt <= _1589;
        else
            g_hunt <= _379;
    end
    assign _5255 = ~ g_hunt;
    assign _5254 = _2048 & _2057;
    assign _5256 = _5254 & _5255;
    assign _5258 = _5256 & _5257;
    assign _5259 = _5258 & _2130;
    assign _6142 = _5259 ? _6141 : _6139;
    assign _2057 = ~ _2056;
    assign _6143 = _2057 ? _6142 : _6139;
    assign _6144 = _2866 ? _6139 : _6143;
    assign _6135 = g_left - _5282;
    assign _6136 = g_data_left ? g_left : _6135;
    assign _6137 = _2056 ? g_left : _6136;
    assign _6138 = _2131 ? _6137 : g_left;
    assign _6139 = _2123 ? _6138 : g_left;
    assign _6145 = _2048 ? _6144 : _6139;
    assign _6146 = _6133 ? _358 : _6145;
    assign _6148 = _2094 ? _1737 : _6146;
    assign _380 = _6148;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_left <= _1737;
        else
            g_left <= _380;
    end
    assign _2129 = g_left == _1737;
    assign _2130 = ~ _2129;
    assign _2124 = _2056 | g_data_left;
    assign _2131 = _2124 | _2130;
    assign _6153 = _2131 ? _6152 : g_cnt;
    assign _6154 = _2123 ? _6153 : g_cnt;
    assign _6160 = _2048 ? _6159 : _6154;
    assign _6162 = _2094 ? _1711 : _6160;
    assign _381 = _6162;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_cnt <= _1711;
        else
            g_cnt <= _381;
    end
    assign g_data_left = g_cnt < _2075;
    assign _3442 = ~ _2056;
    assign _3443 = _3442 & g_data_left;
    assign _3446 = _3443 & _3445;
    assign _3470 = _2123 & _3446;
    assign _3472 = _3470 & _3471;
    assign _6163 = ~ _399;
    assign _6164 = _401 & _6163;
    assign _6165 = _6164 & _3472;
    assign _6169 = _6165 ? _1589 : _6167;
    assign _6171 = _5955 ? _1589 : _6169;
    assign _6173 = _5970 ? _1589 : _6171;
    assign _382 = _6173;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2661 <= _1589;
        else
            _2661 <= _382;
    end
    assign _6175 = _2661 | _6174;
    assign _383 = _6175;
    assign _2106 = ~ _399;
    assign _2107 = _401 & _2106;
    assign _2108 = _1878 & _2107;
    assign _2109 = _2108 & _383;
    assign _2110 = _1845 | _2109;
    assign _2112 = _2110 & _2111;
    assign _2123 = _2112 & _2122;
    assign _6193 = _2123 ? _6192 : g_run;
    assign _6211 = _2048 ? _6210 : _6193;
    assign _6213 = _2094 ? _1597 : _6211;
    assign _384 = _6213;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_run <= _1597;
        else
            g_run <= _384;
    end
    assign _2055 = g_run == _251;
    assign _386 = host_lane1_stuff;
    assign _2050 = _386 == _3241;
    assign _2051 = ~ _2050;
    assign _2056 = _2051 & _2055;
    assign _2866 = _2056 & _2865;
    assign _6226 = _2866 ? _6215 : _6225;
    assign _6215 = _1875 ? _1589 : g_slip;
    assign _6227 = _2048 ? _6226 : _6215;
    assign _6229 = _2094 ? _1589 : _6227;
    assign _387 = _6229;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_slip <= _1589;
        else
            g_slip <= _387;
    end
    assign _389 = host_lane1_code;
    assign _1869 = _389 == _1758;
    assign _1866 = ~ _1848;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1863 <= _1589;
        else
            _1863 <= _1860;
    end
    assign _1856 = _553[7:7];
    assign _1855 = _553[6:6];
    assign _1854 = _553[5:5];
    assign _1853 = _553[4:4];
    assign _1852 = _553[3:3];
    assign _1851 = _553[2:2];
    assign _1850 = _553[1:1];
    assign _1849 = _553[0:0];
    assign _391 = host_lane1_data_pin;
    always @* begin
        case (_391)
        0:
            _1857 = _1849;
        1:
            _1857 = _1850;
        2:
            _1857 = _1851;
        3:
            _1857 = _1852;
        4:
            _1857 = _1853;
        5:
            _1857 = _1854;
        6:
            _1857 = _1855;
        default:
            _1857 = _1856;
        endcase
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1860 <= _1589;
        else
            _1860 <= _1857;
    end
    assign _1864 = _1860 ^ _1863;
    assign _1865 = _399 & _1864;
    assign _1867 = _1865 & _1866;
    assign _1870 = _1867 & _1869;
    assign _1871 = _1870 & _1845;
    assign _1875 = _1871 & g_slip;
    assign _1876 = ~ _1875;
    assign _2013 = _1876 & _2012;
    assign _393 = host_lane1_samp_lane;
    assign _1847 = _399 & _393;
    assign _395 = host_lane1_clk_pin_en;
    assign _1848 = _395 | _1847;
    assign _2047 = _1848 ? _2046 : _2013;
    assign _1845 = g_mode == _1758;
    assign _1846 = _1845 & _399;
    assign _2048 = _1846 & _2047;
    assign _6293 = _2048 ? _6292 : _6239;
    assign _2102 = f_lane_cmd == _3524;
    assign _6295 = _2102 ? _3241 : _6293;
    assign _6133 = f_lane_cmd == _3523;
    assign _6302 = _6133 ? _6301 : _6295;
    assign _2094 = f_lane_cmd == _3525;
    assign _6309 = _2094 ? _6308 : _6302;
    assign _2816 = f_lane_cmd == _2778;
    assign _2817 = _2816 | _521;
    assign _6311 = _2817 ? _3241 : _6309;
    assign _396 = _6311;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_mode <= _3241;
        else
            g_mode <= _396;
    end
    assign _1878 = g_mode == _1757;
    assign _2657 = _1878 | _1845;
    assign _5955 = f_lane_cmd == _3525;
    assign _6313 = _5955 ? _2720 : _2655;
    assign _5968 = f_lane_cmd == _2778;
    assign _5966 = f_lane_cmd == _3524;
    assign _5969 = _5966 | _5968;
    assign _5970 = _5969 | _521;
    assign _6315 = _5970 ? _1589 : _6313;
    assign _397 = _6315;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2655 <= _1589;
        else
            _2655 <= _397;
    end
    assign _399 = host_lane1_dir;
    assign _2651 = ~ _399;
    assign _401 = host_pkt1_en;
    assign _2652 = _401 & _2651;
    assign _2656 = _2652 & _2655;
    assign _2658 = _2656 & _2657;
    assign _2663 = _2658 & _2662;
    assign _2668 = _2663 & _2667;
    assign f_pkt_tx_req1 = _2668 & _2189;
    assign _2672 = f_pkt_tx_req1 | _2671;
    assign _1824 = 7'b1000000;
    assign _6319 = _1824 < _403;
    assign _403 = host_spec_locs;
    assign _6317 = _403 == _1753;
    assign _6320 = _6317 | _6319;
    assign _6322 = _6320 ? _1824 : _403;
    assign _6323 = f_spec_we ? _6322 : _1826;
    assign _404 = _6323;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1826 <= _1824;
        else
            _1826 <= _404;
    end
    assign _1828 = { _1826,
                     _1737 };
    assign _2519 = f_pkt_addr0 < _1828;
    assign _2520 = ~ _2519;
    assign _2514 = { gnd,
                     _2511 };
    assign _406 = host_pkt0_start;
    assign _2513 = { gnd,
                     _406 };
    assign f_pkt_addr0 = _2513 + _2514;
    assign _2516 = f_pkt_addr0[12:12];
    assign _2517 = ~ _2516;
    assign _408 = host_pkt0_len;
    assign _6331 = _2511 + _5960;
    assign _6328 = _2511 + _5960;
    assign _6326 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6329 = _6326 ? _6328 : _2511;
    assign _6332 = f_pkt_acc0 ? _6331 : _6329;
    assign _6334 = _6325 ? _1773 : _6332;
    assign _409 = _6334;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2511 <= _1773;
        else
            _2511 <= _409;
    end
    assign _2512 = _2511 < _408;
    assign _2518 = _2512 & _2517;
    assign _2521 = _2518 & _2520;
    assign _2641 = ~ _2640;
    assign _2636 = ~ _2635;
    assign _2631 = _2232 | _2199;
    assign _6342 = _6325 ? _2720 : _2629;
    assign _6344 = _6340 ? _1589 : _6342;
    assign _410 = _6344;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2629 <= _1589;
        else
            _2629 <= _410;
    end
    assign _2625 = ~ _480;
    assign _2626 = _464 & _2625;
    assign _2630 = _2626 & _2629;
    assign _2632 = _2630 & _2631;
    assign _2637 = _2632 & _2636;
    assign _2642 = _2637 & _2641;
    assign f_pkt_tx_req0 = _2642 & _2521;
    assign _2648 = f_pkt_tx_req0 | _2645;
    assign _2649 = ~ _2648;
    assign _2650 = _2624 & _2649;
    assign f_pkt_g1 = _2650 & _2672;
    assign _6347 = f_pkt_g1 ? _1757 : _1758;
    assign _6349 = f_pkt_g0 ? _3241 : _6347;
    assign _411 = _6349;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2171 <= _3241;
        else
            _2171 <= _411;
    end
    assign _2505 = _2171 == _3241;
    assign _2167 = ~ _2166;
    assign f_rmw_go = _2158 & _2167;
    assign f_pkt_wr0 = f_rmw_go & _2505;
    assign _2503 = ~ f_pkt_wv0;
    assign _2507 = _2503 | f_pkt_wr0;
    assign _2498 = _464 & _480;
    assign f_pkt_push0 = _2497 & _2498;
    assign _2508 = f_pkt_push0 & _2507;
    assign f_pkt_acc0 = _2508 & _2521;
    assign _6353 = f_pkt_acc0 ? _2720 : _6351;
    assign _6355 = f_spec_we ? _1589 : _6353;
    assign _412 = _6355;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pkt_wv0 <= _1589;
        else
            f_pkt_wv0 <= _412;
    end
    assign _2644 = _464 & _480;
    assign _2645 = _2644 & f_pkt_wv0;
    assign _6356 = f_pkt_g0 & _2645;
    assign _6358 = _6356 | _6357;
    assign _6360 = _6358 | _6359;
    assign _414 = host_spec_locs_we;
    assign f_spec_we = _414 & _543;
    assign _6362 = f_spec_we ? _1589 : _6360;
    assign _415 = _6362;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2158 <= _1589;
        else
            _2158 <= _415;
    end
    assign _2623 = ~ _2158;
    assign _2164 = ~ f_sweeping;
    assign _417 = host_rec_we;
    assign _2163 = _417 & _543;
    assign f_store_we = _2163 & _2164;
    assign _2160 = f_beat < _2778;
    assign f_fetch_rd = f_in_fetch & _2160;
    assign _2162 = f_fetch_rd | f_sweeping;
    assign _2166 = _2162 | f_store_we;
    assign _2622 = ~ _2166;
    assign _2624 = _2622 & _2623;
    assign f_pkt_g0 = _2624 & _2646;
    assign _6363 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6365 = _6325 ? _1589 : _6363;
    assign _6367 = _6340 ? _1589 : _6365;
    assign _418 = _6367;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2640 <= _1589;
        else
            _2640 <= _418;
    end
    assign _6559 = _2640 ? _2720 : _2635;
    assign _419 = _2635;
    assign _3439 = ~ _419;
    assign _3437 = ~ _480;
    assign _3438 = _464 & _3437;
    assign _3440 = _3438 ? _3439 : f_tx_empty;
    assign _3464 = ~ _3440;
    assign _6375 = g_bitpos_0 + _2808;
    assign _6376 = _2434 ? _6375 : _6373;
    assign _6377 = _2425 ? _6376 : _6373;
    assign _6378 = _2405 ? _6377 : _6373;
    assign _6379 = _2807 ? _6373 : _6378;
    assign _6369 = g_bitpos_0 + _2808;
    assign _6370 = g_data_left_0 ? _6369 : g_bitpos_0;
    assign _6371 = _2404 ? g_bitpos_0 : _6370;
    assign _6372 = _2479 ? _6371 : g_bitpos_0;
    assign _6373 = _2471 ? _6372 : g_bitpos_0;
    assign _6380 = _2396 ? _6379 : _6373;
    assign _6382 = _2442 ? _1597 : _6380;
    assign _420 = _6382;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_bitpos_0 <= _1597;
        else
            g_bitpos_0 <= _420;
    end
    assign _3434 = g_bitpos_0 == _1597;
    assign _6398 = _6397 ? _6395 : g_lim_0;
    assign _6399 = g_len_cap_0 ? _6398 : g_lim_0;
    assign _421 = _6399;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_lim_0 <= _1766;
        else
            g_lim_0 <= _421;
    end
    assign _2422 = { _1766,
                     g_lim_0 };
    assign _423 = host_lane0_frame_bits;
    assign _6390 = g_sr_0[3:0];
    assign _425 = host_lane0_len_max;
    assign _6391 = _425 < _6390;
    assign _6392 = _6391 ? _425 : _6390;
    assign _6394 = { _1589,
                     _6392,
                     _1597 };
    assign _427 = host_lane0_skip;
    assign _6388 = { _3241,
                     _427 };
    assign _6395 = _6388 + _6394;
    assign _6396 = { _1766,
                     _6395 };
    assign _6397 = _6396 < _423;
    assign _6420 = _6397 ? _2720 : g_len_known_0;
    assign _429 = host_lane0_len_pos;
    assign _6406 = g_cnt_0[5:0];
    assign _6407 = _6406 == _429;
    assign _6402 = g_cnt_0[15:6];
    assign _6404 = _6402 == _1601;
    assign _6400 = ~ _457;
    assign _431 = host_lane0_len_en;
    assign _6401 = _431 & _6400;
    assign _6405 = _6401 & _6404;
    assign _6408 = _6405 & _6407;
    assign _6410 = _6408 ? _2720 : g_len_cap_0;
    assign _6411 = _2425 ? _6410 : g_len_cap_0;
    assign _6412 = _2405 ? _6411 : g_len_cap_0;
    assign _6413 = _2807 ? g_len_cap_0 : _6412;
    assign _6414 = _2396 ? _6413 : g_len_cap_0;
    assign _6416 = g_len_cap_0 ? _1589 : _6414;
    assign _6418 = _2442 ? _1589 : _6416;
    assign _432 = _6418;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_len_cap_0 <= _1589;
        else
            g_len_cap_0 <= _432;
    end
    assign _6421 = g_len_cap_0 ? _6420 : g_len_known_0;
    assign _6423 = _2442 ? _1589 : _6421;
    assign _433 = _6423;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_len_known_0 <= _1589;
        else
            g_len_known_0 <= _433;
    end
    assign _2423 = g_len_known_0 ? _2422 : _423;
    assign _6548 = g_cnt_0 + _6873;
    assign _6549 = _2425 ? _6548 : _6546;
    assign _6550 = _2405 ? _6549 : _6546;
    assign _6551 = _2807 ? _6546 : _6550;
    assign _6542 = g_cnt_0 + _6873;
    assign _6543 = g_data_left_0 ? _6542 : g_cnt_0;
    assign _6544 = _2404 ? g_cnt_0 : _6543;
    assign _435 = host_lane0_crc_width;
    assign _6533 = g_left_0 - _5282;
    assign _5339 = ~ g_data_left_0;
    assign _437 = host_lane0_align;
    assign _6522 = _480 & _437;
    assign _439 = host_lane0_sync_mask;
    assign _441 = host_lane0_sync;
    assign _6425 = _474 == _1757;
    assign _6426 = _6425 ? _2214 : g_prev_0;
    assign _6427 = _2396 ? _6426 : g_prev_0;
    assign _6429 = _2442 ? _2720 : _6427;
    assign _442 = _6429;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _442;
    end
    assign _2797 = _2214 == g_prev_0;
    assign _6431 = _6430 ? _2214 : _2793;
    assign _6432 = _2396 ? _2793 : _6431;
    assign _443 = _6432;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2793 <= _1589;
        else
            _2793 <= _443;
    end
    assign _2789 = ~ _2314;
    assign _2313 = ~ g_slip_0;
    assign _2308 = _2305[17:0];
    assign _2302 = _2242 + _2244;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2305 <= _1953;
        else
            _2305 <= _2302;
    end
    assign _2306 = _2305[18:18];
    assign _2307 = ~ _2306;
    assign _2309 = { _2307,
                     _2308 };
    assign _2300 = _2292[17:0];
    assign _2298 = _2292[18:18];
    assign _2299 = ~ _2298;
    assign _2301 = { _2299,
                     _2300 };
    assign _2310 = _2301 < _2309;
    assign _2295 = _2292[17:0];
    assign _2290 = ~ _2270;
    assign _2289 = ~ _2288;
    assign _2291 = _2289 & _2290;
    assign _2285 = { gnd,
                     g_ph_0 };
    assign _2278 = g_ph_0 == _1711;
    assign _2279 = { _2278,
                     _2278 };
    assign _2280 = { _2279,
                     _2279 };
    assign _2281 = { _2280,
                     _2280 };
    assign _2282 = { _2281,
                     _2281 };
    assign _2283 = { _2282,
                     _2278 };
    assign _2276 = { gnd,
                     _2275 };
    assign _2284 = _2276 | _2283;
    assign _2269 = ~ _2268;
    assign _6501 = ~ g_hoff_0;
    assign _6498 = _2232 & _2221;
    assign _6499 = _6498 & _2223;
    assign _6500 = _6499 ? _2268 : g_hoff_0;
    assign _2336 = _2320 < g_ph_0;
    assign _2337 = ~ _2336;
    assign _2275 = g_ph_0 - _6873;
    assign _6483 = g_ph_0 + _6873;
    assign _6484 = _2340 ? _6483 : g_ph_0;
    assign _6485 = _2334 ? _2275 : _6484;
    assign _6487 = _2235 ? _1711 : _6485;
    assign _6488 = _2229 ? _2320 : _6487;
    assign _6490 = _6488 + _6873;
    assign _6466 = _6462 == _1666;
    assign _6458 = { gnd,
                     _453 };
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6461 <= _1666;
        else
            _6461 <= _6458;
    end
    assign _6452 = { gnd,
                     _453 };
    assign _6454 = _6452 - _6061;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6457 <= _1666;
        else
            _6457 <= _6454;
    end
    assign _445 = host_lane0_div_frac;
    assign _6470 = { gnd,
                     _445 };
    assign _6472 = _6471[7:0];
    assign _6473 = _6468 ? _6472 : _6441;
    assign _6474 = _6438 ? _6473 : _6441;
    assign _6476 = _2442 ? _1766 : _6474;
    assign _446 = _6476;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6441 <= _1766;
        else
            _6441 <= _446;
    end
    assign _6469 = { gnd,
                     _6441 };
    assign _6471 = _6469 + _6470;
    assign _6477 = _6471[8:8];
    assign _6478 = _6468 ? _6477 : g_extra_0;
    assign _6479 = _6438 ? _6478 : g_extra_0;
    assign _6481 = _2442 ? _1589 : _6479;
    assign _447 = _6481;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_extra_0 <= _1589;
        else
            g_extra_0 <= _447;
    end
    assign _6462 = g_extra_0 ? _6461 : _6457;
    assign _6448 = { gnd,
                     g_ph_0 };
    assign _6463 = _6448 == _6462;
    assign _2339 = _2314 & _2338;
    assign _2340 = _2339 & g_hoff_0;
    assign _6446 = ~ _2340;
    assign _2333 = ~ g_hoff_0;
    assign _2332 = _2314 & _2331;
    assign _2334 = _2332 & _2333;
    assign _6445 = ~ _2334;
    assign _6447 = _6445 & _6446;
    assign _6464 = _6447 & _6463;
    assign _2233 = ~ _2223;
    assign _2234 = _2232 | _2233;
    assign _2235 = _2221 & _2234;
    assign _6467 = _2235 ? _6466 : _6464;
    assign _6443 = ~ _2229;
    assign _6442 = ~ _2202;
    assign _6444 = _6442 & _6443;
    assign _6468 = _6444 & _6467;
    assign _6492 = _6468 ? _1711 : _6490;
    assign _6437 = ~ _2202;
    assign _6434 = _2232 & _2221;
    assign _6433 = _2199 | _1070;
    assign _6435 = _6433 | _6434;
    assign _6436 = _6435 | _2457;
    assign _6438 = _6436 & _6437;
    assign _6493 = _6438 ? _6492 : g_ph_0;
    assign _6495 = _2442 ? _1711 : _6493;
    assign _448 = _6495;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_ph_0 <= _1711;
        else
            g_ph_0 <= _448;
    end
    assign _2335 = g_ph_0 < _2320;
    assign _2263 = _1904[7:7];
    assign _2262 = _1904[6:6];
    assign _2261 = _1904[5:5];
    assign _2260 = _1904[4:4];
    assign _2259 = _1904[3:3];
    assign _2258 = _1904[2:2];
    assign _2257 = _1904[1:1];
    assign _450 = pins_hn;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1904 <= _1766;
        else
            _1904 <= _450;
    end
    assign _2256 = _1904[0:0];
    always @* begin
        case (_470)
        0:
            _2264 = _2256;
        1:
            _2264 = _2257;
        2:
            _2264 = _2258;
        3:
            _2264 = _2259;
        4:
            _2264 = _2260;
        5:
            _2264 = _2261;
        6:
            _2264 = _2262;
        default:
            _2264 = _2263;
        endcase
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2267 <= _1589;
        else
            _2267 <= _2264;
    end
    assign _2268 = _2267 == _2214;
    assign _2287 = ~ g_hoff_0;
    assign _2288 = _2287 & _2268;
    assign _2338 = _2288 ? _2337 : _2335;
    assign _2329 = _2292[17:0];
    assign _2327 = _2292[18:18];
    assign _2328 = ~ _2327;
    assign _2330 = { _2328,
                     _2329 };
    assign _2325 = _2322[17:0];
    assign _2316 = _453[15:1];
    assign _2317 = { _1589,
                     _2316 };
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2320 <= _1711;
        else
            _2320 <= _2317;
    end
    assign _2322 = { gnd,
                     _2320,
                     _1757 };
    assign _2323 = _2322[18:18];
    assign _2324 = ~ _2323;
    assign _2326 = { _2324,
                     _2325 };
    assign _2331 = _2326 < _2330;
    assign _6496 = _2331 | _2338;
    assign _6497 = _2314 & _6496;
    assign _6502 = _6497 ? _6501 : _6500;
    assign _6503 = _2229 ? _2268 : _6502;
    assign _6505 = _2442 ? _1589 : _6503;
    assign _451 = _6505;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_hoff_0 <= _1589;
        else
            g_hoff_0 <= _451;
    end
    assign _2270 = g_hoff_0 & _2269;
    assign _2286 = _2270 ? _2285 : _2284;
    assign _2292 = { _2286,
                     _2291,
                     vdd };
    assign _2293 = _2292[18:18];
    assign _2294 = ~ _2293;
    assign _2296 = { _2294,
                     _2295 };
    assign _2251 = _2248[17:0];
    assign _2244 = { _1597,
                     _453 };
    assign _453 = host_lane0_div_int;
    assign _2240 = _453[15:1];
    assign _2242 = { _3241,
                     _2240,
                     _3241 };
    assign _2245 = _2242 - _2244;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2248 <= _1953;
        else
            _2248 <= _2245;
    end
    assign _2249 = _2248[18:18];
    assign _2250 = ~ _2249;
    assign _2252 = { _2250,
                     _2251 };
    assign _2297 = _2252 < _2296;
    assign _2311 = _2297 & _2310;
    assign _1070 = g_mode_0 == _3162;
    assign _2237 = _2199 | _1070;
    assign _2236 = _2221 & _2223;
    assign _2238 = _2236 & _2237;
    assign _2312 = _2238 & _2311;
    assign _2314 = _2312 & _2313;
    assign _6430 = _2314 | _2229;
    assign _6507 = _6430 ? _2720 : _2787;
    assign _6509 = _2396 ? _1589 : _6507;
    assign _6511 = _2442 ? _1589 : _6509;
    assign _454 = _6511;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2787 <= _1589;
        else
            _2787 <= _454;
    end
    assign _2783 = ~ _2202;
    assign _2784 = _2223 & _2783;
    assign _2788 = _2784 & _2787;
    assign _2790 = _2788 & _2789;
    assign _2794 = _2790 ? _2793 : _2214;
    assign _2782 = _474 == _1757;
    assign _2798 = _2782 ? _2797 : _2794;
    assign _6512 = _2405 ? _5318 : g_sr_0;
    assign _6513 = _2807 ? g_sr_0 : _6512;
    assign _6514 = _2396 ? _6513 : g_sr_0;
    assign _6516 = _2442 ? _1711 : _6514;
    assign _455 = _6516;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_sr_0 <= _1711;
        else
            g_sr_0 <= _455;
    end
    assign _5317 = g_sr_0[14:0];
    assign _5318 = { _5317,
                     _2798 };
    assign _5319 = _5318 ^ _441;
    assign _5320 = _5319 & _439;
    assign _5322 = _5320 == _1711;
    assign _457 = host_lane0_crc_resid;
    assign _5312 = ~ _457;
    assign _5313 = _5312 | g_hunt_0;
    assign _5323 = _5313 & _5322;
    assign _6518 = _5323 ? _1589 : g_hunt_0;
    assign _6519 = _2405 ? _6518 : g_hunt_0;
    assign _6520 = _2807 ? g_hunt_0 : _6519;
    assign _6521 = _2396 ? _6520 : g_hunt_0;
    assign _6523 = _2442 ? _6522 : _6521;
    assign _458 = _6523;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_hunt_0 <= _1589;
        else
            g_hunt_0 <= _458;
    end
    assign _5337 = ~ g_hunt_0;
    assign _5336 = _2396 & _2405;
    assign _5338 = _5336 & _5337;
    assign _5340 = _5338 & _5339;
    assign _5341 = _5340 & _2478;
    assign _6534 = _5341 ? _6533 : _6531;
    assign _2405 = ~ _2404;
    assign _6535 = _2405 ? _6534 : _6531;
    assign _6536 = _2807 ? _6531 : _6535;
    assign _6527 = g_left_0 - _5282;
    assign _6528 = g_data_left_0 ? g_left_0 : _6527;
    assign _6529 = _2404 ? g_left_0 : _6528;
    assign _6530 = _2479 ? _6529 : g_left_0;
    assign _6531 = _2471 ? _6530 : g_left_0;
    assign _6537 = _2396 ? _6536 : _6531;
    assign _6538 = _6525 ? _435 : _6537;
    assign _6540 = _2442 ? _1737 : _6538;
    assign _459 = _6540;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_left_0 <= _1737;
        else
            g_left_0 <= _459;
    end
    assign _2477 = g_left_0 == _1737;
    assign _2478 = ~ _2477;
    assign _2472 = _2404 | g_data_left_0;
    assign _2479 = _2472 | _2478;
    assign _6545 = _2479 ? _6544 : g_cnt_0;
    assign _6546 = _2471 ? _6545 : g_cnt_0;
    assign _6552 = _2396 ? _6551 : _6546;
    assign _6554 = _2442 ? _1711 : _6552;
    assign _460 = _6554;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_cnt_0 <= _1711;
        else
            g_cnt_0 <= _460;
    end
    assign g_data_left_0 = g_cnt_0 < _2423;
    assign _3431 = ~ _2404;
    assign _3432 = _3431 & g_data_left_0;
    assign _3435 = _3432 & _3434;
    assign _3463 = _2471 & _3435;
    assign _3465 = _3463 & _3464;
    assign _6555 = ~ _480;
    assign _6556 = _464 & _6555;
    assign _6557 = _6556 & _3465;
    assign _6561 = _6557 ? _1589 : _6559;
    assign _6325 = f_lane_cmd == _2808;
    assign _6563 = _6325 ? _1589 : _6561;
    assign _6338 = f_lane_cmd == _2778;
    assign _6336 = f_lane_cmd == _2777;
    assign _6339 = _6336 | _6338;
    assign _6340 = _6339 | _521;
    assign _6565 = _6340 ? _1589 : _6563;
    assign _461 = _6565;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2635 <= _1589;
        else
            _2635 <= _461;
    end
    assign _6567 = _2635 | _6566;
    assign _462 = _6567;
    assign _2454 = ~ _480;
    assign _464 = host_pkt0_en;
    assign _2455 = _464 & _2454;
    assign _2232 = g_mode_0 == _1757;
    assign _2456 = _2232 & _2455;
    assign _2457 = _2456 & _462;
    assign _2458 = _2199 | _2457;
    assign _2460 = _2458 & _2459;
    assign _2471 = _2460 & _2470;
    assign _6585 = _2471 ? _6584 : g_run_0;
    assign _6603 = _2396 ? _6602 : _6585;
    assign _6605 = _2442 ? _1597 : _6603;
    assign _465 = _6605;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_run_0 <= _1597;
        else
            g_run_0 <= _465;
    end
    assign _2403 = g_run_0 == _241;
    assign _467 = host_lane0_stuff;
    assign _2398 = _467 == _3241;
    assign _2399 = ~ _2398;
    assign _2404 = _2399 & _2403;
    assign _2807 = _2404 & _2806;
    assign _6618 = _2807 ? _6607 : _6617;
    assign _6607 = _2229 ? _1589 : g_slip_0;
    assign _6619 = _2396 ? _6618 : _6607;
    assign _6621 = _2442 ? _1589 : _6619;
    assign _468 = _6621;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_slip_0 <= _1589;
        else
            g_slip_0 <= _468;
    end
    assign _2223 = _474 == _1758;
    assign _2220 = ~ _2202;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2217 <= _1589;
        else
            _2217 <= _2214;
    end
    assign _2210 = _553[7:7];
    assign _2209 = _553[6:6];
    assign _2208 = _553[5:5];
    assign _2207 = _553[4:4];
    assign _2206 = _553[3:3];
    assign _2205 = _553[2:2];
    assign _2204 = _553[1:1];
    assign _2203 = _553[0:0];
    assign _470 = host_lane0_data_pin;
    always @* begin
        case (_470)
        0:
            _2211 = _2203;
        1:
            _2211 = _2204;
        2:
            _2211 = _2205;
        3:
            _2211 = _2206;
        4:
            _2211 = _2207;
        5:
            _2211 = _2208;
        6:
            _2211 = _2209;
        default:
            _2211 = _2210;
        endcase
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _2214 <= _1589;
        else
            _2214 <= _2211;
    end
    assign _2218 = _2214 ^ _2217;
    assign _2219 = _480 & _2218;
    assign _2221 = _2219 & _2220;
    assign _2224 = _2221 & _2223;
    assign _2225 = _2224 & _2199;
    assign _2229 = _2225 & g_slip_0;
    assign _2230 = ~ _2229;
    assign _2364 = _2230 & _2363;
    assign _472 = host_lane0_samp_lane;
    assign _2201 = _480 & _472;
    assign _2202 = _476 | _2201;
    assign _2395 = _2202 ? _2394 : _2364;
    assign _474 = host_lane0_code;
    assign _2765 = _474 == _1758;
    assign _2766 = ~ _2765;
    assign _476 = host_lane0_clk_pin_en;
    assign _2762 = ~ _476;
    assign _478 = host_lane0_readback;
    assign _480 = host_lane0_dir;
    assign _2759 = ~ _480;
    assign _2760 = _2199 & _2759;
    assign _2761 = _2760 & _478;
    assign _2763 = _2761 & _2762;
    assign _2767 = _2763 & _2766;
    assign _2768 = _2767 & _2395;
    assign _2773 = _2768 & _2772;
    assign _6635 = _2773 ? _3241 : _6633;
    assign _6689 = _2396 ? _6688 : _6635;
    assign _2450 = f_lane_cmd == _2777;
    assign _6691 = _2450 ? _3241 : _6689;
    assign _6525 = f_lane_cmd == _3529;
    assign _6698 = _6525 ? _6697 : _6691;
    assign _2442 = f_lane_cmd == _2808;
    assign _6705 = _2442 ? _6704 : _6698;
    assign _4465 = _1192[90:88];
    assign _4464 = _1186[90:88];
    assign _4463 = _1180[90:88];
    assign _4462 = _601[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4462;
        1:
            f_w_tx_pin = _4463;
        2:
            f_w_tx_pin = _4464;
        default:
            f_w_tx_pin = _4465;
        endcase
    end
    assign _4458 = _1192[87:87];
    assign _4457 = _1186[87:87];
    assign _4456 = _1180[87:87];
    assign _4455 = _601[87:87];
    always @* begin
        case (f_winner)
        0:
            _4459 = _4455;
        1:
            _4459 = _4456;
        2:
            _4459 = _4457;
        default:
            _4459 = _4458;
        endcase
    end
    assign _6622 = ~ _4459;
    assign _6623 = _1728 & _6622;
    assign _6625 = _6623 ? f_w_tx_pin : _1597;
    assign f_lane_cmd = _6625;
    assign _2757 = f_lane_cmd == _2778;
    assign _2758 = _2757 | _521;
    assign _6707 = _2758 ? _3241 : _6705;
    assign _482 = _6707;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_mode_0 <= _3241;
        else
            g_mode_0 <= _482;
    end
    assign _2199 = g_mode_0 == _1758;
    assign _2200 = _2199 & _480;
    assign _2396 = _2200 & _2395;
    assign _2406 = _2396 & _2405;
    assign _2411 = _2406 & _2410;
    assign _2425 = _2411 & g_data_left_0;
    assign _2434 = _2425 & _2433;
    assign g_rx_push_0 = _2434 & _2439;
    assign _2445 = g_rx_push_0 & _2444;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            g_push_r_0 <= _1589;
        else
            g_push_r_0 <= _2445;
    end
    assign _2497 = g_push_r_0 | _2496;
    assign _2879 = _2497 & _2878;
    assign _5501 = _2879 | _2918;
    assign _484 = host_rx_to_tx;
    assign _5502 = _484 & _5501;
    assign _485 = _5502;
    assign _4817 = _485 | _4816;
    assign _4819 = _4817 & _4818;
    assign _6708 = _4819 ^ _5837;
    assign _6714 = _6708 ? _6713 : _486;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6717 <= _1737;
        else
            _6717 <= _6714;
    end
    assign _486 = _6717;
    assign f_tx_empty = _486 == _1737;
    assign _6724 = ~ f_tx_empty;
    assign _6726 = _6724 & f_tx_head_mark;
    assign _6721 = f_a_tx_op == _1758;
    assign _3422 = _671[28:27];
    assign _3420 = _1192[95:94];
    assign _3419 = _1186[95:94];
    assign _3418 = _1180[95:94];
    assign _3417 = _601[95:94];
    always @* begin
        case (f_winner)
        0:
            _3421 = _3417;
        1:
            _3421 = _3418;
        2:
            _3421 = _3419;
        default:
            _3421 = _3420;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3422 : _3421;
    assign _6719 = f_a_tx_op == _1757;
    assign _6722 = _6719 | _6721;
    assign _6723 = f_act_en & _6722;
    assign _6727 = _6723 ? _6726 : f_tx_last;
    assign _487 = _6727;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tx_last <= _1589;
        else
            f_tx_last <= _487;
    end
    assign _1314 = _1180[62:62];
    assign _1313 = _1311 == _2614;
    assign _1315 = _1313 & _1314;
    assign _1316 = _1315 & f_tx_last;
    assign _1317 = ~ _1316;
    assign _1311 = _1180[61:58];
    always @* begin
        case (_1311)
        0:
            _1318 = _1317;
        1:
            _1318 = _1006;
        2:
            _1318 = _1010;
        3:
            _1318 = _1014;
        4:
            _1318 = f_tx_empty;
        5:
            _1318 = _1018;
        6:
            _1318 = f_flag6;
        7:
            _1318 = f_match_a;
        8:
            _1318 = _1070;
        9:
            _1318 = _1073;
        10:
            _1318 = _1076;
        11:
            _1318 = _1079;
        12:
            _1318 = _1084;
        13:
            _1318 = f_flag13;
        14:
            _1318 = _1107;
        default:
            _1318 = f_flag15;
        endcase
    end
    assign _1319 = _1318 ^ _1314;
    assign _1306 = _1180[57:42];
    assign _1308 = _1306 == _1586;
    assign _1296 = _500[105:90];
    assign _1295 = _596[105:90];
    assign _1293 = f_beat == _2777;
    assign _1294 = f_in_fetch & _1293;
    assign _1297 = _1294 ? _1296 : _1295;
    assign _1298 = { gnd,
                     _1297 };
    assign _1299 = _1298 + _1281;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1302 <= _1666;
        else
            _1302 <= _1299;
    end
    assign _1303 = _1302 < _1228;
    assign _1304 = ~ _1303;
    assign _1288 = _1180[41:26];
    assign _1290 = _1288 == _1711;
    assign _1281 = { _1645,
                     _1280 };
    assign _1233 = _500[89:74];
    assign _1232 = _596[89:74];
    assign _1230 = f_beat == _2777;
    assign _1231 = f_in_fetch & _1230;
    assign _1234 = _1231 ? _1233 : _1232;
    assign _1235 = { gnd,
                     _1234 };
    assign _1282 = _1235 + _1281;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _1285 <= _1666;
        else
            _1285 <= _1282;
    end
    assign gnd = 1'b0;
    assign _1228 = { gnd,
                     _1225 };
    assign _1286 = _1228 < _1285;
    assign _1287 = ~ _1286;
    assign _1291 = _1287 | _1290;
    assign _1305 = _1291 & _1304;
    assign _6757 = { _1604,
                     _6756 };
    assign _6750 = f_pre_fix & f_tick;
    assign _6751 = { _6876,
                     _6750 };
    assign _6747 = _637 + _6873;
    assign _6743 = _637 == _1586;
    assign _6744 = ~ _6743;
    assign _6745 = f_tick & _6744;
    assign _6748 = _6745 ? _6747 : _637;
    assign _6740 = f_ent_rst[2:2];
    assign _6741 = f_pre_fix & _6740;
    assign _6752 = _6741 ? _6751 : _6748;
    assign _6735 = f_a_rst[2:2];
    assign _6736 = f_act_en & _6735;
    assign _6758 = _6736 ? _6757 : _6752;
    assign _6760 = _2716 ? _1711 : _6758;
    assign _488 = _6760;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _637 <= _1711;
        else
            _637 <= _488;
    end
    assign _1565 = _1535[0:0];
    assign _1567 = _1565 ? _954 : _1597;
    assign _1562 = _1535[1:1];
    assign _1564 = _1562 ? _921 : _1597;
    assign _1568 = _1564 < _1567;
    assign _1569 = _1568 ? _1567 : _1564;
    assign _1557 = _1535[2:2];
    assign _1559 = _1557 ? _886 : _1597;
    assign _1554 = _1535[3:3];
    assign _1556 = _1554 ? _853 : _1597;
    assign _1560 = _1556 < _1559;
    assign _1561 = _1560 ? _1559 : _1556;
    assign _1570 = _1561 < _1569;
    assign _1571 = _1570 ? _1569 : _1561;
    assign _1547 = _1535[4:4];
    assign _1549 = _1547 ? _816 : _1597;
    assign _1544 = _1535[5:5];
    assign _1546 = _1544 ? _783 : _1597;
    assign _1550 = _1546 < _1549;
    assign _1551 = _1550 ? _1549 : _1546;
    assign _1539 = _1535[6:6];
    assign _1541 = _1539 ? _748 : _1597;
    assign _1534 = _500[39:32];
    assign _1533 = _590[39:32];
    assign _1531 = f_beat == _2778;
    assign _1532 = f_in_fetch & _1531;
    assign _1535 = _1532 ? _1534 : _1533;
    assign _1536 = _1535[7:7];
    assign _1538 = _1536 ? _715 : _1597;
    assign _1542 = _1538 < _1541;
    assign _1543 = _1542 ? _1541 : _1538;
    assign _1552 = _1543 < _1551;
    assign _1553 = _1552 ? _1551 : _1543;
    assign _1572 = _1553 < _1571;
    assign _1573 = _1572 ? _1571 : _1553;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_adjage3 <= _1597;
        else
            f_adjage3 <= _1573;
    end
    assign _1429 = _1399[0:0];
    assign _1431 = _1429 ? _954 : _1597;
    assign _1426 = _1399[1:1];
    assign _1428 = _1426 ? _921 : _1597;
    assign _1432 = _1428 < _1431;
    assign _1433 = _1432 ? _1431 : _1428;
    assign _1421 = _1399[2:2];
    assign _1423 = _1421 ? _886 : _1597;
    assign _1418 = _1399[3:3];
    assign _1420 = _1418 ? _853 : _1597;
    assign _1424 = _1420 < _1423;
    assign _1425 = _1424 ? _1423 : _1420;
    assign _1434 = _1425 < _1433;
    assign _1435 = _1434 ? _1433 : _1425;
    assign _1411 = _1399[4:4];
    assign _1413 = _1411 ? _816 : _1597;
    assign _1408 = _1399[5:5];
    assign _1410 = _1408 ? _783 : _1597;
    assign _1414 = _1410 < _1413;
    assign _1415 = _1414 ? _1413 : _1410;
    assign _1403 = _1399[6:6];
    assign _1405 = _1403 ? _748 : _1597;
    assign _1398 = _500[55:48];
    assign _6763 = f_beat == _3529;
    assign _6764 = _6763 ? _500 : _593;
    assign _6761 = _541 == _1757;
    assign _6765 = _6761 ? _6764 : _593;
    assign _489 = _6765;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _593 <= _589;
        else
            _593 <= _489;
    end
    assign _1397 = _593[55:48];
    assign _1395 = f_beat == _3529;
    assign _1396 = f_in_fetch & _1395;
    assign _1399 = _1396 ? _1398 : _1397;
    assign _1400 = _1399[7:7];
    assign _1402 = _1400 ? _715 : _1597;
    assign _1406 = _1402 < _1405;
    assign _1407 = _1406 ? _1405 : _1402;
    assign _1416 = _1407 < _1415;
    assign _1417 = _1416 ? _1415 : _1407;
    assign _1436 = _1417 < _1435;
    assign _1437 = _1436 ? _1435 : _1417;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_adjage2 <= _1597;
        else
            f_adjage2 <= _1437;
    end
    assign _1272 = _1242[0:0];
    assign _1274 = _1272 ? _954 : _1597;
    assign _1269 = _1242[1:1];
    assign _1271 = _1269 ? _921 : _1597;
    assign _1275 = _1271 < _1274;
    assign _1276 = _1275 ? _1274 : _1271;
    assign _1264 = _1242[2:2];
    assign _1266 = _1264 ? _886 : _1597;
    assign _1261 = _1242[3:3];
    assign _1263 = _1261 ? _853 : _1597;
    assign _1267 = _1263 < _1266;
    assign _1268 = _1267 ? _1266 : _1263;
    assign _1277 = _1268 < _1276;
    assign _1278 = _1277 ? _1276 : _1268;
    assign _1254 = _1242[4:4];
    assign _1256 = _1254 ? _816 : _1597;
    assign _1251 = _1242[5:5];
    assign _1253 = _1251 ? _783 : _1597;
    assign _1257 = _1253 < _1256;
    assign _1258 = _1257 ? _1256 : _1253;
    assign _1246 = _1242[6:6];
    assign _1248 = _1246 ? _748 : _1597;
    assign _1241 = _500[71:64];
    assign _6768 = f_beat == _2777;
    assign _6769 = _6768 ? _500 : _596;
    assign _6766 = _541 == _1757;
    assign _6770 = _6766 ? _6769 : _596;
    assign _490 = _6770;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _596 <= _589;
        else
            _596 <= _490;
    end
    assign _1240 = _596[71:64];
    assign _1238 = f_beat == _2777;
    assign _1239 = f_in_fetch & _1238;
    assign _1242 = _1239 ? _1241 : _1240;
    assign _1243 = _1242[7:7];
    assign _1245 = _1243 ? _715 : _1597;
    assign _1249 = _1245 < _1248;
    assign _1250 = _1249 ? _1248 : _1245;
    assign _1259 = _1250 < _1258;
    assign _1260 = _1259 ? _1258 : _1250;
    assign _1279 = _1260 < _1278;
    assign _1280 = _1279 ? _1278 : _1260;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_adjage1 <= _1597;
        else
            f_adjage1 <= _1280;
    end
    assign _952 = { _3241,
                    f_tick };
    assign _949 = { _3241,
                    f_tick };
    assign _946 = f_tage0 + _2808;
    assign _6772 = _541 == _1758;
    assign _6774 = _6772 ? _1597 : f_tage0;
    assign _6771 = _541 == _1757;
    assign _6775 = _6771 ? _953 : _6774;
    assign _491 = _6775;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage0 <= _1597;
        else
            f_tage0 <= _491;
    end
    assign _941 = f_tage0 == _3523;
    assign _942 = ~ _941;
    assign _936 = f_changed[0:0];
    assign _943 = _936 & _942;
    assign _944 = _943 & f_tick;
    assign _947 = _944 ? _946 : f_tage0;
    assign _933 = f_changed[0:0];
    assign _934 = ~ _933;
    assign _932 = f_chg_now[0:0];
    assign _935 = _932 & _934;
    assign _950 = _935 ? _949 : _947;
    assign _929 = f_changed[0:0];
    assign _928 = f_chg_now[0:0];
    assign _930 = _928 | _929;
    assign _931 = f_pre_fix & _930;
    assign _953 = _931 ? _952 : _950;
    assign _925 = f_changed_all[0:0];
    assign _926 = f_in_fetch & _925;
    assign _954 = _926 ? _953 : _1597;
    assign _923 = _661[0:0];
    assign _955 = _923 ? _954 : _1597;
    assign _919 = { _3241,
                    f_tick };
    assign _916 = { _3241,
                    f_tick };
    assign _913 = f_tage1 + _2808;
    assign _6777 = _541 == _1758;
    assign _6779 = _6777 ? _1597 : f_tage1;
    assign _6776 = _541 == _1757;
    assign _6780 = _6776 ? _920 : _6779;
    assign _492 = _6780;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage1 <= _1597;
        else
            f_tage1 <= _492;
    end
    assign _908 = f_tage1 == _3523;
    assign _909 = ~ _908;
    assign _903 = f_changed[1:1];
    assign _910 = _903 & _909;
    assign _911 = _910 & f_tick;
    assign _914 = _911 ? _913 : f_tage1;
    assign _900 = f_changed[1:1];
    assign _901 = ~ _900;
    assign _899 = f_chg_now[1:1];
    assign _902 = _899 & _901;
    assign _917 = _902 ? _916 : _914;
    assign _896 = f_changed[1:1];
    assign _895 = f_chg_now[1:1];
    assign _897 = _895 | _896;
    assign _898 = f_pre_fix & _897;
    assign _920 = _898 ? _919 : _917;
    assign _892 = f_changed_all[1:1];
    assign _893 = f_in_fetch & _892;
    assign _921 = _893 ? _920 : _1597;
    assign _890 = _661[1:1];
    assign _922 = _890 ? _921 : _1597;
    assign _956 = _922 < _955;
    assign _957 = _956 ? _955 : _922;
    assign _884 = { _3241,
                    f_tick };
    assign _881 = { _3241,
                    f_tick };
    assign _878 = f_tage2 + _2808;
    assign _6782 = _541 == _1758;
    assign _6784 = _6782 ? _1597 : f_tage2;
    assign _6781 = _541 == _1757;
    assign _6785 = _6781 ? _885 : _6784;
    assign _493 = _6785;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage2 <= _1597;
        else
            f_tage2 <= _493;
    end
    assign _873 = f_tage2 == _3523;
    assign _874 = ~ _873;
    assign _868 = f_changed[2:2];
    assign _875 = _868 & _874;
    assign _876 = _875 & f_tick;
    assign _879 = _876 ? _878 : f_tage2;
    assign _865 = f_changed[2:2];
    assign _866 = ~ _865;
    assign _864 = f_chg_now[2:2];
    assign _867 = _864 & _866;
    assign _882 = _867 ? _881 : _879;
    assign _861 = f_changed[2:2];
    assign _860 = f_chg_now[2:2];
    assign _862 = _860 | _861;
    assign _863 = f_pre_fix & _862;
    assign _885 = _863 ? _884 : _882;
    assign _857 = f_changed_all[2:2];
    assign _858 = f_in_fetch & _857;
    assign _886 = _858 ? _885 : _1597;
    assign _855 = _661[2:2];
    assign _887 = _855 ? _886 : _1597;
    assign _851 = { _3241,
                    f_tick };
    assign _848 = { _3241,
                    f_tick };
    assign _845 = f_tage3 + _2808;
    assign _6787 = _541 == _1758;
    assign _6789 = _6787 ? _1597 : f_tage3;
    assign _6786 = _541 == _1757;
    assign _6790 = _6786 ? _852 : _6789;
    assign _494 = _6790;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage3 <= _1597;
        else
            f_tage3 <= _494;
    end
    assign _840 = f_tage3 == _3523;
    assign _841 = ~ _840;
    assign _835 = f_changed[3:3];
    assign _842 = _835 & _841;
    assign _843 = _842 & f_tick;
    assign _846 = _843 ? _845 : f_tage3;
    assign _832 = f_changed[3:3];
    assign _833 = ~ _832;
    assign _831 = f_chg_now[3:3];
    assign _834 = _831 & _833;
    assign _849 = _834 ? _848 : _846;
    assign _828 = f_changed[3:3];
    assign _827 = f_chg_now[3:3];
    assign _829 = _827 | _828;
    assign _830 = f_pre_fix & _829;
    assign _852 = _830 ? _851 : _849;
    assign _824 = f_changed_all[3:3];
    assign _825 = f_in_fetch & _824;
    assign _853 = _825 ? _852 : _1597;
    assign _822 = _661[3:3];
    assign _854 = _822 ? _853 : _1597;
    assign _888 = _854 < _887;
    assign _889 = _888 ? _887 : _854;
    assign _958 = _889 < _957;
    assign _959 = _958 ? _957 : _889;
    assign _814 = { _3241,
                    f_tick };
    assign _811 = { _3241,
                    f_tick };
    assign _808 = f_tage4 + _2808;
    assign _6792 = _541 == _1758;
    assign _6794 = _6792 ? _1597 : f_tage4;
    assign _6791 = _541 == _1757;
    assign _6795 = _6791 ? _815 : _6794;
    assign _495 = _6795;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage4 <= _1597;
        else
            f_tage4 <= _495;
    end
    assign _803 = f_tage4 == _3523;
    assign _804 = ~ _803;
    assign _798 = f_changed[4:4];
    assign _805 = _798 & _804;
    assign _806 = _805 & f_tick;
    assign _809 = _806 ? _808 : f_tage4;
    assign _795 = f_changed[4:4];
    assign _796 = ~ _795;
    assign _794 = f_chg_now[4:4];
    assign _797 = _794 & _796;
    assign _812 = _797 ? _811 : _809;
    assign _791 = f_changed[4:4];
    assign _790 = f_chg_now[4:4];
    assign _792 = _790 | _791;
    assign _793 = f_pre_fix & _792;
    assign _815 = _793 ? _814 : _812;
    assign _787 = f_changed_all[4:4];
    assign _788 = f_in_fetch & _787;
    assign _816 = _788 ? _815 : _1597;
    assign _785 = _661[4:4];
    assign _817 = _785 ? _816 : _1597;
    assign _781 = { _3241,
                    f_tick };
    assign _778 = { _3241,
                    f_tick };
    assign _775 = f_tage5 + _2808;
    assign _6797 = _541 == _1758;
    assign _6799 = _6797 ? _1597 : f_tage5;
    assign _6796 = _541 == _1757;
    assign _6800 = _6796 ? _782 : _6799;
    assign _496 = _6800;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage5 <= _1597;
        else
            f_tage5 <= _496;
    end
    assign _770 = f_tage5 == _3523;
    assign _771 = ~ _770;
    assign _765 = f_changed[5:5];
    assign _772 = _765 & _771;
    assign _773 = _772 & f_tick;
    assign _776 = _773 ? _775 : f_tage5;
    assign _762 = f_changed[5:5];
    assign _763 = ~ _762;
    assign _761 = f_chg_now[5:5];
    assign _764 = _761 & _763;
    assign _779 = _764 ? _778 : _776;
    assign _758 = f_changed[5:5];
    assign _757 = f_chg_now[5:5];
    assign _759 = _757 | _758;
    assign _760 = f_pre_fix & _759;
    assign _782 = _760 ? _781 : _779;
    assign _754 = f_changed_all[5:5];
    assign _755 = f_in_fetch & _754;
    assign _783 = _755 ? _782 : _1597;
    assign _752 = _661[5:5];
    assign _784 = _752 ? _783 : _1597;
    assign _818 = _784 < _817;
    assign _819 = _818 ? _817 : _784;
    assign _746 = { _3241,
                    f_tick };
    assign _743 = { _3241,
                    f_tick };
    assign _740 = f_tage6 + _2808;
    assign _6802 = _541 == _1758;
    assign _6804 = _6802 ? _1597 : f_tage6;
    assign _6801 = _541 == _1757;
    assign _6805 = _6801 ? _747 : _6804;
    assign _497 = _6805;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage6 <= _1597;
        else
            f_tage6 <= _497;
    end
    assign _735 = f_tage6 == _3523;
    assign _736 = ~ _735;
    assign _730 = f_changed[6:6];
    assign _737 = _730 & _736;
    assign _738 = _737 & f_tick;
    assign _741 = _738 ? _740 : f_tage6;
    assign _727 = f_changed[6:6];
    assign _728 = ~ _727;
    assign _726 = f_chg_now[6:6];
    assign _729 = _726 & _728;
    assign _744 = _729 ? _743 : _741;
    assign _723 = f_changed[6:6];
    assign _722 = f_chg_now[6:6];
    assign _724 = _722 | _723;
    assign _725 = f_pre_fix & _724;
    assign _747 = _725 ? _746 : _744;
    assign _719 = f_changed_all[6:6];
    assign _720 = f_in_fetch & _719;
    assign _748 = _720 ? _747 : _1597;
    assign _717 = _661[6:6];
    assign _749 = _717 ? _748 : _1597;
    assign _713 = { _3241,
                    f_tick };
    assign _710 = { _3241,
                    f_tick };
    assign _707 = f_tage7 + _2808;
    assign _6807 = _541 == _1758;
    assign _6809 = _6807 ? _1597 : f_tage7;
    assign _6806 = _541 == _1757;
    assign _6810 = _6806 ? _714 : _6809;
    assign _498 = _6810;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_tage7 <= _1597;
        else
            f_tage7 <= _498;
    end
    assign _690 = f_tage7 == _3523;
    assign _691 = ~ _690;
    assign _685 = f_changed[7:7];
    assign _692 = _685 & _691;
    assign _705 = _692 & f_tick;
    assign _708 = _705 ? _707 : f_tage7;
    assign _682 = f_changed[7:7];
    assign _683 = ~ _682;
    assign _681 = f_chg_now[7:7];
    assign _684 = _681 & _683;
    assign _711 = _684 ? _710 : _708;
    assign _678 = f_changed[7:7];
    assign _677 = f_chg_now[7:7];
    assign _679 = _677 | _678;
    assign _680 = f_pre_fix & _679;
    assign _714 = _680 ? _713 : _711;
    assign _664 = f_changed_all[7:7];
    assign _665 = f_in_fetch & _664;
    assign _715 = _665 ? _714 : _1597;
    assign _660 = _500[87:80];
    assign _500 = ram_rec_rdata;
    assign _6813 = f_beat == _2808;
    assign _6814 = _6813 ? _500 : _599;
    assign _6811 = _541 == _1757;
    assign _6815 = _6811 ? _6814 : _599;
    assign _501 = _6815;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _599 <= _589;
        else
            _599 <= _501;
    end
    assign _659 = _599[87:80];
    assign _657 = f_beat == _2808;
    assign _658 = f_in_fetch & _657;
    assign _661 = _658 ? _660 : _659;
    assign _662 = _661[7:7];
    assign _716 = _662 ? _715 : _1597;
    assign _750 = _716 < _749;
    assign _751 = _750 ? _749 : _716;
    assign _820 = _751 < _819;
    assign _821 = _820 ? _819 : _751;
    assign _960 = _821 < _959;
    assign _961 = _960 ? _959 : _821;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_adjage0 <= _1597;
        else
            f_adjage0 <= _961;
    end
    always @* begin
        case (f_winner)
        0:
            _6754 = f_adjage0;
        1:
            _6754 = f_adjage1;
        2:
            _6754 = f_adjage2;
        default:
            _6754 = f_adjage3;
        endcase
    end
    assign _6756 = f_entry_now ? _1597 : _6754;
    assign _6841 = { _1604,
                     _6756 };
    assign _6837 = f_pre_fix & f_tick;
    assign _6838 = { _6876,
                     _6837 };
    assign _6834 = _634 + _6873;
    assign _6830 = _634 == _1586;
    assign _6831 = ~ _6830;
    assign _702 = 9'b111111111;
    assign _703 = _695 == _702;
    assign _700 = 6'b111111;
    assign _699 = _695[5:0];
    assign _701 = _699 == _700;
    assign _6816 = 9'b000000001;
    assign _6817 = _695 + _6816;
    assign _6819 = _2716 ? _5008 : _6817;
    assign _502 = _6819;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _695 <= _5008;
        else
            _695 <= _502;
    end
    assign _696 = _695[2:0];
    assign _698 = _696 == _3523;
    always @* begin
        case (_672)
        0:
            f_tick = vdd;
        1:
            f_tick = _698;
        2:
            f_tick = _701;
        default:
            f_tick = _703;
        endcase
    end
    assign _6832 = f_tick & _6831;
    assign _6835 = _6832 ? _6834 : _634;
    assign _6821 = _1728 ? _6732 : _1597;
    assign _6822 = f_in_eval ? _6821 : f_ent_rst;
    assign _6824 = _2716 ? _3523 : _6822;
    assign _503 = _6824;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_ent_rst <= _1597;
        else
            f_ent_rst <= _503;
    end
    assign _6827 = f_ent_rst[1:1];
    assign _672 = _671[63:62];
    assign _674 = _672 == _3241;
    assign _675 = ~ _674;
    assign _669 = f_beat == _2777;
    assign _505 = host_pre_entry;
    assign _667 = _505 & f_in_fetch;
    assign _670 = _667 & _669;
    assign f_pre_fix = _670 & _675;
    assign _6828 = f_pre_fix & _6827;
    assign _6839 = _6828 ? _6838 : _6835;
    assign _6825 = f_a_rst[1:1];
    assign _6826 = f_act_en & _6825;
    assign _6842 = _6826 ? _6841 : _6839;
    assign _6844 = _2716 ? _1711 : _6842;
    assign _506 = _6844;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _634 <= _1711;
        else
            _634 <= _506;
    end
    assign _1224 = _1180[25:24];
    always @* begin
        case (_1224)
        0:
            _1225 = f_clk0;
        1:
            _1225 = _634;
        2:
            _1225 = _637;
        default:
            _1225 = _637;
        endcase
    end
    assign _1227 = _1225 == _1586;
    assign _1309 = _1227 ? _1308 : _1305;
    assign _617 = { f_in_eval,
                    f_in_eval };
    assign _618 = { _617,
                    _617 };
    assign _619 = { _618,
                    _618 };
    assign _1192 = f_rec[511:400];
    assign f_chgmask3 = _1192[23:16];
    assign _1186 = f_rec[399:288];
    assign f_chgmask2 = _1186[23:16];
    assign f_chgmask0 = _601[23:16];
    always @* begin
        case (f_winner)
        0:
            _6850 = f_chgmask0;
        1:
            _6850 = f_chgmask1;
        2:
            _6850 = f_chgmask2;
        default:
            _6850 = f_chgmask3;
        endcase
    end
    assign _6851 = _1728 ? _6850 : _1766;
    assign _6852 = ~ _6851;
    assign f_watch = _671[57:50];
    assign _6847 = ~ f_watch;
    assign _6848 = f_changed_all & _6847;
    assign _6853 = _6848 & _6852;
    assign _508 = host_keep_chg;
    assign _6845 = f_in_eval & _508;
    assign _6854 = _6845 ? _6853 : _1766;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _6857 <= _1766;
        else
            _6857 <= _6854;
    end
    assign f_kept = _6857;
    assign _620 = f_kept & _619;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _559 <= _1766;
        else
            _559 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _559;
    assign _6859 = _541 == _1758;
    assign _6861 = _6859 ? _1766 : f_changed;
    assign _6858 = _541 == _1757;
    assign _6862 = _6858 ? f_changed_all : _6861;
    assign _6864 = _2716 ? _1766 : _6862;
    assign _510 = _6864;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_changed <= _1766;
        else
            f_changed <= _510;
    end
    assign _616 = f_changed | f_chg_now;
    assign f_changed_all = _616 | _620;
    assign _1218 = f_changed_all & f_chgmask1;
    assign _1220 = _1218 == _1766;
    assign _1221 = ~ _1220;
    assign f_chgmask1 = _1180[23:16];
    assign _1217 = f_chgmask1 == _1766;
    assign _1222 = _1217 | _1221;
    assign _1211 = _1180[7:0];
    assign _1209 = _1180[15:8];
    assign vdd = 1'b1;
    assign _512 = clear;
    assign _514 = clock;
    assign _516 = pins_in;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _553 <= _1766;
        else
            _553 <= _516;
    end
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pins_s <= _1766;
        else
            f_pins_s <= _553;
    end
    assign _1210 = f_pins_s ^ _1209;
    assign _1212 = _1210 & _1211;
    assign _1214 = _1212 == _1766;
    assign _1180 = f_rec[287:176];
    assign f_valid1 = _1180[111:111];
    assign _1215 = f_valid1 & _1214;
    assign _1223 = _1215 & _1222;
    assign _1310 = _1223 & _1309;
    assign _1320 = _1310 & _1319;
    assign _1359 = _1320 & _1358;
    assign _1360 = f_in_eval & _1359;
    assign _1364 = _1360 & _1363;
    assign f_fire1 = _1364 & _1207;
    assign _1527 = f_fire1 ? _1757 : _1525;
    assign f_winner = f_fire0 ? _3241 : _1527;
    always @* begin
        case (f_winner)
        0:
            _6732 = _6728;
        1:
            _6732 = _6729;
        2:
            _6732 = _6730;
        default:
            _6732 = _6731;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6733 : _6732;
    assign _6865 = f_a_rst[0:0];
    assign _2952 = f_beat == _2778;
    assign f_in_fetch = _541 == _1757;
    assign f_entry_now = f_in_fetch & _2952;
    assign f_act_en = f_entry_now | _1728;
    assign _6866 = f_act_en & _6865;
    assign _6882 = _6866 ? _6881 : _6879;
    assign _6884 = _2716 ? _1711 : _6882;
    assign _517 = _6884;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_clk0 <= _1711;
        else
            f_clk0 <= _517;
    end
    assign _3212 = _671[33:32];
    always @* begin
        case (_3212)
        0:
            _3213 = f_clk0;
        1:
            _3213 = _634;
        2:
            _3213 = _637;
        default:
            _3213 = _637;
        endcase
    end
    assign _3211 = _671[49:34];
    assign _3214 = _3211 < _3213;
    assign _671 = f_rec[63:0];
    assign _3209 = _671[31:31];
    assign _3207 = ~ _1728;
    assign _3208 = f_in_eval & _3207;
    assign _3210 = _3208 & _3209;
    assign _3215 = _3210 & _3214;
    assign _3220 = _3215 & _3219;
    assign _3228 = _3220 | f_unexp_now;
    assign f_viol_now = _3228 | f_amb_now;
    assign _6890 = f_viol_now ? _6889 : f_beat;
    assign _6893 = _1728 ? _6892 : _6890;
    assign _6886 = _541 == _1758;
    assign _6894 = _6886 ? _6893 : f_beat;
    assign _6885 = _541 == _1757;
    assign _6897 = _6885 ? _6896 : _6894;
    assign _6899 = _2716 ? _1597 : _6897;
    assign _518 = _6899;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_beat <= _1597;
        else
            f_beat <= _518;
    end
    assign _6902 = f_beat == _2778;
    assign _6903 = _6902 ? _500 : _590;
    assign _6900 = _541 == _1757;
    assign _6904 = _6900 ? _6903 : _590;
    assign _519 = _6904;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _590 <= _589;
        else
            _590 <= _519;
    end
    assign f_rec = { _590,
                     _593,
                     _596,
                     _599 };
    assign _601 = f_rec[175:64];
    assign f_valid0 = _601[111:111];
    assign _609 = f_valid0 & _608;
    assign _627 = _609 & _626;
    assign _991 = _627 & _990;
    assign _1118 = _991 & _1117;
    assign _1165 = _1118 & _1164;
    assign f_in_eval = _541 == _1758;
    assign _1166 = f_in_eval & _1165;
    assign _1175 = _1166 & _1174;
    assign f_fire0 = _1175 & _1207;
    assign _1617 = f_fire0 | f_fire1;
    assign _1618 = _1617 | f_fire2;
    assign _1728 = _1618 | f_fire3;
    assign _6923 = _1728 ? _6922 : _6920;
    assign _6908 = _541 == _3162;
    assign _6910 = _6908 ? _3241 : _541;
    assign _6906 = _541 == _1758;
    assign _6924 = _6906 ? _6923 : _6910;
    assign _6905 = _541 == _1757;
    assign _6927 = _6905 ? _6926 : _6924;
    assign _521 = host_stop;
    assign _6929 = _521 ? _3241 : _6927;
    assign _6931 = _2716 ? _1757 : _6929;
    assign _522 = _6931;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            _541 <= _3241;
        else
            _541 <= _522;
    end
    assign _543 = _541 == _3241;
    assign _524 = host_verify;
    assign _4546 = _524 & _543;
    assign _4548 = _4546 & _4547;
    assign _6933 = _4548 ? _2720 : f_sweeping;
    assign _6943 = f_sweeping ? _6942 : _6933;
    assign _525 = _6943;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_sweeping <= _1589;
        else
            f_sweeping <= _525;
    end
    assign _6956 = f_sweeping ? _6955 : _6949;
    assign _526 = _6956;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_image_valid <= _1589;
        else
            f_image_valid <= _526;
    end
    assign _528 = host_start;
    assign _2707 = _528 & f_image_valid;
    assign _2713 = _2707 & _2712;
    assign _2716 = _2713 & _2715;
    assign _6989 = _2716 ? _1766 : _6987;
    assign _529 = _6989;
    always @(posedge _514 or posedge _512) begin
        if (_512)
            f_pout <= _1766;
        else
            f_pout <= _529;
    end
    assign _3049 = f_pout[7:7];
    assign _531 = host_pin_src;
    assign _3045 = _531[23:21];
    always @* begin
        case (_3045)
        0:
            _3056 = _3049;
        1:
            _3056 = f_lane0_out;
        2:
            _3056 = _3050;
        3:
            _3056 = _3051;
        4:
            _3056 = _3053;
        5:
            _3056 = f_lane1_out;
        6:
            _3056 = _3054;
        default:
            _3056 = _3055;
        endcase
    end
    assign _533 = host_pin_src_hi;
    assign _3044 = _533[7:7];
    assign _3066 = _3044 ? _3065 : _3056;
    assign _3151 = { _3066,
                     _3078,
                     _3090,
                     _3102,
                     _3114,
                     _3126,
                     _3138,
                     _3150 };
    assign _6991 = _3151 & _6990;
    assign tr_gap = f_tr_gap;
    assign pins_out = _6991;
    assign pins_oe = _4501;
    assign st_running = _4431;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1738;
    assign st_accepting = _4430;
    assign st_taken = _3206;
    assign st_taken_edge = _3245;
    assign st_viol = _3232;
    assign st_viol_kind = _3242;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2881;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4426;
    assign st_rx_empty = _4212;
    assign st_vlog_data = _4210;
    assign st_vlog_empty = _3654;
    assign st_cov_rdata = _3662;
    assign st_irq = _3658;
    assign st_halted_viol = _3614;
    assign st_rx_overflow = _3607;
    assign st_vlog_overflow = _3589;
    assign st_cov_overrun = _3582;
    assign st_host_err = _3542;
    assign st_host_err_cause = _3547;
    assign st_lane_active = _3486;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3481;
    assign st_tx_underrun = _3457;
    assign st_digest = _3236;
    assign st_trip = trip_r;
    assign st_drops = _3043;
    assign st_lane_status = _2876;
    assign st_pkt_busy = _268;
    assign st_pkt_rdata = _2734;
    assign st_pkt_cnt = _2728;
    assign st_cnt = _1004;
    assign st_crc = _2727;
    assign st_spec_locs = _1826;
    assign st_trace_ptr = _1813;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _2719;
    assign ram_rec_addr = _2703;
    assign ram_rec_re = _2686;
    assign ram_rec_we = _2620;
    assign ram_rec_wdata = _2619;
    assign ram_cov_addr = _1822;
    assign ram_cov_re = _1810;
    assign ram_cov_we = _1805;
    assign ram_cov_wdata = _1791;

endmodule
