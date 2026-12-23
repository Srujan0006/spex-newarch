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
    host_pre_entry,
    host_lane0_stuff_len,
    host_tx_push,
    host_lane1_stuff_len,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_poly,
    host_lane1_ck_en,
    host_lane1_lsb_first,
    ram_rec_rdata,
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
    input host_pre_entry;
    input [2:0] host_lane0_stuff_len;
    input host_tx_push;
    input [2:0] host_lane1_stuff_len;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [31:0] host_lane1_poly;
    input host_lane1_ck_en;
    input host_lane1_lsb_first;
    input [127:0] ram_rec_rdata;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _593;
    wire [23:0] _596;
    wire [23:0] _597;
    wire [23:0] _1;
    reg [23:0] _594;
    wire [31:0] _1887;
    wire [11:0] _1881;
    wire _1878;
    wire _1879;
    wire [11:0] _1880;
    wire _1882;
    wire [11:0] _1883;
    wire [11:0] _1884;
    wire [11:0] _1870;
    wire [11:0] _1706;
    wire [11:0] _1703;
    wire [12:0] _1700;
    wire [9:0] _1697;
    wire [12:0] _1698;
    wire [12:0] _1699;
    wire [2:0] _1693;
    reg [2:0] _1673;
    wire [2:0] _2;
    reg [2:0] _1694;
    wire [12:0] _1695;
    wire [12:0] _1680;
    wire [12:0] _1679;
    wire [15:0] _1674;
    wire _1678;
    wire [12:0] _1681;
    wire [12:0] _3;
    reg [12:0] _1690;
    wire _1696;
    wire [12:0] _1701;
    wire [12:0] _1687;
    wire _1702;
    wire [11:0] _1705;
    wire _1685;
    wire [15:0] _1682;
    wire _1683;
    wire _4;
    reg _1686;
    wire [11:0] _1707;
    wire [11:0] _5;
    reg [11:0] _1871;
    wire [11:0] _1710;
    reg [1:0] _1676;
    reg [15:0] _1677;
    wire [15:0] _1708;
    wire _1709;
    wire [11:0] _1712;
    wire [11:0] _6;
    reg [11:0] _1868;
    wire _1872;
    wire _1873;
    wire [11:0] _1874;
    wire [11:0] _1865;
    wire _1875;
    wire [11:0] _1876;
    wire [7:0] _1863;
    wire _1864;
    wire [11:0] _1877;
    wire [7:0] _1861;
    wire [7:0] _1860;
    wire [1:0] _1855;
    wire [1:0] _1854;
    wire _1840;
    wire _1835;
    wire _1841;
    wire _7;
    reg _1853;
    wire [1:0] _1856;
    wire [6:0] _1850;
    wire [8:0] _1857;
    wire [7:0] _1848;
    wire [8:0] _1849;
    wire [8:0] _1858;
    wire _1859;
    wire [7:0] _1862;
    wire [31:0] _1885;
    wire [31:0] _9;
    wire [31:0] _1886;
    wire [31:0] _1888;
    wire _1901;
    wire _1902;
    wire _1906;
    wire _1899;
    wire _1894;
    wire _1892;
    wire _1890;
    wire _1889;
    wire _1891;
    wire _1893;
    wire _1895;
    wire f_host_cov_we;
    wire _1904;
    wire _1903;
    wire _1905;
    wire _1907;
    wire [7:0] _13;
    reg [7:0] _1918;
    wire [7:0] _14;
    reg [7:0] _1914;
    wire [7:0] _16;
    wire [7:0] _1911;
    wire [7:0] _1915;
    wire [7:0] _1919;
    wire [127:0] _19;
    wire [7:0] _2719;
    wire [3:0] _2717;
    wire [3:0] _2716;
    wire _2718;
    wire [7:0] _2720;
    wire [7:0] _2714;
    wire [3:0] _2712;
    wire [3:0] _2711;
    wire _2713;
    wire [7:0] _2715;
    wire [7:0] _2709;
    wire [3:0] _2707;
    wire [3:0] _2706;
    wire _2708;
    wire [7:0] _2710;
    wire [7:0] _2704;
    wire [3:0] _2702;
    wire [3:0] _2701;
    wire _2703;
    wire [7:0] _2705;
    wire [7:0] _2699;
    wire [3:0] _2697;
    wire [3:0] _2696;
    wire _2698;
    wire [7:0] _2700;
    wire [7:0] _2694;
    wire [3:0] _2692;
    wire [3:0] _2691;
    wire _2693;
    wire [7:0] _2695;
    wire [7:0] _2689;
    wire [3:0] _2687;
    wire [3:0] _2686;
    wire _2688;
    wire [7:0] _2690;
    wire [7:0] _2684;
    wire [3:0] _2682;
    wire [3:0] _2681;
    wire _2683;
    wire [7:0] _2685;
    wire [7:0] _2679;
    wire [3:0] _2677;
    wire [3:0] _2676;
    wire _2678;
    wire [7:0] _2680;
    wire [7:0] _2674;
    wire [3:0] _2672;
    wire [3:0] _2671;
    wire _2673;
    wire [7:0] _2675;
    wire [7:0] _2669;
    wire [3:0] _2667;
    wire [3:0] _2666;
    wire _2668;
    wire [7:0] _2670;
    wire [7:0] _2664;
    wire [3:0] _2662;
    wire [3:0] _2661;
    wire _2663;
    wire [7:0] _2665;
    wire [7:0] _2659;
    wire [3:0] _2657;
    wire [3:0] _2656;
    wire _2658;
    wire [7:0] _2660;
    wire [7:0] _2654;
    wire [3:0] _2652;
    wire [3:0] _2651;
    wire _2653;
    wire [7:0] _2655;
    wire [7:0] _2649;
    wire [3:0] _2647;
    wire [3:0] _2646;
    wire _2648;
    wire [7:0] _2650;
    wire [7:0] _21;
    wire [7:0] _1937;
    wire [7:0] _22;
    reg [7:0] _1936;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2297;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2629;
    wire [7:0] _26;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2644;
    wire [7:0] _2643;
    wire [3:0] _2641;
    wire [3:0] _2640;
    wire _2642;
    wire [7:0] _2645;
    wire [127:0] _2721;
    wire [127:0] _2722;
    wire _2723;
    wire _2777;
    wire _2788;
    wire _2724;
    wire _2789;
    wire _2804;
    wire [1:0] _2823;
    wire [1:0] _2822;
    wire [1:0] _2824;
    wire [2:0] f_beat;
    wire [1:0] _2826;
    wire [7:0] _2827;
    wire [7:0] _2820;
    wire [7:0] _31;
    wire [1:0] _2813;
    wire [7:0] _2814;
    wire [7:0] _2812;
    wire [7:0] _2815;
    wire [7:0] _2816;
    wire [7:0] _2821;
    wire [7:0] _2828;
    wire _2845;
    wire _2846;
    wire _2847;
    wire _2849;
    wire _33;
    reg _2844;
    wire [23:0] _2853;
    wire [7:0] _2880;
    wire [7:0] _41;
    reg [7:0] _2859;
    wire [2:0] _2933;
    wire [2:0] _2934;
    wire [2:0] _2903;
    wire [2:0] _2902;
    wire [2:0] _2904;
    wire [2:0] _2905;
    wire [2:0] _2935;
    wire [2:0] _2937;
    wire [2:0] _2939;
    wire [2:0] _44;
    reg [2:0] _2901;
    wire [7:0] _3000;
    wire [2:0] _2993;
    wire [2:0] _2963;
    wire [2:0] _2964;
    wire [2:0] _2994;
    wire [2:0] _2996;
    wire [2:0] _2998;
    wire [2:0] _45;
    reg [2:0] _2960;
    wire [7:0] _2999;
    wire [15:0] _3001;
    wire [7:0] _3029;
    wire [7:0] _3030;
    wire _3026;
    wire _3027;
    wire _3018;
    wire _3015;
    wire _3016;
    wire _3012;
    wire _3009;
    wire _3010;
    wire _3011;
    wire _3013;
    wire _3017;
    wire _3019;
    wire _3008;
    wire _3020;
    wire _3021;
    wire _3028;
    wire [7:0] _3031;
    wire [7:0] _3033;
    wire [7:0] _47;
    reg [7:0] _3024;
    wire [7:0] _3069;
    wire _3065;
    wire _3066;
    wire _3057;
    wire _3054;
    wire _3055;
    wire _3051;
    wire _3048;
    wire _3049;
    wire _3050;
    wire _3052;
    wire _3056;
    wire _3058;
    wire _3007;
    wire _3046;
    wire _3047;
    wire _3059;
    wire _3060;
    wire _3067;
    wire [7:0] _3070;
    wire [7:0] _3072;
    wire [7:0] _48;
    reg [7:0] _3063;
    wire [7:0] _3130;
    wire _3126;
    wire _3127;
    wire _3120;
    wire _3121;
    wire _3128;
    wire [7:0] _3131;
    wire [7:0] _3133;
    wire [7:0] _49;
    reg [7:0] _3124;
    wire [7:0] _3145;
    wire _3141;
    wire _3142;
    wire _3143;
    wire [7:0] _3146;
    wire [7:0] _3148;
    wire [7:0] _50;
    reg [7:0] _3139;
    wire [7:0] _3165;
    wire _3161;
    wire _3162;
    wire _3156;
    wire _3163;
    wire [7:0] _3166;
    wire _52;
    wire [7:0] _3168;
    wire [7:0] _53;
    reg [7:0] _3159;
    wire [39:0] _3169;
    wire _3319;
    wire _3320;
    wire _3317;
    wire _3321;
    reg [7:0] _3311;
    wire [7:0] _3302;
    wire [7:0] _3303;
    wire [7:0] _3304;
    reg [7:0] _3307;
    wire [7:0] _3294;
    wire [7:0] _55;
    wire [7:0] _3295;
    reg [7:0] _3298;
    wire [7:0] _3308;
    wire [7:0] _3312;
    wire _3314;
    wire _3315;
    wire _3291;
    wire _3292;
    wire [1:0] _3288;
    wire _3289;
    wire _3293;
    wire _3285;
    wire [5:0] _3283;
    wire _3284;
    wire _3286;
    wire _3282;
    wire _3287;
    wire [3:0] f_trip_now;
    wire [3:0] _3323;
    wire [3:0] _3325;
    wire [3:0] _56;
    reg [3:0] trip_r;
    wire [31:0] _3361;
    wire [31:0] _3537;
    wire _3535;
    wire [31:0] _3538;
    wire _3527;
    wire [31:0] _3530;
    wire _3519;
    wire [31:0] _3522;
    wire _3511;
    wire [31:0] _3514;
    wire _3503;
    wire [31:0] _3506;
    wire _3495;
    wire [31:0] _3498;
    wire _3487;
    wire [31:0] _3490;
    wire _3479;
    wire [31:0] _3482;
    wire _3471;
    wire [31:0] _3474;
    wire _3463;
    wire [31:0] _3466;
    wire _3455;
    wire [31:0] _3458;
    wire _3447;
    wire [31:0] _3450;
    wire _3439;
    wire [31:0] _3442;
    wire _3431;
    wire [31:0] _3434;
    wire _3423;
    wire [31:0] _3426;
    wire _3415;
    wire [31:0] _3418;
    wire _3407;
    wire [31:0] _3410;
    wire _3399;
    wire [31:0] _3402;
    wire _3391;
    wire [31:0] _3394;
    wire _3383;
    wire [31:0] _3386;
    wire [7:0] _3375;
    wire [5:0] _3374;
    wire [1:0] _3372;
    wire [1:0] _3373;
    wire [19:0] _3376;
    wire [31:0] _3378;
    wire [31:0] _3379;
    wire [30:0] _3380;
    wire [31:0] _3382;
    wire [31:0] _3387;
    wire [30:0] _3388;
    wire [31:0] _3390;
    wire [31:0] _3395;
    wire [30:0] _3396;
    wire [31:0] _3398;
    wire [31:0] _3403;
    wire [30:0] _3404;
    wire [31:0] _3406;
    wire [31:0] _3411;
    wire [30:0] _3412;
    wire [31:0] _3414;
    wire [31:0] _3419;
    wire [30:0] _3420;
    wire [31:0] _3422;
    wire [31:0] _3427;
    wire [30:0] _3428;
    wire [31:0] _3430;
    wire [31:0] _3435;
    wire [30:0] _3436;
    wire [31:0] _3438;
    wire [31:0] _3443;
    wire [30:0] _3444;
    wire [31:0] _3446;
    wire [31:0] _3451;
    wire [30:0] _3452;
    wire [31:0] _3454;
    wire [31:0] _3459;
    wire [30:0] _3460;
    wire [31:0] _3462;
    wire [31:0] _3467;
    wire [30:0] _3468;
    wire [31:0] _3470;
    wire [31:0] _3475;
    wire [30:0] _3476;
    wire [31:0] _3478;
    wire [31:0] _3483;
    wire [30:0] _3484;
    wire [31:0] _3486;
    wire [31:0] _3491;
    wire [30:0] _3492;
    wire [31:0] _3494;
    wire [31:0] _3499;
    wire [30:0] _3500;
    wire [31:0] _3502;
    wire [31:0] _3507;
    wire [30:0] _3508;
    wire [31:0] _3510;
    wire [31:0] _3515;
    wire [30:0] _3516;
    wire [31:0] _3518;
    wire [31:0] _3523;
    wire [30:0] _3524;
    wire [31:0] _3526;
    wire [31:0] _3531;
    wire [30:0] _3532;
    wire [31:0] _3534;
    wire [31:0] _3539;
    wire _3359;
    wire [31:0] _3540;
    reg _3328;
    wire _3329;
    wire [31:0] _3542;
    wire [31:0] _58;
    reg [31:0] _3362;
    wire _3575;
    wire _3580;
    wire _3564;
    wire _3569;
    wire _3581;
    wire _3557;
    wire _3558;
    wire _3582;
    wire _3587;
    wire _3589;
    wire _60;
    reg _3585;
    wire _3590;
    wire _3606;
    wire _3611;
    wire _3613;
    wire _62;
    reg _3609;
    wire [1:0] _3614;
    wire [2:0] _3676;
    wire [2:0] _3678;
    wire [2:0] _67;
    reg [2:0] _3675;
    wire _3671;
    wire [2:0] _3661;
    wire [2:0] _3657;
    wire [2:0] _3658;
    wire [2:0] _3662;
    wire [2:0] _3653;
    wire [2:0] _3652;
    wire [2:0] _3654;
    wire [2:0] _3651;
    wire [2:0] _3655;
    wire [2:0] _3663;
    wire _3646;
    wire _3642;
    wire _3643;
    wire _3644;
    wire _3645;
    wire _3647;
    wire _3648;
    wire _3635;
    wire _3636;
    wire _3634;
    wire _3637;
    wire _3638;
    wire _3639;
    wire _3631;
    wire _3632;
    wire [1:0] _70;
    wire _3629;
    wire _3630;
    wire _3633;
    wire _3640;
    wire _71;
    reg f_tw_v;
    wire _3625;
    wire _3626;
    wire _72;
    reg _1847;
    wire _3622;
    wire _3621;
    wire _3623;
    wire _3619;
    wire _74;
    wire _76;
    wire _3618;
    wire _3620;
    wire _3624;
    wire _3627;
    wire _3616;
    wire _3615;
    wire _3617;
    wire _3628;
    wire _3641;
    wire _3649;
    wire [2:0] _3664;
    wire _3666;
    wire _3667;
    wire _3672;
    wire _3680;
    wire _78;
    wire _3682;
    wire _79;
    reg _3670;
    wire _3154;
    wire [7:0] _3684;
    wire [7:0] _3685;
    wire [7:0] _3687;
    wire [7:0] _81;
    reg [7:0] _1910;
    wire _3694;
    wire _3696;
    wire _83;
    wire _589;
    wire _590;
    wire [23:0] _582;
    wire [23:0] _3690;
    wire [23:0] _3689;
    wire [23:0] _3691;
    wire [23:0] _3692;
    wire [23:0] _84;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _583;
    wire _578;
    wire _584;
    wire _585;
    wire _591;
    wire _3697;
    wire _3699;
    wire _85;
    reg tr_full;
    wire [7:0] _87;
    wire [7:0] _573;
    wire _575;
    wire _576;
    wire _3701;
    wire _3703;
    wire _88;
    reg f_tr_first;
    wire _561;
    wire _556;
    wire _557;
    wire _562;
    wire _577;
    wire _3153;
    wire _3155;
    wire [7:0] _89;
    reg [7:0] _1839;
    wire [7:0] _1836;
    wire _3150;
    wire _3151;
    wire _3704;
    wire _3705;
    wire _90;
    reg _1834;
    wire _3706;
    wire _91;
    reg f_tr_on;
    wire _1830;
    wire _1829;
    wire _1831;
    wire _3149;
    wire _3152;
    wire _3707;
    wire _3712;
    wire _3714;
    wire _92;
    reg _3710;
    wire _3136;
    wire _3719;
    wire _3721;
    wire _94;
    reg _3717;
    wire _3722;
    wire f_pkt_drop1;
    wire _96;
    wire _3724;
    wire f_pkt_drop0;
    wire _97;
    wire _3731;
    wire _3729;
    wire _3118;
    wire _3111;
    wire _3119;
    wire _3044;
    wire _3040;
    wire _3045;
    wire _3726;
    wire _98;
    wire _3727;
    wire _3728;
    wire _3730;
    wire _3732;
    wire _3737;
    wire _3739;
    wire _99;
    reg _3735;
    wire _3744;
    wire _3743;
    wire _3745;
    wire _3746;
    wire _3751;
    wire _103;
    wire _3753;
    wire _3755;
    wire _104;
    reg _3749;
    wire _3761;
    wire _3763;
    wire _3759;
    wire _3765;
    wire _3766;
    wire _3767;
    wire _3757;
    wire _3768;
    wire _3770;
    wire _105;
    reg _3742;
    wire _3785;
    wire [4:0] _107;
    wire [5:0] _3778;
    wire _3779;
    wire _3780;
    wire _109;
    wire _3781;
    wire [4:0] _3773;
    wire [4:0] _3771;
    wire [4:0] _111;
    wire _3772;
    wire [4:0] _3774;
    wire [5:0] _3775;
    wire _3776;
    wire _3777;
    wire _3782;
    wire _3786;
    wire _3787;
    wire _3788;
    wire [31:0] _114;
    wire _3789;
    wire _3790;
    wire [31:0] _3792;
    wire _4337;
    wire _4338;
    wire [47:0] _4335;
    reg [47:0] _4339;
    wire _4331;
    wire _4332;
    reg [47:0] _4333;
    wire _4325;
    wire _4326;
    reg [47:0] _4327;
    wire _4319;
    wire _4320;
    reg [47:0] _4321;
    wire _4313;
    wire _4314;
    reg [47:0] _4315;
    wire _4307;
    wire _4308;
    reg [47:0] _4309;
    wire _4301;
    wire _4302;
    reg [47:0] _4303;
    wire [2:0] _3799;
    wire [2:0] _3800;
    wire [2:0] _117;
    reg [2:0] _3797;
    wire _4295;
    wire _4296;
    wire [2:0] _4268;
    wire [28:0] _3808;
    wire [28:0] _3810;
    wire [28:0] _3811;
    wire [2:0] _3804;
    wire _3806;
    wire [28:0] _3812;
    wire [28:0] _118;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4265;
    wire [2:0] _3830;
    wire _3826;
    wire _3827;
    wire _3824;
    wire _3828;
    wire [2:0] _3831;
    wire _3821;
    wire _3822;
    wire _3819;
    wire _3818;
    wire _3820;
    wire _3823;
    wire [2:0] _3833;
    wire _3814;
    wire [2:0] _3834;
    wire [2:0] _119;
    reg [2:0] _3817;
    wire _4256;
    wire [2:0] _4258;
    wire [2:0] _3851;
    wire _3847;
    wire _3848;
    wire _3845;
    wire _3849;
    wire [2:0] _3852;
    wire _3842;
    wire _3843;
    wire _3840;
    wire _3839;
    wire _3841;
    wire _3844;
    wire [2:0] _3854;
    wire _3835;
    wire [2:0] _3855;
    wire [2:0] _120;
    reg [2:0] _3838;
    wire _4253;
    wire [2:0] _4255;
    wire [2:0] _4259;
    wire [2:0] _3872;
    wire _3868;
    wire _3869;
    wire _3866;
    wire _3870;
    wire [2:0] _3873;
    wire _3863;
    wire _3864;
    wire _3861;
    wire _3860;
    wire _3862;
    wire _3865;
    wire [2:0] _3875;
    wire _3856;
    wire [2:0] _3876;
    wire [2:0] _121;
    reg [2:0] _3859;
    wire _4249;
    wire [2:0] _4251;
    wire [2:0] _3893;
    wire _3889;
    wire _3890;
    wire _3887;
    wire _3891;
    wire [2:0] _3894;
    wire _3884;
    wire _3885;
    wire _3882;
    wire _3881;
    wire _3883;
    wire _3886;
    wire [2:0] _3896;
    wire _3877;
    wire [2:0] _3897;
    wire [2:0] _122;
    reg [2:0] _3880;
    wire _4246;
    wire [2:0] _4248;
    wire [2:0] _4252;
    wire [2:0] _4260;
    wire [2:0] _3914;
    wire _3910;
    wire _3911;
    wire _3908;
    wire _3912;
    wire [2:0] _3915;
    wire _3905;
    wire _3906;
    wire _3903;
    wire _3902;
    wire _3904;
    wire _3907;
    wire [2:0] _3917;
    wire _3898;
    wire [2:0] _3918;
    wire [2:0] _123;
    reg [2:0] _3901;
    wire _4241;
    wire [2:0] _4243;
    wire [2:0] _3935;
    wire _3931;
    wire _3932;
    wire _3929;
    wire _3933;
    wire [2:0] _3936;
    wire _3926;
    wire _3927;
    wire _3924;
    wire _3923;
    wire _3925;
    wire _3928;
    wire [2:0] _3938;
    wire _3919;
    wire [2:0] _3939;
    wire [2:0] _124;
    reg [2:0] _3922;
    wire _4238;
    wire [2:0] _4240;
    wire [2:0] _4244;
    wire [2:0] _3956;
    wire _3952;
    wire _3953;
    wire _3950;
    wire _3954;
    wire [2:0] _3957;
    wire _3947;
    wire _3948;
    wire _3945;
    wire _3944;
    wire _3946;
    wire _3949;
    wire [2:0] _3959;
    wire _3940;
    wire [2:0] _3960;
    wire [2:0] _125;
    reg [2:0] _3943;
    wire _4234;
    wire [2:0] _4236;
    wire [2:0] _3977;
    wire _3973;
    wire _3974;
    wire _3971;
    wire _3975;
    wire [2:0] _3978;
    wire _3968;
    wire _3969;
    wire _3966;
    wire _3965;
    wire _3967;
    wire _3970;
    wire [2:0] _3980;
    wire _3961;
    wire [2:0] _3981;
    wire [2:0] _126;
    reg [2:0] _3964;
    wire _4231;
    wire [2:0] _4233;
    wire [2:0] _4237;
    wire [2:0] _4245;
    wire [2:0] _4261;
    wire _4226;
    wire _4225;
    wire _4227;
    wire _4223;
    wire _4222;
    wire _4224;
    wire _4228;
    wire _4219;
    wire _4218;
    wire _4220;
    wire _4216;
    wire _4215;
    wire _4217;
    wire _4221;
    wire _4229;
    wire [2:0] _4262;
    wire [2:0] _3999;
    wire _3995;
    wire _3996;
    wire _3993;
    wire _3997;
    wire [2:0] _4000;
    wire _3990;
    wire _3991;
    wire _3989;
    wire _3992;
    wire [2:0] _4002;
    wire _3983;
    wire [2:0] _3988;
    wire _3982;
    wire [2:0] _4003;
    wire [2:0] _127;
    reg [2:0] _3986;
    wire _4204;
    wire _4203;
    wire _4205;
    wire [2:0] _4207;
    wire [2:0] _4021;
    wire _4017;
    wire _4018;
    wire _4015;
    wire _4019;
    wire [2:0] _4022;
    wire _4012;
    wire _4013;
    wire _4011;
    wire _4014;
    wire [2:0] _4024;
    wire _4005;
    wire [2:0] _4010;
    wire _4004;
    wire [2:0] _4025;
    wire [2:0] _128;
    reg [2:0] _4008;
    wire _4199;
    wire _4198;
    wire _4200;
    wire [2:0] _4202;
    wire _4208;
    wire [2:0] _4209;
    wire [2:0] _4043;
    wire _4039;
    wire _4040;
    wire _4037;
    wire _4041;
    wire [2:0] _4044;
    wire _4034;
    wire _4035;
    wire _4033;
    wire _4036;
    wire [2:0] _4046;
    wire _4027;
    wire [2:0] _4032;
    wire _4026;
    wire [2:0] _4047;
    wire [2:0] _129;
    reg [2:0] _4030;
    wire _4192;
    wire _4191;
    wire _4193;
    wire [2:0] _4195;
    wire [2:0] _4065;
    wire _4061;
    wire _4062;
    wire _4059;
    wire _4063;
    wire [2:0] _4066;
    wire _4056;
    wire _4057;
    wire _4055;
    wire _4058;
    wire [2:0] _4068;
    wire _4049;
    wire [2:0] _4054;
    wire _4048;
    wire [2:0] _4069;
    wire [2:0] _130;
    reg [2:0] _4052;
    wire _4187;
    wire _4186;
    wire _4188;
    wire [2:0] _4190;
    wire _4196;
    wire [2:0] _4197;
    wire _4210;
    wire [2:0] _4211;
    wire [2:0] _4087;
    wire _4083;
    wire _4084;
    wire _4081;
    wire _4085;
    wire [2:0] _4088;
    wire _4078;
    wire _4079;
    wire _4077;
    wire _4080;
    wire [2:0] _4090;
    wire _4071;
    wire [2:0] _4076;
    wire _4070;
    wire [2:0] _4091;
    wire [2:0] _131;
    reg [2:0] _4074;
    wire _4178;
    wire _4177;
    wire _4179;
    wire [2:0] _4181;
    wire [2:0] _4109;
    wire _4105;
    wire _4106;
    wire _4103;
    wire _4107;
    wire [2:0] _4110;
    wire _4100;
    wire _4101;
    wire _4099;
    wire _4102;
    wire [2:0] _4112;
    wire _4093;
    wire [2:0] _4098;
    wire _4092;
    wire [2:0] _4113;
    wire [2:0] _132;
    reg [2:0] _4096;
    wire _4173;
    wire _4172;
    wire _4174;
    wire [2:0] _4176;
    wire _4182;
    wire [2:0] _4183;
    wire [2:0] _4131;
    wire _4127;
    wire _4128;
    wire _4125;
    wire _4129;
    wire [2:0] _4132;
    wire _4122;
    wire _4123;
    wire _4121;
    wire _4124;
    wire [2:0] _4134;
    wire _4115;
    wire [2:0] _4120;
    wire _4114;
    wire [2:0] _4135;
    wire [2:0] _133;
    reg [2:0] _4118;
    wire _4166;
    wire _4165;
    wire _4167;
    wire [2:0] _4169;
    wire [2:0] _4153;
    wire _4149;
    wire _4150;
    wire _4147;
    wire _4151;
    wire [2:0] _4154;
    wire _4144;
    wire _4145;
    wire _4143;
    wire _4146;
    wire [2:0] _4156;
    wire _4137;
    wire [2:0] _4142;
    wire _4136;
    wire [2:0] _4157;
    wire [2:0] _134;
    reg [2:0] _4140;
    wire _4161;
    wire _4160;
    wire _4162;
    wire [2:0] _4164;
    wire _4170;
    wire [2:0] _4171;
    wire _4184;
    wire [2:0] _4185;
    wire _4212;
    wire [2:0] _4213;
    wire [2:0] _4214;
    wire [2:0] _4263;
    wire [2:0] _4158;
    wire _4264;
    wire [28:0] _4267;
    wire [31:0] _4269;
    wire [47:0] _4270;
    reg [47:0] _4273;
    wire [47:0] _135;
    reg [47:0] _4297;
    wire [2:0] _4290;
    wire [3:0] _4280;
    wire [3:0] _4278;
    wire [3:0] _4281;
    wire _3135;
    wire _3793;
    wire _3794;
    wire _4276;
    wire [3:0] _4282;
    reg [3:0] _4285;
    wire [3:0] _136;
    wire _3784;
    wire _4274;
    wire _138;
    wire _4275;
    wire [2:0] _4291;
    wire [2:0] _139;
    reg [2:0] _4288;
    reg [47:0] _4340;
    wire [4:0] _4552;
    wire _4553;
    wire _4554;
    reg [7:0] _4555;
    wire [4:0] _4546;
    wire _4547;
    wire _4548;
    reg [7:0] _4549;
    wire [4:0] _4540;
    wire _4541;
    wire _4542;
    reg [7:0] _4543;
    wire [4:0] _4534;
    wire _4535;
    wire _4536;
    reg [7:0] _4537;
    wire [4:0] _4528;
    wire _4529;
    wire _4530;
    reg [7:0] _4531;
    wire [4:0] _4522;
    wire _4523;
    wire _4524;
    reg [7:0] _4525;
    wire [4:0] _4516;
    wire _4517;
    wire _4518;
    reg [7:0] _4519;
    wire [4:0] _4510;
    wire _4511;
    wire _4512;
    reg [7:0] _4513;
    wire [4:0] _4504;
    wire _4505;
    wire _4506;
    reg [7:0] _4507;
    wire [4:0] _4498;
    wire _4499;
    wire _4500;
    reg [7:0] _4501;
    wire [4:0] _4492;
    wire _4493;
    wire _4494;
    reg [7:0] _4495;
    wire [4:0] _4486;
    wire _4487;
    wire _4488;
    reg [7:0] _4489;
    wire [4:0] _4480;
    wire _4481;
    wire _4482;
    reg [7:0] _4483;
    wire [4:0] _4474;
    wire _4475;
    wire _4476;
    reg [7:0] _4477;
    wire [4:0] _4468;
    wire _4469;
    wire _4470;
    reg [7:0] _4471;
    wire [4:0] _4462;
    wire _4463;
    wire _4464;
    reg [7:0] _4465;
    wire [4:0] _4456;
    wire _4457;
    wire _4458;
    reg [7:0] _4459;
    wire [4:0] _4450;
    wire _4451;
    wire _4452;
    reg [7:0] _4453;
    wire [4:0] _4444;
    wire _4445;
    wire _4446;
    reg [7:0] _4447;
    wire [4:0] _4438;
    wire _4439;
    wire _4440;
    reg [7:0] _4441;
    wire [4:0] _4432;
    wire _4433;
    wire _4434;
    reg [7:0] _4435;
    wire [4:0] _4426;
    wire _4427;
    wire _4428;
    reg [7:0] _4429;
    wire [4:0] _4420;
    wire _4421;
    wire _4422;
    reg [7:0] _4423;
    wire [4:0] _4414;
    wire _4415;
    wire _4416;
    reg [7:0] _4417;
    wire [4:0] _4408;
    wire _4409;
    wire _4410;
    reg [7:0] _4411;
    wire [4:0] _4402;
    wire _4403;
    wire _4404;
    reg [7:0] _4405;
    wire [4:0] _4396;
    wire _4397;
    wire _4398;
    reg [7:0] _4399;
    wire [4:0] _4390;
    wire _4391;
    wire _4392;
    reg [7:0] _4393;
    wire [4:0] _4384;
    wire _4385;
    wire _4386;
    reg [7:0] _4387;
    wire [4:0] _4378;
    wire _4379;
    wire _4380;
    reg [7:0] _4381;
    wire _4373;
    wire _4374;
    reg [7:0] _4375;
    wire [4:0] _4353;
    wire [4:0] _4354;
    wire [4:0] _4348;
    wire [4:0] _4349;
    wire [4:0] _4355;
    reg [4:0] _4358;
    wire [4:0] _142;
    wire _4367;
    wire _4368;
    reg [7:0] _4369;
    wire [4:0] _4362;
    wire [4:0] _4363;
    wire [4:0] _143;
    reg [4:0] _4352;
    reg [7:0] _4556;
    wire [31:0] _4557;
    wire [31:0] _4558;
    wire [31:0] _147;
    reg [31:0] ts_reg;
    wire [1:0] _3367;
    wire [1:0] _3363;
    wire [1:0] _3365;
    reg [1:0] _3368;
    reg _3358;
    reg [1:0] _3371;
    reg _3332;
    wire _4559;
    wire _4560;
    wire _4561;
    wire [7:0] _4633;
    wire [7:0] _4634;
    wire [7:0] _4583;
    wire [7:0] _4582;
    wire [7:0] _4584;
    wire [7:0] _4580;
    wire [7:0] _4579;
    wire [7:0] _4578;
    wire [7:0] _4577;
    reg [7:0] _4581;
    wire [7:0] _4585;
    wire [7:0] _4586;
    wire [7:0] _4575;
    wire [7:0] _4576;
    wire [7:0] _4587;
    wire [7:0] _4627;
    wire [7:0] _4628;
    wire [7:0] _4630;
    wire [7:0] _4632;
    wire [7:0] _157;
    reg [7:0] f_poe;
    wire [7:0] _4635;
    wire [7:0] _160;
    wire [7:0] _7233;
    reg _3275;
    wire _3273;
    wire _3272;
    wire _3270;
    wire _3271;
    wire _3269;
    wire _3268;
    wire _3267;
    wire [2:0] _3266;
    reg _3274;
    wire _3265;
    wire _3276;
    reg _3263;
    wire _3261;
    wire _3260;
    wire _3258;
    wire _3259;
    wire _3257;
    wire _3256;
    wire _3255;
    wire [2:0] _3254;
    reg _3262;
    wire _3253;
    wire _3264;
    reg _3251;
    wire _3249;
    wire _3248;
    wire _3246;
    wire _3247;
    wire _3245;
    wire _3244;
    wire _3243;
    wire [2:0] _3242;
    reg _3250;
    wire _3241;
    wire _3252;
    reg _3239;
    wire _3237;
    wire _3236;
    wire _3234;
    wire _3235;
    wire _3233;
    wire _3232;
    wire _3231;
    wire [2:0] _3230;
    reg _3238;
    wire _3229;
    wire _3240;
    reg _3227;
    wire _3225;
    wire _3224;
    wire _3222;
    wire _3223;
    wire _3221;
    wire _3220;
    wire _3219;
    wire [2:0] _3218;
    reg _3226;
    wire _3217;
    wire _3228;
    reg _3215;
    wire _3213;
    wire _3212;
    wire _3210;
    wire _3211;
    wire _3209;
    wire _3208;
    wire _3207;
    wire [2:0] _3206;
    reg _3214;
    wire _3205;
    wire _3216;
    reg _3203;
    wire _3201;
    wire _3200;
    wire _3198;
    wire _3199;
    wire _3197;
    wire _3196;
    wire _3195;
    wire [2:0] _3194;
    reg _3202;
    wire _3193;
    wire _3204;
    wire _4654;
    wire _162;
    wire _4652;
    wire _4653;
    wire _4655;
    wire _4657;
    wire _163;
    reg _3189;
    wire _165;
    wire f_lane1_ck;
    wire _4676;
    wire _167;
    wire _4674;
    wire _4675;
    wire _4677;
    wire _4679;
    wire _168;
    reg _3185;
    wire _170;
    wire f_lane0_ck;
    reg _3191;
    wire _3181;
    wire _3180;
    wire _3178;
    wire _3179;
    wire _3177;
    wire _3176;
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
    wire [3:0] _4622;
    wire [7:0] _4624;
    wire [5:0] _4618;
    wire [7:0] _4620;
    wire [6:0] _4614;
    wire [7:0] _4616;
    wire [7:0] _4611;
    wire [7:0] _4610;
    reg [7:0] _4613;
    wire _4603;
    wire [7:0] _4617;
    wire _4602;
    wire [7:0] _4621;
    wire _4601;
    wire [7:0] _4625;
    wire _4588;
    wire f_a_tx_en;
    wire [7:0] _4626;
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
    wire [7:0] _4572;
    wire [7:0] _4571;
    wire [7:0] _4573;
    wire [7:0] _4569;
    wire [7:0] _4568;
    wire [7:0] _4567;
    wire [7:0] _4566;
    reg [7:0] _4570;
    wire [7:0] f_a_mask;
    wire [7:0] _7198;
    wire [7:0] _7199;
    wire [7:0] _7210;
    wire [7:0] _7212;
    wire [7:0] _7229;
    wire _4563;
    wire f_drive;
    wire _4565;
    wire [7:0] _7230;
    wire _172;
    wire _174;
    wire _2839;
    wire _2840;
    wire [6:0] _2835;
    wire _2836;
    wire [6:0] _2833;
    wire _2834;
    wire _2837;
    wire [31:0] _176;
    wire [31:0] _7191;
    wire [31:0] _4791;
    wire [30:0] _4789;
    wire [31:0] _4790;
    wire [31:0] _4792;
    wire [30:0] _4786;
    wire [31:0] _4787;
    wire [30:0] _4779;
    wire [31:0] _4780;
    wire [31:0] _4782;
    wire [30:0] _4776;
    wire [31:0] _4777;
    wire [30:0] _4769;
    wire [31:0] _4770;
    wire [31:0] _4772;
    wire [30:0] _4766;
    wire [31:0] _4767;
    wire [30:0] _4759;
    wire [31:0] _4760;
    wire [31:0] _4762;
    wire [30:0] _4756;
    wire [31:0] _4757;
    wire [30:0] _4749;
    wire [31:0] _4750;
    wire [31:0] _4752;
    wire [30:0] _4746;
    wire [31:0] _4747;
    wire [30:0] _4739;
    wire [31:0] _4740;
    wire [31:0] _4742;
    wire [30:0] _4736;
    wire [31:0] _4737;
    wire [30:0] _4729;
    wire [31:0] _4730;
    wire [31:0] _4732;
    wire [30:0] _4726;
    wire [31:0] _4727;
    wire [30:0] _4719;
    wire [31:0] _4720;
    wire [31:0] _4722;
    wire [30:0] _4716;
    wire [31:0] _4717;
    wire [7:0] _4710;
    wire [7:0] _4709;
    wire [7:0] _4708;
    wire [7:0] _4707;
    wire [7:0] _4706;
    wire [7:0] _4705;
    wire [7:0] _4704;
    wire [7:0] _4703;
    wire [7:0] _4702;
    wire [7:0] _4701;
    wire [7:0] _4700;
    wire [7:0] _4699;
    wire [7:0] _4698;
    wire [7:0] _4697;
    wire [7:0] _4696;
    wire [7:0] _4695;
    wire [3:0] _4692;
    wire [3:0] _4694;
    reg [7:0] _4711;
    wire [31:0] _4712;
    wire _4689;
    wire _4690;
    wire [31:0] _4794;
    wire [31:0] _4687;
    wire [31:0] _4795;
    wire [31:0] _177;
    reg [31:0] _4685;
    wire [31:0] _4713;
    wire _4714;
    wire [31:0] _4723;
    wire _4724;
    wire [31:0] _4733;
    wire _4734;
    wire [31:0] _4743;
    wire _4744;
    wire [31:0] _4753;
    wire _4754;
    wire [31:0] _4763;
    wire _4764;
    wire [31:0] _4773;
    wire _4774;
    wire [31:0] _4783;
    wire _4784;
    wire [31:0] _4793;
    wire [31:0] _7192;
    wire f_sw_match;
    wire _7194;
    wire _7196;
    wire _7185;
    wire _7186;
    wire _7188;
    wire _7190;
    wire [12:0] _4798;
    wire [12:0] _4799;
    wire [12:0] _4797;
    wire [12:0] _4800;
    wire [12:0] _178;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7181;
    wire _180;
    wire _7175;
    wire _7176;
    wire _7177;
    wire _7178;
    wire _7183;
    wire _4681;
    wire [1:0] _7167;
    wire [1:0] _7163;
    wire _7154;
    wire [1:0] _7156;
    wire _7153;
    wire [1:0] _7158;
    wire _7152;
    wire [1:0] _7160;
    wire [1:0] _7161;
    wire [7:0] _1823;
    wire _1825;
    wire _1816;
    wire [15:0] _1811;
    wire _1812;
    wire _1813;
    wire _1810;
    wire _1814;
    wire _1817;
    wire [3:0] _1807;
    wire _1809;
    wire _1818;
    wire _1805;
    wire _1801;
    wire _1802;
    wire _1799;
    wire _1803;
    wire _1806;
    wire _1797;
    wire [15:0] _1792;
    wire _1793;
    wire _1790;
    wire _1794;
    wire _1788;
    wire _1795;
    wire _1798;
    wire [1:0] _1787;
    reg _1819;
    wire _1786;
    wire _1820;
    wire [15:0] _1771;
    wire _1773;
    wire [16:0] _1766;
    wire [15:0] _1761;
    wire [15:0] _1759;
    wire [15:0] _1758;
    wire _1756;
    wire _1757;
    wire [15:0] _1760;
    wire [15:0] _1762;
    wire [16:0] _1763;
    wire [16:0] _1764;
    reg [16:0] _1767;
    wire _1768;
    wire _1769;
    wire [15:0] _1751;
    wire _1753;
    wire [13:0] _1743;
    wire [16:0] _1744;
    wire [15:0] _1740;
    wire [15:0] _1738;
    wire [15:0] _1737;
    wire _1735;
    wire _1736;
    wire [15:0] _1739;
    wire [15:0] _1741;
    wire [16:0] _1742;
    wire [16:0] _1745;
    reg [16:0] _1748;
    wire [16:0] _1733;
    wire _1749;
    wire _1750;
    wire _1754;
    wire _1770;
    wire [1:0] _1675;
    reg [15:0] _1730;
    wire _1732;
    wire _1774;
    wire [7:0] _1724;
    wire _1726;
    wire _1727;
    wire _1723;
    wire _1728;
    wire [7:0] _1717;
    wire [7:0] _1715;
    wire [7:0] _1716;
    wire [7:0] _1718;
    wire _1720;
    wire _1721;
    wire _1729;
    wire _1775;
    wire _1785;
    wire _1821;
    wire _1822;
    wire _1826;
    wire f_fire3;
    wire [7:0] _1244;
    wire _1246;
    wire _1232;
    wire _1228;
    wire _1229;
    wire _1226;
    wire _1230;
    wire _1233;
    wire [3:0] _1223;
    wire _1225;
    wire _1234;
    wire _1218;
    wire _1214;
    wire _1215;
    wire _1212;
    wire _1216;
    wire _1219;
    wire _1210;
    wire [15:0] _1205;
    wire _1206;
    wire _1200;
    wire _1207;
    wire _1198;
    wire _1208;
    wire _1211;
    wire [1:0] _1197;
    reg _1235;
    wire _1196;
    wire _1236;
    wire [15:0] _1059;
    wire _1061;
    wire [15:0] _1049;
    wire [15:0] _1047;
    wire [15:0] _1046;
    wire _1044;
    wire _1045;
    wire [15:0] _1048;
    wire [15:0] _1050;
    wire [16:0] _1051;
    wire [16:0] _1052;
    reg [16:0] _1055;
    wire _1056;
    wire _1057;
    wire [15:0] _1039;
    wire _1041;
    wire [16:0] _1032;
    wire [15:0] _672;
    wire [15:0] _667;
    wire [15:0] _666;
    wire _664;
    wire _665;
    wire [15:0] _668;
    wire [15:0] _673;
    wire [16:0] _674;
    wire [16:0] _1033;
    reg [16:0] _1036;
    wire [16:0] _654;
    wire _1037;
    wire _1038;
    wire _1042;
    wire _1058;
    wire [1:0] _640;
    reg [15:0] _650;
    wire _652;
    wire _1062;
    wire [7:0] _634;
    wire _636;
    wire _637;
    wire _624;
    wire _638;
    wire [7:0] _617;
    wire [7:0] _615;
    wire [7:0] _616;
    wire [7:0] _618;
    wire _620;
    wire [127:0] _601;
    wire _7142;
    wire [127:0] _7143;
    wire [2:0] _7134;
    wire [2:0] _7136;
    wire [2:0] _7130;
    wire _7125;
    wire [2:0] _7127;
    wire [7:0] _3349;
    wire _3351;
    wire _3352;
    wire _3347;
    wire _3348;
    wire f_unexp_now;
    wire _4804;
    wire _4805;
    wire _4807;
    wire _4808;
    wire _4803;
    wire _4801;
    wire _4809;
    wire _181;
    reg _3344;
    wire _3345;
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
    wire _724;
    wire _728;
    wire _722;
    wire _729;
    wire _717;
    wire [5:0] _712;
    wire [5:0] _4858;
    wire [5:0] _182;
    reg [5:0] f_pf_loc;
    wire [5:0] _4850;
    wire [5:0] _4849;
    wire [5:0] _4851;
    wire _4847;
    wire _4846;
    wire _4848;
    wire [5:0] _4852;
    wire [5:0] _4843;
    wire [5:0] _4842;
    wire [5:0] _4844;
    wire _4840;
    wire _4839;
    wire _4841;
    wire [5:0] _4845;
    wire _1779;
    wire _1778;
    wire _1780;
    wire _1781;
    wire _1782;
    wire [3:0] _1776;
    reg _1783;
    wire _1784;
    wire _4837;
    wire _4835;
    wire _4833;
    wire _1067;
    wire _1066;
    wire _1068;
    wire _1072;
    wire _1073;
    wire [3:0] _1064;
    reg _1188;
    wire _1189;
    wire _4832;
    wire _4834;
    wire _4836;
    wire _4838;
    wire [5:0] _4853;
    wire _4854;
    wire _4855;
    wire _4831;
    wire _4856;
    wire _4826;
    wire _4827;
    wire _4828;
    wire _4821;
    wire _4822;
    wire _4823;
    wire _4816;
    wire _4817;
    wire _4818;
    wire [5:0] _184;
    wire [5:0] _4825;
    wire [5:0] _4820;
    wire [5:0] _4815;
    wire [7:0] _1608;
    wire _1610;
    wire _1601;
    wire _1597;
    wire _1598;
    wire _1595;
    wire _1599;
    wire _1602;
    wire [3:0] _1592;
    wire _1594;
    wire _1603;
    wire _1590;
    wire _1586;
    wire _1587;
    wire _1584;
    wire _1588;
    wire _1591;
    wire _1582;
    wire [15:0] _1577;
    wire _1578;
    wire _1572;
    wire _1579;
    wire _1570;
    wire _1580;
    wire _1583;
    wire [1:0] _1569;
    reg _1604;
    wire _1568;
    wire _1605;
    wire _1561;
    wire _1560;
    wire _1562;
    wire _1563;
    wire _1564;
    wire [3:0] _1558;
    reg _1565;
    wire _1566;
    wire [15:0] _1553;
    wire _1555;
    wire [15:0] _1543;
    wire [15:0] _1541;
    wire [15:0] _1540;
    wire _1538;
    wire _1539;
    wire [15:0] _1542;
    wire [15:0] _1544;
    wire [16:0] _1545;
    wire [16:0] _1546;
    reg [16:0] _1549;
    wire _1550;
    wire _1551;
    wire [15:0] _1533;
    wire _1535;
    wire [16:0] _1526;
    wire [15:0] _1476;
    wire [15:0] _1471;
    wire [15:0] _1470;
    wire _1468;
    wire _1469;
    wire [15:0] _1472;
    wire [15:0] _1477;
    wire [16:0] _1478;
    wire [16:0] _1527;
    reg [16:0] _1530;
    wire [16:0] _1466;
    wire _1531;
    wire _1532;
    wire _1536;
    wire _1552;
    wire [1:0] _1462;
    reg [15:0] _1463;
    wire _1465;
    wire _1556;
    wire [7:0] _1456;
    wire _1458;
    wire _1459;
    wire _1455;
    wire _1460;
    wire [7:0] _1449;
    wire [7:0] _1447;
    wire [7:0] _1448;
    wire [7:0] _1450;
    wire _1452;
    wire _1453;
    wire _1461;
    wire _1557;
    wire _1567;
    wire _1606;
    wire _1607;
    wire _1611;
    wire f_fire2;
    wire [1:0] _1615;
    wire _1278;
    wire f_valid3;
    wire [7:0] _1268;
    wire f_valid2;
    wire [7:0] _1262;
    wire [7:0] _1256;
    wire [7:0] _1250;
    wire [7:0] _1251;
    wire [7:0] _1257;
    wire [7:0] _1263;
    wire [7:0] f_relevant;
    wire [7:0] _1270;
    wire _1272;
    wire _1273;
    wire f_amb_now;
    wire _1275;
    wire _1279;
    wire [7:0] _1242;
    wire [7:0] _4863;
    wire [7:0] _4864;
    wire _4860;
    wire [7:0] _4862;
    wire _4859;
    wire [7:0] _4865;
    wire [7:0] _4867;
    wire [7:0] _185;
    reg [7:0] _1241;
    wire [7:0] f_multi_eff;
    wire [7:0] _1442;
    wire _1444;
    wire _1435;
    wire _1431;
    wire _1432;
    wire _1429;
    wire _1433;
    wire _1436;
    wire [15:0] _1220;
    wire _4872;
    wire _4871;
    wire _4873;
    wire _4870;
    wire _4874;
    wire _4869;
    wire _4875;
    wire [14:0] _4868;
    wire [15:0] _4876;
    wire [15:0] _186;
    reg [15:0] _1222;
    wire [3:0] _1426;
    wire _1428;
    wire _1437;
    wire _1424;
    wire _1420;
    wire _1421;
    wire _1418;
    wire _1422;
    wire _1425;
    wire _1416;
    wire [15:0] _1411;
    wire _1412;
    wire _1406;
    wire _1413;
    wire _1404;
    wire _1414;
    wire _1417;
    wire [1:0] _1403;
    reg _1438;
    wire [1:0] _188;
    wire [1:0] _4877;
    wire [1:0] _189;
    reg [1:0] _1193;
    wire _1195;
    wire _1402;
    wire _1439;
    wire [7:0] _191;
    wire [7:0] _1183;
    wire [7:0] _1184;
    wire _1186;
    wire _4881;
    wire _4879;
    wire _4882;
    wire _4884;
    wire _4886;
    wire _192;
    reg _1182;
    wire f_flag15;
    wire [7:0] _5384;
    wire _5385;
    wire [7:0] _5350;
    wire [7:0] _5351;
    wire [15:0] _5352;
    wire [15:0] _5346;
    wire [14:0] _5344;
    wire [15:0] _5345;
    wire [15:0] _5347;
    wire [14:0] _5341;
    wire [15:0] _5342;
    wire [14:0] _5334;
    wire [15:0] _5335;
    wire [15:0] _5337;
    wire [14:0] _5331;
    wire [15:0] _5332;
    wire [14:0] _5324;
    wire [15:0] _5325;
    wire [15:0] _5327;
    wire [14:0] _5321;
    wire [15:0] _5322;
    wire [14:0] _5314;
    wire [15:0] _5315;
    wire [15:0] _5317;
    wire [14:0] _5311;
    wire [15:0] _5312;
    wire [14:0] _5304;
    wire [15:0] _5305;
    wire [15:0] _5307;
    wire [14:0] _5301;
    wire [15:0] _5302;
    wire [14:0] _5294;
    wire [15:0] _5295;
    wire [15:0] _5297;
    wire [14:0] _5291;
    wire [15:0] _5292;
    wire [14:0] _5284;
    wire [15:0] _5285;
    wire [15:0] _5287;
    wire [14:0] _5281;
    wire [15:0] _5282;
    wire [14:0] _5274;
    wire [15:0] _5275;
    wire [15:0] _5277;
    wire [14:0] _5271;
    wire [15:0] _5272;
    wire [15:0] _5267;
    wire [15:0] _5268;
    wire _5269;
    wire [15:0] _5278;
    wire _5279;
    wire [15:0] _5288;
    wire _5289;
    wire [15:0] _5298;
    wire _5299;
    wire [15:0] _5308;
    wire _5309;
    wire [15:0] _5318;
    wire _5319;
    wire [15:0] _5328;
    wire _5329;
    wire [15:0] _5338;
    wire _5339;
    wire [15:0] _5348;
    wire [7:0] _5262;
    wire [6:0] _5259;
    wire [7:0] _5261;
    wire [7:0] _5263;
    wire [6:0] _5256;
    wire [7:0] _5258;
    wire [6:0] _5249;
    wire [7:0] _5251;
    wire [7:0] _5253;
    wire [6:0] _5246;
    wire [7:0] _5248;
    wire [6:0] _5239;
    wire [7:0] _5241;
    wire [7:0] _5243;
    wire [6:0] _5236;
    wire [7:0] _5238;
    wire [6:0] _5229;
    wire [7:0] _5231;
    wire [7:0] _5233;
    wire [6:0] _5226;
    wire [7:0] _5228;
    wire [6:0] _5219;
    wire [7:0] _5221;
    wire [7:0] _5223;
    wire [6:0] _5216;
    wire [7:0] _5218;
    wire [6:0] _5209;
    wire [7:0] _5211;
    wire [7:0] _5213;
    wire [6:0] _5206;
    wire [7:0] _5208;
    wire [6:0] _5199;
    wire [7:0] _5201;
    wire [7:0] _5203;
    wire [6:0] _5196;
    wire [7:0] _5198;
    wire [6:0] _5189;
    wire [7:0] _5191;
    wire [7:0] _5193;
    wire [6:0] _5186;
    wire [7:0] _5188;
    reg [7:0] _5182;
    wire _4908;
    wire [7:0] _5183;
    wire [7:0] _4907;
    wire [7:0] _5184;
    wire _5185;
    wire [7:0] _5194;
    wire _5195;
    wire [7:0] _5204;
    wire _5205;
    wire [7:0] _5214;
    wire _5215;
    wire [7:0] _5224;
    wire _5225;
    wire [7:0] _5234;
    wire _5235;
    wire [7:0] _5244;
    wire _5245;
    wire [7:0] _5254;
    wire _5255;
    wire [7:0] _5264;
    wire [15:0] _5265;
    wire _4901;
    wire [15:0] _4904;
    wire _5356;
    wire [15:0] _5358;
    wire [15:0] _5354;
    wire [15:0] _5359;
    wire [15:0] _193;
    reg [15:0] _2852;
    wire _5375;
    wire _5371;
    wire _5369;
    wire _5370;
    wire _5372;
    wire _5367;
    wire _5373;
    wire _5377;
    wire _5379;
    wire _194;
    reg _4899;
    wire [15:0] _4905;
    reg [15:0] _5353;
    wire _5383;
    wire _5381;
    wire _5386;
    wire _4892;
    reg _4895;
    wire _4891;
    wire _4896;
    wire _5387;
    wire [1:0] _4887;
    wire _4889;
    wire _4890;
    wire _5389;
    wire _195;
    reg _1178;
    wire _5403;
    wire _5404;
    wire _5405;
    wire _5406;
    wire _5408;
    wire _5410;
    wire _196;
    reg _1175;
    wire [2:0] _198;
    wire [1:0] _1169;
    wire _1171;
    wire _1172;
    wire _1179;
    wire [7:0] _5411;
    wire [7:0] _5413;
    wire [7:0] _199;
    reg [7:0] f_prev_rx;
    wire [7:0] _1163;
    wire [7:0] _1164;
    wire [7:0] _1165;
    wire _1167;
    wire [31:0] _5458;
    wire _5459;
    wire [15:0] _5453;
    wire [15:0] _5454;
    wire [15:0] _5455;
    wire _5457;
    wire _5460;
    wire _5428;
    wire _5429;
    wire _5431;
    wire _5432;
    wire _5433;
    wire _5434;
    wire _5436;
    wire _200;
    reg g_crc_bad;
    wire _5430;
    wire _5447;
    wire [5:0] _5445;
    wire _5446;
    wire _5448;
    wire _5449;
    wire _5450;
    wire _5451;
    wire _5452;
    wire _5440;
    wire _5438;
    wire _5437;
    wire _5439;
    wire _5441;
    wire _201;
    reg g_resid_chk;
    wire _5461;
    wire _5463;
    wire _5465;
    wire _202;
    reg _1159;
    wire f_flag13;
    wire _5469;
    wire _5467;
    wire _5470;
    wire _5472;
    wire _5474;
    wire _203;
    reg _1151;
    wire _5488;
    wire _5489;
    wire _5490;
    wire _5491;
    wire _5493;
    wire _5495;
    wire _204;
    reg _1148;
    wire _5541;
    wire [15:0] _5535;
    wire [15:0] _5536;
    wire [15:0] _5537;
    wire _5539;
    wire _5542;
    wire _5510;
    wire _5511;
    wire _5513;
    wire _5514;
    wire _5515;
    wire _5516;
    wire _5518;
    wire _205;
    reg g_crc_bad_0;
    wire _5512;
    wire _5529;
    wire _5528;
    wire _5530;
    wire _5531;
    wire _5532;
    wire _5533;
    wire _5534;
    wire _5522;
    wire _5520;
    wire _5519;
    wire _5521;
    wire _5523;
    wire _206;
    reg g_resid_chk_0;
    wire _5543;
    wire _5545;
    wire _5547;
    wire _207;
    reg _1145;
    wire [7:0] _209;
    wire [7:0] _1133;
    wire [7:0] _1134;
    wire [7:0] _211;
    wire [6:0] _1129;
    wire [7:0] _1130;
    wire _213;
    wire [7:0] _1131;
    wire [7:0] _1132;
    wire [7:0] _1135;
    wire f_match_a;
    wire _1125;
    wire _1123;
    wire _1121;
    wire _1119;
    wire _1117;
    wire _1115;
    wire _1113;
    wire _5562;
    wire _5560;
    wire _5563;
    wire _5564;
    wire [7:0] _5611;
    wire [7:0] _5613;
    wire [7:0] _214;
    reg [7:0] _1111;
    wire _1112;
    wire _1114;
    wire _1116;
    wire _1118;
    wire _1120;
    wire _1122;
    wire _1124;
    wire _1126;
    wire _5554;
    wire _5553;
    wire _5555;
    wire _5550;
    wire _5549;
    wire _5551;
    wire _5556;
    wire _5557;
    wire _5558;
    wire _5615;
    wire _215;
    reg _1108;
    wire _1127;
    wire _1104;
    wire _1102;
    wire _1100;
    wire _1098;
    wire _1096;
    wire _1094;
    wire _1092;
    wire _1091;
    wire _1093;
    wire _1095;
    wire _1097;
    wire _1099;
    wire _1101;
    wire _1103;
    wire _1105;
    wire _217;
    wire f_flag6;
    wire [5:0] _5653;
    wire [5:0] _5651;
    wire [5:0] _5654;
    wire [5:0] _5647;
    wire [5:0] _5648;
    wire _5643;
    wire _5637;
    wire _5638;
    wire _5626;
    wire _5625;
    wire _5627;
    wire _5620;
    wire _5621;
    wire _5628;
    wire _5617;
    wire _5616;
    wire _5618;
    wire _5619;
    wire _5630;
    wire _218;
    reg _5624;
    wire _5639;
    wire _5636;
    wire _5640;
    wire _5633;
    wire _5634;
    wire _5362;
    wire _5360;
    wire _5361;
    wire _5363;
    reg _5366;
    wire _5631;
    wire _5632;
    wire _5635;
    wire _5641;
    wire _219;
    wire _5644;
    wire _5642;
    wire _5645;
    wire [5:0] _5656;
    reg [5:0] _5659;
    wire [5:0] f_rx_rc;
    wire _4342;
    wire _4359;
    wire _222;
    wire _4360;
    wire _4345;
    wire _4343;
    wire _5666;
    wire _5662;
    wire _5660;
    wire _5661;
    wire _5663;
    wire _5667;
    wire f_rx_push;
    wire _4344;
    wire _4346;
    wire _5649;
    wire [5:0] _5655;
    wire [5:0] _5668;
    reg [5:0] _5671;
    wire [5:0] f_rx_used;
    wire _1090;
    wire _1086;
    wire [6:0] _5691;
    wire [7:0] _5692;
    wire [3:0] _5687;
    wire [7:0] _5688;
    wire [5:0] _5684;
    wire [7:0] _5685;
    wire [6:0] _5681;
    wire [7:0] _5682;
    wire [1:0] _4607;
    wire _4605;
    wire [1:0] _4608;
    reg [7:0] _5690;
    wire [7:0] _5693;
    wire _5679;
    wire _5678;
    wire _5677;
    wire _5676;
    wire _5675;
    wire _5674;
    wire _5673;
    wire _5672;
    wire [7:0] _5680;
    wire [7:0] _5179;
    reg [7:0] _5694;
    wire [7:0] _5695;
    wire [7:0] _225;
    reg [7:0] f_tx_sr;
    wire _1082;
    wire [7:0] _227;
    wire [7:0] _5708;
    wire [7:0] _229;
    wire _231;
    wire [7:0] _5709;
    wire [7:0] _5706;
    wire [1:0] _5702;
    wire [1:0] _5701;
    wire [1:0] _5703;
    wire [1:0] _5699;
    wire [1:0] _5698;
    wire [1:0] _5697;
    wire [1:0] _5696;
    reg [1:0] _5700;
    wire [1:0] _5704;
    reg [7:0] _5710;
    wire [7:0] _5711;
    wire [7:0] _232;
    reg [7:0] _1076;
    wire _1078;
    wire f_tx_head_mark;
    wire _5718;
    wire _5720;
    wire _5715;
    wire _5713;
    wire _5716;
    wire _5717;
    wire _5721;
    wire _233;
    reg f_tx_last;
    wire _1395;
    wire _1394;
    wire _1396;
    wire _1397;
    wire _1398;
    wire [3:0] _1392;
    reg _1399;
    wire _1400;
    wire [15:0] _1387;
    wire _1389;
    wire [15:0] _1377;
    wire [15:0] _1375;
    wire [15:0] _1374;
    wire _1372;
    wire _1373;
    wire [15:0] _1376;
    wire [15:0] _1378;
    wire [16:0] _1379;
    wire [16:0] _1380;
    reg [16:0] _1383;
    wire _1384;
    wire _1385;
    wire [15:0] _1367;
    wire _1369;
    wire [16:0] _1360;
    wire [15:0] _1310;
    wire [15:0] _1305;
    wire [15:0] _1304;
    wire _1302;
    wire _1303;
    wire [15:0] _1306;
    wire [15:0] _1311;
    wire [16:0] _1312;
    wire [16:0] _1361;
    reg [16:0] _1364;
    wire [16:0] _1300;
    wire _1365;
    wire _1366;
    wire _1370;
    wire _1386;
    wire [15:0] _5753;
    wire _5746;
    wire [15:0] _5747;
    wire [15:0] _5743;
    wire _5739;
    wire _5740;
    wire _5741;
    wire [15:0] _5744;
    wire _5736;
    wire _5737;
    wire [15:0] _5748;
    wire _5731;
    wire _5732;
    wire [15:0] _5754;
    wire [15:0] _5756;
    wire [15:0] _234;
    reg [15:0] _649;
    wire _1661;
    wire [2:0] _1663;
    wire _1658;
    wire [2:0] _1660;
    wire _1664;
    wire [2:0] _1665;
    wire _1653;
    wire [2:0] _1655;
    wire _1650;
    wire [2:0] _1652;
    wire _1656;
    wire [2:0] _1657;
    wire _1666;
    wire [2:0] _1667;
    wire _1643;
    wire [2:0] _1645;
    wire _1640;
    wire [2:0] _1642;
    wire _1646;
    wire [2:0] _1647;
    wire _1635;
    wire [2:0] _1637;
    wire [1:0] _5757;
    wire _5759;
    wire _5760;
    wire [127:0] _5761;
    wire [127:0] _235;
    reg [127:0] f_shadow3;
    wire [127:0] _1629;
    wire [7:0] _1630;
    wire [7:0] _1624;
    wire [7:0] _1623;
    wire _1621;
    wire _1622;
    wire [7:0] _1625;
    wire [7:0] _1631;
    wire _1632;
    wire [2:0] _1634;
    wire _1638;
    wire [2:0] _1639;
    wire _1648;
    wire [2:0] _1649;
    wire _1668;
    wire [2:0] _1669;
    reg [2:0] f_adjage3;
    wire _1517;
    wire [2:0] _1519;
    wire _1514;
    wire [2:0] _1516;
    wire _1520;
    wire [2:0] _1521;
    wire _1509;
    wire [2:0] _1511;
    wire _1506;
    wire [2:0] _1508;
    wire _1512;
    wire [2:0] _1513;
    wire _1522;
    wire [2:0] _1523;
    wire _1499;
    wire [2:0] _1501;
    wire _1496;
    wire [2:0] _1498;
    wire _1502;
    wire [2:0] _1503;
    wire _1491;
    wire [2:0] _1493;
    wire [7:0] _1486;
    wire [7:0] _1484;
    wire [1:0] _5762;
    wire _5764;
    wire _5765;
    wire [127:0] _5766;
    wire [127:0] _236;
    reg [127:0] f_shadow2;
    wire _5769;
    wire [127:0] _5770;
    wire [127:0] _5771;
    wire _5767;
    wire [127:0] _5772;
    wire [127:0] _237;
    reg [127:0] _605;
    wire [7:0] _1483;
    wire _1481;
    wire _1482;
    wire [7:0] _1485;
    wire [7:0] _1487;
    wire _1488;
    wire [2:0] _1490;
    wire _1494;
    wire [2:0] _1495;
    wire _1504;
    wire [2:0] _1505;
    wire _1524;
    wire [2:0] _1525;
    reg [2:0] f_adjage2;
    wire _1351;
    wire [2:0] _1353;
    wire _1348;
    wire [2:0] _1350;
    wire _1354;
    wire [2:0] _1355;
    wire _1343;
    wire [2:0] _1345;
    wire _1340;
    wire [2:0] _1342;
    wire _1346;
    wire [2:0] _1347;
    wire _1356;
    wire [2:0] _1357;
    wire _1333;
    wire [2:0] _1335;
    wire _1330;
    wire [2:0] _1332;
    wire _1336;
    wire [2:0] _1337;
    wire _1325;
    wire [2:0] _1327;
    wire [7:0] _1320;
    wire [7:0] _1318;
    wire [1:0] _5773;
    wire _5775;
    wire _5776;
    wire [127:0] _5777;
    wire [127:0] _238;
    reg [127:0] f_shadow1;
    wire _5780;
    wire [127:0] _5781;
    wire [127:0] _5782;
    wire _5778;
    wire [127:0] _5783;
    wire [127:0] _239;
    reg [127:0] _608;
    wire [7:0] _1317;
    wire _1315;
    wire _1316;
    wire [7:0] _1319;
    wire [7:0] _1321;
    wire _1322;
    wire [2:0] _1324;
    wire _1328;
    wire [2:0] _1329;
    wire _1338;
    wire [2:0] _1339;
    wire _1358;
    wire [2:0] _1359;
    reg [2:0] f_adjage1;
    wire _1021;
    wire [2:0] _1022;
    wire [2:0] _1018;
    wire [2:0] _1015;
    wire _5785;
    wire [2:0] _5787;
    wire _5784;
    wire [2:0] _5788;
    wire [2:0] _240;
    reg [2:0] f_tage0;
    wire _1010;
    wire _1011;
    wire _1005;
    wire _1012;
    wire _1013;
    wire [2:0] _1016;
    wire _1002;
    wire _1003;
    wire _1001;
    wire _1004;
    wire [2:0] _1019;
    wire _998;
    wire _997;
    wire _999;
    wire _1000;
    wire [2:0] _1023;
    wire _994;
    wire _995;
    wire [2:0] _1024;
    wire _992;
    wire [2:0] _1025;
    wire _987;
    wire [2:0] _988;
    wire [2:0] _984;
    wire [2:0] _981;
    wire _5790;
    wire [2:0] _5792;
    wire _5789;
    wire [2:0] _5793;
    wire [2:0] _241;
    reg [2:0] f_tage1;
    wire _976;
    wire _977;
    wire _971;
    wire _978;
    wire _979;
    wire [2:0] _982;
    wire _968;
    wire _969;
    wire _967;
    wire _970;
    wire [2:0] _985;
    wire _964;
    wire _963;
    wire _965;
    wire _966;
    wire [2:0] _989;
    wire _960;
    wire _961;
    wire [2:0] _990;
    wire _958;
    wire [2:0] _991;
    wire _1026;
    wire [2:0] _1027;
    wire _951;
    wire [2:0] _952;
    wire [2:0] _948;
    wire [2:0] _945;
    wire _5795;
    wire [2:0] _5797;
    wire _5794;
    wire [2:0] _5798;
    wire [2:0] _242;
    reg [2:0] f_tage2;
    wire _940;
    wire _941;
    wire _935;
    wire _942;
    wire _943;
    wire [2:0] _946;
    wire _932;
    wire _933;
    wire _931;
    wire _934;
    wire [2:0] _949;
    wire _928;
    wire _927;
    wire _929;
    wire _930;
    wire [2:0] _953;
    wire _924;
    wire _925;
    wire [2:0] _954;
    wire _922;
    wire [2:0] _955;
    wire _917;
    wire [2:0] _918;
    wire [2:0] _914;
    wire [2:0] _911;
    wire _5800;
    wire [2:0] _5802;
    wire _5799;
    wire [2:0] _5803;
    wire [2:0] _243;
    reg [2:0] f_tage3;
    wire _906;
    wire _907;
    wire _901;
    wire _908;
    wire _909;
    wire [2:0] _912;
    wire _898;
    wire _899;
    wire _897;
    wire _900;
    wire [2:0] _915;
    wire _894;
    wire _893;
    wire _895;
    wire _896;
    wire [2:0] _919;
    wire _890;
    wire _891;
    wire [2:0] _920;
    wire _888;
    wire [2:0] _921;
    wire _956;
    wire [2:0] _957;
    wire _1028;
    wire [2:0] _1029;
    wire _879;
    wire [2:0] _880;
    wire [2:0] _876;
    wire [2:0] _873;
    wire _5805;
    wire [2:0] _5807;
    wire _5804;
    wire [2:0] _5808;
    wire [2:0] _244;
    reg [2:0] f_tage4;
    wire _868;
    wire _869;
    wire _863;
    wire _870;
    wire _871;
    wire [2:0] _874;
    wire _860;
    wire _861;
    wire _859;
    wire _862;
    wire [2:0] _877;
    wire _856;
    wire _855;
    wire _857;
    wire _858;
    wire [2:0] _881;
    wire _852;
    wire _853;
    wire [2:0] _882;
    wire _850;
    wire [2:0] _883;
    wire _845;
    wire [2:0] _846;
    wire [2:0] _842;
    wire [2:0] _839;
    wire _5810;
    wire [2:0] _5812;
    wire _5809;
    wire [2:0] _5813;
    wire [2:0] _245;
    reg [2:0] f_tage5;
    wire _834;
    wire _835;
    wire _829;
    wire _836;
    wire _837;
    wire [2:0] _840;
    wire _826;
    wire _827;
    wire _825;
    wire _828;
    wire [2:0] _843;
    wire _822;
    wire _821;
    wire _823;
    wire _824;
    wire [2:0] _847;
    wire _818;
    wire _819;
    wire [2:0] _848;
    wire _816;
    wire [2:0] _849;
    wire _884;
    wire [2:0] _885;
    wire _809;
    wire [2:0] _810;
    wire [2:0] _806;
    wire [2:0] _803;
    wire _5815;
    wire [2:0] _5817;
    wire _5814;
    wire [2:0] _5818;
    wire [2:0] _246;
    reg [2:0] f_tage6;
    wire _798;
    wire _799;
    wire _793;
    wire _800;
    wire _801;
    wire [2:0] _804;
    wire _790;
    wire _791;
    wire _789;
    wire _792;
    wire [2:0] _807;
    wire _786;
    wire _785;
    wire _787;
    wire _788;
    wire [2:0] _811;
    wire _782;
    wire _783;
    wire [2:0] _812;
    wire _780;
    wire [2:0] _813;
    wire _775;
    wire [2:0] _776;
    wire [2:0] _772;
    wire [2:0] _769;
    wire _5820;
    wire [2:0] _5822;
    wire _5819;
    wire [2:0] _5823;
    wire [2:0] _247;
    reg [2:0] f_tage7;
    wire _752;
    wire _753;
    wire _747;
    wire _754;
    wire _767;
    wire [2:0] _770;
    wire _744;
    wire _745;
    wire _743;
    wire _746;
    wire [2:0] _773;
    wire _740;
    wire _739;
    wire _741;
    wire _742;
    wire [2:0] _777;
    wire _686;
    wire _687;
    wire [2:0] _778;
    wire [7:0] _682;
    wire [7:0] _680;
    wire [63:0] _5830;
    wire [63:0] _5829;
    wire [63:0] _5831;
    wire [63:0] _5828;
    wire [127:0] _5832;
    wire _5826;
    wire [127:0] _5827;
    wire [127:0] _5833;
    wire _5824;
    wire [127:0] _5834;
    wire [127:0] _248;
    reg [127:0] _611;
    wire [7:0] _679;
    wire _677;
    wire _678;
    wire [7:0] _681;
    wire [7:0] _683;
    wire _684;
    wire [2:0] _779;
    wire _814;
    wire [2:0] _815;
    wire _886;
    wire [2:0] _887;
    wire _1030;
    wire [2:0] _1031;
    reg [2:0] f_adjage0;
    reg [2:0] _5750;
    wire [2:0] _5752;
    wire [15:0] _7057;
    wire _7053;
    wire [15:0] _7054;
    wire [15:0] _7050;
    wire _7046;
    wire _7047;
    wire [8:0] _764;
    wire _765;
    wire [5:0] _762;
    wire [5:0] _761;
    wire _763;
    wire [8:0] _756;
    wire [8:0] _5835;
    wire [8:0] _5836;
    wire [8:0] _5838;
    wire [8:0] _249;
    reg [8:0] _757;
    wire [2:0] _758;
    wire _760;
    reg f_tick;
    wire _7048;
    wire [15:0] _7051;
    wire [2:0] _5840;
    wire [2:0] _5841;
    wire [2:0] _5843;
    wire [2:0] _250;
    reg [2:0] f_ent_rst;
    wire _7043;
    wire [1:0] _733;
    wire _735;
    wire _736;
    wire _731;
    wire _737;
    wire [1:0] _694;
    wire _696;
    wire _697;
    wire _691;
    wire _252;
    wire _689;
    wire _692;
    wire _698;
    wire f_pre_fix;
    wire _7044;
    wire [15:0] _7055;
    wire [2:0] _5849;
    wire [2:0] _5850;
    wire [2:0] _5852;
    wire [2:0] _5853;
    wire [2:0] _253;
    reg [2:0] f_pf_got;
    wire [1:0] _7036;
    wire _7038;
    wire _7025;
    wire _2801;
    wire _2802;
    wire _2796;
    wire _2793;
    wire _2794;
    wire _2790;
    wire _2791;
    wire _7021;
    wire _7019;
    wire _2744;
    wire _2739;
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
    wire _2465;
    wire _2462;
    wire [13:0] _2453;
    wire [15:0] _2454;
    wire [14:0] _2450;
    wire [15:0] _2451;
    wire [15:0] _2455;
    wire [14:0] _2447;
    wire [15:0] _2448;
    wire _2445;
    wire [15:0] _2456;
    reg [15:0] _2459;
    wire _2460;
    wire _2444;
    wire _2461;
    wire _2463;
    wire _2466;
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
    wire _2930;
    wire _2931;
    wire [2:0] _255;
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
    wire _2562;
    wire _6872;
    wire _6865;
    wire _256;
    wire _3567;
    wire [5:0] _6668;
    wire [5:0] _6666;
    wire [5:0] _6669;
    wire _3006;
    wire _4981;
    wire _4978;
    wire _258;
    wire _4979;
    wire _6662;
    wire _3037;
    wire _3038;
    wire _2241;
    wire [2:0] _2235;
    wire _2230;
    wire g_tx_bit;
    wire _2231;
    wire _2232;
    wire _2233;
    wire [2:0] _2236;
    wire _2238;
    wire _2239;
    wire _2201;
    wire _2200;
    wire _2202;
    wire _2240;
    wire _2242;
    reg _2245;
    wire _2192;
    wire _2193;
    wire _2188;
    wire [5:0] _2179;
    wire _2180;
    wire _2181;
    wire [9:0] _2175;
    wire _2177;
    wire _2178;
    wire _2182;
    wire _2159;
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
    wire _5884;
    wire _5885;
    wire _259;
    reg _5856;
    wire _5897;
    wire _5895;
    wire _5896;
    reg _5898;
    wire _5899;
    wire _5900;
    wire _5892;
    wire _5889;
    wire _5886;
    wire _5887;
    wire _5890;
    wire _5891;
    wire _5893;
    wire _5901;
    wire _5903;
    wire _5905;
    wire _5907;
    wire _5909;
    wire _260;
    reg f_lane1_out;
    wire _2955;
    wire _2956;
    wire _2108;
    wire _2105;
    wire [13:0] _2096;
    wire [15:0] _2097;
    wire [14:0] _2093;
    wire [15:0] _2094;
    wire [15:0] _2098;
    wire [14:0] _2090;
    wire [15:0] _2091;
    wire _2088;
    wire [15:0] _2099;
    reg [15:0] _2102;
    wire _2103;
    wire _2087;
    wire _2104;
    wire _2106;
    wire _2109;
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
    wire _2989;
    wire _2990;
    wire [2:0] _262;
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
    wire _5912;
    wire _5910;
    wire _5911;
    wire _5913;
    wire _5915;
    wire _263;
    reg g_last;
    wire _2987;
    wire _2984;
    wire _2988;
    wire _5880;
    wire _5879;
    wire _5878;
    wire _5877;
    wire _5876;
    wire _5875;
    wire _5874;
    wire _5870;
    wire _5869;
    wire _5868;
    wire _5867;
    wire _5866;
    wire _5865;
    wire _5864;
    wire _5863;
    wire [7:0] _5871;
    wire [7:0] _5872;
    wire _5873;
    reg _5881;
    wire _265;
    wire [31:0] _267;
    wire [30:0] _5951;
    wire [31:0] _5953;
    wire _5944;
    wire _5945;
    wire [31:0] _5947;
    wire [30:0] _5941;
    wire [31:0] _5943;
    wire [31:0] _5948;
    wire [5:0] _5937;
    wire _5938;
    wire _5939;
    wire [9:0] _5932;
    wire _5934;
    wire _5935;
    wire _5931;
    wire _5936;
    wire _5940;
    wire [31:0] _5949;
    wire [31:0] _5950;
    wire [31:0] _5954;
    wire [31:0] _5955;
    wire [31:0] _5956;
    wire [31:0] _269;
    wire _5922;
    wire _5923;
    wire [31:0] _5925;
    wire [30:0] _5919;
    wire [31:0] _5921;
    wire [31:0] _5926;
    wire [30:0] _5916;
    wire [31:0] _5918;
    wire [31:0] _5927;
    wire [31:0] _5928;
    wire [31:0] _5929;
    wire [31:0] _5930;
    wire [31:0] _5957;
    wire [31:0] _5958;
    wire [31:0] _5960;
    wire [31:0] _270;
    reg [31:0] g_crc;
    wire _5426;
    wire _5427;
    wire _5882;
    wire _5883;
    wire _6528;
    wire _6526;
    wire _6527;
    wire _6529;
    wire [2:0] _6533;
    wire _6524;
    wire [2:0] _6538;
    wire [2:0] _6539;
    wire _2141;
    wire _2140;
    wire _2139;
    wire _2138;
    wire _2137;
    wire _2136;
    wire _2135;
    wire _4650;
    wire _4643;
    wire _5961;
    wire _4636;
    wire _4637;
    wire _4638;
    wire _5963;
    wire _271;
    reg g_ck_slot;
    wire _4641;
    wire _273;
    wire _4639;
    wire _4640;
    wire _4642;
    wire _4644;
    wire _4648;
    wire _4649;
    wire f_strobe1;
    wire _4672;
    wire _4665;
    wire _6242;
    wire _5994;
    wire _5995;
    wire _274;
    reg _5966;
    wire _6229;
    wire _6227;
    wire _6228;
    wire _5998;
    wire _5996;
    wire _5997;
    wire _5999;
    wire _6001;
    wire _275;
    reg g_last_0;
    wire _2928;
    wire _2925;
    wire _2929;
    wire _5990;
    wire _5989;
    wire _5988;
    wire _5987;
    wire _5986;
    wire _5985;
    wire _5984;
    wire _5980;
    wire _5979;
    wire _5978;
    wire _5977;
    wire _5976;
    wire _5975;
    wire _5974;
    wire _6010;
    wire _6012;
    wire _6014;
    wire _276;
    reg _2743;
    wire [7:0] _6018;
    wire [7:0] _277;
    reg [7:0] _6017;
    wire [7:0] _278;
    wire _5173;
    wire _5174;
    reg [8:0] _5175;
    wire _5167;
    wire _5168;
    reg [8:0] _5169;
    wire _5161;
    wire _5162;
    reg [8:0] _5163;
    wire _5155;
    wire _5156;
    reg [8:0] _5157;
    wire _5149;
    wire _5150;
    reg [8:0] _5151;
    wire _5143;
    wire _5144;
    reg [8:0] _5145;
    wire _5137;
    wire _5138;
    reg [8:0] _5139;
    wire _5131;
    wire _5132;
    reg [8:0] _5133;
    wire _5125;
    wire _5126;
    reg [8:0] _5127;
    wire _5119;
    wire _5120;
    reg [8:0] _5121;
    wire _5113;
    wire _5114;
    reg [8:0] _5115;
    wire _5107;
    wire _5108;
    reg [8:0] _5109;
    wire _5101;
    wire _5102;
    reg [8:0] _5103;
    wire _5095;
    wire _5096;
    reg [8:0] _5097;
    wire _5089;
    wire _5090;
    reg [8:0] _5091;
    wire _5083;
    wire _5084;
    reg [8:0] _5085;
    wire _5077;
    wire _5078;
    reg [8:0] _5079;
    wire _5071;
    wire _5072;
    reg [8:0] _5073;
    wire _5065;
    wire _5066;
    reg [8:0] _5067;
    wire _5059;
    wire _5060;
    reg [8:0] _5061;
    wire _5053;
    wire _5054;
    reg [8:0] _5055;
    wire _5047;
    wire _5048;
    reg [8:0] _5049;
    wire _5041;
    wire _5042;
    reg [8:0] _5043;
    wire _5035;
    wire _5036;
    reg [8:0] _5037;
    wire _5029;
    wire _5030;
    reg [8:0] _5031;
    wire _5023;
    wire _5024;
    reg [8:0] _5025;
    wire _5017;
    wire _5018;
    reg [8:0] _5019;
    wire _5011;
    wire _5012;
    reg [8:0] _5013;
    wire _5005;
    wire _5006;
    reg [8:0] _5007;
    wire _4999;
    wire _5000;
    reg [8:0] _5001;
    wire _4993;
    wire _4994;
    reg [8:0] _4995;
    wire [4:0] _6020;
    wire [4:0] _6021;
    wire [4:0] _279;
    reg [4:0] _4985;
    wire _4987;
    wire _4988;
    wire _6028;
    wire [7:0] _6029;
    wire [7:0] _6027;
    wire [7:0] _6030;
    wire [7:0] _280;
    reg [7:0] _6026;
    wire [6:0] _6067;
    wire [7:0] _6068;
    wire [6:0] _6065;
    wire [7:0] _6066;
    wire _282;
    wire [7:0] _6069;
    wire [7:0] _6070;
    wire [7:0] _6071;
    wire [7:0] _6072;
    wire [7:0] _6073;
    wire [7:0] _2878;
    wire [7:0] _2877;
    wire [7:0] _2876;
    wire [7:0] _2875;
    wire [7:0] _2874;
    wire [7:0] _2873;
    wire [7:0] _2872;
    wire [7:0] _2871;
    wire [7:0] _2870;
    wire [7:0] _2869;
    wire [7:0] _2868;
    wire [7:0] _2867;
    wire [7:0] _2866;
    wire [7:0] _2865;
    wire [7:0] _2864;
    wire [127:0] _284;
    wire [7:0] _2863;
    reg [11:0] _2639;
    wire [11:0] _2808;
    wire [11:0] _6031;
    wire [11:0] _6032;
    wire [11:0] _285;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2809;
    wire [11:0] _2805;
    wire [11:0] _6033;
    wire [11:0] _6034;
    wire [11:0] _286;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2806;
    wire _1932;
    wire [11:0] _288;
    wire [12:0] _1920;
    wire _1926;
    wire _1927;
    wire _6038;
    wire _6039;
    wire _289;
    reg _2856;
    wire _6045;
    wire _6046;
    wire _291;
    wire _6040;
    wire _292;
    reg _6037;
    wire _6042;
    wire _2781;
    wire _2782;
    wire _2778;
    wire _2779;
    wire _2780;
    wire _2783;
    wire f_pkt_gh;
    wire _6043;
    wire _6047;
    wire _6049;
    wire _6051;
    wire _6053;
    wire _293;
    reg _2786;
    wire _6054;
    wire _294;
    wire _1928;
    wire _1929;
    wire _1930;
    wire _296;
    wire _1931;
    wire _1933;
    wire [11:0] _6055;
    wire [11:0] _297;
    reg [11:0] _2638;
    wire [11:0] _2807;
    wire [11:0] _2810;
    wire [11:0] _2811;
    wire [3:0] _6056;
    wire [3:0] _298;
    reg [3:0] _2862;
    reg [7:0] _2879;
    wire [7:0] _6060;
    wire [7:0] _299;
    reg [7:0] _6059;
    wire [7:0] _300;
    wire _5857;
    wire _5858;
    wire [7:0] _5859;
    wire [7:0] _5861;
    wire [7:0] _5862;
    wire [7:0] _6061;
    wire [7:0] _6062;
    wire [7:0] _6063;
    wire [7:0] _6064;
    wire [7:0] _6074;
    wire [7:0] _301;
    reg [7:0] g_byte;
    wire [7:0] _6149;
    wire [7:0] _6082;
    wire [7:0] _6080;
    wire [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _302;
    reg [7:0] _6079;
    wire _4961;
    wire [7:0] _4963;
    wire _4959;
    wire [7:0] _4960;
    wire [7:0] _4964;
    wire [1:0] _4954;
    wire [7:0] _4956;
    wire [1:0] _4952;
    wire [7:0] _4953;
    wire [7:0] _4957;
    wire [2:0] _4947;
    wire [7:0] _4949;
    wire [2:0] _4945;
    wire [7:0] _4946;
    wire [7:0] _4950;
    wire [3:0] _4940;
    wire [7:0] _4942;
    wire [3:0] _4938;
    wire [7:0] _4939;
    wire [7:0] _4943;
    wire [4:0] _4933;
    wire [7:0] _4935;
    wire [4:0] _4931;
    wire [7:0] _4932;
    wire [7:0] _4936;
    wire [5:0] _4926;
    wire [7:0] _4928;
    wire [5:0] _4924;
    wire [7:0] _4925;
    wire [7:0] _4929;
    wire [6:0] _4919;
    wire [7:0] _4921;
    wire [6:0] _4917;
    wire [7:0] _4918;
    wire [7:0] _4922;
    wire _6088;
    wire _6090;
    wire _6086;
    wire _6092;
    wire _6093;
    wire _303;
    reg f_rx_msb;
    wire [7:0] _4915;
    wire [2:0] _4910;
    wire [2:0] _4911;
    reg [7:0] _4965;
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
    reg [7:0] _5609;
    wire [3:0] _5592;
    wire [7:0] _5593;
    wire [5:0] _5588;
    wire [7:0] _5589;
    wire [6:0] _5584;
    wire [7:0] _5585;
    wire _305;
    wire [1:0] _5579;
    wire [3:0] _5580;
    wire [7:0] _5581;
    wire [7:0] _5582;
    wire _5578;
    wire [7:0] _5586;
    wire _5577;
    wire [7:0] _5590;
    wire _5576;
    wire [7:0] _5594;
    wire [7:0] _5610;
    wire _6094;
    wire [7:0] _6096;
    reg [7:0] _6103;
    reg [7:0] _6114;
    wire [7:0] _6115;
    wire [7:0] _306;
    reg [7:0] f_rx_sr;
    wire [7:0] _4966;
    reg [7:0] f_eng_d;
    wire _6081;
    wire _6144;
    wire _6075;
    wire _6076;
    wire _6142;
    wire [3:0] _6131;
    wire [1:0] _5602;
    wire [4:0] _308;
    wire [2:0] _5599;
    wire [2:0] _5575;
    wire _5600;
    wire [1:0] _5603;
    wire [4:0] _5573;
    wire [4:0] _5572;
    wire [4:0] _5571;
    wire [4:0] _5570;
    wire [4:0] _5569;
    wire [4:0] _5568;
    wire [4:0] _5567;
    wire [39:0] _310;
    wire [4:0] _5566;
    reg [4:0] _5574;
    wire [1:0] _5595;
    wire _5597;
    wire _5598;
    wire [1:0] _5604;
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
    wire [3:0] _311;
    reg [3:0] f_rx_n;
    wire _3104;
    wire _3105;
    wire [2:0] _3095;
    wire [2:0] _3094;
    wire [2:0] _3093;
    wire [2:0] _3092;
    reg [2:0] f_w_rx_pin;
    wire _3097;
    wire _3091;
    wire f_partial;
    wire _3099;
    wire _3106;
    wire [1:0] _3084;
    wire [1:0] _3083;
    wire [1:0] _3082;
    wire [1:0] _3081;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3089;
    wire _3090;
    wire _3107;
    reg f_eng_push;
    wire _3116;
    wire _3113;
    wire _3114;
    wire _3112;
    wire _3115;
    wire _3117;
    wire _6145;
    wire _313;
    reg _6139;
    wire _314;
    wire _6140;
    wire _315;
    wire _6147;
    wire _316;
    reg f_eng_wait;
    wire [7:0] _6148;
    wire [7:0] _6150;
    wire [7:0] _6151;
    wire [7:0] _317;
    wire [7:0] _318;
    wire [8:0] _4974;
    wire [7:0] _320;
    wire _322;
    wire [8:0] _4973;
    wire [8:0] _4975;
    reg [8:0] _4989;
    wire [4:0] _6157;
    wire _6154;
    wire _3601;
    wire _3602;
    wire _3603;
    wire _3604;
    wire _3594;
    wire _3595;
    wire _3596;
    wire _3597;
    wire _3605;
    wire _3555;
    wire [1:0] _3549;
    wire [1:0] _3548;
    wire [1:0] _3550;
    wire [1:0] _3546;
    wire [1:0] _3545;
    wire [1:0] _3544;
    wire [1:0] _3543;
    reg [1:0] _3547;
    wire [1:0] f_a_tx_op;
    wire _3553;
    wire _3556;
    wire _6152;
    wire _6153;
    wire _323;
    wire _6155;
    wire [4:0] _6158;
    wire [4:0] _324;
    reg [4:0] _4972;
    reg [8:0] _5176;
    wire [7:0] _5177;
    wire _5967;
    wire _5968;
    wire [7:0] _5969;
    wire [7:0] _5971;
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
    wire [7:0] _325;
    reg [7:0] g_byte_0;
    wire [7:0] _5972;
    wire _5973;
    wire [7:0] _5981;
    wire _327;
    wire [7:0] _5982;
    wire _5983;
    reg _5991;
    wire _329;
    wire [31:0] _331;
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
    wire [31:0] _333;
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
    wire [31:0] _334;
    reg [31:0] g_crc_0;
    wire _5508;
    wire _5509;
    wire _5992;
    wire _5993;
    reg _6230;
    wire _6231;
    wire _6232;
    wire _2495;
    wire _2494;
    wire _2493;
    wire _2492;
    wire _2491;
    wire _2490;
    wire _2489;
    wire _2488;
    wire [2:0] _336;
    reg f_samp0;
    wire _2485;
    wire _2486;
    reg _2482;
    wire _2483;
    wire _2475;
    wire _2474;
    wire _2473;
    wire _2472;
    wire _2471;
    wire _2470;
    wire _2469;
    wire _2468;
    wire [2:0] _338;
    reg _2476;
    reg _2479;
    wire _2484;
    wire _340;
    wire _2487;
    wire _2497;
    wire _2569;
    wire _2566;
    wire _2565;
    wire _2567;
    wire _2570;
    wire _2571;
    wire _2564;
    wire _2572;
    wire _2573;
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
    wire _341;
    reg f_lane0_out;
    wire _2896;
    wire _2897;
    wire _2890;
    wire _2891;
    wire _2887;
    wire _343;
    wire _2884;
    wire _2885;
    wire _2886;
    wire _2888;
    wire _2892;
    wire _2893;
    wire _2898;
    wire _4658;
    wire _4659;
    wire _4660;
    wire _6244;
    wire _344;
    reg g_ck_slot_0;
    wire _4663;
    wire _346;
    wire _4661;
    wire _4662;
    wire _4664;
    wire _4666;
    wire _4670;
    wire _4671;
    wire f_strobe0;
    wire _6245;
    wire _347;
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
    wire _348;
    wire [7:0] _6262;
    wire [7:0] _349;
    reg [7:0] f_strobes;
    wire _2134;
    wire [2:0] _351;
    reg f_samp1;
    wire _2128;
    wire _2129;
    reg _2125;
    wire _2126;
    wire _2118;
    wire _2117;
    wire _2116;
    wire _2115;
    wire _2114;
    wire _2113;
    wire _2112;
    wire _2111;
    wire [2:0] _353;
    reg _2119;
    reg _2122;
    wire _2127;
    wire _355;
    wire _2130;
    wire _2143;
    wire _2215;
    wire _2212;
    wire _2211;
    wire _2213;
    wire _2216;
    wire _2217;
    wire _2210;
    wire _2218;
    wire _2219;
    wire _2208;
    wire _6521;
    wire _2773;
    wire _2774;
    wire _2290;
    wire _2291;
    wire [12:0] _2285;
    wire [11:0] _357;
    wire [12:0] _2284;
    wire [12:0] f_pkt_addr1;
    wire _2287;
    wire _2288;
    wire [11:0] _359;
    wire [11:0] _6275;
    wire [11:0] _6276;
    wire [11:0] _6273;
    wire _6271;
    wire [11:0] _6274;
    wire _2276;
    wire f_pkt_wr1;
    wire _6264;
    wire _6266;
    wire _6268;
    wire _360;
    reg f_pkt_wv1;
    wire _2252;
    wire _2278;
    wire _2247;
    wire f_pkt_push1;
    wire _2279;
    wire f_pkt_acc1;
    wire [11:0] _6277;
    wire [11:0] _6279;
    wire [11:0] _361;
    reg [11:0] _2282;
    wire _2283;
    wire _2289;
    wire _2292;
    wire _2770;
    wire _2765;
    wire _2760;
    wire _6287;
    wire _6289;
    wire _362;
    reg _2758;
    wire _2754;
    wire _2755;
    wire _2759;
    wire _2761;
    wire _2766;
    wire _2771;
    wire f_pkt_tx_req1;
    wire _2775;
    wire _6313;
    wire [6:0] _1921;
    wire _6293;
    wire [6:0] _364;
    wire _6291;
    wire _6294;
    wire [6:0] _6296;
    wire [6:0] _6297;
    wire [6:0] _365;
    reg [6:0] _1923;
    wire [12:0] _1925;
    wire _2622;
    wire _2623;
    wire [12:0] _2617;
    wire [11:0] _367;
    wire [12:0] _2616;
    wire [12:0] f_pkt_addr0;
    wire _2619;
    wire _2620;
    wire [11:0] _369;
    wire [11:0] _6303;
    wire [11:0] _6300;
    wire _6298;
    wire [11:0] _6301;
    wire [11:0] _6304;
    wire [11:0] _6306;
    wire [11:0] _370;
    reg [11:0] _2614;
    wire _2615;
    wire _2621;
    wire _2624;
    wire [1:0] _6309;
    wire [1:0] _6311;
    wire [1:0] _371;
    reg [1:0] _2274;
    wire _2608;
    wire _2270;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2606;
    wire _2610;
    wire _2601;
    wire f_pkt_push0;
    wire _2611;
    wire f_pkt_acc0;
    wire _6315;
    wire _6317;
    wire _372;
    reg f_pkt_wv0;
    wire _2747;
    wire _2748;
    wire _2751;
    wire _2752;
    wire _2753;
    wire f_pkt_g1;
    wire _6318;
    wire _6320;
    wire _6322;
    wire _373;
    reg _2769;
    wire _6514;
    wire _374;
    wire _3578;
    wire _3576;
    wire _3577;
    wire _3579;
    wire _3599;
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
    wire [2:0] _375;
    reg [2:0] g_bitpos;
    wire _3573;
    wire [7:0] _6353;
    wire [7:0] _6354;
    wire [7:0] _376;
    reg [7:0] g_lim;
    wire [15:0] _2171;
    wire [15:0] _378;
    wire [3:0] _6345;
    wire [3:0] _380;
    wire _6346;
    wire [3:0] _6347;
    wire [7:0] _6349;
    wire [5:0] _382;
    wire [7:0] _6343;
    wire [7:0] _6350;
    wire [15:0] _6351;
    wire _6352;
    wire _6375;
    wire [5:0] _384;
    wire [5:0] _6361;
    wire _6362;
    wire [9:0] _6357;
    wire _6359;
    wire _6355;
    wire _386;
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
    wire _387;
    reg g_len_cap;
    wire _6376;
    wire _6378;
    wire _388;
    reg g_len_known;
    wire [15:0] _2172;
    wire [15:0] _6503;
    wire [15:0] _6504;
    wire [15:0] _6505;
    wire [15:0] _6506;
    wire [15:0] _6497;
    wire [15:0] _6498;
    wire [15:0] _6499;
    wire [5:0] _390;
    wire [5:0] _6488;
    wire _5420;
    wire _392;
    wire _6477;
    wire [15:0] _394;
    wire [15:0] _396;
    wire _6380;
    wire _6381;
    wire _6382;
    wire _6384;
    wire _397;
    reg g_prev;
    wire _2981;
    wire _6386;
    wire _6387;
    wire _398;
    reg _2977;
    wire _2973;
    wire _2059;
    wire [17:0] _2054;
    wire [18:0] _2050;
    wire [18:0] _2048;
    reg [18:0] _2051;
    wire _2052;
    wire _2053;
    wire [18:0] _2055;
    wire [17:0] _2046;
    wire _2044;
    wire _2045;
    wire [18:0] _2047;
    wire _2056;
    wire [17:0] _2041;
    wire _2036;
    wire _2035;
    wire _2037;
    wire [16:0] _2031;
    wire _2024;
    wire [1:0] _2025;
    wire [3:0] _2026;
    wire [7:0] _2027;
    wire [15:0] _2028;
    wire [16:0] _2029;
    wire [16:0] _2022;
    wire [16:0] _2030;
    wire _2015;
    wire _6456;
    wire _6453;
    wire _6454;
    wire _6455;
    wire _2082;
    wire _2083;
    wire [15:0] _2021;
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
    wire [7:0] _400;
    wire [8:0] _6425;
    wire [7:0] _6427;
    wire [7:0] _6428;
    wire [7:0] _6429;
    wire [7:0] _6431;
    wire [7:0] _401;
    reg [7:0] _6396;
    wire [8:0] _6424;
    wire [8:0] _6426;
    wire _6432;
    wire _6433;
    wire _6434;
    wire _6436;
    wire _402;
    reg g_extra;
    wire [16:0] _6417;
    wire [16:0] _6403;
    wire _6418;
    wire _2085;
    wire _2086;
    wire _6401;
    wire _2079;
    wire _2078;
    wire _2080;
    wire _6400;
    wire _6402;
    wire _6419;
    wire _1976;
    wire _1977;
    wire _1978;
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
    wire [15:0] _403;
    reg [15:0] g_ph;
    wire _2081;
    wire _2009;
    wire _2008;
    wire _2007;
    wire _2006;
    wire _2005;
    wire _2004;
    wire _2003;
    wire _2002;
    reg _2010;
    reg _2013;
    wire _2014;
    wire _2033;
    wire _2034;
    wire _2084;
    wire [17:0] _2075;
    wire _2073;
    wire _2074;
    wire [18:0] _2076;
    wire [17:0] _2071;
    wire [14:0] _2062;
    wire [15:0] _2063;
    reg [15:0] _2066;
    wire [18:0] _2068;
    wire _2069;
    wire _2070;
    wire [18:0] _2072;
    wire _2077;
    wire _6451;
    wire _6452;
    wire _6457;
    wire _6458;
    wire _6460;
    wire _404;
    reg g_hoff;
    wire _2016;
    wire [16:0] _2032;
    wire [18:0] _2038;
    wire _2039;
    wire _2040;
    wire [18:0] _2042;
    wire [17:0] _1994;
    wire [18:0] _1987;
    wire [15:0] _406;
    wire [14:0] _1983;
    wire [18:0] _1985;
    wire [18:0] _1988;
    reg [18:0] _1991;
    wire _1992;
    wire _1993;
    wire [18:0] _1995;
    wire _2043;
    wire _2057;
    wire _1156;
    wire _1980;
    wire _1979;
    wire _1981;
    wire _2058;
    wire _2060;
    wire _6385;
    wire _6462;
    wire _6464;
    wire _6466;
    wire _407;
    reg _2971;
    wire _2967;
    wire _2968;
    wire _2972;
    wire _2974;
    wire _2978;
    wire _2966;
    wire _2982;
    wire [15:0] _6467;
    wire [15:0] _6468;
    wire [15:0] _6469;
    wire [15:0] _6471;
    wire [15:0] _408;
    reg [15:0] g_sr;
    wire [14:0] _5395;
    wire [15:0] _5396;
    wire [15:0] _5397;
    wire [15:0] _5398;
    wire _5400;
    wire _410;
    wire _5390;
    wire _5391;
    wire _5401;
    wire _6473;
    wire _6474;
    wire _6475;
    wire _6476;
    wire _6478;
    wire _411;
    reg g_hunt;
    wire _5418;
    wire _5417;
    wire _5419;
    wire _5421;
    wire _5422;
    wire [5:0] _6489;
    wire _2154;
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
    wire [5:0] _412;
    reg [5:0] g_left;
    wire _2226;
    wire _2227;
    wire _2221;
    wire _2228;
    wire [15:0] _6500;
    wire [15:0] _6501;
    wire [15:0] _6507;
    wire [15:0] _6509;
    wire [15:0] _413;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3570;
    wire _3571;
    wire _3574;
    wire _3598;
    wire _3600;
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
    wire _414;
    reg _2764;
    wire _6522;
    wire _415;
    wire _2203;
    wire _417;
    wire _2204;
    wire _1975;
    wire _2205;
    wire _2206;
    wire _2207;
    wire _2209;
    wire _2220;
    wire [2:0] _6540;
    wire [2:0] _6558;
    wire [2:0] _6560;
    wire [2:0] _418;
    reg [2:0] g_run;
    wire _2152;
    wire [1:0] _420;
    wire _2147;
    wire _2148;
    wire _2153;
    wire _2991;
    wire _6573;
    wire _6562;
    wire _6574;
    wire _6576;
    wire _421;
    reg g_slip;
    wire _1966;
    wire _1963;
    reg _1960;
    wire _1953;
    wire _1952;
    wire _1951;
    wire _1950;
    wire _1949;
    wire _1948;
    wire _1947;
    wire _1946;
    wire [2:0] _423;
    reg _1954;
    reg _1957;
    wire _1961;
    wire _1962;
    wire _1964;
    wire _1967;
    wire _1968;
    wire _1972;
    wire _1973;
    wire _2110;
    wire _425;
    wire _1944;
    wire _1945;
    wire _2144;
    wire [1:0] _427;
    wire _2949;
    wire _2950;
    wire _429;
    wire _2946;
    wire _431;
    wire _433;
    wire _2943;
    wire _2944;
    wire _2945;
    wire _2947;
    wire _2951;
    wire _2952;
    wire _2957;
    wire [1:0] _6586;
    wire [1:0] _6640;
    wire _2199;
    wire [1:0] _6642;
    wire _6480;
    wire [1:0] _6649;
    wire _2191;
    wire [1:0] _6656;
    wire _2941;
    wire _2942;
    wire [1:0] _6658;
    wire [1:0] _434;
    reg [1:0] g_mode;
    wire _1942;
    wire _1943;
    wire _2145;
    wire _2155;
    wire _2160;
    wire _2174;
    wire _2183;
    wire g_rx_push;
    wire _2194;
    reg g_push_r;
    wire _2246;
    wire _3039;
    wire _6022;
    wire _6023;
    wire _6660;
    wire _6663;
    wire _435;
    reg _3036;
    wire _3042;
    wire _3041;
    wire _3043;
    wire _3002;
    wire _3003;
    wire _2595;
    wire [2:0] _2589;
    wire _2584;
    wire g_tx_bit_0;
    wire _2585;
    wire _2586;
    wire _2587;
    wire [2:0] _2590;
    wire _2592;
    wire _2593;
    wire _2555;
    wire _2554;
    wire _2556;
    wire _2594;
    wire _2596;
    reg _2599;
    wire _2546;
    wire _2547;
    wire _2542;
    wire g_rx_push_0;
    wire _2548;
    reg g_push_r_0;
    wire _2600;
    wire _3004;
    wire _5664;
    wire _437;
    wire _5665;
    wire _438;
    wire _4980;
    wire _4982;
    wire _6664;
    wire [5:0] _6670;
    reg [5:0] _6673;
    wire [5:0] _439;
    wire f_tx_empty;
    wire _3565;
    wire _3566;
    wire _3568;
    wire _3592;
    wire [2:0] _6681;
    wire [5:0] _2533;
    wire _2534;
    wire _2535;
    wire [9:0] _2529;
    wire _2531;
    wire _2532;
    wire _2536;
    wire _2537;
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
    wire [2:0] _440;
    reg [2:0] g_bitpos_0;
    wire _3562;
    wire [7:0] _6704;
    wire [7:0] _6705;
    wire [7:0] _441;
    reg [7:0] g_lim_0;
    wire [15:0] _2525;
    wire [15:0] _443;
    wire [3:0] _6696;
    wire [3:0] _445;
    wire _6697;
    wire [3:0] _6698;
    wire [7:0] _6700;
    wire [5:0] _447;
    wire [7:0] _6694;
    wire [7:0] _6701;
    wire [15:0] _6702;
    wire _6703;
    wire _6726;
    wire [5:0] _449;
    wire [5:0] _6712;
    wire _6713;
    wire [9:0] _6708;
    wire _6710;
    wire _6706;
    wire _451;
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
    wire _452;
    reg g_len_cap_0;
    wire _6727;
    wire _6729;
    wire _453;
    reg g_len_known_0;
    wire [15:0] _2526;
    wire [15:0] _6854;
    wire _2513;
    wire _2509;
    wire _2514;
    wire _2528;
    wire [15:0] _6855;
    wire [15:0] _6856;
    wire [15:0] _6857;
    wire [15:0] _6848;
    wire [15:0] _6849;
    wire [15:0] _6850;
    wire [5:0] _455;
    wire [5:0] _6839;
    wire _5502;
    wire _457;
    wire _6828;
    wire [15:0] _459;
    wire [15:0] _461;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6735;
    wire _462;
    reg g_prev_0;
    wire _2922;
    wire _6737;
    wire _6738;
    wire _463;
    reg _2918;
    wire _2914;
    wire _2416;
    wire [17:0] _2411;
    wire [18:0] _2405;
    reg [18:0] _2408;
    wire _2409;
    wire _2410;
    wire [18:0] _2412;
    wire [17:0] _2403;
    wire _2401;
    wire _2402;
    wire [18:0] _2404;
    wire _2413;
    wire [17:0] _2398;
    wire _2393;
    wire _2392;
    wire _2394;
    wire [16:0] _2388;
    wire _2381;
    wire [1:0] _2382;
    wire [3:0] _2383;
    wire [7:0] _2384;
    wire [15:0] _2385;
    wire [16:0] _2386;
    wire [16:0] _2379;
    wire [16:0] _2387;
    wire _2372;
    wire _6807;
    wire _6804;
    wire _6805;
    wire _6806;
    wire _2439;
    wire _2440;
    wire [15:0] _2378;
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
    wire [7:0] _465;
    wire [8:0] _6776;
    wire [7:0] _6778;
    wire [7:0] _6779;
    wire [7:0] _6780;
    wire [7:0] _6782;
    wire [7:0] _466;
    reg [7:0] _6747;
    wire [8:0] _6775;
    wire [8:0] _6777;
    wire _6783;
    wire _6784;
    wire _6785;
    wire _6787;
    wire _467;
    reg g_extra_0;
    wire [16:0] _6768;
    wire [16:0] _6754;
    wire _6769;
    wire _2442;
    wire _2443;
    wire _6752;
    wire _2436;
    wire _2435;
    wire _2437;
    wire _6751;
    wire _6753;
    wire _6770;
    wire _2336;
    wire _2337;
    wire _2338;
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
    wire [15:0] _468;
    reg [15:0] g_ph_0;
    wire _2438;
    wire _2366;
    wire _2365;
    wire _2364;
    wire _2363;
    wire _2362;
    wire _2361;
    wire _2360;
    wire [7:0] _470;
    reg [7:0] _2001;
    wire _2359;
    reg _2367;
    reg _2370;
    wire _2371;
    wire _2390;
    wire _2391;
    wire _2441;
    wire [17:0] _2432;
    wire _2430;
    wire _2431;
    wire [18:0] _2433;
    wire [17:0] _2428;
    wire [14:0] _2419;
    wire [15:0] _2420;
    reg [15:0] _2423;
    wire gnd;
    wire [18:0] _2425;
    wire _2426;
    wire _2427;
    wire [18:0] _2429;
    wire _2434;
    wire _6802;
    wire _6803;
    wire _6808;
    wire _6809;
    wire _6811;
    wire _471;
    reg g_hoff_0;
    wire _2373;
    wire [16:0] _2389;
    wire [18:0] _2395;
    wire _2396;
    wire _2397;
    wire [18:0] _2399;
    wire [17:0] _2354;
    wire [18:0] _2347;
    wire [15:0] _473;
    wire [14:0] _2343;
    wire [18:0] _2345;
    wire [18:0] _2348;
    reg [18:0] _2351;
    wire _2352;
    wire _2353;
    wire [18:0] _2355;
    wire _2400;
    wire _2414;
    wire _1142;
    wire _2340;
    wire _2339;
    wire _2341;
    wire _2415;
    wire _2417;
    wire _6736;
    wire _6813;
    wire _6815;
    wire _6817;
    wire _474;
    reg _2912;
    wire _2908;
    wire _2909;
    wire _2913;
    wire _2915;
    wire _2919;
    wire _2907;
    wire _2923;
    wire [15:0] _6818;
    wire [15:0] _6819;
    wire [15:0] _6820;
    wire [15:0] _6822;
    wire [15:0] _475;
    reg [15:0] g_sr_0;
    wire [14:0] _5480;
    wire [15:0] _5481;
    wire [15:0] _5482;
    wire [15:0] _5483;
    wire _5485;
    wire _477;
    wire _5475;
    wire _5476;
    wire _5486;
    wire _6824;
    wire _6825;
    wire _6826;
    wire _6827;
    wire _6829;
    wire _478;
    reg g_hunt_0;
    wire _5500;
    wire _5499;
    wire _5501;
    wire _5503;
    wire _5504;
    wire [5:0] _6840;
    wire _2508;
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
    wire [5:0] _479;
    reg [5:0] g_left_0;
    wire _2580;
    wire _2581;
    wire _2575;
    wire _2582;
    wire [15:0] _6851;
    wire [15:0] _6852;
    wire [15:0] _6858;
    wire [15:0] _6860;
    wire [15:0] _480;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3559;
    wire _3560;
    wire _3563;
    wire _3591;
    wire _3593;
    wire _6861;
    wire _6862;
    wire _6863;
    wire _6867;
    wire _6869;
    wire _6871;
    wire _481;
    reg _2738;
    wire _6873;
    wire _482;
    wire _2557;
    wire _2558;
    wire _2559;
    wire _2560;
    wire _2561;
    wire _2563;
    wire _2574;
    wire [2:0] _6891;
    wire [2:0] _6909;
    wire [2:0] _6911;
    wire [2:0] _483;
    reg [2:0] g_run_0;
    wire _2506;
    wire [1:0] _485;
    wire _2501;
    wire _2502;
    wire _2507;
    wire _2932;
    wire _6924;
    wire _6913;
    wire _6925;
    wire _6927;
    wire _486;
    reg g_slip_0;
    wire [1:0] _488;
    wire _2326;
    wire _2323;
    reg _2320;
    wire _2313;
    wire _2312;
    wire _2311;
    wire _2310;
    wire _2309;
    wire _2308;
    wire _2307;
    wire _2306;
    wire [2:0] _490;
    reg _2314;
    reg _2317;
    wire _2321;
    wire _2322;
    wire _2324;
    wire _2327;
    wire _2328;
    wire _2332;
    wire _2333;
    wire _2467;
    wire _492;
    wire _2304;
    wire _494;
    wire _2305;
    wire _2498;
    wire _2302;
    wire _2303;
    wire _2499;
    wire [1:0] _6991;
    wire _2553;
    wire [1:0] _6993;
    wire _6831;
    wire [1:0] _7000;
    wire _2545;
    wire [1:0] _7007;
    wire _2882;
    wire _2883;
    wire [1:0] _7009;
    wire [1:0] _495;
    reg [1:0] g_mode_0;
    wire _2335;
    wire _2734;
    wire _6009;
    wire _7015;
    wire _6005;
    wire [2:0] _4599;
    wire [2:0] _4598;
    wire [2:0] _4597;
    wire [2:0] _4596;
    reg [2:0] f_w_tx_pin;
    wire _4592;
    wire _4591;
    wire _4590;
    wire _4589;
    reg _4593;
    wire _7010;
    wire _7011;
    wire [2:0] _7013;
    wire [2:0] f_lane_cmd;
    wire _6003;
    wire _6006;
    wire _6007;
    wire _7017;
    wire _497;
    reg _2732;
    wire _499;
    wire _2728;
    wire _501;
    wire _2729;
    wire _2733;
    wire _2735;
    wire _2740;
    wire _2745;
    wire f_pkt_tx_req0;
    wire _2749;
    wire f_pkt_g0;
    wire _7018;
    wire _7020;
    wire _7022;
    wire _503;
    wire f_spec_we;
    wire _7024;
    wire _504;
    reg _2255;
    wire _2726;
    wire _2267;
    wire _506;
    wire _2266;
    wire f_store_we;
    wire [2:0] _7028;
    wire [2:0] _7029;
    wire [2:0] _7031;
    wire [2:0] _7032;
    wire [2:0] _507;
    reg [2:0] f_pf_n;
    wire _2261;
    wire _2262;
    wire _2257;
    wire _2263;
    wire f_fetch_rd;
    wire _2265;
    wire _2269;
    wire _2725;
    wire _2727;
    wire _2792;
    wire _2795;
    wire _2797;
    wire _2798;
    wire _2799;
    wire _2800;
    wire _2803;
    wire _7026;
    wire _7034;
    wire _7035;
    wire _508;
    reg f_pf_infl;
    wire _7039;
    wire [127:0] _7040;
    wire [127:0] _509;
    reg [127:0] f_shadow0;
    wire [63:0] _732;
    wire [2:0] _5728;
    wire [2:0] _5727;
    wire [2:0] _5729;
    wire [2:0] _5725;
    wire [2:0] _5724;
    wire [2:0] _5723;
    wire [2:0] _5722;
    reg [2:0] _5726;
    wire [2:0] f_a_rst;
    wire _7041;
    wire _7042;
    wire [15:0] _7058;
    wire [15:0] _7060;
    wire [15:0] _510;
    reg [15:0] _646;
    wire [1:0] _1296;
    reg [15:0] _1297;
    wire _1299;
    wire _1390;
    wire [1:0] _629;
    wire [3:0] _630;
    wire [7:0] _631;
    wire [111:0] _1264;
    wire [7:0] f_chgmask3;
    wire [111:0] _1258;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _7066;
    wire [7:0] _7067;
    wire [7:0] _7068;
    wire [7:0] f_watch;
    wire [7:0] _7063;
    wire [7:0] _7064;
    wire [7:0] _7069;
    wire _512;
    wire _7061;
    wire [7:0] _7070;
    reg [7:0] _7073;
    wire [7:0] f_kept;
    wire [7:0] _632;
    reg [7:0] _571;
    wire [7:0] f_chg_now;
    wire _7075;
    wire [7:0] _7077;
    wire _7074;
    wire [7:0] _7078;
    wire [7:0] _7080;
    wire [7:0] _514;
    reg [7:0] f_changed;
    wire [7:0] _628;
    wire [7:0] f_changed_all;
    wire [7:0] _1290;
    wire _1292;
    wire _1293;
    wire [7:0] f_chgmask1;
    wire _1289;
    wire _1294;
    wire [7:0] _1283;
    wire [7:0] _1281;
    wire [7:0] _516;
    reg [7:0] _565;
    reg [7:0] f_pins_s;
    wire [7:0] _1282;
    wire [7:0] _1284;
    wire _1286;
    wire [111:0] _1252;
    wire f_valid1;
    wire _1287;
    wire _1295;
    wire _1391;
    wire _1401;
    wire _1440;
    wire _1441;
    wire _1445;
    wire f_fire1;
    wire [1:0] _1617;
    wire [1:0] f_winner;
    reg [5:0] _7090;
    wire _7091;
    wire _7092;
    wire [5:0] _7093;
    wire [5:0] _518;
    wire [5:0] _7084;
    wire [5:0] _519;
    reg [5:0] _7083;
    wire [1:0] f_policy;
    wire _7087;
    wire [5:0] _7088;
    wire [5:0] _7089;
    wire [5:0] _7094;
    wire _7085;
    wire [5:0] _7095;
    wire [5:0] _7096;
    wire [5:0] _520;
    reg [5:0] _716;
    wire [5:0] _4811;
    wire _4812;
    wire _4813;
    wire _4814;
    wire _4819;
    wire _4824;
    wire _4829;
    wire _4810;
    wire _4830;
    wire _4857;
    wire _7098;
    wire _5845;
    wire _5846;
    wire _5844;
    wire _5847;
    wire _7100;
    wire _521;
    reg f_pf_on;
    wire vdd;
    wire _523;
    wire _525;
    wire _7101;
    wire _7102;
    wire _526;
    reg _704;
    wire _528;
    wire _705;
    wire _700;
    wire _701;
    wire _706;
    wire _710;
    wire _718;
    wire _730;
    wire _3077;
    wire _3078;
    wire f_entry_now;
    wire f_act_en;
    wire _7104;
    wire [15:0] _7120;
    wire [15:0] _7122;
    wire [15:0] _529;
    reg [15:0] f_clk0;
    wire [1:0] _3338;
    reg [15:0] _3339;
    wire [15:0] _3337;
    wire _3340;
    wire [63:0] _693;
    wire _3335;
    wire _3333;
    wire _3334;
    wire _3336;
    wire _3341;
    wire _3346;
    wire _3354;
    wire f_viol_now;
    wire [2:0] _7128;
    wire [2:0] _7131;
    wire _7124;
    wire [2:0] _7132;
    wire _7123;
    wire [2:0] _7137;
    wire [2:0] _7139;
    wire [2:0] _530;
    reg [2:0] f_beat_r;
    wire _661;
    wire f_in_fetch;
    wire _662;
    wire [127:0] _7144;
    wire _7140;
    wire [127:0] _7145;
    wire [127:0] _531;
    reg [127:0] _602;
    wire [511:0] f_rec;
    wire [111:0] _613;
    wire f_valid0;
    wire _621;
    wire _639;
    wire _1063;
    wire _1190;
    wire _1237;
    wire f_in_eval;
    wire _1238;
    wire _1247;
    wire f_fire0;
    wire _1713;
    wire _1714;
    wire _1828;
    wire [1:0] _7164;
    wire _7149;
    wire [1:0] _7151;
    wire _7147;
    wire [1:0] _7165;
    wire _7146;
    wire [1:0] _7168;
    wire _533;
    wire [1:0] _7170;
    wire [1:0] _7172;
    wire [1:0] _534;
    reg [1:0] _553;
    wire _555;
    wire _536;
    wire _4680;
    wire _4682;
    wire _7174;
    wire _7184;
    wire _537;
    reg f_sweeping;
    wire _7197;
    wire _538;
    reg f_image_valid;
    wire _540;
    wire _2832;
    wire _2838;
    wire _2841;
    wire [7:0] _7232;
    wire [7:0] _541;
    reg [7:0] f_pout;
    wire _3175;
    wire [23:0] _543;
    wire [2:0] _3171;
    reg _3182;
    wire [7:0] _545;
    wire _3170;
    wire _3192;
    wire [7:0] _3277;
    wire [7:0] _7234;
    assign _593 = 24'b000000000000000000000000;
    assign _596 = f_tr_first ? _593 : f_tr_gap;
    assign _597 = _591 ? _596 : _594;
    assign _1 = _597;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _594 <= _593;
        else
            _594 <= _1;
    end
    assign _1887 = { _594,
                     _571 };
    assign _1881 = _114[11:0];
    assign _1878 = _1871 < _1868;
    assign _1879 = _1853 & _1878;
    assign _1880 = _1879 ? _1868 : _1871;
    assign _1882 = _1880 < _1881;
    assign _1883 = _1882 ? _1881 : _1880;
    assign _1884 = _1864 ? _1880 : _1883;
    assign _1870 = 12'b000000000000;
    assign _1706 = 12'b111111111111;
    assign _1703 = _1701[11:0];
    assign _1700 = 13'b0000000000000;
    assign _1697 = 10'b0000000000;
    assign _1698 = { _1697,
                     _1694 };
    assign _1699 = _1690 - _1698;
    assign _1693 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1673 = f_adjage0;
        1:
            _1673 = f_adjage1;
        2:
            _1673 = f_adjage2;
        default:
            _1673 = f_adjage3;
        endcase
    end
    assign _2 = _1673;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1694 <= _1693;
        else
            _1694 <= _2;
    end
    assign _1695 = { _1697,
                     _1694 };
    assign _1680 = 13'b1111111111111;
    assign _1679 = _1677[12:0];
    assign _1674 = 16'b0001111111111111;
    assign _1678 = _1674 < _1677;
    assign _1681 = _1678 ? _1680 : _1679;
    assign _3 = _1681;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1690 <= _1700;
        else
            _1690 <= _3;
    end
    assign _1696 = _1690 < _1695;
    assign _1701 = _1696 ? _1700 : _1699;
    assign _1687 = 13'b0111111111111;
    assign _1702 = _1687 < _1701;
    assign _1705 = _1702 ? _1706 : _1703;
    assign _1685 = 1'b0;
    assign _1682 = 16'b1111111111111111;
    assign _1683 = _1677 == _1682;
    assign _4 = _1683;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1686 <= _1685;
        else
            _1686 <= _4;
    end
    assign _1707 = _1686 ? _1706 : _1705;
    assign _5 = _1707;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1871 <= _1870;
        else
            _1871 <= _5;
    end
    assign _1710 = _1677[11:0];
    always @* begin
        case (f_winner)
        0:
            _1676 = _640;
        1:
            _1676 = _1296;
        2:
            _1676 = _1462;
        default:
            _1676 = _1675;
        endcase
    end
    always @* begin
        case (_1676)
        0:
            _1677 = f_clk0;
        1:
            _1677 = _646;
        2:
            _1677 = _649;
        default:
            _1677 = _649;
        endcase
    end
    assign _1708 = 16'b0000111111111111;
    assign _1709 = _1708 < _1677;
    assign _1712 = _1709 ? _1706 : _1710;
    assign _6 = _1712;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1868 <= _1870;
        else
            _1868 <= _6;
    end
    assign _1872 = _1868 < _1871;
    assign _1873 = _1853 & _1872;
    assign _1874 = _1873 ? _1868 : _1871;
    assign _1865 = _114[23:12];
    assign _1875 = _1865 < _1874;
    assign _1876 = _1875 ? _1865 : _1874;
    assign _1863 = 8'b00000000;
    assign _1864 = _1848 == _1863;
    assign _1877 = _1864 ? _1874 : _1876;
    assign _1861 = 8'b11111111;
    assign _1860 = _1858[7:0];
    assign _1855 = 2'b10;
    assign _1854 = 2'b01;
    assign _1840 = _1836 == _1839;
    assign _1835 = _1831 & _1834;
    assign _1841 = _1835 & _1840;
    assign _7 = _1841;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1853 <= _1685;
        else
            _1853 <= _7;
    end
    assign _1856 = _1853 ? _1855 : _1854;
    assign _1850 = 7'b0000000;
    assign _1857 = { _1850,
                     _1856 };
    assign _1848 = _114[31:24];
    assign _1849 = { gnd,
                     _1848 };
    assign _1858 = _1849 + _1857;
    assign _1859 = _1858[8:8];
    assign _1862 = _1859 ? _1861 : _1860;
    assign _1885 = { _1862,
                     _1877,
                     _1884 };
    assign _9 = host_cov_wdata;
    assign _1886 = _1847 ? _1885 : _9;
    assign _1888 = f_tw_v ? _1887 : _1886;
    assign _1901 = _1847 | f_host_cov_we;
    assign _1902 = _1901 | f_tw_v;
    assign _1906 = ~ f_tw_v;
    assign _1899 = ~ f_sweeping;
    assign _1894 = ~ f_tw_v;
    assign _1892 = ~ _1834;
    assign _1890 = ~ _1847;
    assign _1889 = _76 & _555;
    assign _1891 = _1889 & _1890;
    assign _1893 = _1891 & _1892;
    assign _1895 = _1893 & _1894;
    assign f_host_cov_we = _1895 & _1899;
    assign _1904 = ~ f_host_cov_we;
    assign _1903 = ~ _1847;
    assign _1905 = _1903 & _1904;
    assign _1907 = _1905 & _1906;
    assign _13 = _1910;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1918 <= _1863;
        else
            _1918 <= _13;
    end
    assign _14 = _1839;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1914 <= _1863;
        else
            _1914 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1911 = _1834 ? _1839 : _16;
    assign _1915 = _1847 ? _1914 : _1911;
    assign _1919 = f_tw_v ? _1918 : _1915;
    assign _19 = host_rec_wdata;
    assign _2719 = _284[7:0];
    assign _2717 = 4'b0000;
    assign _2716 = _2639[3:0];
    assign _2718 = _2716 == _2717;
    assign _2720 = _2718 ? _2644 : _2719;
    assign _2714 = _284[15:8];
    assign _2712 = 4'b0001;
    assign _2711 = _2639[3:0];
    assign _2713 = _2711 == _2712;
    assign _2715 = _2713 ? _2644 : _2714;
    assign _2709 = _284[23:16];
    assign _2707 = 4'b0010;
    assign _2706 = _2639[3:0];
    assign _2708 = _2706 == _2707;
    assign _2710 = _2708 ? _2644 : _2709;
    assign _2704 = _284[31:24];
    assign _2702 = 4'b0011;
    assign _2701 = _2639[3:0];
    assign _2703 = _2701 == _2702;
    assign _2705 = _2703 ? _2644 : _2704;
    assign _2699 = _284[39:32];
    assign _2697 = 4'b0100;
    assign _2696 = _2639[3:0];
    assign _2698 = _2696 == _2697;
    assign _2700 = _2698 ? _2644 : _2699;
    assign _2694 = _284[47:40];
    assign _2692 = 4'b0101;
    assign _2691 = _2639[3:0];
    assign _2693 = _2691 == _2692;
    assign _2695 = _2693 ? _2644 : _2694;
    assign _2689 = _284[55:48];
    assign _2687 = 4'b0110;
    assign _2686 = _2639[3:0];
    assign _2688 = _2686 == _2687;
    assign _2690 = _2688 ? _2644 : _2689;
    assign _2684 = _284[63:56];
    assign _2682 = 4'b0111;
    assign _2681 = _2639[3:0];
    assign _2683 = _2681 == _2682;
    assign _2685 = _2683 ? _2644 : _2684;
    assign _2679 = _284[71:64];
    assign _2677 = 4'b1000;
    assign _2676 = _2639[3:0];
    assign _2678 = _2676 == _2677;
    assign _2680 = _2678 ? _2644 : _2679;
    assign _2674 = _284[79:72];
    assign _2672 = 4'b1001;
    assign _2671 = _2639[3:0];
    assign _2673 = _2671 == _2672;
    assign _2675 = _2673 ? _2644 : _2674;
    assign _2669 = _284[87:80];
    assign _2667 = 4'b1010;
    assign _2666 = _2639[3:0];
    assign _2668 = _2666 == _2667;
    assign _2670 = _2668 ? _2644 : _2669;
    assign _2664 = _284[95:88];
    assign _2662 = 4'b1011;
    assign _2661 = _2639[3:0];
    assign _2663 = _2661 == _2662;
    assign _2665 = _2663 ? _2644 : _2664;
    assign _2659 = _284[103:96];
    assign _2657 = 4'b1100;
    assign _2656 = _2639[3:0];
    assign _2658 = _2656 == _2657;
    assign _2660 = _2658 ? _2644 : _2659;
    assign _2654 = _284[111:104];
    assign _2652 = 4'b1101;
    assign _2651 = _2639[3:0];
    assign _2653 = _2651 == _2652;
    assign _2655 = _2653 ? _2644 : _2654;
    assign _2649 = _284[119:112];
    assign _2647 = 4'b1110;
    assign _2646 = _2639[3:0];
    assign _2648 = _2646 == _2647;
    assign _2650 = _2648 ? _2644 : _2649;
    assign _21 = host_pkt_wdata;
    assign _1937 = _1933 ? _21 : _1936;
    assign _22 = _1937;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1936 <= _1863;
        else
            _1936 <= _22;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2297 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2297;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pkt_wd1 <= _1863;
        else
            f_pkt_wd1 <= _24;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2629 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _26 = _2629;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pkt_wd0 <= _1863;
        else
            f_pkt_wd0 <= _26;
    end
    always @* begin
        case (_2274)
        0:
            _2644 = f_pkt_wd0;
        1:
            _2644 = f_pkt_wd1;
        2:
            _2644 = _1936;
        default:
            _2644 = _1936;
        endcase
    end
    assign _2643 = _284[127:120];
    assign _2641 = 4'b1111;
    assign _2640 = _2639[3:0];
    assign _2642 = _2640 == _2641;
    assign _2645 = _2642 ? _2644 : _2643;
    assign _2721 = { _2645,
                     _2650,
                     _2655,
                     _2660,
                     _2665,
                     _2670,
                     _2675,
                     _2680,
                     _2685,
                     _2690,
                     _2695,
                     _2700,
                     _2705,
                     _2710,
                     _2715,
                     _2720 };
    assign _2722 = f_store_we ? _19 : _2721;
    assign _2723 = f_store_we | f_rmw_go;
    assign _2777 = f_pkt_g0 | f_pkt_g1;
    assign _2788 = _2777 | f_pkt_gh;
    assign _2724 = f_fetch_rd | f_sweeping;
    assign _2789 = _2724 | _2788;
    assign _2804 = _2789 | _2803;
    assign _2823 = f_pf_n[1:0];
    assign _2822 = f_beat_r[1:0];
    assign _2824 = _718 ? _2823 : _2822;
    assign f_beat = { gnd,
                      _2824 };
    assign _2826 = f_beat[1:0];
    assign _2827 = { _716,
                     _2826 };
    assign _2820 = f_sw_cnt[11:4];
    assign _31 = host_rec_waddr;
    assign _2813 = f_pf_n[1:0];
    assign _2814 = { f_pf_loc,
                     _2813 };
    assign _2812 = _2811[11:4];
    assign _2815 = _2803 ? _2814 : _2812;
    assign _2816 = f_store_we ? _31 : _2815;
    assign _2821 = f_sweeping ? _2820 : _2816;
    assign _2828 = f_fetch_rd ? _2827 : _2821;
    assign _2845 = 1'b1;
    assign _2846 = tr_full ? _2845 : _2844;
    assign _2847 = _591 ? _2846 : _2844;
    assign _2849 = _2841 ? _1685 : _2847;
    assign _33 = _2849;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2844 <= _1685;
        else
            _2844 <= _33;
    end
    assign _2853 = { _2282,
                     _2614 };
    assign _2880 = _2856 ? _2879 : _2859;
    assign _41 = _2880;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2859 <= _1863;
        else
            _2859 <= _41;
    end
    assign _2933 = 3'b001;
    assign _2934 = _2932 ? _2933 : _2905;
    assign _2903 = 3'b100;
    assign _2902 = 3'b010;
    assign _2904 = f_lane0_out ? _2903 : _2902;
    assign _2905 = _2898 ? _2904 : _2901;
    assign _2935 = _2499 ? _2934 : _2905;
    assign _2937 = _2545 ? _1693 : _2935;
    assign _2939 = _2883 ? _1693 : _2937;
    assign _44 = _2939;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2901 <= _1693;
        else
            _2901 <= _44;
    end
    assign _3000 = { _1142,
                     _1145,
                     _1148,
                     _1151,
                     gnd,
                     _2901 };
    assign _2993 = _2991 ? _2933 : _2964;
    assign _2963 = f_lane1_out ? _2903 : _2902;
    assign _2964 = _2957 ? _2963 : _2960;
    assign _2994 = _2145 ? _2993 : _2964;
    assign _2996 = _2191 ? _1693 : _2994;
    assign _2998 = _2942 ? _1693 : _2996;
    assign _45 = _2998;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2960 <= _1693;
        else
            _2960 <= _45;
    end
    assign _2999 = { _1156,
                     _1159,
                     _1175,
                     _1182,
                     gnd,
                     _2960 };
    assign _3001 = { _2999,
                     _3000 };
    assign _3029 = 8'b00000001;
    assign _3030 = _3024 + _3029;
    assign _3026 = _3024 == _1861;
    assign _3027 = ~ _3026;
    assign _3018 = ~ g_rx_push_0;
    assign _3015 = _2590 == _1693;
    assign _3016 = ~ _3015;
    assign _3012 = _2302 | _1142;
    assign _3009 = ~ _2553;
    assign _3010 = _2883 & _3009;
    assign _3011 = _3010 & _499;
    assign _3013 = _3011 & _3012;
    assign _3017 = _3013 & _3016;
    assign _3019 = _3017 & _3018;
    assign _3008 = _3004 & _3007;
    assign _3020 = _3008 | _3019;
    assign _3021 = _3020 | _97;
    assign _3028 = _3021 & _3027;
    assign _3031 = _3028 ? _3030 : _3024;
    assign _3033 = _52 ? _1863 : _3031;
    assign _47 = _3033;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3024 <= _1863;
        else
            _3024 <= _47;
    end
    assign _3069 = _3063 + _3029;
    assign _3065 = _3063 == _1861;
    assign _3066 = ~ _3065;
    assign _3057 = ~ g_rx_push;
    assign _3054 = _2236 == _1693;
    assign _3055 = ~ _3054;
    assign _3051 = _1942 | _1156;
    assign _3048 = ~ _2199;
    assign _3049 = _2942 & _3048;
    assign _3050 = _3049 & _433;
    assign _3052 = _3050 & _3051;
    assign _3056 = _3052 & _3055;
    assign _3058 = _3056 & _3057;
    assign _3007 = _437 ? _3006 : _1090;
    assign _3046 = _3043 & _3007;
    assign _3047 = _3045 | _3046;
    assign _3059 = _3047 | _3058;
    assign _3060 = _3059 | _96;
    assign _3067 = _3060 & _3066;
    assign _3070 = _3067 ? _3069 : _3063;
    assign _3072 = _52 ? _1863 : _3070;
    assign _48 = _3072;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3063 <= _1863;
        else
            _3063 <= _48;
    end
    assign _3130 = _3124 + _3029;
    assign _3126 = _3124 == _1861;
    assign _3127 = ~ _3126;
    assign _3120 = _3117 & _1090;
    assign _3121 = _3119 | _3120;
    assign _3128 = _3121 & _3127;
    assign _3131 = _3128 ? _3130 : _3124;
    assign _3133 = _52 ? _1863 : _3131;
    assign _49 = _3133;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3124 <= _1863;
        else
            _3124 <= _49;
    end
    assign _3145 = _3139 + _3029;
    assign _3141 = _3139 == _1861;
    assign _3142 = ~ _3141;
    assign _3143 = _3136 & _3142;
    assign _3146 = _3143 ? _3145 : _3139;
    assign _3148 = _52 ? _1863 : _3146;
    assign _50 = _3148;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3139 <= _1863;
        else
            _3139 <= _50;
    end
    assign _3165 = _3159 + _3029;
    assign _3161 = _3159 == _1861;
    assign _3162 = ~ _3161;
    assign _3156 = _3152 | _3155;
    assign _3163 = _3156 & _3162;
    assign _3166 = _3163 ? _3165 : _3159;
    assign _52 = host_drop_clear;
    assign _3168 = _52 ? _1863 : _3166;
    assign _53 = _3168;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3159 <= _1863;
        else
            _3159 <= _53;
    end
    assign _3169 = { _3159,
                     _3139,
                     _3124,
                     _3063,
                     _3024 };
    assign _3319 = f_poe == _1863;
    assign _3320 = ~ _3319;
    assign _3317 = _1193 == _1854;
    assign _3321 = _3317 & _3320;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3311 <= _1863;
        else
            _3311 <= _160;
    end
    assign _3302 = _160 & _55;
    assign _3303 = ~ _3302;
    assign _3304 = f_poe & _3303;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3307 <= _1863;
        else
            _3307 <= _3304;
    end
    assign _3294 = ~ _160;
    assign _55 = _3277;
    assign _3295 = _55 & _3294;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3298 <= _1863;
        else
            _3298 <= _3295;
    end
    assign _3308 = _3298 & _3307;
    assign _3312 = _3308 & _3311;
    assign _3314 = _3312 == _1863;
    assign _3315 = ~ _3314;
    assign _3291 = _2903 < f_beat_r;
    assign _3292 = f_in_fetch & _3291;
    assign _3288 = 2'b11;
    assign _3289 = _553 == _3288;
    assign _3293 = _3289 | _3292;
    assign _3285 = f_rx_used < f_rx_rc;
    assign _3283 = 6'b100000;
    assign _3284 = _3283 < f_rx_used;
    assign _3286 = _3284 | _3285;
    assign _3282 = _3283 < _439;
    assign _3287 = _3282 | _3286;
    assign f_trip_now = { _3287,
                          _3293,
                          _3315,
                          _3321 };
    assign _3323 = trip_r | f_trip_now;
    assign _3325 = _78 ? _2717 : _3323;
    assign _56 = _3325;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            trip_r <= _2717;
        else
            trip_r <= _56;
    end
    assign _3361 = 32'b00000000000000000000000000000000;
    assign _3537 = 32'b00000000010000000000000000000111;
    assign _3535 = _3531[31:31];
    assign _3538 = _3535 ? _3537 : _3361;
    assign _3527 = _3523[31:31];
    assign _3530 = _3527 ? _3537 : _3361;
    assign _3519 = _3515[31:31];
    assign _3522 = _3519 ? _3537 : _3361;
    assign _3511 = _3507[31:31];
    assign _3514 = _3511 ? _3537 : _3361;
    assign _3503 = _3499[31:31];
    assign _3506 = _3503 ? _3537 : _3361;
    assign _3495 = _3491[31:31];
    assign _3498 = _3495 ? _3537 : _3361;
    assign _3487 = _3483[31:31];
    assign _3490 = _3487 ? _3537 : _3361;
    assign _3479 = _3475[31:31];
    assign _3482 = _3479 ? _3537 : _3361;
    assign _3471 = _3467[31:31];
    assign _3474 = _3471 ? _3537 : _3361;
    assign _3463 = _3459[31:31];
    assign _3466 = _3463 ? _3537 : _3361;
    assign _3455 = _3451[31:31];
    assign _3458 = _3455 ? _3537 : _3361;
    assign _3447 = _3443[31:31];
    assign _3450 = _3447 ? _3537 : _3361;
    assign _3439 = _3435[31:31];
    assign _3442 = _3439 ? _3537 : _3361;
    assign _3431 = _3427[31:31];
    assign _3434 = _3431 ? _3537 : _3361;
    assign _3423 = _3419[31:31];
    assign _3426 = _3423 ? _3537 : _3361;
    assign _3415 = _3411[31:31];
    assign _3418 = _3415 ? _3537 : _3361;
    assign _3407 = _3403[31:31];
    assign _3410 = _3407 ? _3537 : _3361;
    assign _3399 = _3395[31:31];
    assign _3402 = _3399 ? _3537 : _3361;
    assign _3391 = _3387[31:31];
    assign _3394 = _3391 ? _3537 : _3361;
    assign _3383 = _3379[31:31];
    assign _3386 = _3383 ? _3537 : _3361;
    assign _3375 = _135[7:0];
    assign _3374 = _135[15:10];
    assign _3372 = { _3332,
                     _3332 };
    assign _3373 = _3371 & _3372;
    assign _3376 = { _3332,
                     _3358,
                     _3368,
                     _3373,
                     _3374,
                     _3375 };
    assign _3378 = { _3376,
                     _1870 };
    assign _3379 = _3362 ^ _3378;
    assign _3380 = _3379[30:0];
    assign _3382 = { _3380,
                     _1685 };
    assign _3387 = _3382 ^ _3386;
    assign _3388 = _3387[30:0];
    assign _3390 = { _3388,
                     _1685 };
    assign _3395 = _3390 ^ _3394;
    assign _3396 = _3395[30:0];
    assign _3398 = { _3396,
                     _1685 };
    assign _3403 = _3398 ^ _3402;
    assign _3404 = _3403[30:0];
    assign _3406 = { _3404,
                     _1685 };
    assign _3411 = _3406 ^ _3410;
    assign _3412 = _3411[30:0];
    assign _3414 = { _3412,
                     _1685 };
    assign _3419 = _3414 ^ _3418;
    assign _3420 = _3419[30:0];
    assign _3422 = { _3420,
                     _1685 };
    assign _3427 = _3422 ^ _3426;
    assign _3428 = _3427[30:0];
    assign _3430 = { _3428,
                     _1685 };
    assign _3435 = _3430 ^ _3434;
    assign _3436 = _3435[30:0];
    assign _3438 = { _3436,
                     _1685 };
    assign _3443 = _3438 ^ _3442;
    assign _3444 = _3443[30:0];
    assign _3446 = { _3444,
                     _1685 };
    assign _3451 = _3446 ^ _3450;
    assign _3452 = _3451[30:0];
    assign _3454 = { _3452,
                     _1685 };
    assign _3459 = _3454 ^ _3458;
    assign _3460 = _3459[30:0];
    assign _3462 = { _3460,
                     _1685 };
    assign _3467 = _3462 ^ _3466;
    assign _3468 = _3467[30:0];
    assign _3470 = { _3468,
                     _1685 };
    assign _3475 = _3470 ^ _3474;
    assign _3476 = _3475[30:0];
    assign _3478 = { _3476,
                     _1685 };
    assign _3483 = _3478 ^ _3482;
    assign _3484 = _3483[30:0];
    assign _3486 = { _3484,
                     _1685 };
    assign _3491 = _3486 ^ _3490;
    assign _3492 = _3491[30:0];
    assign _3494 = { _3492,
                     _1685 };
    assign _3499 = _3494 ^ _3498;
    assign _3500 = _3499[30:0];
    assign _3502 = { _3500,
                     _1685 };
    assign _3507 = _3502 ^ _3506;
    assign _3508 = _3507[30:0];
    assign _3510 = { _3508,
                     _1685 };
    assign _3515 = _3510 ^ _3514;
    assign _3516 = _3515[30:0];
    assign _3518 = { _3516,
                     _1685 };
    assign _3523 = _3518 ^ _3522;
    assign _3524 = _3523[30:0];
    assign _3526 = { _3524,
                     _1685 };
    assign _3531 = _3526 ^ _3530;
    assign _3532 = _3531[30:0];
    assign _3534 = { _3532,
                     _1685 };
    assign _3539 = _3534 ^ _3538;
    assign _3359 = _3332 | _3358;
    assign _3540 = _3359 ? _3539 : _3362;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3328 <= _1685;
        else
            _3328 <= _2841;
    end
    assign _3329 = _2841 | _3328;
    assign _3542 = _3329 ? _3361 : _3540;
    assign _58 = _3542;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3362 <= _3361;
        else
            _3362 <= _58;
    end
    assign _3575 = _2220 & _3574;
    assign _3580 = _3575 & _3579;
    assign _3564 = _2574 & _3563;
    assign _3569 = _3564 & _3568;
    assign _3581 = _3569 | _3580;
    assign _3557 = f_act_en & _3556;
    assign _3558 = _3557 & f_tx_empty;
    assign _3582 = _3558 | _3581;
    assign _3587 = _3582 ? _2845 : _3585;
    assign _3589 = _78 ? _1685 : _3587;
    assign _60 = _3589;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3585 <= _1685;
        else
            _3585 <= _60;
    end
    assign _3590 = f_act_en & _3556;
    assign _3606 = _3590 & _3605;
    assign _3611 = _3606 ? _2845 : _3609;
    assign _3613 = _78 ? _1685 : _3611;
    assign _62 = _3613;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3609 <= _1685;
        else
            _3609 <= _62;
    end
    assign _3614 = { _2760,
                     _2734 };
    assign _3676 = _3672 ? _3664 : _3675;
    assign _3678 = _78 ? _1693 : _3676;
    assign _67 = _3678;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3675 <= _1693;
        else
            _3675 <= _67;
    end
    assign _3671 = ~ _3670;
    assign _3661 = _3617 ? _2933 : _2902;
    assign _3657 = 3'b011;
    assign _3658 = _3633 ? _3657 : _2903;
    assign _3662 = _3628 ? _3661 : _3658;
    assign _3653 = 3'b101;
    assign _3652 = 3'b110;
    assign _3654 = _3645 ? _3653 : _3652;
    assign _3651 = 3'b111;
    assign _3655 = _3647 ? _3654 : _3651;
    assign _3663 = _3641 ? _3662 : _3655;
    assign _3646 = _258 & _437;
    assign _3642 = _506 | _76;
    assign _3643 = _3642 | _74;
    assign _3644 = _3643 | _296;
    assign _3645 = f_sweeping & _3644;
    assign _3647 = _3645 | _3646;
    assign _3648 = _3647 | _1929;
    assign _3635 = _174 & _172;
    assign _3636 = ~ _3635;
    assign _3634 = f_image_valid & _2837;
    assign _3637 = _3634 & _3636;
    assign _3638 = ~ _3637;
    assign _3639 = _540 & _3638;
    assign _3631 = _70[1:1];
    assign _3632 = _3631 & _2760;
    assign _70 = host_lane_we;
    assign _3629 = _70[0:0];
    assign _3630 = _3629 & _2734;
    assign _3633 = _3630 | _3632;
    assign _3640 = _3633 | _3639;
    assign _71 = _591;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tw_v <= _1685;
        else
            f_tw_v <= _71;
    end
    assign _3625 = _76 | _74;
    assign _3626 = _3625 & f_tw_v;
    assign _72 = _1834;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1847 <= _1685;
        else
            _1847 <= _72;
    end
    assign _3622 = _1834 | _1847;
    assign _3621 = _76 & _555;
    assign _3623 = _3621 & _3622;
    assign _3619 = ~ _555;
    assign _74 = host_cov_re;
    assign _76 = host_cov_we;
    assign _3618 = _76 | _74;
    assign _3620 = _3618 & _3619;
    assign _3624 = _3620 | _3623;
    assign _3627 = _3624 | _3626;
    assign _3616 = ~ _555;
    assign _3615 = _506 | _503;
    assign _3617 = _3615 & _3616;
    assign _3628 = _3617 | _3627;
    assign _3641 = _3628 | _3640;
    assign _3649 = _3641 | _3648;
    assign _3664 = _3649 ? _3663 : _1693;
    assign _3666 = _3664 == _1693;
    assign _3667 = ~ _3666;
    assign _3672 = _3667 & _3671;
    assign _3680 = _3672 ? _2845 : _3670;
    assign _78 = host_err_clear;
    assign _3682 = _78 ? _1685 : _3680;
    assign _79 = _3682;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3670 <= _1685;
        else
            _3670 <= _79;
    end
    assign _3154 = ~ _83;
    assign _3684 = _1910 + _3029;
    assign _3685 = _591 ? _3684 : _1910;
    assign _3687 = _2841 ? _1863 : _3685;
    assign _81 = _3687;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1910 <= _1863;
        else
            _1910 <= _81;
    end
    assign _3694 = _1910 == _1861;
    assign _3696 = _3694 ? _2845 : tr_full;
    assign _83 = host_trace_wrap;
    assign _589 = ~ tr_full;
    assign _590 = _589 | _83;
    assign _582 = 24'b111111111111111111111111;
    assign _3690 = 24'b000000000000000000000001;
    assign _3689 = f_tr_gap + _3690;
    assign _3691 = _585 ? _3690 : _3689;
    assign _3692 = _557 ? _3691 : f_tr_gap;
    assign _84 = _3692;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tr_gap <= _593;
        else
            f_tr_gap <= _84;
    end
    assign _583 = f_tr_gap == _582;
    assign _578 = f_tr_first | _577;
    assign _584 = _578 | _583;
    assign _585 = _557 & _584;
    assign _591 = _585 & _590;
    assign _3697 = _591 ? _3696 : tr_full;
    assign _3699 = _2841 ? _1685 : _3697;
    assign _85 = _3699;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            tr_full <= _1685;
        else
            tr_full <= _85;
    end
    assign _87 = host_trace_mask;
    assign _573 = f_chg_now & _87;
    assign _575 = _573 == _1863;
    assign _576 = ~ _575;
    assign _3701 = _557 ? _1685 : f_tr_first;
    assign _3703 = _2841 ? _2845 : _3701;
    assign _88 = _3703;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tr_first <= _1685;
        else
            f_tr_first <= _88;
    end
    assign _561 = ~ f_tr_first;
    assign _556 = ~ _555;
    assign _557 = f_tr_on & _556;
    assign _562 = _557 & _561;
    assign _577 = _562 & _576;
    assign _3153 = _577 & tr_full;
    assign _3155 = _3153 & _3154;
    assign _89 = _1836;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1839 <= _1863;
        else
            _1839 <= _89;
    end
    assign _1836 = { _716,
                     f_winner };
    assign _3150 = _1836 == _1839;
    assign _3151 = ~ _3150;
    assign _3704 = ~ _1834;
    assign _3705 = _1831 & _3704;
    assign _90 = _3705;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1834 <= _1685;
        else
            _1834 <= _90;
    end
    assign _3706 = _2841 ? _174 : f_tr_on;
    assign _91 = _3706;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tr_on <= _1685;
        else
            f_tr_on <= _91;
    end
    assign _1830 = ~ f_tr_on;
    assign _1829 = _1828 & _172;
    assign _1831 = _1829 & _1830;
    assign _3149 = _1831 & _1834;
    assign _3152 = _3149 & _3151;
    assign _3707 = _3152 | _3155;
    assign _3712 = _3707 ? _2845 : _3710;
    assign _3714 = _2841 ? _1685 : _3712;
    assign _92 = _3714;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3710 <= _1685;
        else
            _3710 <= _92;
    end
    assign _3136 = _314 & _3135;
    assign _3719 = _3136 ? _2845 : _3717;
    assign _3721 = _2841 ? _1685 : _3719;
    assign _94 = _3721;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3717 <= _1685;
        else
            _3717 <= _94;
    end
    assign _3722 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3722;
    assign _96 = f_pkt_drop1;
    assign _3724 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3724;
    assign _97 = f_pkt_drop0;
    assign _3731 = _97 | _96;
    assign _3729 = _438 & _3006;
    assign _3118 = ~ _3117;
    assign _3111 = f_eng_wait & f_eng_push;
    assign _3119 = _3111 & _3118;
    assign _3044 = ~ _3043;
    assign _3040 = _3036 & _3039;
    assign _3045 = _3040 & _3044;
    assign _3726 = _3045 | _3119;
    assign _98 = _3726;
    assign _3727 = f_rx_push & _1090;
    assign _3728 = _3727 | _98;
    assign _3730 = _3728 | _3729;
    assign _3732 = _3730 | _3731;
    assign _3737 = _3732 ? _2845 : _3735;
    assign _3739 = _2841 ? _1685 : _3737;
    assign _99 = _3739;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3735 <= _1685;
        else
            _3735 <= _99;
    end
    assign _3744 = _732[61:61];
    assign _3743 = _693[61:61];
    assign _3745 = _718 ? _3744 : _3743;
    assign _3746 = f_entry_now & _3745;
    assign _3751 = _3746 ? _2845 : _3749;
    assign _103 = host_irq_ack;
    assign _3753 = _103 ? _1685 : _3751;
    assign _3755 = _2841 ? _1685 : _3753;
    assign _104 = _3755;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3749 <= _1685;
        else
            _3749 <= _104;
    end
    assign _3761 = f_policy == _3288;
    assign _3763 = _3761 ? _2845 : _3742;
    assign _3759 = f_policy == _3367;
    assign _3765 = _3759 ? _2845 : _3763;
    assign _3766 = f_viol_now ? _3765 : _3742;
    assign _3767 = _1828 ? _3742 : _3766;
    assign _3757 = _553 == _1855;
    assign _3768 = _3757 ? _3767 : _3742;
    assign _3770 = _2841 ? _1685 : _3768;
    assign _105 = _3770;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3742 <= _1685;
        else
            _3742 <= _105;
    end
    assign _3785 = ~ _3784;
    assign _107 = host_tx_wm;
    assign _3778 = { gnd,
                     _107 };
    assign _3779 = _3778 < _439;
    assign _3780 = ~ _3779;
    assign _109 = host_tx_wm_en;
    assign _3781 = _109 & _3780;
    assign _3773 = 5'b00001;
    assign _3771 = 5'b00000;
    assign _111 = host_rx_wm;
    assign _3772 = _111 == _3771;
    assign _3774 = _3772 ? _3773 : _111;
    assign _3775 = { gnd,
                     _3774 };
    assign _3776 = f_rx_rc < _3775;
    assign _3777 = ~ _3776;
    assign _3782 = _3777 | _3781;
    assign _3786 = _3782 | _3785;
    assign _3787 = _3786 | _3742;
    assign _3788 = _3787 | _3749;
    assign _114 = ram_cov_rdata;
    assign _3789 = ~ f_sweeping;
    assign _3790 = _555 & _3789;
    assign _3792 = _3790 ? _114 : _3361;
    assign _4337 = _3797 == _3651;
    assign _4338 = _3794 & _4337;
    assign _4335 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4339 <= _4335;
        else
            if (_4338)
                _4339 <= _135;
    end
    assign _4331 = _3797 == _3652;
    assign _4332 = _3794 & _4331;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4333 <= _4335;
        else
            if (_4332)
                _4333 <= _135;
    end
    assign _4325 = _3797 == _3653;
    assign _4326 = _3794 & _4325;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4327 <= _4335;
        else
            if (_4326)
                _4327 <= _135;
    end
    assign _4319 = _3797 == _2903;
    assign _4320 = _3794 & _4319;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4321 <= _4335;
        else
            if (_4320)
                _4321 <= _135;
    end
    assign _4313 = _3797 == _3657;
    assign _4314 = _3794 & _4313;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4315 <= _4335;
        else
            if (_4314)
                _4315 <= _135;
    end
    assign _4307 = _3797 == _2902;
    assign _4308 = _3794 & _4307;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4309 <= _4335;
        else
            if (_4308)
                _4309 <= _135;
    end
    assign _4301 = _3797 == _2933;
    assign _4302 = _3794 & _4301;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4303 <= _4335;
        else
            if (_4302)
                _4303 <= _135;
    end
    assign _3799 = _3797 + _2933;
    assign _3800 = _3794 ? _3799 : _3797;
    assign _117 = _3800;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3797 <= _1693;
        else
            _3797 <= _117;
    end
    assign _4295 = _3797 == _1693;
    assign _4296 = _3794 & _4295;
    assign _4268 = _4158 - _4263;
    assign _3808 = 29'b00000000000000000000000000000;
    assign _3810 = 29'b00000000000000000000000000001;
    assign _3811 = ts_hi_m1_n - _3810;
    assign _3804 = ts_reg[2:0];
    assign _3806 = _3804 == _3651;
    assign _3812 = _3806 ? _3811 : ts_hi_m1_n;
    assign _118 = _3812;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            ts_hi_m1_n <= _3808;
        else
            ts_hi_m1_n <= _118;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4265 = ts_reg[31:3];
    assign _3830 = _3817 + _2933;
    assign _3826 = _3817 == _3651;
    assign _3827 = ~ _3826;
    assign _3824 = _1241[0:0];
    assign _3828 = _3824 & _3827;
    assign _3831 = _3828 ? _3830 : _3817;
    assign _3821 = _1241[0:0];
    assign _3822 = ~ _3821;
    assign _3819 = f_changed[0:0];
    assign _3818 = f_chg_now[0:0];
    assign _3820 = _3818 & _3819;
    assign _3823 = _3820 & _3822;
    assign _3833 = _3823 ? _2933 : _3831;
    assign _3814 = _553 == _1854;
    assign _3834 = _3814 ? _3833 : _3817;
    assign _119 = _3834;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3817 <= _1693;
        else
            _3817 <= _119;
    end
    assign _4256 = _1241[0:0];
    assign _4258 = _4256 ? _3817 : _1693;
    assign _3851 = _3838 + _2933;
    assign _3847 = _3838 == _3651;
    assign _3848 = ~ _3847;
    assign _3845 = _1241[1:1];
    assign _3849 = _3845 & _3848;
    assign _3852 = _3849 ? _3851 : _3838;
    assign _3842 = _1241[1:1];
    assign _3843 = ~ _3842;
    assign _3840 = f_changed[1:1];
    assign _3839 = f_chg_now[1:1];
    assign _3841 = _3839 & _3840;
    assign _3844 = _3841 & _3843;
    assign _3854 = _3844 ? _2933 : _3852;
    assign _3835 = _553 == _1854;
    assign _3855 = _3835 ? _3854 : _3838;
    assign _120 = _3855;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3838 <= _1693;
        else
            _3838 <= _120;
    end
    assign _4253 = _1241[1:1];
    assign _4255 = _4253 ? _3838 : _1693;
    assign _4259 = _4215 ? _4258 : _4255;
    assign _3872 = _3859 + _2933;
    assign _3868 = _3859 == _3651;
    assign _3869 = ~ _3868;
    assign _3866 = _1241[2:2];
    assign _3870 = _3866 & _3869;
    assign _3873 = _3870 ? _3872 : _3859;
    assign _3863 = _1241[2:2];
    assign _3864 = ~ _3863;
    assign _3861 = f_changed[2:2];
    assign _3860 = f_chg_now[2:2];
    assign _3862 = _3860 & _3861;
    assign _3865 = _3862 & _3864;
    assign _3875 = _3865 ? _2933 : _3873;
    assign _3856 = _553 == _1854;
    assign _3876 = _3856 ? _3875 : _3859;
    assign _121 = _3876;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3859 <= _1693;
        else
            _3859 <= _121;
    end
    assign _4249 = _1241[2:2];
    assign _4251 = _4249 ? _3859 : _1693;
    assign _3893 = _3880 + _2933;
    assign _3889 = _3880 == _3651;
    assign _3890 = ~ _3889;
    assign _3887 = _1241[3:3];
    assign _3891 = _3887 & _3890;
    assign _3894 = _3891 ? _3893 : _3880;
    assign _3884 = _1241[3:3];
    assign _3885 = ~ _3884;
    assign _3882 = f_changed[3:3];
    assign _3881 = f_chg_now[3:3];
    assign _3883 = _3881 & _3882;
    assign _3886 = _3883 & _3885;
    assign _3896 = _3886 ? _2933 : _3894;
    assign _3877 = _553 == _1854;
    assign _3897 = _3877 ? _3896 : _3880;
    assign _122 = _3897;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3880 <= _1693;
        else
            _3880 <= _122;
    end
    assign _4246 = _1241[3:3];
    assign _4248 = _4246 ? _3880 : _1693;
    assign _4252 = _4218 ? _4251 : _4248;
    assign _4260 = _4217 ? _4259 : _4252;
    assign _3914 = _3901 + _2933;
    assign _3910 = _3901 == _3651;
    assign _3911 = ~ _3910;
    assign _3908 = _1241[4:4];
    assign _3912 = _3908 & _3911;
    assign _3915 = _3912 ? _3914 : _3901;
    assign _3905 = _1241[4:4];
    assign _3906 = ~ _3905;
    assign _3903 = f_changed[4:4];
    assign _3902 = f_chg_now[4:4];
    assign _3904 = _3902 & _3903;
    assign _3907 = _3904 & _3906;
    assign _3917 = _3907 ? _2933 : _3915;
    assign _3898 = _553 == _1854;
    assign _3918 = _3898 ? _3917 : _3901;
    assign _123 = _3918;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3901 <= _1693;
        else
            _3901 <= _123;
    end
    assign _4241 = _1241[4:4];
    assign _4243 = _4241 ? _3901 : _1693;
    assign _3935 = _3922 + _2933;
    assign _3931 = _3922 == _3651;
    assign _3932 = ~ _3931;
    assign _3929 = _1241[5:5];
    assign _3933 = _3929 & _3932;
    assign _3936 = _3933 ? _3935 : _3922;
    assign _3926 = _1241[5:5];
    assign _3927 = ~ _3926;
    assign _3924 = f_changed[5:5];
    assign _3923 = f_chg_now[5:5];
    assign _3925 = _3923 & _3924;
    assign _3928 = _3925 & _3927;
    assign _3938 = _3928 ? _2933 : _3936;
    assign _3919 = _553 == _1854;
    assign _3939 = _3919 ? _3938 : _3922;
    assign _124 = _3939;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3922 <= _1693;
        else
            _3922 <= _124;
    end
    assign _4238 = _1241[5:5];
    assign _4240 = _4238 ? _3922 : _1693;
    assign _4244 = _4222 ? _4243 : _4240;
    assign _3956 = _3943 + _2933;
    assign _3952 = _3943 == _3651;
    assign _3953 = ~ _3952;
    assign _3950 = _1241[6:6];
    assign _3954 = _3950 & _3953;
    assign _3957 = _3954 ? _3956 : _3943;
    assign _3947 = _1241[6:6];
    assign _3948 = ~ _3947;
    assign _3945 = f_changed[6:6];
    assign _3944 = f_chg_now[6:6];
    assign _3946 = _3944 & _3945;
    assign _3949 = _3946 & _3948;
    assign _3959 = _3949 ? _2933 : _3957;
    assign _3940 = _553 == _1854;
    assign _3960 = _3940 ? _3959 : _3943;
    assign _125 = _3960;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3943 <= _1693;
        else
            _3943 <= _125;
    end
    assign _4234 = _1241[6:6];
    assign _4236 = _4234 ? _3943 : _1693;
    assign _3977 = _3964 + _2933;
    assign _3973 = _3964 == _3651;
    assign _3974 = ~ _3973;
    assign _3971 = _1241[7:7];
    assign _3975 = _3971 & _3974;
    assign _3978 = _3975 ? _3977 : _3964;
    assign _3968 = _1241[7:7];
    assign _3969 = ~ _3968;
    assign _3966 = f_changed[7:7];
    assign _3965 = f_chg_now[7:7];
    assign _3967 = _3965 & _3966;
    assign _3970 = _3967 & _3969;
    assign _3980 = _3970 ? _2933 : _3978;
    assign _3961 = _553 == _1854;
    assign _3981 = _3961 ? _3980 : _3964;
    assign _126 = _3981;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3964 <= _1693;
        else
            _3964 <= _126;
    end
    assign _4231 = _1241[7:7];
    assign _4233 = _4231 ? _3964 : _1693;
    assign _4237 = _4225 ? _4236 : _4233;
    assign _4245 = _4224 ? _4244 : _4237;
    assign _4261 = _4221 ? _4260 : _4245;
    assign _4226 = _1270[7:7];
    assign _4225 = _1270[6:6];
    assign _4227 = _4225 | _4226;
    assign _4223 = _1270[5:5];
    assign _4222 = _1270[4:4];
    assign _4224 = _4222 | _4223;
    assign _4228 = _4224 | _4227;
    assign _4219 = _1270[3:3];
    assign _4218 = _1270[2:2];
    assign _4220 = _4218 | _4219;
    assign _4216 = _1270[1:1];
    assign _4215 = _1270[0:0];
    assign _4217 = _4215 | _4216;
    assign _4221 = _4217 | _4220;
    assign _4229 = _4221 | _4228;
    assign _4262 = _4229 ? _4261 : _1693;
    assign _3999 = _3986 + _2933;
    assign _3995 = _3986 == _3651;
    assign _3996 = ~ _3995;
    assign _3993 = f_changed[0:0];
    assign _3997 = _3993 & _3996;
    assign _4000 = _3997 ? _3999 : _3986;
    assign _3990 = f_changed[0:0];
    assign _3991 = ~ _3990;
    assign _3989 = f_chg_now[0:0];
    assign _3992 = _3989 & _3991;
    assign _4002 = _3992 ? _2933 : _4000;
    assign _3983 = _553 == _1855;
    assign _3988 = _3983 ? _1693 : _3986;
    assign _3982 = _553 == _1854;
    assign _4003 = _3982 ? _4002 : _3988;
    assign _127 = _4003;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3986 <= _1693;
        else
            _3986 <= _127;
    end
    assign _4204 = f_watch[0:0];
    assign _4203 = f_changed[0:0];
    assign _4205 = _4203 & _4204;
    assign _4207 = _4205 ? _3986 : _1693;
    assign _4021 = _4008 + _2933;
    assign _4017 = _4008 == _3651;
    assign _4018 = ~ _4017;
    assign _4015 = f_changed[1:1];
    assign _4019 = _4015 & _4018;
    assign _4022 = _4019 ? _4021 : _4008;
    assign _4012 = f_changed[1:1];
    assign _4013 = ~ _4012;
    assign _4011 = f_chg_now[1:1];
    assign _4014 = _4011 & _4013;
    assign _4024 = _4014 ? _2933 : _4022;
    assign _4005 = _553 == _1855;
    assign _4010 = _4005 ? _1693 : _4008;
    assign _4004 = _553 == _1854;
    assign _4025 = _4004 ? _4024 : _4010;
    assign _128 = _4025;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4008 <= _1693;
        else
            _4008 <= _128;
    end
    assign _4199 = f_watch[1:1];
    assign _4198 = f_changed[1:1];
    assign _4200 = _4198 & _4199;
    assign _4202 = _4200 ? _4008 : _1693;
    assign _4208 = _4202 < _4207;
    assign _4209 = _4208 ? _4207 : _4202;
    assign _4043 = _4030 + _2933;
    assign _4039 = _4030 == _3651;
    assign _4040 = ~ _4039;
    assign _4037 = f_changed[2:2];
    assign _4041 = _4037 & _4040;
    assign _4044 = _4041 ? _4043 : _4030;
    assign _4034 = f_changed[2:2];
    assign _4035 = ~ _4034;
    assign _4033 = f_chg_now[2:2];
    assign _4036 = _4033 & _4035;
    assign _4046 = _4036 ? _2933 : _4044;
    assign _4027 = _553 == _1855;
    assign _4032 = _4027 ? _1693 : _4030;
    assign _4026 = _553 == _1854;
    assign _4047 = _4026 ? _4046 : _4032;
    assign _129 = _4047;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4030 <= _1693;
        else
            _4030 <= _129;
    end
    assign _4192 = f_watch[2:2];
    assign _4191 = f_changed[2:2];
    assign _4193 = _4191 & _4192;
    assign _4195 = _4193 ? _4030 : _1693;
    assign _4065 = _4052 + _2933;
    assign _4061 = _4052 == _3651;
    assign _4062 = ~ _4061;
    assign _4059 = f_changed[3:3];
    assign _4063 = _4059 & _4062;
    assign _4066 = _4063 ? _4065 : _4052;
    assign _4056 = f_changed[3:3];
    assign _4057 = ~ _4056;
    assign _4055 = f_chg_now[3:3];
    assign _4058 = _4055 & _4057;
    assign _4068 = _4058 ? _2933 : _4066;
    assign _4049 = _553 == _1855;
    assign _4054 = _4049 ? _1693 : _4052;
    assign _4048 = _553 == _1854;
    assign _4069 = _4048 ? _4068 : _4054;
    assign _130 = _4069;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4052 <= _1693;
        else
            _4052 <= _130;
    end
    assign _4187 = f_watch[3:3];
    assign _4186 = f_changed[3:3];
    assign _4188 = _4186 & _4187;
    assign _4190 = _4188 ? _4052 : _1693;
    assign _4196 = _4190 < _4195;
    assign _4197 = _4196 ? _4195 : _4190;
    assign _4210 = _4197 < _4209;
    assign _4211 = _4210 ? _4209 : _4197;
    assign _4087 = _4074 + _2933;
    assign _4083 = _4074 == _3651;
    assign _4084 = ~ _4083;
    assign _4081 = f_changed[4:4];
    assign _4085 = _4081 & _4084;
    assign _4088 = _4085 ? _4087 : _4074;
    assign _4078 = f_changed[4:4];
    assign _4079 = ~ _4078;
    assign _4077 = f_chg_now[4:4];
    assign _4080 = _4077 & _4079;
    assign _4090 = _4080 ? _2933 : _4088;
    assign _4071 = _553 == _1855;
    assign _4076 = _4071 ? _1693 : _4074;
    assign _4070 = _553 == _1854;
    assign _4091 = _4070 ? _4090 : _4076;
    assign _131 = _4091;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4074 <= _1693;
        else
            _4074 <= _131;
    end
    assign _4178 = f_watch[4:4];
    assign _4177 = f_changed[4:4];
    assign _4179 = _4177 & _4178;
    assign _4181 = _4179 ? _4074 : _1693;
    assign _4109 = _4096 + _2933;
    assign _4105 = _4096 == _3651;
    assign _4106 = ~ _4105;
    assign _4103 = f_changed[5:5];
    assign _4107 = _4103 & _4106;
    assign _4110 = _4107 ? _4109 : _4096;
    assign _4100 = f_changed[5:5];
    assign _4101 = ~ _4100;
    assign _4099 = f_chg_now[5:5];
    assign _4102 = _4099 & _4101;
    assign _4112 = _4102 ? _2933 : _4110;
    assign _4093 = _553 == _1855;
    assign _4098 = _4093 ? _1693 : _4096;
    assign _4092 = _553 == _1854;
    assign _4113 = _4092 ? _4112 : _4098;
    assign _132 = _4113;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4096 <= _1693;
        else
            _4096 <= _132;
    end
    assign _4173 = f_watch[5:5];
    assign _4172 = f_changed[5:5];
    assign _4174 = _4172 & _4173;
    assign _4176 = _4174 ? _4096 : _1693;
    assign _4182 = _4176 < _4181;
    assign _4183 = _4182 ? _4181 : _4176;
    assign _4131 = _4118 + _2933;
    assign _4127 = _4118 == _3651;
    assign _4128 = ~ _4127;
    assign _4125 = f_changed[6:6];
    assign _4129 = _4125 & _4128;
    assign _4132 = _4129 ? _4131 : _4118;
    assign _4122 = f_changed[6:6];
    assign _4123 = ~ _4122;
    assign _4121 = f_chg_now[6:6];
    assign _4124 = _4121 & _4123;
    assign _4134 = _4124 ? _2933 : _4132;
    assign _4115 = _553 == _1855;
    assign _4120 = _4115 ? _1693 : _4118;
    assign _4114 = _553 == _1854;
    assign _4135 = _4114 ? _4134 : _4120;
    assign _133 = _4135;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4118 <= _1693;
        else
            _4118 <= _133;
    end
    assign _4166 = f_watch[6:6];
    assign _4165 = f_changed[6:6];
    assign _4167 = _4165 & _4166;
    assign _4169 = _4167 ? _4118 : _1693;
    assign _4153 = _4140 + _2933;
    assign _4149 = _4140 == _3651;
    assign _4150 = ~ _4149;
    assign _4147 = f_changed[7:7];
    assign _4151 = _4147 & _4150;
    assign _4154 = _4151 ? _4153 : _4140;
    assign _4144 = f_changed[7:7];
    assign _4145 = ~ _4144;
    assign _4143 = f_chg_now[7:7];
    assign _4146 = _4143 & _4145;
    assign _4156 = _4146 ? _2933 : _4154;
    assign _4137 = _553 == _1855;
    assign _4142 = _4137 ? _1693 : _4140;
    assign _4136 = _553 == _1854;
    assign _4157 = _4136 ? _4156 : _4142;
    assign _134 = _4157;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4140 <= _1693;
        else
            _4140 <= _134;
    end
    assign _4161 = f_watch[7:7];
    assign _4160 = f_changed[7:7];
    assign _4162 = _4160 & _4161;
    assign _4164 = _4162 ? _4140 : _1693;
    assign _4170 = _4164 < _4169;
    assign _4171 = _4170 ? _4169 : _4164;
    assign _4184 = _4171 < _4183;
    assign _4185 = _4184 ? _4183 : _4171;
    assign _4212 = _4185 < _4211;
    assign _4213 = _4212 ? _4211 : _4185;
    assign _4214 = f_unexp_now ? _4213 : _1693;
    assign _4263 = f_amb_now ? _4262 : _4214;
    assign _4158 = ts_reg[2:0];
    assign _4264 = _4158 < _4263;
    assign _4267 = _4264 ? ts_hi_m1 : _4265;
    assign _4269 = { _4267,
                     _4268 };
    assign _4270 = { _4269,
                     _716,
                     _3365,
                     f_pins_s };
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4273 <= _4335;
        else
            _4273 <= _4270;
    end
    assign _135 = _4273;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4297 <= _4335;
        else
            if (_4296)
                _4297 <= _135;
    end
    assign _4290 = _4288 + _2933;
    assign _4280 = _136 + _2712;
    assign _4278 = _136 - _2712;
    assign _4281 = _3794 ? _4280 : _4278;
    assign _3135 = _136 == _2677;
    assign _3793 = ~ _3135;
    assign _3794 = _314 & _3793;
    assign _4276 = _3794 ^ _4275;
    assign _4282 = _4276 ? _4281 : _136;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4285 <= _2717;
        else
            _4285 <= _4282;
    end
    assign _136 = _4285;
    assign _3784 = _136 == _2717;
    assign _4274 = ~ _3784;
    assign _138 = host_vlog_pop;
    assign _4275 = _138 & _4274;
    assign _4291 = _4275 ? _4290 : _4288;
    assign _139 = _4291;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4288 <= _1693;
        else
            _4288 <= _139;
    end
    always @* begin
        case (_4288)
        0:
            _4340 = _4297;
        1:
            _4340 = _4303;
        2:
            _4340 = _4309;
        3:
            _4340 = _4315;
        4:
            _4340 = _4321;
        5:
            _4340 = _4327;
        6:
            _4340 = _4333;
        default:
            _4340 = _4339;
        endcase
    end
    assign _4552 = 5'b11111;
    assign _4553 = _142 == _4552;
    assign _4554 = _4346 & _4553;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4555 <= _1863;
        else
            if (_4554)
                _4555 <= _317;
    end
    assign _4546 = 5'b11110;
    assign _4547 = _142 == _4546;
    assign _4548 = _4346 & _4547;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4549 <= _1863;
        else
            if (_4548)
                _4549 <= _317;
    end
    assign _4540 = 5'b11101;
    assign _4541 = _142 == _4540;
    assign _4542 = _4346 & _4541;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4543 <= _1863;
        else
            if (_4542)
                _4543 <= _317;
    end
    assign _4534 = 5'b11100;
    assign _4535 = _142 == _4534;
    assign _4536 = _4346 & _4535;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4537 <= _1863;
        else
            if (_4536)
                _4537 <= _317;
    end
    assign _4528 = 5'b11011;
    assign _4529 = _142 == _4528;
    assign _4530 = _4346 & _4529;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4531 <= _1863;
        else
            if (_4530)
                _4531 <= _317;
    end
    assign _4522 = 5'b11010;
    assign _4523 = _142 == _4522;
    assign _4524 = _4346 & _4523;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4525 <= _1863;
        else
            if (_4524)
                _4525 <= _317;
    end
    assign _4516 = 5'b11001;
    assign _4517 = _142 == _4516;
    assign _4518 = _4346 & _4517;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4519 <= _1863;
        else
            if (_4518)
                _4519 <= _317;
    end
    assign _4510 = 5'b11000;
    assign _4511 = _142 == _4510;
    assign _4512 = _4346 & _4511;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4513 <= _1863;
        else
            if (_4512)
                _4513 <= _317;
    end
    assign _4504 = 5'b10111;
    assign _4505 = _142 == _4504;
    assign _4506 = _4346 & _4505;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4507 <= _1863;
        else
            if (_4506)
                _4507 <= _317;
    end
    assign _4498 = 5'b10110;
    assign _4499 = _142 == _4498;
    assign _4500 = _4346 & _4499;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4501 <= _1863;
        else
            if (_4500)
                _4501 <= _317;
    end
    assign _4492 = 5'b10101;
    assign _4493 = _142 == _4492;
    assign _4494 = _4346 & _4493;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4495 <= _1863;
        else
            if (_4494)
                _4495 <= _317;
    end
    assign _4486 = 5'b10100;
    assign _4487 = _142 == _4486;
    assign _4488 = _4346 & _4487;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4489 <= _1863;
        else
            if (_4488)
                _4489 <= _317;
    end
    assign _4480 = 5'b10011;
    assign _4481 = _142 == _4480;
    assign _4482 = _4346 & _4481;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4483 <= _1863;
        else
            if (_4482)
                _4483 <= _317;
    end
    assign _4474 = 5'b10010;
    assign _4475 = _142 == _4474;
    assign _4476 = _4346 & _4475;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4477 <= _1863;
        else
            if (_4476)
                _4477 <= _317;
    end
    assign _4468 = 5'b10001;
    assign _4469 = _142 == _4468;
    assign _4470 = _4346 & _4469;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4471 <= _1863;
        else
            if (_4470)
                _4471 <= _317;
    end
    assign _4462 = 5'b10000;
    assign _4463 = _142 == _4462;
    assign _4464 = _4346 & _4463;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4465 <= _1863;
        else
            if (_4464)
                _4465 <= _317;
    end
    assign _4456 = 5'b01111;
    assign _4457 = _142 == _4456;
    assign _4458 = _4346 & _4457;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4459 <= _1863;
        else
            if (_4458)
                _4459 <= _317;
    end
    assign _4450 = 5'b01110;
    assign _4451 = _142 == _4450;
    assign _4452 = _4346 & _4451;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4453 <= _1863;
        else
            if (_4452)
                _4453 <= _317;
    end
    assign _4444 = 5'b01101;
    assign _4445 = _142 == _4444;
    assign _4446 = _4346 & _4445;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4447 <= _1863;
        else
            if (_4446)
                _4447 <= _317;
    end
    assign _4438 = 5'b01100;
    assign _4439 = _142 == _4438;
    assign _4440 = _4346 & _4439;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4441 <= _1863;
        else
            if (_4440)
                _4441 <= _317;
    end
    assign _4432 = 5'b01011;
    assign _4433 = _142 == _4432;
    assign _4434 = _4346 & _4433;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4435 <= _1863;
        else
            if (_4434)
                _4435 <= _317;
    end
    assign _4426 = 5'b01010;
    assign _4427 = _142 == _4426;
    assign _4428 = _4346 & _4427;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4429 <= _1863;
        else
            if (_4428)
                _4429 <= _317;
    end
    assign _4420 = 5'b01001;
    assign _4421 = _142 == _4420;
    assign _4422 = _4346 & _4421;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4423 <= _1863;
        else
            if (_4422)
                _4423 <= _317;
    end
    assign _4414 = 5'b01000;
    assign _4415 = _142 == _4414;
    assign _4416 = _4346 & _4415;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4417 <= _1863;
        else
            if (_4416)
                _4417 <= _317;
    end
    assign _4408 = 5'b00111;
    assign _4409 = _142 == _4408;
    assign _4410 = _4346 & _4409;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4411 <= _1863;
        else
            if (_4410)
                _4411 <= _317;
    end
    assign _4402 = 5'b00110;
    assign _4403 = _142 == _4402;
    assign _4404 = _4346 & _4403;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4405 <= _1863;
        else
            if (_4404)
                _4405 <= _317;
    end
    assign _4396 = 5'b00101;
    assign _4397 = _142 == _4396;
    assign _4398 = _4346 & _4397;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4399 <= _1863;
        else
            if (_4398)
                _4399 <= _317;
    end
    assign _4390 = 5'b00100;
    assign _4391 = _142 == _4390;
    assign _4392 = _4346 & _4391;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4393 <= _1863;
        else
            if (_4392)
                _4393 <= _317;
    end
    assign _4384 = 5'b00011;
    assign _4385 = _142 == _4384;
    assign _4386 = _4346 & _4385;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4387 <= _1863;
        else
            if (_4386)
                _4387 <= _317;
    end
    assign _4378 = 5'b00010;
    assign _4379 = _142 == _4378;
    assign _4380 = _4346 & _4379;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4381 <= _1863;
        else
            if (_4380)
                _4381 <= _317;
    end
    assign _4373 = _142 == _3773;
    assign _4374 = _4346 & _4373;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4375 <= _1863;
        else
            if (_4374)
                _4375 <= _317;
    end
    assign _4353 = f_rx_rc[4:0];
    assign _4354 = _4352 + _4353;
    assign _4348 = _142 + _3773;
    assign _4349 = _4346 ? _4348 : _142;
    assign _4355 = _315 ? _4354 : _4349;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4358 <= _3771;
        else
            _4358 <= _4355;
    end
    assign _142 = _4358;
    assign _4367 = _142 == _3771;
    assign _4368 = _4346 & _4367;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4369 <= _1863;
        else
            if (_4368)
                _4369 <= _317;
    end
    assign _4362 = _4352 + _3773;
    assign _4363 = _4360 ? _4362 : _4352;
    assign _143 = _4363;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4352 <= _3771;
        else
            _4352 <= _143;
    end
    always @* begin
        case (_4352)
        0:
            _4556 = _4369;
        1:
            _4556 = _4375;
        2:
            _4556 = _4381;
        3:
            _4556 = _4387;
        4:
            _4556 = _4393;
        5:
            _4556 = _4399;
        6:
            _4556 = _4405;
        7:
            _4556 = _4411;
        8:
            _4556 = _4417;
        9:
            _4556 = _4423;
        10:
            _4556 = _4429;
        11:
            _4556 = _4435;
        12:
            _4556 = _4441;
        13:
            _4556 = _4447;
        14:
            _4556 = _4453;
        15:
            _4556 = _4459;
        16:
            _4556 = _4465;
        17:
            _4556 = _4471;
        18:
            _4556 = _4477;
        19:
            _4556 = _4483;
        20:
            _4556 = _4489;
        21:
            _4556 = _4495;
        22:
            _4556 = _4501;
        23:
            _4556 = _4507;
        24:
            _4556 = _4513;
        25:
            _4556 = _4519;
        26:
            _4556 = _4525;
        27:
            _4556 = _4531;
        28:
            _4556 = _4537;
        29:
            _4556 = _4543;
        30:
            _4556 = _4549;
        default:
            _4556 = _4555;
        endcase
    end
    assign _4557 = 32'b00000000000000000000000000000001;
    assign _4558 = ts_reg + _4557;
    assign _147 = _4558;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            ts_reg <= _3361;
        else
            ts_reg <= _147;
    end
    assign _3367 = 2'b00;
    assign _3363 = { _3346,
                     f_unexp_now };
    assign _3365 = f_amb_now ? _3367 : _3363;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3368 <= _3367;
        else
            _3368 <= _3365;
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3358 <= _1685;
        else
            _3358 <= f_viol_now;
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3371 <= _3367;
        else
            _3371 <= f_winner;
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3332 <= _1685;
        else
            _3332 <= _1828;
    end
    assign _4559 = _693[60:60];
    assign _4560 = f_in_eval & _4559;
    assign _4561 = ~ _555;
    assign _4633 = _160 & _3277;
    assign _4634 = ~ _4633;
    assign _4583 = _732[23:16];
    assign _4582 = _693[23:16];
    assign _4584 = _718 ? _4583 : _4582;
    assign _4580 = _1264[86:79];
    assign _4579 = _1258[86:79];
    assign _4578 = _1252[86:79];
    assign _4577 = _613[86:79];
    always @* begin
        case (f_winner)
        0:
            _4581 = _4577;
        1:
            _4581 = _4578;
        2:
            _4581 = _4579;
        default:
            _4581 = _4580;
        endcase
    end
    assign _4585 = f_entry_now ? _4584 : _4581;
    assign _4586 = _4585 & f_a_mask;
    assign _4575 = ~ f_a_mask;
    assign _4576 = f_poe & _4575;
    assign _4587 = _4576 | _4586;
    assign _4627 = _4587 | _4626;
    assign _4628 = _4565 ? _4627 : f_poe;
    assign _4630 = _533 ? _1863 : _4628;
    assign _4632 = _2841 ? _1863 : _4630;
    assign _157 = _4632;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_poe <= _1863;
        else
            f_poe <= _157;
    end
    assign _4635 = f_poe & _4634;
    assign _160 = host_open_drain;
    assign _7233 = ~ _160;
    always @* begin
        case (_3266)
        0:
            _3275 = f_lane0_ck;
        1:
            _3275 = f_lane1_ck;
        default:
            _3275 = _3267;
        endcase
    end
    assign _3273 = f_lane1_out & _3267;
    assign _3272 = ~ f_lane1_out;
    assign _3270 = ~ f_lane0_out;
    assign _3271 = _3270 & _3267;
    assign _3269 = f_lane0_out & _3267;
    assign _3268 = ~ f_lane0_out;
    assign _3267 = f_pout[0:0];
    assign _3266 = _543[2:0];
    always @* begin
        case (_3266)
        0:
            _3274 = _3267;
        1:
            _3274 = f_lane0_out;
        2:
            _3274 = _3268;
        3:
            _3274 = _3269;
        4:
            _3274 = _3271;
        5:
            _3274 = f_lane1_out;
        6:
            _3274 = _3272;
        default:
            _3274 = _3273;
        endcase
    end
    assign _3265 = _545[0:0];
    assign _3276 = _3265 ? _3275 : _3274;
    always @* begin
        case (_3254)
        0:
            _3263 = f_lane0_ck;
        1:
            _3263 = f_lane1_ck;
        default:
            _3263 = _3255;
        endcase
    end
    assign _3261 = f_lane1_out & _3255;
    assign _3260 = ~ f_lane1_out;
    assign _3258 = ~ f_lane0_out;
    assign _3259 = _3258 & _3255;
    assign _3257 = f_lane0_out & _3255;
    assign _3256 = ~ f_lane0_out;
    assign _3255 = f_pout[1:1];
    assign _3254 = _543[5:3];
    always @* begin
        case (_3254)
        0:
            _3262 = _3255;
        1:
            _3262 = f_lane0_out;
        2:
            _3262 = _3256;
        3:
            _3262 = _3257;
        4:
            _3262 = _3259;
        5:
            _3262 = f_lane1_out;
        6:
            _3262 = _3260;
        default:
            _3262 = _3261;
        endcase
    end
    assign _3253 = _545[1:1];
    assign _3264 = _3253 ? _3263 : _3262;
    always @* begin
        case (_3242)
        0:
            _3251 = f_lane0_ck;
        1:
            _3251 = f_lane1_ck;
        default:
            _3251 = _3243;
        endcase
    end
    assign _3249 = f_lane1_out & _3243;
    assign _3248 = ~ f_lane1_out;
    assign _3246 = ~ f_lane0_out;
    assign _3247 = _3246 & _3243;
    assign _3245 = f_lane0_out & _3243;
    assign _3244 = ~ f_lane0_out;
    assign _3243 = f_pout[2:2];
    assign _3242 = _543[8:6];
    always @* begin
        case (_3242)
        0:
            _3250 = _3243;
        1:
            _3250 = f_lane0_out;
        2:
            _3250 = _3244;
        3:
            _3250 = _3245;
        4:
            _3250 = _3247;
        5:
            _3250 = f_lane1_out;
        6:
            _3250 = _3248;
        default:
            _3250 = _3249;
        endcase
    end
    assign _3241 = _545[2:2];
    assign _3252 = _3241 ? _3251 : _3250;
    always @* begin
        case (_3230)
        0:
            _3239 = f_lane0_ck;
        1:
            _3239 = f_lane1_ck;
        default:
            _3239 = _3231;
        endcase
    end
    assign _3237 = f_lane1_out & _3231;
    assign _3236 = ~ f_lane1_out;
    assign _3234 = ~ f_lane0_out;
    assign _3235 = _3234 & _3231;
    assign _3233 = f_lane0_out & _3231;
    assign _3232 = ~ f_lane0_out;
    assign _3231 = f_pout[3:3];
    assign _3230 = _543[11:9];
    always @* begin
        case (_3230)
        0:
            _3238 = _3231;
        1:
            _3238 = f_lane0_out;
        2:
            _3238 = _3232;
        3:
            _3238 = _3233;
        4:
            _3238 = _3235;
        5:
            _3238 = f_lane1_out;
        6:
            _3238 = _3236;
        default:
            _3238 = _3237;
        endcase
    end
    assign _3229 = _545[3:3];
    assign _3240 = _3229 ? _3239 : _3238;
    always @* begin
        case (_3218)
        0:
            _3227 = f_lane0_ck;
        1:
            _3227 = f_lane1_ck;
        default:
            _3227 = _3219;
        endcase
    end
    assign _3225 = f_lane1_out & _3219;
    assign _3224 = ~ f_lane1_out;
    assign _3222 = ~ f_lane0_out;
    assign _3223 = _3222 & _3219;
    assign _3221 = f_lane0_out & _3219;
    assign _3220 = ~ f_lane0_out;
    assign _3219 = f_pout[4:4];
    assign _3218 = _543[14:12];
    always @* begin
        case (_3218)
        0:
            _3226 = _3219;
        1:
            _3226 = f_lane0_out;
        2:
            _3226 = _3220;
        3:
            _3226 = _3221;
        4:
            _3226 = _3223;
        5:
            _3226 = f_lane1_out;
        6:
            _3226 = _3224;
        default:
            _3226 = _3225;
        endcase
    end
    assign _3217 = _545[4:4];
    assign _3228 = _3217 ? _3227 : _3226;
    always @* begin
        case (_3206)
        0:
            _3215 = f_lane0_ck;
        1:
            _3215 = f_lane1_ck;
        default:
            _3215 = _3207;
        endcase
    end
    assign _3213 = f_lane1_out & _3207;
    assign _3212 = ~ f_lane1_out;
    assign _3210 = ~ f_lane0_out;
    assign _3211 = _3210 & _3207;
    assign _3209 = f_lane0_out & _3207;
    assign _3208 = ~ f_lane0_out;
    assign _3207 = f_pout[5:5];
    assign _3206 = _543[17:15];
    always @* begin
        case (_3206)
        0:
            _3214 = _3207;
        1:
            _3214 = f_lane0_out;
        2:
            _3214 = _3208;
        3:
            _3214 = _3209;
        4:
            _3214 = _3211;
        5:
            _3214 = f_lane1_out;
        6:
            _3214 = _3212;
        default:
            _3214 = _3213;
        endcase
    end
    assign _3205 = _545[5:5];
    assign _3216 = _3205 ? _3215 : _3214;
    always @* begin
        case (_3194)
        0:
            _3203 = f_lane0_ck;
        1:
            _3203 = f_lane1_ck;
        default:
            _3203 = _3195;
        endcase
    end
    assign _3201 = f_lane1_out & _3195;
    assign _3200 = ~ f_lane1_out;
    assign _3198 = ~ f_lane0_out;
    assign _3199 = _3198 & _3195;
    assign _3197 = f_lane0_out & _3195;
    assign _3196 = ~ f_lane0_out;
    assign _3195 = f_pout[6:6];
    assign _3194 = _543[20:18];
    always @* begin
        case (_3194)
        0:
            _3202 = _3195;
        1:
            _3202 = f_lane0_out;
        2:
            _3202 = _3196;
        3:
            _3202 = _3197;
        4:
            _3202 = _3199;
        5:
            _3202 = f_lane1_out;
        6:
            _3202 = _3200;
        default:
            _3202 = _3201;
        endcase
    end
    assign _3193 = _545[6:6];
    assign _3204 = _3193 ? _3203 : _3202;
    assign _4654 = _2228 & _162;
    assign _162 = host_lane1_cpha;
    assign _4652 = ~ _162;
    assign _4653 = f_strobe1 ? _4652 : _3189;
    assign _4655 = _4643 ? _4654 : _4653;
    assign _4657 = _4638 ? _1685 : _4655;
    assign _163 = _4657;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3189 <= _1685;
        else
            _3189 <= _163;
    end
    assign _165 = host_lane1_cpol;
    assign f_lane1_ck = _165 ^ _3189;
    assign _4676 = _2582 & _167;
    assign _167 = host_lane0_cpha;
    assign _4674 = ~ _167;
    assign _4675 = f_strobe0 ? _4674 : _3185;
    assign _4677 = _4665 ? _4676 : _4675;
    assign _4679 = _4660 ? _1685 : _4677;
    assign _168 = _4679;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3185 <= _1685;
        else
            _3185 <= _168;
    end
    assign _170 = host_lane0_cpol;
    assign f_lane0_ck = _170 ^ _3185;
    always @* begin
        case (_3171)
        0:
            _3191 = f_lane0_ck;
        1:
            _3191 = f_lane1_ck;
        default:
            _3191 = _3175;
        endcase
    end
    assign _3181 = f_lane1_out & _3175;
    assign _3180 = ~ f_lane1_out;
    assign _3178 = ~ f_lane0_out;
    assign _3179 = _3178 & _3175;
    assign _3177 = f_lane0_out & _3175;
    assign _3176 = ~ f_lane0_out;
    assign _7224 = _7223[3:0];
    assign _7226 = { _7224,
                     _2717 };
    assign _7220 = _7219[5:0];
    assign _7222 = { _7220,
                     _3367 };
    assign _7216 = f_tx_sr[6:0];
    assign _7218 = { _7216,
                     _1685 };
    assign _7215 = f_w_tx_pin[0:0];
    assign _7219 = _7215 ? _7218 : f_tx_sr;
    assign _7214 = f_w_tx_pin[1:1];
    assign _7223 = _7214 ? _7222 : _7219;
    assign _7213 = f_w_tx_pin[2:2];
    assign _7227 = _7213 ? _7226 : _7223;
    assign _7228 = _7227 & _4626;
    assign _4622 = _4621[3:0];
    assign _4624 = { _4622,
                     _2717 };
    assign _4618 = _4617[5:0];
    assign _4620 = { _4618,
                     _3367 };
    assign _4614 = _4613[6:0];
    assign _4616 = { _4614,
                     _1685 };
    assign _4611 = 8'b00001111;
    assign _4610 = 8'b00000011;
    always @* begin
        case (_4608)
        0:
            _4613 = _3029;
        1:
            _4613 = _4610;
        2:
            _4613 = _4611;
        default:
            _4613 = _1861;
        endcase
    end
    assign _4603 = f_w_tx_pin[0:0];
    assign _4617 = _4603 ? _4616 : _4613;
    assign _4602 = f_w_tx_pin[1:1];
    assign _4621 = _4602 ? _4620 : _4617;
    assign _4601 = f_w_tx_pin[2:2];
    assign _4625 = _4601 ? _4624 : _4621;
    assign _4588 = ~ f_entry_now;
    assign f_a_tx_en = _4588 & _4593;
    assign _4626 = f_a_tx_en ? _4625 : _1863;
    assign _7211 = ~ _4626;
    assign _7206 = _732[15:8];
    assign _7205 = _693[15:8];
    assign _7207 = _718 ? _7206 : _7205;
    assign _7203 = _1264[78:71];
    assign _7202 = _1258[78:71];
    assign _7201 = _1252[78:71];
    assign _7200 = _613[78:71];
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
    assign _4572 = _732[7:0];
    assign _4571 = _693[7:0];
    assign _4573 = _718 ? _4572 : _4571;
    assign _4569 = _1264[70:63];
    assign _4568 = _1258[70:63];
    assign _4567 = _1252[70:63];
    assign _4566 = _613[70:63];
    always @* begin
        case (f_winner)
        0:
            _4570 = _4566;
        1:
            _4570 = _4567;
        2:
            _4570 = _4568;
        default:
            _4570 = _4569;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4573 : _4570;
    assign _7198 = ~ f_a_mask;
    assign _7199 = f_pout & _7198;
    assign _7210 = _7199 | _7209;
    assign _7212 = _7210 & _7211;
    assign _7229 = _7212 | _7228;
    assign _4563 = _1193 == _3367;
    assign f_drive = _4563 | _1195;
    assign _4565 = f_act_en & f_drive;
    assign _7230 = _4565 ? _7229 : f_pout;
    assign _172 = host_cover_en;
    assign _174 = host_trace_en;
    assign _2839 = _174 & _172;
    assign _2840 = ~ _2839;
    assign _2835 = { gnd,
                     _518 };
    assign _2836 = _2835 < _1923;
    assign _2833 = { gnd,
                     _184 };
    assign _2834 = _2833 < _1923;
    assign _2837 = _2834 & _2836;
    assign _176 = host_crc_expect;
    assign _7191 = 32'b11111111111111111111111111111111;
    assign _4791 = 32'b11101101101110001000001100100000;
    assign _4789 = _4783[31:1];
    assign _4790 = { _1685,
                     _4789 };
    assign _4792 = _4790 ^ _4791;
    assign _4786 = _4783[31:1];
    assign _4787 = { _1685,
                     _4786 };
    assign _4779 = _4773[31:1];
    assign _4780 = { _1685,
                     _4779 };
    assign _4782 = _4780 ^ _4791;
    assign _4776 = _4773[31:1];
    assign _4777 = { _1685,
                     _4776 };
    assign _4769 = _4763[31:1];
    assign _4770 = { _1685,
                     _4769 };
    assign _4772 = _4770 ^ _4791;
    assign _4766 = _4763[31:1];
    assign _4767 = { _1685,
                     _4766 };
    assign _4759 = _4753[31:1];
    assign _4760 = { _1685,
                     _4759 };
    assign _4762 = _4760 ^ _4791;
    assign _4756 = _4753[31:1];
    assign _4757 = { _1685,
                     _4756 };
    assign _4749 = _4743[31:1];
    assign _4750 = { _1685,
                     _4749 };
    assign _4752 = _4750 ^ _4791;
    assign _4746 = _4743[31:1];
    assign _4747 = { _1685,
                     _4746 };
    assign _4739 = _4733[31:1];
    assign _4740 = { _1685,
                     _4739 };
    assign _4742 = _4740 ^ _4791;
    assign _4736 = _4733[31:1];
    assign _4737 = { _1685,
                     _4736 };
    assign _4729 = _4723[31:1];
    assign _4730 = { _1685,
                     _4729 };
    assign _4732 = _4730 ^ _4791;
    assign _4726 = _4723[31:1];
    assign _4727 = { _1685,
                     _4726 };
    assign _4719 = _4713[31:1];
    assign _4720 = { _1685,
                     _4719 };
    assign _4722 = _4720 ^ _4791;
    assign _4716 = _4713[31:1];
    assign _4717 = { _1685,
                     _4716 };
    assign _4710 = _284[127:120];
    assign _4709 = _284[119:112];
    assign _4708 = _284[111:104];
    assign _4707 = _284[103:96];
    assign _4706 = _284[95:88];
    assign _4705 = _284[87:80];
    assign _4704 = _284[79:72];
    assign _4703 = _284[71:64];
    assign _4702 = _284[63:56];
    assign _4701 = _284[55:48];
    assign _4700 = _284[47:40];
    assign _4699 = _284[39:32];
    assign _4698 = _284[31:24];
    assign _4697 = _284[23:16];
    assign _4696 = _284[15:8];
    assign _4695 = _284[7:0];
    assign _4692 = f_sw_cnt[3:0];
    assign _4694 = _4692 - _2712;
    always @* begin
        case (_4694)
        0:
            _4711 = _4695;
        1:
            _4711 = _4696;
        2:
            _4711 = _4697;
        3:
            _4711 = _4698;
        4:
            _4711 = _4699;
        5:
            _4711 = _4700;
        6:
            _4711 = _4701;
        7:
            _4711 = _4702;
        8:
            _4711 = _4703;
        9:
            _4711 = _4704;
        10:
            _4711 = _4705;
        11:
            _4711 = _4706;
        12:
            _4711 = _4707;
        13:
            _4711 = _4708;
        14:
            _4711 = _4709;
        default:
            _4711 = _4710;
        endcase
    end
    assign _4712 = { _593,
                     _4711 };
    assign _4689 = f_sw_cnt == _1700;
    assign _4690 = ~ _4689;
    assign _4794 = _4690 ? _4793 : _4687;
    assign _4687 = _4682 ? _7191 : _4685;
    assign _4795 = f_sweeping ? _4794 : _4687;
    assign _177 = _4795;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4685 <= _7191;
        else
            _4685 <= _177;
    end
    assign _4713 = _4685 ^ _4712;
    assign _4714 = _4713[0:0];
    assign _4723 = _4714 ? _4722 : _4717;
    assign _4724 = _4723[0:0];
    assign _4733 = _4724 ? _4732 : _4727;
    assign _4734 = _4733[0:0];
    assign _4743 = _4734 ? _4742 : _4737;
    assign _4744 = _4743[0:0];
    assign _4753 = _4744 ? _4752 : _4747;
    assign _4754 = _4753[0:0];
    assign _4763 = _4754 ? _4762 : _4757;
    assign _4764 = _4763[0:0];
    assign _4773 = _4764 ? _4772 : _4767;
    assign _4774 = _4773[0:0];
    assign _4783 = _4774 ? _4782 : _4777;
    assign _4784 = _4783[0:0];
    assign _4793 = _4784 ? _4792 : _4787;
    assign _7192 = _4793 ^ _7191;
    assign f_sw_match = _7192 == _176;
    assign _7194 = f_sw_last ? f_sw_match : _7190;
    assign _7196 = _7178 ? _1685 : _7194;
    assign _7185 = f_store_we | _180;
    assign _7186 = _7185 | f_spec_we;
    assign _7188 = _7186 ? _1685 : f_image_valid;
    assign _7190 = _4682 ? _1685 : _7188;
    assign _4798 = 13'b0000000000001;
    assign _4799 = f_sw_cnt + _4798;
    assign _4797 = _4682 ? _1700 : f_sw_cnt;
    assign _4800 = f_sweeping ? _4799 : _4797;
    assign _178 = _4800;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_sw_cnt <= _1700;
        else
            f_sw_cnt <= _178;
    end
    assign f_sw_last = f_sw_cnt == _1925;
    assign _7181 = f_sw_last ? _1685 : _7174;
    assign _180 = host_crc_expect_we;
    assign _7175 = _540 | _506;
    assign _7176 = _7175 | _180;
    assign _7177 = _7176 | f_spec_we;
    assign _7178 = f_sweeping & _7177;
    assign _7183 = _7178 ? _1685 : _7181;
    assign _4681 = ~ f_sweeping;
    assign _7167 = f_entry_now ? _1855 : _553;
    assign _7163 = _7092 ? _1854 : _553;
    assign _7154 = f_policy == _3288;
    assign _7156 = _7154 ? _3367 : _553;
    assign _7153 = f_policy == _1855;
    assign _7158 = _7153 ? _1854 : _7156;
    assign _7152 = f_policy == _3367;
    assign _7160 = _7152 ? _3367 : _7158;
    assign _7161 = f_viol_now ? _7160 : _553;
    assign _1823 = f_chgmask3 & f_multi_eff;
    assign _1825 = _1823 == _1863;
    assign _1816 = _1771 == _1682;
    assign _1811 = 16'b0000000000000000;
    assign _1812 = _1771 == _1811;
    assign _1813 = _1812 & _1793;
    assign _1810 = _1733 == _1767;
    assign _1814 = _1810 | _1813;
    assign _1817 = _1732 ? _1816 : _1814;
    assign _1807 = _1222[3:0];
    assign _1809 = _1807 == _2717;
    assign _1818 = _1809 | _1817;
    assign _1805 = _1771 == _1682;
    assign _1801 = _1771 == _1811;
    assign _1802 = _1801 & _1793;
    assign _1799 = _1733 == _1767;
    assign _1803 = _1799 | _1802;
    assign _1806 = _1732 ? _1805 : _1803;
    assign _1797 = _1751 == _1682;
    assign _1792 = { _1700,
                     f_adjage3 };
    assign _1793 = _1730 < _1792;
    assign _1790 = _1751 == _1811;
    assign _1794 = _1790 & _1793;
    assign _1788 = _1733 == _1748;
    assign _1795 = _1788 | _1794;
    assign _1798 = _1732 ? _1797 : _1795;
    assign _1787 = _1264[104:103];
    always @* begin
        case (_1787)
        0:
            _1819 = vdd;
        1:
            _1819 = _1798;
        2:
            _1819 = _1806;
        default:
            _1819 = _1818;
        endcase
    end
    assign _1786 = ~ _1195;
    assign _1820 = _1786 | _1819;
    assign _1771 = _1264[57:42];
    assign _1773 = _1771 == _1682;
    assign _1766 = 17'b00000000000000000;
    assign _1761 = _1629[73:58];
    assign _1759 = _284[73:58];
    assign _1758 = _602[73:58];
    assign _1756 = f_beat_r == _2903;
    assign _1757 = f_in_fetch & _1756;
    assign _1760 = _1757 ? _1759 : _1758;
    assign _1762 = _662 ? _1761 : _1760;
    assign _1763 = { gnd,
                     _1762 };
    assign _1764 = _1763 + _1744;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1767 <= _1766;
        else
            _1767 <= _1764;
    end
    assign _1768 = _1767 < _1733;
    assign _1769 = ~ _1768;
    assign _1751 = _1264[41:26];
    assign _1753 = _1751 == _1811;
    assign _1743 = 14'b00000000000000;
    assign _1744 = { _1743,
                     _1669 };
    assign _1740 = _1629[57:42];
    assign _1738 = _284[57:42];
    assign _1737 = _602[57:42];
    assign _1735 = f_beat_r == _2903;
    assign _1736 = f_in_fetch & _1735;
    assign _1739 = _1736 ? _1738 : _1737;
    assign _1741 = _662 ? _1740 : _1739;
    assign _1742 = { gnd,
                     _1741 };
    assign _1745 = _1742 + _1744;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1748 <= _1766;
        else
            _1748 <= _1745;
    end
    assign _1733 = { gnd,
                     _1730 };
    assign _1749 = _1733 < _1748;
    assign _1750 = ~ _1749;
    assign _1754 = _1750 | _1753;
    assign _1770 = _1754 & _1769;
    assign _1675 = _1264[25:24];
    always @* begin
        case (_1675)
        0:
            _1730 = f_clk0;
        1:
            _1730 = _646;
        2:
            _1730 = _649;
        default:
            _1730 = _649;
        endcase
    end
    assign _1732 = _1730 == _1682;
    assign _1774 = _1732 ? _1773 : _1770;
    assign _1724 = f_changed_all & f_chgmask3;
    assign _1726 = _1724 == _1863;
    assign _1727 = ~ _1726;
    assign _1723 = f_chgmask3 == _1863;
    assign _1728 = _1723 | _1727;
    assign _1717 = _1264[7:0];
    assign _1715 = _1264[15:8];
    assign _1716 = f_pins_s ^ _1715;
    assign _1718 = _1716 & _1717;
    assign _1720 = _1718 == _1863;
    assign _1721 = f_valid3 & _1720;
    assign _1729 = _1721 & _1728;
    assign _1775 = _1729 & _1774;
    assign _1785 = _1775 & _1784;
    assign _1821 = _1785 & _1820;
    assign _1822 = f_in_eval & _1821;
    assign _1826 = _1822 & _1825;
    assign f_fire3 = _1826 & _1279;
    assign _1244 = f_chgmask0 & f_multi_eff;
    assign _1246 = _1244 == _1863;
    assign _1232 = _1059 == _1682;
    assign _1228 = _1059 == _1811;
    assign _1229 = _1228 & _1206;
    assign _1226 = _654 == _1055;
    assign _1230 = _1226 | _1229;
    assign _1233 = _652 ? _1232 : _1230;
    assign _1223 = _1222[3:0];
    assign _1225 = _1223 == _2717;
    assign _1234 = _1225 | _1233;
    assign _1218 = _1059 == _1682;
    assign _1214 = _1059 == _1811;
    assign _1215 = _1214 & _1206;
    assign _1212 = _654 == _1055;
    assign _1216 = _1212 | _1215;
    assign _1219 = _652 ? _1218 : _1216;
    assign _1210 = _1039 == _1682;
    assign _1205 = { _1700,
                     f_adjage0 };
    assign _1206 = _650 < _1205;
    assign _1200 = _1039 == _1811;
    assign _1207 = _1200 & _1206;
    assign _1198 = _654 == _1036;
    assign _1208 = _1198 | _1207;
    assign _1211 = _652 ? _1210 : _1208;
    assign _1197 = _613[104:103];
    always @* begin
        case (_1197)
        0:
            _1235 = vdd;
        1:
            _1235 = _1211;
        2:
            _1235 = _1219;
        default:
            _1235 = _1234;
        endcase
    end
    assign _1196 = ~ _1195;
    assign _1236 = _1196 | _1235;
    assign _1059 = _613[57:42];
    assign _1061 = _1059 == _1682;
    assign _1049 = f_shadow0[121:106];
    assign _1047 = _284[121:106];
    assign _1046 = _611[121:106];
    assign _1044 = f_beat_r == _2933;
    assign _1045 = f_in_fetch & _1044;
    assign _1048 = _1045 ? _1047 : _1046;
    assign _1050 = _662 ? _1049 : _1048;
    assign _1051 = { gnd,
                     _1050 };
    assign _1052 = _1051 + _1032;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1055 <= _1766;
        else
            _1055 <= _1052;
    end
    assign _1056 = _1055 < _654;
    assign _1057 = ~ _1056;
    assign _1039 = _613[41:26];
    assign _1041 = _1039 == _1811;
    assign _1032 = { _1743,
                     _1031 };
    assign _672 = f_shadow0[105:90];
    assign _667 = _284[105:90];
    assign _666 = _611[105:90];
    assign _664 = f_beat_r == _2933;
    assign _665 = f_in_fetch & _664;
    assign _668 = _665 ? _667 : _666;
    assign _673 = _662 ? _672 : _668;
    assign _674 = { gnd,
                    _673 };
    assign _1033 = _674 + _1032;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1036 <= _1766;
        else
            _1036 <= _1033;
    end
    assign _654 = { gnd,
                    _650 };
    assign _1037 = _654 < _1036;
    assign _1038 = ~ _1037;
    assign _1042 = _1038 | _1041;
    assign _1058 = _1042 & _1057;
    assign _640 = _613[25:24];
    always @* begin
        case (_640)
        0:
            _650 = f_clk0;
        1:
            _650 = _646;
        2:
            _650 = _649;
        default:
            _650 = _649;
        endcase
    end
    assign _652 = _650 == _1682;
    assign _1062 = _652 ? _1061 : _1058;
    assign _634 = f_changed_all & f_chgmask0;
    assign _636 = _634 == _1863;
    assign _637 = ~ _636;
    assign _624 = f_chgmask0 == _1863;
    assign _638 = _624 | _637;
    assign _617 = _613[7:0];
    assign _615 = _613[15:8];
    assign _616 = f_pins_s ^ _615;
    assign _618 = _616 & _617;
    assign _620 = _618 == _1863;
    assign _601 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _7142 = f_beat_r == _2903;
    assign _7143 = _7142 ? _284 : _602;
    assign _7134 = f_beat_r + _2933;
    assign _7136 = _718 ? _1693 : _7134;
    assign _7130 = _7092 ? _1693 : f_beat_r;
    assign _7125 = f_policy == _1855;
    assign _7127 = _7125 ? _1693 : f_beat_r;
    assign _3349 = f_changed_all & f_watch;
    assign _3351 = _3349 == _1863;
    assign _3352 = ~ _3351;
    assign _3347 = ~ _1828;
    assign _3348 = f_in_eval & _3347;
    assign f_unexp_now = _3348 & _3352;
    assign _4804 = ~ f_amb_now;
    assign _4805 = _3346 & _4804;
    assign _4807 = _4805 ? _2845 : _4803;
    assign _4808 = _1828 ? _4803 : _4807;
    assign _4803 = f_act_en ? _1685 : _3344;
    assign _4801 = _553 == _1855;
    assign _4809 = _4801 ? _4808 : _4803;
    assign _181 = _4809;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3344 <= _1685;
        else
            _3344 <= _181;
    end
    assign _3345 = ~ _3344;
    assign _7119 = { _1700,
                     _5752 };
    assign _7115 = _698 & f_tick;
    assign _7114 = 15'b000000000000000;
    assign _7116 = { _7114,
                     _7115 };
    assign _7111 = 16'b0000000000000001;
    assign _7112 = f_clk0 + _7111;
    assign _7108 = f_clk0 == _1682;
    assign _7109 = ~ _7108;
    assign _7110 = f_tick & _7109;
    assign _7113 = _7110 ? _7112 : f_clk0;
    assign _7105 = f_ent_rst[0:0];
    assign _7106 = f_pre_fix & _7105;
    assign _7117 = _7106 ? _7116 : _7113;
    assign _7103 = f_a_rst[0:0];
    assign _724 = f_pf_got == _3657;
    assign _728 = _724 & f_pf_infl;
    assign _722 = f_pf_got[2:2];
    assign _729 = _722 | _728;
    assign _717 = f_pf_loc == _716;
    assign _712 = 6'b000000;
    assign _4858 = _4857 ? _4853 : f_pf_loc;
    assign _182 = _4858;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pf_loc <= _712;
        else
            f_pf_loc <= _182;
    end
    assign _4850 = _4832 ? _4811 : _4815;
    assign _4849 = _4835 ? _4820 : _4825;
    assign _4851 = _4846 ? _4850 : _4849;
    assign _4847 = _4835 | _4837;
    assign _4846 = _4832 | _4833;
    assign _4848 = _4846 | _4847;
    assign _4852 = _4848 ? _4851 : _4825;
    assign _4843 = _4814 ? _4811 : _4815;
    assign _4842 = _4823 ? _4820 : _4825;
    assign _4844 = _4839 ? _4843 : _4842;
    assign _4840 = _4823 | _4828;
    assign _4839 = _4814 | _4818;
    assign _4841 = _4839 | _4840;
    assign _4845 = _4841 ? _4844 : _4825;
    assign _1779 = _1264[62:62];
    assign _1778 = _1776 == _2717;
    assign _1780 = _1778 & _1779;
    assign _1781 = _1780 & f_tx_last;
    assign _1782 = ~ _1781;
    assign _1776 = _1264[61:58];
    always @* begin
        case (_1776)
        0:
            _1783 = _1782;
        1:
            _1783 = _1078;
        2:
            _1783 = _1082;
        3:
            _1783 = _1086;
        4:
            _1783 = f_tx_empty;
        5:
            _1783 = _1090;
        6:
            _1783 = f_flag6;
        7:
            _1783 = f_match_a;
        8:
            _1783 = _1142;
        9:
            _1783 = _1145;
        10:
            _1783 = _1148;
        11:
            _1783 = _1151;
        12:
            _1783 = _1156;
        13:
            _1783 = f_flag13;
        14:
            _1783 = _1179;
        default:
            _1783 = f_flag15;
        endcase
    end
    assign _1784 = _1783 ^ _1779;
    assign _4837 = _4828 & _1784;
    assign _4835 = _4823 & _1566;
    assign _4833 = _4818 & _1400;
    assign _1067 = _613[62:62];
    assign _1066 = _1064 == _2717;
    assign _1068 = _1066 & _1067;
    assign _1072 = _1068 & f_tx_last;
    assign _1073 = ~ _1072;
    assign _1064 = _613[61:58];
    always @* begin
        case (_1064)
        0:
            _1188 = _1073;
        1:
            _1188 = _1078;
        2:
            _1188 = _1082;
        3:
            _1188 = _1086;
        4:
            _1188 = f_tx_empty;
        5:
            _1188 = _1090;
        6:
            _1188 = f_flag6;
        7:
            _1188 = f_match_a;
        8:
            _1188 = _1142;
        9:
            _1188 = _1145;
        10:
            _1188 = _1148;
        11:
            _1188 = _1151;
        12:
            _1188 = _1156;
        13:
            _1188 = f_flag13;
        14:
            _1188 = _1179;
        default:
            _1188 = f_flag15;
        endcase
    end
    assign _1189 = _1188 ^ _1067;
    assign _4832 = _4814 & _1189;
    assign _4834 = _4832 | _4833;
    assign _4836 = _4834 | _4835;
    assign _4838 = _4836 | _4837;
    assign _4853 = _4838 ? _4852 : _4845;
    assign _4854 = _4853 == f_pf_loc;
    assign _4855 = ~ _4854;
    assign _4831 = ~ f_pf_on;
    assign _4856 = _4831 | _4855;
    assign _4826 = _4825 == _716;
    assign _4827 = ~ _4826;
    assign _4828 = f_valid3 & _4827;
    assign _4821 = _4820 == _716;
    assign _4822 = ~ _4821;
    assign _4823 = f_valid2 & _4822;
    assign _4816 = _4815 == _716;
    assign _4817 = ~ _4816;
    assign _4818 = f_valid1 & _4817;
    assign _184 = host_start_loc;
    assign _4825 = _1264[110:105];
    assign _4820 = _1258[110:105];
    assign _4815 = _1252[110:105];
    assign _1608 = f_chgmask2 & f_multi_eff;
    assign _1610 = _1608 == _1863;
    assign _1601 = _1553 == _1682;
    assign _1597 = _1553 == _1811;
    assign _1598 = _1597 & _1578;
    assign _1595 = _1466 == _1549;
    assign _1599 = _1595 | _1598;
    assign _1602 = _1465 ? _1601 : _1599;
    assign _1592 = _1222[3:0];
    assign _1594 = _1592 == _2717;
    assign _1603 = _1594 | _1602;
    assign _1590 = _1553 == _1682;
    assign _1586 = _1553 == _1811;
    assign _1587 = _1586 & _1578;
    assign _1584 = _1466 == _1549;
    assign _1588 = _1584 | _1587;
    assign _1591 = _1465 ? _1590 : _1588;
    assign _1582 = _1533 == _1682;
    assign _1577 = { _1700,
                     f_adjage2 };
    assign _1578 = _1463 < _1577;
    assign _1572 = _1533 == _1811;
    assign _1579 = _1572 & _1578;
    assign _1570 = _1466 == _1530;
    assign _1580 = _1570 | _1579;
    assign _1583 = _1465 ? _1582 : _1580;
    assign _1569 = _1258[104:103];
    always @* begin
        case (_1569)
        0:
            _1604 = vdd;
        1:
            _1604 = _1583;
        2:
            _1604 = _1591;
        default:
            _1604 = _1603;
        endcase
    end
    assign _1568 = ~ _1195;
    assign _1605 = _1568 | _1604;
    assign _1561 = _1258[62:62];
    assign _1560 = _1558 == _2717;
    assign _1562 = _1560 & _1561;
    assign _1563 = _1562 & f_tx_last;
    assign _1564 = ~ _1563;
    assign _1558 = _1258[61:58];
    always @* begin
        case (_1558)
        0:
            _1565 = _1564;
        1:
            _1565 = _1078;
        2:
            _1565 = _1082;
        3:
            _1565 = _1086;
        4:
            _1565 = f_tx_empty;
        5:
            _1565 = _1090;
        6:
            _1565 = f_flag6;
        7:
            _1565 = f_match_a;
        8:
            _1565 = _1142;
        9:
            _1565 = _1145;
        10:
            _1565 = _1148;
        11:
            _1565 = _1151;
        12:
            _1565 = _1156;
        13:
            _1565 = f_flag13;
        14:
            _1565 = _1179;
        default:
            _1565 = f_flag15;
        endcase
    end
    assign _1566 = _1565 ^ _1561;
    assign _1553 = _1258[57:42];
    assign _1555 = _1553 == _1682;
    assign _1543 = f_shadow2[89:74];
    assign _1541 = _284[89:74];
    assign _1540 = _605[89:74];
    assign _1538 = f_beat_r == _3657;
    assign _1539 = f_in_fetch & _1538;
    assign _1542 = _1539 ? _1541 : _1540;
    assign _1544 = _662 ? _1543 : _1542;
    assign _1545 = { gnd,
                     _1544 };
    assign _1546 = _1545 + _1526;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1549 <= _1766;
        else
            _1549 <= _1546;
    end
    assign _1550 = _1549 < _1466;
    assign _1551 = ~ _1550;
    assign _1533 = _1258[41:26];
    assign _1535 = _1533 == _1811;
    assign _1526 = { _1743,
                     _1525 };
    assign _1476 = f_shadow2[73:58];
    assign _1471 = _284[73:58];
    assign _1470 = _605[73:58];
    assign _1468 = f_beat_r == _3657;
    assign _1469 = f_in_fetch & _1468;
    assign _1472 = _1469 ? _1471 : _1470;
    assign _1477 = _662 ? _1476 : _1472;
    assign _1478 = { gnd,
                     _1477 };
    assign _1527 = _1478 + _1526;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1530 <= _1766;
        else
            _1530 <= _1527;
    end
    assign _1466 = { gnd,
                     _1463 };
    assign _1531 = _1466 < _1530;
    assign _1532 = ~ _1531;
    assign _1536 = _1532 | _1535;
    assign _1552 = _1536 & _1551;
    assign _1462 = _1258[25:24];
    always @* begin
        case (_1462)
        0:
            _1463 = f_clk0;
        1:
            _1463 = _646;
        2:
            _1463 = _649;
        default:
            _1463 = _649;
        endcase
    end
    assign _1465 = _1463 == _1682;
    assign _1556 = _1465 ? _1555 : _1552;
    assign _1456 = f_changed_all & f_chgmask2;
    assign _1458 = _1456 == _1863;
    assign _1459 = ~ _1458;
    assign _1455 = f_chgmask2 == _1863;
    assign _1460 = _1455 | _1459;
    assign _1449 = _1258[7:0];
    assign _1447 = _1258[15:8];
    assign _1448 = f_pins_s ^ _1447;
    assign _1450 = _1448 & _1449;
    assign _1452 = _1450 == _1863;
    assign _1453 = f_valid2 & _1452;
    assign _1461 = _1453 & _1460;
    assign _1557 = _1461 & _1556;
    assign _1567 = _1557 & _1566;
    assign _1606 = _1567 & _1605;
    assign _1607 = f_in_eval & _1606;
    assign _1611 = _1607 & _1610;
    assign f_fire2 = _1611 & _1279;
    assign _1615 = f_fire2 ? _1855 : _3288;
    assign _1278 = f_policy == _1854;
    assign f_valid3 = _1264[111:111];
    assign _1268 = f_valid3 ? f_chgmask3 : _1863;
    assign f_valid2 = _1258[111:111];
    assign _1262 = f_valid2 ? f_chgmask2 : _1863;
    assign _1256 = f_valid1 ? f_chgmask1 : _1863;
    assign _1250 = f_valid0 ? f_chgmask0 : _1863;
    assign _1251 = f_watch | _1250;
    assign _1257 = _1251 | _1256;
    assign _1263 = _1257 | _1262;
    assign f_relevant = _1263 | _1268;
    assign _1270 = f_multi_eff & f_relevant;
    assign _1272 = _1270 == _1863;
    assign _1273 = ~ _1272;
    assign f_amb_now = f_in_eval & _1273;
    assign _1275 = ~ f_amb_now;
    assign _1279 = _1275 | _1278;
    assign _1242 = f_changed & f_chg_now;
    assign _4863 = f_changed & f_chg_now;
    assign _4864 = _1241 | _4863;
    assign _4860 = _553 == _1855;
    assign _4862 = _4860 ? _1863 : _1241;
    assign _4859 = _553 == _1854;
    assign _4865 = _4859 ? _4864 : _4862;
    assign _4867 = _2841 ? _1863 : _4865;
    assign _185 = _4867;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1241 <= _1863;
        else
            _1241 <= _185;
    end
    assign f_multi_eff = _1241 | _1242;
    assign _1442 = f_chgmask1 & f_multi_eff;
    assign _1444 = _1442 == _1863;
    assign _1435 = _1387 == _1682;
    assign _1431 = _1387 == _1811;
    assign _1432 = _1431 & _1412;
    assign _1429 = _1300 == _1383;
    assign _1433 = _1429 | _1432;
    assign _1436 = _1299 ? _1435 : _1433;
    assign _1220 = 16'b1010110011100001;
    assign _4872 = _1222[10:10];
    assign _4871 = _1222[12:12];
    assign _4873 = _4871 ^ _4872;
    assign _4870 = _1222[13:13];
    assign _4874 = _4870 ^ _4873;
    assign _4869 = _1222[15:15];
    assign _4875 = _4869 ^ _4874;
    assign _4868 = _1222[14:0];
    assign _4876 = { _4868,
                     _4875 };
    assign _186 = _4876;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1222 <= _1220;
        else
            _1222 <= _186;
    end
    assign _1426 = _1222[3:0];
    assign _1428 = _1426 == _2717;
    assign _1437 = _1428 | _1436;
    assign _1424 = _1387 == _1682;
    assign _1420 = _1387 == _1811;
    assign _1421 = _1420 & _1412;
    assign _1418 = _1300 == _1383;
    assign _1422 = _1418 | _1421;
    assign _1425 = _1299 ? _1424 : _1422;
    assign _1416 = _1367 == _1682;
    assign _1411 = { _1700,
                     f_adjage1 };
    assign _1412 = _1297 < _1411;
    assign _1406 = _1367 == _1811;
    assign _1413 = _1406 & _1412;
    assign _1404 = _1300 == _1364;
    assign _1414 = _1404 | _1413;
    assign _1417 = _1299 ? _1416 : _1414;
    assign _1403 = _1252[104:103];
    always @* begin
        case (_1403)
        0:
            _1438 = vdd;
        1:
            _1438 = _1417;
        2:
            _1438 = _1425;
        default:
            _1438 = _1437;
        endcase
    end
    assign _188 = host_role;
    assign _4877 = _2841 ? _188 : _1193;
    assign _189 = _4877;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1193 <= _3367;
        else
            _1193 <= _189;
    end
    assign _1195 = _1193 == _1855;
    assign _1402 = ~ _1195;
    assign _1439 = _1402 | _1438;
    assign _191 = host_match_b;
    assign _1183 = f_rx_sr ^ _191;
    assign _1184 = _1183 & _209;
    assign _1186 = _1184 == _1863;
    assign _4881 = _2991 ? _2845 : _4879;
    assign _4879 = _2957 ? _2845 : _1182;
    assign _4882 = _2145 ? _4881 : _4879;
    assign _4884 = _2191 ? _1685 : _4882;
    assign _4886 = _2942 ? _1685 : _4884;
    assign _192 = _4886;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1182 <= _1685;
        else
            _1182 <= _192;
    end
    assign f_flag15 = _213 ? _1186 : _1182;
    assign _5384 = _4905[7:0];
    assign _5385 = _5384 == _5183;
    assign _5350 = _4905[7:0];
    assign _5351 = _5350 + _5183;
    assign _5352 = { _1863,
                     _5351 };
    assign _5346 = 16'b1010000000000001;
    assign _5344 = _5338[15:1];
    assign _5345 = { _1685,
                     _5344 };
    assign _5347 = _5345 ^ _5346;
    assign _5341 = _5338[15:1];
    assign _5342 = { _1685,
                     _5341 };
    assign _5334 = _5328[15:1];
    assign _5335 = { _1685,
                     _5334 };
    assign _5337 = _5335 ^ _5346;
    assign _5331 = _5328[15:1];
    assign _5332 = { _1685,
                     _5331 };
    assign _5324 = _5318[15:1];
    assign _5325 = { _1685,
                     _5324 };
    assign _5327 = _5325 ^ _5346;
    assign _5321 = _5318[15:1];
    assign _5322 = { _1685,
                     _5321 };
    assign _5314 = _5308[15:1];
    assign _5315 = { _1685,
                     _5314 };
    assign _5317 = _5315 ^ _5346;
    assign _5311 = _5308[15:1];
    assign _5312 = { _1685,
                     _5311 };
    assign _5304 = _5298[15:1];
    assign _5305 = { _1685,
                     _5304 };
    assign _5307 = _5305 ^ _5346;
    assign _5301 = _5298[15:1];
    assign _5302 = { _1685,
                     _5301 };
    assign _5294 = _5288[15:1];
    assign _5295 = { _1685,
                     _5294 };
    assign _5297 = _5295 ^ _5346;
    assign _5291 = _5288[15:1];
    assign _5292 = { _1685,
                     _5291 };
    assign _5284 = _5278[15:1];
    assign _5285 = { _1685,
                     _5284 };
    assign _5287 = _5285 ^ _5346;
    assign _5281 = _5278[15:1];
    assign _5282 = { _1685,
                     _5281 };
    assign _5274 = _5268[15:1];
    assign _5275 = { _1685,
                     _5274 };
    assign _5277 = _5275 ^ _5346;
    assign _5271 = _5268[15:1];
    assign _5272 = { _1685,
                     _5271 };
    assign _5267 = { _1863,
                     _5183 };
    assign _5268 = _4905 ^ _5267;
    assign _5269 = _5268[0:0];
    assign _5278 = _5269 ? _5277 : _5272;
    assign _5279 = _5278[0:0];
    assign _5288 = _5279 ? _5287 : _5282;
    assign _5289 = _5288[0:0];
    assign _5298 = _5289 ? _5297 : _5292;
    assign _5299 = _5298[0:0];
    assign _5308 = _5299 ? _5307 : _5302;
    assign _5309 = _5308[0:0];
    assign _5318 = _5309 ? _5317 : _5312;
    assign _5319 = _5318[0:0];
    assign _5328 = _5319 ? _5327 : _5322;
    assign _5329 = _5328[0:0];
    assign _5338 = _5329 ? _5337 : _5332;
    assign _5339 = _5338[0:0];
    assign _5348 = _5339 ? _5347 : _5342;
    assign _5262 = 8'b00000111;
    assign _5259 = _5254[6:0];
    assign _5261 = { _5259,
                     _1685 };
    assign _5263 = _5261 ^ _5262;
    assign _5256 = _5254[6:0];
    assign _5258 = { _5256,
                     _1685 };
    assign _5249 = _5244[6:0];
    assign _5251 = { _5249,
                     _1685 };
    assign _5253 = _5251 ^ _5262;
    assign _5246 = _5244[6:0];
    assign _5248 = { _5246,
                     _1685 };
    assign _5239 = _5234[6:0];
    assign _5241 = { _5239,
                     _1685 };
    assign _5243 = _5241 ^ _5262;
    assign _5236 = _5234[6:0];
    assign _5238 = { _5236,
                     _1685 };
    assign _5229 = _5224[6:0];
    assign _5231 = { _5229,
                     _1685 };
    assign _5233 = _5231 ^ _5262;
    assign _5226 = _5224[6:0];
    assign _5228 = { _5226,
                     _1685 };
    assign _5219 = _5214[6:0];
    assign _5221 = { _5219,
                     _1685 };
    assign _5223 = _5221 ^ _5262;
    assign _5216 = _5214[6:0];
    assign _5218 = { _5216,
                     _1685 };
    assign _5209 = _5204[6:0];
    assign _5211 = { _5209,
                     _1685 };
    assign _5213 = _5211 ^ _5262;
    assign _5206 = _5204[6:0];
    assign _5208 = { _5206,
                     _1685 };
    assign _5199 = _5194[6:0];
    assign _5201 = { _5199,
                     _1685 };
    assign _5203 = _5201 ^ _5262;
    assign _5196 = _5194[6:0];
    assign _5198 = { _5196,
                     _1685 };
    assign _5189 = _5184[6:0];
    assign _5191 = { _5189,
                     _1685 };
    assign _5193 = _5191 ^ _5262;
    assign _5186 = _5184[6:0];
    assign _5188 = { _5186,
                     _1685 };
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5182 <= _1863;
        else
            _5182 <= _5179;
    end
    assign _4908 = _198[2:2];
    assign _5183 = _4908 ? _5182 : f_eng_d;
    assign _4907 = _4905[7:0];
    assign _5184 = _4907 ^ _5183;
    assign _5185 = _5184[7:7];
    assign _5194 = _5185 ? _5193 : _5188;
    assign _5195 = _5194[7:7];
    assign _5204 = _5195 ? _5203 : _5198;
    assign _5205 = _5204[7:7];
    assign _5214 = _5205 ? _5213 : _5208;
    assign _5215 = _5214[7:7];
    assign _5224 = _5215 ? _5223 : _5218;
    assign _5225 = _5224[7:7];
    assign _5234 = _5225 ? _5233 : _5228;
    assign _5235 = _5234[7:7];
    assign _5244 = _5235 ? _5243 : _5238;
    assign _5245 = _5244[7:7];
    assign _5254 = _5245 ? _5253 : _5248;
    assign _5255 = _5254[7:7];
    assign _5264 = _5255 ? _5263 : _5258;
    assign _5265 = { _1863,
                     _5264 };
    assign _4901 = _4887 == _1855;
    assign _4904 = _4901 ? _1682 : _1811;
    assign _5356 = _4887 == _3367;
    assign _5358 = _5356 ? _1811 : _4904;
    assign _5354 = _4896 ? _5353 : _2852;
    assign _5359 = _4890 ? _5358 : _5354;
    assign _193 = _5359;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2852 <= _1811;
        else
            _2852 <= _193;
    end
    assign _5375 = _4896 ? _1685 : _4899;
    assign _5371 = f_w_rx_pin[2:2];
    assign _5369 = f_w_rx_op == _3367;
    assign _5370 = _1828 & _5369;
    assign _5372 = _5370 & _5371;
    assign _5367 = _5366 | _315;
    assign _5373 = _5367 | _5372;
    assign _5377 = _5373 ? _2845 : _5375;
    assign _5379 = _4890 ? _1685 : _5377;
    assign _194 = _5379;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4899 <= _1685;
        else
            _4899 <= _194;
    end
    assign _4905 = _4899 ? _4904 : _2852;
    always @* begin
        case (_4887)
        0:
            _5353 = _4905;
        1:
            _5353 = _5265;
        2:
            _5353 = _5348;
        default:
            _5353 = _5352;
        endcase
    end
    assign _5383 = _5353 == _1811;
    assign _5381 = _4887 == _3288;
    assign _5386 = _5381 ? _5385 : _5383;
    assign _4892 = f_act_en & _3556;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4895 <= _1685;
        else
            _4895 <= _4892;
    end
    assign _4891 = _198[2:2];
    assign _4896 = _4891 ? _4895 : f_eng_push;
    assign _5387 = _4896 ? _5386 : _1178;
    assign _4887 = _198[1:0];
    assign _4889 = _4887 == _3367;
    assign _4890 = _2841 | _4889;
    assign _5389 = _4890 ? _1685 : _5387;
    assign _195 = _5389;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1178 <= _1685;
        else
            _1178 <= _195;
    end
    assign _5403 = _5401 ? _2845 : _1175;
    assign _5404 = _2154 ? _5403 : _1175;
    assign _5405 = _2991 ? _1175 : _5404;
    assign _5406 = _2145 ? _5405 : _1175;
    assign _5408 = _2191 ? _1685 : _5406;
    assign _5410 = _2942 ? _1685 : _5408;
    assign _196 = _5410;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1175 <= _1685;
        else
            _1175 <= _196;
    end
    assign _198 = host_crc_cfg;
    assign _1169 = _198[1:0];
    assign _1171 = _1169 == _3367;
    assign _1172 = ~ _1171;
    assign _1179 = _1172 ? _1178 : _1175;
    assign _5411 = _3107 ? _4966 : f_prev_rx;
    assign _5413 = _2841 ? _1863 : _5411;
    assign _199 = _5413;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_prev_rx <= _1863;
        else
            f_prev_rx <= _199;
    end
    assign _1163 = ~ f_prev_rx;
    assign _1164 = f_rx_sr ^ _1163;
    assign _1165 = _1164 & _209;
    assign _1167 = _1165 == _1863;
    assign _5458 = 32'b11000111000001001101110101111011;
    assign _5459 = g_crc == _5458;
    assign _5453 = g_crc[31:16];
    assign _5454 = _5453 ^ _396;
    assign _5455 = _5454 & _394;
    assign _5457 = _5455 == _1811;
    assign _5460 = _392 ? _5459 : _5457;
    assign _5428 = _2982 == _5427;
    assign _5429 = ~ _5428;
    assign _5431 = _5422 ? _5430 : g_crc_bad;
    assign _5432 = _2154 ? _5431 : g_crc_bad;
    assign _5433 = _2991 ? g_crc_bad : _5432;
    assign _5434 = _2145 ? _5433 : g_crc_bad;
    assign _5436 = _2191 ? _1685 : _5434;
    assign _200 = _5436;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_crc_bad <= _1685;
        else
            g_crc_bad <= _200;
    end
    assign _5430 = g_crc_bad | _5429;
    assign _5447 = ~ _5430;
    assign _5445 = 6'b000001;
    assign _5446 = g_left == _5445;
    assign _5448 = _5446 ? _5447 : _1159;
    assign _5449 = _5422 ? _5448 : _1159;
    assign _5450 = _2154 ? _5449 : _1159;
    assign _5451 = _2991 ? _1159 : _5450;
    assign _5452 = _2145 ? _5451 : _1159;
    assign _5440 = ~ _2942;
    assign _5438 = ~ _2191;
    assign _5437 = g_rx_push & _410;
    assign _5439 = _5437 & _5438;
    assign _5441 = _5439 & _5440;
    assign _201 = _5441;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_resid_chk <= _1685;
        else
            g_resid_chk <= _201;
    end
    assign _5461 = g_resid_chk ? _5460 : _5452;
    assign _5463 = _2191 ? _1685 : _5461;
    assign _5465 = _2942 ? _1685 : _5463;
    assign _202 = _5465;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1159 <= _1685;
        else
            _1159 <= _202;
    end
    assign f_flag13 = _213 ? _1167 : _1159;
    assign _5469 = _2932 ? _2845 : _5467;
    assign _5467 = _2898 ? _2845 : _1151;
    assign _5470 = _2499 ? _5469 : _5467;
    assign _5472 = _2545 ? _1685 : _5470;
    assign _5474 = _2883 ? _1685 : _5472;
    assign _203 = _5474;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1151 <= _1685;
        else
            _1151 <= _203;
    end
    assign _5488 = _5486 ? _2845 : _1148;
    assign _5489 = _2508 ? _5488 : _1148;
    assign _5490 = _2932 ? _1148 : _5489;
    assign _5491 = _2499 ? _5490 : _1148;
    assign _5493 = _2545 ? _1685 : _5491;
    assign _5495 = _2883 ? _1685 : _5493;
    assign _204 = _5495;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1148 <= _1685;
        else
            _1148 <= _204;
    end
    assign _5541 = g_crc_0 == _5458;
    assign _5535 = g_crc_0[31:16];
    assign _5536 = _5535 ^ _461;
    assign _5537 = _5536 & _459;
    assign _5539 = _5537 == _1811;
    assign _5542 = _457 ? _5541 : _5539;
    assign _5510 = _2923 == _5509;
    assign _5511 = ~ _5510;
    assign _5513 = _5504 ? _5512 : g_crc_bad_0;
    assign _5514 = _2508 ? _5513 : g_crc_bad_0;
    assign _5515 = _2932 ? g_crc_bad_0 : _5514;
    assign _5516 = _2499 ? _5515 : g_crc_bad_0;
    assign _5518 = _2545 ? _1685 : _5516;
    assign _205 = _5518;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_crc_bad_0 <= _1685;
        else
            g_crc_bad_0 <= _205;
    end
    assign _5512 = g_crc_bad_0 | _5511;
    assign _5529 = ~ _5512;
    assign _5528 = g_left_0 == _5445;
    assign _5530 = _5528 ? _5529 : _1145;
    assign _5531 = _5504 ? _5530 : _1145;
    assign _5532 = _2508 ? _5531 : _1145;
    assign _5533 = _2932 ? _1145 : _5532;
    assign _5534 = _2499 ? _5533 : _1145;
    assign _5522 = ~ _2883;
    assign _5520 = ~ _2545;
    assign _5519 = g_rx_push_0 & _477;
    assign _5521 = _5519 & _5520;
    assign _5523 = _5521 & _5522;
    assign _206 = _5523;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_resid_chk_0 <= _1685;
        else
            g_resid_chk_0 <= _206;
    end
    assign _5543 = g_resid_chk_0 ? _5542 : _5534;
    assign _5545 = _2545 ? _1685 : _5543;
    assign _5547 = _2883 ? _1685 : _5545;
    assign _207 = _5547;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1145 <= _1685;
        else
            _1145 <= _207;
    end
    assign _209 = host_match_mask;
    assign _1133 = 8'b11111110;
    assign _1134 = _213 ? _209 : _1133;
    assign _211 = host_match_addr;
    assign _1129 = _211[6:0];
    assign _1130 = { _1129,
                     gnd };
    assign _213 = host_match8;
    assign _1131 = _213 ? _211 : _1130;
    assign _1132 = f_rx_sr ^ _1131;
    assign _1135 = _1132 & _1134;
    assign f_match_a = _1135 == _1863;
    assign _1125 = _1111[7:7];
    assign _1123 = _1111[6:6];
    assign _1121 = _1111[5:5];
    assign _1119 = _1111[4:4];
    assign _1117 = _1111[3:3];
    assign _1115 = _1111[2:2];
    assign _1113 = _1111[1:1];
    assign _5562 = f_w_rx_op == _1855;
    assign _5560 = f_w_rx_op == _1854;
    assign _5563 = _5560 | _5562;
    assign _5564 = _1828 & _5563;
    assign _5611 = _5564 ? _5610 : _1863;
    assign _5613 = _5558 ? _1863 : _5611;
    assign _214 = _5613;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1111 <= _1863;
        else
            _1111 <= _214;
    end
    assign _1112 = _1111[0:0];
    assign _1114 = _1112 ^ _1113;
    assign _1116 = _1114 ^ _1115;
    assign _1118 = _1116 ^ _1117;
    assign _1120 = _1118 ^ _1119;
    assign _1122 = _1120 ^ _1121;
    assign _1124 = _1122 ^ _1123;
    assign _1126 = _1124 ^ _1125;
    assign _5554 = f_w_rx_pin[1:1];
    assign _5553 = f_w_rx_op == _3288;
    assign _5555 = _5553 & _5554;
    assign _5550 = f_w_rx_pin[2:2];
    assign _5549 = f_w_rx_op == _3367;
    assign _5551 = _5549 & _5550;
    assign _5556 = _5551 | _5555;
    assign _5557 = _1828 & _5556;
    assign _5558 = _2841 | _5557;
    assign _5615 = _5558 ? _1685 : _1127;
    assign _215 = _5615;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1108 <= _1685;
        else
            _1108 <= _215;
    end
    assign _1127 = _1108 ^ _1126;
    assign _1104 = f_rx_sr[7:7];
    assign _1102 = f_rx_sr[6:6];
    assign _1100 = f_rx_sr[5:5];
    assign _1098 = f_rx_sr[4:4];
    assign _1096 = f_rx_sr[3:3];
    assign _1094 = f_rx_sr[2:2];
    assign _1092 = f_rx_sr[1:1];
    assign _1091 = f_rx_sr[0:0];
    assign _1093 = _1091 ^ _1092;
    assign _1095 = _1093 ^ _1094;
    assign _1097 = _1095 ^ _1096;
    assign _1099 = _1097 ^ _1098;
    assign _1101 = _1099 ^ _1100;
    assign _1103 = _1101 ^ _1102;
    assign _1105 = _1103 ^ _1104;
    assign _217 = host_par_run;
    assign f_flag6 = _217 ? _1127 : _1105;
    assign _5653 = f_rx_used + _5445;
    assign _5651 = f_rx_used - _5445;
    assign _5654 = _4346 ? _5653 : _5651;
    assign _5647 = f_rx_rc - _5445;
    assign _5648 = _4360 ? _5647 : f_rx_rc;
    assign _5643 = ~ _315;
    assign _5637 = ~ f_eng_push;
    assign _5638 = _5366 & _5637;
    assign _5626 = _5366 & f_eng_push;
    assign _5625 = _5624 | _5366;
    assign _5627 = _3117 ? _5626 : _5625;
    assign _5620 = ~ _3117;
    assign _5621 = _5620 & _5366;
    assign _5628 = f_eng_wait ? _5627 : _5621;
    assign _5617 = ~ f_eng_push;
    assign _5616 = ~ f_eng_wait;
    assign _5618 = _5616 & _5617;
    assign _5619 = _315 | _5618;
    assign _5630 = _5619 ? _1685 : _5628;
    assign _218 = _5630;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5624 <= _1685;
        else
            _5624 <= _218;
    end
    assign _5639 = _5624 | _5638;
    assign _5636 = f_eng_wait & _3117;
    assign _5640 = _5636 & _5639;
    assign _5633 = ~ f_eng_push;
    assign _5634 = _5633 | _3117;
    assign _5362 = f_w_rx_pin[1:1];
    assign _5360 = ~ f_entry_now;
    assign _5361 = _3090 & _5360;
    assign _5363 = _5361 & _5362;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5366 <= _1685;
        else
            _5366 <= _5363;
    end
    assign _5631 = ~ f_eng_wait;
    assign _5632 = _5631 & _5366;
    assign _5635 = _5632 & _5634;
    assign _5641 = _5635 | _5640;
    assign _219 = _5641;
    assign _5644 = _219 & _5643;
    assign _5642 = ~ _313;
    assign _5645 = _5642 | _5644;
    assign _5656 = _5645 ? _5655 : _5648;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5659 <= _712;
        else
            _5659 <= _5656;
    end
    assign f_rx_rc = _5659;
    assign _4342 = f_rx_rc == _712;
    assign _4359 = ~ _4342;
    assign _222 = host_rx_pop;
    assign _4360 = _222 & _4359;
    assign _4345 = ~ _315;
    assign _4343 = ~ _1090;
    assign _5666 = ~ _5665;
    assign _5662 = f_eng_wait | f_eng_push;
    assign _5660 = _3036 | _3039;
    assign _5661 = _3004 | _5660;
    assign _5663 = _5661 | _5662;
    assign _5667 = _5663 & _5666;
    assign f_rx_push = _5667;
    assign _4344 = f_rx_push & _4343;
    assign _4346 = _4344 & _4345;
    assign _5649 = _4346 ^ _4360;
    assign _5655 = _5649 ? _5654 : f_rx_used;
    assign _5668 = _315 ? _5648 : _5655;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5671 <= _712;
        else
            _5671 <= _5668;
    end
    assign f_rx_used = _5671;
    assign _1090 = f_rx_used == _3283;
    assign _1086 = f_rx_sr[0:0];
    assign _5691 = f_tx_sr[7:1];
    assign _5692 = { vdd,
                     _5691 };
    assign _5687 = f_tx_sr[7:4];
    assign _5688 = { _2641,
                     _5687 };
    assign _5684 = f_tx_sr[7:2];
    assign _5685 = { _3288,
                     _5684 };
    assign _5681 = f_tx_sr[7:1];
    assign _5682 = { vdd,
                     _5681 };
    assign _4607 = f_w_rx_pin[1:0];
    assign _4605 = f_w_rx_op == _3367;
    assign _4608 = _4605 ? _4607 : _3367;
    always @* begin
        case (_4608)
        0:
            _5690 = _5682;
        1:
            _5690 = _5685;
        2:
            _5690 = _5688;
        default:
            _5690 = _1861;
        endcase
    end
    assign _5693 = f_entry_now ? _5692 : _5690;
    assign _5679 = _5179[7:7];
    assign _5678 = _5179[6:6];
    assign _5677 = _5179[5:5];
    assign _5676 = _5179[4:4];
    assign _5675 = _5179[3:3];
    assign _5674 = _5179[2:2];
    assign _5673 = _5179[1:1];
    assign _5672 = _5179[0:0];
    assign _5680 = { _5672,
                     _5673,
                     _5674,
                     _5675,
                     _5676,
                     _5677,
                     _5678,
                     _5679 };
    assign _5179 = f_tx_empty ? _1861 : _5177;
    always @* begin
        case (f_a_tx_op)
        0:
            _5694 = f_tx_sr;
        1:
            _5694 = _5179;
        2:
            _5694 = _5680;
        default:
            _5694 = _5693;
        endcase
    end
    assign _5695 = f_act_en ? _5694 : f_tx_sr;
    assign _225 = _5695;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tx_sr <= _1863;
        else
            f_tx_sr <= _225;
    end
    assign _1082 = f_tx_sr[0:0];
    assign _227 = host_cnt_b;
    assign _5708 = _1076 + _3029;
    assign _229 = host_cnt_a;
    assign _231 = host_cnt_updown;
    assign _5709 = _231 ? _5708 : _229;
    assign _5706 = _1076 - _3029;
    assign _5702 = _732[30:29];
    assign _5701 = _693[30:29];
    assign _5703 = _718 ? _5702 : _5701;
    assign _5699 = _1264[99:98];
    assign _5698 = _1258[99:98];
    assign _5697 = _1252[99:98];
    assign _5696 = _613[99:98];
    always @* begin
        case (f_winner)
        0:
            _5700 = _5696;
        1:
            _5700 = _5697;
        2:
            _5700 = _5698;
        default:
            _5700 = _5699;
        endcase
    end
    assign _5704 = f_entry_now ? _5703 : _5700;
    always @* begin
        case (_5704)
        0:
            _5710 = _1076;
        1:
            _5710 = _5706;
        2:
            _5710 = _5709;
        default:
            _5710 = _227;
        endcase
    end
    assign _5711 = f_act_en ? _5710 : _1076;
    assign _232 = _5711;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1076 <= _1863;
        else
            _1076 <= _232;
    end
    assign _1078 = _1076 == _1863;
    assign f_tx_head_mark = _5176[8:8];
    assign _5718 = ~ f_tx_empty;
    assign _5720 = _5718 & f_tx_head_mark;
    assign _5715 = f_a_tx_op == _1855;
    assign _5713 = f_a_tx_op == _1854;
    assign _5716 = _5713 | _5715;
    assign _5717 = f_act_en & _5716;
    assign _5721 = _5717 ? _5720 : f_tx_last;
    assign _233 = _5721;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tx_last <= _1685;
        else
            f_tx_last <= _233;
    end
    assign _1395 = _1252[62:62];
    assign _1394 = _1392 == _2717;
    assign _1396 = _1394 & _1395;
    assign _1397 = _1396 & f_tx_last;
    assign _1398 = ~ _1397;
    assign _1392 = _1252[61:58];
    always @* begin
        case (_1392)
        0:
            _1399 = _1398;
        1:
            _1399 = _1078;
        2:
            _1399 = _1082;
        3:
            _1399 = _1086;
        4:
            _1399 = f_tx_empty;
        5:
            _1399 = _1090;
        6:
            _1399 = f_flag6;
        7:
            _1399 = f_match_a;
        8:
            _1399 = _1142;
        9:
            _1399 = _1145;
        10:
            _1399 = _1148;
        11:
            _1399 = _1151;
        12:
            _1399 = _1156;
        13:
            _1399 = f_flag13;
        14:
            _1399 = _1179;
        default:
            _1399 = f_flag15;
        endcase
    end
    assign _1400 = _1399 ^ _1395;
    assign _1387 = _1252[57:42];
    assign _1389 = _1387 == _1682;
    assign _1377 = f_shadow1[105:90];
    assign _1375 = _284[105:90];
    assign _1374 = _608[105:90];
    assign _1372 = f_beat_r == _2902;
    assign _1373 = f_in_fetch & _1372;
    assign _1376 = _1373 ? _1375 : _1374;
    assign _1378 = _662 ? _1377 : _1376;
    assign _1379 = { gnd,
                     _1378 };
    assign _1380 = _1379 + _1360;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1383 <= _1766;
        else
            _1383 <= _1380;
    end
    assign _1384 = _1383 < _1300;
    assign _1385 = ~ _1384;
    assign _1367 = _1252[41:26];
    assign _1369 = _1367 == _1811;
    assign _1360 = { _1743,
                     _1359 };
    assign _1310 = f_shadow1[89:74];
    assign _1305 = _284[89:74];
    assign _1304 = _608[89:74];
    assign _1302 = f_beat_r == _2902;
    assign _1303 = f_in_fetch & _1302;
    assign _1306 = _1303 ? _1305 : _1304;
    assign _1311 = _662 ? _1310 : _1306;
    assign _1312 = { gnd,
                     _1311 };
    assign _1361 = _1312 + _1360;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1364 <= _1766;
        else
            _1364 <= _1361;
    end
    assign _1300 = { gnd,
                     _1297 };
    assign _1365 = _1300 < _1364;
    assign _1366 = ~ _1365;
    assign _1370 = _1366 | _1369;
    assign _1386 = _1370 & _1385;
    assign _5753 = { _1700,
                     _5752 };
    assign _5746 = _698 & f_tick;
    assign _5747 = { _7114,
                     _5746 };
    assign _5743 = _649 + _7111;
    assign _5739 = _649 == _1682;
    assign _5740 = ~ _5739;
    assign _5741 = f_tick & _5740;
    assign _5744 = _5741 ? _5743 : _649;
    assign _5736 = f_ent_rst[2:2];
    assign _5737 = f_pre_fix & _5736;
    assign _5748 = _5737 ? _5747 : _5744;
    assign _5731 = f_a_rst[2:2];
    assign _5732 = f_act_en & _5731;
    assign _5754 = _5732 ? _5753 : _5748;
    assign _5756 = _2841 ? _1811 : _5754;
    assign _234 = _5756;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _649 <= _1811;
        else
            _649 <= _234;
    end
    assign _1661 = _1631[0:0];
    assign _1663 = _1661 ? _1024 : _1693;
    assign _1658 = _1631[1:1];
    assign _1660 = _1658 ? _990 : _1693;
    assign _1664 = _1660 < _1663;
    assign _1665 = _1664 ? _1663 : _1660;
    assign _1653 = _1631[2:2];
    assign _1655 = _1653 ? _954 : _1693;
    assign _1650 = _1631[3:3];
    assign _1652 = _1650 ? _920 : _1693;
    assign _1656 = _1652 < _1655;
    assign _1657 = _1656 ? _1655 : _1652;
    assign _1666 = _1657 < _1665;
    assign _1667 = _1666 ? _1665 : _1657;
    assign _1643 = _1631[4:4];
    assign _1645 = _1643 ? _882 : _1693;
    assign _1640 = _1631[5:5];
    assign _1642 = _1640 ? _848 : _1693;
    assign _1646 = _1642 < _1645;
    assign _1647 = _1646 ? _1645 : _1642;
    assign _1635 = _1631[6:6];
    assign _1637 = _1635 ? _812 : _1693;
    assign _5757 = f_pf_got[1:0];
    assign _5759 = _5757 == _3288;
    assign _5760 = f_pf_infl & _5759;
    assign _5761 = _5760 ? _284 : f_shadow3;
    assign _235 = _5761;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_shadow3 <= _601;
        else
            f_shadow3 <= _235;
    end
    assign _1629 = f_pf_infl ? _284 : f_shadow3;
    assign _1630 = _1629[39:32];
    assign _1624 = _284[39:32];
    assign _1623 = _602[39:32];
    assign _1621 = f_beat_r == _2903;
    assign _1622 = f_in_fetch & _1621;
    assign _1625 = _1622 ? _1624 : _1623;
    assign _1631 = _662 ? _1630 : _1625;
    assign _1632 = _1631[7:7];
    assign _1634 = _1632 ? _778 : _1693;
    assign _1638 = _1634 < _1637;
    assign _1639 = _1638 ? _1637 : _1634;
    assign _1648 = _1639 < _1647;
    assign _1649 = _1648 ? _1647 : _1639;
    assign _1668 = _1649 < _1667;
    assign _1669 = _1668 ? _1667 : _1649;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_adjage3 <= _1693;
        else
            f_adjage3 <= _1669;
    end
    assign _1517 = _1487[0:0];
    assign _1519 = _1517 ? _1024 : _1693;
    assign _1514 = _1487[1:1];
    assign _1516 = _1514 ? _990 : _1693;
    assign _1520 = _1516 < _1519;
    assign _1521 = _1520 ? _1519 : _1516;
    assign _1509 = _1487[2:2];
    assign _1511 = _1509 ? _954 : _1693;
    assign _1506 = _1487[3:3];
    assign _1508 = _1506 ? _920 : _1693;
    assign _1512 = _1508 < _1511;
    assign _1513 = _1512 ? _1511 : _1508;
    assign _1522 = _1513 < _1521;
    assign _1523 = _1522 ? _1521 : _1513;
    assign _1499 = _1487[4:4];
    assign _1501 = _1499 ? _882 : _1693;
    assign _1496 = _1487[5:5];
    assign _1498 = _1496 ? _848 : _1693;
    assign _1502 = _1498 < _1501;
    assign _1503 = _1502 ? _1501 : _1498;
    assign _1491 = _1487[6:6];
    assign _1493 = _1491 ? _812 : _1693;
    assign _1486 = f_shadow2[55:48];
    assign _1484 = _284[55:48];
    assign _5762 = f_pf_got[1:0];
    assign _5764 = _5762 == _1855;
    assign _5765 = f_pf_infl & _5764;
    assign _5766 = _5765 ? _284 : f_shadow2;
    assign _236 = _5766;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_shadow2 <= _601;
        else
            f_shadow2 <= _236;
    end
    assign _5769 = f_beat_r == _3657;
    assign _5770 = _5769 ? _284 : _605;
    assign _5771 = _662 ? f_shadow2 : _5770;
    assign _5767 = _553 == _1854;
    assign _5772 = _5767 ? _5771 : _605;
    assign _237 = _5772;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _605 <= _601;
        else
            _605 <= _237;
    end
    assign _1483 = _605[55:48];
    assign _1481 = f_beat_r == _3657;
    assign _1482 = f_in_fetch & _1481;
    assign _1485 = _1482 ? _1484 : _1483;
    assign _1487 = _662 ? _1486 : _1485;
    assign _1488 = _1487[7:7];
    assign _1490 = _1488 ? _778 : _1693;
    assign _1494 = _1490 < _1493;
    assign _1495 = _1494 ? _1493 : _1490;
    assign _1504 = _1495 < _1503;
    assign _1505 = _1504 ? _1503 : _1495;
    assign _1524 = _1505 < _1523;
    assign _1525 = _1524 ? _1523 : _1505;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_adjage2 <= _1693;
        else
            f_adjage2 <= _1525;
    end
    assign _1351 = _1321[0:0];
    assign _1353 = _1351 ? _1024 : _1693;
    assign _1348 = _1321[1:1];
    assign _1350 = _1348 ? _990 : _1693;
    assign _1354 = _1350 < _1353;
    assign _1355 = _1354 ? _1353 : _1350;
    assign _1343 = _1321[2:2];
    assign _1345 = _1343 ? _954 : _1693;
    assign _1340 = _1321[3:3];
    assign _1342 = _1340 ? _920 : _1693;
    assign _1346 = _1342 < _1345;
    assign _1347 = _1346 ? _1345 : _1342;
    assign _1356 = _1347 < _1355;
    assign _1357 = _1356 ? _1355 : _1347;
    assign _1333 = _1321[4:4];
    assign _1335 = _1333 ? _882 : _1693;
    assign _1330 = _1321[5:5];
    assign _1332 = _1330 ? _848 : _1693;
    assign _1336 = _1332 < _1335;
    assign _1337 = _1336 ? _1335 : _1332;
    assign _1325 = _1321[6:6];
    assign _1327 = _1325 ? _812 : _1693;
    assign _1320 = f_shadow1[71:64];
    assign _1318 = _284[71:64];
    assign _5773 = f_pf_got[1:0];
    assign _5775 = _5773 == _1854;
    assign _5776 = f_pf_infl & _5775;
    assign _5777 = _5776 ? _284 : f_shadow1;
    assign _238 = _5777;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_shadow1 <= _601;
        else
            f_shadow1 <= _238;
    end
    assign _5780 = f_beat_r == _2902;
    assign _5781 = _5780 ? _284 : _608;
    assign _5782 = _662 ? f_shadow1 : _5781;
    assign _5778 = _553 == _1854;
    assign _5783 = _5778 ? _5782 : _608;
    assign _239 = _5783;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _608 <= _601;
        else
            _608 <= _239;
    end
    assign _1317 = _608[71:64];
    assign _1315 = f_beat_r == _2902;
    assign _1316 = f_in_fetch & _1315;
    assign _1319 = _1316 ? _1318 : _1317;
    assign _1321 = _662 ? _1320 : _1319;
    assign _1322 = _1321[7:7];
    assign _1324 = _1322 ? _778 : _1693;
    assign _1328 = _1324 < _1327;
    assign _1329 = _1328 ? _1327 : _1324;
    assign _1338 = _1329 < _1337;
    assign _1339 = _1338 ? _1337 : _1329;
    assign _1358 = _1339 < _1357;
    assign _1359 = _1358 ? _1357 : _1339;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_adjage1 <= _1693;
        else
            f_adjage1 <= _1359;
    end
    assign _1021 = _698 & f_tick;
    assign _1022 = { _3367,
                     _1021 };
    assign _1018 = { _3367,
                     f_tick };
    assign _1015 = f_tage0 + _2933;
    assign _5785 = _553 == _1855;
    assign _5787 = _5785 ? _1693 : f_tage0;
    assign _5784 = _553 == _1854;
    assign _5788 = _5784 ? _1023 : _5787;
    assign _240 = _5788;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage0 <= _1693;
        else
            f_tage0 <= _240;
    end
    assign _1010 = f_tage0 == _3651;
    assign _1011 = ~ _1010;
    assign _1005 = f_changed[0:0];
    assign _1012 = _1005 & _1011;
    assign _1013 = _1012 & f_tick;
    assign _1016 = _1013 ? _1015 : f_tage0;
    assign _1002 = f_changed[0:0];
    assign _1003 = ~ _1002;
    assign _1001 = f_chg_now[0:0];
    assign _1004 = _1001 & _1003;
    assign _1019 = _1004 ? _1018 : _1016;
    assign _998 = f_changed[0:0];
    assign _997 = f_chg_now[0:0];
    assign _999 = _997 | _998;
    assign _1000 = f_pre_fix & _999;
    assign _1023 = _1000 ? _1022 : _1019;
    assign _994 = f_changed_all[0:0];
    assign _995 = f_in_fetch & _994;
    assign _1024 = _995 ? _1023 : _1693;
    assign _992 = _683[0:0];
    assign _1025 = _992 ? _1024 : _1693;
    assign _987 = _698 & f_tick;
    assign _988 = { _3367,
                    _987 };
    assign _984 = { _3367,
                    f_tick };
    assign _981 = f_tage1 + _2933;
    assign _5790 = _553 == _1855;
    assign _5792 = _5790 ? _1693 : f_tage1;
    assign _5789 = _553 == _1854;
    assign _5793 = _5789 ? _989 : _5792;
    assign _241 = _5793;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage1 <= _1693;
        else
            f_tage1 <= _241;
    end
    assign _976 = f_tage1 == _3651;
    assign _977 = ~ _976;
    assign _971 = f_changed[1:1];
    assign _978 = _971 & _977;
    assign _979 = _978 & f_tick;
    assign _982 = _979 ? _981 : f_tage1;
    assign _968 = f_changed[1:1];
    assign _969 = ~ _968;
    assign _967 = f_chg_now[1:1];
    assign _970 = _967 & _969;
    assign _985 = _970 ? _984 : _982;
    assign _964 = f_changed[1:1];
    assign _963 = f_chg_now[1:1];
    assign _965 = _963 | _964;
    assign _966 = f_pre_fix & _965;
    assign _989 = _966 ? _988 : _985;
    assign _960 = f_changed_all[1:1];
    assign _961 = f_in_fetch & _960;
    assign _990 = _961 ? _989 : _1693;
    assign _958 = _683[1:1];
    assign _991 = _958 ? _990 : _1693;
    assign _1026 = _991 < _1025;
    assign _1027 = _1026 ? _1025 : _991;
    assign _951 = _698 & f_tick;
    assign _952 = { _3367,
                    _951 };
    assign _948 = { _3367,
                    f_tick };
    assign _945 = f_tage2 + _2933;
    assign _5795 = _553 == _1855;
    assign _5797 = _5795 ? _1693 : f_tage2;
    assign _5794 = _553 == _1854;
    assign _5798 = _5794 ? _953 : _5797;
    assign _242 = _5798;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage2 <= _1693;
        else
            f_tage2 <= _242;
    end
    assign _940 = f_tage2 == _3651;
    assign _941 = ~ _940;
    assign _935 = f_changed[2:2];
    assign _942 = _935 & _941;
    assign _943 = _942 & f_tick;
    assign _946 = _943 ? _945 : f_tage2;
    assign _932 = f_changed[2:2];
    assign _933 = ~ _932;
    assign _931 = f_chg_now[2:2];
    assign _934 = _931 & _933;
    assign _949 = _934 ? _948 : _946;
    assign _928 = f_changed[2:2];
    assign _927 = f_chg_now[2:2];
    assign _929 = _927 | _928;
    assign _930 = f_pre_fix & _929;
    assign _953 = _930 ? _952 : _949;
    assign _924 = f_changed_all[2:2];
    assign _925 = f_in_fetch & _924;
    assign _954 = _925 ? _953 : _1693;
    assign _922 = _683[2:2];
    assign _955 = _922 ? _954 : _1693;
    assign _917 = _698 & f_tick;
    assign _918 = { _3367,
                    _917 };
    assign _914 = { _3367,
                    f_tick };
    assign _911 = f_tage3 + _2933;
    assign _5800 = _553 == _1855;
    assign _5802 = _5800 ? _1693 : f_tage3;
    assign _5799 = _553 == _1854;
    assign _5803 = _5799 ? _919 : _5802;
    assign _243 = _5803;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage3 <= _1693;
        else
            f_tage3 <= _243;
    end
    assign _906 = f_tage3 == _3651;
    assign _907 = ~ _906;
    assign _901 = f_changed[3:3];
    assign _908 = _901 & _907;
    assign _909 = _908 & f_tick;
    assign _912 = _909 ? _911 : f_tage3;
    assign _898 = f_changed[3:3];
    assign _899 = ~ _898;
    assign _897 = f_chg_now[3:3];
    assign _900 = _897 & _899;
    assign _915 = _900 ? _914 : _912;
    assign _894 = f_changed[3:3];
    assign _893 = f_chg_now[3:3];
    assign _895 = _893 | _894;
    assign _896 = f_pre_fix & _895;
    assign _919 = _896 ? _918 : _915;
    assign _890 = f_changed_all[3:3];
    assign _891 = f_in_fetch & _890;
    assign _920 = _891 ? _919 : _1693;
    assign _888 = _683[3:3];
    assign _921 = _888 ? _920 : _1693;
    assign _956 = _921 < _955;
    assign _957 = _956 ? _955 : _921;
    assign _1028 = _957 < _1027;
    assign _1029 = _1028 ? _1027 : _957;
    assign _879 = _698 & f_tick;
    assign _880 = { _3367,
                    _879 };
    assign _876 = { _3367,
                    f_tick };
    assign _873 = f_tage4 + _2933;
    assign _5805 = _553 == _1855;
    assign _5807 = _5805 ? _1693 : f_tage4;
    assign _5804 = _553 == _1854;
    assign _5808 = _5804 ? _881 : _5807;
    assign _244 = _5808;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage4 <= _1693;
        else
            f_tage4 <= _244;
    end
    assign _868 = f_tage4 == _3651;
    assign _869 = ~ _868;
    assign _863 = f_changed[4:4];
    assign _870 = _863 & _869;
    assign _871 = _870 & f_tick;
    assign _874 = _871 ? _873 : f_tage4;
    assign _860 = f_changed[4:4];
    assign _861 = ~ _860;
    assign _859 = f_chg_now[4:4];
    assign _862 = _859 & _861;
    assign _877 = _862 ? _876 : _874;
    assign _856 = f_changed[4:4];
    assign _855 = f_chg_now[4:4];
    assign _857 = _855 | _856;
    assign _858 = f_pre_fix & _857;
    assign _881 = _858 ? _880 : _877;
    assign _852 = f_changed_all[4:4];
    assign _853 = f_in_fetch & _852;
    assign _882 = _853 ? _881 : _1693;
    assign _850 = _683[4:4];
    assign _883 = _850 ? _882 : _1693;
    assign _845 = _698 & f_tick;
    assign _846 = { _3367,
                    _845 };
    assign _842 = { _3367,
                    f_tick };
    assign _839 = f_tage5 + _2933;
    assign _5810 = _553 == _1855;
    assign _5812 = _5810 ? _1693 : f_tage5;
    assign _5809 = _553 == _1854;
    assign _5813 = _5809 ? _847 : _5812;
    assign _245 = _5813;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage5 <= _1693;
        else
            f_tage5 <= _245;
    end
    assign _834 = f_tage5 == _3651;
    assign _835 = ~ _834;
    assign _829 = f_changed[5:5];
    assign _836 = _829 & _835;
    assign _837 = _836 & f_tick;
    assign _840 = _837 ? _839 : f_tage5;
    assign _826 = f_changed[5:5];
    assign _827 = ~ _826;
    assign _825 = f_chg_now[5:5];
    assign _828 = _825 & _827;
    assign _843 = _828 ? _842 : _840;
    assign _822 = f_changed[5:5];
    assign _821 = f_chg_now[5:5];
    assign _823 = _821 | _822;
    assign _824 = f_pre_fix & _823;
    assign _847 = _824 ? _846 : _843;
    assign _818 = f_changed_all[5:5];
    assign _819 = f_in_fetch & _818;
    assign _848 = _819 ? _847 : _1693;
    assign _816 = _683[5:5];
    assign _849 = _816 ? _848 : _1693;
    assign _884 = _849 < _883;
    assign _885 = _884 ? _883 : _849;
    assign _809 = _698 & f_tick;
    assign _810 = { _3367,
                    _809 };
    assign _806 = { _3367,
                    f_tick };
    assign _803 = f_tage6 + _2933;
    assign _5815 = _553 == _1855;
    assign _5817 = _5815 ? _1693 : f_tage6;
    assign _5814 = _553 == _1854;
    assign _5818 = _5814 ? _811 : _5817;
    assign _246 = _5818;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage6 <= _1693;
        else
            f_tage6 <= _246;
    end
    assign _798 = f_tage6 == _3651;
    assign _799 = ~ _798;
    assign _793 = f_changed[6:6];
    assign _800 = _793 & _799;
    assign _801 = _800 & f_tick;
    assign _804 = _801 ? _803 : f_tage6;
    assign _790 = f_changed[6:6];
    assign _791 = ~ _790;
    assign _789 = f_chg_now[6:6];
    assign _792 = _789 & _791;
    assign _807 = _792 ? _806 : _804;
    assign _786 = f_changed[6:6];
    assign _785 = f_chg_now[6:6];
    assign _787 = _785 | _786;
    assign _788 = f_pre_fix & _787;
    assign _811 = _788 ? _810 : _807;
    assign _782 = f_changed_all[6:6];
    assign _783 = f_in_fetch & _782;
    assign _812 = _783 ? _811 : _1693;
    assign _780 = _683[6:6];
    assign _813 = _780 ? _812 : _1693;
    assign _775 = _698 & f_tick;
    assign _776 = { _3367,
                    _775 };
    assign _772 = { _3367,
                    f_tick };
    assign _769 = f_tage7 + _2933;
    assign _5820 = _553 == _1855;
    assign _5822 = _5820 ? _1693 : f_tage7;
    assign _5819 = _553 == _1854;
    assign _5823 = _5819 ? _777 : _5822;
    assign _247 = _5823;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_tage7 <= _1693;
        else
            f_tage7 <= _247;
    end
    assign _752 = f_tage7 == _3651;
    assign _753 = ~ _752;
    assign _747 = f_changed[7:7];
    assign _754 = _747 & _753;
    assign _767 = _754 & f_tick;
    assign _770 = _767 ? _769 : f_tage7;
    assign _744 = f_changed[7:7];
    assign _745 = ~ _744;
    assign _743 = f_chg_now[7:7];
    assign _746 = _743 & _745;
    assign _773 = _746 ? _772 : _770;
    assign _740 = f_changed[7:7];
    assign _739 = f_chg_now[7:7];
    assign _741 = _739 | _740;
    assign _742 = f_pre_fix & _741;
    assign _777 = _742 ? _776 : _773;
    assign _686 = f_changed_all[7:7];
    assign _687 = f_in_fetch & _686;
    assign _778 = _687 ? _777 : _1693;
    assign _682 = f_shadow0[87:80];
    assign _680 = _284[87:80];
    assign _5830 = f_shadow0[63:0];
    assign _5829 = _611[63:0];
    assign _5831 = _730 ? _5830 : _5829;
    assign _5828 = f_shadow0[127:64];
    assign _5832 = { _5828,
                     _5831 };
    assign _5826 = f_beat_r == _2933;
    assign _5827 = _5826 ? _284 : _611;
    assign _5833 = _662 ? _5832 : _5827;
    assign _5824 = _553 == _1854;
    assign _5834 = _5824 ? _5833 : _611;
    assign _248 = _5834;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _611 <= _601;
        else
            _611 <= _248;
    end
    assign _679 = _611[87:80];
    assign _677 = f_beat_r == _2933;
    assign _678 = f_in_fetch & _677;
    assign _681 = _678 ? _680 : _679;
    assign _683 = _662 ? _682 : _681;
    assign _684 = _683[7:7];
    assign _779 = _684 ? _778 : _1693;
    assign _814 = _779 < _813;
    assign _815 = _814 ? _813 : _779;
    assign _886 = _815 < _885;
    assign _887 = _886 ? _885 : _815;
    assign _1030 = _887 < _1029;
    assign _1031 = _1030 ? _1029 : _887;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_adjage0 <= _1693;
        else
            f_adjage0 <= _1031;
    end
    always @* begin
        case (f_winner)
        0:
            _5750 = f_adjage0;
        1:
            _5750 = f_adjage1;
        2:
            _5750 = f_adjage2;
        default:
            _5750 = f_adjage3;
        endcase
    end
    assign _5752 = f_entry_now ? _1693 : _5750;
    assign _7057 = { _1700,
                     _5752 };
    assign _7053 = _698 & f_tick;
    assign _7054 = { _7114,
                     _7053 };
    assign _7050 = _646 + _7111;
    assign _7046 = _646 == _1682;
    assign _7047 = ~ _7046;
    assign _764 = 9'b111111111;
    assign _765 = _757 == _764;
    assign _762 = 6'b111111;
    assign _761 = _757[5:0];
    assign _763 = _761 == _762;
    assign _756 = 9'b000000000;
    assign _5835 = 9'b000000001;
    assign _5836 = _757 + _5835;
    assign _5838 = _2841 ? _756 : _5836;
    assign _249 = _5838;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _757 <= _756;
        else
            _757 <= _249;
    end
    assign _758 = _757[2:0];
    assign _760 = _758 == _3651;
    always @* begin
        case (_694)
        0:
            f_tick = vdd;
        1:
            f_tick = _760;
        2:
            f_tick = _763;
        default:
            f_tick = _765;
        endcase
    end
    assign _7048 = f_tick & _7047;
    assign _7051 = _7048 ? _7050 : _646;
    assign _5840 = _1828 ? _5726 : _1693;
    assign _5841 = f_in_eval ? _5840 : f_ent_rst;
    assign _5843 = _2841 ? _3651 : _5841;
    assign _250 = _5843;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_ent_rst <= _1693;
        else
            f_ent_rst <= _250;
    end
    assign _7043 = f_ent_rst[1:1];
    assign _733 = _732[63:62];
    assign _735 = _733 == _3367;
    assign _736 = ~ _735;
    assign _731 = _252 & _730;
    assign _737 = _731 & _736;
    assign _694 = _693[63:62];
    assign _696 = _694 == _3367;
    assign _697 = ~ _696;
    assign _691 = f_beat_r == _2902;
    assign _252 = host_pre_entry;
    assign _689 = _252 & f_in_fetch;
    assign _692 = _689 & _691;
    assign _698 = _692 & _697;
    assign f_pre_fix = _698 | _737;
    assign _7044 = f_pre_fix & _7043;
    assign _7055 = _7044 ? _7054 : _7051;
    assign _5849 = f_pf_got + _2933;
    assign _5850 = f_pf_infl ? _5849 : f_pf_got;
    assign _5852 = _4857 ? _1693 : _5850;
    assign _5853 = _5847 ? _1693 : _5852;
    assign _253 = _5853;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pf_got <= _1693;
        else
            f_pf_got <= _253;
    end
    assign _7036 = f_pf_got[1:0];
    assign _7038 = _7036 == _3367;
    assign _7025 = _718 & f_fetch_rd;
    assign _2801 = f_pf_n[2:2];
    assign _2802 = ~ _2801;
    assign _2796 = ~ _2786;
    assign _2793 = f_pkt_tx_req1 | _2774;
    assign _2794 = ~ _2793;
    assign _2790 = f_pkt_tx_req0 | _2748;
    assign _2791 = ~ _2790;
    assign _7021 = f_pkt_gh & _6037;
    assign _7019 = f_pkt_g1 & _2774;
    assign _2744 = ~ _2743;
    assign _2739 = ~ _2738;
    assign _7001 = ~ _2305;
    assign _7002 = _499 & _7001;
    assign _7003 = _7002 | _2558;
    assign _7006 = _7003 ? _1854 : _1855;
    assign _6994 = ~ _2582;
    assign _6995 = _2574 & _6994;
    assign _6996 = _1142 | _6995;
    assign _6997 = _6996 | _6986;
    assign _6999 = _6997 ? _1855 : _6993;
    assign _6980 = g_run_0 + _2933;
    assign _6977 = g_run_0 + _2933;
    assign _6973 = vdd == g_last_0;
    assign _6971 = g_run_0 == _1693;
    assign _6972 = ~ _6971;
    assign _6974 = _6972 & _6973;
    assign _6978 = _6974 ? _6977 : _2933;
    assign _6969 = _485 == _1855;
    assign _6981 = _6969 ? _6980 : _6978;
    assign _6982 = _6981 == _255;
    assign _6963 = g_run_0 + _2933;
    assign _6959 = gnd == g_last_0;
    assign _6957 = g_run_0 == _1693;
    assign _6958 = ~ _6957;
    assign _6960 = _6958 & _6959;
    assign _6964 = _6960 ? _6963 : _2933;
    assign _6955 = _485 == _1855;
    assign _6966 = _6955 ? _1693 : _6964;
    assign _6967 = _6966 == _255;
    assign _6983 = _2923 ? _6982 : _6967;
    assign _6984 = _2502 & _6983;
    assign _6985 = ~ _6984;
    assign _6951 = g_left_0 == _5445;
    assign _6949 = g_left_0 == _712;
    assign _6952 = _5504 ? _6951 : _6949;
    assign _6944 = g_cnt_0 + _7111;
    assign _6945 = _6944 == _2526;
    assign _6942 = g_cnt_0 == _2526;
    assign _6946 = _2528 ? _6945 : _6942;
    assign _6940 = ~ _2932;
    assign _6938 = ~ g_hunt_0;
    assign _6939 = _2499 & _6938;
    assign _6941 = _6939 & _6940;
    assign _6947 = _6941 & _6946;
    assign _6953 = _6947 & _6952;
    assign _6986 = _6953 & _6985;
    assign _6988 = _6986 ? _3288 : _6937;
    assign _6990 = _2932 ? _3367 : _6988;
    assign _6934 = _2582 ? _6932 : _3288;
    assign _6928 = _2335 & _2324;
    assign _6930 = _6928 ? _1855 : g_mode_0;
    assign _6932 = _2560 ? _1855 : _6930;
    assign _6935 = _2574 ? _6934 : _6932;
    assign _6937 = _2898 ? _3367 : _6935;
    assign _2465 = _2459 == _1811;
    assign _2462 = _2378 == _2459;
    assign _2453 = _473[15:2];
    assign _2454 = { _3367,
                     _2453 };
    assign _2450 = _473[15:1];
    assign _2451 = { _1685,
                     _2450 };
    assign _2455 = _2451 + _2454;
    assign _2447 = _473[15:1];
    assign _2448 = { _1685,
                     _2447 };
    assign _2445 = _499 & _2326;
    assign _2456 = _2445 ? _2455 : _2448;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2459 <= _1811;
        else
            _2459 <= _2456;
    end
    assign _2460 = g_ph_0 == _2459;
    assign _2444 = ~ _2443;
    assign _2461 = _2444 & _2460;
    assign _2463 = _2437 ? _2462 : _2461;
    assign _2466 = _2338 ? _2465 : _2463;
    assign _6920 = ~ _2417;
    assign _6918 = ~ _2912;
    assign _6916 = ~ _2305;
    assign _6917 = _2326 & _6916;
    assign _6919 = _6917 & _6918;
    assign _6921 = _6919 & _6920;
    assign _6914 = ~ _5485;
    assign _6915 = g_hunt_0 & _6914;
    assign _6922 = _6915 & _6921;
    assign _6923 = _2508 ? _6922 : _6913;
    assign _2930 = _2923 == _2929;
    assign _2931 = ~ _2930;
    assign _255 = host_lane0_stuff_len;
    assign _6905 = g_run_0 + _2933;
    assign _6906 = _2923 ? _6905 : _1693;
    assign _6901 = g_run_0 + _2933;
    assign _6897 = _2923 == g_last_0;
    assign _6895 = g_run_0 == _1693;
    assign _6896 = ~ _6895;
    assign _6898 = _6896 & _6897;
    assign _6902 = _6898 ? _6901 : _2933;
    assign _6893 = _485 == _1855;
    assign _6907 = _6893 ? _6906 : _6902;
    assign _6908 = _2932 ? _6891 : _6907;
    assign _6887 = g_run_0 + _2933;
    assign _6888 = _5993 ? _6887 : _1693;
    assign _6883 = g_run_0 + _2933;
    assign _6879 = _5993 == g_last_0;
    assign _6877 = g_run_0 == _1693;
    assign _6878 = ~ _6877;
    assign _6880 = _6878 & _6879;
    assign _6884 = _6880 ? _6883 : _2933;
    assign _6875 = _485 == _1855;
    assign _6889 = _6875 ? _6888 : _6884;
    assign _6890 = _2582 ? _6889 : g_run_0;
    assign _2562 = ~ _499;
    assign _6872 = ~ _2624;
    assign _6865 = _2743 ? _2845 : _2738;
    assign _256 = _2738;
    assign _3567 = ~ _256;
    assign _6668 = _439 + _5445;
    assign _6666 = _439 - _5445;
    assign _6669 = _4982 ? _6668 : _6666;
    assign _3006 = _439 == _3283;
    assign _4981 = ~ _3006;
    assign _4978 = ~ _437;
    assign _258 = host_tx_push;
    assign _4979 = _258 & _4978;
    assign _6662 = _6028 ? _3036 : _1685;
    assign _3037 = _417 & _433;
    assign _3038 = ~ _3037;
    assign _2241 = ~ g_rx_push;
    assign _2235 = g_bitpos + _2933;
    assign _2230 = ~ _2153;
    assign g_tx_bit = _2220 & _2228;
    assign _2231 = g_tx_bit & _2230;
    assign _2232 = _2231 & g_data_left;
    assign _2233 = _2183 | _2232;
    assign _2236 = _2233 ? _2235 : g_bitpos;
    assign _2238 = _2236 == _1693;
    assign _2239 = ~ _2238;
    assign _2201 = ~ _392;
    assign _2200 = _2199 & _433;
    assign _2202 = _2200 & _2201;
    assign _2240 = _2202 & _2239;
    assign _2242 = _2240 & _2241;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2245 <= _1685;
        else
            _2245 <= _2242;
    end
    assign _2192 = _2191 & _392;
    assign _2193 = ~ _2192;
    assign _2188 = g_bitpos == _3651;
    assign _2179 = g_cnt[5:0];
    assign _2180 = _2179 < _382;
    assign _2181 = ~ _2180;
    assign _2175 = g_cnt[15:6];
    assign _2177 = _2175 == _1697;
    assign _2178 = ~ _2177;
    assign _2182 = _2178 | _2181;
    assign _2159 = ~ g_hunt;
    assign _6650 = ~ _1945;
    assign _6651 = _433 & _6650;
    assign _6652 = _6651 | _2204;
    assign _6655 = _6652 ? _1854 : _1855;
    assign _6643 = ~ _2228;
    assign _6644 = _2220 & _6643;
    assign _6645 = _1156 | _6644;
    assign _6646 = _6645 | _6635;
    assign _6648 = _6646 ? _1855 : _6642;
    assign _6629 = g_run + _2933;
    assign _6626 = g_run + _2933;
    assign _6622 = vdd == g_last;
    assign _6620 = g_run == _1693;
    assign _6621 = ~ _6620;
    assign _6623 = _6621 & _6622;
    assign _6627 = _6623 ? _6626 : _2933;
    assign _6618 = _420 == _1855;
    assign _6630 = _6618 ? _6629 : _6627;
    assign _6631 = _6630 == _262;
    assign _6612 = g_run + _2933;
    assign _6608 = gnd == g_last;
    assign _6606 = g_run == _1693;
    assign _6607 = ~ _6606;
    assign _6609 = _6607 & _6608;
    assign _6613 = _6609 ? _6612 : _2933;
    assign _6604 = _420 == _1855;
    assign _6615 = _6604 ? _1693 : _6613;
    assign _6616 = _6615 == _262;
    assign _6632 = _2982 ? _6631 : _6616;
    assign _6633 = _2148 & _6632;
    assign _6634 = ~ _6633;
    assign _6600 = g_left == _5445;
    assign _6598 = g_left == _712;
    assign _6601 = _5422 ? _6600 : _6598;
    assign _6593 = g_cnt + _7111;
    assign _6594 = _6593 == _2172;
    assign _6591 = g_cnt == _2172;
    assign _6595 = _2174 ? _6594 : _6591;
    assign _6589 = ~ _2991;
    assign _6587 = ~ g_hunt;
    assign _6588 = _2145 & _6587;
    assign _6590 = _6588 & _6589;
    assign _6596 = _6590 & _6595;
    assign _6602 = _6596 & _6601;
    assign _6635 = _6602 & _6634;
    assign _6637 = _6635 ? _3288 : _6586;
    assign _6639 = _2991 ? _3367 : _6637;
    assign _6583 = _2228 ? _6581 : _3288;
    assign _6577 = _1975 & _1964;
    assign _6579 = _6577 ? _1855 : g_mode;
    assign _6581 = _2206 ? _1855 : _6579;
    assign _6584 = _2220 ? _6583 : _6581;
    assign _5884 = _2228 ? _5883 : _5856;
    assign _5885 = _2220 ? _5884 : _5856;
    assign _259 = _5885;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5856 <= _1685;
        else
            _5856 <= _259;
    end
    assign _5897 = ~ _5883;
    assign _5895 = ~ f_lane1_out;
    assign _5896 = _5883 ? f_lane1_out : _5895;
    always @* begin
        case (_427)
        0:
            _5898 = _5883;
        1:
            _5898 = _5896;
        2:
            _5898 = _5897;
        default:
            _5898 = _5883;
        endcase
    end
    assign _5899 = _2228 ? _5898 : _2845;
    assign _5900 = _2220 ? _5899 : f_lane1_out;
    assign _5892 = ~ _2219;
    assign _5889 = _427 == _1855;
    assign _5886 = ~ _433;
    assign _5887 = _1942 & _5886;
    assign _5890 = _5887 & _5889;
    assign _5891 = _5890 & _2144;
    assign _5893 = _5891 & _5892;
    assign _5901 = _5893 ? _5856 : _5900;
    assign _5903 = _2957 ? _2845 : _5901;
    assign _5905 = _2199 ? _2845 : _5903;
    assign _5907 = _2191 ? _2845 : _5905;
    assign _5909 = _2942 ? _2845 : _5907;
    assign _260 = _5909;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _260;
    end
    assign _2955 = _1957 == f_lane1_out;
    assign _2956 = ~ _2955;
    assign _2108 = _2102 == _1811;
    assign _2105 = _2021 == _2102;
    assign _2096 = _406[15:2];
    assign _2097 = { _3367,
                     _2096 };
    assign _2093 = _406[15:1];
    assign _2094 = { _1685,
                     _2093 };
    assign _2098 = _2094 + _2097;
    assign _2090 = _406[15:1];
    assign _2091 = { _1685,
                     _2090 };
    assign _2088 = _433 & _1966;
    assign _2099 = _2088 ? _2098 : _2091;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2102 <= _1811;
        else
            _2102 <= _2099;
    end
    assign _2103 = g_ph == _2102;
    assign _2087 = ~ _2086;
    assign _2104 = _2087 & _2103;
    assign _2106 = _2080 ? _2105 : _2104;
    assign _2109 = _1978 ? _2108 : _2106;
    assign _6569 = ~ _2060;
    assign _6567 = ~ _2971;
    assign _6565 = ~ _1945;
    assign _6566 = _1966 & _6565;
    assign _6568 = _6566 & _6567;
    assign _6570 = _6568 & _6569;
    assign _6563 = ~ _5400;
    assign _6564 = g_hunt & _6563;
    assign _6571 = _6564 & _6570;
    assign _6572 = _2154 ? _6571 : _6562;
    assign _2989 = _2982 == _2988;
    assign _2990 = ~ _2989;
    assign _262 = host_lane1_stuff_len;
    assign _6554 = g_run + _2933;
    assign _6555 = _2982 ? _6554 : _1693;
    assign _6550 = g_run + _2933;
    assign _6546 = _2982 == g_last;
    assign _6544 = g_run == _1693;
    assign _6545 = ~ _6544;
    assign _6547 = _6545 & _6546;
    assign _6551 = _6547 ? _6550 : _2933;
    assign _6542 = _420 == _1855;
    assign _6556 = _6542 ? _6555 : _6551;
    assign _6557 = _2991 ? _6540 : _6556;
    assign _6536 = g_run + _2933;
    assign _6537 = _5883 ? _6536 : _1693;
    assign _6532 = g_run + _2933;
    assign _5912 = _2991 ? _5911 : _2982;
    assign _5910 = _2228 ? _5883 : g_last;
    assign _5911 = _2220 ? _5910 : g_last;
    assign _5913 = _2145 ? _5912 : _5911;
    assign _5915 = _2191 ? _2845 : _5913;
    assign _263 = _5915;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_last <= vdd;
        else
            g_last <= _263;
    end
    assign _2987 = ~ g_last;
    assign _2984 = _420 == _1854;
    assign _2988 = _2984 ? _2987 : gnd;
    assign _5880 = _5872[7:7];
    assign _5879 = _5872[6:6];
    assign _5878 = _5872[5:5];
    assign _5877 = _5872[4:4];
    assign _5876 = _5872[3:3];
    assign _5875 = _5872[2:2];
    assign _5874 = _5872[1:1];
    assign _5870 = _5862[7:7];
    assign _5869 = _5862[6:6];
    assign _5868 = _5862[5:5];
    assign _5867 = _5862[4:4];
    assign _5866 = _5862[3:3];
    assign _5865 = _5862[2:2];
    assign _5864 = _5862[1:1];
    assign _5863 = _5862[0:0];
    assign _5871 = { _5863,
                     _5864,
                     _5865,
                     _5866,
                     _5867,
                     _5868,
                     _5869,
                     _5870 };
    assign _5872 = _282 ? _5862 : _5871;
    assign _5873 = _5872[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5881 = _5873;
        1:
            _5881 = _5874;
        2:
            _5881 = _5875;
        3:
            _5881 = _5876;
        4:
            _5881 = _5877;
        5:
            _5881 = _5878;
        6:
            _5881 = _5879;
        default:
            _5881 = _5880;
        endcase
    end
    assign _265 = host_lane1_crc_inv;
    assign _267 = host_lane1_init;
    assign _5951 = g_crc[30:0];
    assign _5953 = { _5951,
                     _1685 };
    assign _5944 = g_crc[31:31];
    assign _5945 = _2982 ^ _5944;
    assign _5947 = _5945 ? _269 : _3361;
    assign _5941 = g_crc[30:0];
    assign _5943 = { _5941,
                     _1685 };
    assign _5948 = _5943 ^ _5947;
    assign _5937 = g_cnt[5:0];
    assign _5938 = _5937 < _384;
    assign _5939 = ~ _5938;
    assign _5932 = g_cnt[15:6];
    assign _5934 = _5932 == _1697;
    assign _5935 = ~ _5934;
    assign _5931 = ~ _410;
    assign _5936 = _5931 | _5935;
    assign _5940 = _5936 | _5939;
    assign _5949 = _5940 ? _5948 : _5930;
    assign _5950 = _2174 ? _5949 : _5930;
    assign _5954 = _5422 ? _5953 : _5950;
    assign _5955 = _2154 ? _5954 : _5930;
    assign _5956 = _2991 ? _5930 : _5955;
    assign _269 = host_lane1_poly;
    assign _5922 = g_crc[31:31];
    assign _5923 = _5883 ^ _5922;
    assign _5925 = _5923 ? _269 : _3361;
    assign _5919 = g_crc[30:0];
    assign _5921 = { _5919,
                     _1685 };
    assign _5926 = _5921 ^ _5925;
    assign _5916 = g_crc[30:0];
    assign _5918 = { _5916,
                     _1685 };
    assign _5927 = g_data_left ? _5926 : _5918;
    assign _5928 = _2153 ? g_crc : _5927;
    assign _5929 = _2228 ? _5928 : g_crc;
    assign _5930 = _2220 ? _5929 : g_crc;
    assign _5957 = _2145 ? _5956 : _5930;
    assign _5958 = _2191 ? _267 : _5957;
    assign _5960 = _2942 ? _3361 : _5958;
    assign _270 = _5960;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_crc <= _3361;
        else
            g_crc <= _270;
    end
    assign _5426 = g_crc[31:31];
    assign _5427 = _5426 ^ _265;
    assign _5882 = g_data_left ? _5881 : _5427;
    assign _5883 = _2153 ? _2988 : _5882;
    assign _6528 = _5883 == g_last;
    assign _6526 = g_run == _1693;
    assign _6527 = ~ _6526;
    assign _6529 = _6527 & _6528;
    assign _6533 = _6529 ? _6532 : _2933;
    assign _6524 = _420 == _1855;
    assign _6538 = _6524 ? _6537 : _6533;
    assign _6539 = _2228 ? _6538 : g_run;
    assign _2141 = f_strobes[7:7];
    assign _2140 = f_strobes[6:6];
    assign _2139 = f_strobes[5:5];
    assign _2138 = f_strobes[4:4];
    assign _2137 = f_strobes[3:3];
    assign _2136 = f_strobes[2:2];
    assign _2135 = f_strobes[1:1];
    assign _4650 = ~ _2219;
    assign _4643 = _2220 & _4642;
    assign _5961 = _4643 ? _2228 : g_ck_slot;
    assign _4636 = _2957 | _2199;
    assign _4637 = _4636 | _2191;
    assign _4638 = _4637 | _2942;
    assign _5963 = _4638 ? _1685 : _5961;
    assign _271 = _5963;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_ck_slot <= _1685;
        else
            g_ck_slot <= _271;
    end
    assign _4641 = ~ _429;
    assign _273 = host_lane1_ck_en;
    assign _4639 = ~ _433;
    assign _4640 = _4639 & _273;
    assign _4642 = _4640 & _4641;
    assign _4644 = _4642 & _1942;
    assign _4648 = _4644 & g_ck_slot;
    assign _4649 = _4648 & _2144;
    assign f_strobe1 = _4649 & _4650;
    assign _4672 = ~ _2573;
    assign _4665 = _2574 & _4664;
    assign _6242 = _4665 ? _2582 : g_ck_slot_0;
    assign _5994 = _2582 ? _5993 : _5966;
    assign _5995 = _2574 ? _5994 : _5966;
    assign _274 = _5995;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5966 <= _1685;
        else
            _5966 <= _274;
    end
    assign _6229 = ~ _5993;
    assign _6227 = ~ f_lane0_out;
    assign _6228 = _5993 ? f_lane0_out : _6227;
    assign _5998 = _2932 ? _5997 : _2923;
    assign _5996 = _2582 ? _5993 : g_last_0;
    assign _5997 = _2574 ? _5996 : g_last_0;
    assign _5999 = _2499 ? _5998 : _5997;
    assign _6001 = _2545 ? _2845 : _5999;
    assign _275 = _6001;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_last_0 <= vdd;
        else
            g_last_0 <= _275;
    end
    assign _2928 = ~ g_last_0;
    assign _2925 = _485 == _1854;
    assign _2929 = _2925 ? _2928 : gnd;
    assign _5990 = _5982[7:7];
    assign _5989 = _5982[6:6];
    assign _5988 = _5982[5:5];
    assign _5987 = _5982[4:4];
    assign _5986 = _5982[3:3];
    assign _5985 = _5982[2:2];
    assign _5984 = _5982[1:1];
    assign _5980 = _5972[7:7];
    assign _5979 = _5972[6:6];
    assign _5978 = _5972[5:5];
    assign _5977 = _5972[4:4];
    assign _5976 = _5972[3:3];
    assign _5975 = _5972[2:2];
    assign _5974 = _5972[1:1];
    assign _6010 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6012 = _6009 ? _1685 : _6010;
    assign _6014 = _6007 ? _1685 : _6012;
    assign _276 = _6014;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2743 <= _1685;
        else
            _2743 <= _276;
    end
    assign _6018 = _2743 ? _2879 : _6017;
    assign _277 = _6018;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6017 <= _1863;
        else
            _6017 <= _277;
    end
    assign _278 = _6017;
    assign _5173 = _4985 == _4552;
    assign _5174 = _4982 & _5173;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5175 <= _756;
        else
            if (_5174)
                _5175 <= _4975;
    end
    assign _5167 = _4985 == _4546;
    assign _5168 = _4982 & _5167;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5169 <= _756;
        else
            if (_5168)
                _5169 <= _4975;
    end
    assign _5161 = _4985 == _4540;
    assign _5162 = _4982 & _5161;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5163 <= _756;
        else
            if (_5162)
                _5163 <= _4975;
    end
    assign _5155 = _4985 == _4534;
    assign _5156 = _4982 & _5155;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5157 <= _756;
        else
            if (_5156)
                _5157 <= _4975;
    end
    assign _5149 = _4985 == _4528;
    assign _5150 = _4982 & _5149;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5151 <= _756;
        else
            if (_5150)
                _5151 <= _4975;
    end
    assign _5143 = _4985 == _4522;
    assign _5144 = _4982 & _5143;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5145 <= _756;
        else
            if (_5144)
                _5145 <= _4975;
    end
    assign _5137 = _4985 == _4516;
    assign _5138 = _4982 & _5137;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5139 <= _756;
        else
            if (_5138)
                _5139 <= _4975;
    end
    assign _5131 = _4985 == _4510;
    assign _5132 = _4982 & _5131;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5133 <= _756;
        else
            if (_5132)
                _5133 <= _4975;
    end
    assign _5125 = _4985 == _4504;
    assign _5126 = _4982 & _5125;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5127 <= _756;
        else
            if (_5126)
                _5127 <= _4975;
    end
    assign _5119 = _4985 == _4498;
    assign _5120 = _4982 & _5119;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5121 <= _756;
        else
            if (_5120)
                _5121 <= _4975;
    end
    assign _5113 = _4985 == _4492;
    assign _5114 = _4982 & _5113;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5115 <= _756;
        else
            if (_5114)
                _5115 <= _4975;
    end
    assign _5107 = _4985 == _4486;
    assign _5108 = _4982 & _5107;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5109 <= _756;
        else
            if (_5108)
                _5109 <= _4975;
    end
    assign _5101 = _4985 == _4480;
    assign _5102 = _4982 & _5101;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5103 <= _756;
        else
            if (_5102)
                _5103 <= _4975;
    end
    assign _5095 = _4985 == _4474;
    assign _5096 = _4982 & _5095;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5097 <= _756;
        else
            if (_5096)
                _5097 <= _4975;
    end
    assign _5089 = _4985 == _4468;
    assign _5090 = _4982 & _5089;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5091 <= _756;
        else
            if (_5090)
                _5091 <= _4975;
    end
    assign _5083 = _4985 == _4462;
    assign _5084 = _4982 & _5083;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5085 <= _756;
        else
            if (_5084)
                _5085 <= _4975;
    end
    assign _5077 = _4985 == _4456;
    assign _5078 = _4982 & _5077;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5079 <= _756;
        else
            if (_5078)
                _5079 <= _4975;
    end
    assign _5071 = _4985 == _4450;
    assign _5072 = _4982 & _5071;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5073 <= _756;
        else
            if (_5072)
                _5073 <= _4975;
    end
    assign _5065 = _4985 == _4444;
    assign _5066 = _4982 & _5065;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5067 <= _756;
        else
            if (_5066)
                _5067 <= _4975;
    end
    assign _5059 = _4985 == _4438;
    assign _5060 = _4982 & _5059;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5061 <= _756;
        else
            if (_5060)
                _5061 <= _4975;
    end
    assign _5053 = _4985 == _4432;
    assign _5054 = _4982 & _5053;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5055 <= _756;
        else
            if (_5054)
                _5055 <= _4975;
    end
    assign _5047 = _4985 == _4426;
    assign _5048 = _4982 & _5047;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5049 <= _756;
        else
            if (_5048)
                _5049 <= _4975;
    end
    assign _5041 = _4985 == _4420;
    assign _5042 = _4982 & _5041;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5043 <= _756;
        else
            if (_5042)
                _5043 <= _4975;
    end
    assign _5035 = _4985 == _4414;
    assign _5036 = _4982 & _5035;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5037 <= _756;
        else
            if (_5036)
                _5037 <= _4975;
    end
    assign _5029 = _4985 == _4408;
    assign _5030 = _4982 & _5029;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5031 <= _756;
        else
            if (_5030)
                _5031 <= _4975;
    end
    assign _5023 = _4985 == _4402;
    assign _5024 = _4982 & _5023;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5025 <= _756;
        else
            if (_5024)
                _5025 <= _4975;
    end
    assign _5017 = _4985 == _4396;
    assign _5018 = _4982 & _5017;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5019 <= _756;
        else
            if (_5018)
                _5019 <= _4975;
    end
    assign _5011 = _4985 == _4390;
    assign _5012 = _4982 & _5011;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5013 <= _756;
        else
            if (_5012)
                _5013 <= _4975;
    end
    assign _5005 = _4985 == _4384;
    assign _5006 = _4982 & _5005;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5007 <= _756;
        else
            if (_5006)
                _5007 <= _4975;
    end
    assign _4999 = _4985 == _4378;
    assign _5000 = _4982 & _4999;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _5001 <= _756;
        else
            if (_5000)
                _5001 <= _4975;
    end
    assign _4993 = _4985 == _3773;
    assign _4994 = _4982 & _4993;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4995 <= _756;
        else
            if (_4994)
                _4995 <= _4975;
    end
    assign _6020 = _4985 + _3773;
    assign _6021 = _4982 ? _6020 : _4985;
    assign _279 = _6021;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4985 <= _3771;
        else
            _4985 <= _279;
    end
    assign _4987 = _4985 == _3771;
    assign _4988 = _4982 & _4987;
    assign _6028 = _3036 & _3039;
    assign _6029 = _6028 ? g_byte : _6026;
    assign _6027 = _6023 ? g_byte : _6026;
    assign _6030 = _3043 ? _6029 : _6027;
    assign _280 = _6030;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6026 <= _1863;
        else
            _6026 <= _280;
    end
    assign _6067 = g_byte[7:1];
    assign _6068 = { _2982,
                     _6067 };
    assign _6065 = g_byte[6:0];
    assign _6066 = { _6065,
                     _2982 };
    assign _282 = host_lane1_lsb_first;
    assign _6069 = _282 ? _6068 : _6066;
    assign _6070 = _2183 ? _6069 : _6064;
    assign _6071 = _2174 ? _6070 : _6064;
    assign _6072 = _2154 ? _6071 : _6064;
    assign _6073 = _2991 ? _6064 : _6072;
    assign _2878 = _284[127:120];
    assign _2877 = _284[119:112];
    assign _2876 = _284[111:104];
    assign _2875 = _284[103:96];
    assign _2874 = _284[95:88];
    assign _2873 = _284[87:80];
    assign _2872 = _284[79:72];
    assign _2871 = _284[71:64];
    assign _2870 = _284[63:56];
    assign _2869 = _284[55:48];
    assign _2868 = _284[47:40];
    assign _2867 = _284[39:32];
    assign _2866 = _284[31:24];
    assign _2865 = _284[23:16];
    assign _2864 = _284[15:8];
    assign _284 = ram_rec_rdata;
    assign _2863 = _284[7:0];
    always @* begin
        case (_2274)
        0:
            _2639 = f_pkt_wa0;
        1:
            _2639 = f_pkt_wa1;
        2:
            _2639 = _2638;
        default:
            _2639 = _2638;
        endcase
    end
    assign _2808 = f_pkt_addr0[11:0];
    assign _6031 = f_pkt_addr0[11:0];
    assign _6032 = f_pkt_acc0 ? _6031 : f_pkt_wa0;
    assign _285 = _6032;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pkt_wa0 <= _1870;
        else
            f_pkt_wa0 <= _285;
    end
    assign _2809 = f_pkt_tx_req0 ? _2808 : f_pkt_wa0;
    assign _2805 = f_pkt_addr1[11:0];
    assign _6033 = f_pkt_addr1[11:0];
    assign _6034 = f_pkt_acc1 ? _6033 : f_pkt_wa1;
    assign _286 = _6034;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pkt_wa1 <= _1870;
        else
            f_pkt_wa1 <= _286;
    end
    assign _2806 = f_pkt_tx_req1 ? _2805 : f_pkt_wa1;
    assign _1932 = ~ f_sweeping;
    assign _288 = host_pkt_addr;
    assign _1920 = { gnd,
                     _288 };
    assign _1926 = _1920 < _1925;
    assign _1927 = _291 & _1926;
    assign _6038 = ~ _6037;
    assign _6039 = f_pkt_gh & _6038;
    assign _289 = _6039;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2856 <= _1685;
        else
            _2856 <= _289;
    end
    assign _6045 = _2274 == _1855;
    assign _6046 = f_rmw_go & _6045;
    assign _291 = host_pkt_we;
    assign _6040 = _1933 ? _291 : _6037;
    assign _292 = _6040;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6037 <= _1685;
        else
            _6037 <= _292;
    end
    assign _6042 = ~ _6037;
    assign _2781 = f_pkt_tx_req1 | _2774;
    assign _2782 = ~ _2781;
    assign _2778 = f_pkt_tx_req0 | _2748;
    assign _2779 = ~ _2778;
    assign _2780 = _2727 & _2779;
    assign _2783 = _2780 & _2782;
    assign f_pkt_gh = _2783 & _2786;
    assign _6043 = f_pkt_gh & _6042;
    assign _6047 = _6043 | _6046;
    assign _6049 = _6047 ? _1685 : _2786;
    assign _6051 = _1933 ? _2845 : _6049;
    assign _6053 = f_spec_we ? _1685 : _6051;
    assign _293 = _6053;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2786 <= _1685;
        else
            _2786 <= _293;
    end
    assign _6054 = _2786 | _2856;
    assign _294 = _6054;
    assign _1928 = _294 | _1927;
    assign _1929 = _296 & _1928;
    assign _1930 = ~ _1929;
    assign _296 = host_pkt_req;
    assign _1931 = _296 & _1930;
    assign _1933 = _1931 & _1932;
    assign _6055 = _1933 ? _288 : _2638;
    assign _297 = _6055;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2638 <= _1870;
        else
            _2638 <= _297;
    end
    assign _2807 = f_pkt_g1 ? _2806 : _2638;
    assign _2810 = f_pkt_g0 ? _2809 : _2807;
    assign _2811 = f_rmw_go ? _2639 : _2810;
    assign _6056 = _2811[3:0];
    assign _298 = _6056;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2862 <= _2717;
        else
            _2862 <= _298;
    end
    always @* begin
        case (_2862)
        0:
            _2879 = _2863;
        1:
            _2879 = _2864;
        2:
            _2879 = _2865;
        3:
            _2879 = _2866;
        4:
            _2879 = _2867;
        5:
            _2879 = _2868;
        6:
            _2879 = _2869;
        7:
            _2879 = _2870;
        8:
            _2879 = _2871;
        9:
            _2879 = _2872;
        10:
            _2879 = _2873;
        11:
            _2879 = _2874;
        12:
            _2879 = _2875;
        13:
            _2879 = _2876;
        14:
            _2879 = _2877;
        default:
            _2879 = _2878;
        endcase
    end
    assign _6060 = _2769 ? _2879 : _6059;
    assign _299 = _6060;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6059 <= _1863;
        else
            _6059 <= _299;
    end
    assign _300 = _6059;
    assign _5857 = ~ _433;
    assign _5858 = _417 & _5857;
    assign _5859 = _5858 ? _300 : _5177;
    assign _5861 = _3579 ? _1861 : _5859;
    assign _5862 = _3574 ? _5861 : g_byte;
    assign _6061 = g_data_left ? _5862 : g_byte;
    assign _6062 = _2153 ? g_byte : _6061;
    assign _6063 = _2228 ? _6062 : g_byte;
    assign _6064 = _2220 ? _6063 : g_byte;
    assign _6074 = _2145 ? _6073 : _6064;
    assign _301 = _6074;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_byte <= _1863;
        else
            g_byte <= _301;
    end
    assign _6149 = _3036 ? _6026 : g_byte;
    assign _6082 = _6081 ? f_eng_d : _6079;
    assign _6080 = _6076 ? f_eng_d : _6079;
    assign _6083 = _3117 ? _6082 : _6080;
    assign _6084 = _315 ? _6079 : _6083;
    assign _302 = _6084;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6079 <= _1863;
        else
            _6079 <= _302;
    end
    assign _4961 = f_rx_sr[0:0];
    assign _4963 = { _4961,
                     _1850 };
    assign _4959 = f_rx_sr[7:7];
    assign _4960 = { _1850,
                     _4959 };
    assign _4964 = f_rx_msb ? _4963 : _4960;
    assign _4954 = f_rx_sr[1:0];
    assign _4956 = { _4954,
                     _712 };
    assign _4952 = f_rx_sr[7:6];
    assign _4953 = { _712,
                     _4952 };
    assign _4957 = f_rx_msb ? _4956 : _4953;
    assign _4947 = f_rx_sr[2:0];
    assign _4949 = { _4947,
                     _3771 };
    assign _4945 = f_rx_sr[7:5];
    assign _4946 = { _3771,
                     _4945 };
    assign _4950 = f_rx_msb ? _4949 : _4946;
    assign _4940 = f_rx_sr[3:0];
    assign _4942 = { _4940,
                     _2717 };
    assign _4938 = f_rx_sr[7:4];
    assign _4939 = { _2717,
                     _4938 };
    assign _4943 = f_rx_msb ? _4942 : _4939;
    assign _4933 = f_rx_sr[4:0];
    assign _4935 = { _4933,
                     _1693 };
    assign _4931 = f_rx_sr[7:3];
    assign _4932 = { _1693,
                     _4931 };
    assign _4936 = f_rx_msb ? _4935 : _4932;
    assign _4926 = f_rx_sr[5:0];
    assign _4928 = { _4926,
                     _3367 };
    assign _4924 = f_rx_sr[7:2];
    assign _4925 = { _3367,
                     _4924 };
    assign _4929 = f_rx_msb ? _4928 : _4925;
    assign _4919 = f_rx_sr[6:0];
    assign _4921 = { _4919,
                     _1685 };
    assign _4917 = f_rx_sr[7:1];
    assign _4918 = { _1685,
                     _4917 };
    assign _4922 = f_rx_msb ? _4921 : _4918;
    assign _6088 = f_a_rx_op == _1855;
    assign _6090 = _6088 ? _2845 : f_rx_msb;
    assign _6086 = f_a_rx_op == _1854;
    assign _6092 = _6086 ? _1685 : _6090;
    assign _6093 = f_act_en ? _6092 : f_rx_msb;
    assign _303 = _6093;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_rx_msb <= _1685;
        else
            f_rx_msb <= _303;
    end
    assign _4915 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4910 = f_rx_n[2:0];
    assign _4911 = _1693 - _4910;
    always @* begin
        case (_4911)
        0:
            _4965 = _4915;
        1:
            _4965 = _4922;
        2:
            _4965 = _4929;
        3:
            _4965 = _4936;
        4:
            _4965 = _4943;
        5:
            _4965 = _4950;
        6:
            _4965 = _4957;
        default:
            _4965 = _4964;
        endcase
    end
    assign _6111 = _5610[3:0];
    assign _6110 = f_rx_sr[3:0];
    assign _6112 = { _6110,
                     _6111 };
    assign _6108 = _5610[1:0];
    assign _6107 = f_rx_sr[5:0];
    assign _6109 = { _6107,
                     _6108 };
    assign _6105 = _5610[0:0];
    assign _6104 = f_rx_sr[6:0];
    assign _6106 = { _6104,
                     _6105 };
    always @* begin
        case (_5604)
        0:
            _6113 = _6106;
        1:
            _6113 = _6109;
        2:
            _6113 = _6112;
        default:
            _6113 = _5610;
        endcase
    end
    assign _6101 = f_rx_sr[7:4];
    assign _6100 = _5610[3:0];
    assign _6102 = { _6100,
                     _6101 };
    assign _6098 = f_rx_sr[7:2];
    assign _6097 = _5610[1:0];
    assign _6099 = { _6097,
                     _6098 };
    assign _6095 = f_rx_sr[7:1];
    always @* begin
        case (_5604)
        0:
            _5609 = _3029;
        1:
            _5609 = _4610;
        2:
            _5609 = _4611;
        default:
            _5609 = _1861;
        endcase
    end
    assign _5592 = _5590[7:4];
    assign _5593 = { _2717,
                     _5592 };
    assign _5588 = _5586[7:2];
    assign _5589 = { _3367,
                     _5588 };
    assign _5584 = _5582[7:1];
    assign _5585 = { _1685,
                     _5584 };
    assign _305 = host_rx_inv;
    assign _5579 = { _305,
                     _305 };
    assign _5580 = { _5579,
                     _5579 };
    assign _5581 = { _5580,
                     _5580 };
    assign _5582 = f_pins_s ^ _5581;
    assign _5578 = _5575[0:0];
    assign _5586 = _5578 ? _5585 : _5582;
    assign _5577 = _5575[1:1];
    assign _5590 = _5577 ? _5589 : _5586;
    assign _5576 = _5575[2:2];
    assign _5594 = _5576 ? _5593 : _5590;
    assign _5610 = _5594 & _5609;
    assign _6094 = _5610[0:0];
    assign _6096 = { _6094,
                     _6095 };
    always @* begin
        case (_5604)
        0:
            _6103 = _6096;
        1:
            _6103 = _6099;
        2:
            _6103 = _6102;
        default:
            _6103 = _5610;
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
    assign _306 = _6115;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_rx_sr <= _1863;
        else
            f_rx_sr <= _306;
    end
    assign _4966 = f_partial ? _4965 : f_rx_sr;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_eng_d <= _1863;
        else
            f_eng_d <= _4966;
    end
    assign _6081 = f_eng_wait & f_eng_push;
    assign _6144 = _6081 ? f_eng_wait : _1685;
    assign _6075 = ~ f_eng_wait;
    assign _6076 = _6075 & f_eng_push;
    assign _6142 = _6076 ? _2845 : f_eng_wait;
    assign _6131 = _6129[3:0];
    assign _5602 = _308[4:3];
    assign _308 = host_rx_group;
    assign _5599 = _308[2:0];
    assign _5575 = _5574[2:0];
    assign _5600 = _5575 == _5599;
    assign _5603 = _5600 ? _5602 : _3367;
    assign _5573 = _310[39:35];
    assign _5572 = _310[34:30];
    assign _5571 = _310[29:25];
    assign _5570 = _310[24:20];
    assign _5569 = _310[19:15];
    assign _5568 = _310[14:10];
    assign _5567 = _310[9:5];
    assign _310 = host_rx_map;
    assign _5566 = _310[4:0];
    always @* begin
        case (f_w_rx_pin)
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
    assign _5595 = _5574[4:3];
    assign _5597 = _5595 == _3367;
    assign _5598 = ~ _5597;
    assign _5604 = _5598 ? _5595 : _5603;
    always @* begin
        case (_5604)
        0:
            _6128 = _3773;
        1:
            _6128 = _4378;
        2:
            _6128 = _4390;
        default:
            _6128 = _4414;
        endcase
    end
    assign _6123 = { gnd,
                     f_rx_n };
    assign _6129 = _6123 + _6128;
    assign _6130 = _4414 < _6129;
    assign _6133 = _6130 ? _2677 : _6131;
    assign _6119 = f_a_rx_op == _3288;
    assign _6121 = _6119 ? _2717 : f_rx_n;
    assign _6117 = f_a_rx_op == _1855;
    assign _6134 = _6117 ? _6133 : _6121;
    assign _6116 = f_a_rx_op == _1854;
    assign _6135 = _6116 ? _6133 : _6134;
    assign _6136 = f_act_en ? _6135 : f_rx_n;
    assign _311 = _6136;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_rx_n <= _2717;
        else
            f_rx_n <= _311;
    end
    assign _3104 = f_rx_n == _2717;
    assign _3105 = ~ _3104;
    assign _3095 = _1264[102:100];
    assign _3094 = _1258[102:100];
    assign _3093 = _1252[102:100];
    assign _3092 = _613[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3092;
        1:
            f_w_rx_pin = _3093;
        2:
            f_w_rx_pin = _3094;
        default:
            f_w_rx_pin = _3095;
        endcase
    end
    assign _3097 = f_w_rx_pin[0:0];
    assign _3091 = ~ f_entry_now;
    assign f_partial = _3091 & _3097;
    assign _3099 = ~ f_partial;
    assign _3106 = _3099 | _3105;
    assign _3084 = _1264[97:96];
    assign _3083 = _1258[97:96];
    assign _3082 = _1252[97:96];
    assign _3081 = _613[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3081;
        1:
            f_w_rx_op = _3082;
        2:
            f_w_rx_op = _3083;
        default:
            f_w_rx_op = _3084;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3367 : f_w_rx_op;
    assign _3089 = f_a_rx_op == _3288;
    assign _3090 = f_act_en & _3089;
    assign _3107 = _3090 & _3106;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_eng_push <= _1685;
        else
            f_eng_push <= _3107;
    end
    assign _3116 = f_eng_wait | f_eng_push;
    assign _3113 = _3036 | _3039;
    assign _3114 = ~ _3113;
    assign _3112 = ~ _3004;
    assign _3115 = _3112 & _3114;
    assign _3117 = _3115 & _3116;
    assign _6145 = _3117 ? _6144 : _6142;
    assign _313 = host_rx_commit;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6139 <= _1685;
        else
            _6139 <= f_viol_now;
    end
    assign _314 = _6139;
    assign _6140 = _314 & _313;
    assign _315 = _6140;
    assign _6147 = _315 ? _1685 : _6145;
    assign _316 = _6147;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_eng_wait <= _1685;
        else
            f_eng_wait <= _316;
    end
    assign _6148 = f_eng_wait ? _6079 : f_eng_d;
    assign _6150 = _3043 ? _6149 : _6148;
    assign _6151 = _3004 ? g_byte_0 : _6150;
    assign _317 = _6151;
    assign _318 = _317;
    assign _4974 = { gnd,
                     _318 };
    assign _320 = host_tx_data;
    assign _322 = host_tx_mark;
    assign _4973 = { _322,
                     _320 };
    assign _4975 = _438 ? _4974 : _4973;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4989 <= _756;
        else
            if (_4988)
                _4989 <= _4975;
    end
    assign _6157 = _4972 + _3773;
    assign _6154 = ~ f_tx_empty;
    assign _3601 = ~ _433;
    assign _3602 = _417 & _3601;
    assign _3603 = ~ _3602;
    assign _3604 = _3600 & _3603;
    assign _3594 = ~ _499;
    assign _3595 = _501 & _3594;
    assign _3596 = ~ _3595;
    assign _3597 = _3593 & _3596;
    assign _3605 = _3597 | _3604;
    assign _3555 = f_a_tx_op == _1855;
    assign _3549 = _732[28:27];
    assign _3548 = _693[28:27];
    assign _3550 = _718 ? _3549 : _3548;
    assign _3546 = _1264[95:94];
    assign _3545 = _1258[95:94];
    assign _3544 = _1252[95:94];
    assign _3543 = _613[95:94];
    always @* begin
        case (f_winner)
        0:
            _3547 = _3543;
        1:
            _3547 = _3544;
        2:
            _3547 = _3545;
        default:
            _3547 = _3546;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3550 : _3547;
    assign _3553 = f_a_tx_op == _1854;
    assign _3556 = _3553 | _3555;
    assign _6152 = f_act_en & _3556;
    assign _6153 = _6152 | _3605;
    assign _323 = _6153;
    assign _6155 = _323 & _6154;
    assign _6158 = _6155 ? _6157 : _4972;
    assign _324 = _6158;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _4972 <= _3771;
        else
            _4972 <= _324;
    end
    always @* begin
        case (_4972)
        0:
            _5176 = _4989;
        1:
            _5176 = _4995;
        2:
            _5176 = _5001;
        3:
            _5176 = _5007;
        4:
            _5176 = _5013;
        5:
            _5176 = _5019;
        6:
            _5176 = _5025;
        7:
            _5176 = _5031;
        8:
            _5176 = _5037;
        9:
            _5176 = _5043;
        10:
            _5176 = _5049;
        11:
            _5176 = _5055;
        12:
            _5176 = _5061;
        13:
            _5176 = _5067;
        14:
            _5176 = _5073;
        15:
            _5176 = _5079;
        16:
            _5176 = _5085;
        17:
            _5176 = _5091;
        18:
            _5176 = _5097;
        19:
            _5176 = _5103;
        20:
            _5176 = _5109;
        21:
            _5176 = _5115;
        22:
            _5176 = _5121;
        23:
            _5176 = _5127;
        24:
            _5176 = _5133;
        25:
            _5176 = _5139;
        26:
            _5176 = _5145;
        27:
            _5176 = _5151;
        28:
            _5176 = _5157;
        29:
            _5176 = _5163;
        30:
            _5176 = _5169;
        default:
            _5176 = _5175;
        endcase
    end
    assign _5177 = _5176[7:0];
    assign _5967 = ~ _499;
    assign _5968 = _501 & _5967;
    assign _5969 = _5968 ? _278 : _5177;
    assign _5971 = _3568 ? _1861 : _5969;
    assign _6165 = g_byte_0[7:1];
    assign _6166 = { _2923,
                     _6165 };
    assign _6163 = g_byte_0[6:0];
    assign _6164 = { _6163,
                     _2923 };
    assign _6167 = _327 ? _6166 : _6164;
    assign _6168 = _2537 ? _6167 : _6162;
    assign _6169 = _2528 ? _6168 : _6162;
    assign _6170 = _2508 ? _6169 : _6162;
    assign _6171 = _2932 ? _6162 : _6170;
    assign _6159 = g_data_left_0 ? _5972 : g_byte_0;
    assign _6160 = _2507 ? g_byte_0 : _6159;
    assign _6161 = _2582 ? _6160 : g_byte_0;
    assign _6162 = _2574 ? _6161 : g_byte_0;
    assign _6172 = _2499 ? _6171 : _6162;
    assign _325 = _6172;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_byte_0 <= _1863;
        else
            g_byte_0 <= _325;
    end
    assign _5972 = _3563 ? _5971 : g_byte_0;
    assign _5973 = _5972[0:0];
    assign _5981 = { _5973,
                     _5974,
                     _5975,
                     _5976,
                     _5977,
                     _5978,
                     _5979,
                     _5980 };
    assign _327 = host_lane0_lsb_first;
    assign _5982 = _327 ? _5972 : _5981;
    assign _5983 = _5982[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5991 = _5983;
        1:
            _5991 = _5984;
        2:
            _5991 = _5985;
        3:
            _5991 = _5986;
        4:
            _5991 = _5987;
        5:
            _5991 = _5988;
        6:
            _5991 = _5989;
        default:
            _5991 = _5990;
        endcase
    end
    assign _329 = host_lane0_crc_inv;
    assign _331 = host_lane0_init;
    assign _6208 = g_crc_0[30:0];
    assign _6210 = { _6208,
                     _1685 };
    assign _6201 = g_crc_0[31:31];
    assign _6202 = _2923 ^ _6201;
    assign _6204 = _6202 ? _333 : _3361;
    assign _6198 = g_crc_0[30:0];
    assign _6200 = { _6198,
                     _1685 };
    assign _6205 = _6200 ^ _6204;
    assign _6194 = g_cnt_0[5:0];
    assign _6195 = _6194 < _449;
    assign _6196 = ~ _6195;
    assign _6189 = g_cnt_0[15:6];
    assign _6191 = _6189 == _1697;
    assign _6192 = ~ _6191;
    assign _6188 = ~ _477;
    assign _6193 = _6188 | _6192;
    assign _6197 = _6193 | _6196;
    assign _6206 = _6197 ? _6205 : _6187;
    assign _6207 = _2528 ? _6206 : _6187;
    assign _6211 = _5504 ? _6210 : _6207;
    assign _6212 = _2508 ? _6211 : _6187;
    assign _6213 = _2932 ? _6187 : _6212;
    assign _333 = host_lane0_poly;
    assign _6179 = g_crc_0[31:31];
    assign _6180 = _5993 ^ _6179;
    assign _6182 = _6180 ? _333 : _3361;
    assign _6176 = g_crc_0[30:0];
    assign _6178 = { _6176,
                     _1685 };
    assign _6183 = _6178 ^ _6182;
    assign _6173 = g_crc_0[30:0];
    assign _6175 = { _6173,
                     _1685 };
    assign _6184 = g_data_left_0 ? _6183 : _6175;
    assign _6185 = _2507 ? g_crc_0 : _6184;
    assign _6186 = _2582 ? _6185 : g_crc_0;
    assign _6187 = _2574 ? _6186 : g_crc_0;
    assign _6214 = _2499 ? _6213 : _6187;
    assign _6215 = _2545 ? _331 : _6214;
    assign _6217 = _2883 ? _3361 : _6215;
    assign _334 = _6217;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_crc_0 <= _3361;
        else
            g_crc_0 <= _334;
    end
    assign _5508 = g_crc_0[31:31];
    assign _5509 = _5508 ^ _329;
    assign _5992 = g_data_left_0 ? _5991 : _5509;
    assign _5993 = _2507 ? _2929 : _5992;
    always @* begin
        case (_488)
        0:
            _6230 = _5993;
        1:
            _6230 = _6228;
        2:
            _6230 = _6229;
        default:
            _6230 = _5993;
        endcase
    end
    assign _6231 = _2582 ? _6230 : _2845;
    assign _6232 = _2574 ? _6231 : f_lane0_out;
    assign _2495 = f_strobes[7:7];
    assign _2494 = f_strobes[6:6];
    assign _2493 = f_strobes[5:5];
    assign _2492 = f_strobes[4:4];
    assign _2491 = f_strobes[3:3];
    assign _2490 = f_strobes[2:2];
    assign _2489 = f_strobes[1:1];
    assign _2488 = f_strobes[0:0];
    assign _336 = host_lane0_samp_dly;
    always @* begin
        case (_336)
        0:
            f_samp0 = _2488;
        1:
            f_samp0 = _2489;
        2:
            f_samp0 = _2490;
        3:
            f_samp0 = _2491;
        4:
            f_samp0 = _2492;
        5:
            f_samp0 = _2493;
        6:
            f_samp0 = _2494;
        default:
            f_samp0 = _2495;
        endcase
    end
    assign _2485 = ~ _2479;
    assign _2486 = _2482 & _2485;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2482 <= _1685;
        else
            _2482 <= _2479;
    end
    assign _2483 = ~ _2482;
    assign _2475 = _565[7:7];
    assign _2474 = _565[6:6];
    assign _2473 = _565[5:5];
    assign _2472 = _565[4:4];
    assign _2471 = _565[3:3];
    assign _2470 = _565[2:2];
    assign _2469 = _565[1:1];
    assign _2468 = _565[0:0];
    assign _338 = host_lane0_clk_pin;
    always @* begin
        case (_338)
        0:
            _2476 = _2468;
        1:
            _2476 = _2469;
        2:
            _2476 = _2470;
        3:
            _2476 = _2471;
        4:
            _2476 = _2472;
        5:
            _2476 = _2473;
        6:
            _2476 = _2474;
        default:
            _2476 = _2475;
        endcase
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2479 <= _1685;
        else
            _2479 <= _2476;
    end
    assign _2484 = _2479 & _2483;
    assign _340 = host_lane0_clk_edge;
    assign _2487 = _340 ? _2486 : _2484;
    assign _2497 = _2304 ? f_samp0 : _2487;
    assign _2569 = g_ph_0 == _1811;
    assign _2566 = ~ _2443;
    assign _2565 = ~ _2437;
    assign _2567 = _2565 & _2566;
    assign _2570 = _2567 & _2569;
    assign _2571 = _2338 ? vdd : _2570;
    assign _2564 = ~ _2332;
    assign _2572 = _2564 & _2571;
    assign _2573 = _2305 ? _2497 : _2572;
    assign _6224 = ~ _2573;
    assign _6221 = _488 == _1855;
    assign _6218 = ~ _499;
    assign _6219 = _2302 & _6218;
    assign _6222 = _6219 & _6221;
    assign _6223 = _6222 & _2498;
    assign _6225 = _6223 & _6224;
    assign _6233 = _6225 ? _5966 : _6232;
    assign _6235 = _2898 ? _2845 : _6233;
    assign _6237 = _2553 ? _2845 : _6235;
    assign _6239 = _2545 ? _2845 : _6237;
    assign _6241 = _2883 ? _2845 : _6239;
    assign _341 = _6241;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _341;
    end
    assign _2896 = _2317 == f_lane0_out;
    assign _2897 = ~ _2896;
    assign _2890 = _488 == _1855;
    assign _2891 = ~ _2890;
    assign _2887 = ~ _494;
    assign _343 = host_lane0_readback;
    assign _2884 = ~ _499;
    assign _2885 = _2302 & _2884;
    assign _2886 = _2885 & _343;
    assign _2888 = _2886 & _2887;
    assign _2892 = _2888 & _2891;
    assign _2893 = _2892 & _2498;
    assign _2898 = _2893 & _2897;
    assign _4658 = _2898 | _2553;
    assign _4659 = _4658 | _2545;
    assign _4660 = _4659 | _2883;
    assign _6244 = _4660 ? _1685 : _6242;
    assign _344 = _6244;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_ck_slot_0 <= _1685;
        else
            g_ck_slot_0 <= _344;
    end
    assign _4663 = ~ _494;
    assign _346 = host_lane0_ck_en;
    assign _4661 = ~ _499;
    assign _4662 = _4661 & _346;
    assign _4664 = _4662 & _4663;
    assign _4666 = _4664 & _2302;
    assign _4670 = _4666 & g_ck_slot_0;
    assign _4671 = _4670 & _2498;
    assign f_strobe0 = _4671 & _4672;
    assign _6245 = f_strobe0 | f_strobe1;
    assign _347 = _6245;
    assign _6259 = f_strobes[6:0];
    assign _6260 = { _6259,
                     _347 };
    assign _6254 = f_lane_cmd == _3653;
    assign _6255 = _6254 & _433;
    assign _6256 = _6255 & _425;
    assign _6250 = f_lane_cmd == _2933;
    assign _6251 = _6250 & _499;
    assign _6252 = _6251 & _492;
    assign _6257 = _6252 | _6256;
    assign _6247 = f_lane_cmd == _2903;
    assign _6248 = _6247 | _533;
    assign _6258 = _6248 | _6257;
    assign _348 = _6258;
    assign _6262 = _348 ? _1863 : _6260;
    assign _349 = _6262;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_strobes <= _1863;
        else
            f_strobes <= _349;
    end
    assign _2134 = f_strobes[0:0];
    assign _351 = host_lane1_samp_dly;
    always @* begin
        case (_351)
        0:
            f_samp1 = _2134;
        1:
            f_samp1 = _2135;
        2:
            f_samp1 = _2136;
        3:
            f_samp1 = _2137;
        4:
            f_samp1 = _2138;
        5:
            f_samp1 = _2139;
        6:
            f_samp1 = _2140;
        default:
            f_samp1 = _2141;
        endcase
    end
    assign _2128 = ~ _2122;
    assign _2129 = _2125 & _2128;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2125 <= _1685;
        else
            _2125 <= _2122;
    end
    assign _2126 = ~ _2125;
    assign _2118 = _565[7:7];
    assign _2117 = _565[6:6];
    assign _2116 = _565[5:5];
    assign _2115 = _565[4:4];
    assign _2114 = _565[3:3];
    assign _2113 = _565[2:2];
    assign _2112 = _565[1:1];
    assign _2111 = _565[0:0];
    assign _353 = host_lane1_clk_pin;
    always @* begin
        case (_353)
        0:
            _2119 = _2111;
        1:
            _2119 = _2112;
        2:
            _2119 = _2113;
        3:
            _2119 = _2114;
        4:
            _2119 = _2115;
        5:
            _2119 = _2116;
        6:
            _2119 = _2117;
        default:
            _2119 = _2118;
        endcase
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2122 <= _1685;
        else
            _2122 <= _2119;
    end
    assign _2127 = _2122 & _2126;
    assign _355 = host_lane1_clk_edge;
    assign _2130 = _355 ? _2129 : _2127;
    assign _2143 = _1944 ? f_samp1 : _2130;
    assign _2215 = g_ph == _1811;
    assign _2212 = ~ _2086;
    assign _2211 = ~ _2080;
    assign _2213 = _2211 & _2212;
    assign _2216 = _2213 & _2215;
    assign _2217 = _1978 ? vdd : _2216;
    assign _2210 = ~ _1972;
    assign _2218 = _2210 & _2217;
    assign _2219 = _1945 ? _2143 : _2218;
    assign _2208 = ~ _433;
    assign _6521 = ~ _2292;
    assign _2773 = _417 & _433;
    assign _2774 = _2773 & f_pkt_wv1;
    assign _2290 = f_pkt_addr1 < _1925;
    assign _2291 = ~ _2290;
    assign _2285 = { gnd,
                     _2282 };
    assign _357 = host_pkt1_start;
    assign _2284 = { gnd,
                     _357 };
    assign f_pkt_addr1 = _2284 + _2285;
    assign _2287 = f_pkt_addr1[12:12];
    assign _2288 = ~ _2287;
    assign _359 = host_pkt1_len;
    assign _6275 = 12'b000000000001;
    assign _6276 = _2282 + _6275;
    assign _6273 = _2282 + _6275;
    assign _6271 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6274 = _6271 ? _6273 : _2282;
    assign _2276 = _2274 == _1854;
    assign f_pkt_wr1 = f_rmw_go & _2276;
    assign _6264 = f_pkt_wr1 ? _1685 : f_pkt_wv1;
    assign _6266 = f_pkt_acc1 ? _2845 : _6264;
    assign _6268 = f_spec_we ? _1685 : _6266;
    assign _360 = _6268;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pkt_wv1 <= _1685;
        else
            f_pkt_wv1 <= _360;
    end
    assign _2252 = ~ f_pkt_wv1;
    assign _2278 = _2252 | f_pkt_wr1;
    assign _2247 = _417 & _433;
    assign f_pkt_push1 = _2246 & _2247;
    assign _2279 = f_pkt_push1 & _2278;
    assign f_pkt_acc1 = _2279 & _2292;
    assign _6277 = f_pkt_acc1 ? _6276 : _6274;
    assign _6279 = _6270 ? _1870 : _6277;
    assign _361 = _6279;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2282 <= _1870;
        else
            _2282 <= _361;
    end
    assign _2283 = _2282 < _359;
    assign _2289 = _2283 & _2288;
    assign _2292 = _2289 & _2291;
    assign _2770 = ~ _2769;
    assign _2765 = ~ _2764;
    assign _2760 = _1975 | _1942;
    assign _6287 = _6270 ? _2845 : _2758;
    assign _6289 = _6285 ? _1685 : _6287;
    assign _362 = _6289;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2758 <= _1685;
        else
            _2758 <= _362;
    end
    assign _2754 = ~ _433;
    assign _2755 = _417 & _2754;
    assign _2759 = _2755 & _2758;
    assign _2761 = _2759 & _2760;
    assign _2766 = _2761 & _2765;
    assign _2771 = _2766 & _2770;
    assign f_pkt_tx_req1 = _2771 & _2292;
    assign _2775 = f_pkt_tx_req1 | _2774;
    assign _6313 = f_pkt_wr0 ? _1685 : f_pkt_wv0;
    assign _1921 = 7'b1000000;
    assign _6293 = _1921 < _364;
    assign _364 = host_spec_locs;
    assign _6291 = _364 == _1850;
    assign _6294 = _6291 | _6293;
    assign _6296 = _6294 ? _1921 : _364;
    assign _6297 = f_spec_we ? _6296 : _1923;
    assign _365 = _6297;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1923 <= _1921;
        else
            _1923 <= _365;
    end
    assign _1925 = { _1923,
                     _712 };
    assign _2622 = f_pkt_addr0 < _1925;
    assign _2623 = ~ _2622;
    assign _2617 = { gnd,
                     _2614 };
    assign _367 = host_pkt0_start;
    assign _2616 = { gnd,
                     _367 };
    assign f_pkt_addr0 = _2616 + _2617;
    assign _2619 = f_pkt_addr0[12:12];
    assign _2620 = ~ _2619;
    assign _369 = host_pkt0_len;
    assign _6303 = _2614 + _6275;
    assign _6300 = _2614 + _6275;
    assign _6298 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6301 = _6298 ? _6300 : _2614;
    assign _6304 = f_pkt_acc0 ? _6303 : _6301;
    assign _6306 = _6009 ? _1870 : _6304;
    assign _370 = _6306;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2614 <= _1870;
        else
            _2614 <= _370;
    end
    assign _2615 = _2614 < _369;
    assign _2621 = _2615 & _2620;
    assign _2624 = _2621 & _2623;
    assign _6309 = f_pkt_g1 ? _1854 : _1855;
    assign _6311 = f_pkt_g0 ? _3367 : _6309;
    assign _371 = _6311;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2274 <= _3367;
        else
            _2274 <= _371;
    end
    assign _2608 = _2274 == _3367;
    assign _2270 = ~ _2269;
    assign f_rmw_go = _2255 & _2270;
    assign f_pkt_wr0 = f_rmw_go & _2608;
    assign _2606 = ~ f_pkt_wv0;
    assign _2610 = _2606 | f_pkt_wr0;
    assign _2601 = _501 & _499;
    assign f_pkt_push0 = _2600 & _2601;
    assign _2611 = f_pkt_push0 & _2610;
    assign f_pkt_acc0 = _2611 & _2624;
    assign _6315 = f_pkt_acc0 ? _2845 : _6313;
    assign _6317 = f_spec_we ? _1685 : _6315;
    assign _372 = _6317;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pkt_wv0 <= _1685;
        else
            f_pkt_wv0 <= _372;
    end
    assign _2747 = _501 & _499;
    assign _2748 = _2747 & f_pkt_wv0;
    assign _2751 = f_pkt_tx_req0 | _2748;
    assign _2752 = ~ _2751;
    assign _2753 = _2727 & _2752;
    assign f_pkt_g1 = _2753 & _2775;
    assign _6318 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6320 = _6270 ? _1685 : _6318;
    assign _6322 = _6285 ? _1685 : _6320;
    assign _373 = _6322;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2769 <= _1685;
        else
            _2769 <= _373;
    end
    assign _6514 = _2769 ? _2845 : _2764;
    assign _374 = _2764;
    assign _3578 = ~ _374;
    assign _3576 = ~ _433;
    assign _3577 = _417 & _3576;
    assign _3579 = _3577 ? _3578 : f_tx_empty;
    assign _3599 = ~ _3579;
    assign _6330 = g_bitpos + _2933;
    assign _6331 = _2183 ? _6330 : _6328;
    assign _6332 = _2174 ? _6331 : _6328;
    assign _6333 = _2154 ? _6332 : _6328;
    assign _6334 = _2991 ? _6328 : _6333;
    assign _6324 = g_bitpos + _2933;
    assign _6325 = g_data_left ? _6324 : g_bitpos;
    assign _6326 = _2153 ? g_bitpos : _6325;
    assign _6327 = _2228 ? _6326 : g_bitpos;
    assign _6328 = _2220 ? _6327 : g_bitpos;
    assign _6335 = _2145 ? _6334 : _6328;
    assign _6337 = _2191 ? _1693 : _6335;
    assign _375 = _6337;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_bitpos <= _1693;
        else
            g_bitpos <= _375;
    end
    assign _3573 = g_bitpos == _1693;
    assign _6353 = _6352 ? _6350 : g_lim;
    assign _6354 = g_len_cap ? _6353 : g_lim;
    assign _376 = _6354;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_lim <= _1863;
        else
            g_lim <= _376;
    end
    assign _2171 = { _1863,
                     g_lim };
    assign _378 = host_lane1_frame_bits;
    assign _6345 = g_sr[3:0];
    assign _380 = host_lane1_len_max;
    assign _6346 = _380 < _6345;
    assign _6347 = _6346 ? _380 : _6345;
    assign _6349 = { _1685,
                     _6347,
                     _1693 };
    assign _382 = host_lane1_skip;
    assign _6343 = { _3367,
                     _382 };
    assign _6350 = _6343 + _6349;
    assign _6351 = { _1863,
                     _6350 };
    assign _6352 = _6351 < _378;
    assign _6375 = _6352 ? _2845 : g_len_known;
    assign _384 = host_lane1_len_pos;
    assign _6361 = g_cnt[5:0];
    assign _6362 = _6361 == _384;
    assign _6357 = g_cnt[15:6];
    assign _6359 = _6357 == _1697;
    assign _6355 = ~ _410;
    assign _386 = host_lane1_len_en;
    assign _6356 = _386 & _6355;
    assign _6360 = _6356 & _6359;
    assign _6363 = _6360 & _6362;
    assign _6365 = _6363 ? _2845 : g_len_cap;
    assign _6366 = _2174 ? _6365 : g_len_cap;
    assign _6367 = _2154 ? _6366 : g_len_cap;
    assign _6368 = _2991 ? g_len_cap : _6367;
    assign _6369 = _2145 ? _6368 : g_len_cap;
    assign _6371 = g_len_cap ? _1685 : _6369;
    assign _6373 = _2191 ? _1685 : _6371;
    assign _387 = _6373;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_len_cap <= _1685;
        else
            g_len_cap <= _387;
    end
    assign _6376 = g_len_cap ? _6375 : g_len_known;
    assign _6378 = _2191 ? _1685 : _6376;
    assign _388 = _6378;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_len_known <= _1685;
        else
            g_len_known <= _388;
    end
    assign _2172 = g_len_known ? _2171 : _378;
    assign _6503 = g_cnt + _7111;
    assign _6504 = _2174 ? _6503 : _6501;
    assign _6505 = _2154 ? _6504 : _6501;
    assign _6506 = _2991 ? _6501 : _6505;
    assign _6497 = g_cnt + _7111;
    assign _6498 = g_data_left ? _6497 : g_cnt;
    assign _6499 = _2153 ? g_cnt : _6498;
    assign _390 = host_lane1_crc_width;
    assign _6488 = g_left - _5445;
    assign _5420 = ~ g_data_left;
    assign _392 = host_lane1_align;
    assign _6477 = _433 & _392;
    assign _394 = host_lane1_sync_mask;
    assign _396 = host_lane1_sync;
    assign _6380 = _427 == _1854;
    assign _6381 = _6380 ? _1957 : g_prev;
    assign _6382 = _2145 ? _6381 : g_prev;
    assign _6384 = _2191 ? _2845 : _6382;
    assign _397 = _6384;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_prev <= vdd;
        else
            g_prev <= _397;
    end
    assign _2981 = _1957 == g_prev;
    assign _6386 = _6385 ? _1957 : _2977;
    assign _6387 = _2145 ? _2977 : _6386;
    assign _398 = _6387;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2977 <= _1685;
        else
            _2977 <= _398;
    end
    assign _2973 = ~ _2060;
    assign _2059 = ~ g_slip;
    assign _2054 = _2051[17:0];
    assign _2050 = 19'b0000000000000000000;
    assign _2048 = _1985 + _1987;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2051 <= _2050;
        else
            _2051 <= _2048;
    end
    assign _2052 = _2051[18:18];
    assign _2053 = ~ _2052;
    assign _2055 = { _2053,
                     _2054 };
    assign _2046 = _2038[17:0];
    assign _2044 = _2038[18:18];
    assign _2045 = ~ _2044;
    assign _2047 = { _2045,
                     _2046 };
    assign _2056 = _2047 < _2055;
    assign _2041 = _2038[17:0];
    assign _2036 = ~ _2016;
    assign _2035 = ~ _2034;
    assign _2037 = _2035 & _2036;
    assign _2031 = { gnd,
                     g_ph };
    assign _2024 = g_ph == _1811;
    assign _2025 = { _2024,
                     _2024 };
    assign _2026 = { _2025,
                     _2025 };
    assign _2027 = { _2026,
                     _2026 };
    assign _2028 = { _2027,
                     _2027 };
    assign _2029 = { _2028,
                     _2024 };
    assign _2022 = { gnd,
                     _2021 };
    assign _2030 = _2022 | _2029;
    assign _2015 = ~ _2014;
    assign _6456 = ~ g_hoff;
    assign _6453 = _1975 & _1964;
    assign _6454 = _6453 & _1966;
    assign _6455 = _6454 ? _2014 : g_hoff;
    assign _2082 = _2066 < g_ph;
    assign _2083 = ~ _2082;
    assign _2021 = g_ph - _7111;
    assign _6438 = g_ph + _7111;
    assign _6439 = _2086 ? _6438 : g_ph;
    assign _6440 = _2080 ? _2021 : _6439;
    assign _6442 = _1978 ? _1811 : _6440;
    assign _6443 = _1972 ? _2066 : _6442;
    assign _6445 = _6443 + _7111;
    assign _6421 = _6417 == _1766;
    assign _6413 = { gnd,
                     _406 };
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6416 <= _1766;
        else
            _6416 <= _6413;
    end
    assign _6408 = 17'b00000000000000001;
    assign _6407 = { gnd,
                     _406 };
    assign _6409 = _6407 - _6408;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6412 <= _1766;
        else
            _6412 <= _6409;
    end
    assign _400 = host_lane1_div_frac;
    assign _6425 = { gnd,
                     _400 };
    assign _6427 = _6426[7:0];
    assign _6428 = _6423 ? _6427 : _6396;
    assign _6429 = _6393 ? _6428 : _6396;
    assign _6431 = _2191 ? _1863 : _6429;
    assign _401 = _6431;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6396 <= _1863;
        else
            _6396 <= _401;
    end
    assign _6424 = { gnd,
                     _6396 };
    assign _6426 = _6424 + _6425;
    assign _6432 = _6426[8:8];
    assign _6433 = _6423 ? _6432 : g_extra;
    assign _6434 = _6393 ? _6433 : g_extra;
    assign _6436 = _2191 ? _1685 : _6434;
    assign _402 = _6436;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_extra <= _1685;
        else
            g_extra <= _402;
    end
    assign _6417 = g_extra ? _6416 : _6412;
    assign _6403 = { gnd,
                     g_ph };
    assign _6418 = _6403 == _6417;
    assign _2085 = _2060 & _2084;
    assign _2086 = _2085 & g_hoff;
    assign _6401 = ~ _2086;
    assign _2079 = ~ g_hoff;
    assign _2078 = _2060 & _2077;
    assign _2080 = _2078 & _2079;
    assign _6400 = ~ _2080;
    assign _6402 = _6400 & _6401;
    assign _6419 = _6402 & _6418;
    assign _1976 = ~ _1966;
    assign _1977 = _1975 | _1976;
    assign _1978 = _1964 & _1977;
    assign _6422 = _1978 ? _6421 : _6419;
    assign _6398 = ~ _1972;
    assign _6397 = ~ _1945;
    assign _6399 = _6397 & _6398;
    assign _6423 = _6399 & _6422;
    assign _6447 = _6423 ? _1811 : _6445;
    assign _6392 = ~ _1945;
    assign _6389 = _1975 & _1964;
    assign _6388 = _1942 | _1156;
    assign _6390 = _6388 | _6389;
    assign _6391 = _6390 | _2206;
    assign _6393 = _6391 & _6392;
    assign _6448 = _6393 ? _6447 : g_ph;
    assign _6450 = _2191 ? _1811 : _6448;
    assign _403 = _6450;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_ph <= _1811;
        else
            g_ph <= _403;
    end
    assign _2081 = g_ph < _2066;
    assign _2009 = _2001[7:7];
    assign _2008 = _2001[6:6];
    assign _2007 = _2001[5:5];
    assign _2006 = _2001[4:4];
    assign _2005 = _2001[3:3];
    assign _2004 = _2001[2:2];
    assign _2003 = _2001[1:1];
    assign _2002 = _2001[0:0];
    always @* begin
        case (_423)
        0:
            _2010 = _2002;
        1:
            _2010 = _2003;
        2:
            _2010 = _2004;
        3:
            _2010 = _2005;
        4:
            _2010 = _2006;
        5:
            _2010 = _2007;
        6:
            _2010 = _2008;
        default:
            _2010 = _2009;
        endcase
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2013 <= _1685;
        else
            _2013 <= _2010;
    end
    assign _2014 = _2013 == _1957;
    assign _2033 = ~ g_hoff;
    assign _2034 = _2033 & _2014;
    assign _2084 = _2034 ? _2083 : _2081;
    assign _2075 = _2038[17:0];
    assign _2073 = _2038[18:18];
    assign _2074 = ~ _2073;
    assign _2076 = { _2074,
                     _2075 };
    assign _2071 = _2068[17:0];
    assign _2062 = _406[15:1];
    assign _2063 = { _1685,
                     _2062 };
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2066 <= _1811;
        else
            _2066 <= _2063;
    end
    assign _2068 = { gnd,
                     _2066,
                     _1854 };
    assign _2069 = _2068[18:18];
    assign _2070 = ~ _2069;
    assign _2072 = { _2070,
                     _2071 };
    assign _2077 = _2072 < _2076;
    assign _6451 = _2077 | _2084;
    assign _6452 = _2060 & _6451;
    assign _6457 = _6452 ? _6456 : _6455;
    assign _6458 = _1972 ? _2014 : _6457;
    assign _6460 = _2191 ? _1685 : _6458;
    assign _404 = _6460;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_hoff <= _1685;
        else
            g_hoff <= _404;
    end
    assign _2016 = g_hoff & _2015;
    assign _2032 = _2016 ? _2031 : _2030;
    assign _2038 = { _2032,
                     _2037,
                     vdd };
    assign _2039 = _2038[18:18];
    assign _2040 = ~ _2039;
    assign _2042 = { _2040,
                     _2041 };
    assign _1994 = _1991[17:0];
    assign _1987 = { _1693,
                     _406 };
    assign _406 = host_lane1_div_int;
    assign _1983 = _406[15:1];
    assign _1985 = { _3367,
                     _1983,
                     _3367 };
    assign _1988 = _1985 - _1987;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1991 <= _2050;
        else
            _1991 <= _1988;
    end
    assign _1992 = _1991[18:18];
    assign _1993 = ~ _1992;
    assign _1995 = { _1993,
                     _1994 };
    assign _2043 = _1995 < _2042;
    assign _2057 = _2043 & _2056;
    assign _1156 = g_mode == _3288;
    assign _1980 = _1942 | _1156;
    assign _1979 = _1964 & _1966;
    assign _1981 = _1979 & _1980;
    assign _2058 = _1981 & _2057;
    assign _2060 = _2058 & _2059;
    assign _6385 = _2060 | _1972;
    assign _6462 = _6385 ? _2845 : _2971;
    assign _6464 = _2145 ? _1685 : _6462;
    assign _6466 = _2191 ? _1685 : _6464;
    assign _407 = _6466;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2971 <= _1685;
        else
            _2971 <= _407;
    end
    assign _2967 = ~ _1945;
    assign _2968 = _1966 & _2967;
    assign _2972 = _2968 & _2971;
    assign _2974 = _2972 & _2973;
    assign _2978 = _2974 ? _2977 : _1957;
    assign _2966 = _427 == _1854;
    assign _2982 = _2966 ? _2981 : _2978;
    assign _6467 = _2154 ? _5396 : g_sr;
    assign _6468 = _2991 ? g_sr : _6467;
    assign _6469 = _2145 ? _6468 : g_sr;
    assign _6471 = _2191 ? _1811 : _6469;
    assign _408 = _6471;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_sr <= _1811;
        else
            g_sr <= _408;
    end
    assign _5395 = g_sr[14:0];
    assign _5396 = { _5395,
                     _2982 };
    assign _5397 = _5396 ^ _396;
    assign _5398 = _5397 & _394;
    assign _5400 = _5398 == _1811;
    assign _410 = host_lane1_crc_resid;
    assign _5390 = ~ _410;
    assign _5391 = _5390 | g_hunt;
    assign _5401 = _5391 & _5400;
    assign _6473 = _5401 ? _1685 : g_hunt;
    assign _6474 = _2154 ? _6473 : g_hunt;
    assign _6475 = _2991 ? g_hunt : _6474;
    assign _6476 = _2145 ? _6475 : g_hunt;
    assign _6478 = _2191 ? _6477 : _6476;
    assign _411 = _6478;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_hunt <= _1685;
        else
            g_hunt <= _411;
    end
    assign _5418 = ~ g_hunt;
    assign _5417 = _2145 & _2154;
    assign _5419 = _5417 & _5418;
    assign _5421 = _5419 & _5420;
    assign _5422 = _5421 & _2227;
    assign _6489 = _5422 ? _6488 : _6486;
    assign _2154 = ~ _2153;
    assign _6490 = _2154 ? _6489 : _6486;
    assign _6491 = _2991 ? _6486 : _6490;
    assign _6482 = g_left - _5445;
    assign _6483 = g_data_left ? g_left : _6482;
    assign _6484 = _2153 ? g_left : _6483;
    assign _6485 = _2228 ? _6484 : g_left;
    assign _6486 = _2220 ? _6485 : g_left;
    assign _6492 = _2145 ? _6491 : _6486;
    assign _6493 = _6480 ? _390 : _6492;
    assign _6495 = _2191 ? _712 : _6493;
    assign _412 = _6495;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_left <= _712;
        else
            g_left <= _412;
    end
    assign _2226 = g_left == _712;
    assign _2227 = ~ _2226;
    assign _2221 = _2153 | g_data_left;
    assign _2228 = _2221 | _2227;
    assign _6500 = _2228 ? _6499 : g_cnt;
    assign _6501 = _2220 ? _6500 : g_cnt;
    assign _6507 = _2145 ? _6506 : _6501;
    assign _6509 = _2191 ? _1811 : _6507;
    assign _413 = _6509;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_cnt <= _1811;
        else
            g_cnt <= _413;
    end
    assign g_data_left = g_cnt < _2172;
    assign _3570 = ~ _2153;
    assign _3571 = _3570 & g_data_left;
    assign _3574 = _3571 & _3573;
    assign _3598 = _2220 & _3574;
    assign _3600 = _3598 & _3599;
    assign _6510 = ~ _433;
    assign _6511 = _417 & _6510;
    assign _6512 = _6511 & _3600;
    assign _6516 = _6512 ? _1685 : _6514;
    assign _6270 = f_lane_cmd == _3653;
    assign _6518 = _6270 ? _1685 : _6516;
    assign _6283 = f_lane_cmd == _2903;
    assign _6281 = f_lane_cmd == _3652;
    assign _6284 = _6281 | _6283;
    assign _6285 = _6284 | _533;
    assign _6520 = _6285 ? _1685 : _6518;
    assign _414 = _6520;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2764 <= _1685;
        else
            _2764 <= _414;
    end
    assign _6522 = _2764 | _6521;
    assign _415 = _6522;
    assign _2203 = ~ _433;
    assign _417 = host_pkt1_en;
    assign _2204 = _417 & _2203;
    assign _1975 = g_mode == _1854;
    assign _2205 = _1975 & _2204;
    assign _2206 = _2205 & _415;
    assign _2207 = _1942 | _2206;
    assign _2209 = _2207 & _2208;
    assign _2220 = _2209 & _2219;
    assign _6540 = _2220 ? _6539 : g_run;
    assign _6558 = _2145 ? _6557 : _6540;
    assign _6560 = _2191 ? _1693 : _6558;
    assign _418 = _6560;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_run <= _1693;
        else
            g_run <= _418;
    end
    assign _2152 = g_run == _262;
    assign _420 = host_lane1_stuff;
    assign _2147 = _420 == _3367;
    assign _2148 = ~ _2147;
    assign _2153 = _2148 & _2152;
    assign _2991 = _2153 & _2990;
    assign _6573 = _2991 ? _6562 : _6572;
    assign _6562 = _1972 ? _1685 : g_slip;
    assign _6574 = _2145 ? _6573 : _6562;
    assign _6576 = _2191 ? _1685 : _6574;
    assign _421 = _6576;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_slip <= _1685;
        else
            g_slip <= _421;
    end
    assign _1966 = _427 == _1855;
    assign _1963 = ~ _1945;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1960 <= _1685;
        else
            _1960 <= _1957;
    end
    assign _1953 = _565[7:7];
    assign _1952 = _565[6:6];
    assign _1951 = _565[5:5];
    assign _1950 = _565[4:4];
    assign _1949 = _565[3:3];
    assign _1948 = _565[2:2];
    assign _1947 = _565[1:1];
    assign _1946 = _565[0:0];
    assign _423 = host_lane1_data_pin;
    always @* begin
        case (_423)
        0:
            _1954 = _1946;
        1:
            _1954 = _1947;
        2:
            _1954 = _1948;
        3:
            _1954 = _1949;
        4:
            _1954 = _1950;
        5:
            _1954 = _1951;
        6:
            _1954 = _1952;
        default:
            _1954 = _1953;
        endcase
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _1957 <= _1685;
        else
            _1957 <= _1954;
    end
    assign _1961 = _1957 ^ _1960;
    assign _1962 = _433 & _1961;
    assign _1964 = _1962 & _1963;
    assign _1967 = _1964 & _1966;
    assign _1968 = _1967 & _1942;
    assign _1972 = _1968 & g_slip;
    assign _1973 = ~ _1972;
    assign _2110 = _1973 & _2109;
    assign _425 = host_lane1_samp_lane;
    assign _1944 = _433 & _425;
    assign _1945 = _429 | _1944;
    assign _2144 = _1945 ? _2143 : _2110;
    assign _427 = host_lane1_code;
    assign _2949 = _427 == _1855;
    assign _2950 = ~ _2949;
    assign _429 = host_lane1_clk_pin_en;
    assign _2946 = ~ _429;
    assign _431 = host_lane1_readback;
    assign _433 = host_lane1_dir;
    assign _2943 = ~ _433;
    assign _2944 = _1942 & _2943;
    assign _2945 = _2944 & _431;
    assign _2947 = _2945 & _2946;
    assign _2951 = _2947 & _2950;
    assign _2952 = _2951 & _2144;
    assign _2957 = _2952 & _2956;
    assign _6586 = _2957 ? _3367 : _6584;
    assign _6640 = _2145 ? _6639 : _6586;
    assign _2199 = f_lane_cmd == _3652;
    assign _6642 = _2199 ? _3367 : _6640;
    assign _6480 = f_lane_cmd == _3651;
    assign _6649 = _6480 ? _6648 : _6642;
    assign _2191 = f_lane_cmd == _3653;
    assign _6656 = _2191 ? _6655 : _6649;
    assign _2941 = f_lane_cmd == _2903;
    assign _2942 = _2941 | _533;
    assign _6658 = _2942 ? _3367 : _6656;
    assign _434 = _6658;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_mode <= _3367;
        else
            g_mode <= _434;
    end
    assign _1942 = g_mode == _1855;
    assign _1943 = _1942 & _433;
    assign _2145 = _1943 & _2144;
    assign _2155 = _2145 & _2154;
    assign _2160 = _2155 & _2159;
    assign _2174 = _2160 & g_data_left;
    assign _2183 = _2174 & _2182;
    assign g_rx_push = _2183 & _2188;
    assign _2194 = g_rx_push & _2193;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_push_r <= _1685;
        else
            g_push_r <= _2194;
    end
    assign _2246 = g_push_r | _2245;
    assign _3039 = _2246 & _3038;
    assign _6022 = ~ _3036;
    assign _6023 = _6022 & _3039;
    assign _6660 = _6023 ? _2845 : _3036;
    assign _6663 = _3043 ? _6662 : _6660;
    assign _435 = _6663;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _3036 <= _1685;
        else
            _3036 <= _435;
    end
    assign _3042 = _3036 | _3039;
    assign _3041 = ~ _3004;
    assign _3043 = _3041 & _3042;
    assign _3002 = _501 & _499;
    assign _3003 = ~ _3002;
    assign _2595 = ~ g_rx_push_0;
    assign _2589 = g_bitpos_0 + _2933;
    assign _2584 = ~ _2507;
    assign g_tx_bit_0 = _2574 & _2582;
    assign _2585 = g_tx_bit_0 & _2584;
    assign _2586 = _2585 & g_data_left_0;
    assign _2587 = _2537 | _2586;
    assign _2590 = _2587 ? _2589 : g_bitpos_0;
    assign _2592 = _2590 == _1693;
    assign _2593 = ~ _2592;
    assign _2555 = ~ _457;
    assign _2554 = _2553 & _499;
    assign _2556 = _2554 & _2555;
    assign _2594 = _2556 & _2593;
    assign _2596 = _2594 & _2595;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2599 <= _1685;
        else
            _2599 <= _2596;
    end
    assign _2546 = _2545 & _457;
    assign _2547 = ~ _2546;
    assign _2542 = g_bitpos_0 == _3651;
    assign g_rx_push_0 = _2537 & _2542;
    assign _2548 = g_rx_push_0 & _2547;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_push_r_0 <= _1685;
        else
            g_push_r_0 <= _2548;
    end
    assign _2600 = g_push_r_0 | _2599;
    assign _3004 = _2600 & _3003;
    assign _5664 = _3004 | _3043;
    assign _437 = host_rx_to_tx;
    assign _5665 = _437 & _5664;
    assign _438 = _5665;
    assign _4980 = _438 | _4979;
    assign _4982 = _4980 & _4981;
    assign _6664 = _4982 ^ _6155;
    assign _6670 = _6664 ? _6669 : _439;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6673 <= _712;
        else
            _6673 <= _6670;
    end
    assign _439 = _6673;
    assign f_tx_empty = _439 == _712;
    assign _3565 = ~ _499;
    assign _3566 = _501 & _3565;
    assign _3568 = _3566 ? _3567 : f_tx_empty;
    assign _3592 = ~ _3568;
    assign _6681 = g_bitpos_0 + _2933;
    assign _2533 = g_cnt_0[5:0];
    assign _2534 = _2533 < _447;
    assign _2535 = ~ _2534;
    assign _2529 = g_cnt_0[15:6];
    assign _2531 = _2529 == _1697;
    assign _2532 = ~ _2531;
    assign _2536 = _2532 | _2535;
    assign _2537 = _2528 & _2536;
    assign _6682 = _2537 ? _6681 : _6679;
    assign _6683 = _2528 ? _6682 : _6679;
    assign _6684 = _2508 ? _6683 : _6679;
    assign _6685 = _2932 ? _6679 : _6684;
    assign _6675 = g_bitpos_0 + _2933;
    assign _6676 = g_data_left_0 ? _6675 : g_bitpos_0;
    assign _6677 = _2507 ? g_bitpos_0 : _6676;
    assign _6678 = _2582 ? _6677 : g_bitpos_0;
    assign _6679 = _2574 ? _6678 : g_bitpos_0;
    assign _6686 = _2499 ? _6685 : _6679;
    assign _6688 = _2545 ? _1693 : _6686;
    assign _440 = _6688;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_bitpos_0 <= _1693;
        else
            g_bitpos_0 <= _440;
    end
    assign _3562 = g_bitpos_0 == _1693;
    assign _6704 = _6703 ? _6701 : g_lim_0;
    assign _6705 = g_len_cap_0 ? _6704 : g_lim_0;
    assign _441 = _6705;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_lim_0 <= _1863;
        else
            g_lim_0 <= _441;
    end
    assign _2525 = { _1863,
                     g_lim_0 };
    assign _443 = host_lane0_frame_bits;
    assign _6696 = g_sr_0[3:0];
    assign _445 = host_lane0_len_max;
    assign _6697 = _445 < _6696;
    assign _6698 = _6697 ? _445 : _6696;
    assign _6700 = { _1685,
                     _6698,
                     _1693 };
    assign _447 = host_lane0_skip;
    assign _6694 = { _3367,
                     _447 };
    assign _6701 = _6694 + _6700;
    assign _6702 = { _1863,
                     _6701 };
    assign _6703 = _6702 < _443;
    assign _6726 = _6703 ? _2845 : g_len_known_0;
    assign _449 = host_lane0_len_pos;
    assign _6712 = g_cnt_0[5:0];
    assign _6713 = _6712 == _449;
    assign _6708 = g_cnt_0[15:6];
    assign _6710 = _6708 == _1697;
    assign _6706 = ~ _477;
    assign _451 = host_lane0_len_en;
    assign _6707 = _451 & _6706;
    assign _6711 = _6707 & _6710;
    assign _6714 = _6711 & _6713;
    assign _6716 = _6714 ? _2845 : g_len_cap_0;
    assign _6717 = _2528 ? _6716 : g_len_cap_0;
    assign _6718 = _2508 ? _6717 : g_len_cap_0;
    assign _6719 = _2932 ? g_len_cap_0 : _6718;
    assign _6720 = _2499 ? _6719 : g_len_cap_0;
    assign _6722 = g_len_cap_0 ? _1685 : _6720;
    assign _6724 = _2545 ? _1685 : _6722;
    assign _452 = _6724;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_len_cap_0 <= _1685;
        else
            g_len_cap_0 <= _452;
    end
    assign _6727 = g_len_cap_0 ? _6726 : g_len_known_0;
    assign _6729 = _2545 ? _1685 : _6727;
    assign _453 = _6729;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_len_known_0 <= _1685;
        else
            g_len_known_0 <= _453;
    end
    assign _2526 = g_len_known_0 ? _2525 : _443;
    assign _6854 = g_cnt_0 + _7111;
    assign _2513 = ~ g_hunt_0;
    assign _2509 = _2499 & _2508;
    assign _2514 = _2509 & _2513;
    assign _2528 = _2514 & g_data_left_0;
    assign _6855 = _2528 ? _6854 : _6852;
    assign _6856 = _2508 ? _6855 : _6852;
    assign _6857 = _2932 ? _6852 : _6856;
    assign _6848 = g_cnt_0 + _7111;
    assign _6849 = g_data_left_0 ? _6848 : g_cnt_0;
    assign _6850 = _2507 ? g_cnt_0 : _6849;
    assign _455 = host_lane0_crc_width;
    assign _6839 = g_left_0 - _5445;
    assign _5502 = ~ g_data_left_0;
    assign _457 = host_lane0_align;
    assign _6828 = _499 & _457;
    assign _459 = host_lane0_sync_mask;
    assign _461 = host_lane0_sync;
    assign _6731 = _488 == _1854;
    assign _6732 = _6731 ? _2317 : g_prev_0;
    assign _6733 = _2499 ? _6732 : g_prev_0;
    assign _6735 = _2545 ? _2845 : _6733;
    assign _462 = _6735;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _462;
    end
    assign _2922 = _2317 == g_prev_0;
    assign _6737 = _6736 ? _2317 : _2918;
    assign _6738 = _2499 ? _2918 : _6737;
    assign _463 = _6738;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2918 <= _1685;
        else
            _2918 <= _463;
    end
    assign _2914 = ~ _2417;
    assign _2416 = ~ g_slip_0;
    assign _2411 = _2408[17:0];
    assign _2405 = _2345 + _2347;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2408 <= _2050;
        else
            _2408 <= _2405;
    end
    assign _2409 = _2408[18:18];
    assign _2410 = ~ _2409;
    assign _2412 = { _2410,
                     _2411 };
    assign _2403 = _2395[17:0];
    assign _2401 = _2395[18:18];
    assign _2402 = ~ _2401;
    assign _2404 = { _2402,
                     _2403 };
    assign _2413 = _2404 < _2412;
    assign _2398 = _2395[17:0];
    assign _2393 = ~ _2373;
    assign _2392 = ~ _2391;
    assign _2394 = _2392 & _2393;
    assign _2388 = { gnd,
                     g_ph_0 };
    assign _2381 = g_ph_0 == _1811;
    assign _2382 = { _2381,
                     _2381 };
    assign _2383 = { _2382,
                     _2382 };
    assign _2384 = { _2383,
                     _2383 };
    assign _2385 = { _2384,
                     _2384 };
    assign _2386 = { _2385,
                     _2381 };
    assign _2379 = { gnd,
                     _2378 };
    assign _2387 = _2379 | _2386;
    assign _2372 = ~ _2371;
    assign _6807 = ~ g_hoff_0;
    assign _6804 = _2335 & _2324;
    assign _6805 = _6804 & _2326;
    assign _6806 = _6805 ? _2371 : g_hoff_0;
    assign _2439 = _2423 < g_ph_0;
    assign _2440 = ~ _2439;
    assign _2378 = g_ph_0 - _7111;
    assign _6789 = g_ph_0 + _7111;
    assign _6790 = _2443 ? _6789 : g_ph_0;
    assign _6791 = _2437 ? _2378 : _6790;
    assign _6793 = _2338 ? _1811 : _6791;
    assign _6794 = _2332 ? _2423 : _6793;
    assign _6796 = _6794 + _7111;
    assign _6772 = _6768 == _1766;
    assign _6764 = { gnd,
                     _473 };
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6767 <= _1766;
        else
            _6767 <= _6764;
    end
    assign _6758 = { gnd,
                     _473 };
    assign _6760 = _6758 - _6408;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6763 <= _1766;
        else
            _6763 <= _6760;
    end
    assign _465 = host_lane0_div_frac;
    assign _6776 = { gnd,
                     _465 };
    assign _6778 = _6777[7:0];
    assign _6779 = _6774 ? _6778 : _6747;
    assign _6780 = _6744 ? _6779 : _6747;
    assign _6782 = _2545 ? _1863 : _6780;
    assign _466 = _6782;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _6747 <= _1863;
        else
            _6747 <= _466;
    end
    assign _6775 = { gnd,
                     _6747 };
    assign _6777 = _6775 + _6776;
    assign _6783 = _6777[8:8];
    assign _6784 = _6774 ? _6783 : g_extra_0;
    assign _6785 = _6744 ? _6784 : g_extra_0;
    assign _6787 = _2545 ? _1685 : _6785;
    assign _467 = _6787;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_extra_0 <= _1685;
        else
            g_extra_0 <= _467;
    end
    assign _6768 = g_extra_0 ? _6767 : _6763;
    assign _6754 = { gnd,
                     g_ph_0 };
    assign _6769 = _6754 == _6768;
    assign _2442 = _2417 & _2441;
    assign _2443 = _2442 & g_hoff_0;
    assign _6752 = ~ _2443;
    assign _2436 = ~ g_hoff_0;
    assign _2435 = _2417 & _2434;
    assign _2437 = _2435 & _2436;
    assign _6751 = ~ _2437;
    assign _6753 = _6751 & _6752;
    assign _6770 = _6753 & _6769;
    assign _2336 = ~ _2326;
    assign _2337 = _2335 | _2336;
    assign _2338 = _2324 & _2337;
    assign _6773 = _2338 ? _6772 : _6770;
    assign _6749 = ~ _2332;
    assign _6748 = ~ _2305;
    assign _6750 = _6748 & _6749;
    assign _6774 = _6750 & _6773;
    assign _6798 = _6774 ? _1811 : _6796;
    assign _6743 = ~ _2305;
    assign _6740 = _2335 & _2324;
    assign _6739 = _2302 | _1142;
    assign _6741 = _6739 | _6740;
    assign _6742 = _6741 | _2560;
    assign _6744 = _6742 & _6743;
    assign _6799 = _6744 ? _6798 : g_ph_0;
    assign _6801 = _2545 ? _1811 : _6799;
    assign _468 = _6801;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_ph_0 <= _1811;
        else
            g_ph_0 <= _468;
    end
    assign _2438 = g_ph_0 < _2423;
    assign _2366 = _2001[7:7];
    assign _2365 = _2001[6:6];
    assign _2364 = _2001[5:5];
    assign _2363 = _2001[4:4];
    assign _2362 = _2001[3:3];
    assign _2361 = _2001[2:2];
    assign _2360 = _2001[1:1];
    assign _470 = pins_hn;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2001 <= _1863;
        else
            _2001 <= _470;
    end
    assign _2359 = _2001[0:0];
    always @* begin
        case (_490)
        0:
            _2367 = _2359;
        1:
            _2367 = _2360;
        2:
            _2367 = _2361;
        3:
            _2367 = _2362;
        4:
            _2367 = _2363;
        5:
            _2367 = _2364;
        6:
            _2367 = _2365;
        default:
            _2367 = _2366;
        endcase
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2370 <= _1685;
        else
            _2370 <= _2367;
    end
    assign _2371 = _2370 == _2317;
    assign _2390 = ~ g_hoff_0;
    assign _2391 = _2390 & _2371;
    assign _2441 = _2391 ? _2440 : _2438;
    assign _2432 = _2395[17:0];
    assign _2430 = _2395[18:18];
    assign _2431 = ~ _2430;
    assign _2433 = { _2431,
                     _2432 };
    assign _2428 = _2425[17:0];
    assign _2419 = _473[15:1];
    assign _2420 = { _1685,
                     _2419 };
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2423 <= _1811;
        else
            _2423 <= _2420;
    end
    assign gnd = 1'b0;
    assign _2425 = { gnd,
                     _2423,
                     _1854 };
    assign _2426 = _2425[18:18];
    assign _2427 = ~ _2426;
    assign _2429 = { _2427,
                     _2428 };
    assign _2434 = _2429 < _2433;
    assign _6802 = _2434 | _2441;
    assign _6803 = _2417 & _6802;
    assign _6808 = _6803 ? _6807 : _6806;
    assign _6809 = _2332 ? _2371 : _6808;
    assign _6811 = _2545 ? _1685 : _6809;
    assign _471 = _6811;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_hoff_0 <= _1685;
        else
            g_hoff_0 <= _471;
    end
    assign _2373 = g_hoff_0 & _2372;
    assign _2389 = _2373 ? _2388 : _2387;
    assign _2395 = { _2389,
                     _2394,
                     vdd };
    assign _2396 = _2395[18:18];
    assign _2397 = ~ _2396;
    assign _2399 = { _2397,
                     _2398 };
    assign _2354 = _2351[17:0];
    assign _2347 = { _1693,
                     _473 };
    assign _473 = host_lane0_div_int;
    assign _2343 = _473[15:1];
    assign _2345 = { _3367,
                     _2343,
                     _3367 };
    assign _2348 = _2345 - _2347;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2351 <= _2050;
        else
            _2351 <= _2348;
    end
    assign _2352 = _2351[18:18];
    assign _2353 = ~ _2352;
    assign _2355 = { _2353,
                     _2354 };
    assign _2400 = _2355 < _2399;
    assign _2414 = _2400 & _2413;
    assign _1142 = g_mode_0 == _3288;
    assign _2340 = _2302 | _1142;
    assign _2339 = _2324 & _2326;
    assign _2341 = _2339 & _2340;
    assign _2415 = _2341 & _2414;
    assign _2417 = _2415 & _2416;
    assign _6736 = _2417 | _2332;
    assign _6813 = _6736 ? _2845 : _2912;
    assign _6815 = _2499 ? _1685 : _6813;
    assign _6817 = _2545 ? _1685 : _6815;
    assign _474 = _6817;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2912 <= _1685;
        else
            _2912 <= _474;
    end
    assign _2908 = ~ _2305;
    assign _2909 = _2326 & _2908;
    assign _2913 = _2909 & _2912;
    assign _2915 = _2913 & _2914;
    assign _2919 = _2915 ? _2918 : _2317;
    assign _2907 = _488 == _1854;
    assign _2923 = _2907 ? _2922 : _2919;
    assign _6818 = _2508 ? _5481 : g_sr_0;
    assign _6819 = _2932 ? g_sr_0 : _6818;
    assign _6820 = _2499 ? _6819 : g_sr_0;
    assign _6822 = _2545 ? _1811 : _6820;
    assign _475 = _6822;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_sr_0 <= _1811;
        else
            g_sr_0 <= _475;
    end
    assign _5480 = g_sr_0[14:0];
    assign _5481 = { _5480,
                     _2923 };
    assign _5482 = _5481 ^ _461;
    assign _5483 = _5482 & _459;
    assign _5485 = _5483 == _1811;
    assign _477 = host_lane0_crc_resid;
    assign _5475 = ~ _477;
    assign _5476 = _5475 | g_hunt_0;
    assign _5486 = _5476 & _5485;
    assign _6824 = _5486 ? _1685 : g_hunt_0;
    assign _6825 = _2508 ? _6824 : g_hunt_0;
    assign _6826 = _2932 ? g_hunt_0 : _6825;
    assign _6827 = _2499 ? _6826 : g_hunt_0;
    assign _6829 = _2545 ? _6828 : _6827;
    assign _478 = _6829;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_hunt_0 <= _1685;
        else
            g_hunt_0 <= _478;
    end
    assign _5500 = ~ g_hunt_0;
    assign _5499 = _2499 & _2508;
    assign _5501 = _5499 & _5500;
    assign _5503 = _5501 & _5502;
    assign _5504 = _5503 & _2581;
    assign _6840 = _5504 ? _6839 : _6837;
    assign _2508 = ~ _2507;
    assign _6841 = _2508 ? _6840 : _6837;
    assign _6842 = _2932 ? _6837 : _6841;
    assign _6833 = g_left_0 - _5445;
    assign _6834 = g_data_left_0 ? g_left_0 : _6833;
    assign _6835 = _2507 ? g_left_0 : _6834;
    assign _6836 = _2582 ? _6835 : g_left_0;
    assign _6837 = _2574 ? _6836 : g_left_0;
    assign _6843 = _2499 ? _6842 : _6837;
    assign _6844 = _6831 ? _455 : _6843;
    assign _6846 = _2545 ? _712 : _6844;
    assign _479 = _6846;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_left_0 <= _712;
        else
            g_left_0 <= _479;
    end
    assign _2580 = g_left_0 == _712;
    assign _2581 = ~ _2580;
    assign _2575 = _2507 | g_data_left_0;
    assign _2582 = _2575 | _2581;
    assign _6851 = _2582 ? _6850 : g_cnt_0;
    assign _6852 = _2574 ? _6851 : g_cnt_0;
    assign _6858 = _2499 ? _6857 : _6852;
    assign _6860 = _2545 ? _1811 : _6858;
    assign _480 = _6860;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_cnt_0 <= _1811;
        else
            g_cnt_0 <= _480;
    end
    assign g_data_left_0 = g_cnt_0 < _2526;
    assign _3559 = ~ _2507;
    assign _3560 = _3559 & g_data_left_0;
    assign _3563 = _3560 & _3562;
    assign _3591 = _2574 & _3563;
    assign _3593 = _3591 & _3592;
    assign _6861 = ~ _499;
    assign _6862 = _501 & _6861;
    assign _6863 = _6862 & _3593;
    assign _6867 = _6863 ? _1685 : _6865;
    assign _6869 = _6009 ? _1685 : _6867;
    assign _6871 = _6007 ? _1685 : _6869;
    assign _481 = _6871;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2738 <= _1685;
        else
            _2738 <= _481;
    end
    assign _6873 = _2738 | _6872;
    assign _482 = _6873;
    assign _2557 = ~ _499;
    assign _2558 = _501 & _2557;
    assign _2559 = _2335 & _2558;
    assign _2560 = _2559 & _482;
    assign _2561 = _2302 | _2560;
    assign _2563 = _2561 & _2562;
    assign _2574 = _2563 & _2573;
    assign _6891 = _2574 ? _6890 : g_run_0;
    assign _6909 = _2499 ? _6908 : _6891;
    assign _6911 = _2545 ? _1693 : _6909;
    assign _483 = _6911;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_run_0 <= _1693;
        else
            g_run_0 <= _483;
    end
    assign _2506 = g_run_0 == _255;
    assign _485 = host_lane0_stuff;
    assign _2501 = _485 == _3367;
    assign _2502 = ~ _2501;
    assign _2507 = _2502 & _2506;
    assign _2932 = _2507 & _2931;
    assign _6924 = _2932 ? _6913 : _6923;
    assign _6913 = _2332 ? _1685 : g_slip_0;
    assign _6925 = _2499 ? _6924 : _6913;
    assign _6927 = _2545 ? _1685 : _6925;
    assign _486 = _6927;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_slip_0 <= _1685;
        else
            g_slip_0 <= _486;
    end
    assign _488 = host_lane0_code;
    assign _2326 = _488 == _1855;
    assign _2323 = ~ _2305;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2320 <= _1685;
        else
            _2320 <= _2317;
    end
    assign _2313 = _565[7:7];
    assign _2312 = _565[6:6];
    assign _2311 = _565[5:5];
    assign _2310 = _565[4:4];
    assign _2309 = _565[3:3];
    assign _2308 = _565[2:2];
    assign _2307 = _565[1:1];
    assign _2306 = _565[0:0];
    assign _490 = host_lane0_data_pin;
    always @* begin
        case (_490)
        0:
            _2314 = _2306;
        1:
            _2314 = _2307;
        2:
            _2314 = _2308;
        3:
            _2314 = _2309;
        4:
            _2314 = _2310;
        5:
            _2314 = _2311;
        6:
            _2314 = _2312;
        default:
            _2314 = _2313;
        endcase
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2317 <= _1685;
        else
            _2317 <= _2314;
    end
    assign _2321 = _2317 ^ _2320;
    assign _2322 = _499 & _2321;
    assign _2324 = _2322 & _2323;
    assign _2327 = _2324 & _2326;
    assign _2328 = _2327 & _2302;
    assign _2332 = _2328 & g_slip_0;
    assign _2333 = ~ _2332;
    assign _2467 = _2333 & _2466;
    assign _492 = host_lane0_samp_lane;
    assign _2304 = _499 & _492;
    assign _494 = host_lane0_clk_pin_en;
    assign _2305 = _494 | _2304;
    assign _2498 = _2305 ? _2497 : _2467;
    assign _2302 = g_mode_0 == _1855;
    assign _2303 = _2302 & _499;
    assign _2499 = _2303 & _2498;
    assign _6991 = _2499 ? _6990 : _6937;
    assign _2553 = f_lane_cmd == _2902;
    assign _6993 = _2553 ? _3367 : _6991;
    assign _6831 = f_lane_cmd == _3657;
    assign _7000 = _6831 ? _6999 : _6993;
    assign _2545 = f_lane_cmd == _2933;
    assign _7007 = _2545 ? _7006 : _7000;
    assign _2882 = f_lane_cmd == _2903;
    assign _2883 = _2882 | _533;
    assign _7009 = _2883 ? _3367 : _7007;
    assign _495 = _7009;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            g_mode_0 <= _3367;
        else
            g_mode_0 <= _495;
    end
    assign _2335 = g_mode_0 == _1854;
    assign _2734 = _2335 | _2302;
    assign _6009 = f_lane_cmd == _2933;
    assign _7015 = _6009 ? _2845 : _2732;
    assign _6005 = f_lane_cmd == _2903;
    assign _4599 = _1264[90:88];
    assign _4598 = _1258[90:88];
    assign _4597 = _1252[90:88];
    assign _4596 = _613[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4596;
        1:
            f_w_tx_pin = _4597;
        2:
            f_w_tx_pin = _4598;
        default:
            f_w_tx_pin = _4599;
        endcase
    end
    assign _4592 = _1264[87:87];
    assign _4591 = _1258[87:87];
    assign _4590 = _1252[87:87];
    assign _4589 = _613[87:87];
    always @* begin
        case (f_winner)
        0:
            _4593 = _4589;
        1:
            _4593 = _4590;
        2:
            _4593 = _4591;
        default:
            _4593 = _4592;
        endcase
    end
    assign _7010 = ~ _4593;
    assign _7011 = _1828 & _7010;
    assign _7013 = _7011 ? f_w_tx_pin : _1693;
    assign f_lane_cmd = _7013;
    assign _6003 = f_lane_cmd == _2902;
    assign _6006 = _6003 | _6005;
    assign _6007 = _6006 | _533;
    assign _7017 = _6007 ? _1685 : _7015;
    assign _497 = _7017;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2732 <= _1685;
        else
            _2732 <= _497;
    end
    assign _499 = host_lane0_dir;
    assign _2728 = ~ _499;
    assign _501 = host_pkt0_en;
    assign _2729 = _501 & _2728;
    assign _2733 = _2729 & _2732;
    assign _2735 = _2733 & _2734;
    assign _2740 = _2735 & _2739;
    assign _2745 = _2740 & _2744;
    assign f_pkt_tx_req0 = _2745 & _2624;
    assign _2749 = f_pkt_tx_req0 | _2748;
    assign f_pkt_g0 = _2727 & _2749;
    assign _7018 = f_pkt_g0 & _2748;
    assign _7020 = _7018 | _7019;
    assign _7022 = _7020 | _7021;
    assign _503 = host_spec_locs_we;
    assign f_spec_we = _503 & _555;
    assign _7024 = f_spec_we ? _1685 : _7022;
    assign _504 = _7024;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _2255 <= _1685;
        else
            _2255 <= _504;
    end
    assign _2726 = ~ _2255;
    assign _2267 = ~ f_sweeping;
    assign _506 = host_rec_we;
    assign _2266 = _506 & _555;
    assign f_store_we = _2266 & _2267;
    assign _7028 = f_pf_n + _2933;
    assign _7029 = _7026 ? _7028 : f_pf_n;
    assign _7031 = _4857 ? _1693 : _7029;
    assign _7032 = _5847 ? _1693 : _7031;
    assign _507 = _7032;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pf_n <= _1693;
        else
            f_pf_n <= _507;
    end
    assign _2261 = f_pf_n[2:2];
    assign _2262 = ~ _2261;
    assign _2257 = f_beat_r < _2903;
    assign _2263 = _718 ? _2262 : _2257;
    assign f_fetch_rd = f_in_fetch & _2263;
    assign _2265 = f_fetch_rd | f_sweeping;
    assign _2269 = _2265 | f_store_we;
    assign _2725 = ~ _2269;
    assign _2727 = _2725 & _2726;
    assign _2792 = _2727 & _2791;
    assign _2795 = _2792 & _2794;
    assign _2797 = _2795 & _2796;
    assign _2798 = _2797 & f_in_eval;
    assign _2799 = _2798 & _528;
    assign _2800 = _2799 & f_pf_on;
    assign _2803 = _2800 & _2802;
    assign _7026 = _2803 | _7025;
    assign _7034 = _4857 ? _1685 : _7026;
    assign _7035 = _5847 ? _1685 : _7034;
    assign _508 = _7035;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pf_infl <= _1685;
        else
            f_pf_infl <= _508;
    end
    assign _7039 = f_pf_infl & _7038;
    assign _7040 = _7039 ? _284 : f_shadow0;
    assign _509 = _7040;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_shadow0 <= _601;
        else
            f_shadow0 <= _509;
    end
    assign _732 = f_shadow0[63:0];
    assign _5728 = _732[26:24];
    assign _5727 = _693[26:24];
    assign _5729 = _718 ? _5728 : _5727;
    assign _5725 = _1264[93:91];
    assign _5724 = _1258[93:91];
    assign _5723 = _1252[93:91];
    assign _5722 = _613[93:91];
    always @* begin
        case (f_winner)
        0:
            _5726 = _5722;
        1:
            _5726 = _5723;
        2:
            _5726 = _5724;
        default:
            _5726 = _5725;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5729 : _5726;
    assign _7041 = f_a_rst[1:1];
    assign _7042 = f_act_en & _7041;
    assign _7058 = _7042 ? _7057 : _7055;
    assign _7060 = _2841 ? _1811 : _7058;
    assign _510 = _7060;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _646 <= _1811;
        else
            _646 <= _510;
    end
    assign _1296 = _1252[25:24];
    always @* begin
        case (_1296)
        0:
            _1297 = f_clk0;
        1:
            _1297 = _646;
        2:
            _1297 = _649;
        default:
            _1297 = _649;
        endcase
    end
    assign _1299 = _1297 == _1682;
    assign _1390 = _1299 ? _1389 : _1386;
    assign _629 = { f_in_eval,
                    f_in_eval };
    assign _630 = { _629,
                    _629 };
    assign _631 = { _630,
                    _630 };
    assign _1264 = f_rec[511:400];
    assign f_chgmask3 = _1264[23:16];
    assign _1258 = f_rec[399:288];
    assign f_chgmask2 = _1258[23:16];
    assign f_chgmask0 = _613[23:16];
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
    assign _7067 = _1828 ? _7066 : _1863;
    assign _7068 = ~ _7067;
    assign f_watch = _693[57:50];
    assign _7063 = ~ f_watch;
    assign _7064 = f_changed_all & _7063;
    assign _7069 = _7064 & _7068;
    assign _512 = host_keep_chg;
    assign _7061 = f_in_eval & _512;
    assign _7070 = _7061 ? _7069 : _1863;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _7073 <= _1863;
        else
            _7073 <= _7070;
    end
    assign f_kept = _7073;
    assign _632 = f_kept & _631;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _571 <= _1863;
        else
            _571 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _571;
    assign _7075 = _553 == _1855;
    assign _7077 = _7075 ? _1863 : f_changed;
    assign _7074 = _553 == _1854;
    assign _7078 = _7074 ? f_changed_all : _7077;
    assign _7080 = _2841 ? _1863 : _7078;
    assign _514 = _7080;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_changed <= _1863;
        else
            f_changed <= _514;
    end
    assign _628 = f_changed | f_chg_now;
    assign f_changed_all = _628 | _632;
    assign _1290 = f_changed_all & f_chgmask1;
    assign _1292 = _1290 == _1863;
    assign _1293 = ~ _1292;
    assign f_chgmask1 = _1252[23:16];
    assign _1289 = f_chgmask1 == _1863;
    assign _1294 = _1289 | _1293;
    assign _1283 = _1252[7:0];
    assign _1281 = _1252[15:8];
    assign _516 = pins_in;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _565 <= _1863;
        else
            _565 <= _516;
    end
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pins_s <= _1863;
        else
            f_pins_s <= _565;
    end
    assign _1282 = f_pins_s ^ _1281;
    assign _1284 = _1282 & _1283;
    assign _1286 = _1284 == _1863;
    assign _1252 = f_rec[287:176];
    assign f_valid1 = _1252[111:111];
    assign _1287 = f_valid1 & _1286;
    assign _1295 = _1287 & _1294;
    assign _1391 = _1295 & _1390;
    assign _1401 = _1391 & _1400;
    assign _1440 = _1401 & _1439;
    assign _1441 = f_in_eval & _1440;
    assign _1445 = _1441 & _1444;
    assign f_fire1 = _1445 & _1279;
    assign _1617 = f_fire1 ? _1854 : _1615;
    assign f_winner = f_fire0 ? _3367 : _1617;
    always @* begin
        case (f_winner)
        0:
            _7090 = _4811;
        1:
            _7090 = _4815;
        2:
            _7090 = _4820;
        default:
            _7090 = _4825;
        endcase
    end
    assign _7091 = _7090 == _716;
    assign _7092 = ~ _7091;
    assign _7093 = _7092 ? _7090 : _716;
    assign _518 = host_recover_loc;
    assign _7084 = _2841 ? _518 : _7083;
    assign _519 = _7084;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _7083 <= _712;
        else
            _7083 <= _519;
    end
    assign f_policy = _693[59:58];
    assign _7087 = f_policy == _1855;
    assign _7088 = _7087 ? _7083 : _716;
    assign _7089 = f_viol_now ? _7088 : _716;
    assign _7094 = _1828 ? _7093 : _7089;
    assign _7085 = _553 == _1855;
    assign _7095 = _7085 ? _7094 : _716;
    assign _7096 = _2841 ? _184 : _7095;
    assign _520 = _7096;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _716 <= _712;
        else
            _716 <= _520;
    end
    assign _4811 = _613[110:105];
    assign _4812 = _4811 == _716;
    assign _4813 = ~ _4812;
    assign _4814 = f_valid0 & _4813;
    assign _4819 = _4814 | _4818;
    assign _4824 = _4819 | _4823;
    assign _4829 = _4824 | _4828;
    assign _4810 = f_in_eval & _528;
    assign _4830 = _4810 & _4829;
    assign _4857 = _4830 & _4856;
    assign _7098 = _4857 ? _2845 : f_pf_on;
    assign _5845 = ~ _718;
    assign _5846 = f_in_fetch & _5845;
    assign _5844 = _2841 | _730;
    assign _5847 = _5844 | _5846;
    assign _7100 = _5847 ? _1685 : _7098;
    assign _521 = _7100;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pf_on <= _1685;
        else
            f_pf_on <= _521;
    end
    assign vdd = 1'b1;
    assign _523 = clear;
    assign _525 = clock;
    assign _7101 = ~ _730;
    assign _7102 = _718 & _7101;
    assign _526 = _7102;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _704 <= _1685;
        else
            _704 <= _526;
    end
    assign _528 = host_fetch_ahead;
    assign _705 = _528 | _704;
    assign _700 = f_beat_r == _1693;
    assign _701 = f_in_fetch & _700;
    assign _706 = _701 & _705;
    assign _710 = _706 & f_pf_on;
    assign _718 = _710 & _717;
    assign _730 = _718 & _729;
    assign _3077 = f_beat_r == _2903;
    assign _3078 = f_in_fetch & _3077;
    assign f_entry_now = _3078 | _730;
    assign f_act_en = f_entry_now | _1828;
    assign _7104 = f_act_en & _7103;
    assign _7120 = _7104 ? _7119 : _7117;
    assign _7122 = _2841 ? _1811 : _7120;
    assign _529 = _7122;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_clk0 <= _1811;
        else
            f_clk0 <= _529;
    end
    assign _3338 = _693[33:32];
    always @* begin
        case (_3338)
        0:
            _3339 = f_clk0;
        1:
            _3339 = _646;
        2:
            _3339 = _649;
        default:
            _3339 = _649;
        endcase
    end
    assign _3337 = _693[49:34];
    assign _3340 = _3337 < _3339;
    assign _693 = f_rec[63:0];
    assign _3335 = _693[31:31];
    assign _3333 = ~ _1828;
    assign _3334 = f_in_eval & _3333;
    assign _3336 = _3334 & _3335;
    assign _3341 = _3336 & _3340;
    assign _3346 = _3341 & _3345;
    assign _3354 = _3346 | f_unexp_now;
    assign f_viol_now = _3354 | f_amb_now;
    assign _7128 = f_viol_now ? _7127 : f_beat_r;
    assign _7131 = _1828 ? _7130 : _7128;
    assign _7124 = _553 == _1855;
    assign _7132 = _7124 ? _7131 : f_beat_r;
    assign _7123 = _553 == _1854;
    assign _7137 = _7123 ? _7136 : _7132;
    assign _7139 = _2841 ? _1693 : _7137;
    assign _530 = _7139;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_beat_r <= _1693;
        else
            f_beat_r <= _530;
    end
    assign _661 = f_beat_r == _1693;
    assign f_in_fetch = _553 == _1854;
    assign _662 = f_in_fetch & _661;
    assign _7144 = _662 ? _1629 : _7143;
    assign _7140 = _553 == _1854;
    assign _7145 = _7140 ? _7144 : _602;
    assign _531 = _7145;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _602 <= _601;
        else
            _602 <= _531;
    end
    assign f_rec = { _602,
                     _605,
                     _608,
                     _611 };
    assign _613 = f_rec[175:64];
    assign f_valid0 = _613[111:111];
    assign _621 = f_valid0 & _620;
    assign _639 = _621 & _638;
    assign _1063 = _639 & _1062;
    assign _1190 = _1063 & _1189;
    assign _1237 = _1190 & _1236;
    assign f_in_eval = _553 == _1855;
    assign _1238 = f_in_eval & _1237;
    assign _1247 = _1238 & _1246;
    assign f_fire0 = _1247 & _1279;
    assign _1713 = f_fire0 | f_fire1;
    assign _1714 = _1713 | f_fire2;
    assign _1828 = _1714 | f_fire3;
    assign _7164 = _1828 ? _7163 : _7161;
    assign _7149 = _553 == _3288;
    assign _7151 = _7149 ? _3367 : _553;
    assign _7147 = _553 == _1855;
    assign _7165 = _7147 ? _7164 : _7151;
    assign _7146 = _553 == _1854;
    assign _7168 = _7146 ? _7167 : _7165;
    assign _533 = host_stop;
    assign _7170 = _533 ? _3367 : _7168;
    assign _7172 = _2841 ? _1854 : _7170;
    assign _534 = _7172;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            _553 <= _3367;
        else
            _553 <= _534;
    end
    assign _555 = _553 == _3367;
    assign _536 = host_verify;
    assign _4680 = _536 & _555;
    assign _4682 = _4680 & _4681;
    assign _7174 = _4682 ? _2845 : f_sweeping;
    assign _7184 = f_sweeping ? _7183 : _7174;
    assign _537 = _7184;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_sweeping <= _1685;
        else
            f_sweeping <= _537;
    end
    assign _7197 = f_sweeping ? _7196 : _7190;
    assign _538 = _7197;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_image_valid <= _1685;
        else
            f_image_valid <= _538;
    end
    assign _540 = host_start;
    assign _2832 = _540 & f_image_valid;
    assign _2838 = _2832 & _2837;
    assign _2841 = _2838 & _2840;
    assign _7232 = _2841 ? _1863 : _7230;
    assign _541 = _7232;
    always @(posedge _525 or posedge _523) begin
        if (_523)
            f_pout <= _1863;
        else
            f_pout <= _541;
    end
    assign _3175 = f_pout[7:7];
    assign _543 = host_pin_src;
    assign _3171 = _543[23:21];
    always @* begin
        case (_3171)
        0:
            _3182 = _3175;
        1:
            _3182 = f_lane0_out;
        2:
            _3182 = _3176;
        3:
            _3182 = _3177;
        4:
            _3182 = _3179;
        5:
            _3182 = f_lane1_out;
        6:
            _3182 = _3180;
        default:
            _3182 = _3181;
        endcase
    end
    assign _545 = host_pin_src_hi;
    assign _3170 = _545[7:7];
    assign _3192 = _3170 ? _3191 : _3182;
    assign _3277 = { _3192,
                     _3204,
                     _3216,
                     _3228,
                     _3240,
                     _3252,
                     _3264,
                     _3276 };
    assign _7234 = _3277 & _7233;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7234;
    assign pins_oe = _4635;
    assign st_running = _4561;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _716;
    assign st_accepting = _4560;
    assign st_taken = _3332;
    assign st_taken_edge = _3371;
    assign st_viol = _3358;
    assign st_viol_kind = _3368;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _3006;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4556;
    assign st_rx_empty = _4342;
    assign st_vlog_data = _4340;
    assign st_vlog_empty = _3784;
    assign st_cov_rdata = _3792;
    assign st_irq = _3788;
    assign st_halted_viol = _3742;
    assign st_rx_overflow = _3735;
    assign st_vlog_overflow = _3717;
    assign st_cov_overrun = _3710;
    assign st_host_err = _3670;
    assign st_host_err_cause = _3675;
    assign st_lane_active = _3614;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3609;
    assign st_tx_underrun = _3585;
    assign st_digest = _3362;
    assign st_trip = trip_r;
    assign st_drops = _3169;
    assign st_lane_status = _3001;
    assign st_pkt_busy = _294;
    assign st_pkt_rdata = _2859;
    assign st_pkt_cnt = _2853;
    assign st_cnt = _1076;
    assign st_crc = _2852;
    assign st_spec_locs = _1923;
    assign st_trace_ptr = _1910;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _2844;
    assign ram_rec_addr = _2828;
    assign ram_rec_re = _2804;
    assign ram_rec_we = _2723;
    assign ram_rec_wdata = _2722;
    assign ram_cov_addr = _1919;
    assign ram_cov_re = _1907;
    assign ram_cov_we = _1902;
    assign ram_cov_wdata = _1888;

endmodule
