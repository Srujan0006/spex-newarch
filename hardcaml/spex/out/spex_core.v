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
    ram_rec_rdata,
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
    input [127:0] ram_rec_rdata;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _585;
    wire [23:0] _588;
    wire [23:0] _589;
    wire [23:0] _1;
    reg [23:0] _586;
    wire [31:0] _1879;
    wire [11:0] _1873;
    wire _1870;
    wire _1871;
    wire [11:0] _1872;
    wire _1874;
    wire [11:0] _1875;
    wire [11:0] _1876;
    wire [11:0] _1862;
    wire [11:0] _1698;
    wire [11:0] _1695;
    wire [12:0] _1692;
    wire [9:0] _1689;
    wire [12:0] _1690;
    wire [12:0] _1691;
    wire [2:0] _1685;
    reg [2:0] _1665;
    wire [2:0] _2;
    reg [2:0] _1686;
    wire [12:0] _1687;
    wire [12:0] _1672;
    wire [12:0] _1671;
    wire [15:0] _1666;
    wire _1670;
    wire [12:0] _1673;
    wire [12:0] _3;
    reg [12:0] _1682;
    wire _1688;
    wire [12:0] _1693;
    wire [12:0] _1679;
    wire _1694;
    wire [11:0] _1697;
    wire _1677;
    wire [15:0] _1674;
    wire _1675;
    wire _4;
    reg _1678;
    wire [11:0] _1699;
    wire [11:0] _5;
    reg [11:0] _1863;
    wire [11:0] _1702;
    reg [1:0] _1668;
    reg [15:0] _1669;
    wire [15:0] _1700;
    wire _1701;
    wire [11:0] _1704;
    wire [11:0] _6;
    reg [11:0] _1860;
    wire _1864;
    wire _1865;
    wire [11:0] _1866;
    wire [11:0] _1857;
    wire _1867;
    wire [11:0] _1868;
    wire [7:0] _1855;
    wire _1856;
    wire [11:0] _1869;
    wire [7:0] _1853;
    wire [7:0] _1852;
    wire [1:0] _1847;
    wire [1:0] _1846;
    wire _1832;
    wire _1827;
    wire _1833;
    wire _7;
    reg _1845;
    wire [1:0] _1848;
    wire [6:0] _1842;
    wire [8:0] _1849;
    wire [7:0] _1840;
    wire [8:0] _1841;
    wire [8:0] _1850;
    wire _1851;
    wire [7:0] _1854;
    wire [31:0] _1877;
    wire [31:0] _9;
    wire [31:0] _1878;
    wire [31:0] _1880;
    wire _1893;
    wire _1894;
    wire _1898;
    wire _1891;
    wire _1886;
    wire _1884;
    wire _1882;
    wire _1881;
    wire _1883;
    wire _1885;
    wire _1887;
    wire f_host_cov_we;
    wire _1896;
    wire _1895;
    wire _1897;
    wire _1899;
    wire [7:0] _13;
    reg [7:0] _1910;
    wire [7:0] _14;
    reg [7:0] _1906;
    wire [7:0] _16;
    wire [7:0] _1903;
    wire [7:0] _1907;
    wire [7:0] _1911;
    wire [127:0] _19;
    wire [7:0] _2663;
    wire [3:0] _2661;
    wire [3:0] _2660;
    wire _2662;
    wire [7:0] _2664;
    wire [7:0] _2658;
    wire [3:0] _2656;
    wire [3:0] _2655;
    wire _2657;
    wire [7:0] _2659;
    wire [7:0] _2653;
    wire [3:0] _2651;
    wire [3:0] _2650;
    wire _2652;
    wire [7:0] _2654;
    wire [7:0] _2648;
    wire [3:0] _2646;
    wire [3:0] _2645;
    wire _2647;
    wire [7:0] _2649;
    wire [7:0] _2643;
    wire [3:0] _2641;
    wire [3:0] _2640;
    wire _2642;
    wire [7:0] _2644;
    wire [7:0] _2638;
    wire [3:0] _2636;
    wire [3:0] _2635;
    wire _2637;
    wire [7:0] _2639;
    wire [7:0] _2633;
    wire [3:0] _2631;
    wire [3:0] _2630;
    wire _2632;
    wire [7:0] _2634;
    wire [7:0] _2628;
    wire [3:0] _2626;
    wire [3:0] _2625;
    wire _2627;
    wire [7:0] _2629;
    wire [7:0] _2623;
    wire [3:0] _2621;
    wire [3:0] _2620;
    wire _2622;
    wire [7:0] _2624;
    wire [7:0] _2618;
    wire [3:0] _2616;
    wire [3:0] _2615;
    wire _2617;
    wire [7:0] _2619;
    wire [7:0] _2613;
    wire [3:0] _2611;
    wire [3:0] _2610;
    wire _2612;
    wire [7:0] _2614;
    wire [7:0] _2608;
    wire [3:0] _2606;
    wire [3:0] _2605;
    wire _2607;
    wire [7:0] _2609;
    wire [7:0] _2603;
    wire [3:0] _2601;
    wire [3:0] _2600;
    wire _2602;
    wire [7:0] _2604;
    wire [7:0] _2598;
    wire [3:0] _2596;
    wire [3:0] _2595;
    wire _2597;
    wire [7:0] _2599;
    wire [7:0] _2593;
    wire [3:0] _2591;
    wire [3:0] _2590;
    wire _2592;
    wire [7:0] _2594;
    wire [7:0] _21;
    wire [7:0] _1929;
    wire [7:0] _22;
    reg [7:0] _1928;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2265;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2573;
    wire [7:0] _26;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2588;
    wire [7:0] _2587;
    wire [3:0] _2585;
    wire [3:0] _2584;
    wire _2586;
    wire [7:0] _2589;
    wire [127:0] _2665;
    wire [127:0] _2666;
    wire _2667;
    wire _2721;
    wire _2732;
    wire _2668;
    wire _2733;
    wire _2748;
    wire [1:0] _2767;
    wire [1:0] _2766;
    wire [1:0] _2768;
    wire [2:0] f_beat;
    wire [1:0] _2770;
    wire [7:0] _2771;
    wire [7:0] _2764;
    wire [7:0] _31;
    wire [1:0] _2757;
    wire [7:0] _2758;
    wire [7:0] _2756;
    wire [7:0] _2759;
    wire [7:0] _2760;
    wire [7:0] _2765;
    wire [7:0] _2772;
    wire _2789;
    wire _2790;
    wire _2791;
    wire _2793;
    wire _33;
    reg _2788;
    wire [23:0] _2797;
    wire [7:0] _2824;
    wire [7:0] _41;
    reg [7:0] _2803;
    wire [2:0] _2879;
    wire [2:0] _2880;
    wire [2:0] _2849;
    wire [2:0] _2848;
    wire [2:0] _2850;
    wire [2:0] _2851;
    wire [2:0] _2881;
    wire [2:0] _2883;
    wire [2:0] _2885;
    wire [2:0] _44;
    reg [2:0] _2847;
    wire [7:0] _2948;
    wire [2:0] _2941;
    wire [2:0] _2911;
    wire [2:0] _2912;
    wire [2:0] _2942;
    wire [2:0] _2944;
    wire [2:0] _2946;
    wire [2:0] _45;
    reg [2:0] _2908;
    wire [7:0] _2947;
    wire [15:0] _2949;
    wire [7:0] _2977;
    wire [7:0] _2978;
    wire _2974;
    wire _2975;
    wire _2966;
    wire _2963;
    wire _2964;
    wire _2960;
    wire _2957;
    wire _2958;
    wire _2959;
    wire _2961;
    wire _2965;
    wire _2967;
    wire _2956;
    wire _2968;
    wire _2969;
    wire _2976;
    wire [7:0] _2979;
    wire [7:0] _2981;
    wire [7:0] _47;
    reg [7:0] _2972;
    wire [7:0] _3017;
    wire _3013;
    wire _3014;
    wire _3005;
    wire _3002;
    wire _3003;
    wire _2999;
    wire _2996;
    wire _2997;
    wire _2998;
    wire _3000;
    wire _3004;
    wire _3006;
    wire _2955;
    wire _2994;
    wire _2995;
    wire _3007;
    wire _3008;
    wire _3015;
    wire [7:0] _3018;
    wire [7:0] _3020;
    wire [7:0] _48;
    reg [7:0] _3011;
    wire [7:0] _3078;
    wire _3074;
    wire _3075;
    wire _3068;
    wire _3069;
    wire _3076;
    wire [7:0] _3079;
    wire [7:0] _3081;
    wire [7:0] _49;
    reg [7:0] _3072;
    wire [7:0] _3093;
    wire _3089;
    wire _3090;
    wire _3091;
    wire [7:0] _3094;
    wire [7:0] _3096;
    wire [7:0] _50;
    reg [7:0] _3087;
    wire [7:0] _3113;
    wire _3109;
    wire _3110;
    wire _3104;
    wire _3111;
    wire [7:0] _3114;
    wire _52;
    wire [7:0] _3116;
    wire [7:0] _53;
    reg [7:0] _3107;
    wire [39:0] _3117;
    wire _3267;
    wire _3268;
    wire _3265;
    wire _3269;
    reg [7:0] _3259;
    wire [7:0] _3250;
    wire [7:0] _3251;
    wire [7:0] _3252;
    reg [7:0] _3255;
    wire [7:0] _3242;
    wire [7:0] _55;
    wire [7:0] _3243;
    reg [7:0] _3246;
    wire [7:0] _3256;
    wire [7:0] _3260;
    wire _3262;
    wire _3263;
    wire _3239;
    wire _3240;
    wire [1:0] _3236;
    wire _3237;
    wire _3241;
    wire _3233;
    wire [5:0] _3231;
    wire _3232;
    wire _3234;
    wire _3230;
    wire _3235;
    wire [3:0] f_trip_now;
    wire [3:0] _3271;
    wire [3:0] _3273;
    wire [3:0] _56;
    reg [3:0] trip_r;
    wire [31:0] _3309;
    wire [31:0] _3485;
    wire _3483;
    wire [31:0] _3486;
    wire _3475;
    wire [31:0] _3478;
    wire _3467;
    wire [31:0] _3470;
    wire _3459;
    wire [31:0] _3462;
    wire _3451;
    wire [31:0] _3454;
    wire _3443;
    wire [31:0] _3446;
    wire _3435;
    wire [31:0] _3438;
    wire _3427;
    wire [31:0] _3430;
    wire _3419;
    wire [31:0] _3422;
    wire _3411;
    wire [31:0] _3414;
    wire _3403;
    wire [31:0] _3406;
    wire _3395;
    wire [31:0] _3398;
    wire _3387;
    wire [31:0] _3390;
    wire _3379;
    wire [31:0] _3382;
    wire _3371;
    wire [31:0] _3374;
    wire _3363;
    wire [31:0] _3366;
    wire _3355;
    wire [31:0] _3358;
    wire _3347;
    wire [31:0] _3350;
    wire _3339;
    wire [31:0] _3342;
    wire _3331;
    wire [31:0] _3334;
    wire [7:0] _3323;
    wire [5:0] _3322;
    wire [1:0] _3320;
    wire [1:0] _3321;
    wire [19:0] _3324;
    wire [31:0] _3326;
    wire [31:0] _3327;
    wire [30:0] _3328;
    wire [31:0] _3330;
    wire [31:0] _3335;
    wire [30:0] _3336;
    wire [31:0] _3338;
    wire [31:0] _3343;
    wire [30:0] _3344;
    wire [31:0] _3346;
    wire [31:0] _3351;
    wire [30:0] _3352;
    wire [31:0] _3354;
    wire [31:0] _3359;
    wire [30:0] _3360;
    wire [31:0] _3362;
    wire [31:0] _3367;
    wire [30:0] _3368;
    wire [31:0] _3370;
    wire [31:0] _3375;
    wire [30:0] _3376;
    wire [31:0] _3378;
    wire [31:0] _3383;
    wire [30:0] _3384;
    wire [31:0] _3386;
    wire [31:0] _3391;
    wire [30:0] _3392;
    wire [31:0] _3394;
    wire [31:0] _3399;
    wire [30:0] _3400;
    wire [31:0] _3402;
    wire [31:0] _3407;
    wire [30:0] _3408;
    wire [31:0] _3410;
    wire [31:0] _3415;
    wire [30:0] _3416;
    wire [31:0] _3418;
    wire [31:0] _3423;
    wire [30:0] _3424;
    wire [31:0] _3426;
    wire [31:0] _3431;
    wire [30:0] _3432;
    wire [31:0] _3434;
    wire [31:0] _3439;
    wire [30:0] _3440;
    wire [31:0] _3442;
    wire [31:0] _3447;
    wire [30:0] _3448;
    wire [31:0] _3450;
    wire [31:0] _3455;
    wire [30:0] _3456;
    wire [31:0] _3458;
    wire [31:0] _3463;
    wire [30:0] _3464;
    wire [31:0] _3466;
    wire [31:0] _3471;
    wire [30:0] _3472;
    wire [31:0] _3474;
    wire [31:0] _3479;
    wire [30:0] _3480;
    wire [31:0] _3482;
    wire [31:0] _3487;
    wire _3307;
    wire [31:0] _3488;
    reg _3276;
    wire _3277;
    wire [31:0] _3490;
    wire [31:0] _58;
    reg [31:0] _3310;
    wire _3523;
    wire _3528;
    wire _3512;
    wire _3517;
    wire _3529;
    wire _3505;
    wire _3506;
    wire _3530;
    wire _3535;
    wire _3537;
    wire _60;
    reg _3533;
    wire _3538;
    wire _3554;
    wire _3559;
    wire _3561;
    wire _62;
    reg _3557;
    wire [1:0] _3562;
    wire [2:0] _3624;
    wire [2:0] _3626;
    wire [2:0] _67;
    reg [2:0] _3623;
    wire _3619;
    wire [2:0] _3609;
    wire [2:0] _3605;
    wire [2:0] _3606;
    wire [2:0] _3610;
    wire [2:0] _3601;
    wire [2:0] _3600;
    wire [2:0] _3602;
    wire [2:0] _3599;
    wire [2:0] _3603;
    wire [2:0] _3611;
    wire _3594;
    wire _3590;
    wire _3591;
    wire _3592;
    wire _3593;
    wire _3595;
    wire _3596;
    wire _3583;
    wire _3584;
    wire _3582;
    wire _3585;
    wire _3586;
    wire _3587;
    wire _3579;
    wire _3580;
    wire [1:0] _70;
    wire _3577;
    wire _3578;
    wire _3581;
    wire _3588;
    wire _71;
    reg f_tw_v;
    wire _3573;
    wire _3574;
    wire _72;
    reg _1839;
    wire _3570;
    wire _3569;
    wire _3571;
    wire _3567;
    wire _74;
    wire _76;
    wire _3566;
    wire _3568;
    wire _3572;
    wire _3575;
    wire _3564;
    wire _3563;
    wire _3565;
    wire _3576;
    wire _3589;
    wire _3597;
    wire [2:0] _3612;
    wire _3614;
    wire _3615;
    wire _3620;
    wire _3628;
    wire _78;
    wire _3630;
    wire _79;
    reg _3618;
    wire _3102;
    wire [7:0] _3632;
    wire [7:0] _3633;
    wire [7:0] _3635;
    wire [7:0] _81;
    reg [7:0] _1902;
    wire _3642;
    wire _3644;
    wire _83;
    wire _581;
    wire _582;
    wire [23:0] _574;
    wire [23:0] _3638;
    wire [23:0] _3637;
    wire [23:0] _3639;
    wire [23:0] _3640;
    wire [23:0] _84;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _575;
    wire _570;
    wire _576;
    wire _577;
    wire _583;
    wire _3645;
    wire _3647;
    wire _85;
    reg tr_full;
    wire [7:0] _87;
    wire [7:0] _565;
    wire _567;
    wire _568;
    wire _3649;
    wire _3651;
    wire _88;
    reg f_tr_first;
    wire _553;
    wire _548;
    wire _549;
    wire _554;
    wire _569;
    wire _3101;
    wire _3103;
    wire [7:0] _89;
    reg [7:0] _1831;
    wire [7:0] _1828;
    wire _3098;
    wire _3099;
    wire _3652;
    wire _3653;
    wire _90;
    reg _1826;
    wire _3654;
    wire _91;
    reg f_tr_on;
    wire _1822;
    wire _1821;
    wire _1823;
    wire _3097;
    wire _3100;
    wire _3655;
    wire _3660;
    wire _3662;
    wire _92;
    reg _3658;
    wire _3084;
    wire _3667;
    wire _3669;
    wire _94;
    reg _3665;
    wire _3670;
    wire f_pkt_drop1;
    wire _96;
    wire _3672;
    wire f_pkt_drop0;
    wire _97;
    wire _3679;
    wire _3677;
    wire _3066;
    wire _3059;
    wire _3067;
    wire _2992;
    wire _2988;
    wire _2993;
    wire _3674;
    wire _98;
    wire _3675;
    wire _3676;
    wire _3678;
    wire _3680;
    wire _3685;
    wire _3687;
    wire _99;
    reg _3683;
    wire _3692;
    wire _3691;
    wire _3693;
    wire _3694;
    wire _3699;
    wire _103;
    wire _3701;
    wire _3703;
    wire _104;
    reg _3697;
    wire _3709;
    wire _3711;
    wire _3707;
    wire _3713;
    wire _3714;
    wire _3715;
    wire _3705;
    wire _3716;
    wire _3718;
    wire _105;
    reg _3690;
    wire _3733;
    wire [4:0] _107;
    wire [5:0] _3726;
    wire _3727;
    wire _3728;
    wire _109;
    wire _3729;
    wire [4:0] _3721;
    wire [4:0] _3719;
    wire [4:0] _111;
    wire _3720;
    wire [4:0] _3722;
    wire [5:0] _3723;
    wire _3724;
    wire _3725;
    wire _3730;
    wire _3734;
    wire _3735;
    wire _3736;
    wire [31:0] _114;
    wire _3737;
    wire _3738;
    wire [31:0] _3740;
    wire _4285;
    wire _4286;
    wire [47:0] _4283;
    reg [47:0] _4287;
    wire _4279;
    wire _4280;
    reg [47:0] _4281;
    wire _4273;
    wire _4274;
    reg [47:0] _4275;
    wire _4267;
    wire _4268;
    reg [47:0] _4269;
    wire _4261;
    wire _4262;
    reg [47:0] _4263;
    wire _4255;
    wire _4256;
    reg [47:0] _4257;
    wire _4249;
    wire _4250;
    reg [47:0] _4251;
    wire [2:0] _3747;
    wire [2:0] _3748;
    wire [2:0] _117;
    reg [2:0] _3745;
    wire _4243;
    wire _4244;
    wire [2:0] _4216;
    wire [28:0] _3756;
    wire [28:0] _3758;
    wire [28:0] _3759;
    wire [2:0] _3752;
    wire _3754;
    wire [28:0] _3760;
    wire [28:0] _118;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4213;
    wire [2:0] _3778;
    wire _3774;
    wire _3775;
    wire _3772;
    wire _3776;
    wire [2:0] _3779;
    wire _3769;
    wire _3770;
    wire _3767;
    wire _3766;
    wire _3768;
    wire _3771;
    wire [2:0] _3781;
    wire _3762;
    wire [2:0] _3782;
    wire [2:0] _119;
    reg [2:0] _3765;
    wire _4204;
    wire [2:0] _4206;
    wire [2:0] _3799;
    wire _3795;
    wire _3796;
    wire _3793;
    wire _3797;
    wire [2:0] _3800;
    wire _3790;
    wire _3791;
    wire _3788;
    wire _3787;
    wire _3789;
    wire _3792;
    wire [2:0] _3802;
    wire _3783;
    wire [2:0] _3803;
    wire [2:0] _120;
    reg [2:0] _3786;
    wire _4201;
    wire [2:0] _4203;
    wire [2:0] _4207;
    wire [2:0] _3820;
    wire _3816;
    wire _3817;
    wire _3814;
    wire _3818;
    wire [2:0] _3821;
    wire _3811;
    wire _3812;
    wire _3809;
    wire _3808;
    wire _3810;
    wire _3813;
    wire [2:0] _3823;
    wire _3804;
    wire [2:0] _3824;
    wire [2:0] _121;
    reg [2:0] _3807;
    wire _4197;
    wire [2:0] _4199;
    wire [2:0] _3841;
    wire _3837;
    wire _3838;
    wire _3835;
    wire _3839;
    wire [2:0] _3842;
    wire _3832;
    wire _3833;
    wire _3830;
    wire _3829;
    wire _3831;
    wire _3834;
    wire [2:0] _3844;
    wire _3825;
    wire [2:0] _3845;
    wire [2:0] _122;
    reg [2:0] _3828;
    wire _4194;
    wire [2:0] _4196;
    wire [2:0] _4200;
    wire [2:0] _4208;
    wire [2:0] _3862;
    wire _3858;
    wire _3859;
    wire _3856;
    wire _3860;
    wire [2:0] _3863;
    wire _3853;
    wire _3854;
    wire _3851;
    wire _3850;
    wire _3852;
    wire _3855;
    wire [2:0] _3865;
    wire _3846;
    wire [2:0] _3866;
    wire [2:0] _123;
    reg [2:0] _3849;
    wire _4189;
    wire [2:0] _4191;
    wire [2:0] _3883;
    wire _3879;
    wire _3880;
    wire _3877;
    wire _3881;
    wire [2:0] _3884;
    wire _3874;
    wire _3875;
    wire _3872;
    wire _3871;
    wire _3873;
    wire _3876;
    wire [2:0] _3886;
    wire _3867;
    wire [2:0] _3887;
    wire [2:0] _124;
    reg [2:0] _3870;
    wire _4186;
    wire [2:0] _4188;
    wire [2:0] _4192;
    wire [2:0] _3904;
    wire _3900;
    wire _3901;
    wire _3898;
    wire _3902;
    wire [2:0] _3905;
    wire _3895;
    wire _3896;
    wire _3893;
    wire _3892;
    wire _3894;
    wire _3897;
    wire [2:0] _3907;
    wire _3888;
    wire [2:0] _3908;
    wire [2:0] _125;
    reg [2:0] _3891;
    wire _4182;
    wire [2:0] _4184;
    wire [2:0] _3925;
    wire _3921;
    wire _3922;
    wire _3919;
    wire _3923;
    wire [2:0] _3926;
    wire _3916;
    wire _3917;
    wire _3914;
    wire _3913;
    wire _3915;
    wire _3918;
    wire [2:0] _3928;
    wire _3909;
    wire [2:0] _3929;
    wire [2:0] _126;
    reg [2:0] _3912;
    wire _4179;
    wire [2:0] _4181;
    wire [2:0] _4185;
    wire [2:0] _4193;
    wire [2:0] _4209;
    wire _4174;
    wire _4173;
    wire _4175;
    wire _4171;
    wire _4170;
    wire _4172;
    wire _4176;
    wire _4167;
    wire _4166;
    wire _4168;
    wire _4164;
    wire _4163;
    wire _4165;
    wire _4169;
    wire _4177;
    wire [2:0] _4210;
    wire [2:0] _3947;
    wire _3943;
    wire _3944;
    wire _3941;
    wire _3945;
    wire [2:0] _3948;
    wire _3938;
    wire _3939;
    wire _3937;
    wire _3940;
    wire [2:0] _3950;
    wire _3931;
    wire [2:0] _3936;
    wire _3930;
    wire [2:0] _3951;
    wire [2:0] _127;
    reg [2:0] _3934;
    wire _4152;
    wire _4151;
    wire _4153;
    wire [2:0] _4155;
    wire [2:0] _3969;
    wire _3965;
    wire _3966;
    wire _3963;
    wire _3967;
    wire [2:0] _3970;
    wire _3960;
    wire _3961;
    wire _3959;
    wire _3962;
    wire [2:0] _3972;
    wire _3953;
    wire [2:0] _3958;
    wire _3952;
    wire [2:0] _3973;
    wire [2:0] _128;
    reg [2:0] _3956;
    wire _4147;
    wire _4146;
    wire _4148;
    wire [2:0] _4150;
    wire _4156;
    wire [2:0] _4157;
    wire [2:0] _3991;
    wire _3987;
    wire _3988;
    wire _3985;
    wire _3989;
    wire [2:0] _3992;
    wire _3982;
    wire _3983;
    wire _3981;
    wire _3984;
    wire [2:0] _3994;
    wire _3975;
    wire [2:0] _3980;
    wire _3974;
    wire [2:0] _3995;
    wire [2:0] _129;
    reg [2:0] _3978;
    wire _4140;
    wire _4139;
    wire _4141;
    wire [2:0] _4143;
    wire [2:0] _4013;
    wire _4009;
    wire _4010;
    wire _4007;
    wire _4011;
    wire [2:0] _4014;
    wire _4004;
    wire _4005;
    wire _4003;
    wire _4006;
    wire [2:0] _4016;
    wire _3997;
    wire [2:0] _4002;
    wire _3996;
    wire [2:0] _4017;
    wire [2:0] _130;
    reg [2:0] _4000;
    wire _4135;
    wire _4134;
    wire _4136;
    wire [2:0] _4138;
    wire _4144;
    wire [2:0] _4145;
    wire _4158;
    wire [2:0] _4159;
    wire [2:0] _4035;
    wire _4031;
    wire _4032;
    wire _4029;
    wire _4033;
    wire [2:0] _4036;
    wire _4026;
    wire _4027;
    wire _4025;
    wire _4028;
    wire [2:0] _4038;
    wire _4019;
    wire [2:0] _4024;
    wire _4018;
    wire [2:0] _4039;
    wire [2:0] _131;
    reg [2:0] _4022;
    wire _4126;
    wire _4125;
    wire _4127;
    wire [2:0] _4129;
    wire [2:0] _4057;
    wire _4053;
    wire _4054;
    wire _4051;
    wire _4055;
    wire [2:0] _4058;
    wire _4048;
    wire _4049;
    wire _4047;
    wire _4050;
    wire [2:0] _4060;
    wire _4041;
    wire [2:0] _4046;
    wire _4040;
    wire [2:0] _4061;
    wire [2:0] _132;
    reg [2:0] _4044;
    wire _4121;
    wire _4120;
    wire _4122;
    wire [2:0] _4124;
    wire _4130;
    wire [2:0] _4131;
    wire [2:0] _4079;
    wire _4075;
    wire _4076;
    wire _4073;
    wire _4077;
    wire [2:0] _4080;
    wire _4070;
    wire _4071;
    wire _4069;
    wire _4072;
    wire [2:0] _4082;
    wire _4063;
    wire [2:0] _4068;
    wire _4062;
    wire [2:0] _4083;
    wire [2:0] _133;
    reg [2:0] _4066;
    wire _4114;
    wire _4113;
    wire _4115;
    wire [2:0] _4117;
    wire [2:0] _4101;
    wire _4097;
    wire _4098;
    wire _4095;
    wire _4099;
    wire [2:0] _4102;
    wire _4092;
    wire _4093;
    wire _4091;
    wire _4094;
    wire [2:0] _4104;
    wire _4085;
    wire [2:0] _4090;
    wire _4084;
    wire [2:0] _4105;
    wire [2:0] _134;
    reg [2:0] _4088;
    wire _4109;
    wire _4108;
    wire _4110;
    wire [2:0] _4112;
    wire _4118;
    wire [2:0] _4119;
    wire _4132;
    wire [2:0] _4133;
    wire _4160;
    wire [2:0] _4161;
    wire [2:0] _4162;
    wire [2:0] _4211;
    wire [2:0] _4106;
    wire _4212;
    wire [28:0] _4215;
    wire [31:0] _4217;
    wire [47:0] _4218;
    reg [47:0] _4221;
    wire [47:0] _135;
    reg [47:0] _4245;
    wire [2:0] _4238;
    wire [3:0] _4228;
    wire [3:0] _4226;
    wire [3:0] _4229;
    wire _3083;
    wire _3741;
    wire _3742;
    wire _4224;
    wire [3:0] _4230;
    reg [3:0] _4233;
    wire [3:0] _136;
    wire _3732;
    wire _4222;
    wire _138;
    wire _4223;
    wire [2:0] _4239;
    wire [2:0] _139;
    reg [2:0] _4236;
    reg [47:0] _4288;
    wire [4:0] _4500;
    wire _4501;
    wire _4502;
    reg [7:0] _4503;
    wire [4:0] _4494;
    wire _4495;
    wire _4496;
    reg [7:0] _4497;
    wire [4:0] _4488;
    wire _4489;
    wire _4490;
    reg [7:0] _4491;
    wire [4:0] _4482;
    wire _4483;
    wire _4484;
    reg [7:0] _4485;
    wire [4:0] _4476;
    wire _4477;
    wire _4478;
    reg [7:0] _4479;
    wire [4:0] _4470;
    wire _4471;
    wire _4472;
    reg [7:0] _4473;
    wire [4:0] _4464;
    wire _4465;
    wire _4466;
    reg [7:0] _4467;
    wire [4:0] _4458;
    wire _4459;
    wire _4460;
    reg [7:0] _4461;
    wire [4:0] _4452;
    wire _4453;
    wire _4454;
    reg [7:0] _4455;
    wire [4:0] _4446;
    wire _4447;
    wire _4448;
    reg [7:0] _4449;
    wire [4:0] _4440;
    wire _4441;
    wire _4442;
    reg [7:0] _4443;
    wire [4:0] _4434;
    wire _4435;
    wire _4436;
    reg [7:0] _4437;
    wire [4:0] _4428;
    wire _4429;
    wire _4430;
    reg [7:0] _4431;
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
    wire _4321;
    wire _4322;
    reg [7:0] _4323;
    wire [4:0] _4301;
    wire [4:0] _4302;
    wire [4:0] _4296;
    wire [4:0] _4297;
    wire [4:0] _4303;
    reg [4:0] _4306;
    wire [4:0] _142;
    wire _4315;
    wire _4316;
    reg [7:0] _4317;
    wire [4:0] _4310;
    wire [4:0] _4311;
    wire [4:0] _143;
    reg [4:0] _4300;
    reg [7:0] _4504;
    wire [31:0] _4505;
    wire [31:0] _4506;
    wire [31:0] _147;
    reg [31:0] ts_reg;
    wire [1:0] _3315;
    wire [1:0] _3311;
    wire [1:0] _3313;
    reg [1:0] _3316;
    reg _3306;
    reg [1:0] _3319;
    reg _3280;
    wire _4507;
    wire _4508;
    wire _4509;
    wire [7:0] _4581;
    wire [7:0] _4582;
    wire [7:0] _4531;
    wire [7:0] _4530;
    wire [7:0] _4532;
    wire [7:0] _4528;
    wire [7:0] _4527;
    wire [7:0] _4526;
    wire [7:0] _4525;
    reg [7:0] _4529;
    wire [7:0] _4533;
    wire [7:0] _4534;
    wire [7:0] _4523;
    wire [7:0] _4524;
    wire [7:0] _4535;
    wire [7:0] _4575;
    wire [7:0] _4576;
    wire [7:0] _4578;
    wire [7:0] _4580;
    wire [7:0] _157;
    reg [7:0] f_poe;
    wire [7:0] _4583;
    wire [7:0] _160;
    wire [7:0] _7109;
    reg _3223;
    wire _3221;
    wire _3220;
    wire _3218;
    wire _3219;
    wire _3217;
    wire _3216;
    wire _3215;
    wire [2:0] _3214;
    reg _3222;
    wire _3213;
    wire _3224;
    reg _3211;
    wire _3209;
    wire _3208;
    wire _3206;
    wire _3207;
    wire _3205;
    wire _3204;
    wire _3203;
    wire [2:0] _3202;
    reg _3210;
    wire _3201;
    wire _3212;
    reg _3199;
    wire _3197;
    wire _3196;
    wire _3194;
    wire _3195;
    wire _3193;
    wire _3192;
    wire _3191;
    wire [2:0] _3190;
    reg _3198;
    wire _3189;
    wire _3200;
    reg _3187;
    wire _3185;
    wire _3184;
    wire _3182;
    wire _3183;
    wire _3181;
    wire _3180;
    wire _3179;
    wire [2:0] _3178;
    reg _3186;
    wire _3177;
    wire _3188;
    reg _3175;
    wire _3173;
    wire _3172;
    wire _3170;
    wire _3171;
    wire _3169;
    wire _3168;
    wire _3167;
    wire [2:0] _3166;
    reg _3174;
    wire _3165;
    wire _3176;
    reg _3163;
    wire _3161;
    wire _3160;
    wire _3158;
    wire _3159;
    wire _3157;
    wire _3156;
    wire _3155;
    wire [2:0] _3154;
    reg _3162;
    wire _3153;
    wire _3164;
    reg _3151;
    wire _3149;
    wire _3148;
    wire _3146;
    wire _3147;
    wire _3145;
    wire _3144;
    wire _3143;
    wire [2:0] _3142;
    reg _3150;
    wire _3141;
    wire _3152;
    wire _4602;
    wire _162;
    wire _4600;
    wire _4601;
    wire _4603;
    wire _4605;
    wire _163;
    reg _3137;
    wire _165;
    wire f_lane1_ck;
    wire _4624;
    wire _167;
    wire _4622;
    wire _4623;
    wire _4625;
    wire _4627;
    wire _168;
    reg _3133;
    wire _170;
    wire f_lane0_ck;
    reg _3139;
    wire _3129;
    wire _3128;
    wire _3126;
    wire _3127;
    wire _3125;
    wire _3124;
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
    wire [3:0] _4570;
    wire [7:0] _4572;
    wire [5:0] _4566;
    wire [7:0] _4568;
    wire [6:0] _4562;
    wire [7:0] _4564;
    wire [7:0] _4559;
    wire [7:0] _4558;
    reg [7:0] _4561;
    wire _4551;
    wire [7:0] _4565;
    wire _4550;
    wire [7:0] _4569;
    wire _4549;
    wire [7:0] _4573;
    wire _4536;
    wire f_a_tx_en;
    wire [7:0] _4574;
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
    wire [7:0] _4520;
    wire [7:0] _4519;
    wire [7:0] _4521;
    wire [7:0] _4517;
    wire [7:0] _4516;
    wire [7:0] _4515;
    wire [7:0] _4514;
    reg [7:0] _4518;
    wire [7:0] f_a_mask;
    wire [7:0] _7074;
    wire [7:0] _7075;
    wire [7:0] _7086;
    wire [7:0] _7088;
    wire [7:0] _7105;
    wire _4511;
    wire f_drive;
    wire _4513;
    wire [7:0] _7106;
    wire _172;
    wire _174;
    wire _2783;
    wire _2784;
    wire [6:0] _2779;
    wire _2780;
    wire [6:0] _2777;
    wire _2778;
    wire _2781;
    wire [31:0] _176;
    wire [31:0] _7067;
    wire [31:0] _4739;
    wire [30:0] _4737;
    wire [31:0] _4738;
    wire [31:0] _4740;
    wire [30:0] _4734;
    wire [31:0] _4735;
    wire [30:0] _4727;
    wire [31:0] _4728;
    wire [31:0] _4730;
    wire [30:0] _4724;
    wire [31:0] _4725;
    wire [30:0] _4717;
    wire [31:0] _4718;
    wire [31:0] _4720;
    wire [30:0] _4714;
    wire [31:0] _4715;
    wire [30:0] _4707;
    wire [31:0] _4708;
    wire [31:0] _4710;
    wire [30:0] _4704;
    wire [31:0] _4705;
    wire [30:0] _4697;
    wire [31:0] _4698;
    wire [31:0] _4700;
    wire [30:0] _4694;
    wire [31:0] _4695;
    wire [30:0] _4687;
    wire [31:0] _4688;
    wire [31:0] _4690;
    wire [30:0] _4684;
    wire [31:0] _4685;
    wire [30:0] _4677;
    wire [31:0] _4678;
    wire [31:0] _4680;
    wire [30:0] _4674;
    wire [31:0] _4675;
    wire [30:0] _4667;
    wire [31:0] _4668;
    wire [31:0] _4670;
    wire [30:0] _4664;
    wire [31:0] _4665;
    wire [7:0] _4658;
    wire [7:0] _4657;
    wire [7:0] _4656;
    wire [7:0] _4655;
    wire [7:0] _4654;
    wire [7:0] _4653;
    wire [7:0] _4652;
    wire [7:0] _4651;
    wire [7:0] _4650;
    wire [7:0] _4649;
    wire [7:0] _4648;
    wire [7:0] _4647;
    wire [7:0] _4646;
    wire [7:0] _4645;
    wire [7:0] _4644;
    wire [7:0] _4643;
    wire [3:0] _4640;
    wire [3:0] _4642;
    reg [7:0] _4659;
    wire [31:0] _4660;
    wire _4637;
    wire _4638;
    wire [31:0] _4742;
    wire [31:0] _4635;
    wire [31:0] _4743;
    wire [31:0] _177;
    reg [31:0] _4633;
    wire [31:0] _4661;
    wire _4662;
    wire [31:0] _4671;
    wire _4672;
    wire [31:0] _4681;
    wire _4682;
    wire [31:0] _4691;
    wire _4692;
    wire [31:0] _4701;
    wire _4702;
    wire [31:0] _4711;
    wire _4712;
    wire [31:0] _4721;
    wire _4722;
    wire [31:0] _4731;
    wire _4732;
    wire [31:0] _4741;
    wire [31:0] _7068;
    wire f_sw_match;
    wire _7070;
    wire _7072;
    wire _7061;
    wire _7062;
    wire _7064;
    wire _7066;
    wire [12:0] _4746;
    wire [12:0] _4747;
    wire [12:0] _4745;
    wire [12:0] _4748;
    wire [12:0] _178;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7057;
    wire _180;
    wire _7051;
    wire _7052;
    wire _7053;
    wire _7054;
    wire _7059;
    wire _4629;
    wire [1:0] _7043;
    wire [1:0] _7039;
    wire _7030;
    wire [1:0] _7032;
    wire _7029;
    wire [1:0] _7034;
    wire _7028;
    wire [1:0] _7036;
    wire [1:0] _7037;
    wire [7:0] _1815;
    wire _1817;
    wire _1808;
    wire [15:0] _1803;
    wire _1804;
    wire _1805;
    wire _1802;
    wire _1806;
    wire _1809;
    wire [3:0] _1799;
    wire _1801;
    wire _1810;
    wire _1797;
    wire _1793;
    wire _1794;
    wire _1791;
    wire _1795;
    wire _1798;
    wire _1789;
    wire [15:0] _1784;
    wire _1785;
    wire _1782;
    wire _1786;
    wire _1780;
    wire _1787;
    wire _1790;
    wire [1:0] _1779;
    reg _1811;
    wire _1778;
    wire _1812;
    wire [15:0] _1763;
    wire _1765;
    wire [16:0] _1758;
    wire [15:0] _1753;
    wire [15:0] _1751;
    wire [15:0] _1750;
    wire _1748;
    wire _1749;
    wire [15:0] _1752;
    wire [15:0] _1754;
    wire [16:0] _1755;
    wire [16:0] _1756;
    reg [16:0] _1759;
    wire _1760;
    wire _1761;
    wire [15:0] _1743;
    wire _1745;
    wire [13:0] _1735;
    wire [16:0] _1736;
    wire [15:0] _1732;
    wire [15:0] _1730;
    wire [15:0] _1729;
    wire _1727;
    wire _1728;
    wire [15:0] _1731;
    wire [15:0] _1733;
    wire [16:0] _1734;
    wire [16:0] _1737;
    reg [16:0] _1740;
    wire [16:0] _1725;
    wire _1741;
    wire _1742;
    wire _1746;
    wire _1762;
    wire [1:0] _1667;
    reg [15:0] _1722;
    wire _1724;
    wire _1766;
    wire [7:0] _1716;
    wire _1718;
    wire _1719;
    wire _1715;
    wire _1720;
    wire [7:0] _1709;
    wire [7:0] _1707;
    wire [7:0] _1708;
    wire [7:0] _1710;
    wire _1712;
    wire _1713;
    wire _1721;
    wire _1767;
    wire _1777;
    wire _1813;
    wire _1814;
    wire _1818;
    wire f_fire3;
    wire [7:0] _1236;
    wire _1238;
    wire _1224;
    wire _1220;
    wire _1221;
    wire _1218;
    wire _1222;
    wire _1225;
    wire [3:0] _1215;
    wire _1217;
    wire _1226;
    wire _1210;
    wire _1206;
    wire _1207;
    wire _1204;
    wire _1208;
    wire _1211;
    wire _1202;
    wire [15:0] _1197;
    wire _1198;
    wire _1192;
    wire _1199;
    wire _1190;
    wire _1200;
    wire _1203;
    wire [1:0] _1189;
    reg _1227;
    wire _1188;
    wire _1228;
    wire [15:0] _1051;
    wire _1053;
    wire [15:0] _1041;
    wire [15:0] _1039;
    wire [15:0] _1038;
    wire _1036;
    wire _1037;
    wire [15:0] _1040;
    wire [15:0] _1042;
    wire [16:0] _1043;
    wire [16:0] _1044;
    reg [16:0] _1047;
    wire _1048;
    wire _1049;
    wire [15:0] _1031;
    wire _1033;
    wire [16:0] _1024;
    wire [15:0] _664;
    wire [15:0] _659;
    wire [15:0] _658;
    wire _656;
    wire _657;
    wire [15:0] _660;
    wire [15:0] _665;
    wire [16:0] _666;
    wire [16:0] _1025;
    reg [16:0] _1028;
    wire [16:0] _646;
    wire _1029;
    wire _1030;
    wire _1034;
    wire _1050;
    wire [1:0] _632;
    reg [15:0] _642;
    wire _644;
    wire _1054;
    wire [7:0] _626;
    wire _628;
    wire _629;
    wire _616;
    wire _630;
    wire [7:0] _609;
    wire [7:0] _607;
    wire [7:0] _608;
    wire [7:0] _610;
    wire _612;
    wire [127:0] _593;
    wire _7018;
    wire [127:0] _7019;
    wire [2:0] _7010;
    wire [2:0] _7012;
    wire [2:0] _7006;
    wire _7001;
    wire [2:0] _7003;
    wire [7:0] _3297;
    wire _3299;
    wire _3300;
    wire _3295;
    wire _3296;
    wire f_unexp_now;
    wire _4752;
    wire _4753;
    wire _4755;
    wire _4756;
    wire _4751;
    wire _4749;
    wire _4757;
    wire _181;
    reg _3292;
    wire _3293;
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
    wire _716;
    wire _720;
    wire _714;
    wire _721;
    wire _709;
    wire [5:0] _704;
    wire [5:0] _4806;
    wire [5:0] _182;
    reg [5:0] f_pf_loc;
    wire [5:0] _4798;
    wire [5:0] _4797;
    wire [5:0] _4799;
    wire _4795;
    wire _4794;
    wire _4796;
    wire [5:0] _4800;
    wire [5:0] _4791;
    wire [5:0] _4790;
    wire [5:0] _4792;
    wire _4788;
    wire _4787;
    wire _4789;
    wire [5:0] _4793;
    wire _1771;
    wire _1770;
    wire _1772;
    wire _1773;
    wire _1774;
    wire [3:0] _1768;
    reg _1775;
    wire _1776;
    wire _4785;
    wire _4783;
    wire _4781;
    wire _1059;
    wire _1058;
    wire _1060;
    wire _1064;
    wire _1065;
    wire [3:0] _1056;
    reg _1180;
    wire _1181;
    wire _4780;
    wire _4782;
    wire _4784;
    wire _4786;
    wire [5:0] _4801;
    wire _4802;
    wire _4803;
    wire _4779;
    wire _4804;
    wire _4774;
    wire _4775;
    wire _4776;
    wire _4769;
    wire _4770;
    wire _4771;
    wire _4764;
    wire _4765;
    wire _4766;
    wire [5:0] _184;
    wire [5:0] _4773;
    wire [5:0] _4768;
    wire [5:0] _4763;
    wire [7:0] _1600;
    wire _1602;
    wire _1593;
    wire _1589;
    wire _1590;
    wire _1587;
    wire _1591;
    wire _1594;
    wire [3:0] _1584;
    wire _1586;
    wire _1595;
    wire _1582;
    wire _1578;
    wire _1579;
    wire _1576;
    wire _1580;
    wire _1583;
    wire _1574;
    wire [15:0] _1569;
    wire _1570;
    wire _1564;
    wire _1571;
    wire _1562;
    wire _1572;
    wire _1575;
    wire [1:0] _1561;
    reg _1596;
    wire _1560;
    wire _1597;
    wire _1553;
    wire _1552;
    wire _1554;
    wire _1555;
    wire _1556;
    wire [3:0] _1550;
    reg _1557;
    wire _1558;
    wire [15:0] _1545;
    wire _1547;
    wire [15:0] _1535;
    wire [15:0] _1533;
    wire [15:0] _1532;
    wire _1530;
    wire _1531;
    wire [15:0] _1534;
    wire [15:0] _1536;
    wire [16:0] _1537;
    wire [16:0] _1538;
    reg [16:0] _1541;
    wire _1542;
    wire _1543;
    wire [15:0] _1525;
    wire _1527;
    wire [16:0] _1518;
    wire [15:0] _1468;
    wire [15:0] _1463;
    wire [15:0] _1462;
    wire _1460;
    wire _1461;
    wire [15:0] _1464;
    wire [15:0] _1469;
    wire [16:0] _1470;
    wire [16:0] _1519;
    reg [16:0] _1522;
    wire [16:0] _1458;
    wire _1523;
    wire _1524;
    wire _1528;
    wire _1544;
    wire [1:0] _1454;
    reg [15:0] _1455;
    wire _1457;
    wire _1548;
    wire [7:0] _1448;
    wire _1450;
    wire _1451;
    wire _1447;
    wire _1452;
    wire [7:0] _1441;
    wire [7:0] _1439;
    wire [7:0] _1440;
    wire [7:0] _1442;
    wire _1444;
    wire _1445;
    wire _1453;
    wire _1549;
    wire _1559;
    wire _1598;
    wire _1599;
    wire _1603;
    wire f_fire2;
    wire [1:0] _1607;
    wire _1270;
    wire f_valid3;
    wire [7:0] _1260;
    wire f_valid2;
    wire [7:0] _1254;
    wire [7:0] _1248;
    wire [7:0] _1242;
    wire [7:0] _1243;
    wire [7:0] _1249;
    wire [7:0] _1255;
    wire [7:0] f_relevant;
    wire [7:0] _1262;
    wire _1264;
    wire _1265;
    wire f_amb_now;
    wire _1267;
    wire _1271;
    wire [7:0] _1234;
    wire [7:0] _4811;
    wire [7:0] _4812;
    wire _4808;
    wire [7:0] _4810;
    wire _4807;
    wire [7:0] _4813;
    wire [7:0] _4815;
    wire [7:0] _185;
    reg [7:0] _1233;
    wire [7:0] f_multi_eff;
    wire [7:0] _1434;
    wire _1436;
    wire _1427;
    wire _1423;
    wire _1424;
    wire _1421;
    wire _1425;
    wire _1428;
    wire [15:0] _1212;
    wire _4820;
    wire _4819;
    wire _4821;
    wire _4818;
    wire _4822;
    wire _4817;
    wire _4823;
    wire [14:0] _4816;
    wire [15:0] _4824;
    wire [15:0] _186;
    reg [15:0] _1214;
    wire [3:0] _1418;
    wire _1420;
    wire _1429;
    wire _1416;
    wire _1412;
    wire _1413;
    wire _1410;
    wire _1414;
    wire _1417;
    wire _1408;
    wire [15:0] _1403;
    wire _1404;
    wire _1398;
    wire _1405;
    wire _1396;
    wire _1406;
    wire _1409;
    wire [1:0] _1395;
    reg _1430;
    wire [1:0] _188;
    wire [1:0] _4825;
    wire [1:0] _189;
    reg [1:0] _1185;
    wire _1187;
    wire _1394;
    wire _1431;
    wire [7:0] _191;
    wire [7:0] _1175;
    wire [7:0] _1176;
    wire _1178;
    wire _4829;
    wire _4827;
    wire _4830;
    wire _4832;
    wire _4834;
    wire _192;
    reg _1174;
    wire f_flag15;
    wire [7:0] _5332;
    wire _5333;
    wire [7:0] _5298;
    wire [7:0] _5299;
    wire [15:0] _5300;
    wire [15:0] _5294;
    wire [14:0] _5292;
    wire [15:0] _5293;
    wire [15:0] _5295;
    wire [14:0] _5289;
    wire [15:0] _5290;
    wire [14:0] _5282;
    wire [15:0] _5283;
    wire [15:0] _5285;
    wire [14:0] _5279;
    wire [15:0] _5280;
    wire [14:0] _5272;
    wire [15:0] _5273;
    wire [15:0] _5275;
    wire [14:0] _5269;
    wire [15:0] _5270;
    wire [14:0] _5262;
    wire [15:0] _5263;
    wire [15:0] _5265;
    wire [14:0] _5259;
    wire [15:0] _5260;
    wire [14:0] _5252;
    wire [15:0] _5253;
    wire [15:0] _5255;
    wire [14:0] _5249;
    wire [15:0] _5250;
    wire [14:0] _5242;
    wire [15:0] _5243;
    wire [15:0] _5245;
    wire [14:0] _5239;
    wire [15:0] _5240;
    wire [14:0] _5232;
    wire [15:0] _5233;
    wire [15:0] _5235;
    wire [14:0] _5229;
    wire [15:0] _5230;
    wire [14:0] _5222;
    wire [15:0] _5223;
    wire [15:0] _5225;
    wire [14:0] _5219;
    wire [15:0] _5220;
    wire [15:0] _5215;
    wire [15:0] _5216;
    wire _5217;
    wire [15:0] _5226;
    wire _5227;
    wire [15:0] _5236;
    wire _5237;
    wire [15:0] _5246;
    wire _5247;
    wire [15:0] _5256;
    wire _5257;
    wire [15:0] _5266;
    wire _5267;
    wire [15:0] _5276;
    wire _5277;
    wire [15:0] _5286;
    wire _5287;
    wire [15:0] _5296;
    wire [7:0] _5210;
    wire [6:0] _5207;
    wire [7:0] _5209;
    wire [7:0] _5211;
    wire [6:0] _5204;
    wire [7:0] _5206;
    wire [6:0] _5197;
    wire [7:0] _5199;
    wire [7:0] _5201;
    wire [6:0] _5194;
    wire [7:0] _5196;
    wire [6:0] _5187;
    wire [7:0] _5189;
    wire [7:0] _5191;
    wire [6:0] _5184;
    wire [7:0] _5186;
    wire [6:0] _5177;
    wire [7:0] _5179;
    wire [7:0] _5181;
    wire [6:0] _5174;
    wire [7:0] _5176;
    wire [6:0] _5167;
    wire [7:0] _5169;
    wire [7:0] _5171;
    wire [6:0] _5164;
    wire [7:0] _5166;
    wire [6:0] _5157;
    wire [7:0] _5159;
    wire [7:0] _5161;
    wire [6:0] _5154;
    wire [7:0] _5156;
    wire [6:0] _5147;
    wire [7:0] _5149;
    wire [7:0] _5151;
    wire [6:0] _5144;
    wire [7:0] _5146;
    wire [6:0] _5137;
    wire [7:0] _5139;
    wire [7:0] _5141;
    wire [6:0] _5134;
    wire [7:0] _5136;
    reg [7:0] _5130;
    wire _4856;
    wire [7:0] _5131;
    wire [7:0] _4855;
    wire [7:0] _5132;
    wire _5133;
    wire [7:0] _5142;
    wire _5143;
    wire [7:0] _5152;
    wire _5153;
    wire [7:0] _5162;
    wire _5163;
    wire [7:0] _5172;
    wire _5173;
    wire [7:0] _5182;
    wire _5183;
    wire [7:0] _5192;
    wire _5193;
    wire [7:0] _5202;
    wire _5203;
    wire [7:0] _5212;
    wire [15:0] _5213;
    wire _4849;
    wire [15:0] _4852;
    wire _5304;
    wire [15:0] _5306;
    wire [15:0] _5302;
    wire [15:0] _5307;
    wire [15:0] _193;
    reg [15:0] _2796;
    wire _5323;
    wire _5319;
    wire _5317;
    wire _5318;
    wire _5320;
    wire _5315;
    wire _5321;
    wire _5325;
    wire _5327;
    wire _194;
    reg _4847;
    wire [15:0] _4853;
    reg [15:0] _5301;
    wire _5331;
    wire _5329;
    wire _5334;
    wire _4840;
    reg _4843;
    wire _4839;
    wire _4844;
    wire _5335;
    wire [1:0] _4835;
    wire _4837;
    wire _4838;
    wire _5337;
    wire _195;
    reg _1170;
    wire [15:0] _5344;
    wire [15:0] _5345;
    wire _5347;
    wire _5338;
    wire _5348;
    wire _5350;
    wire _5351;
    wire _5352;
    wire _5353;
    wire _5355;
    wire _5357;
    wire _196;
    reg _1167;
    wire [2:0] _198;
    wire [1:0] _1161;
    wire _1163;
    wire _1164;
    wire _1171;
    wire [7:0] _5358;
    wire [7:0] _5360;
    wire [7:0] _199;
    reg [7:0] f_prev_rx;
    wire [7:0] _1155;
    wire [7:0] _1156;
    wire [7:0] _1157;
    wire _1159;
    wire [15:0] _201;
    wire [15:0] _203;
    wire [15:0] _5398;
    wire [15:0] _5399;
    wire [15:0] _5400;
    wire _5402;
    wire _5373;
    wire _5374;
    wire _5376;
    wire _5377;
    wire _5378;
    wire _5379;
    wire _5381;
    wire _204;
    reg g_crc_bad;
    wire _5375;
    wire _5392;
    wire [5:0] _5390;
    wire _5391;
    wire _5393;
    wire _5394;
    wire _5395;
    wire _5396;
    wire _5397;
    wire _5385;
    wire _5383;
    wire _5382;
    wire _5384;
    wire _5386;
    wire _205;
    reg g_resid_chk;
    wire _5403;
    wire _5405;
    wire _5407;
    wire _206;
    reg _1151;
    wire f_flag13;
    wire _5411;
    wire _5409;
    wire _5412;
    wire _5414;
    wire _5416;
    wire _207;
    reg _1143;
    wire [15:0] _5423;
    wire [15:0] _5424;
    wire _5426;
    wire _5417;
    wire _5427;
    wire _5429;
    wire _5430;
    wire _5431;
    wire _5432;
    wire _5434;
    wire _5436;
    wire _208;
    reg _1140;
    wire [15:0] _210;
    wire [15:0] _212;
    wire [15:0] _5474;
    wire [15:0] _5475;
    wire [15:0] _5476;
    wire _5478;
    wire _5449;
    wire _5450;
    wire _5452;
    wire _5453;
    wire _5454;
    wire _5455;
    wire _5457;
    wire _213;
    reg g_crc_bad_0;
    wire _5451;
    wire _5468;
    wire _5467;
    wire _5469;
    wire _5470;
    wire _5471;
    wire _5472;
    wire _5473;
    wire _5461;
    wire _5459;
    wire _5458;
    wire _5460;
    wire _5462;
    wire _214;
    reg g_resid_chk_0;
    wire _5479;
    wire _5481;
    wire _5483;
    wire _215;
    reg _1137;
    wire [7:0] _217;
    wire [7:0] _1125;
    wire [7:0] _1126;
    wire [7:0] _219;
    wire [6:0] _1121;
    wire [7:0] _1122;
    wire _221;
    wire [7:0] _1123;
    wire [7:0] _1124;
    wire [7:0] _1127;
    wire f_match_a;
    wire _1117;
    wire _1115;
    wire _1113;
    wire _1111;
    wire _1109;
    wire _1107;
    wire _1105;
    wire _5498;
    wire _5496;
    wire _5499;
    wire _5500;
    wire [7:0] _5547;
    wire [7:0] _5549;
    wire [7:0] _222;
    reg [7:0] _1103;
    wire _1104;
    wire _1106;
    wire _1108;
    wire _1110;
    wire _1112;
    wire _1114;
    wire _1116;
    wire _1118;
    wire _5490;
    wire _5489;
    wire _5491;
    wire _5486;
    wire _5485;
    wire _5487;
    wire _5492;
    wire _5493;
    wire _5494;
    wire _5551;
    wire _223;
    reg _1100;
    wire _1119;
    wire _1096;
    wire _1094;
    wire _1092;
    wire _1090;
    wire _1088;
    wire _1086;
    wire _1084;
    wire _1083;
    wire _1085;
    wire _1087;
    wire _1089;
    wire _1091;
    wire _1093;
    wire _1095;
    wire _1097;
    wire _225;
    wire f_flag6;
    wire [5:0] _5589;
    wire [5:0] _5587;
    wire [5:0] _5590;
    wire [5:0] _5583;
    wire [5:0] _5584;
    wire _5579;
    wire _5573;
    wire _5574;
    wire _5562;
    wire _5561;
    wire _5563;
    wire _5556;
    wire _5557;
    wire _5564;
    wire _5553;
    wire _5552;
    wire _5554;
    wire _5555;
    wire _5566;
    wire _226;
    reg _5560;
    wire _5575;
    wire _5572;
    wire _5576;
    wire _5569;
    wire _5570;
    wire _5310;
    wire _5308;
    wire _5309;
    wire _5311;
    reg _5314;
    wire _5567;
    wire _5568;
    wire _5571;
    wire _5577;
    wire _227;
    wire _5580;
    wire _5578;
    wire _5581;
    wire [5:0] _5592;
    reg [5:0] _5595;
    wire [5:0] f_rx_rc;
    wire _4290;
    wire _4307;
    wire _230;
    wire _4308;
    wire _4293;
    wire _4291;
    wire _5602;
    wire _5598;
    wire _5596;
    wire _5597;
    wire _5599;
    wire _5603;
    wire f_rx_push;
    wire _4292;
    wire _4294;
    wire _5585;
    wire [5:0] _5591;
    wire [5:0] _5604;
    reg [5:0] _5607;
    wire [5:0] f_rx_used;
    wire _1082;
    wire _1078;
    wire [6:0] _5627;
    wire [7:0] _5628;
    wire [3:0] _5623;
    wire [7:0] _5624;
    wire [5:0] _5620;
    wire [7:0] _5621;
    wire [6:0] _5617;
    wire [7:0] _5618;
    wire [1:0] _4555;
    wire _4553;
    wire [1:0] _4556;
    reg [7:0] _5626;
    wire [7:0] _5629;
    wire _5615;
    wire _5614;
    wire _5613;
    wire _5612;
    wire _5611;
    wire _5610;
    wire _5609;
    wire _5608;
    wire [7:0] _5616;
    wire [7:0] _5127;
    reg [7:0] _5630;
    wire [7:0] _5631;
    wire [7:0] _233;
    reg [7:0] f_tx_sr;
    wire _1074;
    wire [7:0] _235;
    wire [7:0] _5644;
    wire [7:0] _237;
    wire _239;
    wire [7:0] _5645;
    wire [7:0] _5642;
    wire [1:0] _5638;
    wire [1:0] _5637;
    wire [1:0] _5639;
    wire [1:0] _5635;
    wire [1:0] _5634;
    wire [1:0] _5633;
    wire [1:0] _5632;
    reg [1:0] _5636;
    wire [1:0] _5640;
    reg [7:0] _5646;
    wire [7:0] _5647;
    wire [7:0] _240;
    reg [7:0] _1068;
    wire _1070;
    wire f_tx_head_mark;
    wire _5654;
    wire _5656;
    wire _5651;
    wire _5649;
    wire _5652;
    wire _5653;
    wire _5657;
    wire _241;
    reg f_tx_last;
    wire _1387;
    wire _1386;
    wire _1388;
    wire _1389;
    wire _1390;
    wire [3:0] _1384;
    reg _1391;
    wire _1392;
    wire [15:0] _1379;
    wire _1381;
    wire [15:0] _1369;
    wire [15:0] _1367;
    wire [15:0] _1366;
    wire _1364;
    wire _1365;
    wire [15:0] _1368;
    wire [15:0] _1370;
    wire [16:0] _1371;
    wire [16:0] _1372;
    reg [16:0] _1375;
    wire _1376;
    wire _1377;
    wire [15:0] _1359;
    wire _1361;
    wire [16:0] _1352;
    wire [15:0] _1302;
    wire [15:0] _1297;
    wire [15:0] _1296;
    wire _1294;
    wire _1295;
    wire [15:0] _1298;
    wire [15:0] _1303;
    wire [16:0] _1304;
    wire [16:0] _1353;
    reg [16:0] _1356;
    wire [16:0] _1292;
    wire _1357;
    wire _1358;
    wire _1362;
    wire _1378;
    wire [15:0] _5689;
    wire _5682;
    wire [15:0] _5683;
    wire [15:0] _5679;
    wire _5675;
    wire _5676;
    wire _5677;
    wire [15:0] _5680;
    wire _5672;
    wire _5673;
    wire [15:0] _5684;
    wire _5667;
    wire _5668;
    wire [15:0] _5690;
    wire [15:0] _5692;
    wire [15:0] _242;
    reg [15:0] _641;
    wire _1653;
    wire [2:0] _1655;
    wire _1650;
    wire [2:0] _1652;
    wire _1656;
    wire [2:0] _1657;
    wire _1645;
    wire [2:0] _1647;
    wire _1642;
    wire [2:0] _1644;
    wire _1648;
    wire [2:0] _1649;
    wire _1658;
    wire [2:0] _1659;
    wire _1635;
    wire [2:0] _1637;
    wire _1632;
    wire [2:0] _1634;
    wire _1638;
    wire [2:0] _1639;
    wire _1627;
    wire [2:0] _1629;
    wire [1:0] _5693;
    wire _5695;
    wire _5696;
    wire [127:0] _5697;
    wire [127:0] _243;
    reg [127:0] f_shadow3;
    wire [127:0] _1621;
    wire [7:0] _1622;
    wire [7:0] _1616;
    wire [7:0] _1615;
    wire _1613;
    wire _1614;
    wire [7:0] _1617;
    wire [7:0] _1623;
    wire _1624;
    wire [2:0] _1626;
    wire _1630;
    wire [2:0] _1631;
    wire _1640;
    wire [2:0] _1641;
    wire _1660;
    wire [2:0] _1661;
    reg [2:0] f_adjage3;
    wire _1509;
    wire [2:0] _1511;
    wire _1506;
    wire [2:0] _1508;
    wire _1512;
    wire [2:0] _1513;
    wire _1501;
    wire [2:0] _1503;
    wire _1498;
    wire [2:0] _1500;
    wire _1504;
    wire [2:0] _1505;
    wire _1514;
    wire [2:0] _1515;
    wire _1491;
    wire [2:0] _1493;
    wire _1488;
    wire [2:0] _1490;
    wire _1494;
    wire [2:0] _1495;
    wire _1483;
    wire [2:0] _1485;
    wire [7:0] _1478;
    wire [7:0] _1476;
    wire [1:0] _5698;
    wire _5700;
    wire _5701;
    wire [127:0] _5702;
    wire [127:0] _244;
    reg [127:0] f_shadow2;
    wire _5705;
    wire [127:0] _5706;
    wire [127:0] _5707;
    wire _5703;
    wire [127:0] _5708;
    wire [127:0] _245;
    reg [127:0] _597;
    wire [7:0] _1475;
    wire _1473;
    wire _1474;
    wire [7:0] _1477;
    wire [7:0] _1479;
    wire _1480;
    wire [2:0] _1482;
    wire _1486;
    wire [2:0] _1487;
    wire _1496;
    wire [2:0] _1497;
    wire _1516;
    wire [2:0] _1517;
    reg [2:0] f_adjage2;
    wire _1343;
    wire [2:0] _1345;
    wire _1340;
    wire [2:0] _1342;
    wire _1346;
    wire [2:0] _1347;
    wire _1335;
    wire [2:0] _1337;
    wire _1332;
    wire [2:0] _1334;
    wire _1338;
    wire [2:0] _1339;
    wire _1348;
    wire [2:0] _1349;
    wire _1325;
    wire [2:0] _1327;
    wire _1322;
    wire [2:0] _1324;
    wire _1328;
    wire [2:0] _1329;
    wire _1317;
    wire [2:0] _1319;
    wire [7:0] _1312;
    wire [7:0] _1310;
    wire [1:0] _5709;
    wire _5711;
    wire _5712;
    wire [127:0] _5713;
    wire [127:0] _246;
    reg [127:0] f_shadow1;
    wire _5716;
    wire [127:0] _5717;
    wire [127:0] _5718;
    wire _5714;
    wire [127:0] _5719;
    wire [127:0] _247;
    reg [127:0] _600;
    wire [7:0] _1309;
    wire _1307;
    wire _1308;
    wire [7:0] _1311;
    wire [7:0] _1313;
    wire _1314;
    wire [2:0] _1316;
    wire _1320;
    wire [2:0] _1321;
    wire _1330;
    wire [2:0] _1331;
    wire _1350;
    wire [2:0] _1351;
    reg [2:0] f_adjage1;
    wire _1013;
    wire [2:0] _1014;
    wire [2:0] _1010;
    wire [2:0] _1007;
    wire _5721;
    wire [2:0] _5723;
    wire _5720;
    wire [2:0] _5724;
    wire [2:0] _248;
    reg [2:0] f_tage0;
    wire _1002;
    wire _1003;
    wire _997;
    wire _1004;
    wire _1005;
    wire [2:0] _1008;
    wire _994;
    wire _995;
    wire _993;
    wire _996;
    wire [2:0] _1011;
    wire _990;
    wire _989;
    wire _991;
    wire _992;
    wire [2:0] _1015;
    wire _986;
    wire _987;
    wire [2:0] _1016;
    wire _984;
    wire [2:0] _1017;
    wire _979;
    wire [2:0] _980;
    wire [2:0] _976;
    wire [2:0] _973;
    wire _5726;
    wire [2:0] _5728;
    wire _5725;
    wire [2:0] _5729;
    wire [2:0] _249;
    reg [2:0] f_tage1;
    wire _968;
    wire _969;
    wire _963;
    wire _970;
    wire _971;
    wire [2:0] _974;
    wire _960;
    wire _961;
    wire _959;
    wire _962;
    wire [2:0] _977;
    wire _956;
    wire _955;
    wire _957;
    wire _958;
    wire [2:0] _981;
    wire _952;
    wire _953;
    wire [2:0] _982;
    wire _950;
    wire [2:0] _983;
    wire _1018;
    wire [2:0] _1019;
    wire _943;
    wire [2:0] _944;
    wire [2:0] _940;
    wire [2:0] _937;
    wire _5731;
    wire [2:0] _5733;
    wire _5730;
    wire [2:0] _5734;
    wire [2:0] _250;
    reg [2:0] f_tage2;
    wire _932;
    wire _933;
    wire _927;
    wire _934;
    wire _935;
    wire [2:0] _938;
    wire _924;
    wire _925;
    wire _923;
    wire _926;
    wire [2:0] _941;
    wire _920;
    wire _919;
    wire _921;
    wire _922;
    wire [2:0] _945;
    wire _916;
    wire _917;
    wire [2:0] _946;
    wire _914;
    wire [2:0] _947;
    wire _909;
    wire [2:0] _910;
    wire [2:0] _906;
    wire [2:0] _903;
    wire _5736;
    wire [2:0] _5738;
    wire _5735;
    wire [2:0] _5739;
    wire [2:0] _251;
    reg [2:0] f_tage3;
    wire _898;
    wire _899;
    wire _893;
    wire _900;
    wire _901;
    wire [2:0] _904;
    wire _890;
    wire _891;
    wire _889;
    wire _892;
    wire [2:0] _907;
    wire _886;
    wire _885;
    wire _887;
    wire _888;
    wire [2:0] _911;
    wire _882;
    wire _883;
    wire [2:0] _912;
    wire _880;
    wire [2:0] _913;
    wire _948;
    wire [2:0] _949;
    wire _1020;
    wire [2:0] _1021;
    wire _871;
    wire [2:0] _872;
    wire [2:0] _868;
    wire [2:0] _865;
    wire _5741;
    wire [2:0] _5743;
    wire _5740;
    wire [2:0] _5744;
    wire [2:0] _252;
    reg [2:0] f_tage4;
    wire _860;
    wire _861;
    wire _855;
    wire _862;
    wire _863;
    wire [2:0] _866;
    wire _852;
    wire _853;
    wire _851;
    wire _854;
    wire [2:0] _869;
    wire _848;
    wire _847;
    wire _849;
    wire _850;
    wire [2:0] _873;
    wire _844;
    wire _845;
    wire [2:0] _874;
    wire _842;
    wire [2:0] _875;
    wire _837;
    wire [2:0] _838;
    wire [2:0] _834;
    wire [2:0] _831;
    wire _5746;
    wire [2:0] _5748;
    wire _5745;
    wire [2:0] _5749;
    wire [2:0] _253;
    reg [2:0] f_tage5;
    wire _826;
    wire _827;
    wire _821;
    wire _828;
    wire _829;
    wire [2:0] _832;
    wire _818;
    wire _819;
    wire _817;
    wire _820;
    wire [2:0] _835;
    wire _814;
    wire _813;
    wire _815;
    wire _816;
    wire [2:0] _839;
    wire _810;
    wire _811;
    wire [2:0] _840;
    wire _808;
    wire [2:0] _841;
    wire _876;
    wire [2:0] _877;
    wire _801;
    wire [2:0] _802;
    wire [2:0] _798;
    wire [2:0] _795;
    wire _5751;
    wire [2:0] _5753;
    wire _5750;
    wire [2:0] _5754;
    wire [2:0] _254;
    reg [2:0] f_tage6;
    wire _790;
    wire _791;
    wire _785;
    wire _792;
    wire _793;
    wire [2:0] _796;
    wire _782;
    wire _783;
    wire _781;
    wire _784;
    wire [2:0] _799;
    wire _778;
    wire _777;
    wire _779;
    wire _780;
    wire [2:0] _803;
    wire _774;
    wire _775;
    wire [2:0] _804;
    wire _772;
    wire [2:0] _805;
    wire _767;
    wire [2:0] _768;
    wire [2:0] _764;
    wire [2:0] _761;
    wire _5756;
    wire [2:0] _5758;
    wire _5755;
    wire [2:0] _5759;
    wire [2:0] _255;
    reg [2:0] f_tage7;
    wire _744;
    wire _745;
    wire _739;
    wire _746;
    wire _759;
    wire [2:0] _762;
    wire _736;
    wire _737;
    wire _735;
    wire _738;
    wire [2:0] _765;
    wire _732;
    wire _731;
    wire _733;
    wire _734;
    wire [2:0] _769;
    wire _678;
    wire _679;
    wire [2:0] _770;
    wire [7:0] _674;
    wire [7:0] _672;
    wire [63:0] _5766;
    wire [63:0] _5765;
    wire [63:0] _5767;
    wire [63:0] _5764;
    wire [127:0] _5768;
    wire _5762;
    wire [127:0] _5763;
    wire [127:0] _5769;
    wire _5760;
    wire [127:0] _5770;
    wire [127:0] _256;
    reg [127:0] _603;
    wire [7:0] _671;
    wire _669;
    wire _670;
    wire [7:0] _673;
    wire [7:0] _675;
    wire _676;
    wire [2:0] _771;
    wire _806;
    wire [2:0] _807;
    wire _878;
    wire [2:0] _879;
    wire _1022;
    wire [2:0] _1023;
    reg [2:0] f_adjage0;
    reg [2:0] _5686;
    wire [2:0] _5688;
    wire [15:0] _6933;
    wire _6929;
    wire [15:0] _6930;
    wire [15:0] _6926;
    wire _6922;
    wire _6923;
    wire [8:0] _756;
    wire _757;
    wire [5:0] _754;
    wire [5:0] _753;
    wire _755;
    wire [8:0] _748;
    wire [8:0] _5771;
    wire [8:0] _5772;
    wire [8:0] _5774;
    wire [8:0] _257;
    reg [8:0] _749;
    wire [2:0] _750;
    wire _752;
    reg f_tick;
    wire _6924;
    wire [15:0] _6927;
    wire [2:0] _5776;
    wire [2:0] _5777;
    wire [2:0] _5779;
    wire [2:0] _258;
    reg [2:0] f_ent_rst;
    wire _6919;
    wire [1:0] _725;
    wire _727;
    wire _728;
    wire _723;
    wire _729;
    wire [1:0] _686;
    wire _688;
    wire _689;
    wire _683;
    wire _260;
    wire _681;
    wire _684;
    wire _690;
    wire f_pre_fix;
    wire _6920;
    wire [15:0] _6931;
    wire [2:0] _5785;
    wire [2:0] _5786;
    wire [2:0] _5788;
    wire [2:0] _5789;
    wire [2:0] _261;
    reg [2:0] f_pf_got;
    wire [1:0] _6912;
    wire _6914;
    wire _6901;
    wire _2745;
    wire _2746;
    wire _2740;
    wire _2737;
    wire _2738;
    wire _2734;
    wire _2735;
    wire _6897;
    wire _6895;
    wire _2688;
    wire _2683;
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
    wire _2424;
    wire _2421;
    wire [13:0] _2412;
    wire [15:0] _2413;
    wire [14:0] _2409;
    wire [15:0] _2410;
    wire [15:0] _2414;
    wire [14:0] _2406;
    wire [15:0] _2407;
    wire _2404;
    wire [15:0] _2415;
    reg [15:0] _2418;
    wire _2419;
    wire _2403;
    wire _2420;
    wire _2395;
    wire [17:0] _2372;
    wire [18:0] _2368;
    wire [18:0] _2366;
    reg [18:0] _2369;
    wire _2370;
    wire _2371;
    wire [18:0] _2373;
    wire [17:0] _2364;
    wire _2362;
    wire _2363;
    wire [18:0] _2365;
    wire _2374;
    wire [17:0] _2359;
    wire _2354;
    wire _2353;
    wire _2355;
    wire [16:0] _2349;
    wire _2342;
    wire [1:0] _2343;
    wire [3:0] _2344;
    wire [7:0] _2345;
    wire [15:0] _2346;
    wire [16:0] _2347;
    wire [16:0] _2340;
    wire [16:0] _2348;
    wire _2333;
    wire _6802;
    wire _6799;
    wire _6800;
    wire _6801;
    wire _2398;
    wire _2399;
    wire [15:0] _2339;
    wire [15:0] _6785;
    wire [15:0] _6786;
    wire [15:0] _6787;
    wire [15:0] _6789;
    wire [15:0] _6791;
    wire _5821;
    wire [16:0] _5813;
    reg [16:0] _5816;
    wire [16:0] _5808;
    wire [16:0] _5807;
    wire [16:0] _5809;
    reg [16:0] _5812;
    wire [7:0] _263;
    wire [8:0] _5825;
    wire [7:0] _5827;
    wire [7:0] _5828;
    wire [7:0] _5829;
    wire [7:0] _5831;
    wire [7:0] _264;
    reg [7:0] _5798;
    wire [8:0] _5824;
    wire [8:0] _5826;
    wire _5832;
    wire _5833;
    wire _5834;
    wire _5836;
    wire _265;
    reg g_extra;
    wire [16:0] _5817;
    wire [16:0] _5803;
    wire _5818;
    wire _5801;
    wire _5800;
    wire _5802;
    wire _5819;
    wire _5822;
    wire _5799;
    wire _5823;
    wire [15:0] _6793;
    wire _5794;
    wire _6782;
    wire _6775;
    wire _3540;
    wire _2453;
    wire _2452;
    wire _2451;
    wire _2450;
    wire _2449;
    wire _2448;
    wire _2447;
    wire _4598;
    wire _4591;
    wire _5837;
    wire _4584;
    wire _4585;
    wire _4586;
    wire _5839;
    wire _266;
    reg g_ck_slot;
    wire _4589;
    wire _268;
    wire _4587;
    wire _4588;
    wire _4590;
    wire _4592;
    wire _4596;
    wire _4597;
    wire f_strobe1;
    wire _4620;
    wire _4613;
    wire _6750;
    wire _5870;
    wire _5871;
    wire _269;
    reg _5842;
    wire _6737;
    wire _6735;
    wire _6736;
    reg _6738;
    wire [2:0] _271;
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
    wire _5866;
    wire _5865;
    wire _5864;
    wire _5863;
    wire _5862;
    wire _5861;
    wire _5860;
    wire _5856;
    wire _5855;
    wire _5854;
    wire _5853;
    wire _5852;
    wire _5851;
    wire _5850;
    wire _5880;
    wire _5882;
    wire _5884;
    wire _272;
    reg _2687;
    wire [7:0] _5888;
    wire [7:0] _273;
    reg [7:0] _5887;
    wire [7:0] _274;
    wire _5843;
    wire _5844;
    wire [7:0] _5845;
    wire _275;
    wire _3515;
    wire [5:0] _6511;
    wire [5:0] _6509;
    wire [5:0] _6512;
    wire _2954;
    wire _4929;
    wire _4926;
    wire _277;
    wire _4927;
    wire _6505;
    wire _2985;
    wire _2986;
    wire _2209;
    wire [2:0] _2203;
    wire _2198;
    wire g_tx_bit;
    wire _2199;
    wire _2200;
    wire _2201;
    wire [2:0] _2204;
    wire _2206;
    wire _2207;
    wire _2172;
    wire _2208;
    wire _2210;
    reg _2213;
    wire _2165;
    wire [5:0] _2156;
    wire _2157;
    wire _2158;
    wire [9:0] _2152;
    wire _2154;
    wire _2155;
    wire _2159;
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
    wire _5919;
    wire _5920;
    wire _278;
    reg _5891;
    wire _5932;
    wire _5930;
    wire _5931;
    reg _5933;
    wire _5934;
    wire _5935;
    wire _5927;
    wire _5924;
    wire _5921;
    wire _5922;
    wire _5925;
    wire _5926;
    wire _5928;
    wire _5936;
    wire _5938;
    wire _5940;
    wire _5942;
    wire _5944;
    wire _279;
    reg f_lane1_out;
    wire _2903;
    wire _2904;
    wire _2091;
    wire _2088;
    wire [13:0] _2079;
    wire [15:0] _2080;
    wire [14:0] _2076;
    wire [15:0] _2077;
    wire [15:0] _2081;
    wire [14:0] _2073;
    wire [15:0] _2074;
    wire _2071;
    wire [15:0] _2082;
    reg [15:0] _2085;
    wire _2086;
    wire _2070;
    wire _2087;
    wire _2062;
    wire [17:0] _2039;
    wire [18:0] _2033;
    reg [18:0] _2036;
    wire _2037;
    wire _2038;
    wire [18:0] _2040;
    wire [17:0] _2031;
    wire _2029;
    wire _2030;
    wire [18:0] _2032;
    wire _2041;
    wire [17:0] _2026;
    wire _2021;
    wire _2020;
    wire _2022;
    wire [16:0] _2016;
    wire _2009;
    wire [1:0] _2010;
    wire [3:0] _2011;
    wire [7:0] _2012;
    wire [15:0] _2013;
    wire [16:0] _2014;
    wire [16:0] _2007;
    wire [16:0] _2015;
    wire _2000;
    wire _6418;
    wire _6415;
    wire _6416;
    wire _6417;
    wire _2065;
    wire _2066;
    wire [15:0] _2006;
    wire [15:0] _6401;
    wire [15:0] _6402;
    wire [15:0] _6403;
    wire [15:0] _6405;
    wire [15:0] _6407;
    wire _5976;
    wire [16:0] _5968;
    reg [16:0] _5971;
    wire [16:0] _5962;
    wire [16:0] _5964;
    reg [16:0] _5967;
    wire [7:0] _281;
    wire [8:0] _5980;
    wire [7:0] _5982;
    wire [7:0] _5983;
    wire [7:0] _5984;
    wire [7:0] _5986;
    wire [7:0] _282;
    reg [7:0] _5953;
    wire [8:0] _5979;
    wire [8:0] _5981;
    wire _5987;
    wire _5988;
    wire _5989;
    wire _5991;
    wire _283;
    reg g_extra_0;
    wire [16:0] _5972;
    wire [16:0] _5958;
    wire _5973;
    wire _5956;
    wire _5955;
    wire _5957;
    wire _5974;
    wire _5977;
    wire _5954;
    wire _5978;
    wire [15:0] _6409;
    wire _5949;
    wire _6398;
    wire _6391;
    wire _3547;
    wire _3521;
    wire [2:0] _285;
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
    wire [7:0] _6007;
    wire [7:0] _6008;
    wire [7:0] _286;
    reg [7:0] g_lim;
    wire [15:0] _2148;
    wire [15:0] _288;
    wire [14:0] _5342;
    wire [15:0] _5343;
    wire [15:0] _6009;
    wire [15:0] _6010;
    wire [15:0] _6011;
    wire [15:0] _6013;
    wire [15:0] _289;
    reg [15:0] g_sr;
    wire [3:0] _5999;
    wire [3:0] _291;
    wire _6000;
    wire [3:0] _6001;
    wire [7:0] _6003;
    wire [5:0] _293;
    wire [7:0] _5997;
    wire [7:0] _6004;
    wire [15:0] _6005;
    wire _6006;
    wire _6034;
    wire [5:0] _6020;
    wire _6021;
    wire [9:0] _6016;
    wire _6018;
    wire _6014;
    wire _295;
    wire _6015;
    wire _6019;
    wire _6022;
    wire _6024;
    wire _6025;
    wire _6026;
    wire _6027;
    wire _6028;
    wire _6030;
    wire _6032;
    wire _296;
    reg g_len_cap;
    wire _6035;
    wire _6037;
    wire _297;
    reg g_len_known;
    wire [15:0] _2149;
    wire [15:0] _6342;
    wire [15:0] _6343;
    wire [15:0] _6344;
    wire _6317;
    wire _5915;
    wire _5914;
    wire _5913;
    wire _5912;
    wire _5911;
    wire _5910;
    wire _5909;
    wire _5905;
    wire _5904;
    wire _5903;
    wire _5902;
    wire _5901;
    wire _5900;
    wire _5899;
    wire [7:0] _2822;
    wire [7:0] _2821;
    wire [7:0] _2820;
    wire [7:0] _2819;
    wire [7:0] _2818;
    wire [7:0] _2817;
    wire [7:0] _2816;
    wire [7:0] _2815;
    wire [7:0] _2814;
    wire [7:0] _2813;
    wire [7:0] _2812;
    wire [7:0] _2811;
    wire [7:0] _2810;
    wire [7:0] _2809;
    wire [7:0] _2808;
    wire [127:0] _299;
    wire [7:0] _2807;
    reg [11:0] _2583;
    wire [11:0] _2752;
    wire [11:0] _6038;
    wire [11:0] _6039;
    wire [11:0] _300;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2753;
    wire [11:0] _2749;
    wire [11:0] _6040;
    wire [11:0] _6041;
    wire [11:0] _301;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2750;
    wire _1924;
    wire [11:0] _303;
    wire [12:0] _1912;
    wire _1918;
    wire _1919;
    wire _6045;
    wire _6046;
    wire _304;
    reg _2800;
    wire _6052;
    wire _6053;
    wire _306;
    wire _6047;
    wire _307;
    reg _6044;
    wire _6049;
    wire _2725;
    wire _2726;
    wire _2722;
    wire _2723;
    wire _2724;
    wire _2727;
    wire f_pkt_gh;
    wire _6050;
    wire _6054;
    wire _6056;
    wire _6058;
    wire _6060;
    wire _308;
    reg _2730;
    wire _6061;
    wire _309;
    wire _1920;
    wire _1921;
    wire _1922;
    wire _311;
    wire _1923;
    wire _1925;
    wire [11:0] _6062;
    wire [11:0] _312;
    reg [11:0] _2582;
    wire [11:0] _2751;
    wire [11:0] _2754;
    wire [11:0] _2755;
    wire [3:0] _6063;
    wire [3:0] _313;
    reg [3:0] _2806;
    reg [7:0] _2823;
    wire _2717;
    wire _2718;
    wire _2258;
    wire _2259;
    wire [12:0] _2253;
    wire [11:0] _315;
    wire [12:0] _2252;
    wire [12:0] f_pkt_addr1;
    wire _2255;
    wire _2256;
    wire [11:0] _317;
    wire [11:0] _6076;
    wire [11:0] _6077;
    wire [11:0] _6074;
    wire _6072;
    wire [11:0] _6075;
    wire _2244;
    wire f_pkt_wr1;
    wire _6065;
    wire _6067;
    wire _6069;
    wire _318;
    reg f_pkt_wv1;
    wire _2220;
    wire _2246;
    wire _2215;
    wire f_pkt_push1;
    wire _2247;
    wire f_pkt_acc1;
    wire [11:0] _6078;
    wire [11:0] _6080;
    wire [11:0] _319;
    reg [11:0] _2250;
    wire _2251;
    wire _2257;
    wire _2260;
    wire _2714;
    wire _2709;
    wire _2704;
    wire _6088;
    wire _6090;
    wire _320;
    reg _2702;
    wire _2698;
    wire _2699;
    wire _2703;
    wire _2705;
    wire _2710;
    wire _2715;
    wire f_pkt_tx_req1;
    wire _2719;
    wire _6114;
    wire [6:0] _1913;
    wire _6094;
    wire [6:0] _322;
    wire _6092;
    wire _6095;
    wire [6:0] _6097;
    wire [6:0] _6098;
    wire [6:0] _323;
    reg [6:0] _1915;
    wire [12:0] _1917;
    wire _2566;
    wire _2567;
    wire [12:0] _2561;
    wire [11:0] _325;
    wire [12:0] _2560;
    wire [12:0] f_pkt_addr0;
    wire _2563;
    wire _2564;
    wire [11:0] _327;
    wire [11:0] _6104;
    wire [11:0] _6101;
    wire _6099;
    wire [11:0] _6102;
    wire [11:0] _6105;
    wire [11:0] _6107;
    wire [11:0] _328;
    reg [11:0] _2558;
    wire _2559;
    wire _2565;
    wire _2568;
    wire [1:0] _6110;
    wire [1:0] _6112;
    wire [1:0] _329;
    reg [1:0] _2242;
    wire _2552;
    wire _2238;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2550;
    wire _2554;
    wire _2545;
    wire f_pkt_push0;
    wire _2555;
    wire f_pkt_acc0;
    wire _6116;
    wire _6118;
    wire _330;
    reg f_pkt_wv0;
    wire _2691;
    wire _2692;
    wire _2695;
    wire _2696;
    wire _2697;
    wire f_pkt_g1;
    wire _6119;
    wire _6121;
    wire _6123;
    wire _331;
    reg _2713;
    wire [7:0] _6127;
    wire [7:0] _332;
    reg [7:0] _6126;
    wire [7:0] _333;
    wire _5121;
    wire _5122;
    reg [8:0] _5123;
    wire _5115;
    wire _5116;
    reg [8:0] _5117;
    wire _5109;
    wire _5110;
    reg [8:0] _5111;
    wire _5103;
    wire _5104;
    reg [8:0] _5105;
    wire _5097;
    wire _5098;
    reg [8:0] _5099;
    wire _5091;
    wire _5092;
    reg [8:0] _5093;
    wire _5085;
    wire _5086;
    reg [8:0] _5087;
    wire _5079;
    wire _5080;
    reg [8:0] _5081;
    wire _5073;
    wire _5074;
    reg [8:0] _5075;
    wire _5067;
    wire _5068;
    reg [8:0] _5069;
    wire _5061;
    wire _5062;
    reg [8:0] _5063;
    wire _5055;
    wire _5056;
    reg [8:0] _5057;
    wire _5049;
    wire _5050;
    reg [8:0] _5051;
    wire _5043;
    wire _5044;
    reg [8:0] _5045;
    wire _5037;
    wire _5038;
    reg [8:0] _5039;
    wire _5031;
    wire _5032;
    reg [8:0] _5033;
    wire _5025;
    wire _5026;
    reg [8:0] _5027;
    wire _5019;
    wire _5020;
    reg [8:0] _5021;
    wire _5013;
    wire _5014;
    reg [8:0] _5015;
    wire _5007;
    wire _5008;
    reg [8:0] _5009;
    wire _5001;
    wire _5002;
    reg [8:0] _5003;
    wire _4995;
    wire _4996;
    reg [8:0] _4997;
    wire _4989;
    wire _4990;
    reg [8:0] _4991;
    wire _4983;
    wire _4984;
    reg [8:0] _4985;
    wire _4977;
    wire _4978;
    reg [8:0] _4979;
    wire _4971;
    wire _4972;
    reg [8:0] _4973;
    wire _4965;
    wire _4966;
    reg [8:0] _4967;
    wire _4959;
    wire _4960;
    reg [8:0] _4961;
    wire _4953;
    wire _4954;
    reg [8:0] _4955;
    wire _4947;
    wire _4948;
    reg [8:0] _4949;
    wire _4941;
    wire _4942;
    reg [8:0] _4943;
    wire [4:0] _6129;
    wire [4:0] _6130;
    wire [4:0] _334;
    reg [4:0] _4933;
    wire _4935;
    wire _4936;
    wire _6137;
    wire [7:0] _6138;
    wire [7:0] _6136;
    wire [7:0] _6139;
    wire [7:0] _335;
    reg [7:0] _6135;
    wire [7:0] _6214;
    wire [7:0] _6147;
    wire [7:0] _6145;
    wire [7:0] _6148;
    wire [7:0] _6149;
    wire [7:0] _336;
    reg [7:0] _6144;
    wire _4909;
    wire [7:0] _4911;
    wire _4907;
    wire [7:0] _4908;
    wire [7:0] _4912;
    wire [1:0] _4902;
    wire [7:0] _4904;
    wire [1:0] _4900;
    wire [7:0] _4901;
    wire [7:0] _4905;
    wire [2:0] _4895;
    wire [7:0] _4897;
    wire [2:0] _4893;
    wire [7:0] _4894;
    wire [7:0] _4898;
    wire [3:0] _4888;
    wire [7:0] _4890;
    wire [3:0] _4886;
    wire [7:0] _4887;
    wire [7:0] _4891;
    wire [4:0] _4881;
    wire [7:0] _4883;
    wire [4:0] _4879;
    wire [7:0] _4880;
    wire [7:0] _4884;
    wire [5:0] _4874;
    wire [7:0] _4876;
    wire [5:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _4877;
    wire [6:0] _4867;
    wire [7:0] _4869;
    wire [6:0] _4865;
    wire [7:0] _4866;
    wire [7:0] _4870;
    wire _6153;
    wire _6155;
    wire _6151;
    wire _6157;
    wire _6158;
    wire _337;
    reg f_rx_msb;
    wire [7:0] _4863;
    wire [2:0] _4858;
    wire [2:0] _4859;
    reg [7:0] _4913;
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
    reg [7:0] _5545;
    wire [3:0] _5528;
    wire [7:0] _5529;
    wire [5:0] _5524;
    wire [7:0] _5525;
    wire [6:0] _5520;
    wire [7:0] _5521;
    wire _339;
    wire [1:0] _5515;
    wire [3:0] _5516;
    wire [7:0] _5517;
    wire [7:0] _5518;
    wire _5514;
    wire [7:0] _5522;
    wire _5513;
    wire [7:0] _5526;
    wire _5512;
    wire [7:0] _5530;
    wire [7:0] _5546;
    wire _6159;
    wire [7:0] _6161;
    reg [7:0] _6168;
    reg [7:0] _6179;
    wire [7:0] _6180;
    wire [7:0] _340;
    reg [7:0] f_rx_sr;
    wire [7:0] _4914;
    reg [7:0] f_eng_d;
    wire _6146;
    wire _6209;
    wire _6140;
    wire _6141;
    wire _6207;
    wire [3:0] _6196;
    wire [1:0] _5538;
    wire [4:0] _342;
    wire [2:0] _5535;
    wire [2:0] _5511;
    wire _5536;
    wire [1:0] _5539;
    wire [4:0] _5509;
    wire [4:0] _5508;
    wire [4:0] _5507;
    wire [4:0] _5506;
    wire [4:0] _5505;
    wire [4:0] _5504;
    wire [4:0] _5503;
    wire [39:0] _344;
    wire [4:0] _5502;
    reg [4:0] _5510;
    wire [1:0] _5531;
    wire _5533;
    wire _5534;
    wire [1:0] _5540;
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
    wire [3:0] _345;
    reg [3:0] f_rx_n;
    wire _3052;
    wire _3053;
    wire [2:0] _3043;
    wire [2:0] _3042;
    wire [2:0] _3041;
    wire [2:0] _3040;
    reg [2:0] f_w_rx_pin;
    wire _3045;
    wire _3039;
    wire f_partial;
    wire _3047;
    wire _3054;
    wire [1:0] _3032;
    wire [1:0] _3031;
    wire [1:0] _3030;
    wire [1:0] _3029;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3037;
    wire _3038;
    wire _3055;
    reg f_eng_push;
    wire _3064;
    wire _3061;
    wire _3062;
    wire _3060;
    wire _3063;
    wire _3065;
    wire _6210;
    wire _347;
    reg _6204;
    wire _348;
    wire _6205;
    wire _349;
    wire _6212;
    wire _350;
    reg f_eng_wait;
    wire [7:0] _6213;
    wire [7:0] _6215;
    wire [7:0] _6216;
    wire [7:0] _351;
    wire [7:0] _352;
    wire [8:0] _4922;
    wire [7:0] _354;
    wire _356;
    wire [8:0] _4921;
    wire [8:0] _4923;
    reg [8:0] _4937;
    wire [4:0] _6222;
    wire _6219;
    wire _3549;
    wire _3550;
    wire _3551;
    wire _3552;
    wire _3542;
    wire _3543;
    wire _3544;
    wire _3545;
    wire _3553;
    wire _3503;
    wire [1:0] _3497;
    wire [1:0] _3496;
    wire [1:0] _3498;
    wire [1:0] _3494;
    wire [1:0] _3493;
    wire [1:0] _3492;
    wire [1:0] _3491;
    reg [1:0] _3495;
    wire [1:0] f_a_tx_op;
    wire _3501;
    wire _3504;
    wire _6217;
    wire _6218;
    wire _357;
    wire _6220;
    wire [4:0] _6223;
    wire [4:0] _358;
    reg [4:0] _4920;
    reg [8:0] _5124;
    wire [7:0] _5125;
    wire _5892;
    wire _5893;
    wire [7:0] _5894;
    wire _359;
    wire _3526;
    wire _3524;
    wire _3525;
    wire _3527;
    wire [7:0] _5896;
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
    wire [7:0] _360;
    reg [7:0] g_byte;
    wire [7:0] _5897;
    wire _5898;
    wire [7:0] _5906;
    wire _362;
    wire [7:0] _5907;
    wire _5908;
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
    wire [2:0] _363;
    reg [2:0] g_bitpos;
    reg _5916;
    wire _365;
    wire [31:0] _367;
    wire [30:0] _6305;
    wire [31:0] _6307;
    wire _6298;
    wire _6299;
    wire [31:0] _6301;
    wire [30:0] _6295;
    wire [31:0] _6297;
    wire [31:0] _6302;
    wire [5:0] _369;
    wire [5:0] _6291;
    wire _6292;
    wire _6293;
    wire [9:0] _6286;
    wire _6288;
    wire _6289;
    wire _371;
    wire _6285;
    wire _6290;
    wire _6294;
    wire [31:0] _6303;
    wire [31:0] _6304;
    wire [5:0] _373;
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
    wire [5:0] _374;
    reg [5:0] g_left;
    wire _2194;
    wire _2195;
    wire _5365;
    wire _5364;
    wire _5366;
    wire _5367;
    wire [31:0] _6308;
    wire _2136;
    wire [31:0] _6309;
    wire [31:0] _6310;
    wire [31:0] _376;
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
    wire [31:0] _377;
    reg [31:0] g_crc;
    wire _5371;
    wire _5372;
    wire _5917;
    wire _5918;
    wire _6315;
    wire _6316;
    wire _6318;
    wire _6320;
    wire _378;
    reg g_last;
    wire _2935;
    wire _2932;
    wire _2936;
    wire _6322;
    wire _6323;
    wire _6324;
    wire _6326;
    wire _379;
    reg g_prev;
    wire _2929;
    wire _6327;
    wire _6328;
    wire _380;
    reg _2925;
    wire _2921;
    wire _6330;
    wire _6332;
    wire _6334;
    wire _381;
    reg _2919;
    wire _2915;
    wire _2916;
    wire _2920;
    wire _2922;
    wire _2926;
    wire _2914;
    wire _2930;
    wire _2937;
    wire _2938;
    wire _2939;
    wire [15:0] _6345;
    wire [15:0] _6336;
    wire [15:0] _6337;
    wire [15:0] _6338;
    wire [15:0] _6339;
    wire [15:0] _6340;
    wire [15:0] _6346;
    wire [15:0] _6348;
    wire [15:0] _382;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2189;
    wire _2196;
    wire [2:0] _6365;
    wire [2:0] _6366;
    wire [2:0] _6384;
    wire [2:0] _6386;
    wire [2:0] _383;
    reg [2:0] g_run;
    wire _2134;
    wire [1:0] _385;
    wire _2129;
    wire _2130;
    wire _2135;
    wire _3518;
    wire _3519;
    wire _3522;
    wire _2123;
    wire _2122;
    wire _2121;
    wire _2120;
    wire _2119;
    wire _2118;
    wire _2117;
    wire _2116;
    wire [2:0] _387;
    reg f_samp1;
    wire _2110;
    wire _2111;
    reg _2107;
    wire _2108;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _2097;
    wire _2096;
    wire _2095;
    wire _2094;
    wire _2093;
    wire [2:0] _389;
    reg _2101;
    reg _2104;
    wire _2109;
    wire _391;
    wire _2112;
    wire _2125;
    wire _2184;
    wire _2068;
    wire _2069;
    wire _2181;
    wire _2180;
    wire _2182;
    wire _2185;
    wire _2186;
    wire _2187;
    wire _2178;
    wire _2177;
    wire _2179;
    wire _2188;
    wire _3546;
    wire _3548;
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
    wire _392;
    reg _2708;
    wire _6399;
    wire _393;
    wire _2173;
    wire _395;
    wire _2174;
    wire _2175;
    wire _2176;
    wire _5946;
    wire _5945;
    wire _5947;
    wire _5948;
    wire _5950;
    wire [15:0] _6410;
    wire [15:0] _6412;
    wire [15:0] _396;
    reg [15:0] g_ph;
    wire _2064;
    wire _1994;
    wire _1993;
    wire _1992;
    wire _1991;
    wire _1990;
    wire _1989;
    wire _1988;
    wire _1987;
    reg _1995;
    reg _1998;
    wire _1999;
    wire _2018;
    wire _2019;
    wire _2067;
    wire [17:0] _2058;
    wire _2056;
    wire _2057;
    wire [18:0] _2059;
    wire [17:0] _2054;
    wire [14:0] _2045;
    wire [15:0] _2046;
    reg [15:0] _2049;
    wire [18:0] _2051;
    wire _2052;
    wire _2053;
    wire [18:0] _2055;
    wire _2060;
    wire _6413;
    wire _6414;
    wire _6419;
    wire _6421;
    wire _397;
    reg g_hoff;
    wire _2001;
    wire [16:0] _2017;
    wire [18:0] _2023;
    wire _2024;
    wire _2025;
    wire [18:0] _2027;
    wire [17:0] _1979;
    wire [18:0] _1972;
    wire [15:0] _399;
    wire [14:0] _1968;
    wire [18:0] _1970;
    wire [18:0] _1973;
    reg [18:0] _1976;
    wire _1977;
    wire _1978;
    wire [18:0] _1980;
    wire _2028;
    wire _2042;
    wire _1148;
    wire _1965;
    wire _1964;
    wire _1966;
    wire _2043;
    wire _2061;
    wire _2063;
    wire _2089;
    wire _1960;
    wire _1961;
    wire _1958;
    wire _1962;
    wire _1955;
    reg _1952;
    wire _1945;
    wire _1944;
    wire _1943;
    wire _1942;
    wire _1941;
    wire _1940;
    wire _1939;
    wire _1938;
    wire [2:0] _401;
    reg _1946;
    reg _1949;
    wire _1953;
    wire _1954;
    wire _1956;
    wire _1963;
    wire _2092;
    wire _1936;
    wire _1937;
    wire _2126;
    wire [1:0] _403;
    wire _2897;
    wire _2898;
    wire _405;
    wire _2894;
    wire _407;
    wire _2891;
    wire _2892;
    wire _2893;
    wire _2895;
    wire _2899;
    wire _2900;
    wire _2905;
    wire [1:0] _6431;
    wire [1:0] _6483;
    wire _2171;
    wire [1:0] _6485;
    wire _6254;
    wire [1:0] _6492;
    wire _2890;
    wire [1:0] _6499;
    wire _2887;
    wire _2888;
    wire [1:0] _6501;
    wire [1:0] _408;
    reg [1:0] g_mode;
    wire _1934;
    wire _1935;
    wire _2127;
    wire _2137;
    wire _2151;
    wire _2160;
    wire g_rx_push;
    reg g_push_r;
    wire _2214;
    wire _2987;
    wire _6131;
    wire _6132;
    wire _6503;
    wire _6506;
    wire _409;
    reg _2984;
    wire _2990;
    wire _2989;
    wire _2991;
    wire _2950;
    wire _2951;
    wire _2539;
    wire [2:0] _2533;
    wire _2528;
    wire g_tx_bit_0;
    wire _2529;
    wire _2530;
    wire _2531;
    wire [2:0] _2534;
    wire _2536;
    wire _2537;
    wire _2502;
    wire _2538;
    wire _2540;
    reg _2543;
    wire _2495;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2544;
    wire _2952;
    wire _5600;
    wire _411;
    wire _5601;
    wire _412;
    wire _4928;
    wire _4930;
    wire _6507;
    wire [5:0] _6513;
    reg [5:0] _6516;
    wire [5:0] _413;
    wire f_tx_empty;
    wire _3513;
    wire _3514;
    wire _3516;
    wire [7:0] _5847;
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
    wire [7:0] _414;
    reg [7:0] g_byte_0;
    wire _3510;
    wire _3507;
    wire _3508;
    wire _3511;
    wire [7:0] _5848;
    wire _5849;
    wire [7:0] _5857;
    wire _416;
    wire [7:0] _5858;
    wire _5859;
    wire [2:0] _6538;
    wire [5:0] _2486;
    wire _2487;
    wire _2488;
    wire [9:0] _2482;
    wire _2484;
    wire _2485;
    wire _2489;
    wire _2490;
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
    wire [2:0] _417;
    reg [2:0] g_bitpos_0;
    reg _5867;
    wire _419;
    wire [31:0] _421;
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
    wire [5:0] _423;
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
    wire [5:0] _424;
    reg [5:0] g_left_0;
    wire _2524;
    wire _2525;
    wire _5441;
    wire _5440;
    wire _5442;
    wire _5443;
    wire [31:0] _6601;
    wire [31:0] _6602;
    wire [31:0] _6603;
    wire [31:0] _426;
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
    wire [31:0] _427;
    reg [31:0] g_crc_0;
    wire _5447;
    wire _5448;
    wire [7:0] _6623;
    wire [7:0] _6624;
    wire [7:0] _428;
    reg [7:0] g_lim_0;
    wire [15:0] _2478;
    wire [15:0] _430;
    wire [14:0] _5421;
    wire [15:0] _5422;
    wire [15:0] _6625;
    wire [15:0] _6626;
    wire [15:0] _6627;
    wire [15:0] _6629;
    wire [15:0] _431;
    reg [15:0] g_sr_0;
    wire [3:0] _6615;
    wire [3:0] _433;
    wire _6616;
    wire [3:0] _6617;
    wire [7:0] _6619;
    wire [5:0] _435;
    wire [7:0] _6613;
    wire [7:0] _6620;
    wire [15:0] _6621;
    wire _6622;
    wire _6650;
    wire [5:0] _437;
    wire [5:0] _6636;
    wire _6637;
    wire [9:0] _6632;
    wire _6634;
    wire _439;
    wire _6630;
    wire _441;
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
    wire _442;
    reg g_len_cap_0;
    wire _6651;
    wire _6653;
    wire _443;
    reg g_len_known_0;
    wire [15:0] _2479;
    wire [15:0] _6681;
    wire _2467;
    wire _2481;
    wire [15:0] _6682;
    wire _2466;
    wire [15:0] _6683;
    wire _6656;
    wire _6654;
    wire _6655;
    wire _6657;
    wire _6659;
    wire _444;
    reg g_last_0;
    wire _2874;
    wire _2871;
    wire _2875;
    wire _6661;
    wire _6662;
    wire _6663;
    wire _6665;
    wire _445;
    reg g_prev_0;
    wire _2868;
    wire _6666;
    wire _6667;
    wire _446;
    reg _2864;
    wire _2860;
    wire _6669;
    wire _6671;
    wire _6673;
    wire _447;
    reg _2858;
    wire _2854;
    wire _2855;
    wire _2859;
    wire _2861;
    wire _2865;
    wire _2853;
    wire _2869;
    wire _2876;
    wire _2877;
    wire _2878;
    wire [15:0] _6684;
    wire [15:0] _6675;
    wire [15:0] _6676;
    wire [15:0] _6677;
    wire [15:0] _6678;
    wire [15:0] _6679;
    wire [15:0] _6685;
    wire [15:0] _6687;
    wire [15:0] _448;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _5868;
    wire _5869;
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
    wire [2:0] _449;
    reg [2:0] g_run_0;
    wire _2464;
    wire [1:0] _451;
    wire _2459;
    wire _2460;
    wire _2465;
    wire _2519;
    wire _2526;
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
    wire _452;
    reg f_lane0_out;
    wire _2842;
    wire _2843;
    wire _2836;
    wire _2837;
    wire _2833;
    wire _454;
    wire _2830;
    wire _2831;
    wire _2832;
    wire _2834;
    wire _2838;
    wire _2839;
    wire _2844;
    wire _4606;
    wire _4607;
    wire _4608;
    wire _6752;
    wire _455;
    reg g_ck_slot_0;
    wire _4611;
    wire _457;
    wire _4609;
    wire _4610;
    wire _4612;
    wire _4614;
    wire _4618;
    wire _4619;
    wire f_strobe0;
    wire _6753;
    wire _458;
    wire [6:0] _6767;
    wire [7:0] _6768;
    wire _460;
    wire _462;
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
    wire _463;
    wire [7:0] _6770;
    wire [7:0] _464;
    reg [7:0] f_strobes;
    wire _2446;
    wire [2:0] _466;
    reg f_samp0;
    wire _2443;
    wire _2444;
    reg _2440;
    wire _2441;
    wire _2433;
    wire _2432;
    wire _2431;
    wire _2430;
    wire _2429;
    wire _2428;
    wire _2427;
    wire _2426;
    wire [2:0] _468;
    reg _2434;
    reg _2437;
    wire _2442;
    wire _470;
    wire _2445;
    wire _2455;
    wire _2514;
    wire _2401;
    wire _2402;
    wire _2511;
    wire _2510;
    wire _2512;
    wire _2515;
    wire _2516;
    wire _2517;
    wire _2508;
    wire _2507;
    wire _2509;
    wire _2518;
    wire _3539;
    wire _3541;
    wire _6771;
    wire _6772;
    wire _6773;
    wire _6777;
    wire _6779;
    wire _6781;
    wire _471;
    reg _2682;
    wire _6783;
    wire _472;
    wire _2503;
    wire _2504;
    wire _2505;
    wire _2506;
    wire _5791;
    wire _5790;
    wire _5792;
    wire _5793;
    wire _5795;
    wire [15:0] _6794;
    wire [15:0] _6796;
    wire [15:0] _473;
    reg [15:0] g_ph_0;
    wire _2397;
    wire _2327;
    wire _2326;
    wire _2325;
    wire _2324;
    wire _2323;
    wire _2322;
    wire _2321;
    wire [7:0] _475;
    reg [7:0] _1986;
    wire _2320;
    reg _2328;
    reg _2331;
    wire _2332;
    wire _2351;
    wire _2352;
    wire _2400;
    wire [17:0] _2391;
    wire _2389;
    wire _2390;
    wire [18:0] _2392;
    wire [17:0] _2387;
    wire [14:0] _2378;
    wire [15:0] _2379;
    reg [15:0] _2382;
    wire gnd;
    wire [18:0] _2384;
    wire _2385;
    wire _2386;
    wire [18:0] _2388;
    wire _2393;
    wire _6797;
    wire _6798;
    wire _6803;
    wire _6805;
    wire _476;
    reg g_hoff_0;
    wire _2334;
    wire [16:0] _2350;
    wire [18:0] _2356;
    wire _2357;
    wire _2358;
    wire [18:0] _2360;
    wire [17:0] _2315;
    wire [18:0] _2308;
    wire [15:0] _478;
    wire [14:0] _2304;
    wire [18:0] _2306;
    wire [18:0] _2309;
    reg [18:0] _2312;
    wire _2313;
    wire _2314;
    wire [18:0] _2316;
    wire _2361;
    wire _2375;
    wire _1134;
    wire _2301;
    wire _2300;
    wire _2302;
    wire _2376;
    wire _2394;
    wire _2396;
    wire _2422;
    wire [1:0] _480;
    wire _2296;
    wire _2297;
    wire _2298;
    wire _2291;
    reg _2288;
    wire _2281;
    wire _2280;
    wire _2279;
    wire _2278;
    wire _2277;
    wire _2276;
    wire _2275;
    wire _2274;
    wire [2:0] _482;
    reg _2282;
    reg _2285;
    wire _2289;
    wire _2290;
    wire _2292;
    wire _2299;
    wire _2425;
    wire _484;
    wire _2272;
    wire _486;
    wire _2273;
    wire _2456;
    wire _2270;
    wire _2271;
    wire _2457;
    wire [1:0] _6867;
    wire _2501;
    wire [1:0] _6869;
    wire _6547;
    wire [1:0] _6876;
    wire _2829;
    wire [1:0] _6883;
    wire _2826;
    wire _2827;
    wire [1:0] _6885;
    wire [1:0] _487;
    reg [1:0] g_mode_0;
    wire _2294;
    wire _2678;
    wire _5879;
    wire _6891;
    wire _5875;
    wire [2:0] _4547;
    wire [2:0] _4546;
    wire [2:0] _4545;
    wire [2:0] _4544;
    reg [2:0] f_w_tx_pin;
    wire _4540;
    wire _4539;
    wire _4538;
    wire _4537;
    reg _4541;
    wire _6886;
    wire _6887;
    wire [2:0] _6889;
    wire [2:0] f_lane_cmd;
    wire _5873;
    wire _5876;
    wire _5877;
    wire _6893;
    wire _489;
    reg _2676;
    wire _491;
    wire _2672;
    wire _493;
    wire _2673;
    wire _2677;
    wire _2679;
    wire _2684;
    wire _2689;
    wire f_pkt_tx_req0;
    wire _2693;
    wire f_pkt_g0;
    wire _6894;
    wire _6896;
    wire _6898;
    wire _495;
    wire f_spec_we;
    wire _6900;
    wire _496;
    reg _2223;
    wire _2670;
    wire _2235;
    wire _498;
    wire _2234;
    wire f_store_we;
    wire [2:0] _6904;
    wire [2:0] _6905;
    wire [2:0] _6907;
    wire [2:0] _6908;
    wire [2:0] _499;
    reg [2:0] f_pf_n;
    wire _2229;
    wire _2230;
    wire _2225;
    wire _2231;
    wire f_fetch_rd;
    wire _2233;
    wire _2237;
    wire _2669;
    wire _2671;
    wire _2736;
    wire _2739;
    wire _2741;
    wire _2742;
    wire _2743;
    wire _2744;
    wire _2747;
    wire _6902;
    wire _6910;
    wire _6911;
    wire _500;
    reg f_pf_infl;
    wire _6915;
    wire [127:0] _6916;
    wire [127:0] _501;
    reg [127:0] f_shadow0;
    wire [63:0] _724;
    wire [2:0] _5664;
    wire [2:0] _5663;
    wire [2:0] _5665;
    wire [2:0] _5661;
    wire [2:0] _5660;
    wire [2:0] _5659;
    wire [2:0] _5658;
    reg [2:0] _5662;
    wire [2:0] f_a_rst;
    wire _6917;
    wire _6918;
    wire [15:0] _6934;
    wire [15:0] _6936;
    wire [15:0] _502;
    reg [15:0] _638;
    wire [1:0] _1288;
    reg [15:0] _1289;
    wire _1291;
    wire _1382;
    wire [1:0] _621;
    wire [3:0] _622;
    wire [7:0] _623;
    wire [111:0] _1256;
    wire [7:0] f_chgmask3;
    wire [111:0] _1250;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6942;
    wire [7:0] _6943;
    wire [7:0] _6944;
    wire [7:0] f_watch;
    wire [7:0] _6939;
    wire [7:0] _6940;
    wire [7:0] _6945;
    wire _504;
    wire _6937;
    wire [7:0] _6946;
    reg [7:0] _6949;
    wire [7:0] f_kept;
    wire [7:0] _624;
    reg [7:0] _563;
    wire [7:0] f_chg_now;
    wire _6951;
    wire [7:0] _6953;
    wire _6950;
    wire [7:0] _6954;
    wire [7:0] _6956;
    wire [7:0] _506;
    reg [7:0] f_changed;
    wire [7:0] _620;
    wire [7:0] f_changed_all;
    wire [7:0] _1282;
    wire _1284;
    wire _1285;
    wire [7:0] f_chgmask1;
    wire _1281;
    wire _1286;
    wire [7:0] _1275;
    wire [7:0] _1273;
    wire [7:0] _508;
    reg [7:0] _557;
    reg [7:0] f_pins_s;
    wire [7:0] _1274;
    wire [7:0] _1276;
    wire _1278;
    wire [111:0] _1244;
    wire f_valid1;
    wire _1279;
    wire _1287;
    wire _1383;
    wire _1393;
    wire _1432;
    wire _1433;
    wire _1437;
    wire f_fire1;
    wire [1:0] _1609;
    wire [1:0] f_winner;
    reg [5:0] _6966;
    wire _6967;
    wire _6968;
    wire [5:0] _6969;
    wire [5:0] _510;
    wire [5:0] _6960;
    wire [5:0] _511;
    reg [5:0] _6959;
    wire [1:0] f_policy;
    wire _6963;
    wire [5:0] _6964;
    wire [5:0] _6965;
    wire [5:0] _6970;
    wire _6961;
    wire [5:0] _6971;
    wire [5:0] _6972;
    wire [5:0] _512;
    reg [5:0] _708;
    wire [5:0] _4759;
    wire _4760;
    wire _4761;
    wire _4762;
    wire _4767;
    wire _4772;
    wire _4777;
    wire _4758;
    wire _4778;
    wire _4805;
    wire _6974;
    wire _5781;
    wire _5782;
    wire _5780;
    wire _5783;
    wire _6976;
    wire _513;
    reg f_pf_on;
    wire vdd;
    wire _515;
    wire _517;
    wire _6977;
    wire _6978;
    wire _518;
    reg _696;
    wire _520;
    wire _697;
    wire _692;
    wire _693;
    wire _698;
    wire _702;
    wire _710;
    wire _722;
    wire _3025;
    wire _3026;
    wire f_entry_now;
    wire f_act_en;
    wire _6980;
    wire [15:0] _6996;
    wire [15:0] _6998;
    wire [15:0] _521;
    reg [15:0] f_clk0;
    wire [1:0] _3286;
    reg [15:0] _3287;
    wire [15:0] _3285;
    wire _3288;
    wire [63:0] _685;
    wire _3283;
    wire _3281;
    wire _3282;
    wire _3284;
    wire _3289;
    wire _3294;
    wire _3302;
    wire f_viol_now;
    wire [2:0] _7004;
    wire [2:0] _7007;
    wire _7000;
    wire [2:0] _7008;
    wire _6999;
    wire [2:0] _7013;
    wire [2:0] _7015;
    wire [2:0] _522;
    reg [2:0] f_beat_r;
    wire _653;
    wire f_in_fetch;
    wire _654;
    wire [127:0] _7020;
    wire _7016;
    wire [127:0] _7021;
    wire [127:0] _523;
    reg [127:0] _594;
    wire [511:0] f_rec;
    wire [111:0] _605;
    wire f_valid0;
    wire _613;
    wire _631;
    wire _1055;
    wire _1182;
    wire _1229;
    wire f_in_eval;
    wire _1230;
    wire _1239;
    wire f_fire0;
    wire _1705;
    wire _1706;
    wire _1820;
    wire [1:0] _7040;
    wire _7025;
    wire [1:0] _7027;
    wire _7023;
    wire [1:0] _7041;
    wire _7022;
    wire [1:0] _7044;
    wire _525;
    wire [1:0] _7046;
    wire [1:0] _7048;
    wire [1:0] _526;
    reg [1:0] _545;
    wire _547;
    wire _528;
    wire _4628;
    wire _4630;
    wire _7050;
    wire _7060;
    wire _529;
    reg f_sweeping;
    wire _7073;
    wire _530;
    reg f_image_valid;
    wire _532;
    wire _2776;
    wire _2782;
    wire _2785;
    wire [7:0] _7108;
    wire [7:0] _533;
    reg [7:0] f_pout;
    wire _3123;
    wire [23:0] _535;
    wire [2:0] _3119;
    reg _3130;
    wire [7:0] _537;
    wire _3118;
    wire _3140;
    wire [7:0] _3225;
    wire [7:0] _7110;
    assign _585 = 24'b000000000000000000000000;
    assign _588 = f_tr_first ? _585 : f_tr_gap;
    assign _589 = _583 ? _588 : _586;
    assign _1 = _589;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _586 <= _585;
        else
            _586 <= _1;
    end
    assign _1879 = { _586,
                     _563 };
    assign _1873 = _114[11:0];
    assign _1870 = _1863 < _1860;
    assign _1871 = _1845 & _1870;
    assign _1872 = _1871 ? _1860 : _1863;
    assign _1874 = _1872 < _1873;
    assign _1875 = _1874 ? _1873 : _1872;
    assign _1876 = _1856 ? _1872 : _1875;
    assign _1862 = 12'b000000000000;
    assign _1698 = 12'b111111111111;
    assign _1695 = _1693[11:0];
    assign _1692 = 13'b0000000000000;
    assign _1689 = 10'b0000000000;
    assign _1690 = { _1689,
                     _1686 };
    assign _1691 = _1682 - _1690;
    assign _1685 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1665 = f_adjage0;
        1:
            _1665 = f_adjage1;
        2:
            _1665 = f_adjage2;
        default:
            _1665 = f_adjage3;
        endcase
    end
    assign _2 = _1665;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1686 <= _1685;
        else
            _1686 <= _2;
    end
    assign _1687 = { _1689,
                     _1686 };
    assign _1672 = 13'b1111111111111;
    assign _1671 = _1669[12:0];
    assign _1666 = 16'b0001111111111111;
    assign _1670 = _1666 < _1669;
    assign _1673 = _1670 ? _1672 : _1671;
    assign _3 = _1673;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1682 <= _1692;
        else
            _1682 <= _3;
    end
    assign _1688 = _1682 < _1687;
    assign _1693 = _1688 ? _1692 : _1691;
    assign _1679 = 13'b0111111111111;
    assign _1694 = _1679 < _1693;
    assign _1697 = _1694 ? _1698 : _1695;
    assign _1677 = 1'b0;
    assign _1674 = 16'b1111111111111111;
    assign _1675 = _1669 == _1674;
    assign _4 = _1675;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1678 <= _1677;
        else
            _1678 <= _4;
    end
    assign _1699 = _1678 ? _1698 : _1697;
    assign _5 = _1699;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1863 <= _1862;
        else
            _1863 <= _5;
    end
    assign _1702 = _1669[11:0];
    always @* begin
        case (f_winner)
        0:
            _1668 = _632;
        1:
            _1668 = _1288;
        2:
            _1668 = _1454;
        default:
            _1668 = _1667;
        endcase
    end
    always @* begin
        case (_1668)
        0:
            _1669 = f_clk0;
        1:
            _1669 = _638;
        2:
            _1669 = _641;
        default:
            _1669 = _641;
        endcase
    end
    assign _1700 = 16'b0000111111111111;
    assign _1701 = _1700 < _1669;
    assign _1704 = _1701 ? _1698 : _1702;
    assign _6 = _1704;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1860 <= _1862;
        else
            _1860 <= _6;
    end
    assign _1864 = _1860 < _1863;
    assign _1865 = _1845 & _1864;
    assign _1866 = _1865 ? _1860 : _1863;
    assign _1857 = _114[23:12];
    assign _1867 = _1857 < _1866;
    assign _1868 = _1867 ? _1857 : _1866;
    assign _1855 = 8'b00000000;
    assign _1856 = _1840 == _1855;
    assign _1869 = _1856 ? _1866 : _1868;
    assign _1853 = 8'b11111111;
    assign _1852 = _1850[7:0];
    assign _1847 = 2'b10;
    assign _1846 = 2'b01;
    assign _1832 = _1828 == _1831;
    assign _1827 = _1823 & _1826;
    assign _1833 = _1827 & _1832;
    assign _7 = _1833;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1845 <= _1677;
        else
            _1845 <= _7;
    end
    assign _1848 = _1845 ? _1847 : _1846;
    assign _1842 = 7'b0000000;
    assign _1849 = { _1842,
                     _1848 };
    assign _1840 = _114[31:24];
    assign _1841 = { gnd,
                     _1840 };
    assign _1850 = _1841 + _1849;
    assign _1851 = _1850[8:8];
    assign _1854 = _1851 ? _1853 : _1852;
    assign _1877 = { _1854,
                     _1869,
                     _1876 };
    assign _9 = host_cov_wdata;
    assign _1878 = _1839 ? _1877 : _9;
    assign _1880 = f_tw_v ? _1879 : _1878;
    assign _1893 = _1839 | f_host_cov_we;
    assign _1894 = _1893 | f_tw_v;
    assign _1898 = ~ f_tw_v;
    assign _1891 = ~ f_sweeping;
    assign _1886 = ~ f_tw_v;
    assign _1884 = ~ _1826;
    assign _1882 = ~ _1839;
    assign _1881 = _76 & _547;
    assign _1883 = _1881 & _1882;
    assign _1885 = _1883 & _1884;
    assign _1887 = _1885 & _1886;
    assign f_host_cov_we = _1887 & _1891;
    assign _1896 = ~ f_host_cov_we;
    assign _1895 = ~ _1839;
    assign _1897 = _1895 & _1896;
    assign _1899 = _1897 & _1898;
    assign _13 = _1902;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1910 <= _1855;
        else
            _1910 <= _13;
    end
    assign _14 = _1831;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1906 <= _1855;
        else
            _1906 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1903 = _1826 ? _1831 : _16;
    assign _1907 = _1839 ? _1906 : _1903;
    assign _1911 = f_tw_v ? _1910 : _1907;
    assign _19 = host_rec_wdata;
    assign _2663 = _299[7:0];
    assign _2661 = 4'b0000;
    assign _2660 = _2583[3:0];
    assign _2662 = _2660 == _2661;
    assign _2664 = _2662 ? _2588 : _2663;
    assign _2658 = _299[15:8];
    assign _2656 = 4'b0001;
    assign _2655 = _2583[3:0];
    assign _2657 = _2655 == _2656;
    assign _2659 = _2657 ? _2588 : _2658;
    assign _2653 = _299[23:16];
    assign _2651 = 4'b0010;
    assign _2650 = _2583[3:0];
    assign _2652 = _2650 == _2651;
    assign _2654 = _2652 ? _2588 : _2653;
    assign _2648 = _299[31:24];
    assign _2646 = 4'b0011;
    assign _2645 = _2583[3:0];
    assign _2647 = _2645 == _2646;
    assign _2649 = _2647 ? _2588 : _2648;
    assign _2643 = _299[39:32];
    assign _2641 = 4'b0100;
    assign _2640 = _2583[3:0];
    assign _2642 = _2640 == _2641;
    assign _2644 = _2642 ? _2588 : _2643;
    assign _2638 = _299[47:40];
    assign _2636 = 4'b0101;
    assign _2635 = _2583[3:0];
    assign _2637 = _2635 == _2636;
    assign _2639 = _2637 ? _2588 : _2638;
    assign _2633 = _299[55:48];
    assign _2631 = 4'b0110;
    assign _2630 = _2583[3:0];
    assign _2632 = _2630 == _2631;
    assign _2634 = _2632 ? _2588 : _2633;
    assign _2628 = _299[63:56];
    assign _2626 = 4'b0111;
    assign _2625 = _2583[3:0];
    assign _2627 = _2625 == _2626;
    assign _2629 = _2627 ? _2588 : _2628;
    assign _2623 = _299[71:64];
    assign _2621 = 4'b1000;
    assign _2620 = _2583[3:0];
    assign _2622 = _2620 == _2621;
    assign _2624 = _2622 ? _2588 : _2623;
    assign _2618 = _299[79:72];
    assign _2616 = 4'b1001;
    assign _2615 = _2583[3:0];
    assign _2617 = _2615 == _2616;
    assign _2619 = _2617 ? _2588 : _2618;
    assign _2613 = _299[87:80];
    assign _2611 = 4'b1010;
    assign _2610 = _2583[3:0];
    assign _2612 = _2610 == _2611;
    assign _2614 = _2612 ? _2588 : _2613;
    assign _2608 = _299[95:88];
    assign _2606 = 4'b1011;
    assign _2605 = _2583[3:0];
    assign _2607 = _2605 == _2606;
    assign _2609 = _2607 ? _2588 : _2608;
    assign _2603 = _299[103:96];
    assign _2601 = 4'b1100;
    assign _2600 = _2583[3:0];
    assign _2602 = _2600 == _2601;
    assign _2604 = _2602 ? _2588 : _2603;
    assign _2598 = _299[111:104];
    assign _2596 = 4'b1101;
    assign _2595 = _2583[3:0];
    assign _2597 = _2595 == _2596;
    assign _2599 = _2597 ? _2588 : _2598;
    assign _2593 = _299[119:112];
    assign _2591 = 4'b1110;
    assign _2590 = _2583[3:0];
    assign _2592 = _2590 == _2591;
    assign _2594 = _2592 ? _2588 : _2593;
    assign _21 = host_pkt_wdata;
    assign _1929 = _1925 ? _21 : _1928;
    assign _22 = _1929;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1928 <= _1855;
        else
            _1928 <= _22;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2265 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2265;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pkt_wd1 <= _1855;
        else
            f_pkt_wd1 <= _24;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2573 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _26 = _2573;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pkt_wd0 <= _1855;
        else
            f_pkt_wd0 <= _26;
    end
    always @* begin
        case (_2242)
        0:
            _2588 = f_pkt_wd0;
        1:
            _2588 = f_pkt_wd1;
        2:
            _2588 = _1928;
        default:
            _2588 = _1928;
        endcase
    end
    assign _2587 = _299[127:120];
    assign _2585 = 4'b1111;
    assign _2584 = _2583[3:0];
    assign _2586 = _2584 == _2585;
    assign _2589 = _2586 ? _2588 : _2587;
    assign _2665 = { _2589,
                     _2594,
                     _2599,
                     _2604,
                     _2609,
                     _2614,
                     _2619,
                     _2624,
                     _2629,
                     _2634,
                     _2639,
                     _2644,
                     _2649,
                     _2654,
                     _2659,
                     _2664 };
    assign _2666 = f_store_we ? _19 : _2665;
    assign _2667 = f_store_we | f_rmw_go;
    assign _2721 = f_pkt_g0 | f_pkt_g1;
    assign _2732 = _2721 | f_pkt_gh;
    assign _2668 = f_fetch_rd | f_sweeping;
    assign _2733 = _2668 | _2732;
    assign _2748 = _2733 | _2747;
    assign _2767 = f_pf_n[1:0];
    assign _2766 = f_beat_r[1:0];
    assign _2768 = _710 ? _2767 : _2766;
    assign f_beat = { gnd,
                      _2768 };
    assign _2770 = f_beat[1:0];
    assign _2771 = { _708,
                     _2770 };
    assign _2764 = f_sw_cnt[11:4];
    assign _31 = host_rec_waddr;
    assign _2757 = f_pf_n[1:0];
    assign _2758 = { f_pf_loc,
                     _2757 };
    assign _2756 = _2755[11:4];
    assign _2759 = _2747 ? _2758 : _2756;
    assign _2760 = f_store_we ? _31 : _2759;
    assign _2765 = f_sweeping ? _2764 : _2760;
    assign _2772 = f_fetch_rd ? _2771 : _2765;
    assign _2789 = 1'b1;
    assign _2790 = tr_full ? _2789 : _2788;
    assign _2791 = _583 ? _2790 : _2788;
    assign _2793 = _2785 ? _1677 : _2791;
    assign _33 = _2793;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2788 <= _1677;
        else
            _2788 <= _33;
    end
    assign _2797 = { _2250,
                     _2558 };
    assign _2824 = _2800 ? _2823 : _2803;
    assign _41 = _2824;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2803 <= _1855;
        else
            _2803 <= _41;
    end
    assign _2879 = 3'b001;
    assign _2880 = _2878 ? _2879 : _2851;
    assign _2849 = 3'b100;
    assign _2848 = 3'b010;
    assign _2850 = f_lane0_out ? _2849 : _2848;
    assign _2851 = _2844 ? _2850 : _2847;
    assign _2881 = _2457 ? _2880 : _2851;
    assign _2883 = _2829 ? _1685 : _2881;
    assign _2885 = _2827 ? _1685 : _2883;
    assign _44 = _2885;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2847 <= _1685;
        else
            _2847 <= _44;
    end
    assign _2948 = { _1134,
                     _1137,
                     _1140,
                     _1143,
                     gnd,
                     _2847 };
    assign _2941 = _2939 ? _2879 : _2912;
    assign _2911 = f_lane1_out ? _2849 : _2848;
    assign _2912 = _2905 ? _2911 : _2908;
    assign _2942 = _2127 ? _2941 : _2912;
    assign _2944 = _2890 ? _1685 : _2942;
    assign _2946 = _2888 ? _1685 : _2944;
    assign _45 = _2946;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2908 <= _1685;
        else
            _2908 <= _45;
    end
    assign _2947 = { _1148,
                     _1151,
                     _1167,
                     _1174,
                     gnd,
                     _2908 };
    assign _2949 = { _2947,
                     _2948 };
    assign _2977 = 8'b00000001;
    assign _2978 = _2972 + _2977;
    assign _2974 = _2972 == _1853;
    assign _2975 = ~ _2974;
    assign _2966 = ~ g_rx_push_0;
    assign _2963 = _2534 == _1685;
    assign _2964 = ~ _2963;
    assign _2960 = _2270 | _1134;
    assign _2957 = ~ _2501;
    assign _2958 = _2827 & _2957;
    assign _2959 = _2958 & _491;
    assign _2961 = _2959 & _2960;
    assign _2965 = _2961 & _2964;
    assign _2967 = _2965 & _2966;
    assign _2956 = _2952 & _2955;
    assign _2968 = _2956 | _2967;
    assign _2969 = _2968 | _97;
    assign _2976 = _2969 & _2975;
    assign _2979 = _2976 ? _2978 : _2972;
    assign _2981 = _52 ? _1855 : _2979;
    assign _47 = _2981;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2972 <= _1855;
        else
            _2972 <= _47;
    end
    assign _3017 = _3011 + _2977;
    assign _3013 = _3011 == _1853;
    assign _3014 = ~ _3013;
    assign _3005 = ~ g_rx_push;
    assign _3002 = _2204 == _1685;
    assign _3003 = ~ _3002;
    assign _2999 = _1934 | _1148;
    assign _2996 = ~ _2171;
    assign _2997 = _2888 & _2996;
    assign _2998 = _2997 & _462;
    assign _3000 = _2998 & _2999;
    assign _3004 = _3000 & _3003;
    assign _3006 = _3004 & _3005;
    assign _2955 = _411 ? _2954 : _1082;
    assign _2994 = _2991 & _2955;
    assign _2995 = _2993 | _2994;
    assign _3007 = _2995 | _3006;
    assign _3008 = _3007 | _96;
    assign _3015 = _3008 & _3014;
    assign _3018 = _3015 ? _3017 : _3011;
    assign _3020 = _52 ? _1855 : _3018;
    assign _48 = _3020;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3011 <= _1855;
        else
            _3011 <= _48;
    end
    assign _3078 = _3072 + _2977;
    assign _3074 = _3072 == _1853;
    assign _3075 = ~ _3074;
    assign _3068 = _3065 & _1082;
    assign _3069 = _3067 | _3068;
    assign _3076 = _3069 & _3075;
    assign _3079 = _3076 ? _3078 : _3072;
    assign _3081 = _52 ? _1855 : _3079;
    assign _49 = _3081;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3072 <= _1855;
        else
            _3072 <= _49;
    end
    assign _3093 = _3087 + _2977;
    assign _3089 = _3087 == _1853;
    assign _3090 = ~ _3089;
    assign _3091 = _3084 & _3090;
    assign _3094 = _3091 ? _3093 : _3087;
    assign _3096 = _52 ? _1855 : _3094;
    assign _50 = _3096;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3087 <= _1855;
        else
            _3087 <= _50;
    end
    assign _3113 = _3107 + _2977;
    assign _3109 = _3107 == _1853;
    assign _3110 = ~ _3109;
    assign _3104 = _3100 | _3103;
    assign _3111 = _3104 & _3110;
    assign _3114 = _3111 ? _3113 : _3107;
    assign _52 = host_drop_clear;
    assign _3116 = _52 ? _1855 : _3114;
    assign _53 = _3116;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3107 <= _1855;
        else
            _3107 <= _53;
    end
    assign _3117 = { _3107,
                     _3087,
                     _3072,
                     _3011,
                     _2972 };
    assign _3267 = f_poe == _1855;
    assign _3268 = ~ _3267;
    assign _3265 = _1185 == _1846;
    assign _3269 = _3265 & _3268;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3259 <= _1855;
        else
            _3259 <= _160;
    end
    assign _3250 = _160 & _55;
    assign _3251 = ~ _3250;
    assign _3252 = f_poe & _3251;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3255 <= _1855;
        else
            _3255 <= _3252;
    end
    assign _3242 = ~ _160;
    assign _55 = _3225;
    assign _3243 = _55 & _3242;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3246 <= _1855;
        else
            _3246 <= _3243;
    end
    assign _3256 = _3246 & _3255;
    assign _3260 = _3256 & _3259;
    assign _3262 = _3260 == _1855;
    assign _3263 = ~ _3262;
    assign _3239 = _2849 < f_beat_r;
    assign _3240 = f_in_fetch & _3239;
    assign _3236 = 2'b11;
    assign _3237 = _545 == _3236;
    assign _3241 = _3237 | _3240;
    assign _3233 = f_rx_used < f_rx_rc;
    assign _3231 = 6'b100000;
    assign _3232 = _3231 < f_rx_used;
    assign _3234 = _3232 | _3233;
    assign _3230 = _3231 < _413;
    assign _3235 = _3230 | _3234;
    assign f_trip_now = { _3235,
                          _3241,
                          _3263,
                          _3269 };
    assign _3271 = trip_r | f_trip_now;
    assign _3273 = _78 ? _2661 : _3271;
    assign _56 = _3273;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            trip_r <= _2661;
        else
            trip_r <= _56;
    end
    assign _3309 = 32'b00000000000000000000000000000000;
    assign _3485 = 32'b00000000010000000000000000000111;
    assign _3483 = _3479[31:31];
    assign _3486 = _3483 ? _3485 : _3309;
    assign _3475 = _3471[31:31];
    assign _3478 = _3475 ? _3485 : _3309;
    assign _3467 = _3463[31:31];
    assign _3470 = _3467 ? _3485 : _3309;
    assign _3459 = _3455[31:31];
    assign _3462 = _3459 ? _3485 : _3309;
    assign _3451 = _3447[31:31];
    assign _3454 = _3451 ? _3485 : _3309;
    assign _3443 = _3439[31:31];
    assign _3446 = _3443 ? _3485 : _3309;
    assign _3435 = _3431[31:31];
    assign _3438 = _3435 ? _3485 : _3309;
    assign _3427 = _3423[31:31];
    assign _3430 = _3427 ? _3485 : _3309;
    assign _3419 = _3415[31:31];
    assign _3422 = _3419 ? _3485 : _3309;
    assign _3411 = _3407[31:31];
    assign _3414 = _3411 ? _3485 : _3309;
    assign _3403 = _3399[31:31];
    assign _3406 = _3403 ? _3485 : _3309;
    assign _3395 = _3391[31:31];
    assign _3398 = _3395 ? _3485 : _3309;
    assign _3387 = _3383[31:31];
    assign _3390 = _3387 ? _3485 : _3309;
    assign _3379 = _3375[31:31];
    assign _3382 = _3379 ? _3485 : _3309;
    assign _3371 = _3367[31:31];
    assign _3374 = _3371 ? _3485 : _3309;
    assign _3363 = _3359[31:31];
    assign _3366 = _3363 ? _3485 : _3309;
    assign _3355 = _3351[31:31];
    assign _3358 = _3355 ? _3485 : _3309;
    assign _3347 = _3343[31:31];
    assign _3350 = _3347 ? _3485 : _3309;
    assign _3339 = _3335[31:31];
    assign _3342 = _3339 ? _3485 : _3309;
    assign _3331 = _3327[31:31];
    assign _3334 = _3331 ? _3485 : _3309;
    assign _3323 = _135[7:0];
    assign _3322 = _135[15:10];
    assign _3320 = { _3280,
                     _3280 };
    assign _3321 = _3319 & _3320;
    assign _3324 = { _3280,
                     _3306,
                     _3316,
                     _3321,
                     _3322,
                     _3323 };
    assign _3326 = { _3324,
                     _1862 };
    assign _3327 = _3310 ^ _3326;
    assign _3328 = _3327[30:0];
    assign _3330 = { _3328,
                     _1677 };
    assign _3335 = _3330 ^ _3334;
    assign _3336 = _3335[30:0];
    assign _3338 = { _3336,
                     _1677 };
    assign _3343 = _3338 ^ _3342;
    assign _3344 = _3343[30:0];
    assign _3346 = { _3344,
                     _1677 };
    assign _3351 = _3346 ^ _3350;
    assign _3352 = _3351[30:0];
    assign _3354 = { _3352,
                     _1677 };
    assign _3359 = _3354 ^ _3358;
    assign _3360 = _3359[30:0];
    assign _3362 = { _3360,
                     _1677 };
    assign _3367 = _3362 ^ _3366;
    assign _3368 = _3367[30:0];
    assign _3370 = { _3368,
                     _1677 };
    assign _3375 = _3370 ^ _3374;
    assign _3376 = _3375[30:0];
    assign _3378 = { _3376,
                     _1677 };
    assign _3383 = _3378 ^ _3382;
    assign _3384 = _3383[30:0];
    assign _3386 = { _3384,
                     _1677 };
    assign _3391 = _3386 ^ _3390;
    assign _3392 = _3391[30:0];
    assign _3394 = { _3392,
                     _1677 };
    assign _3399 = _3394 ^ _3398;
    assign _3400 = _3399[30:0];
    assign _3402 = { _3400,
                     _1677 };
    assign _3407 = _3402 ^ _3406;
    assign _3408 = _3407[30:0];
    assign _3410 = { _3408,
                     _1677 };
    assign _3415 = _3410 ^ _3414;
    assign _3416 = _3415[30:0];
    assign _3418 = { _3416,
                     _1677 };
    assign _3423 = _3418 ^ _3422;
    assign _3424 = _3423[30:0];
    assign _3426 = { _3424,
                     _1677 };
    assign _3431 = _3426 ^ _3430;
    assign _3432 = _3431[30:0];
    assign _3434 = { _3432,
                     _1677 };
    assign _3439 = _3434 ^ _3438;
    assign _3440 = _3439[30:0];
    assign _3442 = { _3440,
                     _1677 };
    assign _3447 = _3442 ^ _3446;
    assign _3448 = _3447[30:0];
    assign _3450 = { _3448,
                     _1677 };
    assign _3455 = _3450 ^ _3454;
    assign _3456 = _3455[30:0];
    assign _3458 = { _3456,
                     _1677 };
    assign _3463 = _3458 ^ _3462;
    assign _3464 = _3463[30:0];
    assign _3466 = { _3464,
                     _1677 };
    assign _3471 = _3466 ^ _3470;
    assign _3472 = _3471[30:0];
    assign _3474 = { _3472,
                     _1677 };
    assign _3479 = _3474 ^ _3478;
    assign _3480 = _3479[30:0];
    assign _3482 = { _3480,
                     _1677 };
    assign _3487 = _3482 ^ _3486;
    assign _3307 = _3280 | _3306;
    assign _3488 = _3307 ? _3487 : _3310;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3276 <= _1677;
        else
            _3276 <= _2785;
    end
    assign _3277 = _2785 | _3276;
    assign _3490 = _3277 ? _3309 : _3488;
    assign _58 = _3490;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3310 <= _3309;
        else
            _3310 <= _58;
    end
    assign _3523 = _2188 & _3522;
    assign _3528 = _3523 & _3527;
    assign _3512 = _2518 & _3511;
    assign _3517 = _3512 & _3516;
    assign _3529 = _3517 | _3528;
    assign _3505 = f_act_en & _3504;
    assign _3506 = _3505 & f_tx_empty;
    assign _3530 = _3506 | _3529;
    assign _3535 = _3530 ? _2789 : _3533;
    assign _3537 = _78 ? _1677 : _3535;
    assign _60 = _3537;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3533 <= _1677;
        else
            _3533 <= _60;
    end
    assign _3538 = f_act_en & _3504;
    assign _3554 = _3538 & _3553;
    assign _3559 = _3554 ? _2789 : _3557;
    assign _3561 = _78 ? _1677 : _3559;
    assign _62 = _3561;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3557 <= _1677;
        else
            _3557 <= _62;
    end
    assign _3562 = { _2704,
                     _2678 };
    assign _3624 = _3620 ? _3612 : _3623;
    assign _3626 = _78 ? _1685 : _3624;
    assign _67 = _3626;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3623 <= _1685;
        else
            _3623 <= _67;
    end
    assign _3619 = ~ _3618;
    assign _3609 = _3565 ? _2879 : _2848;
    assign _3605 = 3'b011;
    assign _3606 = _3581 ? _3605 : _2849;
    assign _3610 = _3576 ? _3609 : _3606;
    assign _3601 = 3'b101;
    assign _3600 = 3'b110;
    assign _3602 = _3593 ? _3601 : _3600;
    assign _3599 = 3'b111;
    assign _3603 = _3595 ? _3602 : _3599;
    assign _3611 = _3589 ? _3610 : _3603;
    assign _3594 = _277 & _411;
    assign _3590 = _498 | _76;
    assign _3591 = _3590 | _74;
    assign _3592 = _3591 | _311;
    assign _3593 = f_sweeping & _3592;
    assign _3595 = _3593 | _3594;
    assign _3596 = _3595 | _1921;
    assign _3583 = _174 & _172;
    assign _3584 = ~ _3583;
    assign _3582 = f_image_valid & _2781;
    assign _3585 = _3582 & _3584;
    assign _3586 = ~ _3585;
    assign _3587 = _532 & _3586;
    assign _3579 = _70[1:1];
    assign _3580 = _3579 & _2704;
    assign _70 = host_lane_we;
    assign _3577 = _70[0:0];
    assign _3578 = _3577 & _2678;
    assign _3581 = _3578 | _3580;
    assign _3588 = _3581 | _3587;
    assign _71 = _583;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tw_v <= _1677;
        else
            f_tw_v <= _71;
    end
    assign _3573 = _76 | _74;
    assign _3574 = _3573 & f_tw_v;
    assign _72 = _1826;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1839 <= _1677;
        else
            _1839 <= _72;
    end
    assign _3570 = _1826 | _1839;
    assign _3569 = _76 & _547;
    assign _3571 = _3569 & _3570;
    assign _3567 = ~ _547;
    assign _74 = host_cov_re;
    assign _76 = host_cov_we;
    assign _3566 = _76 | _74;
    assign _3568 = _3566 & _3567;
    assign _3572 = _3568 | _3571;
    assign _3575 = _3572 | _3574;
    assign _3564 = ~ _547;
    assign _3563 = _498 | _495;
    assign _3565 = _3563 & _3564;
    assign _3576 = _3565 | _3575;
    assign _3589 = _3576 | _3588;
    assign _3597 = _3589 | _3596;
    assign _3612 = _3597 ? _3611 : _1685;
    assign _3614 = _3612 == _1685;
    assign _3615 = ~ _3614;
    assign _3620 = _3615 & _3619;
    assign _3628 = _3620 ? _2789 : _3618;
    assign _78 = host_err_clear;
    assign _3630 = _78 ? _1677 : _3628;
    assign _79 = _3630;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3618 <= _1677;
        else
            _3618 <= _79;
    end
    assign _3102 = ~ _83;
    assign _3632 = _1902 + _2977;
    assign _3633 = _583 ? _3632 : _1902;
    assign _3635 = _2785 ? _1855 : _3633;
    assign _81 = _3635;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1902 <= _1855;
        else
            _1902 <= _81;
    end
    assign _3642 = _1902 == _1853;
    assign _3644 = _3642 ? _2789 : tr_full;
    assign _83 = host_trace_wrap;
    assign _581 = ~ tr_full;
    assign _582 = _581 | _83;
    assign _574 = 24'b111111111111111111111111;
    assign _3638 = 24'b000000000000000000000001;
    assign _3637 = f_tr_gap + _3638;
    assign _3639 = _577 ? _3638 : _3637;
    assign _3640 = _549 ? _3639 : f_tr_gap;
    assign _84 = _3640;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tr_gap <= _585;
        else
            f_tr_gap <= _84;
    end
    assign _575 = f_tr_gap == _574;
    assign _570 = f_tr_first | _569;
    assign _576 = _570 | _575;
    assign _577 = _549 & _576;
    assign _583 = _577 & _582;
    assign _3645 = _583 ? _3644 : tr_full;
    assign _3647 = _2785 ? _1677 : _3645;
    assign _85 = _3647;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            tr_full <= _1677;
        else
            tr_full <= _85;
    end
    assign _87 = host_trace_mask;
    assign _565 = f_chg_now & _87;
    assign _567 = _565 == _1855;
    assign _568 = ~ _567;
    assign _3649 = _549 ? _1677 : f_tr_first;
    assign _3651 = _2785 ? _2789 : _3649;
    assign _88 = _3651;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tr_first <= _1677;
        else
            f_tr_first <= _88;
    end
    assign _553 = ~ f_tr_first;
    assign _548 = ~ _547;
    assign _549 = f_tr_on & _548;
    assign _554 = _549 & _553;
    assign _569 = _554 & _568;
    assign _3101 = _569 & tr_full;
    assign _3103 = _3101 & _3102;
    assign _89 = _1828;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1831 <= _1855;
        else
            _1831 <= _89;
    end
    assign _1828 = { _708,
                     f_winner };
    assign _3098 = _1828 == _1831;
    assign _3099 = ~ _3098;
    assign _3652 = ~ _1826;
    assign _3653 = _1823 & _3652;
    assign _90 = _3653;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1826 <= _1677;
        else
            _1826 <= _90;
    end
    assign _3654 = _2785 ? _174 : f_tr_on;
    assign _91 = _3654;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tr_on <= _1677;
        else
            f_tr_on <= _91;
    end
    assign _1822 = ~ f_tr_on;
    assign _1821 = _1820 & _172;
    assign _1823 = _1821 & _1822;
    assign _3097 = _1823 & _1826;
    assign _3100 = _3097 & _3099;
    assign _3655 = _3100 | _3103;
    assign _3660 = _3655 ? _2789 : _3658;
    assign _3662 = _2785 ? _1677 : _3660;
    assign _92 = _3662;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3658 <= _1677;
        else
            _3658 <= _92;
    end
    assign _3084 = _348 & _3083;
    assign _3667 = _3084 ? _2789 : _3665;
    assign _3669 = _2785 ? _1677 : _3667;
    assign _94 = _3669;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3665 <= _1677;
        else
            _3665 <= _94;
    end
    assign _3670 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3670;
    assign _96 = f_pkt_drop1;
    assign _3672 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3672;
    assign _97 = f_pkt_drop0;
    assign _3679 = _97 | _96;
    assign _3677 = _412 & _2954;
    assign _3066 = ~ _3065;
    assign _3059 = f_eng_wait & f_eng_push;
    assign _3067 = _3059 & _3066;
    assign _2992 = ~ _2991;
    assign _2988 = _2984 & _2987;
    assign _2993 = _2988 & _2992;
    assign _3674 = _2993 | _3067;
    assign _98 = _3674;
    assign _3675 = f_rx_push & _1082;
    assign _3676 = _3675 | _98;
    assign _3678 = _3676 | _3677;
    assign _3680 = _3678 | _3679;
    assign _3685 = _3680 ? _2789 : _3683;
    assign _3687 = _2785 ? _1677 : _3685;
    assign _99 = _3687;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3683 <= _1677;
        else
            _3683 <= _99;
    end
    assign _3692 = _724[61:61];
    assign _3691 = _685[61:61];
    assign _3693 = _710 ? _3692 : _3691;
    assign _3694 = f_entry_now & _3693;
    assign _3699 = _3694 ? _2789 : _3697;
    assign _103 = host_irq_ack;
    assign _3701 = _103 ? _1677 : _3699;
    assign _3703 = _2785 ? _1677 : _3701;
    assign _104 = _3703;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3697 <= _1677;
        else
            _3697 <= _104;
    end
    assign _3709 = f_policy == _3236;
    assign _3711 = _3709 ? _2789 : _3690;
    assign _3707 = f_policy == _3315;
    assign _3713 = _3707 ? _2789 : _3711;
    assign _3714 = f_viol_now ? _3713 : _3690;
    assign _3715 = _1820 ? _3690 : _3714;
    assign _3705 = _545 == _1847;
    assign _3716 = _3705 ? _3715 : _3690;
    assign _3718 = _2785 ? _1677 : _3716;
    assign _105 = _3718;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3690 <= _1677;
        else
            _3690 <= _105;
    end
    assign _3733 = ~ _3732;
    assign _107 = host_tx_wm;
    assign _3726 = { gnd,
                     _107 };
    assign _3727 = _3726 < _413;
    assign _3728 = ~ _3727;
    assign _109 = host_tx_wm_en;
    assign _3729 = _109 & _3728;
    assign _3721 = 5'b00001;
    assign _3719 = 5'b00000;
    assign _111 = host_rx_wm;
    assign _3720 = _111 == _3719;
    assign _3722 = _3720 ? _3721 : _111;
    assign _3723 = { gnd,
                     _3722 };
    assign _3724 = f_rx_rc < _3723;
    assign _3725 = ~ _3724;
    assign _3730 = _3725 | _3729;
    assign _3734 = _3730 | _3733;
    assign _3735 = _3734 | _3690;
    assign _3736 = _3735 | _3697;
    assign _114 = ram_cov_rdata;
    assign _3737 = ~ f_sweeping;
    assign _3738 = _547 & _3737;
    assign _3740 = _3738 ? _114 : _3309;
    assign _4285 = _3745 == _3599;
    assign _4286 = _3742 & _4285;
    assign _4283 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4287 <= _4283;
        else
            if (_4286)
                _4287 <= _135;
    end
    assign _4279 = _3745 == _3600;
    assign _4280 = _3742 & _4279;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4281 <= _4283;
        else
            if (_4280)
                _4281 <= _135;
    end
    assign _4273 = _3745 == _3601;
    assign _4274 = _3742 & _4273;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4275 <= _4283;
        else
            if (_4274)
                _4275 <= _135;
    end
    assign _4267 = _3745 == _2849;
    assign _4268 = _3742 & _4267;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4269 <= _4283;
        else
            if (_4268)
                _4269 <= _135;
    end
    assign _4261 = _3745 == _3605;
    assign _4262 = _3742 & _4261;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4263 <= _4283;
        else
            if (_4262)
                _4263 <= _135;
    end
    assign _4255 = _3745 == _2848;
    assign _4256 = _3742 & _4255;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4257 <= _4283;
        else
            if (_4256)
                _4257 <= _135;
    end
    assign _4249 = _3745 == _2879;
    assign _4250 = _3742 & _4249;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4251 <= _4283;
        else
            if (_4250)
                _4251 <= _135;
    end
    assign _3747 = _3745 + _2879;
    assign _3748 = _3742 ? _3747 : _3745;
    assign _117 = _3748;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3745 <= _1685;
        else
            _3745 <= _117;
    end
    assign _4243 = _3745 == _1685;
    assign _4244 = _3742 & _4243;
    assign _4216 = _4106 - _4211;
    assign _3756 = 29'b00000000000000000000000000000;
    assign _3758 = 29'b00000000000000000000000000001;
    assign _3759 = ts_hi_m1_n - _3758;
    assign _3752 = ts_reg[2:0];
    assign _3754 = _3752 == _3599;
    assign _3760 = _3754 ? _3759 : ts_hi_m1_n;
    assign _118 = _3760;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            ts_hi_m1_n <= _3756;
        else
            ts_hi_m1_n <= _118;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4213 = ts_reg[31:3];
    assign _3778 = _3765 + _2879;
    assign _3774 = _3765 == _3599;
    assign _3775 = ~ _3774;
    assign _3772 = _1233[0:0];
    assign _3776 = _3772 & _3775;
    assign _3779 = _3776 ? _3778 : _3765;
    assign _3769 = _1233[0:0];
    assign _3770 = ~ _3769;
    assign _3767 = f_changed[0:0];
    assign _3766 = f_chg_now[0:0];
    assign _3768 = _3766 & _3767;
    assign _3771 = _3768 & _3770;
    assign _3781 = _3771 ? _2879 : _3779;
    assign _3762 = _545 == _1846;
    assign _3782 = _3762 ? _3781 : _3765;
    assign _119 = _3782;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3765 <= _1685;
        else
            _3765 <= _119;
    end
    assign _4204 = _1233[0:0];
    assign _4206 = _4204 ? _3765 : _1685;
    assign _3799 = _3786 + _2879;
    assign _3795 = _3786 == _3599;
    assign _3796 = ~ _3795;
    assign _3793 = _1233[1:1];
    assign _3797 = _3793 & _3796;
    assign _3800 = _3797 ? _3799 : _3786;
    assign _3790 = _1233[1:1];
    assign _3791 = ~ _3790;
    assign _3788 = f_changed[1:1];
    assign _3787 = f_chg_now[1:1];
    assign _3789 = _3787 & _3788;
    assign _3792 = _3789 & _3791;
    assign _3802 = _3792 ? _2879 : _3800;
    assign _3783 = _545 == _1846;
    assign _3803 = _3783 ? _3802 : _3786;
    assign _120 = _3803;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3786 <= _1685;
        else
            _3786 <= _120;
    end
    assign _4201 = _1233[1:1];
    assign _4203 = _4201 ? _3786 : _1685;
    assign _4207 = _4163 ? _4206 : _4203;
    assign _3820 = _3807 + _2879;
    assign _3816 = _3807 == _3599;
    assign _3817 = ~ _3816;
    assign _3814 = _1233[2:2];
    assign _3818 = _3814 & _3817;
    assign _3821 = _3818 ? _3820 : _3807;
    assign _3811 = _1233[2:2];
    assign _3812 = ~ _3811;
    assign _3809 = f_changed[2:2];
    assign _3808 = f_chg_now[2:2];
    assign _3810 = _3808 & _3809;
    assign _3813 = _3810 & _3812;
    assign _3823 = _3813 ? _2879 : _3821;
    assign _3804 = _545 == _1846;
    assign _3824 = _3804 ? _3823 : _3807;
    assign _121 = _3824;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3807 <= _1685;
        else
            _3807 <= _121;
    end
    assign _4197 = _1233[2:2];
    assign _4199 = _4197 ? _3807 : _1685;
    assign _3841 = _3828 + _2879;
    assign _3837 = _3828 == _3599;
    assign _3838 = ~ _3837;
    assign _3835 = _1233[3:3];
    assign _3839 = _3835 & _3838;
    assign _3842 = _3839 ? _3841 : _3828;
    assign _3832 = _1233[3:3];
    assign _3833 = ~ _3832;
    assign _3830 = f_changed[3:3];
    assign _3829 = f_chg_now[3:3];
    assign _3831 = _3829 & _3830;
    assign _3834 = _3831 & _3833;
    assign _3844 = _3834 ? _2879 : _3842;
    assign _3825 = _545 == _1846;
    assign _3845 = _3825 ? _3844 : _3828;
    assign _122 = _3845;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3828 <= _1685;
        else
            _3828 <= _122;
    end
    assign _4194 = _1233[3:3];
    assign _4196 = _4194 ? _3828 : _1685;
    assign _4200 = _4166 ? _4199 : _4196;
    assign _4208 = _4165 ? _4207 : _4200;
    assign _3862 = _3849 + _2879;
    assign _3858 = _3849 == _3599;
    assign _3859 = ~ _3858;
    assign _3856 = _1233[4:4];
    assign _3860 = _3856 & _3859;
    assign _3863 = _3860 ? _3862 : _3849;
    assign _3853 = _1233[4:4];
    assign _3854 = ~ _3853;
    assign _3851 = f_changed[4:4];
    assign _3850 = f_chg_now[4:4];
    assign _3852 = _3850 & _3851;
    assign _3855 = _3852 & _3854;
    assign _3865 = _3855 ? _2879 : _3863;
    assign _3846 = _545 == _1846;
    assign _3866 = _3846 ? _3865 : _3849;
    assign _123 = _3866;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3849 <= _1685;
        else
            _3849 <= _123;
    end
    assign _4189 = _1233[4:4];
    assign _4191 = _4189 ? _3849 : _1685;
    assign _3883 = _3870 + _2879;
    assign _3879 = _3870 == _3599;
    assign _3880 = ~ _3879;
    assign _3877 = _1233[5:5];
    assign _3881 = _3877 & _3880;
    assign _3884 = _3881 ? _3883 : _3870;
    assign _3874 = _1233[5:5];
    assign _3875 = ~ _3874;
    assign _3872 = f_changed[5:5];
    assign _3871 = f_chg_now[5:5];
    assign _3873 = _3871 & _3872;
    assign _3876 = _3873 & _3875;
    assign _3886 = _3876 ? _2879 : _3884;
    assign _3867 = _545 == _1846;
    assign _3887 = _3867 ? _3886 : _3870;
    assign _124 = _3887;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3870 <= _1685;
        else
            _3870 <= _124;
    end
    assign _4186 = _1233[5:5];
    assign _4188 = _4186 ? _3870 : _1685;
    assign _4192 = _4170 ? _4191 : _4188;
    assign _3904 = _3891 + _2879;
    assign _3900 = _3891 == _3599;
    assign _3901 = ~ _3900;
    assign _3898 = _1233[6:6];
    assign _3902 = _3898 & _3901;
    assign _3905 = _3902 ? _3904 : _3891;
    assign _3895 = _1233[6:6];
    assign _3896 = ~ _3895;
    assign _3893 = f_changed[6:6];
    assign _3892 = f_chg_now[6:6];
    assign _3894 = _3892 & _3893;
    assign _3897 = _3894 & _3896;
    assign _3907 = _3897 ? _2879 : _3905;
    assign _3888 = _545 == _1846;
    assign _3908 = _3888 ? _3907 : _3891;
    assign _125 = _3908;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3891 <= _1685;
        else
            _3891 <= _125;
    end
    assign _4182 = _1233[6:6];
    assign _4184 = _4182 ? _3891 : _1685;
    assign _3925 = _3912 + _2879;
    assign _3921 = _3912 == _3599;
    assign _3922 = ~ _3921;
    assign _3919 = _1233[7:7];
    assign _3923 = _3919 & _3922;
    assign _3926 = _3923 ? _3925 : _3912;
    assign _3916 = _1233[7:7];
    assign _3917 = ~ _3916;
    assign _3914 = f_changed[7:7];
    assign _3913 = f_chg_now[7:7];
    assign _3915 = _3913 & _3914;
    assign _3918 = _3915 & _3917;
    assign _3928 = _3918 ? _2879 : _3926;
    assign _3909 = _545 == _1846;
    assign _3929 = _3909 ? _3928 : _3912;
    assign _126 = _3929;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3912 <= _1685;
        else
            _3912 <= _126;
    end
    assign _4179 = _1233[7:7];
    assign _4181 = _4179 ? _3912 : _1685;
    assign _4185 = _4173 ? _4184 : _4181;
    assign _4193 = _4172 ? _4192 : _4185;
    assign _4209 = _4169 ? _4208 : _4193;
    assign _4174 = _1262[7:7];
    assign _4173 = _1262[6:6];
    assign _4175 = _4173 | _4174;
    assign _4171 = _1262[5:5];
    assign _4170 = _1262[4:4];
    assign _4172 = _4170 | _4171;
    assign _4176 = _4172 | _4175;
    assign _4167 = _1262[3:3];
    assign _4166 = _1262[2:2];
    assign _4168 = _4166 | _4167;
    assign _4164 = _1262[1:1];
    assign _4163 = _1262[0:0];
    assign _4165 = _4163 | _4164;
    assign _4169 = _4165 | _4168;
    assign _4177 = _4169 | _4176;
    assign _4210 = _4177 ? _4209 : _1685;
    assign _3947 = _3934 + _2879;
    assign _3943 = _3934 == _3599;
    assign _3944 = ~ _3943;
    assign _3941 = f_changed[0:0];
    assign _3945 = _3941 & _3944;
    assign _3948 = _3945 ? _3947 : _3934;
    assign _3938 = f_changed[0:0];
    assign _3939 = ~ _3938;
    assign _3937 = f_chg_now[0:0];
    assign _3940 = _3937 & _3939;
    assign _3950 = _3940 ? _2879 : _3948;
    assign _3931 = _545 == _1847;
    assign _3936 = _3931 ? _1685 : _3934;
    assign _3930 = _545 == _1846;
    assign _3951 = _3930 ? _3950 : _3936;
    assign _127 = _3951;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3934 <= _1685;
        else
            _3934 <= _127;
    end
    assign _4152 = f_watch[0:0];
    assign _4151 = f_changed[0:0];
    assign _4153 = _4151 & _4152;
    assign _4155 = _4153 ? _3934 : _1685;
    assign _3969 = _3956 + _2879;
    assign _3965 = _3956 == _3599;
    assign _3966 = ~ _3965;
    assign _3963 = f_changed[1:1];
    assign _3967 = _3963 & _3966;
    assign _3970 = _3967 ? _3969 : _3956;
    assign _3960 = f_changed[1:1];
    assign _3961 = ~ _3960;
    assign _3959 = f_chg_now[1:1];
    assign _3962 = _3959 & _3961;
    assign _3972 = _3962 ? _2879 : _3970;
    assign _3953 = _545 == _1847;
    assign _3958 = _3953 ? _1685 : _3956;
    assign _3952 = _545 == _1846;
    assign _3973 = _3952 ? _3972 : _3958;
    assign _128 = _3973;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3956 <= _1685;
        else
            _3956 <= _128;
    end
    assign _4147 = f_watch[1:1];
    assign _4146 = f_changed[1:1];
    assign _4148 = _4146 & _4147;
    assign _4150 = _4148 ? _3956 : _1685;
    assign _4156 = _4150 < _4155;
    assign _4157 = _4156 ? _4155 : _4150;
    assign _3991 = _3978 + _2879;
    assign _3987 = _3978 == _3599;
    assign _3988 = ~ _3987;
    assign _3985 = f_changed[2:2];
    assign _3989 = _3985 & _3988;
    assign _3992 = _3989 ? _3991 : _3978;
    assign _3982 = f_changed[2:2];
    assign _3983 = ~ _3982;
    assign _3981 = f_chg_now[2:2];
    assign _3984 = _3981 & _3983;
    assign _3994 = _3984 ? _2879 : _3992;
    assign _3975 = _545 == _1847;
    assign _3980 = _3975 ? _1685 : _3978;
    assign _3974 = _545 == _1846;
    assign _3995 = _3974 ? _3994 : _3980;
    assign _129 = _3995;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3978 <= _1685;
        else
            _3978 <= _129;
    end
    assign _4140 = f_watch[2:2];
    assign _4139 = f_changed[2:2];
    assign _4141 = _4139 & _4140;
    assign _4143 = _4141 ? _3978 : _1685;
    assign _4013 = _4000 + _2879;
    assign _4009 = _4000 == _3599;
    assign _4010 = ~ _4009;
    assign _4007 = f_changed[3:3];
    assign _4011 = _4007 & _4010;
    assign _4014 = _4011 ? _4013 : _4000;
    assign _4004 = f_changed[3:3];
    assign _4005 = ~ _4004;
    assign _4003 = f_chg_now[3:3];
    assign _4006 = _4003 & _4005;
    assign _4016 = _4006 ? _2879 : _4014;
    assign _3997 = _545 == _1847;
    assign _4002 = _3997 ? _1685 : _4000;
    assign _3996 = _545 == _1846;
    assign _4017 = _3996 ? _4016 : _4002;
    assign _130 = _4017;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4000 <= _1685;
        else
            _4000 <= _130;
    end
    assign _4135 = f_watch[3:3];
    assign _4134 = f_changed[3:3];
    assign _4136 = _4134 & _4135;
    assign _4138 = _4136 ? _4000 : _1685;
    assign _4144 = _4138 < _4143;
    assign _4145 = _4144 ? _4143 : _4138;
    assign _4158 = _4145 < _4157;
    assign _4159 = _4158 ? _4157 : _4145;
    assign _4035 = _4022 + _2879;
    assign _4031 = _4022 == _3599;
    assign _4032 = ~ _4031;
    assign _4029 = f_changed[4:4];
    assign _4033 = _4029 & _4032;
    assign _4036 = _4033 ? _4035 : _4022;
    assign _4026 = f_changed[4:4];
    assign _4027 = ~ _4026;
    assign _4025 = f_chg_now[4:4];
    assign _4028 = _4025 & _4027;
    assign _4038 = _4028 ? _2879 : _4036;
    assign _4019 = _545 == _1847;
    assign _4024 = _4019 ? _1685 : _4022;
    assign _4018 = _545 == _1846;
    assign _4039 = _4018 ? _4038 : _4024;
    assign _131 = _4039;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4022 <= _1685;
        else
            _4022 <= _131;
    end
    assign _4126 = f_watch[4:4];
    assign _4125 = f_changed[4:4];
    assign _4127 = _4125 & _4126;
    assign _4129 = _4127 ? _4022 : _1685;
    assign _4057 = _4044 + _2879;
    assign _4053 = _4044 == _3599;
    assign _4054 = ~ _4053;
    assign _4051 = f_changed[5:5];
    assign _4055 = _4051 & _4054;
    assign _4058 = _4055 ? _4057 : _4044;
    assign _4048 = f_changed[5:5];
    assign _4049 = ~ _4048;
    assign _4047 = f_chg_now[5:5];
    assign _4050 = _4047 & _4049;
    assign _4060 = _4050 ? _2879 : _4058;
    assign _4041 = _545 == _1847;
    assign _4046 = _4041 ? _1685 : _4044;
    assign _4040 = _545 == _1846;
    assign _4061 = _4040 ? _4060 : _4046;
    assign _132 = _4061;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4044 <= _1685;
        else
            _4044 <= _132;
    end
    assign _4121 = f_watch[5:5];
    assign _4120 = f_changed[5:5];
    assign _4122 = _4120 & _4121;
    assign _4124 = _4122 ? _4044 : _1685;
    assign _4130 = _4124 < _4129;
    assign _4131 = _4130 ? _4129 : _4124;
    assign _4079 = _4066 + _2879;
    assign _4075 = _4066 == _3599;
    assign _4076 = ~ _4075;
    assign _4073 = f_changed[6:6];
    assign _4077 = _4073 & _4076;
    assign _4080 = _4077 ? _4079 : _4066;
    assign _4070 = f_changed[6:6];
    assign _4071 = ~ _4070;
    assign _4069 = f_chg_now[6:6];
    assign _4072 = _4069 & _4071;
    assign _4082 = _4072 ? _2879 : _4080;
    assign _4063 = _545 == _1847;
    assign _4068 = _4063 ? _1685 : _4066;
    assign _4062 = _545 == _1846;
    assign _4083 = _4062 ? _4082 : _4068;
    assign _133 = _4083;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4066 <= _1685;
        else
            _4066 <= _133;
    end
    assign _4114 = f_watch[6:6];
    assign _4113 = f_changed[6:6];
    assign _4115 = _4113 & _4114;
    assign _4117 = _4115 ? _4066 : _1685;
    assign _4101 = _4088 + _2879;
    assign _4097 = _4088 == _3599;
    assign _4098 = ~ _4097;
    assign _4095 = f_changed[7:7];
    assign _4099 = _4095 & _4098;
    assign _4102 = _4099 ? _4101 : _4088;
    assign _4092 = f_changed[7:7];
    assign _4093 = ~ _4092;
    assign _4091 = f_chg_now[7:7];
    assign _4094 = _4091 & _4093;
    assign _4104 = _4094 ? _2879 : _4102;
    assign _4085 = _545 == _1847;
    assign _4090 = _4085 ? _1685 : _4088;
    assign _4084 = _545 == _1846;
    assign _4105 = _4084 ? _4104 : _4090;
    assign _134 = _4105;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4088 <= _1685;
        else
            _4088 <= _134;
    end
    assign _4109 = f_watch[7:7];
    assign _4108 = f_changed[7:7];
    assign _4110 = _4108 & _4109;
    assign _4112 = _4110 ? _4088 : _1685;
    assign _4118 = _4112 < _4117;
    assign _4119 = _4118 ? _4117 : _4112;
    assign _4132 = _4119 < _4131;
    assign _4133 = _4132 ? _4131 : _4119;
    assign _4160 = _4133 < _4159;
    assign _4161 = _4160 ? _4159 : _4133;
    assign _4162 = f_unexp_now ? _4161 : _1685;
    assign _4211 = f_amb_now ? _4210 : _4162;
    assign _4106 = ts_reg[2:0];
    assign _4212 = _4106 < _4211;
    assign _4215 = _4212 ? ts_hi_m1 : _4213;
    assign _4217 = { _4215,
                     _4216 };
    assign _4218 = { _4217,
                     _708,
                     _3313,
                     f_pins_s };
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4221 <= _4283;
        else
            _4221 <= _4218;
    end
    assign _135 = _4221;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4245 <= _4283;
        else
            if (_4244)
                _4245 <= _135;
    end
    assign _4238 = _4236 + _2879;
    assign _4228 = _136 + _2656;
    assign _4226 = _136 - _2656;
    assign _4229 = _3742 ? _4228 : _4226;
    assign _3083 = _136 == _2621;
    assign _3741 = ~ _3083;
    assign _3742 = _348 & _3741;
    assign _4224 = _3742 ^ _4223;
    assign _4230 = _4224 ? _4229 : _136;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4233 <= _2661;
        else
            _4233 <= _4230;
    end
    assign _136 = _4233;
    assign _3732 = _136 == _2661;
    assign _4222 = ~ _3732;
    assign _138 = host_vlog_pop;
    assign _4223 = _138 & _4222;
    assign _4239 = _4223 ? _4238 : _4236;
    assign _139 = _4239;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4236 <= _1685;
        else
            _4236 <= _139;
    end
    always @* begin
        case (_4236)
        0:
            _4288 = _4245;
        1:
            _4288 = _4251;
        2:
            _4288 = _4257;
        3:
            _4288 = _4263;
        4:
            _4288 = _4269;
        5:
            _4288 = _4275;
        6:
            _4288 = _4281;
        default:
            _4288 = _4287;
        endcase
    end
    assign _4500 = 5'b11111;
    assign _4501 = _142 == _4500;
    assign _4502 = _4294 & _4501;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4503 <= _1855;
        else
            if (_4502)
                _4503 <= _351;
    end
    assign _4494 = 5'b11110;
    assign _4495 = _142 == _4494;
    assign _4496 = _4294 & _4495;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4497 <= _1855;
        else
            if (_4496)
                _4497 <= _351;
    end
    assign _4488 = 5'b11101;
    assign _4489 = _142 == _4488;
    assign _4490 = _4294 & _4489;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4491 <= _1855;
        else
            if (_4490)
                _4491 <= _351;
    end
    assign _4482 = 5'b11100;
    assign _4483 = _142 == _4482;
    assign _4484 = _4294 & _4483;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4485 <= _1855;
        else
            if (_4484)
                _4485 <= _351;
    end
    assign _4476 = 5'b11011;
    assign _4477 = _142 == _4476;
    assign _4478 = _4294 & _4477;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4479 <= _1855;
        else
            if (_4478)
                _4479 <= _351;
    end
    assign _4470 = 5'b11010;
    assign _4471 = _142 == _4470;
    assign _4472 = _4294 & _4471;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4473 <= _1855;
        else
            if (_4472)
                _4473 <= _351;
    end
    assign _4464 = 5'b11001;
    assign _4465 = _142 == _4464;
    assign _4466 = _4294 & _4465;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4467 <= _1855;
        else
            if (_4466)
                _4467 <= _351;
    end
    assign _4458 = 5'b11000;
    assign _4459 = _142 == _4458;
    assign _4460 = _4294 & _4459;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4461 <= _1855;
        else
            if (_4460)
                _4461 <= _351;
    end
    assign _4452 = 5'b10111;
    assign _4453 = _142 == _4452;
    assign _4454 = _4294 & _4453;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4455 <= _1855;
        else
            if (_4454)
                _4455 <= _351;
    end
    assign _4446 = 5'b10110;
    assign _4447 = _142 == _4446;
    assign _4448 = _4294 & _4447;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4449 <= _1855;
        else
            if (_4448)
                _4449 <= _351;
    end
    assign _4440 = 5'b10101;
    assign _4441 = _142 == _4440;
    assign _4442 = _4294 & _4441;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4443 <= _1855;
        else
            if (_4442)
                _4443 <= _351;
    end
    assign _4434 = 5'b10100;
    assign _4435 = _142 == _4434;
    assign _4436 = _4294 & _4435;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4437 <= _1855;
        else
            if (_4436)
                _4437 <= _351;
    end
    assign _4428 = 5'b10011;
    assign _4429 = _142 == _4428;
    assign _4430 = _4294 & _4429;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4431 <= _1855;
        else
            if (_4430)
                _4431 <= _351;
    end
    assign _4422 = 5'b10010;
    assign _4423 = _142 == _4422;
    assign _4424 = _4294 & _4423;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4425 <= _1855;
        else
            if (_4424)
                _4425 <= _351;
    end
    assign _4416 = 5'b10001;
    assign _4417 = _142 == _4416;
    assign _4418 = _4294 & _4417;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4419 <= _1855;
        else
            if (_4418)
                _4419 <= _351;
    end
    assign _4410 = 5'b10000;
    assign _4411 = _142 == _4410;
    assign _4412 = _4294 & _4411;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4413 <= _1855;
        else
            if (_4412)
                _4413 <= _351;
    end
    assign _4404 = 5'b01111;
    assign _4405 = _142 == _4404;
    assign _4406 = _4294 & _4405;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4407 <= _1855;
        else
            if (_4406)
                _4407 <= _351;
    end
    assign _4398 = 5'b01110;
    assign _4399 = _142 == _4398;
    assign _4400 = _4294 & _4399;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4401 <= _1855;
        else
            if (_4400)
                _4401 <= _351;
    end
    assign _4392 = 5'b01101;
    assign _4393 = _142 == _4392;
    assign _4394 = _4294 & _4393;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4395 <= _1855;
        else
            if (_4394)
                _4395 <= _351;
    end
    assign _4386 = 5'b01100;
    assign _4387 = _142 == _4386;
    assign _4388 = _4294 & _4387;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4389 <= _1855;
        else
            if (_4388)
                _4389 <= _351;
    end
    assign _4380 = 5'b01011;
    assign _4381 = _142 == _4380;
    assign _4382 = _4294 & _4381;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4383 <= _1855;
        else
            if (_4382)
                _4383 <= _351;
    end
    assign _4374 = 5'b01010;
    assign _4375 = _142 == _4374;
    assign _4376 = _4294 & _4375;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4377 <= _1855;
        else
            if (_4376)
                _4377 <= _351;
    end
    assign _4368 = 5'b01001;
    assign _4369 = _142 == _4368;
    assign _4370 = _4294 & _4369;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4371 <= _1855;
        else
            if (_4370)
                _4371 <= _351;
    end
    assign _4362 = 5'b01000;
    assign _4363 = _142 == _4362;
    assign _4364 = _4294 & _4363;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4365 <= _1855;
        else
            if (_4364)
                _4365 <= _351;
    end
    assign _4356 = 5'b00111;
    assign _4357 = _142 == _4356;
    assign _4358 = _4294 & _4357;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4359 <= _1855;
        else
            if (_4358)
                _4359 <= _351;
    end
    assign _4350 = 5'b00110;
    assign _4351 = _142 == _4350;
    assign _4352 = _4294 & _4351;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4353 <= _1855;
        else
            if (_4352)
                _4353 <= _351;
    end
    assign _4344 = 5'b00101;
    assign _4345 = _142 == _4344;
    assign _4346 = _4294 & _4345;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4347 <= _1855;
        else
            if (_4346)
                _4347 <= _351;
    end
    assign _4338 = 5'b00100;
    assign _4339 = _142 == _4338;
    assign _4340 = _4294 & _4339;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4341 <= _1855;
        else
            if (_4340)
                _4341 <= _351;
    end
    assign _4332 = 5'b00011;
    assign _4333 = _142 == _4332;
    assign _4334 = _4294 & _4333;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4335 <= _1855;
        else
            if (_4334)
                _4335 <= _351;
    end
    assign _4326 = 5'b00010;
    assign _4327 = _142 == _4326;
    assign _4328 = _4294 & _4327;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4329 <= _1855;
        else
            if (_4328)
                _4329 <= _351;
    end
    assign _4321 = _142 == _3721;
    assign _4322 = _4294 & _4321;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4323 <= _1855;
        else
            if (_4322)
                _4323 <= _351;
    end
    assign _4301 = f_rx_rc[4:0];
    assign _4302 = _4300 + _4301;
    assign _4296 = _142 + _3721;
    assign _4297 = _4294 ? _4296 : _142;
    assign _4303 = _349 ? _4302 : _4297;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4306 <= _3719;
        else
            _4306 <= _4303;
    end
    assign _142 = _4306;
    assign _4315 = _142 == _3719;
    assign _4316 = _4294 & _4315;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4317 <= _1855;
        else
            if (_4316)
                _4317 <= _351;
    end
    assign _4310 = _4300 + _3721;
    assign _4311 = _4308 ? _4310 : _4300;
    assign _143 = _4311;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4300 <= _3719;
        else
            _4300 <= _143;
    end
    always @* begin
        case (_4300)
        0:
            _4504 = _4317;
        1:
            _4504 = _4323;
        2:
            _4504 = _4329;
        3:
            _4504 = _4335;
        4:
            _4504 = _4341;
        5:
            _4504 = _4347;
        6:
            _4504 = _4353;
        7:
            _4504 = _4359;
        8:
            _4504 = _4365;
        9:
            _4504 = _4371;
        10:
            _4504 = _4377;
        11:
            _4504 = _4383;
        12:
            _4504 = _4389;
        13:
            _4504 = _4395;
        14:
            _4504 = _4401;
        15:
            _4504 = _4407;
        16:
            _4504 = _4413;
        17:
            _4504 = _4419;
        18:
            _4504 = _4425;
        19:
            _4504 = _4431;
        20:
            _4504 = _4437;
        21:
            _4504 = _4443;
        22:
            _4504 = _4449;
        23:
            _4504 = _4455;
        24:
            _4504 = _4461;
        25:
            _4504 = _4467;
        26:
            _4504 = _4473;
        27:
            _4504 = _4479;
        28:
            _4504 = _4485;
        29:
            _4504 = _4491;
        30:
            _4504 = _4497;
        default:
            _4504 = _4503;
        endcase
    end
    assign _4505 = 32'b00000000000000000000000000000001;
    assign _4506 = ts_reg + _4505;
    assign _147 = _4506;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            ts_reg <= _3309;
        else
            ts_reg <= _147;
    end
    assign _3315 = 2'b00;
    assign _3311 = { _3294,
                     f_unexp_now };
    assign _3313 = f_amb_now ? _3315 : _3311;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3316 <= _3315;
        else
            _3316 <= _3313;
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3306 <= _1677;
        else
            _3306 <= f_viol_now;
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3319 <= _3315;
        else
            _3319 <= f_winner;
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3280 <= _1677;
        else
            _3280 <= _1820;
    end
    assign _4507 = _685[60:60];
    assign _4508 = f_in_eval & _4507;
    assign _4509 = ~ _547;
    assign _4581 = _160 & _3225;
    assign _4582 = ~ _4581;
    assign _4531 = _724[23:16];
    assign _4530 = _685[23:16];
    assign _4532 = _710 ? _4531 : _4530;
    assign _4528 = _1256[86:79];
    assign _4527 = _1250[86:79];
    assign _4526 = _1244[86:79];
    assign _4525 = _605[86:79];
    always @* begin
        case (f_winner)
        0:
            _4529 = _4525;
        1:
            _4529 = _4526;
        2:
            _4529 = _4527;
        default:
            _4529 = _4528;
        endcase
    end
    assign _4533 = f_entry_now ? _4532 : _4529;
    assign _4534 = _4533 & f_a_mask;
    assign _4523 = ~ f_a_mask;
    assign _4524 = f_poe & _4523;
    assign _4535 = _4524 | _4534;
    assign _4575 = _4535 | _4574;
    assign _4576 = _4513 ? _4575 : f_poe;
    assign _4578 = _525 ? _1855 : _4576;
    assign _4580 = _2785 ? _1855 : _4578;
    assign _157 = _4580;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_poe <= _1855;
        else
            f_poe <= _157;
    end
    assign _4583 = f_poe & _4582;
    assign _160 = host_open_drain;
    assign _7109 = ~ _160;
    always @* begin
        case (_3214)
        0:
            _3223 = f_lane0_ck;
        1:
            _3223 = f_lane1_ck;
        default:
            _3223 = _3215;
        endcase
    end
    assign _3221 = f_lane1_out & _3215;
    assign _3220 = ~ f_lane1_out;
    assign _3218 = ~ f_lane0_out;
    assign _3219 = _3218 & _3215;
    assign _3217 = f_lane0_out & _3215;
    assign _3216 = ~ f_lane0_out;
    assign _3215 = f_pout[0:0];
    assign _3214 = _535[2:0];
    always @* begin
        case (_3214)
        0:
            _3222 = _3215;
        1:
            _3222 = f_lane0_out;
        2:
            _3222 = _3216;
        3:
            _3222 = _3217;
        4:
            _3222 = _3219;
        5:
            _3222 = f_lane1_out;
        6:
            _3222 = _3220;
        default:
            _3222 = _3221;
        endcase
    end
    assign _3213 = _537[0:0];
    assign _3224 = _3213 ? _3223 : _3222;
    always @* begin
        case (_3202)
        0:
            _3211 = f_lane0_ck;
        1:
            _3211 = f_lane1_ck;
        default:
            _3211 = _3203;
        endcase
    end
    assign _3209 = f_lane1_out & _3203;
    assign _3208 = ~ f_lane1_out;
    assign _3206 = ~ f_lane0_out;
    assign _3207 = _3206 & _3203;
    assign _3205 = f_lane0_out & _3203;
    assign _3204 = ~ f_lane0_out;
    assign _3203 = f_pout[1:1];
    assign _3202 = _535[5:3];
    always @* begin
        case (_3202)
        0:
            _3210 = _3203;
        1:
            _3210 = f_lane0_out;
        2:
            _3210 = _3204;
        3:
            _3210 = _3205;
        4:
            _3210 = _3207;
        5:
            _3210 = f_lane1_out;
        6:
            _3210 = _3208;
        default:
            _3210 = _3209;
        endcase
    end
    assign _3201 = _537[1:1];
    assign _3212 = _3201 ? _3211 : _3210;
    always @* begin
        case (_3190)
        0:
            _3199 = f_lane0_ck;
        1:
            _3199 = f_lane1_ck;
        default:
            _3199 = _3191;
        endcase
    end
    assign _3197 = f_lane1_out & _3191;
    assign _3196 = ~ f_lane1_out;
    assign _3194 = ~ f_lane0_out;
    assign _3195 = _3194 & _3191;
    assign _3193 = f_lane0_out & _3191;
    assign _3192 = ~ f_lane0_out;
    assign _3191 = f_pout[2:2];
    assign _3190 = _535[8:6];
    always @* begin
        case (_3190)
        0:
            _3198 = _3191;
        1:
            _3198 = f_lane0_out;
        2:
            _3198 = _3192;
        3:
            _3198 = _3193;
        4:
            _3198 = _3195;
        5:
            _3198 = f_lane1_out;
        6:
            _3198 = _3196;
        default:
            _3198 = _3197;
        endcase
    end
    assign _3189 = _537[2:2];
    assign _3200 = _3189 ? _3199 : _3198;
    always @* begin
        case (_3178)
        0:
            _3187 = f_lane0_ck;
        1:
            _3187 = f_lane1_ck;
        default:
            _3187 = _3179;
        endcase
    end
    assign _3185 = f_lane1_out & _3179;
    assign _3184 = ~ f_lane1_out;
    assign _3182 = ~ f_lane0_out;
    assign _3183 = _3182 & _3179;
    assign _3181 = f_lane0_out & _3179;
    assign _3180 = ~ f_lane0_out;
    assign _3179 = f_pout[3:3];
    assign _3178 = _535[11:9];
    always @* begin
        case (_3178)
        0:
            _3186 = _3179;
        1:
            _3186 = f_lane0_out;
        2:
            _3186 = _3180;
        3:
            _3186 = _3181;
        4:
            _3186 = _3183;
        5:
            _3186 = f_lane1_out;
        6:
            _3186 = _3184;
        default:
            _3186 = _3185;
        endcase
    end
    assign _3177 = _537[3:3];
    assign _3188 = _3177 ? _3187 : _3186;
    always @* begin
        case (_3166)
        0:
            _3175 = f_lane0_ck;
        1:
            _3175 = f_lane1_ck;
        default:
            _3175 = _3167;
        endcase
    end
    assign _3173 = f_lane1_out & _3167;
    assign _3172 = ~ f_lane1_out;
    assign _3170 = ~ f_lane0_out;
    assign _3171 = _3170 & _3167;
    assign _3169 = f_lane0_out & _3167;
    assign _3168 = ~ f_lane0_out;
    assign _3167 = f_pout[4:4];
    assign _3166 = _535[14:12];
    always @* begin
        case (_3166)
        0:
            _3174 = _3167;
        1:
            _3174 = f_lane0_out;
        2:
            _3174 = _3168;
        3:
            _3174 = _3169;
        4:
            _3174 = _3171;
        5:
            _3174 = f_lane1_out;
        6:
            _3174 = _3172;
        default:
            _3174 = _3173;
        endcase
    end
    assign _3165 = _537[4:4];
    assign _3176 = _3165 ? _3175 : _3174;
    always @* begin
        case (_3154)
        0:
            _3163 = f_lane0_ck;
        1:
            _3163 = f_lane1_ck;
        default:
            _3163 = _3155;
        endcase
    end
    assign _3161 = f_lane1_out & _3155;
    assign _3160 = ~ f_lane1_out;
    assign _3158 = ~ f_lane0_out;
    assign _3159 = _3158 & _3155;
    assign _3157 = f_lane0_out & _3155;
    assign _3156 = ~ f_lane0_out;
    assign _3155 = f_pout[5:5];
    assign _3154 = _535[17:15];
    always @* begin
        case (_3154)
        0:
            _3162 = _3155;
        1:
            _3162 = f_lane0_out;
        2:
            _3162 = _3156;
        3:
            _3162 = _3157;
        4:
            _3162 = _3159;
        5:
            _3162 = f_lane1_out;
        6:
            _3162 = _3160;
        default:
            _3162 = _3161;
        endcase
    end
    assign _3153 = _537[5:5];
    assign _3164 = _3153 ? _3163 : _3162;
    always @* begin
        case (_3142)
        0:
            _3151 = f_lane0_ck;
        1:
            _3151 = f_lane1_ck;
        default:
            _3151 = _3143;
        endcase
    end
    assign _3149 = f_lane1_out & _3143;
    assign _3148 = ~ f_lane1_out;
    assign _3146 = ~ f_lane0_out;
    assign _3147 = _3146 & _3143;
    assign _3145 = f_lane0_out & _3143;
    assign _3144 = ~ f_lane0_out;
    assign _3143 = f_pout[6:6];
    assign _3142 = _535[20:18];
    always @* begin
        case (_3142)
        0:
            _3150 = _3143;
        1:
            _3150 = f_lane0_out;
        2:
            _3150 = _3144;
        3:
            _3150 = _3145;
        4:
            _3150 = _3147;
        5:
            _3150 = f_lane1_out;
        6:
            _3150 = _3148;
        default:
            _3150 = _3149;
        endcase
    end
    assign _3141 = _537[6:6];
    assign _3152 = _3141 ? _3151 : _3150;
    assign _4602 = _2196 & _162;
    assign _162 = host_lane1_cpha;
    assign _4600 = ~ _162;
    assign _4601 = f_strobe1 ? _4600 : _3137;
    assign _4603 = _4591 ? _4602 : _4601;
    assign _4605 = _4586 ? _1677 : _4603;
    assign _163 = _4605;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3137 <= _1677;
        else
            _3137 <= _163;
    end
    assign _165 = host_lane1_cpol;
    assign f_lane1_ck = _165 ^ _3137;
    assign _4624 = _2526 & _167;
    assign _167 = host_lane0_cpha;
    assign _4622 = ~ _167;
    assign _4623 = f_strobe0 ? _4622 : _3133;
    assign _4625 = _4613 ? _4624 : _4623;
    assign _4627 = _4608 ? _1677 : _4625;
    assign _168 = _4627;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3133 <= _1677;
        else
            _3133 <= _168;
    end
    assign _170 = host_lane0_cpol;
    assign f_lane0_ck = _170 ^ _3133;
    always @* begin
        case (_3119)
        0:
            _3139 = f_lane0_ck;
        1:
            _3139 = f_lane1_ck;
        default:
            _3139 = _3123;
        endcase
    end
    assign _3129 = f_lane1_out & _3123;
    assign _3128 = ~ f_lane1_out;
    assign _3126 = ~ f_lane0_out;
    assign _3127 = _3126 & _3123;
    assign _3125 = f_lane0_out & _3123;
    assign _3124 = ~ f_lane0_out;
    assign _7100 = _7099[3:0];
    assign _7102 = { _7100,
                     _2661 };
    assign _7096 = _7095[5:0];
    assign _7098 = { _7096,
                     _3315 };
    assign _7092 = f_tx_sr[6:0];
    assign _7094 = { _7092,
                     _1677 };
    assign _7091 = f_w_tx_pin[0:0];
    assign _7095 = _7091 ? _7094 : f_tx_sr;
    assign _7090 = f_w_tx_pin[1:1];
    assign _7099 = _7090 ? _7098 : _7095;
    assign _7089 = f_w_tx_pin[2:2];
    assign _7103 = _7089 ? _7102 : _7099;
    assign _7104 = _7103 & _4574;
    assign _4570 = _4569[3:0];
    assign _4572 = { _4570,
                     _2661 };
    assign _4566 = _4565[5:0];
    assign _4568 = { _4566,
                     _3315 };
    assign _4562 = _4561[6:0];
    assign _4564 = { _4562,
                     _1677 };
    assign _4559 = 8'b00001111;
    assign _4558 = 8'b00000011;
    always @* begin
        case (_4556)
        0:
            _4561 = _2977;
        1:
            _4561 = _4558;
        2:
            _4561 = _4559;
        default:
            _4561 = _1853;
        endcase
    end
    assign _4551 = f_w_tx_pin[0:0];
    assign _4565 = _4551 ? _4564 : _4561;
    assign _4550 = f_w_tx_pin[1:1];
    assign _4569 = _4550 ? _4568 : _4565;
    assign _4549 = f_w_tx_pin[2:2];
    assign _4573 = _4549 ? _4572 : _4569;
    assign _4536 = ~ f_entry_now;
    assign f_a_tx_en = _4536 & _4541;
    assign _4574 = f_a_tx_en ? _4573 : _1855;
    assign _7087 = ~ _4574;
    assign _7082 = _724[15:8];
    assign _7081 = _685[15:8];
    assign _7083 = _710 ? _7082 : _7081;
    assign _7079 = _1256[78:71];
    assign _7078 = _1250[78:71];
    assign _7077 = _1244[78:71];
    assign _7076 = _605[78:71];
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
    assign _4520 = _724[7:0];
    assign _4519 = _685[7:0];
    assign _4521 = _710 ? _4520 : _4519;
    assign _4517 = _1256[70:63];
    assign _4516 = _1250[70:63];
    assign _4515 = _1244[70:63];
    assign _4514 = _605[70:63];
    always @* begin
        case (f_winner)
        0:
            _4518 = _4514;
        1:
            _4518 = _4515;
        2:
            _4518 = _4516;
        default:
            _4518 = _4517;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4521 : _4518;
    assign _7074 = ~ f_a_mask;
    assign _7075 = f_pout & _7074;
    assign _7086 = _7075 | _7085;
    assign _7088 = _7086 & _7087;
    assign _7105 = _7088 | _7104;
    assign _4511 = _1185 == _3315;
    assign f_drive = _4511 | _1187;
    assign _4513 = f_act_en & f_drive;
    assign _7106 = _4513 ? _7105 : f_pout;
    assign _172 = host_cover_en;
    assign _174 = host_trace_en;
    assign _2783 = _174 & _172;
    assign _2784 = ~ _2783;
    assign _2779 = { gnd,
                     _510 };
    assign _2780 = _2779 < _1915;
    assign _2777 = { gnd,
                     _184 };
    assign _2778 = _2777 < _1915;
    assign _2781 = _2778 & _2780;
    assign _176 = host_crc_expect;
    assign _7067 = 32'b11111111111111111111111111111111;
    assign _4739 = 32'b11101101101110001000001100100000;
    assign _4737 = _4731[31:1];
    assign _4738 = { _1677,
                     _4737 };
    assign _4740 = _4738 ^ _4739;
    assign _4734 = _4731[31:1];
    assign _4735 = { _1677,
                     _4734 };
    assign _4727 = _4721[31:1];
    assign _4728 = { _1677,
                     _4727 };
    assign _4730 = _4728 ^ _4739;
    assign _4724 = _4721[31:1];
    assign _4725 = { _1677,
                     _4724 };
    assign _4717 = _4711[31:1];
    assign _4718 = { _1677,
                     _4717 };
    assign _4720 = _4718 ^ _4739;
    assign _4714 = _4711[31:1];
    assign _4715 = { _1677,
                     _4714 };
    assign _4707 = _4701[31:1];
    assign _4708 = { _1677,
                     _4707 };
    assign _4710 = _4708 ^ _4739;
    assign _4704 = _4701[31:1];
    assign _4705 = { _1677,
                     _4704 };
    assign _4697 = _4691[31:1];
    assign _4698 = { _1677,
                     _4697 };
    assign _4700 = _4698 ^ _4739;
    assign _4694 = _4691[31:1];
    assign _4695 = { _1677,
                     _4694 };
    assign _4687 = _4681[31:1];
    assign _4688 = { _1677,
                     _4687 };
    assign _4690 = _4688 ^ _4739;
    assign _4684 = _4681[31:1];
    assign _4685 = { _1677,
                     _4684 };
    assign _4677 = _4671[31:1];
    assign _4678 = { _1677,
                     _4677 };
    assign _4680 = _4678 ^ _4739;
    assign _4674 = _4671[31:1];
    assign _4675 = { _1677,
                     _4674 };
    assign _4667 = _4661[31:1];
    assign _4668 = { _1677,
                     _4667 };
    assign _4670 = _4668 ^ _4739;
    assign _4664 = _4661[31:1];
    assign _4665 = { _1677,
                     _4664 };
    assign _4658 = _299[127:120];
    assign _4657 = _299[119:112];
    assign _4656 = _299[111:104];
    assign _4655 = _299[103:96];
    assign _4654 = _299[95:88];
    assign _4653 = _299[87:80];
    assign _4652 = _299[79:72];
    assign _4651 = _299[71:64];
    assign _4650 = _299[63:56];
    assign _4649 = _299[55:48];
    assign _4648 = _299[47:40];
    assign _4647 = _299[39:32];
    assign _4646 = _299[31:24];
    assign _4645 = _299[23:16];
    assign _4644 = _299[15:8];
    assign _4643 = _299[7:0];
    assign _4640 = f_sw_cnt[3:0];
    assign _4642 = _4640 - _2656;
    always @* begin
        case (_4642)
        0:
            _4659 = _4643;
        1:
            _4659 = _4644;
        2:
            _4659 = _4645;
        3:
            _4659 = _4646;
        4:
            _4659 = _4647;
        5:
            _4659 = _4648;
        6:
            _4659 = _4649;
        7:
            _4659 = _4650;
        8:
            _4659 = _4651;
        9:
            _4659 = _4652;
        10:
            _4659 = _4653;
        11:
            _4659 = _4654;
        12:
            _4659 = _4655;
        13:
            _4659 = _4656;
        14:
            _4659 = _4657;
        default:
            _4659 = _4658;
        endcase
    end
    assign _4660 = { _585,
                     _4659 };
    assign _4637 = f_sw_cnt == _1692;
    assign _4638 = ~ _4637;
    assign _4742 = _4638 ? _4741 : _4635;
    assign _4635 = _4630 ? _7067 : _4633;
    assign _4743 = f_sweeping ? _4742 : _4635;
    assign _177 = _4743;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4633 <= _7067;
        else
            _4633 <= _177;
    end
    assign _4661 = _4633 ^ _4660;
    assign _4662 = _4661[0:0];
    assign _4671 = _4662 ? _4670 : _4665;
    assign _4672 = _4671[0:0];
    assign _4681 = _4672 ? _4680 : _4675;
    assign _4682 = _4681[0:0];
    assign _4691 = _4682 ? _4690 : _4685;
    assign _4692 = _4691[0:0];
    assign _4701 = _4692 ? _4700 : _4695;
    assign _4702 = _4701[0:0];
    assign _4711 = _4702 ? _4710 : _4705;
    assign _4712 = _4711[0:0];
    assign _4721 = _4712 ? _4720 : _4715;
    assign _4722 = _4721[0:0];
    assign _4731 = _4722 ? _4730 : _4725;
    assign _4732 = _4731[0:0];
    assign _4741 = _4732 ? _4740 : _4735;
    assign _7068 = _4741 ^ _7067;
    assign f_sw_match = _7068 == _176;
    assign _7070 = f_sw_last ? f_sw_match : _7066;
    assign _7072 = _7054 ? _1677 : _7070;
    assign _7061 = f_store_we | _180;
    assign _7062 = _7061 | f_spec_we;
    assign _7064 = _7062 ? _1677 : f_image_valid;
    assign _7066 = _4630 ? _1677 : _7064;
    assign _4746 = 13'b0000000000001;
    assign _4747 = f_sw_cnt + _4746;
    assign _4745 = _4630 ? _1692 : f_sw_cnt;
    assign _4748 = f_sweeping ? _4747 : _4745;
    assign _178 = _4748;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_sw_cnt <= _1692;
        else
            f_sw_cnt <= _178;
    end
    assign f_sw_last = f_sw_cnt == _1917;
    assign _7057 = f_sw_last ? _1677 : _7050;
    assign _180 = host_crc_expect_we;
    assign _7051 = _532 | _498;
    assign _7052 = _7051 | _180;
    assign _7053 = _7052 | f_spec_we;
    assign _7054 = f_sweeping & _7053;
    assign _7059 = _7054 ? _1677 : _7057;
    assign _4629 = ~ f_sweeping;
    assign _7043 = f_entry_now ? _1847 : _545;
    assign _7039 = _6968 ? _1846 : _545;
    assign _7030 = f_policy == _3236;
    assign _7032 = _7030 ? _3315 : _545;
    assign _7029 = f_policy == _1847;
    assign _7034 = _7029 ? _1846 : _7032;
    assign _7028 = f_policy == _3315;
    assign _7036 = _7028 ? _3315 : _7034;
    assign _7037 = f_viol_now ? _7036 : _545;
    assign _1815 = f_chgmask3 & f_multi_eff;
    assign _1817 = _1815 == _1855;
    assign _1808 = _1763 == _1674;
    assign _1803 = 16'b0000000000000000;
    assign _1804 = _1763 == _1803;
    assign _1805 = _1804 & _1785;
    assign _1802 = _1725 == _1759;
    assign _1806 = _1802 | _1805;
    assign _1809 = _1724 ? _1808 : _1806;
    assign _1799 = _1214[3:0];
    assign _1801 = _1799 == _2661;
    assign _1810 = _1801 | _1809;
    assign _1797 = _1763 == _1674;
    assign _1793 = _1763 == _1803;
    assign _1794 = _1793 & _1785;
    assign _1791 = _1725 == _1759;
    assign _1795 = _1791 | _1794;
    assign _1798 = _1724 ? _1797 : _1795;
    assign _1789 = _1743 == _1674;
    assign _1784 = { _1692,
                     f_adjage3 };
    assign _1785 = _1722 < _1784;
    assign _1782 = _1743 == _1803;
    assign _1786 = _1782 & _1785;
    assign _1780 = _1725 == _1740;
    assign _1787 = _1780 | _1786;
    assign _1790 = _1724 ? _1789 : _1787;
    assign _1779 = _1256[104:103];
    always @* begin
        case (_1779)
        0:
            _1811 = vdd;
        1:
            _1811 = _1790;
        2:
            _1811 = _1798;
        default:
            _1811 = _1810;
        endcase
    end
    assign _1778 = ~ _1187;
    assign _1812 = _1778 | _1811;
    assign _1763 = _1256[57:42];
    assign _1765 = _1763 == _1674;
    assign _1758 = 17'b00000000000000000;
    assign _1753 = _1621[73:58];
    assign _1751 = _299[73:58];
    assign _1750 = _594[73:58];
    assign _1748 = f_beat_r == _2849;
    assign _1749 = f_in_fetch & _1748;
    assign _1752 = _1749 ? _1751 : _1750;
    assign _1754 = _654 ? _1753 : _1752;
    assign _1755 = { gnd,
                     _1754 };
    assign _1756 = _1755 + _1736;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1759 <= _1758;
        else
            _1759 <= _1756;
    end
    assign _1760 = _1759 < _1725;
    assign _1761 = ~ _1760;
    assign _1743 = _1256[41:26];
    assign _1745 = _1743 == _1803;
    assign _1735 = 14'b00000000000000;
    assign _1736 = { _1735,
                     _1661 };
    assign _1732 = _1621[57:42];
    assign _1730 = _299[57:42];
    assign _1729 = _594[57:42];
    assign _1727 = f_beat_r == _2849;
    assign _1728 = f_in_fetch & _1727;
    assign _1731 = _1728 ? _1730 : _1729;
    assign _1733 = _654 ? _1732 : _1731;
    assign _1734 = { gnd,
                     _1733 };
    assign _1737 = _1734 + _1736;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1740 <= _1758;
        else
            _1740 <= _1737;
    end
    assign _1725 = { gnd,
                     _1722 };
    assign _1741 = _1725 < _1740;
    assign _1742 = ~ _1741;
    assign _1746 = _1742 | _1745;
    assign _1762 = _1746 & _1761;
    assign _1667 = _1256[25:24];
    always @* begin
        case (_1667)
        0:
            _1722 = f_clk0;
        1:
            _1722 = _638;
        2:
            _1722 = _641;
        default:
            _1722 = _641;
        endcase
    end
    assign _1724 = _1722 == _1674;
    assign _1766 = _1724 ? _1765 : _1762;
    assign _1716 = f_changed_all & f_chgmask3;
    assign _1718 = _1716 == _1855;
    assign _1719 = ~ _1718;
    assign _1715 = f_chgmask3 == _1855;
    assign _1720 = _1715 | _1719;
    assign _1709 = _1256[7:0];
    assign _1707 = _1256[15:8];
    assign _1708 = f_pins_s ^ _1707;
    assign _1710 = _1708 & _1709;
    assign _1712 = _1710 == _1855;
    assign _1713 = f_valid3 & _1712;
    assign _1721 = _1713 & _1720;
    assign _1767 = _1721 & _1766;
    assign _1777 = _1767 & _1776;
    assign _1813 = _1777 & _1812;
    assign _1814 = f_in_eval & _1813;
    assign _1818 = _1814 & _1817;
    assign f_fire3 = _1818 & _1271;
    assign _1236 = f_chgmask0 & f_multi_eff;
    assign _1238 = _1236 == _1855;
    assign _1224 = _1051 == _1674;
    assign _1220 = _1051 == _1803;
    assign _1221 = _1220 & _1198;
    assign _1218 = _646 == _1047;
    assign _1222 = _1218 | _1221;
    assign _1225 = _644 ? _1224 : _1222;
    assign _1215 = _1214[3:0];
    assign _1217 = _1215 == _2661;
    assign _1226 = _1217 | _1225;
    assign _1210 = _1051 == _1674;
    assign _1206 = _1051 == _1803;
    assign _1207 = _1206 & _1198;
    assign _1204 = _646 == _1047;
    assign _1208 = _1204 | _1207;
    assign _1211 = _644 ? _1210 : _1208;
    assign _1202 = _1031 == _1674;
    assign _1197 = { _1692,
                     f_adjage0 };
    assign _1198 = _642 < _1197;
    assign _1192 = _1031 == _1803;
    assign _1199 = _1192 & _1198;
    assign _1190 = _646 == _1028;
    assign _1200 = _1190 | _1199;
    assign _1203 = _644 ? _1202 : _1200;
    assign _1189 = _605[104:103];
    always @* begin
        case (_1189)
        0:
            _1227 = vdd;
        1:
            _1227 = _1203;
        2:
            _1227 = _1211;
        default:
            _1227 = _1226;
        endcase
    end
    assign _1188 = ~ _1187;
    assign _1228 = _1188 | _1227;
    assign _1051 = _605[57:42];
    assign _1053 = _1051 == _1674;
    assign _1041 = f_shadow0[121:106];
    assign _1039 = _299[121:106];
    assign _1038 = _603[121:106];
    assign _1036 = f_beat_r == _2879;
    assign _1037 = f_in_fetch & _1036;
    assign _1040 = _1037 ? _1039 : _1038;
    assign _1042 = _654 ? _1041 : _1040;
    assign _1043 = { gnd,
                     _1042 };
    assign _1044 = _1043 + _1024;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1047 <= _1758;
        else
            _1047 <= _1044;
    end
    assign _1048 = _1047 < _646;
    assign _1049 = ~ _1048;
    assign _1031 = _605[41:26];
    assign _1033 = _1031 == _1803;
    assign _1024 = { _1735,
                     _1023 };
    assign _664 = f_shadow0[105:90];
    assign _659 = _299[105:90];
    assign _658 = _603[105:90];
    assign _656 = f_beat_r == _2879;
    assign _657 = f_in_fetch & _656;
    assign _660 = _657 ? _659 : _658;
    assign _665 = _654 ? _664 : _660;
    assign _666 = { gnd,
                    _665 };
    assign _1025 = _666 + _1024;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1028 <= _1758;
        else
            _1028 <= _1025;
    end
    assign _646 = { gnd,
                    _642 };
    assign _1029 = _646 < _1028;
    assign _1030 = ~ _1029;
    assign _1034 = _1030 | _1033;
    assign _1050 = _1034 & _1049;
    assign _632 = _605[25:24];
    always @* begin
        case (_632)
        0:
            _642 = f_clk0;
        1:
            _642 = _638;
        2:
            _642 = _641;
        default:
            _642 = _641;
        endcase
    end
    assign _644 = _642 == _1674;
    assign _1054 = _644 ? _1053 : _1050;
    assign _626 = f_changed_all & f_chgmask0;
    assign _628 = _626 == _1855;
    assign _629 = ~ _628;
    assign _616 = f_chgmask0 == _1855;
    assign _630 = _616 | _629;
    assign _609 = _605[7:0];
    assign _607 = _605[15:8];
    assign _608 = f_pins_s ^ _607;
    assign _610 = _608 & _609;
    assign _612 = _610 == _1855;
    assign _593 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _7018 = f_beat_r == _2849;
    assign _7019 = _7018 ? _299 : _594;
    assign _7010 = f_beat_r + _2879;
    assign _7012 = _710 ? _1685 : _7010;
    assign _7006 = _6968 ? _1685 : f_beat_r;
    assign _7001 = f_policy == _1847;
    assign _7003 = _7001 ? _1685 : f_beat_r;
    assign _3297 = f_changed_all & f_watch;
    assign _3299 = _3297 == _1855;
    assign _3300 = ~ _3299;
    assign _3295 = ~ _1820;
    assign _3296 = f_in_eval & _3295;
    assign f_unexp_now = _3296 & _3300;
    assign _4752 = ~ f_amb_now;
    assign _4753 = _3294 & _4752;
    assign _4755 = _4753 ? _2789 : _4751;
    assign _4756 = _1820 ? _4751 : _4755;
    assign _4751 = f_act_en ? _1677 : _3292;
    assign _4749 = _545 == _1847;
    assign _4757 = _4749 ? _4756 : _4751;
    assign _181 = _4757;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _3292 <= _1677;
        else
            _3292 <= _181;
    end
    assign _3293 = ~ _3292;
    assign _6995 = { _1692,
                     _5688 };
    assign _6991 = _690 & f_tick;
    assign _6990 = 15'b000000000000000;
    assign _6992 = { _6990,
                     _6991 };
    assign _6987 = 16'b0000000000000001;
    assign _6988 = f_clk0 + _6987;
    assign _6984 = f_clk0 == _1674;
    assign _6985 = ~ _6984;
    assign _6986 = f_tick & _6985;
    assign _6989 = _6986 ? _6988 : f_clk0;
    assign _6981 = f_ent_rst[0:0];
    assign _6982 = f_pre_fix & _6981;
    assign _6993 = _6982 ? _6992 : _6989;
    assign _6979 = f_a_rst[0:0];
    assign _716 = f_pf_got == _3605;
    assign _720 = _716 & f_pf_infl;
    assign _714 = f_pf_got[2:2];
    assign _721 = _714 | _720;
    assign _709 = f_pf_loc == _708;
    assign _704 = 6'b000000;
    assign _4806 = _4805 ? _4801 : f_pf_loc;
    assign _182 = _4806;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pf_loc <= _704;
        else
            f_pf_loc <= _182;
    end
    assign _4798 = _4780 ? _4759 : _4763;
    assign _4797 = _4783 ? _4768 : _4773;
    assign _4799 = _4794 ? _4798 : _4797;
    assign _4795 = _4783 | _4785;
    assign _4794 = _4780 | _4781;
    assign _4796 = _4794 | _4795;
    assign _4800 = _4796 ? _4799 : _4773;
    assign _4791 = _4762 ? _4759 : _4763;
    assign _4790 = _4771 ? _4768 : _4773;
    assign _4792 = _4787 ? _4791 : _4790;
    assign _4788 = _4771 | _4776;
    assign _4787 = _4762 | _4766;
    assign _4789 = _4787 | _4788;
    assign _4793 = _4789 ? _4792 : _4773;
    assign _1771 = _1256[62:62];
    assign _1770 = _1768 == _2661;
    assign _1772 = _1770 & _1771;
    assign _1773 = _1772 & f_tx_last;
    assign _1774 = ~ _1773;
    assign _1768 = _1256[61:58];
    always @* begin
        case (_1768)
        0:
            _1775 = _1774;
        1:
            _1775 = _1070;
        2:
            _1775 = _1074;
        3:
            _1775 = _1078;
        4:
            _1775 = f_tx_empty;
        5:
            _1775 = _1082;
        6:
            _1775 = f_flag6;
        7:
            _1775 = f_match_a;
        8:
            _1775 = _1134;
        9:
            _1775 = _1137;
        10:
            _1775 = _1140;
        11:
            _1775 = _1143;
        12:
            _1775 = _1148;
        13:
            _1775 = f_flag13;
        14:
            _1775 = _1171;
        default:
            _1775 = f_flag15;
        endcase
    end
    assign _1776 = _1775 ^ _1771;
    assign _4785 = _4776 & _1776;
    assign _4783 = _4771 & _1558;
    assign _4781 = _4766 & _1392;
    assign _1059 = _605[62:62];
    assign _1058 = _1056 == _2661;
    assign _1060 = _1058 & _1059;
    assign _1064 = _1060 & f_tx_last;
    assign _1065 = ~ _1064;
    assign _1056 = _605[61:58];
    always @* begin
        case (_1056)
        0:
            _1180 = _1065;
        1:
            _1180 = _1070;
        2:
            _1180 = _1074;
        3:
            _1180 = _1078;
        4:
            _1180 = f_tx_empty;
        5:
            _1180 = _1082;
        6:
            _1180 = f_flag6;
        7:
            _1180 = f_match_a;
        8:
            _1180 = _1134;
        9:
            _1180 = _1137;
        10:
            _1180 = _1140;
        11:
            _1180 = _1143;
        12:
            _1180 = _1148;
        13:
            _1180 = f_flag13;
        14:
            _1180 = _1171;
        default:
            _1180 = f_flag15;
        endcase
    end
    assign _1181 = _1180 ^ _1059;
    assign _4780 = _4762 & _1181;
    assign _4782 = _4780 | _4781;
    assign _4784 = _4782 | _4783;
    assign _4786 = _4784 | _4785;
    assign _4801 = _4786 ? _4800 : _4793;
    assign _4802 = _4801 == f_pf_loc;
    assign _4803 = ~ _4802;
    assign _4779 = ~ f_pf_on;
    assign _4804 = _4779 | _4803;
    assign _4774 = _4773 == _708;
    assign _4775 = ~ _4774;
    assign _4776 = f_valid3 & _4775;
    assign _4769 = _4768 == _708;
    assign _4770 = ~ _4769;
    assign _4771 = f_valid2 & _4770;
    assign _4764 = _4763 == _708;
    assign _4765 = ~ _4764;
    assign _4766 = f_valid1 & _4765;
    assign _184 = host_start_loc;
    assign _4773 = _1256[110:105];
    assign _4768 = _1250[110:105];
    assign _4763 = _1244[110:105];
    assign _1600 = f_chgmask2 & f_multi_eff;
    assign _1602 = _1600 == _1855;
    assign _1593 = _1545 == _1674;
    assign _1589 = _1545 == _1803;
    assign _1590 = _1589 & _1570;
    assign _1587 = _1458 == _1541;
    assign _1591 = _1587 | _1590;
    assign _1594 = _1457 ? _1593 : _1591;
    assign _1584 = _1214[3:0];
    assign _1586 = _1584 == _2661;
    assign _1595 = _1586 | _1594;
    assign _1582 = _1545 == _1674;
    assign _1578 = _1545 == _1803;
    assign _1579 = _1578 & _1570;
    assign _1576 = _1458 == _1541;
    assign _1580 = _1576 | _1579;
    assign _1583 = _1457 ? _1582 : _1580;
    assign _1574 = _1525 == _1674;
    assign _1569 = { _1692,
                     f_adjage2 };
    assign _1570 = _1455 < _1569;
    assign _1564 = _1525 == _1803;
    assign _1571 = _1564 & _1570;
    assign _1562 = _1458 == _1522;
    assign _1572 = _1562 | _1571;
    assign _1575 = _1457 ? _1574 : _1572;
    assign _1561 = _1250[104:103];
    always @* begin
        case (_1561)
        0:
            _1596 = vdd;
        1:
            _1596 = _1575;
        2:
            _1596 = _1583;
        default:
            _1596 = _1595;
        endcase
    end
    assign _1560 = ~ _1187;
    assign _1597 = _1560 | _1596;
    assign _1553 = _1250[62:62];
    assign _1552 = _1550 == _2661;
    assign _1554 = _1552 & _1553;
    assign _1555 = _1554 & f_tx_last;
    assign _1556 = ~ _1555;
    assign _1550 = _1250[61:58];
    always @* begin
        case (_1550)
        0:
            _1557 = _1556;
        1:
            _1557 = _1070;
        2:
            _1557 = _1074;
        3:
            _1557 = _1078;
        4:
            _1557 = f_tx_empty;
        5:
            _1557 = _1082;
        6:
            _1557 = f_flag6;
        7:
            _1557 = f_match_a;
        8:
            _1557 = _1134;
        9:
            _1557 = _1137;
        10:
            _1557 = _1140;
        11:
            _1557 = _1143;
        12:
            _1557 = _1148;
        13:
            _1557 = f_flag13;
        14:
            _1557 = _1171;
        default:
            _1557 = f_flag15;
        endcase
    end
    assign _1558 = _1557 ^ _1553;
    assign _1545 = _1250[57:42];
    assign _1547 = _1545 == _1674;
    assign _1535 = f_shadow2[89:74];
    assign _1533 = _299[89:74];
    assign _1532 = _597[89:74];
    assign _1530 = f_beat_r == _3605;
    assign _1531 = f_in_fetch & _1530;
    assign _1534 = _1531 ? _1533 : _1532;
    assign _1536 = _654 ? _1535 : _1534;
    assign _1537 = { gnd,
                     _1536 };
    assign _1538 = _1537 + _1518;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1541 <= _1758;
        else
            _1541 <= _1538;
    end
    assign _1542 = _1541 < _1458;
    assign _1543 = ~ _1542;
    assign _1525 = _1250[41:26];
    assign _1527 = _1525 == _1803;
    assign _1518 = { _1735,
                     _1517 };
    assign _1468 = f_shadow2[73:58];
    assign _1463 = _299[73:58];
    assign _1462 = _597[73:58];
    assign _1460 = f_beat_r == _3605;
    assign _1461 = f_in_fetch & _1460;
    assign _1464 = _1461 ? _1463 : _1462;
    assign _1469 = _654 ? _1468 : _1464;
    assign _1470 = { gnd,
                     _1469 };
    assign _1519 = _1470 + _1518;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1522 <= _1758;
        else
            _1522 <= _1519;
    end
    assign _1458 = { gnd,
                     _1455 };
    assign _1523 = _1458 < _1522;
    assign _1524 = ~ _1523;
    assign _1528 = _1524 | _1527;
    assign _1544 = _1528 & _1543;
    assign _1454 = _1250[25:24];
    always @* begin
        case (_1454)
        0:
            _1455 = f_clk0;
        1:
            _1455 = _638;
        2:
            _1455 = _641;
        default:
            _1455 = _641;
        endcase
    end
    assign _1457 = _1455 == _1674;
    assign _1548 = _1457 ? _1547 : _1544;
    assign _1448 = f_changed_all & f_chgmask2;
    assign _1450 = _1448 == _1855;
    assign _1451 = ~ _1450;
    assign _1447 = f_chgmask2 == _1855;
    assign _1452 = _1447 | _1451;
    assign _1441 = _1250[7:0];
    assign _1439 = _1250[15:8];
    assign _1440 = f_pins_s ^ _1439;
    assign _1442 = _1440 & _1441;
    assign _1444 = _1442 == _1855;
    assign _1445 = f_valid2 & _1444;
    assign _1453 = _1445 & _1452;
    assign _1549 = _1453 & _1548;
    assign _1559 = _1549 & _1558;
    assign _1598 = _1559 & _1597;
    assign _1599 = f_in_eval & _1598;
    assign _1603 = _1599 & _1602;
    assign f_fire2 = _1603 & _1271;
    assign _1607 = f_fire2 ? _1847 : _3236;
    assign _1270 = f_policy == _1846;
    assign f_valid3 = _1256[111:111];
    assign _1260 = f_valid3 ? f_chgmask3 : _1855;
    assign f_valid2 = _1250[111:111];
    assign _1254 = f_valid2 ? f_chgmask2 : _1855;
    assign _1248 = f_valid1 ? f_chgmask1 : _1855;
    assign _1242 = f_valid0 ? f_chgmask0 : _1855;
    assign _1243 = f_watch | _1242;
    assign _1249 = _1243 | _1248;
    assign _1255 = _1249 | _1254;
    assign f_relevant = _1255 | _1260;
    assign _1262 = f_multi_eff & f_relevant;
    assign _1264 = _1262 == _1855;
    assign _1265 = ~ _1264;
    assign f_amb_now = f_in_eval & _1265;
    assign _1267 = ~ f_amb_now;
    assign _1271 = _1267 | _1270;
    assign _1234 = f_changed & f_chg_now;
    assign _4811 = f_changed & f_chg_now;
    assign _4812 = _1233 | _4811;
    assign _4808 = _545 == _1847;
    assign _4810 = _4808 ? _1855 : _1233;
    assign _4807 = _545 == _1846;
    assign _4813 = _4807 ? _4812 : _4810;
    assign _4815 = _2785 ? _1855 : _4813;
    assign _185 = _4815;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1233 <= _1855;
        else
            _1233 <= _185;
    end
    assign f_multi_eff = _1233 | _1234;
    assign _1434 = f_chgmask1 & f_multi_eff;
    assign _1436 = _1434 == _1855;
    assign _1427 = _1379 == _1674;
    assign _1423 = _1379 == _1803;
    assign _1424 = _1423 & _1404;
    assign _1421 = _1292 == _1375;
    assign _1425 = _1421 | _1424;
    assign _1428 = _1291 ? _1427 : _1425;
    assign _1212 = 16'b1010110011100001;
    assign _4820 = _1214[10:10];
    assign _4819 = _1214[12:12];
    assign _4821 = _4819 ^ _4820;
    assign _4818 = _1214[13:13];
    assign _4822 = _4818 ^ _4821;
    assign _4817 = _1214[15:15];
    assign _4823 = _4817 ^ _4822;
    assign _4816 = _1214[14:0];
    assign _4824 = { _4816,
                     _4823 };
    assign _186 = _4824;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1214 <= _1212;
        else
            _1214 <= _186;
    end
    assign _1418 = _1214[3:0];
    assign _1420 = _1418 == _2661;
    assign _1429 = _1420 | _1428;
    assign _1416 = _1379 == _1674;
    assign _1412 = _1379 == _1803;
    assign _1413 = _1412 & _1404;
    assign _1410 = _1292 == _1375;
    assign _1414 = _1410 | _1413;
    assign _1417 = _1291 ? _1416 : _1414;
    assign _1408 = _1359 == _1674;
    assign _1403 = { _1692,
                     f_adjage1 };
    assign _1404 = _1289 < _1403;
    assign _1398 = _1359 == _1803;
    assign _1405 = _1398 & _1404;
    assign _1396 = _1292 == _1356;
    assign _1406 = _1396 | _1405;
    assign _1409 = _1291 ? _1408 : _1406;
    assign _1395 = _1244[104:103];
    always @* begin
        case (_1395)
        0:
            _1430 = vdd;
        1:
            _1430 = _1409;
        2:
            _1430 = _1417;
        default:
            _1430 = _1429;
        endcase
    end
    assign _188 = host_role;
    assign _4825 = _2785 ? _188 : _1185;
    assign _189 = _4825;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1185 <= _3315;
        else
            _1185 <= _189;
    end
    assign _1187 = _1185 == _1847;
    assign _1394 = ~ _1187;
    assign _1431 = _1394 | _1430;
    assign _191 = host_match_b;
    assign _1175 = f_rx_sr ^ _191;
    assign _1176 = _1175 & _217;
    assign _1178 = _1176 == _1855;
    assign _4829 = _2939 ? _2789 : _4827;
    assign _4827 = _2905 ? _2789 : _1174;
    assign _4830 = _2127 ? _4829 : _4827;
    assign _4832 = _2890 ? _1677 : _4830;
    assign _4834 = _2888 ? _1677 : _4832;
    assign _192 = _4834;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1174 <= _1677;
        else
            _1174 <= _192;
    end
    assign f_flag15 = _221 ? _1178 : _1174;
    assign _5332 = _4853[7:0];
    assign _5333 = _5332 == _5131;
    assign _5298 = _4853[7:0];
    assign _5299 = _5298 + _5131;
    assign _5300 = { _1855,
                     _5299 };
    assign _5294 = 16'b1010000000000001;
    assign _5292 = _5286[15:1];
    assign _5293 = { _1677,
                     _5292 };
    assign _5295 = _5293 ^ _5294;
    assign _5289 = _5286[15:1];
    assign _5290 = { _1677,
                     _5289 };
    assign _5282 = _5276[15:1];
    assign _5283 = { _1677,
                     _5282 };
    assign _5285 = _5283 ^ _5294;
    assign _5279 = _5276[15:1];
    assign _5280 = { _1677,
                     _5279 };
    assign _5272 = _5266[15:1];
    assign _5273 = { _1677,
                     _5272 };
    assign _5275 = _5273 ^ _5294;
    assign _5269 = _5266[15:1];
    assign _5270 = { _1677,
                     _5269 };
    assign _5262 = _5256[15:1];
    assign _5263 = { _1677,
                     _5262 };
    assign _5265 = _5263 ^ _5294;
    assign _5259 = _5256[15:1];
    assign _5260 = { _1677,
                     _5259 };
    assign _5252 = _5246[15:1];
    assign _5253 = { _1677,
                     _5252 };
    assign _5255 = _5253 ^ _5294;
    assign _5249 = _5246[15:1];
    assign _5250 = { _1677,
                     _5249 };
    assign _5242 = _5236[15:1];
    assign _5243 = { _1677,
                     _5242 };
    assign _5245 = _5243 ^ _5294;
    assign _5239 = _5236[15:1];
    assign _5240 = { _1677,
                     _5239 };
    assign _5232 = _5226[15:1];
    assign _5233 = { _1677,
                     _5232 };
    assign _5235 = _5233 ^ _5294;
    assign _5229 = _5226[15:1];
    assign _5230 = { _1677,
                     _5229 };
    assign _5222 = _5216[15:1];
    assign _5223 = { _1677,
                     _5222 };
    assign _5225 = _5223 ^ _5294;
    assign _5219 = _5216[15:1];
    assign _5220 = { _1677,
                     _5219 };
    assign _5215 = { _1855,
                     _5131 };
    assign _5216 = _4853 ^ _5215;
    assign _5217 = _5216[0:0];
    assign _5226 = _5217 ? _5225 : _5220;
    assign _5227 = _5226[0:0];
    assign _5236 = _5227 ? _5235 : _5230;
    assign _5237 = _5236[0:0];
    assign _5246 = _5237 ? _5245 : _5240;
    assign _5247 = _5246[0:0];
    assign _5256 = _5247 ? _5255 : _5250;
    assign _5257 = _5256[0:0];
    assign _5266 = _5257 ? _5265 : _5260;
    assign _5267 = _5266[0:0];
    assign _5276 = _5267 ? _5275 : _5270;
    assign _5277 = _5276[0:0];
    assign _5286 = _5277 ? _5285 : _5280;
    assign _5287 = _5286[0:0];
    assign _5296 = _5287 ? _5295 : _5290;
    assign _5210 = 8'b00000111;
    assign _5207 = _5202[6:0];
    assign _5209 = { _5207,
                     _1677 };
    assign _5211 = _5209 ^ _5210;
    assign _5204 = _5202[6:0];
    assign _5206 = { _5204,
                     _1677 };
    assign _5197 = _5192[6:0];
    assign _5199 = { _5197,
                     _1677 };
    assign _5201 = _5199 ^ _5210;
    assign _5194 = _5192[6:0];
    assign _5196 = { _5194,
                     _1677 };
    assign _5187 = _5182[6:0];
    assign _5189 = { _5187,
                     _1677 };
    assign _5191 = _5189 ^ _5210;
    assign _5184 = _5182[6:0];
    assign _5186 = { _5184,
                     _1677 };
    assign _5177 = _5172[6:0];
    assign _5179 = { _5177,
                     _1677 };
    assign _5181 = _5179 ^ _5210;
    assign _5174 = _5172[6:0];
    assign _5176 = { _5174,
                     _1677 };
    assign _5167 = _5162[6:0];
    assign _5169 = { _5167,
                     _1677 };
    assign _5171 = _5169 ^ _5210;
    assign _5164 = _5162[6:0];
    assign _5166 = { _5164,
                     _1677 };
    assign _5157 = _5152[6:0];
    assign _5159 = { _5157,
                     _1677 };
    assign _5161 = _5159 ^ _5210;
    assign _5154 = _5152[6:0];
    assign _5156 = { _5154,
                     _1677 };
    assign _5147 = _5142[6:0];
    assign _5149 = { _5147,
                     _1677 };
    assign _5151 = _5149 ^ _5210;
    assign _5144 = _5142[6:0];
    assign _5146 = { _5144,
                     _1677 };
    assign _5137 = _5132[6:0];
    assign _5139 = { _5137,
                     _1677 };
    assign _5141 = _5139 ^ _5210;
    assign _5134 = _5132[6:0];
    assign _5136 = { _5134,
                     _1677 };
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5130 <= _1855;
        else
            _5130 <= _5127;
    end
    assign _4856 = _198[2:2];
    assign _5131 = _4856 ? _5130 : f_eng_d;
    assign _4855 = _4853[7:0];
    assign _5132 = _4855 ^ _5131;
    assign _5133 = _5132[7:7];
    assign _5142 = _5133 ? _5141 : _5136;
    assign _5143 = _5142[7:7];
    assign _5152 = _5143 ? _5151 : _5146;
    assign _5153 = _5152[7:7];
    assign _5162 = _5153 ? _5161 : _5156;
    assign _5163 = _5162[7:7];
    assign _5172 = _5163 ? _5171 : _5166;
    assign _5173 = _5172[7:7];
    assign _5182 = _5173 ? _5181 : _5176;
    assign _5183 = _5182[7:7];
    assign _5192 = _5183 ? _5191 : _5186;
    assign _5193 = _5192[7:7];
    assign _5202 = _5193 ? _5201 : _5196;
    assign _5203 = _5202[7:7];
    assign _5212 = _5203 ? _5211 : _5206;
    assign _5213 = { _1855,
                     _5212 };
    assign _4849 = _4835 == _1847;
    assign _4852 = _4849 ? _1674 : _1803;
    assign _5304 = _4835 == _3315;
    assign _5306 = _5304 ? _1803 : _4852;
    assign _5302 = _4844 ? _5301 : _2796;
    assign _5307 = _4838 ? _5306 : _5302;
    assign _193 = _5307;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2796 <= _1803;
        else
            _2796 <= _193;
    end
    assign _5323 = _4844 ? _1677 : _4847;
    assign _5319 = f_w_rx_pin[2:2];
    assign _5317 = f_w_rx_op == _3315;
    assign _5318 = _1820 & _5317;
    assign _5320 = _5318 & _5319;
    assign _5315 = _5314 | _349;
    assign _5321 = _5315 | _5320;
    assign _5325 = _5321 ? _2789 : _5323;
    assign _5327 = _4838 ? _1677 : _5325;
    assign _194 = _5327;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4847 <= _1677;
        else
            _4847 <= _194;
    end
    assign _4853 = _4847 ? _4852 : _2796;
    always @* begin
        case (_4835)
        0:
            _5301 = _4853;
        1:
            _5301 = _5213;
        2:
            _5301 = _5296;
        default:
            _5301 = _5300;
        endcase
    end
    assign _5331 = _5301 == _1803;
    assign _5329 = _4835 == _3236;
    assign _5334 = _5329 ? _5333 : _5331;
    assign _4840 = f_act_en & _3504;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4843 <= _1677;
        else
            _4843 <= _4840;
    end
    assign _4839 = _198[2:2];
    assign _4844 = _4839 ? _4843 : f_eng_push;
    assign _5335 = _4844 ? _5334 : _1170;
    assign _4835 = _198[1:0];
    assign _4837 = _4835 == _3315;
    assign _4838 = _2785 | _4837;
    assign _5337 = _4838 ? _1677 : _5335;
    assign _195 = _5337;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1170 <= _1677;
        else
            _1170 <= _195;
    end
    assign _5344 = _5343 ^ _203;
    assign _5345 = _5344 & _201;
    assign _5347 = _5345 == _1803;
    assign _5338 = ~ _371;
    assign _5348 = _5338 & _5347;
    assign _5350 = _5348 ? _2789 : _1167;
    assign _5351 = _2136 ? _5350 : _1167;
    assign _5352 = _2939 ? _1167 : _5351;
    assign _5353 = _2127 ? _5352 : _1167;
    assign _5355 = _2890 ? _1677 : _5353;
    assign _5357 = _2888 ? _1677 : _5355;
    assign _196 = _5357;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1167 <= _1677;
        else
            _1167 <= _196;
    end
    assign _198 = host_crc_cfg;
    assign _1161 = _198[1:0];
    assign _1163 = _1161 == _3315;
    assign _1164 = ~ _1163;
    assign _1171 = _1164 ? _1170 : _1167;
    assign _5358 = _3055 ? _4914 : f_prev_rx;
    assign _5360 = _2785 ? _1855 : _5358;
    assign _199 = _5360;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_prev_rx <= _1855;
        else
            f_prev_rx <= _199;
    end
    assign _1155 = ~ f_prev_rx;
    assign _1156 = f_rx_sr ^ _1155;
    assign _1157 = _1156 & _217;
    assign _1159 = _1157 == _1855;
    assign _201 = host_lane1_sync_mask;
    assign _203 = host_lane1_sync;
    assign _5398 = g_crc[31:16];
    assign _5399 = _5398 ^ _203;
    assign _5400 = _5399 & _201;
    assign _5402 = _5400 == _1803;
    assign _5373 = _2930 == _5372;
    assign _5374 = ~ _5373;
    assign _5376 = _5367 ? _5375 : g_crc_bad;
    assign _5377 = _2136 ? _5376 : g_crc_bad;
    assign _5378 = _2939 ? g_crc_bad : _5377;
    assign _5379 = _2127 ? _5378 : g_crc_bad;
    assign _5381 = _2890 ? _1677 : _5379;
    assign _204 = _5381;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_crc_bad <= _1677;
        else
            g_crc_bad <= _204;
    end
    assign _5375 = g_crc_bad | _5374;
    assign _5392 = ~ _5375;
    assign _5390 = 6'b000001;
    assign _5391 = g_left == _5390;
    assign _5393 = _5391 ? _5392 : _1151;
    assign _5394 = _5367 ? _5393 : _1151;
    assign _5395 = _2136 ? _5394 : _1151;
    assign _5396 = _2939 ? _1151 : _5395;
    assign _5397 = _2127 ? _5396 : _1151;
    assign _5385 = ~ _2888;
    assign _5383 = ~ _2890;
    assign _5382 = g_rx_push & _371;
    assign _5384 = _5382 & _5383;
    assign _5386 = _5384 & _5385;
    assign _205 = _5386;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_resid_chk <= _1677;
        else
            g_resid_chk <= _205;
    end
    assign _5403 = g_resid_chk ? _5402 : _5397;
    assign _5405 = _2890 ? _1677 : _5403;
    assign _5407 = _2888 ? _1677 : _5405;
    assign _206 = _5407;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1151 <= _1677;
        else
            _1151 <= _206;
    end
    assign f_flag13 = _221 ? _1159 : _1151;
    assign _5411 = _2878 ? _2789 : _5409;
    assign _5409 = _2844 ? _2789 : _1143;
    assign _5412 = _2457 ? _5411 : _5409;
    assign _5414 = _2829 ? _1677 : _5412;
    assign _5416 = _2827 ? _1677 : _5414;
    assign _207 = _5416;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1143 <= _1677;
        else
            _1143 <= _207;
    end
    assign _5423 = _5422 ^ _212;
    assign _5424 = _5423 & _210;
    assign _5426 = _5424 == _1803;
    assign _5417 = ~ _439;
    assign _5427 = _5417 & _5426;
    assign _5429 = _5427 ? _2789 : _1140;
    assign _5430 = _2466 ? _5429 : _1140;
    assign _5431 = _2878 ? _1140 : _5430;
    assign _5432 = _2457 ? _5431 : _1140;
    assign _5434 = _2829 ? _1677 : _5432;
    assign _5436 = _2827 ? _1677 : _5434;
    assign _208 = _5436;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1140 <= _1677;
        else
            _1140 <= _208;
    end
    assign _210 = host_lane0_sync_mask;
    assign _212 = host_lane0_sync;
    assign _5474 = g_crc_0[31:16];
    assign _5475 = _5474 ^ _212;
    assign _5476 = _5475 & _210;
    assign _5478 = _5476 == _1803;
    assign _5449 = _2869 == _5448;
    assign _5450 = ~ _5449;
    assign _5452 = _5443 ? _5451 : g_crc_bad_0;
    assign _5453 = _2466 ? _5452 : g_crc_bad_0;
    assign _5454 = _2878 ? g_crc_bad_0 : _5453;
    assign _5455 = _2457 ? _5454 : g_crc_bad_0;
    assign _5457 = _2829 ? _1677 : _5455;
    assign _213 = _5457;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_crc_bad_0 <= _1677;
        else
            g_crc_bad_0 <= _213;
    end
    assign _5451 = g_crc_bad_0 | _5450;
    assign _5468 = ~ _5451;
    assign _5467 = g_left_0 == _5390;
    assign _5469 = _5467 ? _5468 : _1137;
    assign _5470 = _5443 ? _5469 : _1137;
    assign _5471 = _2466 ? _5470 : _1137;
    assign _5472 = _2878 ? _1137 : _5471;
    assign _5473 = _2457 ? _5472 : _1137;
    assign _5461 = ~ _2827;
    assign _5459 = ~ _2829;
    assign _5458 = g_rx_push_0 & _439;
    assign _5460 = _5458 & _5459;
    assign _5462 = _5460 & _5461;
    assign _214 = _5462;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_resid_chk_0 <= _1677;
        else
            g_resid_chk_0 <= _214;
    end
    assign _5479 = g_resid_chk_0 ? _5478 : _5473;
    assign _5481 = _2829 ? _1677 : _5479;
    assign _5483 = _2827 ? _1677 : _5481;
    assign _215 = _5483;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1137 <= _1677;
        else
            _1137 <= _215;
    end
    assign _217 = host_match_mask;
    assign _1125 = 8'b11111110;
    assign _1126 = _221 ? _217 : _1125;
    assign _219 = host_match_addr;
    assign _1121 = _219[6:0];
    assign _1122 = { _1121,
                     gnd };
    assign _221 = host_match8;
    assign _1123 = _221 ? _219 : _1122;
    assign _1124 = f_rx_sr ^ _1123;
    assign _1127 = _1124 & _1126;
    assign f_match_a = _1127 == _1855;
    assign _1117 = _1103[7:7];
    assign _1115 = _1103[6:6];
    assign _1113 = _1103[5:5];
    assign _1111 = _1103[4:4];
    assign _1109 = _1103[3:3];
    assign _1107 = _1103[2:2];
    assign _1105 = _1103[1:1];
    assign _5498 = f_w_rx_op == _1847;
    assign _5496 = f_w_rx_op == _1846;
    assign _5499 = _5496 | _5498;
    assign _5500 = _1820 & _5499;
    assign _5547 = _5500 ? _5546 : _1855;
    assign _5549 = _5494 ? _1855 : _5547;
    assign _222 = _5549;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1103 <= _1855;
        else
            _1103 <= _222;
    end
    assign _1104 = _1103[0:0];
    assign _1106 = _1104 ^ _1105;
    assign _1108 = _1106 ^ _1107;
    assign _1110 = _1108 ^ _1109;
    assign _1112 = _1110 ^ _1111;
    assign _1114 = _1112 ^ _1113;
    assign _1116 = _1114 ^ _1115;
    assign _1118 = _1116 ^ _1117;
    assign _5490 = f_w_rx_pin[1:1];
    assign _5489 = f_w_rx_op == _3236;
    assign _5491 = _5489 & _5490;
    assign _5486 = f_w_rx_pin[2:2];
    assign _5485 = f_w_rx_op == _3315;
    assign _5487 = _5485 & _5486;
    assign _5492 = _5487 | _5491;
    assign _5493 = _1820 & _5492;
    assign _5494 = _2785 | _5493;
    assign _5551 = _5494 ? _1677 : _1119;
    assign _223 = _5551;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1100 <= _1677;
        else
            _1100 <= _223;
    end
    assign _1119 = _1100 ^ _1118;
    assign _1096 = f_rx_sr[7:7];
    assign _1094 = f_rx_sr[6:6];
    assign _1092 = f_rx_sr[5:5];
    assign _1090 = f_rx_sr[4:4];
    assign _1088 = f_rx_sr[3:3];
    assign _1086 = f_rx_sr[2:2];
    assign _1084 = f_rx_sr[1:1];
    assign _1083 = f_rx_sr[0:0];
    assign _1085 = _1083 ^ _1084;
    assign _1087 = _1085 ^ _1086;
    assign _1089 = _1087 ^ _1088;
    assign _1091 = _1089 ^ _1090;
    assign _1093 = _1091 ^ _1092;
    assign _1095 = _1093 ^ _1094;
    assign _1097 = _1095 ^ _1096;
    assign _225 = host_par_run;
    assign f_flag6 = _225 ? _1119 : _1097;
    assign _5589 = f_rx_used + _5390;
    assign _5587 = f_rx_used - _5390;
    assign _5590 = _4294 ? _5589 : _5587;
    assign _5583 = f_rx_rc - _5390;
    assign _5584 = _4308 ? _5583 : f_rx_rc;
    assign _5579 = ~ _349;
    assign _5573 = ~ f_eng_push;
    assign _5574 = _5314 & _5573;
    assign _5562 = _5314 & f_eng_push;
    assign _5561 = _5560 | _5314;
    assign _5563 = _3065 ? _5562 : _5561;
    assign _5556 = ~ _3065;
    assign _5557 = _5556 & _5314;
    assign _5564 = f_eng_wait ? _5563 : _5557;
    assign _5553 = ~ f_eng_push;
    assign _5552 = ~ f_eng_wait;
    assign _5554 = _5552 & _5553;
    assign _5555 = _349 | _5554;
    assign _5566 = _5555 ? _1677 : _5564;
    assign _226 = _5566;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5560 <= _1677;
        else
            _5560 <= _226;
    end
    assign _5575 = _5560 | _5574;
    assign _5572 = f_eng_wait & _3065;
    assign _5576 = _5572 & _5575;
    assign _5569 = ~ f_eng_push;
    assign _5570 = _5569 | _3065;
    assign _5310 = f_w_rx_pin[1:1];
    assign _5308 = ~ f_entry_now;
    assign _5309 = _3038 & _5308;
    assign _5311 = _5309 & _5310;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5314 <= _1677;
        else
            _5314 <= _5311;
    end
    assign _5567 = ~ f_eng_wait;
    assign _5568 = _5567 & _5314;
    assign _5571 = _5568 & _5570;
    assign _5577 = _5571 | _5576;
    assign _227 = _5577;
    assign _5580 = _227 & _5579;
    assign _5578 = ~ _347;
    assign _5581 = _5578 | _5580;
    assign _5592 = _5581 ? _5591 : _5584;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5595 <= _704;
        else
            _5595 <= _5592;
    end
    assign f_rx_rc = _5595;
    assign _4290 = f_rx_rc == _704;
    assign _4307 = ~ _4290;
    assign _230 = host_rx_pop;
    assign _4308 = _230 & _4307;
    assign _4293 = ~ _349;
    assign _4291 = ~ _1082;
    assign _5602 = ~ _5601;
    assign _5598 = f_eng_wait | f_eng_push;
    assign _5596 = _2984 | _2987;
    assign _5597 = _2952 | _5596;
    assign _5599 = _5597 | _5598;
    assign _5603 = _5599 & _5602;
    assign f_rx_push = _5603;
    assign _4292 = f_rx_push & _4291;
    assign _4294 = _4292 & _4293;
    assign _5585 = _4294 ^ _4308;
    assign _5591 = _5585 ? _5590 : f_rx_used;
    assign _5604 = _349 ? _5584 : _5591;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5607 <= _704;
        else
            _5607 <= _5604;
    end
    assign f_rx_used = _5607;
    assign _1082 = f_rx_used == _3231;
    assign _1078 = f_rx_sr[0:0];
    assign _5627 = f_tx_sr[7:1];
    assign _5628 = { vdd,
                     _5627 };
    assign _5623 = f_tx_sr[7:4];
    assign _5624 = { _2585,
                     _5623 };
    assign _5620 = f_tx_sr[7:2];
    assign _5621 = { _3236,
                     _5620 };
    assign _5617 = f_tx_sr[7:1];
    assign _5618 = { vdd,
                     _5617 };
    assign _4555 = f_w_rx_pin[1:0];
    assign _4553 = f_w_rx_op == _3315;
    assign _4556 = _4553 ? _4555 : _3315;
    always @* begin
        case (_4556)
        0:
            _5626 = _5618;
        1:
            _5626 = _5621;
        2:
            _5626 = _5624;
        default:
            _5626 = _1853;
        endcase
    end
    assign _5629 = f_entry_now ? _5628 : _5626;
    assign _5615 = _5127[7:7];
    assign _5614 = _5127[6:6];
    assign _5613 = _5127[5:5];
    assign _5612 = _5127[4:4];
    assign _5611 = _5127[3:3];
    assign _5610 = _5127[2:2];
    assign _5609 = _5127[1:1];
    assign _5608 = _5127[0:0];
    assign _5616 = { _5608,
                     _5609,
                     _5610,
                     _5611,
                     _5612,
                     _5613,
                     _5614,
                     _5615 };
    assign _5127 = f_tx_empty ? _1853 : _5125;
    always @* begin
        case (f_a_tx_op)
        0:
            _5630 = f_tx_sr;
        1:
            _5630 = _5127;
        2:
            _5630 = _5616;
        default:
            _5630 = _5629;
        endcase
    end
    assign _5631 = f_act_en ? _5630 : f_tx_sr;
    assign _233 = _5631;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tx_sr <= _1855;
        else
            f_tx_sr <= _233;
    end
    assign _1074 = f_tx_sr[0:0];
    assign _235 = host_cnt_b;
    assign _5644 = _1068 + _2977;
    assign _237 = host_cnt_a;
    assign _239 = host_cnt_updown;
    assign _5645 = _239 ? _5644 : _237;
    assign _5642 = _1068 - _2977;
    assign _5638 = _724[30:29];
    assign _5637 = _685[30:29];
    assign _5639 = _710 ? _5638 : _5637;
    assign _5635 = _1256[99:98];
    assign _5634 = _1250[99:98];
    assign _5633 = _1244[99:98];
    assign _5632 = _605[99:98];
    always @* begin
        case (f_winner)
        0:
            _5636 = _5632;
        1:
            _5636 = _5633;
        2:
            _5636 = _5634;
        default:
            _5636 = _5635;
        endcase
    end
    assign _5640 = f_entry_now ? _5639 : _5636;
    always @* begin
        case (_5640)
        0:
            _5646 = _1068;
        1:
            _5646 = _5642;
        2:
            _5646 = _5645;
        default:
            _5646 = _235;
        endcase
    end
    assign _5647 = f_act_en ? _5646 : _1068;
    assign _240 = _5647;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1068 <= _1855;
        else
            _1068 <= _240;
    end
    assign _1070 = _1068 == _1855;
    assign f_tx_head_mark = _5124[8:8];
    assign _5654 = ~ f_tx_empty;
    assign _5656 = _5654 & f_tx_head_mark;
    assign _5651 = f_a_tx_op == _1847;
    assign _5649 = f_a_tx_op == _1846;
    assign _5652 = _5649 | _5651;
    assign _5653 = f_act_en & _5652;
    assign _5657 = _5653 ? _5656 : f_tx_last;
    assign _241 = _5657;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tx_last <= _1677;
        else
            f_tx_last <= _241;
    end
    assign _1387 = _1244[62:62];
    assign _1386 = _1384 == _2661;
    assign _1388 = _1386 & _1387;
    assign _1389 = _1388 & f_tx_last;
    assign _1390 = ~ _1389;
    assign _1384 = _1244[61:58];
    always @* begin
        case (_1384)
        0:
            _1391 = _1390;
        1:
            _1391 = _1070;
        2:
            _1391 = _1074;
        3:
            _1391 = _1078;
        4:
            _1391 = f_tx_empty;
        5:
            _1391 = _1082;
        6:
            _1391 = f_flag6;
        7:
            _1391 = f_match_a;
        8:
            _1391 = _1134;
        9:
            _1391 = _1137;
        10:
            _1391 = _1140;
        11:
            _1391 = _1143;
        12:
            _1391 = _1148;
        13:
            _1391 = f_flag13;
        14:
            _1391 = _1171;
        default:
            _1391 = f_flag15;
        endcase
    end
    assign _1392 = _1391 ^ _1387;
    assign _1379 = _1244[57:42];
    assign _1381 = _1379 == _1674;
    assign _1369 = f_shadow1[105:90];
    assign _1367 = _299[105:90];
    assign _1366 = _600[105:90];
    assign _1364 = f_beat_r == _2848;
    assign _1365 = f_in_fetch & _1364;
    assign _1368 = _1365 ? _1367 : _1366;
    assign _1370 = _654 ? _1369 : _1368;
    assign _1371 = { gnd,
                     _1370 };
    assign _1372 = _1371 + _1352;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1375 <= _1758;
        else
            _1375 <= _1372;
    end
    assign _1376 = _1375 < _1292;
    assign _1377 = ~ _1376;
    assign _1359 = _1244[41:26];
    assign _1361 = _1359 == _1803;
    assign _1352 = { _1735,
                     _1351 };
    assign _1302 = f_shadow1[89:74];
    assign _1297 = _299[89:74];
    assign _1296 = _600[89:74];
    assign _1294 = f_beat_r == _2848;
    assign _1295 = f_in_fetch & _1294;
    assign _1298 = _1295 ? _1297 : _1296;
    assign _1303 = _654 ? _1302 : _1298;
    assign _1304 = { gnd,
                     _1303 };
    assign _1353 = _1304 + _1352;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1356 <= _1758;
        else
            _1356 <= _1353;
    end
    assign _1292 = { gnd,
                     _1289 };
    assign _1357 = _1292 < _1356;
    assign _1358 = ~ _1357;
    assign _1362 = _1358 | _1361;
    assign _1378 = _1362 & _1377;
    assign _5689 = { _1692,
                     _5688 };
    assign _5682 = _690 & f_tick;
    assign _5683 = { _6990,
                     _5682 };
    assign _5679 = _641 + _6987;
    assign _5675 = _641 == _1674;
    assign _5676 = ~ _5675;
    assign _5677 = f_tick & _5676;
    assign _5680 = _5677 ? _5679 : _641;
    assign _5672 = f_ent_rst[2:2];
    assign _5673 = f_pre_fix & _5672;
    assign _5684 = _5673 ? _5683 : _5680;
    assign _5667 = f_a_rst[2:2];
    assign _5668 = f_act_en & _5667;
    assign _5690 = _5668 ? _5689 : _5684;
    assign _5692 = _2785 ? _1803 : _5690;
    assign _242 = _5692;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _641 <= _1803;
        else
            _641 <= _242;
    end
    assign _1653 = _1623[0:0];
    assign _1655 = _1653 ? _1016 : _1685;
    assign _1650 = _1623[1:1];
    assign _1652 = _1650 ? _982 : _1685;
    assign _1656 = _1652 < _1655;
    assign _1657 = _1656 ? _1655 : _1652;
    assign _1645 = _1623[2:2];
    assign _1647 = _1645 ? _946 : _1685;
    assign _1642 = _1623[3:3];
    assign _1644 = _1642 ? _912 : _1685;
    assign _1648 = _1644 < _1647;
    assign _1649 = _1648 ? _1647 : _1644;
    assign _1658 = _1649 < _1657;
    assign _1659 = _1658 ? _1657 : _1649;
    assign _1635 = _1623[4:4];
    assign _1637 = _1635 ? _874 : _1685;
    assign _1632 = _1623[5:5];
    assign _1634 = _1632 ? _840 : _1685;
    assign _1638 = _1634 < _1637;
    assign _1639 = _1638 ? _1637 : _1634;
    assign _1627 = _1623[6:6];
    assign _1629 = _1627 ? _804 : _1685;
    assign _5693 = f_pf_got[1:0];
    assign _5695 = _5693 == _3236;
    assign _5696 = f_pf_infl & _5695;
    assign _5697 = _5696 ? _299 : f_shadow3;
    assign _243 = _5697;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_shadow3 <= _593;
        else
            f_shadow3 <= _243;
    end
    assign _1621 = f_pf_infl ? _299 : f_shadow3;
    assign _1622 = _1621[39:32];
    assign _1616 = _299[39:32];
    assign _1615 = _594[39:32];
    assign _1613 = f_beat_r == _2849;
    assign _1614 = f_in_fetch & _1613;
    assign _1617 = _1614 ? _1616 : _1615;
    assign _1623 = _654 ? _1622 : _1617;
    assign _1624 = _1623[7:7];
    assign _1626 = _1624 ? _770 : _1685;
    assign _1630 = _1626 < _1629;
    assign _1631 = _1630 ? _1629 : _1626;
    assign _1640 = _1631 < _1639;
    assign _1641 = _1640 ? _1639 : _1631;
    assign _1660 = _1641 < _1659;
    assign _1661 = _1660 ? _1659 : _1641;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_adjage3 <= _1685;
        else
            f_adjage3 <= _1661;
    end
    assign _1509 = _1479[0:0];
    assign _1511 = _1509 ? _1016 : _1685;
    assign _1506 = _1479[1:1];
    assign _1508 = _1506 ? _982 : _1685;
    assign _1512 = _1508 < _1511;
    assign _1513 = _1512 ? _1511 : _1508;
    assign _1501 = _1479[2:2];
    assign _1503 = _1501 ? _946 : _1685;
    assign _1498 = _1479[3:3];
    assign _1500 = _1498 ? _912 : _1685;
    assign _1504 = _1500 < _1503;
    assign _1505 = _1504 ? _1503 : _1500;
    assign _1514 = _1505 < _1513;
    assign _1515 = _1514 ? _1513 : _1505;
    assign _1491 = _1479[4:4];
    assign _1493 = _1491 ? _874 : _1685;
    assign _1488 = _1479[5:5];
    assign _1490 = _1488 ? _840 : _1685;
    assign _1494 = _1490 < _1493;
    assign _1495 = _1494 ? _1493 : _1490;
    assign _1483 = _1479[6:6];
    assign _1485 = _1483 ? _804 : _1685;
    assign _1478 = f_shadow2[55:48];
    assign _1476 = _299[55:48];
    assign _5698 = f_pf_got[1:0];
    assign _5700 = _5698 == _1847;
    assign _5701 = f_pf_infl & _5700;
    assign _5702 = _5701 ? _299 : f_shadow2;
    assign _244 = _5702;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_shadow2 <= _593;
        else
            f_shadow2 <= _244;
    end
    assign _5705 = f_beat_r == _3605;
    assign _5706 = _5705 ? _299 : _597;
    assign _5707 = _654 ? f_shadow2 : _5706;
    assign _5703 = _545 == _1846;
    assign _5708 = _5703 ? _5707 : _597;
    assign _245 = _5708;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _597 <= _593;
        else
            _597 <= _245;
    end
    assign _1475 = _597[55:48];
    assign _1473 = f_beat_r == _3605;
    assign _1474 = f_in_fetch & _1473;
    assign _1477 = _1474 ? _1476 : _1475;
    assign _1479 = _654 ? _1478 : _1477;
    assign _1480 = _1479[7:7];
    assign _1482 = _1480 ? _770 : _1685;
    assign _1486 = _1482 < _1485;
    assign _1487 = _1486 ? _1485 : _1482;
    assign _1496 = _1487 < _1495;
    assign _1497 = _1496 ? _1495 : _1487;
    assign _1516 = _1497 < _1515;
    assign _1517 = _1516 ? _1515 : _1497;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_adjage2 <= _1685;
        else
            f_adjage2 <= _1517;
    end
    assign _1343 = _1313[0:0];
    assign _1345 = _1343 ? _1016 : _1685;
    assign _1340 = _1313[1:1];
    assign _1342 = _1340 ? _982 : _1685;
    assign _1346 = _1342 < _1345;
    assign _1347 = _1346 ? _1345 : _1342;
    assign _1335 = _1313[2:2];
    assign _1337 = _1335 ? _946 : _1685;
    assign _1332 = _1313[3:3];
    assign _1334 = _1332 ? _912 : _1685;
    assign _1338 = _1334 < _1337;
    assign _1339 = _1338 ? _1337 : _1334;
    assign _1348 = _1339 < _1347;
    assign _1349 = _1348 ? _1347 : _1339;
    assign _1325 = _1313[4:4];
    assign _1327 = _1325 ? _874 : _1685;
    assign _1322 = _1313[5:5];
    assign _1324 = _1322 ? _840 : _1685;
    assign _1328 = _1324 < _1327;
    assign _1329 = _1328 ? _1327 : _1324;
    assign _1317 = _1313[6:6];
    assign _1319 = _1317 ? _804 : _1685;
    assign _1312 = f_shadow1[71:64];
    assign _1310 = _299[71:64];
    assign _5709 = f_pf_got[1:0];
    assign _5711 = _5709 == _1846;
    assign _5712 = f_pf_infl & _5711;
    assign _5713 = _5712 ? _299 : f_shadow1;
    assign _246 = _5713;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_shadow1 <= _593;
        else
            f_shadow1 <= _246;
    end
    assign _5716 = f_beat_r == _2848;
    assign _5717 = _5716 ? _299 : _600;
    assign _5718 = _654 ? f_shadow1 : _5717;
    assign _5714 = _545 == _1846;
    assign _5719 = _5714 ? _5718 : _600;
    assign _247 = _5719;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _600 <= _593;
        else
            _600 <= _247;
    end
    assign _1309 = _600[71:64];
    assign _1307 = f_beat_r == _2848;
    assign _1308 = f_in_fetch & _1307;
    assign _1311 = _1308 ? _1310 : _1309;
    assign _1313 = _654 ? _1312 : _1311;
    assign _1314 = _1313[7:7];
    assign _1316 = _1314 ? _770 : _1685;
    assign _1320 = _1316 < _1319;
    assign _1321 = _1320 ? _1319 : _1316;
    assign _1330 = _1321 < _1329;
    assign _1331 = _1330 ? _1329 : _1321;
    assign _1350 = _1331 < _1349;
    assign _1351 = _1350 ? _1349 : _1331;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_adjage1 <= _1685;
        else
            f_adjage1 <= _1351;
    end
    assign _1013 = _690 & f_tick;
    assign _1014 = { _3315,
                     _1013 };
    assign _1010 = { _3315,
                     f_tick };
    assign _1007 = f_tage0 + _2879;
    assign _5721 = _545 == _1847;
    assign _5723 = _5721 ? _1685 : f_tage0;
    assign _5720 = _545 == _1846;
    assign _5724 = _5720 ? _1015 : _5723;
    assign _248 = _5724;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage0 <= _1685;
        else
            f_tage0 <= _248;
    end
    assign _1002 = f_tage0 == _3599;
    assign _1003 = ~ _1002;
    assign _997 = f_changed[0:0];
    assign _1004 = _997 & _1003;
    assign _1005 = _1004 & f_tick;
    assign _1008 = _1005 ? _1007 : f_tage0;
    assign _994 = f_changed[0:0];
    assign _995 = ~ _994;
    assign _993 = f_chg_now[0:0];
    assign _996 = _993 & _995;
    assign _1011 = _996 ? _1010 : _1008;
    assign _990 = f_changed[0:0];
    assign _989 = f_chg_now[0:0];
    assign _991 = _989 | _990;
    assign _992 = f_pre_fix & _991;
    assign _1015 = _992 ? _1014 : _1011;
    assign _986 = f_changed_all[0:0];
    assign _987 = f_in_fetch & _986;
    assign _1016 = _987 ? _1015 : _1685;
    assign _984 = _675[0:0];
    assign _1017 = _984 ? _1016 : _1685;
    assign _979 = _690 & f_tick;
    assign _980 = { _3315,
                    _979 };
    assign _976 = { _3315,
                    f_tick };
    assign _973 = f_tage1 + _2879;
    assign _5726 = _545 == _1847;
    assign _5728 = _5726 ? _1685 : f_tage1;
    assign _5725 = _545 == _1846;
    assign _5729 = _5725 ? _981 : _5728;
    assign _249 = _5729;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage1 <= _1685;
        else
            f_tage1 <= _249;
    end
    assign _968 = f_tage1 == _3599;
    assign _969 = ~ _968;
    assign _963 = f_changed[1:1];
    assign _970 = _963 & _969;
    assign _971 = _970 & f_tick;
    assign _974 = _971 ? _973 : f_tage1;
    assign _960 = f_changed[1:1];
    assign _961 = ~ _960;
    assign _959 = f_chg_now[1:1];
    assign _962 = _959 & _961;
    assign _977 = _962 ? _976 : _974;
    assign _956 = f_changed[1:1];
    assign _955 = f_chg_now[1:1];
    assign _957 = _955 | _956;
    assign _958 = f_pre_fix & _957;
    assign _981 = _958 ? _980 : _977;
    assign _952 = f_changed_all[1:1];
    assign _953 = f_in_fetch & _952;
    assign _982 = _953 ? _981 : _1685;
    assign _950 = _675[1:1];
    assign _983 = _950 ? _982 : _1685;
    assign _1018 = _983 < _1017;
    assign _1019 = _1018 ? _1017 : _983;
    assign _943 = _690 & f_tick;
    assign _944 = { _3315,
                    _943 };
    assign _940 = { _3315,
                    f_tick };
    assign _937 = f_tage2 + _2879;
    assign _5731 = _545 == _1847;
    assign _5733 = _5731 ? _1685 : f_tage2;
    assign _5730 = _545 == _1846;
    assign _5734 = _5730 ? _945 : _5733;
    assign _250 = _5734;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage2 <= _1685;
        else
            f_tage2 <= _250;
    end
    assign _932 = f_tage2 == _3599;
    assign _933 = ~ _932;
    assign _927 = f_changed[2:2];
    assign _934 = _927 & _933;
    assign _935 = _934 & f_tick;
    assign _938 = _935 ? _937 : f_tage2;
    assign _924 = f_changed[2:2];
    assign _925 = ~ _924;
    assign _923 = f_chg_now[2:2];
    assign _926 = _923 & _925;
    assign _941 = _926 ? _940 : _938;
    assign _920 = f_changed[2:2];
    assign _919 = f_chg_now[2:2];
    assign _921 = _919 | _920;
    assign _922 = f_pre_fix & _921;
    assign _945 = _922 ? _944 : _941;
    assign _916 = f_changed_all[2:2];
    assign _917 = f_in_fetch & _916;
    assign _946 = _917 ? _945 : _1685;
    assign _914 = _675[2:2];
    assign _947 = _914 ? _946 : _1685;
    assign _909 = _690 & f_tick;
    assign _910 = { _3315,
                    _909 };
    assign _906 = { _3315,
                    f_tick };
    assign _903 = f_tage3 + _2879;
    assign _5736 = _545 == _1847;
    assign _5738 = _5736 ? _1685 : f_tage3;
    assign _5735 = _545 == _1846;
    assign _5739 = _5735 ? _911 : _5738;
    assign _251 = _5739;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage3 <= _1685;
        else
            f_tage3 <= _251;
    end
    assign _898 = f_tage3 == _3599;
    assign _899 = ~ _898;
    assign _893 = f_changed[3:3];
    assign _900 = _893 & _899;
    assign _901 = _900 & f_tick;
    assign _904 = _901 ? _903 : f_tage3;
    assign _890 = f_changed[3:3];
    assign _891 = ~ _890;
    assign _889 = f_chg_now[3:3];
    assign _892 = _889 & _891;
    assign _907 = _892 ? _906 : _904;
    assign _886 = f_changed[3:3];
    assign _885 = f_chg_now[3:3];
    assign _887 = _885 | _886;
    assign _888 = f_pre_fix & _887;
    assign _911 = _888 ? _910 : _907;
    assign _882 = f_changed_all[3:3];
    assign _883 = f_in_fetch & _882;
    assign _912 = _883 ? _911 : _1685;
    assign _880 = _675[3:3];
    assign _913 = _880 ? _912 : _1685;
    assign _948 = _913 < _947;
    assign _949 = _948 ? _947 : _913;
    assign _1020 = _949 < _1019;
    assign _1021 = _1020 ? _1019 : _949;
    assign _871 = _690 & f_tick;
    assign _872 = { _3315,
                    _871 };
    assign _868 = { _3315,
                    f_tick };
    assign _865 = f_tage4 + _2879;
    assign _5741 = _545 == _1847;
    assign _5743 = _5741 ? _1685 : f_tage4;
    assign _5740 = _545 == _1846;
    assign _5744 = _5740 ? _873 : _5743;
    assign _252 = _5744;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage4 <= _1685;
        else
            f_tage4 <= _252;
    end
    assign _860 = f_tage4 == _3599;
    assign _861 = ~ _860;
    assign _855 = f_changed[4:4];
    assign _862 = _855 & _861;
    assign _863 = _862 & f_tick;
    assign _866 = _863 ? _865 : f_tage4;
    assign _852 = f_changed[4:4];
    assign _853 = ~ _852;
    assign _851 = f_chg_now[4:4];
    assign _854 = _851 & _853;
    assign _869 = _854 ? _868 : _866;
    assign _848 = f_changed[4:4];
    assign _847 = f_chg_now[4:4];
    assign _849 = _847 | _848;
    assign _850 = f_pre_fix & _849;
    assign _873 = _850 ? _872 : _869;
    assign _844 = f_changed_all[4:4];
    assign _845 = f_in_fetch & _844;
    assign _874 = _845 ? _873 : _1685;
    assign _842 = _675[4:4];
    assign _875 = _842 ? _874 : _1685;
    assign _837 = _690 & f_tick;
    assign _838 = { _3315,
                    _837 };
    assign _834 = { _3315,
                    f_tick };
    assign _831 = f_tage5 + _2879;
    assign _5746 = _545 == _1847;
    assign _5748 = _5746 ? _1685 : f_tage5;
    assign _5745 = _545 == _1846;
    assign _5749 = _5745 ? _839 : _5748;
    assign _253 = _5749;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage5 <= _1685;
        else
            f_tage5 <= _253;
    end
    assign _826 = f_tage5 == _3599;
    assign _827 = ~ _826;
    assign _821 = f_changed[5:5];
    assign _828 = _821 & _827;
    assign _829 = _828 & f_tick;
    assign _832 = _829 ? _831 : f_tage5;
    assign _818 = f_changed[5:5];
    assign _819 = ~ _818;
    assign _817 = f_chg_now[5:5];
    assign _820 = _817 & _819;
    assign _835 = _820 ? _834 : _832;
    assign _814 = f_changed[5:5];
    assign _813 = f_chg_now[5:5];
    assign _815 = _813 | _814;
    assign _816 = f_pre_fix & _815;
    assign _839 = _816 ? _838 : _835;
    assign _810 = f_changed_all[5:5];
    assign _811 = f_in_fetch & _810;
    assign _840 = _811 ? _839 : _1685;
    assign _808 = _675[5:5];
    assign _841 = _808 ? _840 : _1685;
    assign _876 = _841 < _875;
    assign _877 = _876 ? _875 : _841;
    assign _801 = _690 & f_tick;
    assign _802 = { _3315,
                    _801 };
    assign _798 = { _3315,
                    f_tick };
    assign _795 = f_tage6 + _2879;
    assign _5751 = _545 == _1847;
    assign _5753 = _5751 ? _1685 : f_tage6;
    assign _5750 = _545 == _1846;
    assign _5754 = _5750 ? _803 : _5753;
    assign _254 = _5754;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage6 <= _1685;
        else
            f_tage6 <= _254;
    end
    assign _790 = f_tage6 == _3599;
    assign _791 = ~ _790;
    assign _785 = f_changed[6:6];
    assign _792 = _785 & _791;
    assign _793 = _792 & f_tick;
    assign _796 = _793 ? _795 : f_tage6;
    assign _782 = f_changed[6:6];
    assign _783 = ~ _782;
    assign _781 = f_chg_now[6:6];
    assign _784 = _781 & _783;
    assign _799 = _784 ? _798 : _796;
    assign _778 = f_changed[6:6];
    assign _777 = f_chg_now[6:6];
    assign _779 = _777 | _778;
    assign _780 = f_pre_fix & _779;
    assign _803 = _780 ? _802 : _799;
    assign _774 = f_changed_all[6:6];
    assign _775 = f_in_fetch & _774;
    assign _804 = _775 ? _803 : _1685;
    assign _772 = _675[6:6];
    assign _805 = _772 ? _804 : _1685;
    assign _767 = _690 & f_tick;
    assign _768 = { _3315,
                    _767 };
    assign _764 = { _3315,
                    f_tick };
    assign _761 = f_tage7 + _2879;
    assign _5756 = _545 == _1847;
    assign _5758 = _5756 ? _1685 : f_tage7;
    assign _5755 = _545 == _1846;
    assign _5759 = _5755 ? _769 : _5758;
    assign _255 = _5759;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_tage7 <= _1685;
        else
            f_tage7 <= _255;
    end
    assign _744 = f_tage7 == _3599;
    assign _745 = ~ _744;
    assign _739 = f_changed[7:7];
    assign _746 = _739 & _745;
    assign _759 = _746 & f_tick;
    assign _762 = _759 ? _761 : f_tage7;
    assign _736 = f_changed[7:7];
    assign _737 = ~ _736;
    assign _735 = f_chg_now[7:7];
    assign _738 = _735 & _737;
    assign _765 = _738 ? _764 : _762;
    assign _732 = f_changed[7:7];
    assign _731 = f_chg_now[7:7];
    assign _733 = _731 | _732;
    assign _734 = f_pre_fix & _733;
    assign _769 = _734 ? _768 : _765;
    assign _678 = f_changed_all[7:7];
    assign _679 = f_in_fetch & _678;
    assign _770 = _679 ? _769 : _1685;
    assign _674 = f_shadow0[87:80];
    assign _672 = _299[87:80];
    assign _5766 = f_shadow0[63:0];
    assign _5765 = _603[63:0];
    assign _5767 = _722 ? _5766 : _5765;
    assign _5764 = f_shadow0[127:64];
    assign _5768 = { _5764,
                     _5767 };
    assign _5762 = f_beat_r == _2879;
    assign _5763 = _5762 ? _299 : _603;
    assign _5769 = _654 ? _5768 : _5763;
    assign _5760 = _545 == _1846;
    assign _5770 = _5760 ? _5769 : _603;
    assign _256 = _5770;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _603 <= _593;
        else
            _603 <= _256;
    end
    assign _671 = _603[87:80];
    assign _669 = f_beat_r == _2879;
    assign _670 = f_in_fetch & _669;
    assign _673 = _670 ? _672 : _671;
    assign _675 = _654 ? _674 : _673;
    assign _676 = _675[7:7];
    assign _771 = _676 ? _770 : _1685;
    assign _806 = _771 < _805;
    assign _807 = _806 ? _805 : _771;
    assign _878 = _807 < _877;
    assign _879 = _878 ? _877 : _807;
    assign _1022 = _879 < _1021;
    assign _1023 = _1022 ? _1021 : _879;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_adjage0 <= _1685;
        else
            f_adjage0 <= _1023;
    end
    always @* begin
        case (f_winner)
        0:
            _5686 = f_adjage0;
        1:
            _5686 = f_adjage1;
        2:
            _5686 = f_adjage2;
        default:
            _5686 = f_adjage3;
        endcase
    end
    assign _5688 = f_entry_now ? _1685 : _5686;
    assign _6933 = { _1692,
                     _5688 };
    assign _6929 = _690 & f_tick;
    assign _6930 = { _6990,
                     _6929 };
    assign _6926 = _638 + _6987;
    assign _6922 = _638 == _1674;
    assign _6923 = ~ _6922;
    assign _756 = 9'b111111111;
    assign _757 = _749 == _756;
    assign _754 = 6'b111111;
    assign _753 = _749[5:0];
    assign _755 = _753 == _754;
    assign _748 = 9'b000000000;
    assign _5771 = 9'b000000001;
    assign _5772 = _749 + _5771;
    assign _5774 = _2785 ? _748 : _5772;
    assign _257 = _5774;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _749 <= _748;
        else
            _749 <= _257;
    end
    assign _750 = _749[2:0];
    assign _752 = _750 == _3599;
    always @* begin
        case (_686)
        0:
            f_tick = vdd;
        1:
            f_tick = _752;
        2:
            f_tick = _755;
        default:
            f_tick = _757;
        endcase
    end
    assign _6924 = f_tick & _6923;
    assign _6927 = _6924 ? _6926 : _638;
    assign _5776 = _1820 ? _5662 : _1685;
    assign _5777 = f_in_eval ? _5776 : f_ent_rst;
    assign _5779 = _2785 ? _3599 : _5777;
    assign _258 = _5779;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_ent_rst <= _1685;
        else
            f_ent_rst <= _258;
    end
    assign _6919 = f_ent_rst[1:1];
    assign _725 = _724[63:62];
    assign _727 = _725 == _3315;
    assign _728 = ~ _727;
    assign _723 = _260 & _722;
    assign _729 = _723 & _728;
    assign _686 = _685[63:62];
    assign _688 = _686 == _3315;
    assign _689 = ~ _688;
    assign _683 = f_beat_r == _2848;
    assign _260 = host_pre_entry;
    assign _681 = _260 & f_in_fetch;
    assign _684 = _681 & _683;
    assign _690 = _684 & _689;
    assign f_pre_fix = _690 | _729;
    assign _6920 = f_pre_fix & _6919;
    assign _6931 = _6920 ? _6930 : _6927;
    assign _5785 = f_pf_got + _2879;
    assign _5786 = f_pf_infl ? _5785 : f_pf_got;
    assign _5788 = _4805 ? _1685 : _5786;
    assign _5789 = _5783 ? _1685 : _5788;
    assign _261 = _5789;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pf_got <= _1685;
        else
            f_pf_got <= _261;
    end
    assign _6912 = f_pf_got[1:0];
    assign _6914 = _6912 == _3315;
    assign _6901 = _710 & f_fetch_rd;
    assign _2745 = f_pf_n[2:2];
    assign _2746 = ~ _2745;
    assign _2740 = ~ _2730;
    assign _2737 = f_pkt_tx_req1 | _2718;
    assign _2738 = ~ _2737;
    assign _2734 = f_pkt_tx_req0 | _2692;
    assign _2735 = ~ _2734;
    assign _6897 = f_pkt_gh & _6044;
    assign _6895 = f_pkt_g1 & _2718;
    assign _2688 = ~ _2687;
    assign _2683 = ~ _2682;
    assign _6877 = ~ _2273;
    assign _6878 = _491 & _6877;
    assign _6879 = _6878 | _2504;
    assign _6882 = _6879 ? _1846 : _1847;
    assign _6870 = ~ _2526;
    assign _6871 = _2518 & _6870;
    assign _6872 = _1134 | _6871;
    assign _6873 = _6872 | _6862;
    assign _6875 = _6873 ? _1847 : _6869;
    assign _6856 = g_run_0 + _2879;
    assign _6853 = g_run_0 + _2879;
    assign _6849 = vdd == g_last_0;
    assign _6847 = g_run_0 == _1685;
    assign _6848 = ~ _6847;
    assign _6850 = _6848 & _6849;
    assign _6854 = _6850 ? _6853 : _2879;
    assign _6845 = _451 == _1847;
    assign _6857 = _6845 ? _6856 : _6854;
    assign _6858 = _6857 == _271;
    assign _6839 = g_run_0 + _2879;
    assign _6835 = gnd == g_last_0;
    assign _6833 = g_run_0 == _1685;
    assign _6834 = ~ _6833;
    assign _6836 = _6834 & _6835;
    assign _6840 = _6836 ? _6839 : _2879;
    assign _6831 = _451 == _1847;
    assign _6842 = _6831 ? _1685 : _6840;
    assign _6843 = _6842 == _271;
    assign _6859 = _2869 ? _6858 : _6843;
    assign _6860 = _2460 & _6859;
    assign _6861 = ~ _6860;
    assign _6827 = g_left_0 == _5390;
    assign _6825 = g_left_0 == _704;
    assign _6828 = _5443 ? _6827 : _6825;
    assign _6820 = g_cnt_0 + _6987;
    assign _6821 = _6820 == _2479;
    assign _6818 = g_cnt_0 == _2479;
    assign _6822 = _2481 ? _6821 : _6818;
    assign _6816 = ~ _2878;
    assign _6817 = _2457 & _6816;
    assign _6823 = _6817 & _6822;
    assign _6829 = _6823 & _6828;
    assign _6862 = _6829 & _6861;
    assign _6864 = _6862 ? _3236 : _6815;
    assign _6866 = _2878 ? _3315 : _6864;
    assign _6812 = _2526 ? _6810 : _3236;
    assign _6806 = _2294 & _2292;
    assign _6808 = _6806 ? _1847 : g_mode_0;
    assign _6810 = _2506 ? _1847 : _6808;
    assign _6813 = _2518 ? _6812 : _6810;
    assign _6815 = _2844 ? _3315 : _6813;
    assign _2424 = _2418 == _1803;
    assign _2421 = _2339 == _2418;
    assign _2412 = _478[15:2];
    assign _2413 = { _3315,
                     _2412 };
    assign _2409 = _478[15:1];
    assign _2410 = { _1677,
                     _2409 };
    assign _2414 = _2410 + _2413;
    assign _2406 = _478[15:1];
    assign _2407 = { _1677,
                     _2406 };
    assign _2404 = _491 & _2296;
    assign _2415 = _2404 ? _2414 : _2407;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2418 <= _1803;
        else
            _2418 <= _2415;
    end
    assign _2419 = g_ph_0 == _2418;
    assign _2403 = ~ _2402;
    assign _2420 = _2403 & _2419;
    assign _2395 = ~ g_hoff_0;
    assign _2372 = _2369[17:0];
    assign _2368 = 19'b0000000000000000000;
    assign _2366 = _2306 + _2308;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2369 <= _2368;
        else
            _2369 <= _2366;
    end
    assign _2370 = _2369[18:18];
    assign _2371 = ~ _2370;
    assign _2373 = { _2371,
                     _2372 };
    assign _2364 = _2356[17:0];
    assign _2362 = _2356[18:18];
    assign _2363 = ~ _2362;
    assign _2365 = { _2363,
                     _2364 };
    assign _2374 = _2365 < _2373;
    assign _2359 = _2356[17:0];
    assign _2354 = ~ _2334;
    assign _2353 = ~ _2352;
    assign _2355 = _2353 & _2354;
    assign _2349 = { gnd,
                     g_ph_0 };
    assign _2342 = g_ph_0 == _1803;
    assign _2343 = { _2342,
                     _2342 };
    assign _2344 = { _2343,
                     _2343 };
    assign _2345 = { _2344,
                     _2344 };
    assign _2346 = { _2345,
                     _2345 };
    assign _2347 = { _2346,
                     _2342 };
    assign _2340 = { gnd,
                     _2339 };
    assign _2348 = _2340 | _2347;
    assign _2333 = ~ _2332;
    assign _6802 = ~ g_hoff_0;
    assign _6799 = _2294 & _2292;
    assign _6800 = _6799 & _2296;
    assign _6801 = _6800 ? _2332 : g_hoff_0;
    assign _2398 = _2382 < g_ph_0;
    assign _2399 = ~ _2398;
    assign _2339 = g_ph_0 - _6987;
    assign _6785 = g_ph_0 + _6987;
    assign _6786 = _2402 ? _6785 : g_ph_0;
    assign _6787 = _2396 ? _2339 : _6786;
    assign _6789 = _2299 ? _1803 : _6787;
    assign _6791 = _6789 + _6987;
    assign _5821 = _5817 == _1758;
    assign _5813 = { gnd,
                     _478 };
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5816 <= _1758;
        else
            _5816 <= _5813;
    end
    assign _5808 = 17'b00000000000000001;
    assign _5807 = { gnd,
                     _478 };
    assign _5809 = _5807 - _5808;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5812 <= _1758;
        else
            _5812 <= _5809;
    end
    assign _263 = host_lane0_div_frac;
    assign _5825 = { gnd,
                     _263 };
    assign _5827 = _5826[7:0];
    assign _5828 = _5823 ? _5827 : _5798;
    assign _5829 = _5795 ? _5828 : _5798;
    assign _5831 = _2829 ? _1855 : _5829;
    assign _264 = _5831;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5798 <= _1855;
        else
            _5798 <= _264;
    end
    assign _5824 = { gnd,
                     _5798 };
    assign _5826 = _5824 + _5825;
    assign _5832 = _5826[8:8];
    assign _5833 = _5823 ? _5832 : g_extra;
    assign _5834 = _5795 ? _5833 : g_extra;
    assign _5836 = _2829 ? _1677 : _5834;
    assign _265 = _5836;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_extra <= _1677;
        else
            g_extra <= _265;
    end
    assign _5817 = g_extra ? _5816 : _5812;
    assign _5803 = { gnd,
                     g_ph_0 };
    assign _5818 = _5803 == _5817;
    assign _5801 = ~ _2402;
    assign _5800 = ~ _2396;
    assign _5802 = _5800 & _5801;
    assign _5819 = _5802 & _5818;
    assign _5822 = _2299 ? _5821 : _5819;
    assign _5799 = ~ _2273;
    assign _5823 = _5799 & _5822;
    assign _6793 = _5823 ? _1803 : _6791;
    assign _5794 = ~ _2273;
    assign _6782 = ~ _2568;
    assign _6775 = _2687 ? _2789 : _2682;
    assign _3540 = ~ _3516;
    assign _2453 = f_strobes[7:7];
    assign _2452 = f_strobes[6:6];
    assign _2451 = f_strobes[5:5];
    assign _2450 = f_strobes[4:4];
    assign _2449 = f_strobes[3:3];
    assign _2448 = f_strobes[2:2];
    assign _2447 = f_strobes[1:1];
    assign _4598 = ~ _2187;
    assign _4591 = _2188 & _4590;
    assign _5837 = _4591 ? _2196 : g_ck_slot;
    assign _4584 = _2905 | _2171;
    assign _4585 = _4584 | _2890;
    assign _4586 = _4585 | _2888;
    assign _5839 = _4586 ? _1677 : _5837;
    assign _266 = _5839;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_ck_slot <= _1677;
        else
            g_ck_slot <= _266;
    end
    assign _4589 = ~ _405;
    assign _268 = host_lane1_ck_en;
    assign _4587 = ~ _462;
    assign _4588 = _4587 & _268;
    assign _4590 = _4588 & _4589;
    assign _4592 = _4590 & _1934;
    assign _4596 = _4592 & g_ck_slot;
    assign _4597 = _4596 & _2126;
    assign f_strobe1 = _4597 & _4598;
    assign _4620 = ~ _2517;
    assign _4613 = _2518 & _4612;
    assign _6750 = _4613 ? _2526 : g_ck_slot_0;
    assign _5870 = _2526 ? _5869 : _5842;
    assign _5871 = _2518 ? _5870 : _5842;
    assign _269 = _5871;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5842 <= _1677;
        else
            _5842 <= _269;
    end
    assign _6737 = ~ _5869;
    assign _6735 = ~ f_lane0_out;
    assign _6736 = _5869 ? f_lane0_out : _6735;
    always @* begin
        case (_480)
        0:
            _6738 = _5869;
        1:
            _6738 = _6736;
        2:
            _6738 = _6737;
        default:
            _6738 = _5869;
        endcase
    end
    assign _271 = host_lane0_stuff_len;
    assign _6719 = g_run_0 + _2879;
    assign _6720 = _2869 ? _6719 : _1685;
    assign _6715 = g_run_0 + _2879;
    assign _6711 = _2869 == g_last_0;
    assign _6709 = g_run_0 == _1685;
    assign _6710 = ~ _6709;
    assign _6712 = _6710 & _6711;
    assign _6716 = _6712 ? _6715 : _2879;
    assign _6707 = _451 == _1847;
    assign _6721 = _6707 ? _6720 : _6716;
    assign _6722 = _2878 ? _6705 : _6721;
    assign _6701 = g_run_0 + _2879;
    assign _6702 = _5869 ? _6701 : _1685;
    assign _6697 = g_run_0 + _2879;
    assign _5866 = _5858[7:7];
    assign _5865 = _5858[6:6];
    assign _5864 = _5858[5:5];
    assign _5863 = _5858[4:4];
    assign _5862 = _5858[3:3];
    assign _5861 = _5858[2:2];
    assign _5860 = _5858[1:1];
    assign _5856 = _5848[7:7];
    assign _5855 = _5848[6:6];
    assign _5854 = _5848[5:5];
    assign _5853 = _5848[4:4];
    assign _5852 = _5848[3:3];
    assign _5851 = _5848[2:2];
    assign _5850 = _5848[1:1];
    assign _5880 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5882 = _5879 ? _1677 : _5880;
    assign _5884 = _5877 ? _1677 : _5882;
    assign _272 = _5884;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2687 <= _1677;
        else
            _2687 <= _272;
    end
    assign _5888 = _2687 ? _2823 : _5887;
    assign _273 = _5888;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5887 <= _1855;
        else
            _5887 <= _273;
    end
    assign _274 = _5887;
    assign _5843 = ~ _491;
    assign _5844 = _493 & _5843;
    assign _5845 = _5844 ? _274 : _5125;
    assign _275 = _2682;
    assign _3515 = ~ _275;
    assign _6511 = _413 + _5390;
    assign _6509 = _413 - _5390;
    assign _6512 = _4930 ? _6511 : _6509;
    assign _2954 = _413 == _3231;
    assign _4929 = ~ _2954;
    assign _4926 = ~ _411;
    assign _277 = host_tx_push;
    assign _4927 = _277 & _4926;
    assign _6505 = _6137 ? _2984 : _1677;
    assign _2985 = _395 & _462;
    assign _2986 = ~ _2985;
    assign _2209 = ~ g_rx_push;
    assign _2203 = g_bitpos + _2879;
    assign _2198 = ~ _2135;
    assign g_tx_bit = _2188 & _2196;
    assign _2199 = g_tx_bit & _2198;
    assign _2200 = _2199 & g_data_left;
    assign _2201 = _2160 | _2200;
    assign _2204 = _2201 ? _2203 : g_bitpos;
    assign _2206 = _2204 == _1685;
    assign _2207 = ~ _2206;
    assign _2172 = _2171 & _462;
    assign _2208 = _2172 & _2207;
    assign _2210 = _2208 & _2209;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2213 <= _1677;
        else
            _2213 <= _2210;
    end
    assign _2165 = g_bitpos == _3599;
    assign _2156 = g_cnt[5:0];
    assign _2157 = _2156 < _293;
    assign _2158 = ~ _2157;
    assign _2152 = g_cnt[15:6];
    assign _2154 = _2152 == _1689;
    assign _2155 = ~ _2154;
    assign _2159 = _2155 | _2158;
    assign _6493 = ~ _1937;
    assign _6494 = _462 & _6493;
    assign _6495 = _6494 | _2174;
    assign _6498 = _6495 ? _1846 : _1847;
    assign _6486 = ~ _2196;
    assign _6487 = _2188 & _6486;
    assign _6488 = _1148 | _6487;
    assign _6489 = _6488 | _6478;
    assign _6491 = _6489 ? _1847 : _6485;
    assign _6472 = g_run + _2879;
    assign _6469 = g_run + _2879;
    assign _6465 = vdd == g_last;
    assign _6463 = g_run == _1685;
    assign _6464 = ~ _6463;
    assign _6466 = _6464 & _6465;
    assign _6470 = _6466 ? _6469 : _2879;
    assign _6461 = _385 == _1847;
    assign _6473 = _6461 ? _6472 : _6470;
    assign _6474 = _6473 == _285;
    assign _6455 = g_run + _2879;
    assign _6451 = gnd == g_last;
    assign _6449 = g_run == _1685;
    assign _6450 = ~ _6449;
    assign _6452 = _6450 & _6451;
    assign _6456 = _6452 ? _6455 : _2879;
    assign _6447 = _385 == _1847;
    assign _6458 = _6447 ? _1685 : _6456;
    assign _6459 = _6458 == _285;
    assign _6475 = _2930 ? _6474 : _6459;
    assign _6476 = _2130 & _6475;
    assign _6477 = ~ _6476;
    assign _6443 = g_left == _5390;
    assign _6441 = g_left == _704;
    assign _6444 = _5367 ? _6443 : _6441;
    assign _6436 = g_cnt + _6987;
    assign _6437 = _6436 == _2149;
    assign _6434 = g_cnt == _2149;
    assign _6438 = _2151 ? _6437 : _6434;
    assign _6432 = ~ _2939;
    assign _6433 = _2127 & _6432;
    assign _6439 = _6433 & _6438;
    assign _6445 = _6439 & _6444;
    assign _6478 = _6445 & _6477;
    assign _6480 = _6478 ? _3236 : _6431;
    assign _6482 = _2939 ? _3315 : _6480;
    assign _6428 = _2196 ? _6426 : _3236;
    assign _6422 = _1958 & _1956;
    assign _6424 = _6422 ? _1847 : g_mode;
    assign _6426 = _2176 ? _1847 : _6424;
    assign _6429 = _2188 ? _6428 : _6426;
    assign _5919 = _2196 ? _5918 : _5891;
    assign _5920 = _2188 ? _5919 : _5891;
    assign _278 = _5920;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5891 <= _1677;
        else
            _5891 <= _278;
    end
    assign _5932 = ~ _5918;
    assign _5930 = ~ f_lane1_out;
    assign _5931 = _5918 ? f_lane1_out : _5930;
    always @* begin
        case (_403)
        0:
            _5933 = _5918;
        1:
            _5933 = _5931;
        2:
            _5933 = _5932;
        default:
            _5933 = _5918;
        endcase
    end
    assign _5934 = _2196 ? _5933 : _2789;
    assign _5935 = _2188 ? _5934 : f_lane1_out;
    assign _5927 = ~ _2187;
    assign _5924 = _403 == _1847;
    assign _5921 = ~ _462;
    assign _5922 = _1934 & _5921;
    assign _5925 = _5922 & _5924;
    assign _5926 = _5925 & _2126;
    assign _5928 = _5926 & _5927;
    assign _5936 = _5928 ? _5891 : _5935;
    assign _5938 = _2905 ? _2789 : _5936;
    assign _5940 = _2171 ? _2789 : _5938;
    assign _5942 = _2890 ? _2789 : _5940;
    assign _5944 = _2888 ? _2789 : _5942;
    assign _279 = _5944;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _279;
    end
    assign _2903 = _1949 == f_lane1_out;
    assign _2904 = ~ _2903;
    assign _2091 = _2085 == _1803;
    assign _2088 = _2006 == _2085;
    assign _2079 = _399[15:2];
    assign _2080 = { _3315,
                     _2079 };
    assign _2076 = _399[15:1];
    assign _2077 = { _1677,
                     _2076 };
    assign _2081 = _2077 + _2080;
    assign _2073 = _399[15:1];
    assign _2074 = { _1677,
                     _2073 };
    assign _2071 = _462 & _1960;
    assign _2082 = _2071 ? _2081 : _2074;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2085 <= _1803;
        else
            _2085 <= _2082;
    end
    assign _2086 = g_ph == _2085;
    assign _2070 = ~ _2069;
    assign _2087 = _2070 & _2086;
    assign _2062 = ~ g_hoff;
    assign _2039 = _2036[17:0];
    assign _2033 = _1970 + _1972;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2036 <= _2368;
        else
            _2036 <= _2033;
    end
    assign _2037 = _2036[18:18];
    assign _2038 = ~ _2037;
    assign _2040 = { _2038,
                     _2039 };
    assign _2031 = _2023[17:0];
    assign _2029 = _2023[18:18];
    assign _2030 = ~ _2029;
    assign _2032 = { _2030,
                     _2031 };
    assign _2041 = _2032 < _2040;
    assign _2026 = _2023[17:0];
    assign _2021 = ~ _2001;
    assign _2020 = ~ _2019;
    assign _2022 = _2020 & _2021;
    assign _2016 = { gnd,
                     g_ph };
    assign _2009 = g_ph == _1803;
    assign _2010 = { _2009,
                     _2009 };
    assign _2011 = { _2010,
                     _2010 };
    assign _2012 = { _2011,
                     _2011 };
    assign _2013 = { _2012,
                     _2012 };
    assign _2014 = { _2013,
                     _2009 };
    assign _2007 = { gnd,
                     _2006 };
    assign _2015 = _2007 | _2014;
    assign _2000 = ~ _1999;
    assign _6418 = ~ g_hoff;
    assign _6415 = _1958 & _1956;
    assign _6416 = _6415 & _1960;
    assign _6417 = _6416 ? _1999 : g_hoff;
    assign _2065 = _2049 < g_ph;
    assign _2066 = ~ _2065;
    assign _2006 = g_ph - _6987;
    assign _6401 = g_ph + _6987;
    assign _6402 = _2069 ? _6401 : g_ph;
    assign _6403 = _2063 ? _2006 : _6402;
    assign _6405 = _1963 ? _1803 : _6403;
    assign _6407 = _6405 + _6987;
    assign _5976 = _5972 == _1758;
    assign _5968 = { gnd,
                     _399 };
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5971 <= _1758;
        else
            _5971 <= _5968;
    end
    assign _5962 = { gnd,
                     _399 };
    assign _5964 = _5962 - _5808;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5967 <= _1758;
        else
            _5967 <= _5964;
    end
    assign _281 = host_lane1_div_frac;
    assign _5980 = { gnd,
                     _281 };
    assign _5982 = _5981[7:0];
    assign _5983 = _5978 ? _5982 : _5953;
    assign _5984 = _5950 ? _5983 : _5953;
    assign _5986 = _2890 ? _1855 : _5984;
    assign _282 = _5986;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5953 <= _1855;
        else
            _5953 <= _282;
    end
    assign _5979 = { gnd,
                     _5953 };
    assign _5981 = _5979 + _5980;
    assign _5987 = _5981[8:8];
    assign _5988 = _5978 ? _5987 : g_extra_0;
    assign _5989 = _5950 ? _5988 : g_extra_0;
    assign _5991 = _2890 ? _1677 : _5989;
    assign _283 = _5991;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_extra_0 <= _1677;
        else
            g_extra_0 <= _283;
    end
    assign _5972 = g_extra_0 ? _5971 : _5967;
    assign _5958 = { gnd,
                     g_ph };
    assign _5973 = _5958 == _5972;
    assign _5956 = ~ _2069;
    assign _5955 = ~ _2063;
    assign _5957 = _5955 & _5956;
    assign _5974 = _5957 & _5973;
    assign _5977 = _1963 ? _5976 : _5974;
    assign _5954 = ~ _1937;
    assign _5978 = _5954 & _5977;
    assign _6409 = _5978 ? _1803 : _6407;
    assign _5949 = ~ _1937;
    assign _6398 = ~ _2260;
    assign _6391 = _2713 ? _2789 : _2708;
    assign _3547 = ~ _3527;
    assign _3521 = g_bitpos == _1685;
    assign _285 = host_lane1_stuff_len;
    assign _6380 = g_run + _2879;
    assign _6381 = _2930 ? _6380 : _1685;
    assign _6376 = g_run + _2879;
    assign _6372 = _2930 == g_last;
    assign _6370 = g_run == _1685;
    assign _6371 = ~ _6370;
    assign _6373 = _6371 & _6372;
    assign _6377 = _6373 ? _6376 : _2879;
    assign _6368 = _385 == _1847;
    assign _6382 = _6368 ? _6381 : _6377;
    assign _6383 = _2939 ? _6366 : _6382;
    assign _6362 = g_run + _2879;
    assign _6363 = _5918 ? _6362 : _1685;
    assign _6358 = g_run + _2879;
    assign _6354 = _5918 == g_last;
    assign _6352 = g_run == _1685;
    assign _6353 = ~ _6352;
    assign _6355 = _6353 & _6354;
    assign _6359 = _6355 ? _6358 : _2879;
    assign _6350 = _385 == _1847;
    assign _6364 = _6350 ? _6363 : _6359;
    assign _6007 = _6006 ? _6004 : g_lim;
    assign _6008 = g_len_cap ? _6007 : g_lim;
    assign _286 = _6008;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_lim <= _1855;
        else
            g_lim <= _286;
    end
    assign _2148 = { _1855,
                     g_lim };
    assign _288 = host_lane1_frame_bits;
    assign _5342 = g_sr[14:0];
    assign _5343 = { _5342,
                     _2930 };
    assign _6009 = _2136 ? _5343 : g_sr;
    assign _6010 = _2939 ? g_sr : _6009;
    assign _6011 = _2127 ? _6010 : g_sr;
    assign _6013 = _2890 ? _1803 : _6011;
    assign _289 = _6013;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_sr <= _1803;
        else
            g_sr <= _289;
    end
    assign _5999 = g_sr[3:0];
    assign _291 = host_lane1_len_max;
    assign _6000 = _291 < _5999;
    assign _6001 = _6000 ? _291 : _5999;
    assign _6003 = { _1677,
                     _6001,
                     _1685 };
    assign _293 = host_lane1_skip;
    assign _5997 = { _3315,
                     _293 };
    assign _6004 = _5997 + _6003;
    assign _6005 = { _1855,
                     _6004 };
    assign _6006 = _6005 < _288;
    assign _6034 = _6006 ? _2789 : g_len_known;
    assign _6020 = g_cnt[5:0];
    assign _6021 = _6020 == _369;
    assign _6016 = g_cnt[15:6];
    assign _6018 = _6016 == _1689;
    assign _6014 = ~ _371;
    assign _295 = host_lane1_len_en;
    assign _6015 = _295 & _6014;
    assign _6019 = _6015 & _6018;
    assign _6022 = _6019 & _6021;
    assign _6024 = _6022 ? _2789 : g_len_cap;
    assign _6025 = _2151 ? _6024 : g_len_cap;
    assign _6026 = _2136 ? _6025 : g_len_cap;
    assign _6027 = _2939 ? g_len_cap : _6026;
    assign _6028 = _2127 ? _6027 : g_len_cap;
    assign _6030 = g_len_cap ? _1677 : _6028;
    assign _6032 = _2890 ? _1677 : _6030;
    assign _296 = _6032;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_len_cap <= _1677;
        else
            g_len_cap <= _296;
    end
    assign _6035 = g_len_cap ? _6034 : g_len_known;
    assign _6037 = _2890 ? _1677 : _6035;
    assign _297 = _6037;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_len_known <= _1677;
        else
            g_len_known <= _297;
    end
    assign _2149 = g_len_known ? _2148 : _288;
    assign _6342 = g_cnt + _6987;
    assign _6343 = _2151 ? _6342 : _6340;
    assign _6344 = _2136 ? _6343 : _6340;
    assign _6317 = _2939 ? _6316 : _2930;
    assign _5915 = _5907[7:7];
    assign _5914 = _5907[6:6];
    assign _5913 = _5907[5:5];
    assign _5912 = _5907[4:4];
    assign _5911 = _5907[3:3];
    assign _5910 = _5907[2:2];
    assign _5909 = _5907[1:1];
    assign _5905 = _5897[7:7];
    assign _5904 = _5897[6:6];
    assign _5903 = _5897[5:5];
    assign _5902 = _5897[4:4];
    assign _5901 = _5897[3:3];
    assign _5900 = _5897[2:2];
    assign _5899 = _5897[1:1];
    assign _2822 = _299[127:120];
    assign _2821 = _299[119:112];
    assign _2820 = _299[111:104];
    assign _2819 = _299[103:96];
    assign _2818 = _299[95:88];
    assign _2817 = _299[87:80];
    assign _2816 = _299[79:72];
    assign _2815 = _299[71:64];
    assign _2814 = _299[63:56];
    assign _2813 = _299[55:48];
    assign _2812 = _299[47:40];
    assign _2811 = _299[39:32];
    assign _2810 = _299[31:24];
    assign _2809 = _299[23:16];
    assign _2808 = _299[15:8];
    assign _299 = ram_rec_rdata;
    assign _2807 = _299[7:0];
    always @* begin
        case (_2242)
        0:
            _2583 = f_pkt_wa0;
        1:
            _2583 = f_pkt_wa1;
        2:
            _2583 = _2582;
        default:
            _2583 = _2582;
        endcase
    end
    assign _2752 = f_pkt_addr0[11:0];
    assign _6038 = f_pkt_addr0[11:0];
    assign _6039 = f_pkt_acc0 ? _6038 : f_pkt_wa0;
    assign _300 = _6039;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pkt_wa0 <= _1862;
        else
            f_pkt_wa0 <= _300;
    end
    assign _2753 = f_pkt_tx_req0 ? _2752 : f_pkt_wa0;
    assign _2749 = f_pkt_addr1[11:0];
    assign _6040 = f_pkt_addr1[11:0];
    assign _6041 = f_pkt_acc1 ? _6040 : f_pkt_wa1;
    assign _301 = _6041;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pkt_wa1 <= _1862;
        else
            f_pkt_wa1 <= _301;
    end
    assign _2750 = f_pkt_tx_req1 ? _2749 : f_pkt_wa1;
    assign _1924 = ~ f_sweeping;
    assign _303 = host_pkt_addr;
    assign _1912 = { gnd,
                     _303 };
    assign _1918 = _1912 < _1917;
    assign _1919 = _306 & _1918;
    assign _6045 = ~ _6044;
    assign _6046 = f_pkt_gh & _6045;
    assign _304 = _6046;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2800 <= _1677;
        else
            _2800 <= _304;
    end
    assign _6052 = _2242 == _1847;
    assign _6053 = f_rmw_go & _6052;
    assign _306 = host_pkt_we;
    assign _6047 = _1925 ? _306 : _6044;
    assign _307 = _6047;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6044 <= _1677;
        else
            _6044 <= _307;
    end
    assign _6049 = ~ _6044;
    assign _2725 = f_pkt_tx_req1 | _2718;
    assign _2726 = ~ _2725;
    assign _2722 = f_pkt_tx_req0 | _2692;
    assign _2723 = ~ _2722;
    assign _2724 = _2671 & _2723;
    assign _2727 = _2724 & _2726;
    assign f_pkt_gh = _2727 & _2730;
    assign _6050 = f_pkt_gh & _6049;
    assign _6054 = _6050 | _6053;
    assign _6056 = _6054 ? _1677 : _2730;
    assign _6058 = _1925 ? _2789 : _6056;
    assign _6060 = f_spec_we ? _1677 : _6058;
    assign _308 = _6060;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2730 <= _1677;
        else
            _2730 <= _308;
    end
    assign _6061 = _2730 | _2800;
    assign _309 = _6061;
    assign _1920 = _309 | _1919;
    assign _1921 = _311 & _1920;
    assign _1922 = ~ _1921;
    assign _311 = host_pkt_req;
    assign _1923 = _311 & _1922;
    assign _1925 = _1923 & _1924;
    assign _6062 = _1925 ? _303 : _2582;
    assign _312 = _6062;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2582 <= _1862;
        else
            _2582 <= _312;
    end
    assign _2751 = f_pkt_g1 ? _2750 : _2582;
    assign _2754 = f_pkt_g0 ? _2753 : _2751;
    assign _2755 = f_rmw_go ? _2583 : _2754;
    assign _6063 = _2755[3:0];
    assign _313 = _6063;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2806 <= _2661;
        else
            _2806 <= _313;
    end
    always @* begin
        case (_2806)
        0:
            _2823 = _2807;
        1:
            _2823 = _2808;
        2:
            _2823 = _2809;
        3:
            _2823 = _2810;
        4:
            _2823 = _2811;
        5:
            _2823 = _2812;
        6:
            _2823 = _2813;
        7:
            _2823 = _2814;
        8:
            _2823 = _2815;
        9:
            _2823 = _2816;
        10:
            _2823 = _2817;
        11:
            _2823 = _2818;
        12:
            _2823 = _2819;
        13:
            _2823 = _2820;
        14:
            _2823 = _2821;
        default:
            _2823 = _2822;
        endcase
    end
    assign _2717 = _395 & _462;
    assign _2718 = _2717 & f_pkt_wv1;
    assign _2258 = f_pkt_addr1 < _1917;
    assign _2259 = ~ _2258;
    assign _2253 = { gnd,
                     _2250 };
    assign _315 = host_pkt1_start;
    assign _2252 = { gnd,
                     _315 };
    assign f_pkt_addr1 = _2252 + _2253;
    assign _2255 = f_pkt_addr1[12:12];
    assign _2256 = ~ _2255;
    assign _317 = host_pkt1_len;
    assign _6076 = 12'b000000000001;
    assign _6077 = _2250 + _6076;
    assign _6074 = _2250 + _6076;
    assign _6072 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6075 = _6072 ? _6074 : _2250;
    assign _2244 = _2242 == _1846;
    assign f_pkt_wr1 = f_rmw_go & _2244;
    assign _6065 = f_pkt_wr1 ? _1677 : f_pkt_wv1;
    assign _6067 = f_pkt_acc1 ? _2789 : _6065;
    assign _6069 = f_spec_we ? _1677 : _6067;
    assign _318 = _6069;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pkt_wv1 <= _1677;
        else
            f_pkt_wv1 <= _318;
    end
    assign _2220 = ~ f_pkt_wv1;
    assign _2246 = _2220 | f_pkt_wr1;
    assign _2215 = _395 & _462;
    assign f_pkt_push1 = _2214 & _2215;
    assign _2247 = f_pkt_push1 & _2246;
    assign f_pkt_acc1 = _2247 & _2260;
    assign _6078 = f_pkt_acc1 ? _6077 : _6075;
    assign _6080 = _6071 ? _1862 : _6078;
    assign _319 = _6080;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2250 <= _1862;
        else
            _2250 <= _319;
    end
    assign _2251 = _2250 < _317;
    assign _2257 = _2251 & _2256;
    assign _2260 = _2257 & _2259;
    assign _2714 = ~ _2713;
    assign _2709 = ~ _2708;
    assign _2704 = _1958 | _1934;
    assign _6088 = _6071 ? _2789 : _2702;
    assign _6090 = _6086 ? _1677 : _6088;
    assign _320 = _6090;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2702 <= _1677;
        else
            _2702 <= _320;
    end
    assign _2698 = ~ _462;
    assign _2699 = _395 & _2698;
    assign _2703 = _2699 & _2702;
    assign _2705 = _2703 & _2704;
    assign _2710 = _2705 & _2709;
    assign _2715 = _2710 & _2714;
    assign f_pkt_tx_req1 = _2715 & _2260;
    assign _2719 = f_pkt_tx_req1 | _2718;
    assign _6114 = f_pkt_wr0 ? _1677 : f_pkt_wv0;
    assign _1913 = 7'b1000000;
    assign _6094 = _1913 < _322;
    assign _322 = host_spec_locs;
    assign _6092 = _322 == _1842;
    assign _6095 = _6092 | _6094;
    assign _6097 = _6095 ? _1913 : _322;
    assign _6098 = f_spec_we ? _6097 : _1915;
    assign _323 = _6098;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1915 <= _1913;
        else
            _1915 <= _323;
    end
    assign _1917 = { _1915,
                     _704 };
    assign _2566 = f_pkt_addr0 < _1917;
    assign _2567 = ~ _2566;
    assign _2561 = { gnd,
                     _2558 };
    assign _325 = host_pkt0_start;
    assign _2560 = { gnd,
                     _325 };
    assign f_pkt_addr0 = _2560 + _2561;
    assign _2563 = f_pkt_addr0[12:12];
    assign _2564 = ~ _2563;
    assign _327 = host_pkt0_len;
    assign _6104 = _2558 + _6076;
    assign _6101 = _2558 + _6076;
    assign _6099 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6102 = _6099 ? _6101 : _2558;
    assign _6105 = f_pkt_acc0 ? _6104 : _6102;
    assign _6107 = _5879 ? _1862 : _6105;
    assign _328 = _6107;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2558 <= _1862;
        else
            _2558 <= _328;
    end
    assign _2559 = _2558 < _327;
    assign _2565 = _2559 & _2564;
    assign _2568 = _2565 & _2567;
    assign _6110 = f_pkt_g1 ? _1846 : _1847;
    assign _6112 = f_pkt_g0 ? _3315 : _6110;
    assign _329 = _6112;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2242 <= _3315;
        else
            _2242 <= _329;
    end
    assign _2552 = _2242 == _3315;
    assign _2238 = ~ _2237;
    assign f_rmw_go = _2223 & _2238;
    assign f_pkt_wr0 = f_rmw_go & _2552;
    assign _2550 = ~ f_pkt_wv0;
    assign _2554 = _2550 | f_pkt_wr0;
    assign _2545 = _493 & _491;
    assign f_pkt_push0 = _2544 & _2545;
    assign _2555 = f_pkt_push0 & _2554;
    assign f_pkt_acc0 = _2555 & _2568;
    assign _6116 = f_pkt_acc0 ? _2789 : _6114;
    assign _6118 = f_spec_we ? _1677 : _6116;
    assign _330 = _6118;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pkt_wv0 <= _1677;
        else
            f_pkt_wv0 <= _330;
    end
    assign _2691 = _493 & _491;
    assign _2692 = _2691 & f_pkt_wv0;
    assign _2695 = f_pkt_tx_req0 | _2692;
    assign _2696 = ~ _2695;
    assign _2697 = _2671 & _2696;
    assign f_pkt_g1 = _2697 & _2719;
    assign _6119 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6121 = _6071 ? _1677 : _6119;
    assign _6123 = _6086 ? _1677 : _6121;
    assign _331 = _6123;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2713 <= _1677;
        else
            _2713 <= _331;
    end
    assign _6127 = _2713 ? _2823 : _6126;
    assign _332 = _6127;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6126 <= _1855;
        else
            _6126 <= _332;
    end
    assign _333 = _6126;
    assign _5121 = _4933 == _4500;
    assign _5122 = _4930 & _5121;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5123 <= _748;
        else
            if (_5122)
                _5123 <= _4923;
    end
    assign _5115 = _4933 == _4494;
    assign _5116 = _4930 & _5115;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5117 <= _748;
        else
            if (_5116)
                _5117 <= _4923;
    end
    assign _5109 = _4933 == _4488;
    assign _5110 = _4930 & _5109;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5111 <= _748;
        else
            if (_5110)
                _5111 <= _4923;
    end
    assign _5103 = _4933 == _4482;
    assign _5104 = _4930 & _5103;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5105 <= _748;
        else
            if (_5104)
                _5105 <= _4923;
    end
    assign _5097 = _4933 == _4476;
    assign _5098 = _4930 & _5097;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5099 <= _748;
        else
            if (_5098)
                _5099 <= _4923;
    end
    assign _5091 = _4933 == _4470;
    assign _5092 = _4930 & _5091;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5093 <= _748;
        else
            if (_5092)
                _5093 <= _4923;
    end
    assign _5085 = _4933 == _4464;
    assign _5086 = _4930 & _5085;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5087 <= _748;
        else
            if (_5086)
                _5087 <= _4923;
    end
    assign _5079 = _4933 == _4458;
    assign _5080 = _4930 & _5079;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5081 <= _748;
        else
            if (_5080)
                _5081 <= _4923;
    end
    assign _5073 = _4933 == _4452;
    assign _5074 = _4930 & _5073;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5075 <= _748;
        else
            if (_5074)
                _5075 <= _4923;
    end
    assign _5067 = _4933 == _4446;
    assign _5068 = _4930 & _5067;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5069 <= _748;
        else
            if (_5068)
                _5069 <= _4923;
    end
    assign _5061 = _4933 == _4440;
    assign _5062 = _4930 & _5061;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5063 <= _748;
        else
            if (_5062)
                _5063 <= _4923;
    end
    assign _5055 = _4933 == _4434;
    assign _5056 = _4930 & _5055;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5057 <= _748;
        else
            if (_5056)
                _5057 <= _4923;
    end
    assign _5049 = _4933 == _4428;
    assign _5050 = _4930 & _5049;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5051 <= _748;
        else
            if (_5050)
                _5051 <= _4923;
    end
    assign _5043 = _4933 == _4422;
    assign _5044 = _4930 & _5043;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5045 <= _748;
        else
            if (_5044)
                _5045 <= _4923;
    end
    assign _5037 = _4933 == _4416;
    assign _5038 = _4930 & _5037;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5039 <= _748;
        else
            if (_5038)
                _5039 <= _4923;
    end
    assign _5031 = _4933 == _4410;
    assign _5032 = _4930 & _5031;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5033 <= _748;
        else
            if (_5032)
                _5033 <= _4923;
    end
    assign _5025 = _4933 == _4404;
    assign _5026 = _4930 & _5025;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5027 <= _748;
        else
            if (_5026)
                _5027 <= _4923;
    end
    assign _5019 = _4933 == _4398;
    assign _5020 = _4930 & _5019;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5021 <= _748;
        else
            if (_5020)
                _5021 <= _4923;
    end
    assign _5013 = _4933 == _4392;
    assign _5014 = _4930 & _5013;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5015 <= _748;
        else
            if (_5014)
                _5015 <= _4923;
    end
    assign _5007 = _4933 == _4386;
    assign _5008 = _4930 & _5007;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5009 <= _748;
        else
            if (_5008)
                _5009 <= _4923;
    end
    assign _5001 = _4933 == _4380;
    assign _5002 = _4930 & _5001;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _5003 <= _748;
        else
            if (_5002)
                _5003 <= _4923;
    end
    assign _4995 = _4933 == _4374;
    assign _4996 = _4930 & _4995;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4997 <= _748;
        else
            if (_4996)
                _4997 <= _4923;
    end
    assign _4989 = _4933 == _4368;
    assign _4990 = _4930 & _4989;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4991 <= _748;
        else
            if (_4990)
                _4991 <= _4923;
    end
    assign _4983 = _4933 == _4362;
    assign _4984 = _4930 & _4983;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4985 <= _748;
        else
            if (_4984)
                _4985 <= _4923;
    end
    assign _4977 = _4933 == _4356;
    assign _4978 = _4930 & _4977;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4979 <= _748;
        else
            if (_4978)
                _4979 <= _4923;
    end
    assign _4971 = _4933 == _4350;
    assign _4972 = _4930 & _4971;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4973 <= _748;
        else
            if (_4972)
                _4973 <= _4923;
    end
    assign _4965 = _4933 == _4344;
    assign _4966 = _4930 & _4965;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4967 <= _748;
        else
            if (_4966)
                _4967 <= _4923;
    end
    assign _4959 = _4933 == _4338;
    assign _4960 = _4930 & _4959;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4961 <= _748;
        else
            if (_4960)
                _4961 <= _4923;
    end
    assign _4953 = _4933 == _4332;
    assign _4954 = _4930 & _4953;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4955 <= _748;
        else
            if (_4954)
                _4955 <= _4923;
    end
    assign _4947 = _4933 == _4326;
    assign _4948 = _4930 & _4947;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4949 <= _748;
        else
            if (_4948)
                _4949 <= _4923;
    end
    assign _4941 = _4933 == _3721;
    assign _4942 = _4930 & _4941;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4943 <= _748;
        else
            if (_4942)
                _4943 <= _4923;
    end
    assign _6129 = _4933 + _3721;
    assign _6130 = _4930 ? _6129 : _4933;
    assign _334 = _6130;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4933 <= _3719;
        else
            _4933 <= _334;
    end
    assign _4935 = _4933 == _3719;
    assign _4936 = _4930 & _4935;
    assign _6137 = _2984 & _2987;
    assign _6138 = _6137 ? g_byte : _6135;
    assign _6136 = _6132 ? g_byte : _6135;
    assign _6139 = _2991 ? _6138 : _6136;
    assign _335 = _6139;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6135 <= _1855;
        else
            _6135 <= _335;
    end
    assign _6214 = _2984 ? _6135 : g_byte;
    assign _6147 = _6146 ? f_eng_d : _6144;
    assign _6145 = _6141 ? f_eng_d : _6144;
    assign _6148 = _3065 ? _6147 : _6145;
    assign _6149 = _349 ? _6144 : _6148;
    assign _336 = _6149;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6144 <= _1855;
        else
            _6144 <= _336;
    end
    assign _4909 = f_rx_sr[0:0];
    assign _4911 = { _4909,
                     _1842 };
    assign _4907 = f_rx_sr[7:7];
    assign _4908 = { _1842,
                     _4907 };
    assign _4912 = f_rx_msb ? _4911 : _4908;
    assign _4902 = f_rx_sr[1:0];
    assign _4904 = { _4902,
                     _704 };
    assign _4900 = f_rx_sr[7:6];
    assign _4901 = { _704,
                     _4900 };
    assign _4905 = f_rx_msb ? _4904 : _4901;
    assign _4895 = f_rx_sr[2:0];
    assign _4897 = { _4895,
                     _3719 };
    assign _4893 = f_rx_sr[7:5];
    assign _4894 = { _3719,
                     _4893 };
    assign _4898 = f_rx_msb ? _4897 : _4894;
    assign _4888 = f_rx_sr[3:0];
    assign _4890 = { _4888,
                     _2661 };
    assign _4886 = f_rx_sr[7:4];
    assign _4887 = { _2661,
                     _4886 };
    assign _4891 = f_rx_msb ? _4890 : _4887;
    assign _4881 = f_rx_sr[4:0];
    assign _4883 = { _4881,
                     _1685 };
    assign _4879 = f_rx_sr[7:3];
    assign _4880 = { _1685,
                     _4879 };
    assign _4884 = f_rx_msb ? _4883 : _4880;
    assign _4874 = f_rx_sr[5:0];
    assign _4876 = { _4874,
                     _3315 };
    assign _4872 = f_rx_sr[7:2];
    assign _4873 = { _3315,
                     _4872 };
    assign _4877 = f_rx_msb ? _4876 : _4873;
    assign _4867 = f_rx_sr[6:0];
    assign _4869 = { _4867,
                     _1677 };
    assign _4865 = f_rx_sr[7:1];
    assign _4866 = { _1677,
                     _4865 };
    assign _4870 = f_rx_msb ? _4869 : _4866;
    assign _6153 = f_a_rx_op == _1847;
    assign _6155 = _6153 ? _2789 : f_rx_msb;
    assign _6151 = f_a_rx_op == _1846;
    assign _6157 = _6151 ? _1677 : _6155;
    assign _6158 = f_act_en ? _6157 : f_rx_msb;
    assign _337 = _6158;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_rx_msb <= _1677;
        else
            f_rx_msb <= _337;
    end
    assign _4863 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4858 = f_rx_n[2:0];
    assign _4859 = _1685 - _4858;
    always @* begin
        case (_4859)
        0:
            _4913 = _4863;
        1:
            _4913 = _4870;
        2:
            _4913 = _4877;
        3:
            _4913 = _4884;
        4:
            _4913 = _4891;
        5:
            _4913 = _4898;
        6:
            _4913 = _4905;
        default:
            _4913 = _4912;
        endcase
    end
    assign _6176 = _5546[3:0];
    assign _6175 = f_rx_sr[3:0];
    assign _6177 = { _6175,
                     _6176 };
    assign _6173 = _5546[1:0];
    assign _6172 = f_rx_sr[5:0];
    assign _6174 = { _6172,
                     _6173 };
    assign _6170 = _5546[0:0];
    assign _6169 = f_rx_sr[6:0];
    assign _6171 = { _6169,
                     _6170 };
    always @* begin
        case (_5540)
        0:
            _6178 = _6171;
        1:
            _6178 = _6174;
        2:
            _6178 = _6177;
        default:
            _6178 = _5546;
        endcase
    end
    assign _6166 = f_rx_sr[7:4];
    assign _6165 = _5546[3:0];
    assign _6167 = { _6165,
                     _6166 };
    assign _6163 = f_rx_sr[7:2];
    assign _6162 = _5546[1:0];
    assign _6164 = { _6162,
                     _6163 };
    assign _6160 = f_rx_sr[7:1];
    always @* begin
        case (_5540)
        0:
            _5545 = _2977;
        1:
            _5545 = _4558;
        2:
            _5545 = _4559;
        default:
            _5545 = _1853;
        endcase
    end
    assign _5528 = _5526[7:4];
    assign _5529 = { _2661,
                     _5528 };
    assign _5524 = _5522[7:2];
    assign _5525 = { _3315,
                     _5524 };
    assign _5520 = _5518[7:1];
    assign _5521 = { _1677,
                     _5520 };
    assign _339 = host_rx_inv;
    assign _5515 = { _339,
                     _339 };
    assign _5516 = { _5515,
                     _5515 };
    assign _5517 = { _5516,
                     _5516 };
    assign _5518 = f_pins_s ^ _5517;
    assign _5514 = _5511[0:0];
    assign _5522 = _5514 ? _5521 : _5518;
    assign _5513 = _5511[1:1];
    assign _5526 = _5513 ? _5525 : _5522;
    assign _5512 = _5511[2:2];
    assign _5530 = _5512 ? _5529 : _5526;
    assign _5546 = _5530 & _5545;
    assign _6159 = _5546[0:0];
    assign _6161 = { _6159,
                     _6160 };
    always @* begin
        case (_5540)
        0:
            _6168 = _6161;
        1:
            _6168 = _6164;
        2:
            _6168 = _6167;
        default:
            _6168 = _5546;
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
    assign _340 = _6180;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_rx_sr <= _1855;
        else
            f_rx_sr <= _340;
    end
    assign _4914 = f_partial ? _4913 : f_rx_sr;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_eng_d <= _1855;
        else
            f_eng_d <= _4914;
    end
    assign _6146 = f_eng_wait & f_eng_push;
    assign _6209 = _6146 ? f_eng_wait : _1677;
    assign _6140 = ~ f_eng_wait;
    assign _6141 = _6140 & f_eng_push;
    assign _6207 = _6141 ? _2789 : f_eng_wait;
    assign _6196 = _6194[3:0];
    assign _5538 = _342[4:3];
    assign _342 = host_rx_group;
    assign _5535 = _342[2:0];
    assign _5511 = _5510[2:0];
    assign _5536 = _5511 == _5535;
    assign _5539 = _5536 ? _5538 : _3315;
    assign _5509 = _344[39:35];
    assign _5508 = _344[34:30];
    assign _5507 = _344[29:25];
    assign _5506 = _344[24:20];
    assign _5505 = _344[19:15];
    assign _5504 = _344[14:10];
    assign _5503 = _344[9:5];
    assign _344 = host_rx_map;
    assign _5502 = _344[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5510 = _5502;
        1:
            _5510 = _5503;
        2:
            _5510 = _5504;
        3:
            _5510 = _5505;
        4:
            _5510 = _5506;
        5:
            _5510 = _5507;
        6:
            _5510 = _5508;
        default:
            _5510 = _5509;
        endcase
    end
    assign _5531 = _5510[4:3];
    assign _5533 = _5531 == _3315;
    assign _5534 = ~ _5533;
    assign _5540 = _5534 ? _5531 : _5539;
    always @* begin
        case (_5540)
        0:
            _6193 = _3721;
        1:
            _6193 = _4326;
        2:
            _6193 = _4338;
        default:
            _6193 = _4362;
        endcase
    end
    assign _6188 = { gnd,
                     f_rx_n };
    assign _6194 = _6188 + _6193;
    assign _6195 = _4362 < _6194;
    assign _6198 = _6195 ? _2621 : _6196;
    assign _6184 = f_a_rx_op == _3236;
    assign _6186 = _6184 ? _2661 : f_rx_n;
    assign _6182 = f_a_rx_op == _1847;
    assign _6199 = _6182 ? _6198 : _6186;
    assign _6181 = f_a_rx_op == _1846;
    assign _6200 = _6181 ? _6198 : _6199;
    assign _6201 = f_act_en ? _6200 : f_rx_n;
    assign _345 = _6201;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_rx_n <= _2661;
        else
            f_rx_n <= _345;
    end
    assign _3052 = f_rx_n == _2661;
    assign _3053 = ~ _3052;
    assign _3043 = _1256[102:100];
    assign _3042 = _1250[102:100];
    assign _3041 = _1244[102:100];
    assign _3040 = _605[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3040;
        1:
            f_w_rx_pin = _3041;
        2:
            f_w_rx_pin = _3042;
        default:
            f_w_rx_pin = _3043;
        endcase
    end
    assign _3045 = f_w_rx_pin[0:0];
    assign _3039 = ~ f_entry_now;
    assign f_partial = _3039 & _3045;
    assign _3047 = ~ f_partial;
    assign _3054 = _3047 | _3053;
    assign _3032 = _1256[97:96];
    assign _3031 = _1250[97:96];
    assign _3030 = _1244[97:96];
    assign _3029 = _605[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3029;
        1:
            f_w_rx_op = _3030;
        2:
            f_w_rx_op = _3031;
        default:
            f_w_rx_op = _3032;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3315 : f_w_rx_op;
    assign _3037 = f_a_rx_op == _3236;
    assign _3038 = f_act_en & _3037;
    assign _3055 = _3038 & _3054;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_eng_push <= _1677;
        else
            f_eng_push <= _3055;
    end
    assign _3064 = f_eng_wait | f_eng_push;
    assign _3061 = _2984 | _2987;
    assign _3062 = ~ _3061;
    assign _3060 = ~ _2952;
    assign _3063 = _3060 & _3062;
    assign _3065 = _3063 & _3064;
    assign _6210 = _3065 ? _6209 : _6207;
    assign _347 = host_rx_commit;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6204 <= _1677;
        else
            _6204 <= f_viol_now;
    end
    assign _348 = _6204;
    assign _6205 = _348 & _347;
    assign _349 = _6205;
    assign _6212 = _349 ? _1677 : _6210;
    assign _350 = _6212;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_eng_wait <= _1677;
        else
            f_eng_wait <= _350;
    end
    assign _6213 = f_eng_wait ? _6144 : f_eng_d;
    assign _6215 = _2991 ? _6214 : _6213;
    assign _6216 = _2952 ? g_byte_0 : _6215;
    assign _351 = _6216;
    assign _352 = _351;
    assign _4922 = { gnd,
                     _352 };
    assign _354 = host_tx_data;
    assign _356 = host_tx_mark;
    assign _4921 = { _356,
                     _354 };
    assign _4923 = _412 ? _4922 : _4921;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4937 <= _748;
        else
            if (_4936)
                _4937 <= _4923;
    end
    assign _6222 = _4920 + _3721;
    assign _6219 = ~ f_tx_empty;
    assign _3549 = ~ _462;
    assign _3550 = _395 & _3549;
    assign _3551 = ~ _3550;
    assign _3552 = _3548 & _3551;
    assign _3542 = ~ _491;
    assign _3543 = _493 & _3542;
    assign _3544 = ~ _3543;
    assign _3545 = _3541 & _3544;
    assign _3553 = _3545 | _3552;
    assign _3503 = f_a_tx_op == _1847;
    assign _3497 = _724[28:27];
    assign _3496 = _685[28:27];
    assign _3498 = _710 ? _3497 : _3496;
    assign _3494 = _1256[95:94];
    assign _3493 = _1250[95:94];
    assign _3492 = _1244[95:94];
    assign _3491 = _605[95:94];
    always @* begin
        case (f_winner)
        0:
            _3495 = _3491;
        1:
            _3495 = _3492;
        2:
            _3495 = _3493;
        default:
            _3495 = _3494;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3498 : _3495;
    assign _3501 = f_a_tx_op == _1846;
    assign _3504 = _3501 | _3503;
    assign _6217 = f_act_en & _3504;
    assign _6218 = _6217 | _3553;
    assign _357 = _6218;
    assign _6220 = _357 & _6219;
    assign _6223 = _6220 ? _6222 : _4920;
    assign _358 = _6223;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _4920 <= _3719;
        else
            _4920 <= _358;
    end
    always @* begin
        case (_4920)
        0:
            _5124 = _4937;
        1:
            _5124 = _4943;
        2:
            _5124 = _4949;
        3:
            _5124 = _4955;
        4:
            _5124 = _4961;
        5:
            _5124 = _4967;
        6:
            _5124 = _4973;
        7:
            _5124 = _4979;
        8:
            _5124 = _4985;
        9:
            _5124 = _4991;
        10:
            _5124 = _4997;
        11:
            _5124 = _5003;
        12:
            _5124 = _5009;
        13:
            _5124 = _5015;
        14:
            _5124 = _5021;
        15:
            _5124 = _5027;
        16:
            _5124 = _5033;
        17:
            _5124 = _5039;
        18:
            _5124 = _5045;
        19:
            _5124 = _5051;
        20:
            _5124 = _5057;
        21:
            _5124 = _5063;
        22:
            _5124 = _5069;
        23:
            _5124 = _5075;
        24:
            _5124 = _5081;
        25:
            _5124 = _5087;
        26:
            _5124 = _5093;
        27:
            _5124 = _5099;
        28:
            _5124 = _5105;
        29:
            _5124 = _5111;
        30:
            _5124 = _5117;
        default:
            _5124 = _5123;
        endcase
    end
    assign _5125 = _5124[7:0];
    assign _5892 = ~ _462;
    assign _5893 = _395 & _5892;
    assign _5894 = _5893 ? _333 : _5125;
    assign _359 = _2708;
    assign _3526 = ~ _359;
    assign _3524 = ~ _462;
    assign _3525 = _395 & _3524;
    assign _3527 = _3525 ? _3526 : f_tx_empty;
    assign _5896 = _3527 ? _1853 : _5894;
    assign _6230 = g_byte[7:1];
    assign _6231 = { _2930,
                     _6230 };
    assign _6228 = g_byte[6:0];
    assign _6229 = { _6228,
                     _2930 };
    assign _6232 = _362 ? _6231 : _6229;
    assign _6233 = _2160 ? _6232 : _6227;
    assign _6234 = _2151 ? _6233 : _6227;
    assign _6235 = _2136 ? _6234 : _6227;
    assign _6236 = _2939 ? _6227 : _6235;
    assign _6224 = g_data_left ? _5897 : g_byte;
    assign _6225 = _2135 ? g_byte : _6224;
    assign _6226 = _2196 ? _6225 : g_byte;
    assign _6227 = _2188 ? _6226 : g_byte;
    assign _6237 = _2127 ? _6236 : _6227;
    assign _360 = _6237;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_byte <= _1855;
        else
            g_byte <= _360;
    end
    assign _5897 = _3522 ? _5896 : g_byte;
    assign _5898 = _5897[0:0];
    assign _5906 = { _5898,
                     _5899,
                     _5900,
                     _5901,
                     _5902,
                     _5903,
                     _5904,
                     _5905 };
    assign _362 = host_lane1_lsb_first;
    assign _5907 = _362 ? _5897 : _5906;
    assign _5908 = _5907[0:0];
    assign _6245 = g_bitpos + _2879;
    assign _6246 = _2160 ? _6245 : _6243;
    assign _6247 = _2151 ? _6246 : _6243;
    assign _6248 = _2136 ? _6247 : _6243;
    assign _6249 = _2939 ? _6243 : _6248;
    assign _6239 = g_bitpos + _2879;
    assign _6240 = g_data_left ? _6239 : g_bitpos;
    assign _6241 = _2135 ? g_bitpos : _6240;
    assign _6242 = _2196 ? _6241 : g_bitpos;
    assign _6243 = _2188 ? _6242 : g_bitpos;
    assign _6250 = _2127 ? _6249 : _6243;
    assign _6252 = _2890 ? _1685 : _6250;
    assign _363 = _6252;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_bitpos <= _1685;
        else
            g_bitpos <= _363;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5916 = _5908;
        1:
            _5916 = _5909;
        2:
            _5916 = _5910;
        3:
            _5916 = _5911;
        4:
            _5916 = _5912;
        5:
            _5916 = _5913;
        6:
            _5916 = _5914;
        default:
            _5916 = _5915;
        endcase
    end
    assign _365 = host_lane1_crc_inv;
    assign _367 = host_lane1_init;
    assign _6305 = g_crc[30:0];
    assign _6307 = { _6305,
                     _1677 };
    assign _6298 = g_crc[31:31];
    assign _6299 = _2930 ^ _6298;
    assign _6301 = _6299 ? _376 : _3309;
    assign _6295 = g_crc[30:0];
    assign _6297 = { _6295,
                     _1677 };
    assign _6302 = _6297 ^ _6301;
    assign _369 = host_lane1_len_pos;
    assign _6291 = g_cnt[5:0];
    assign _6292 = _6291 < _369;
    assign _6293 = ~ _6292;
    assign _6286 = g_cnt[15:6];
    assign _6288 = _6286 == _1689;
    assign _6289 = ~ _6288;
    assign _371 = host_lane1_crc_resid;
    assign _6285 = ~ _371;
    assign _6290 = _6285 | _6289;
    assign _6294 = _6290 | _6293;
    assign _6303 = _6294 ? _6302 : _6284;
    assign _6304 = _2151 ? _6303 : _6284;
    assign _373 = host_lane1_crc_width;
    assign _6262 = g_left - _5390;
    assign _6263 = _5367 ? _6262 : _6260;
    assign _6264 = _2136 ? _6263 : _6260;
    assign _6265 = _2939 ? _6260 : _6264;
    assign _6256 = g_left - _5390;
    assign _6257 = g_data_left ? g_left : _6256;
    assign _6258 = _2135 ? g_left : _6257;
    assign _6259 = _2196 ? _6258 : g_left;
    assign _6260 = _2188 ? _6259 : g_left;
    assign _6266 = _2127 ? _6265 : _6260;
    assign _6267 = _6254 ? _373 : _6266;
    assign _6269 = _2890 ? _704 : _6267;
    assign _374 = _6269;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_left <= _704;
        else
            g_left <= _374;
    end
    assign _2194 = g_left == _704;
    assign _2195 = ~ _2194;
    assign _5365 = ~ g_data_left;
    assign _5364 = _2127 & _2136;
    assign _5366 = _5364 & _5365;
    assign _5367 = _5366 & _2195;
    assign _6308 = _5367 ? _6307 : _6304;
    assign _2136 = ~ _2135;
    assign _6309 = _2136 ? _6308 : _6284;
    assign _6310 = _2939 ? _6284 : _6309;
    assign _376 = host_lane1_poly;
    assign _6276 = g_crc[31:31];
    assign _6277 = _5918 ^ _6276;
    assign _6279 = _6277 ? _376 : _3309;
    assign _6273 = g_crc[30:0];
    assign _6275 = { _6273,
                     _1677 };
    assign _6280 = _6275 ^ _6279;
    assign _6270 = g_crc[30:0];
    assign _6272 = { _6270,
                     _1677 };
    assign _6281 = g_data_left ? _6280 : _6272;
    assign _6282 = _2135 ? g_crc : _6281;
    assign _6283 = _2196 ? _6282 : g_crc;
    assign _6284 = _2188 ? _6283 : g_crc;
    assign _6311 = _2127 ? _6310 : _6284;
    assign _6312 = _2890 ? _367 : _6311;
    assign _6314 = _2888 ? _3309 : _6312;
    assign _377 = _6314;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_crc <= _3309;
        else
            g_crc <= _377;
    end
    assign _5371 = g_crc[31:31];
    assign _5372 = _5371 ^ _365;
    assign _5917 = g_data_left ? _5916 : _5372;
    assign _5918 = _2135 ? _2936 : _5917;
    assign _6315 = _2196 ? _5918 : g_last;
    assign _6316 = _2188 ? _6315 : g_last;
    assign _6318 = _2127 ? _6317 : _6316;
    assign _6320 = _2890 ? _2789 : _6318;
    assign _378 = _6320;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_last <= vdd;
        else
            g_last <= _378;
    end
    assign _2935 = ~ g_last;
    assign _2932 = _385 == _1846;
    assign _2936 = _2932 ? _2935 : gnd;
    assign _6322 = _403 == _1846;
    assign _6323 = _6322 ? _1949 : g_prev;
    assign _6324 = _2127 ? _6323 : g_prev;
    assign _6326 = _2890 ? _2789 : _6324;
    assign _379 = _6326;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_prev <= vdd;
        else
            g_prev <= _379;
    end
    assign _2929 = _1949 == g_prev;
    assign _6327 = _2043 ? _1949 : _2925;
    assign _6328 = _2127 ? _2925 : _6327;
    assign _380 = _6328;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2925 <= _1677;
        else
            _2925 <= _380;
    end
    assign _2921 = ~ _2043;
    assign _6330 = _2043 ? _2789 : _2919;
    assign _6332 = _2127 ? _1677 : _6330;
    assign _6334 = _2890 ? _1677 : _6332;
    assign _381 = _6334;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2919 <= _1677;
        else
            _2919 <= _381;
    end
    assign _2915 = ~ _1937;
    assign _2916 = _1960 & _2915;
    assign _2920 = _2916 & _2919;
    assign _2922 = _2920 & _2921;
    assign _2926 = _2922 ? _2925 : _1949;
    assign _2914 = _403 == _1846;
    assign _2930 = _2914 ? _2929 : _2926;
    assign _2937 = _2930 == _2936;
    assign _2938 = ~ _2937;
    assign _2939 = _2135 & _2938;
    assign _6345 = _2939 ? _6340 : _6344;
    assign _6336 = g_cnt + _6987;
    assign _6337 = g_data_left ? _6336 : g_cnt;
    assign _6338 = _2135 ? g_cnt : _6337;
    assign _6339 = _2196 ? _6338 : g_cnt;
    assign _6340 = _2188 ? _6339 : g_cnt;
    assign _6346 = _2127 ? _6345 : _6340;
    assign _6348 = _2890 ? _1803 : _6346;
    assign _382 = _6348;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_cnt <= _1803;
        else
            g_cnt <= _382;
    end
    assign g_data_left = g_cnt < _2149;
    assign _2189 = _2135 | g_data_left;
    assign _2196 = _2189 | _2195;
    assign _6365 = _2196 ? _6364 : g_run;
    assign _6366 = _2188 ? _6365 : g_run;
    assign _6384 = _2127 ? _6383 : _6366;
    assign _6386 = _2890 ? _1685 : _6384;
    assign _383 = _6386;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_run <= _1685;
        else
            g_run <= _383;
    end
    assign _2134 = g_run == _285;
    assign _385 = host_lane1_stuff;
    assign _2129 = _385 == _3315;
    assign _2130 = ~ _2129;
    assign _2135 = _2130 & _2134;
    assign _3518 = ~ _2135;
    assign _3519 = _3518 & g_data_left;
    assign _3522 = _3519 & _3521;
    assign _2123 = f_strobes[7:7];
    assign _2122 = f_strobes[6:6];
    assign _2121 = f_strobes[5:5];
    assign _2120 = f_strobes[4:4];
    assign _2119 = f_strobes[3:3];
    assign _2118 = f_strobes[2:2];
    assign _2117 = f_strobes[1:1];
    assign _2116 = f_strobes[0:0];
    assign _387 = host_lane1_samp_dly;
    always @* begin
        case (_387)
        0:
            f_samp1 = _2116;
        1:
            f_samp1 = _2117;
        2:
            f_samp1 = _2118;
        3:
            f_samp1 = _2119;
        4:
            f_samp1 = _2120;
        5:
            f_samp1 = _2121;
        6:
            f_samp1 = _2122;
        default:
            f_samp1 = _2123;
        endcase
    end
    assign _2110 = ~ _2104;
    assign _2111 = _2107 & _2110;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2107 <= _1677;
        else
            _2107 <= _2104;
    end
    assign _2108 = ~ _2107;
    assign _2100 = _557[7:7];
    assign _2099 = _557[6:6];
    assign _2098 = _557[5:5];
    assign _2097 = _557[4:4];
    assign _2096 = _557[3:3];
    assign _2095 = _557[2:2];
    assign _2094 = _557[1:1];
    assign _2093 = _557[0:0];
    assign _389 = host_lane1_clk_pin;
    always @* begin
        case (_389)
        0:
            _2101 = _2093;
        1:
            _2101 = _2094;
        2:
            _2101 = _2095;
        3:
            _2101 = _2096;
        4:
            _2101 = _2097;
        5:
            _2101 = _2098;
        6:
            _2101 = _2099;
        default:
            _2101 = _2100;
        endcase
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2104 <= _1677;
        else
            _2104 <= _2101;
    end
    assign _2109 = _2104 & _2108;
    assign _391 = host_lane1_clk_edge;
    assign _2112 = _391 ? _2111 : _2109;
    assign _2125 = _1936 ? f_samp1 : _2112;
    assign _2184 = g_ph == _1803;
    assign _2068 = _2043 & _2067;
    assign _2069 = _2068 & g_hoff;
    assign _2181 = ~ _2069;
    assign _2180 = ~ _2063;
    assign _2182 = _2180 & _2181;
    assign _2185 = _2182 & _2184;
    assign _2186 = _1963 ? vdd : _2185;
    assign _2187 = _1937 ? _2125 : _2186;
    assign _2178 = ~ _462;
    assign _2177 = _1934 | _2176;
    assign _2179 = _2177 & _2178;
    assign _2188 = _2179 & _2187;
    assign _3546 = _2188 & _3522;
    assign _3548 = _3546 & _3547;
    assign _6387 = ~ _462;
    assign _6388 = _395 & _6387;
    assign _6389 = _6388 & _3548;
    assign _6393 = _6389 ? _1677 : _6391;
    assign _6071 = f_lane_cmd == _3601;
    assign _6395 = _6071 ? _1677 : _6393;
    assign _6084 = f_lane_cmd == _2849;
    assign _6082 = f_lane_cmd == _3600;
    assign _6085 = _6082 | _6084;
    assign _6086 = _6085 | _525;
    assign _6397 = _6086 ? _1677 : _6395;
    assign _392 = _6397;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2708 <= _1677;
        else
            _2708 <= _392;
    end
    assign _6399 = _2708 | _6398;
    assign _393 = _6399;
    assign _2173 = ~ _462;
    assign _395 = host_pkt1_en;
    assign _2174 = _395 & _2173;
    assign _2175 = _1958 & _2174;
    assign _2176 = _2175 & _393;
    assign _5946 = _1958 & _1956;
    assign _5945 = _1934 | _1148;
    assign _5947 = _5945 | _5946;
    assign _5948 = _5947 | _2176;
    assign _5950 = _5948 & _5949;
    assign _6410 = _5950 ? _6409 : g_ph;
    assign _6412 = _2890 ? _1803 : _6410;
    assign _396 = _6412;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_ph <= _1803;
        else
            g_ph <= _396;
    end
    assign _2064 = g_ph < _2049;
    assign _1994 = _1986[7:7];
    assign _1993 = _1986[6:6];
    assign _1992 = _1986[5:5];
    assign _1991 = _1986[4:4];
    assign _1990 = _1986[3:3];
    assign _1989 = _1986[2:2];
    assign _1988 = _1986[1:1];
    assign _1987 = _1986[0:0];
    always @* begin
        case (_401)
        0:
            _1995 = _1987;
        1:
            _1995 = _1988;
        2:
            _1995 = _1989;
        3:
            _1995 = _1990;
        4:
            _1995 = _1991;
        5:
            _1995 = _1992;
        6:
            _1995 = _1993;
        default:
            _1995 = _1994;
        endcase
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1998 <= _1677;
        else
            _1998 <= _1995;
    end
    assign _1999 = _1998 == _1949;
    assign _2018 = ~ g_hoff;
    assign _2019 = _2018 & _1999;
    assign _2067 = _2019 ? _2066 : _2064;
    assign _2058 = _2023[17:0];
    assign _2056 = _2023[18:18];
    assign _2057 = ~ _2056;
    assign _2059 = { _2057,
                     _2058 };
    assign _2054 = _2051[17:0];
    assign _2045 = _399[15:1];
    assign _2046 = { _1677,
                     _2045 };
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2049 <= _1803;
        else
            _2049 <= _2046;
    end
    assign _2051 = { gnd,
                     _2049,
                     _1846 };
    assign _2052 = _2051[18:18];
    assign _2053 = ~ _2052;
    assign _2055 = { _2053,
                     _2054 };
    assign _2060 = _2055 < _2059;
    assign _6413 = _2060 | _2067;
    assign _6414 = _2043 & _6413;
    assign _6419 = _6414 ? _6418 : _6417;
    assign _6421 = _2890 ? _1677 : _6419;
    assign _397 = _6421;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_hoff <= _1677;
        else
            g_hoff <= _397;
    end
    assign _2001 = g_hoff & _2000;
    assign _2017 = _2001 ? _2016 : _2015;
    assign _2023 = { _2017,
                     _2022,
                     vdd };
    assign _2024 = _2023[18:18];
    assign _2025 = ~ _2024;
    assign _2027 = { _2025,
                     _2026 };
    assign _1979 = _1976[17:0];
    assign _1972 = { _1685,
                     _399 };
    assign _399 = host_lane1_div_int;
    assign _1968 = _399[15:1];
    assign _1970 = { _3315,
                     _1968,
                     _3315 };
    assign _1973 = _1970 - _1972;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1976 <= _2368;
        else
            _1976 <= _1973;
    end
    assign _1977 = _1976[18:18];
    assign _1978 = ~ _1977;
    assign _1980 = { _1978,
                     _1979 };
    assign _2028 = _1980 < _2027;
    assign _2042 = _2028 & _2041;
    assign _1148 = g_mode == _3236;
    assign _1965 = _1934 | _1148;
    assign _1964 = _1956 & _1960;
    assign _1966 = _1964 & _1965;
    assign _2043 = _1966 & _2042;
    assign _2061 = _2043 & _2060;
    assign _2063 = _2061 & _2062;
    assign _2089 = _2063 ? _2088 : _2087;
    assign _1960 = _403 == _1847;
    assign _1961 = ~ _1960;
    assign _1958 = g_mode == _1846;
    assign _1962 = _1958 | _1961;
    assign _1955 = ~ _1937;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1952 <= _1677;
        else
            _1952 <= _1949;
    end
    assign _1945 = _557[7:7];
    assign _1944 = _557[6:6];
    assign _1943 = _557[5:5];
    assign _1942 = _557[4:4];
    assign _1941 = _557[3:3];
    assign _1940 = _557[2:2];
    assign _1939 = _557[1:1];
    assign _1938 = _557[0:0];
    assign _401 = host_lane1_data_pin;
    always @* begin
        case (_401)
        0:
            _1946 = _1938;
        1:
            _1946 = _1939;
        2:
            _1946 = _1940;
        3:
            _1946 = _1941;
        4:
            _1946 = _1942;
        5:
            _1946 = _1943;
        6:
            _1946 = _1944;
        default:
            _1946 = _1945;
        endcase
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1949 <= _1677;
        else
            _1949 <= _1946;
    end
    assign _1953 = _1949 ^ _1952;
    assign _1954 = _462 & _1953;
    assign _1956 = _1954 & _1955;
    assign _1963 = _1956 & _1962;
    assign _2092 = _1963 ? _2091 : _2089;
    assign _1936 = _462 & _460;
    assign _1937 = _405 | _1936;
    assign _2126 = _1937 ? _2125 : _2092;
    assign _403 = host_lane1_code;
    assign _2897 = _403 == _1847;
    assign _2898 = ~ _2897;
    assign _405 = host_lane1_clk_pin_en;
    assign _2894 = ~ _405;
    assign _407 = host_lane1_readback;
    assign _2891 = ~ _462;
    assign _2892 = _1934 & _2891;
    assign _2893 = _2892 & _407;
    assign _2895 = _2893 & _2894;
    assign _2899 = _2895 & _2898;
    assign _2900 = _2899 & _2126;
    assign _2905 = _2900 & _2904;
    assign _6431 = _2905 ? _3315 : _6429;
    assign _6483 = _2127 ? _6482 : _6431;
    assign _2171 = f_lane_cmd == _3600;
    assign _6485 = _2171 ? _3315 : _6483;
    assign _6254 = f_lane_cmd == _3599;
    assign _6492 = _6254 ? _6491 : _6485;
    assign _2890 = f_lane_cmd == _3601;
    assign _6499 = _2890 ? _6498 : _6492;
    assign _2887 = f_lane_cmd == _2849;
    assign _2888 = _2887 | _525;
    assign _6501 = _2888 ? _3315 : _6499;
    assign _408 = _6501;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_mode <= _3315;
        else
            g_mode <= _408;
    end
    assign _1934 = g_mode == _1847;
    assign _1935 = _1934 & _462;
    assign _2127 = _1935 & _2126;
    assign _2137 = _2127 & _2136;
    assign _2151 = _2137 & g_data_left;
    assign _2160 = _2151 & _2159;
    assign g_rx_push = _2160 & _2165;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_push_r <= _1677;
        else
            g_push_r <= g_rx_push;
    end
    assign _2214 = g_push_r | _2213;
    assign _2987 = _2214 & _2986;
    assign _6131 = ~ _2984;
    assign _6132 = _6131 & _2987;
    assign _6503 = _6132 ? _2789 : _2984;
    assign _6506 = _2991 ? _6505 : _6503;
    assign _409 = _6506;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2984 <= _1677;
        else
            _2984 <= _409;
    end
    assign _2990 = _2984 | _2987;
    assign _2989 = ~ _2952;
    assign _2991 = _2989 & _2990;
    assign _2950 = _493 & _491;
    assign _2951 = ~ _2950;
    assign _2539 = ~ g_rx_push_0;
    assign _2533 = g_bitpos_0 + _2879;
    assign _2528 = ~ _2465;
    assign g_tx_bit_0 = _2518 & _2526;
    assign _2529 = g_tx_bit_0 & _2528;
    assign _2530 = _2529 & g_data_left_0;
    assign _2531 = _2490 | _2530;
    assign _2534 = _2531 ? _2533 : g_bitpos_0;
    assign _2536 = _2534 == _1685;
    assign _2537 = ~ _2536;
    assign _2502 = _2501 & _491;
    assign _2538 = _2502 & _2537;
    assign _2540 = _2538 & _2539;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2543 <= _1677;
        else
            _2543 <= _2540;
    end
    assign _2495 = g_bitpos_0 == _3599;
    assign g_rx_push_0 = _2490 & _2495;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_push_r_0 <= _1677;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2544 = g_push_r_0 | _2543;
    assign _2952 = _2544 & _2951;
    assign _5600 = _2952 | _2991;
    assign _411 = host_rx_to_tx;
    assign _5601 = _411 & _5600;
    assign _412 = _5601;
    assign _4928 = _412 | _4927;
    assign _4930 = _4928 & _4929;
    assign _6507 = _4930 ^ _6220;
    assign _6513 = _6507 ? _6512 : _413;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6516 <= _704;
        else
            _6516 <= _6513;
    end
    assign _413 = _6516;
    assign f_tx_empty = _413 == _704;
    assign _3513 = ~ _491;
    assign _3514 = _493 & _3513;
    assign _3516 = _3514 ? _3515 : f_tx_empty;
    assign _5847 = _3516 ? _1853 : _5845;
    assign _6523 = g_byte_0[7:1];
    assign _6524 = { _2869,
                     _6523 };
    assign _6521 = g_byte_0[6:0];
    assign _6522 = { _6521,
                     _2869 };
    assign _6525 = _416 ? _6524 : _6522;
    assign _6526 = _2490 ? _6525 : _6520;
    assign _6527 = _2481 ? _6526 : _6520;
    assign _6528 = _2466 ? _6527 : _6520;
    assign _6529 = _2878 ? _6520 : _6528;
    assign _6517 = g_data_left_0 ? _5848 : g_byte_0;
    assign _6518 = _2465 ? g_byte_0 : _6517;
    assign _6519 = _2526 ? _6518 : g_byte_0;
    assign _6520 = _2518 ? _6519 : g_byte_0;
    assign _6530 = _2457 ? _6529 : _6520;
    assign _414 = _6530;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_byte_0 <= _1855;
        else
            g_byte_0 <= _414;
    end
    assign _3510 = g_bitpos_0 == _1685;
    assign _3507 = ~ _2465;
    assign _3508 = _3507 & g_data_left_0;
    assign _3511 = _3508 & _3510;
    assign _5848 = _3511 ? _5847 : g_byte_0;
    assign _5849 = _5848[0:0];
    assign _5857 = { _5849,
                     _5850,
                     _5851,
                     _5852,
                     _5853,
                     _5854,
                     _5855,
                     _5856 };
    assign _416 = host_lane0_lsb_first;
    assign _5858 = _416 ? _5848 : _5857;
    assign _5859 = _5858[0:0];
    assign _6538 = g_bitpos_0 + _2879;
    assign _2486 = g_cnt_0[5:0];
    assign _2487 = _2486 < _435;
    assign _2488 = ~ _2487;
    assign _2482 = g_cnt_0[15:6];
    assign _2484 = _2482 == _1689;
    assign _2485 = ~ _2484;
    assign _2489 = _2485 | _2488;
    assign _2490 = _2481 & _2489;
    assign _6539 = _2490 ? _6538 : _6536;
    assign _6540 = _2481 ? _6539 : _6536;
    assign _6541 = _2466 ? _6540 : _6536;
    assign _6542 = _2878 ? _6536 : _6541;
    assign _6532 = g_bitpos_0 + _2879;
    assign _6533 = g_data_left_0 ? _6532 : g_bitpos_0;
    assign _6534 = _2465 ? g_bitpos_0 : _6533;
    assign _6535 = _2526 ? _6534 : g_bitpos_0;
    assign _6536 = _2518 ? _6535 : g_bitpos_0;
    assign _6543 = _2457 ? _6542 : _6536;
    assign _6545 = _2829 ? _1685 : _6543;
    assign _417 = _6545;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_bitpos_0 <= _1685;
        else
            g_bitpos_0 <= _417;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5867 = _5859;
        1:
            _5867 = _5860;
        2:
            _5867 = _5861;
        3:
            _5867 = _5862;
        4:
            _5867 = _5863;
        5:
            _5867 = _5864;
        6:
            _5867 = _5865;
        default:
            _5867 = _5866;
        endcase
    end
    assign _419 = host_lane0_crc_inv;
    assign _421 = host_lane0_init;
    assign _6598 = g_crc_0[30:0];
    assign _6600 = { _6598,
                     _1677 };
    assign _6591 = g_crc_0[31:31];
    assign _6592 = _2869 ^ _6591;
    assign _6594 = _6592 ? _426 : _3309;
    assign _6588 = g_crc_0[30:0];
    assign _6590 = { _6588,
                     _1677 };
    assign _6595 = _6590 ^ _6594;
    assign _6584 = g_cnt_0[5:0];
    assign _6585 = _6584 < _437;
    assign _6586 = ~ _6585;
    assign _6579 = g_cnt_0[15:6];
    assign _6581 = _6579 == _1689;
    assign _6582 = ~ _6581;
    assign _6578 = ~ _439;
    assign _6583 = _6578 | _6582;
    assign _6587 = _6583 | _6586;
    assign _6596 = _6587 ? _6595 : _6577;
    assign _6597 = _2481 ? _6596 : _6577;
    assign _423 = host_lane0_crc_width;
    assign _6555 = g_left_0 - _5390;
    assign _6556 = _5443 ? _6555 : _6553;
    assign _6557 = _2466 ? _6556 : _6553;
    assign _6558 = _2878 ? _6553 : _6557;
    assign _6549 = g_left_0 - _5390;
    assign _6550 = g_data_left_0 ? g_left_0 : _6549;
    assign _6551 = _2465 ? g_left_0 : _6550;
    assign _6552 = _2526 ? _6551 : g_left_0;
    assign _6553 = _2518 ? _6552 : g_left_0;
    assign _6559 = _2457 ? _6558 : _6553;
    assign _6560 = _6547 ? _423 : _6559;
    assign _6562 = _2829 ? _704 : _6560;
    assign _424 = _6562;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_left_0 <= _704;
        else
            g_left_0 <= _424;
    end
    assign _2524 = g_left_0 == _704;
    assign _2525 = ~ _2524;
    assign _5441 = ~ g_data_left_0;
    assign _5440 = _2457 & _2466;
    assign _5442 = _5440 & _5441;
    assign _5443 = _5442 & _2525;
    assign _6601 = _5443 ? _6600 : _6597;
    assign _6602 = _2466 ? _6601 : _6577;
    assign _6603 = _2878 ? _6577 : _6602;
    assign _426 = host_lane0_poly;
    assign _6569 = g_crc_0[31:31];
    assign _6570 = _5869 ^ _6569;
    assign _6572 = _6570 ? _426 : _3309;
    assign _6566 = g_crc_0[30:0];
    assign _6568 = { _6566,
                     _1677 };
    assign _6573 = _6568 ^ _6572;
    assign _6563 = g_crc_0[30:0];
    assign _6565 = { _6563,
                     _1677 };
    assign _6574 = g_data_left_0 ? _6573 : _6565;
    assign _6575 = _2465 ? g_crc_0 : _6574;
    assign _6576 = _2526 ? _6575 : g_crc_0;
    assign _6577 = _2518 ? _6576 : g_crc_0;
    assign _6604 = _2457 ? _6603 : _6577;
    assign _6605 = _2829 ? _421 : _6604;
    assign _6607 = _2827 ? _3309 : _6605;
    assign _427 = _6607;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_crc_0 <= _3309;
        else
            g_crc_0 <= _427;
    end
    assign _5447 = g_crc_0[31:31];
    assign _5448 = _5447 ^ _419;
    assign _6623 = _6622 ? _6620 : g_lim_0;
    assign _6624 = g_len_cap_0 ? _6623 : g_lim_0;
    assign _428 = _6624;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_lim_0 <= _1855;
        else
            g_lim_0 <= _428;
    end
    assign _2478 = { _1855,
                     g_lim_0 };
    assign _430 = host_lane0_frame_bits;
    assign _5421 = g_sr_0[14:0];
    assign _5422 = { _5421,
                     _2869 };
    assign _6625 = _2466 ? _5422 : g_sr_0;
    assign _6626 = _2878 ? g_sr_0 : _6625;
    assign _6627 = _2457 ? _6626 : g_sr_0;
    assign _6629 = _2829 ? _1803 : _6627;
    assign _431 = _6629;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_sr_0 <= _1803;
        else
            g_sr_0 <= _431;
    end
    assign _6615 = g_sr_0[3:0];
    assign _433 = host_lane0_len_max;
    assign _6616 = _433 < _6615;
    assign _6617 = _6616 ? _433 : _6615;
    assign _6619 = { _1677,
                     _6617,
                     _1685 };
    assign _435 = host_lane0_skip;
    assign _6613 = { _3315,
                     _435 };
    assign _6620 = _6613 + _6619;
    assign _6621 = { _1855,
                     _6620 };
    assign _6622 = _6621 < _430;
    assign _6650 = _6622 ? _2789 : g_len_known_0;
    assign _437 = host_lane0_len_pos;
    assign _6636 = g_cnt_0[5:0];
    assign _6637 = _6636 == _437;
    assign _6632 = g_cnt_0[15:6];
    assign _6634 = _6632 == _1689;
    assign _439 = host_lane0_crc_resid;
    assign _6630 = ~ _439;
    assign _441 = host_lane0_len_en;
    assign _6631 = _441 & _6630;
    assign _6635 = _6631 & _6634;
    assign _6638 = _6635 & _6637;
    assign _6640 = _6638 ? _2789 : g_len_cap_0;
    assign _6641 = _2481 ? _6640 : g_len_cap_0;
    assign _6642 = _2466 ? _6641 : g_len_cap_0;
    assign _6643 = _2878 ? g_len_cap_0 : _6642;
    assign _6644 = _2457 ? _6643 : g_len_cap_0;
    assign _6646 = g_len_cap_0 ? _1677 : _6644;
    assign _6648 = _2829 ? _1677 : _6646;
    assign _442 = _6648;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_len_cap_0 <= _1677;
        else
            g_len_cap_0 <= _442;
    end
    assign _6651 = g_len_cap_0 ? _6650 : g_len_known_0;
    assign _6653 = _2829 ? _1677 : _6651;
    assign _443 = _6653;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_len_known_0 <= _1677;
        else
            g_len_known_0 <= _443;
    end
    assign _2479 = g_len_known_0 ? _2478 : _430;
    assign _6681 = g_cnt_0 + _6987;
    assign _2467 = _2457 & _2466;
    assign _2481 = _2467 & g_data_left_0;
    assign _6682 = _2481 ? _6681 : _6679;
    assign _2466 = ~ _2465;
    assign _6683 = _2466 ? _6682 : _6679;
    assign _6656 = _2878 ? _6655 : _2869;
    assign _6654 = _2526 ? _5869 : g_last_0;
    assign _6655 = _2518 ? _6654 : g_last_0;
    assign _6657 = _2457 ? _6656 : _6655;
    assign _6659 = _2829 ? _2789 : _6657;
    assign _444 = _6659;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_last_0 <= vdd;
        else
            g_last_0 <= _444;
    end
    assign _2874 = ~ g_last_0;
    assign _2871 = _451 == _1846;
    assign _2875 = _2871 ? _2874 : gnd;
    assign _6661 = _480 == _1846;
    assign _6662 = _6661 ? _2285 : g_prev_0;
    assign _6663 = _2457 ? _6662 : g_prev_0;
    assign _6665 = _2829 ? _2789 : _6663;
    assign _445 = _6665;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _445;
    end
    assign _2868 = _2285 == g_prev_0;
    assign _6666 = _2376 ? _2285 : _2864;
    assign _6667 = _2457 ? _2864 : _6666;
    assign _446 = _6667;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2864 <= _1677;
        else
            _2864 <= _446;
    end
    assign _2860 = ~ _2376;
    assign _6669 = _2376 ? _2789 : _2858;
    assign _6671 = _2457 ? _1677 : _6669;
    assign _6673 = _2829 ? _1677 : _6671;
    assign _447 = _6673;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2858 <= _1677;
        else
            _2858 <= _447;
    end
    assign _2854 = ~ _2273;
    assign _2855 = _2296 & _2854;
    assign _2859 = _2855 & _2858;
    assign _2861 = _2859 & _2860;
    assign _2865 = _2861 ? _2864 : _2285;
    assign _2853 = _480 == _1846;
    assign _2869 = _2853 ? _2868 : _2865;
    assign _2876 = _2869 == _2875;
    assign _2877 = ~ _2876;
    assign _2878 = _2465 & _2877;
    assign _6684 = _2878 ? _6679 : _6683;
    assign _6675 = g_cnt_0 + _6987;
    assign _6676 = g_data_left_0 ? _6675 : g_cnt_0;
    assign _6677 = _2465 ? g_cnt_0 : _6676;
    assign _6678 = _2526 ? _6677 : g_cnt_0;
    assign _6679 = _2518 ? _6678 : g_cnt_0;
    assign _6685 = _2457 ? _6684 : _6679;
    assign _6687 = _2829 ? _1803 : _6685;
    assign _448 = _6687;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_cnt_0 <= _1803;
        else
            g_cnt_0 <= _448;
    end
    assign g_data_left_0 = g_cnt_0 < _2479;
    assign _5868 = g_data_left_0 ? _5867 : _5448;
    assign _5869 = _2465 ? _2875 : _5868;
    assign _6693 = _5869 == g_last_0;
    assign _6691 = g_run_0 == _1685;
    assign _6692 = ~ _6691;
    assign _6694 = _6692 & _6693;
    assign _6698 = _6694 ? _6697 : _2879;
    assign _6689 = _451 == _1847;
    assign _6703 = _6689 ? _6702 : _6698;
    assign _6704 = _2526 ? _6703 : g_run_0;
    assign _6705 = _2518 ? _6704 : g_run_0;
    assign _6723 = _2457 ? _6722 : _6705;
    assign _6725 = _2829 ? _1685 : _6723;
    assign _449 = _6725;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_run_0 <= _1685;
        else
            g_run_0 <= _449;
    end
    assign _2464 = g_run_0 == _271;
    assign _451 = host_lane0_stuff;
    assign _2459 = _451 == _3315;
    assign _2460 = ~ _2459;
    assign _2465 = _2460 & _2464;
    assign _2519 = _2465 | g_data_left_0;
    assign _2526 = _2519 | _2525;
    assign _6739 = _2526 ? _6738 : _2789;
    assign _6740 = _2518 ? _6739 : f_lane0_out;
    assign _6732 = ~ _2517;
    assign _6729 = _480 == _1847;
    assign _6726 = ~ _491;
    assign _6727 = _2270 & _6726;
    assign _6730 = _6727 & _6729;
    assign _6731 = _6730 & _2456;
    assign _6733 = _6731 & _6732;
    assign _6741 = _6733 ? _5842 : _6740;
    assign _6743 = _2844 ? _2789 : _6741;
    assign _6745 = _2501 ? _2789 : _6743;
    assign _6747 = _2829 ? _2789 : _6745;
    assign _6749 = _2827 ? _2789 : _6747;
    assign _452 = _6749;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _452;
    end
    assign _2842 = _2285 == f_lane0_out;
    assign _2843 = ~ _2842;
    assign _2836 = _480 == _1847;
    assign _2837 = ~ _2836;
    assign _2833 = ~ _486;
    assign _454 = host_lane0_readback;
    assign _2830 = ~ _491;
    assign _2831 = _2270 & _2830;
    assign _2832 = _2831 & _454;
    assign _2834 = _2832 & _2833;
    assign _2838 = _2834 & _2837;
    assign _2839 = _2838 & _2456;
    assign _2844 = _2839 & _2843;
    assign _4606 = _2844 | _2501;
    assign _4607 = _4606 | _2829;
    assign _4608 = _4607 | _2827;
    assign _6752 = _4608 ? _1677 : _6750;
    assign _455 = _6752;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_ck_slot_0 <= _1677;
        else
            g_ck_slot_0 <= _455;
    end
    assign _4611 = ~ _486;
    assign _457 = host_lane0_ck_en;
    assign _4609 = ~ _491;
    assign _4610 = _4609 & _457;
    assign _4612 = _4610 & _4611;
    assign _4614 = _4612 & _2270;
    assign _4618 = _4614 & g_ck_slot_0;
    assign _4619 = _4618 & _2456;
    assign f_strobe0 = _4619 & _4620;
    assign _6753 = f_strobe0 | f_strobe1;
    assign _458 = _6753;
    assign _6767 = f_strobes[6:0];
    assign _6768 = { _6767,
                     _458 };
    assign _460 = host_lane1_samp_lane;
    assign _462 = host_lane1_dir;
    assign _6762 = f_lane_cmd == _3601;
    assign _6763 = _6762 & _462;
    assign _6764 = _6763 & _460;
    assign _6758 = f_lane_cmd == _2879;
    assign _6759 = _6758 & _491;
    assign _6760 = _6759 & _484;
    assign _6765 = _6760 | _6764;
    assign _6755 = f_lane_cmd == _2849;
    assign _6756 = _6755 | _525;
    assign _6766 = _6756 | _6765;
    assign _463 = _6766;
    assign _6770 = _463 ? _1855 : _6768;
    assign _464 = _6770;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_strobes <= _1855;
        else
            f_strobes <= _464;
    end
    assign _2446 = f_strobes[0:0];
    assign _466 = host_lane0_samp_dly;
    always @* begin
        case (_466)
        0:
            f_samp0 = _2446;
        1:
            f_samp0 = _2447;
        2:
            f_samp0 = _2448;
        3:
            f_samp0 = _2449;
        4:
            f_samp0 = _2450;
        5:
            f_samp0 = _2451;
        6:
            f_samp0 = _2452;
        default:
            f_samp0 = _2453;
        endcase
    end
    assign _2443 = ~ _2437;
    assign _2444 = _2440 & _2443;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2440 <= _1677;
        else
            _2440 <= _2437;
    end
    assign _2441 = ~ _2440;
    assign _2433 = _557[7:7];
    assign _2432 = _557[6:6];
    assign _2431 = _557[5:5];
    assign _2430 = _557[4:4];
    assign _2429 = _557[3:3];
    assign _2428 = _557[2:2];
    assign _2427 = _557[1:1];
    assign _2426 = _557[0:0];
    assign _468 = host_lane0_clk_pin;
    always @* begin
        case (_468)
        0:
            _2434 = _2426;
        1:
            _2434 = _2427;
        2:
            _2434 = _2428;
        3:
            _2434 = _2429;
        4:
            _2434 = _2430;
        5:
            _2434 = _2431;
        6:
            _2434 = _2432;
        default:
            _2434 = _2433;
        endcase
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2437 <= _1677;
        else
            _2437 <= _2434;
    end
    assign _2442 = _2437 & _2441;
    assign _470 = host_lane0_clk_edge;
    assign _2445 = _470 ? _2444 : _2442;
    assign _2455 = _2272 ? f_samp0 : _2445;
    assign _2514 = g_ph_0 == _1803;
    assign _2401 = _2376 & _2400;
    assign _2402 = _2401 & g_hoff_0;
    assign _2511 = ~ _2402;
    assign _2510 = ~ _2396;
    assign _2512 = _2510 & _2511;
    assign _2515 = _2512 & _2514;
    assign _2516 = _2299 ? vdd : _2515;
    assign _2517 = _2273 ? _2455 : _2516;
    assign _2508 = ~ _491;
    assign _2507 = _2270 | _2506;
    assign _2509 = _2507 & _2508;
    assign _2518 = _2509 & _2517;
    assign _3539 = _2518 & _3511;
    assign _3541 = _3539 & _3540;
    assign _6771 = ~ _491;
    assign _6772 = _493 & _6771;
    assign _6773 = _6772 & _3541;
    assign _6777 = _6773 ? _1677 : _6775;
    assign _6779 = _5879 ? _1677 : _6777;
    assign _6781 = _5877 ? _1677 : _6779;
    assign _471 = _6781;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2682 <= _1677;
        else
            _2682 <= _471;
    end
    assign _6783 = _2682 | _6782;
    assign _472 = _6783;
    assign _2503 = ~ _491;
    assign _2504 = _493 & _2503;
    assign _2505 = _2294 & _2504;
    assign _2506 = _2505 & _472;
    assign _5791 = _2294 & _2292;
    assign _5790 = _2270 | _1134;
    assign _5792 = _5790 | _5791;
    assign _5793 = _5792 | _2506;
    assign _5795 = _5793 & _5794;
    assign _6794 = _5795 ? _6793 : g_ph_0;
    assign _6796 = _2829 ? _1803 : _6794;
    assign _473 = _6796;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_ph_0 <= _1803;
        else
            g_ph_0 <= _473;
    end
    assign _2397 = g_ph_0 < _2382;
    assign _2327 = _1986[7:7];
    assign _2326 = _1986[6:6];
    assign _2325 = _1986[5:5];
    assign _2324 = _1986[4:4];
    assign _2323 = _1986[3:3];
    assign _2322 = _1986[2:2];
    assign _2321 = _1986[1:1];
    assign _475 = pins_hn;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _1986 <= _1855;
        else
            _1986 <= _475;
    end
    assign _2320 = _1986[0:0];
    always @* begin
        case (_482)
        0:
            _2328 = _2320;
        1:
            _2328 = _2321;
        2:
            _2328 = _2322;
        3:
            _2328 = _2323;
        4:
            _2328 = _2324;
        5:
            _2328 = _2325;
        6:
            _2328 = _2326;
        default:
            _2328 = _2327;
        endcase
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2331 <= _1677;
        else
            _2331 <= _2328;
    end
    assign _2332 = _2331 == _2285;
    assign _2351 = ~ g_hoff_0;
    assign _2352 = _2351 & _2332;
    assign _2400 = _2352 ? _2399 : _2397;
    assign _2391 = _2356[17:0];
    assign _2389 = _2356[18:18];
    assign _2390 = ~ _2389;
    assign _2392 = { _2390,
                     _2391 };
    assign _2387 = _2384[17:0];
    assign _2378 = _478[15:1];
    assign _2379 = { _1677,
                     _2378 };
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2382 <= _1803;
        else
            _2382 <= _2379;
    end
    assign gnd = 1'b0;
    assign _2384 = { gnd,
                     _2382,
                     _1846 };
    assign _2385 = _2384[18:18];
    assign _2386 = ~ _2385;
    assign _2388 = { _2386,
                     _2387 };
    assign _2393 = _2388 < _2392;
    assign _6797 = _2393 | _2400;
    assign _6798 = _2376 & _6797;
    assign _6803 = _6798 ? _6802 : _6801;
    assign _6805 = _2829 ? _1677 : _6803;
    assign _476 = _6805;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_hoff_0 <= _1677;
        else
            g_hoff_0 <= _476;
    end
    assign _2334 = g_hoff_0 & _2333;
    assign _2350 = _2334 ? _2349 : _2348;
    assign _2356 = { _2350,
                     _2355,
                     vdd };
    assign _2357 = _2356[18:18];
    assign _2358 = ~ _2357;
    assign _2360 = { _2358,
                     _2359 };
    assign _2315 = _2312[17:0];
    assign _2308 = { _1685,
                     _478 };
    assign _478 = host_lane0_div_int;
    assign _2304 = _478[15:1];
    assign _2306 = { _3315,
                     _2304,
                     _3315 };
    assign _2309 = _2306 - _2308;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2312 <= _2368;
        else
            _2312 <= _2309;
    end
    assign _2313 = _2312[18:18];
    assign _2314 = ~ _2313;
    assign _2316 = { _2314,
                     _2315 };
    assign _2361 = _2316 < _2360;
    assign _2375 = _2361 & _2374;
    assign _1134 = g_mode_0 == _3236;
    assign _2301 = _2270 | _1134;
    assign _2300 = _2292 & _2296;
    assign _2302 = _2300 & _2301;
    assign _2376 = _2302 & _2375;
    assign _2394 = _2376 & _2393;
    assign _2396 = _2394 & _2395;
    assign _2422 = _2396 ? _2421 : _2420;
    assign _480 = host_lane0_code;
    assign _2296 = _480 == _1847;
    assign _2297 = ~ _2296;
    assign _2298 = _2294 | _2297;
    assign _2291 = ~ _2273;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2288 <= _1677;
        else
            _2288 <= _2285;
    end
    assign _2281 = _557[7:7];
    assign _2280 = _557[6:6];
    assign _2279 = _557[5:5];
    assign _2278 = _557[4:4];
    assign _2277 = _557[3:3];
    assign _2276 = _557[2:2];
    assign _2275 = _557[1:1];
    assign _2274 = _557[0:0];
    assign _482 = host_lane0_data_pin;
    always @* begin
        case (_482)
        0:
            _2282 = _2274;
        1:
            _2282 = _2275;
        2:
            _2282 = _2276;
        3:
            _2282 = _2277;
        4:
            _2282 = _2278;
        5:
            _2282 = _2279;
        6:
            _2282 = _2280;
        default:
            _2282 = _2281;
        endcase
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2285 <= _1677;
        else
            _2285 <= _2282;
    end
    assign _2289 = _2285 ^ _2288;
    assign _2290 = _491 & _2289;
    assign _2292 = _2290 & _2291;
    assign _2299 = _2292 & _2298;
    assign _2425 = _2299 ? _2424 : _2422;
    assign _484 = host_lane0_samp_lane;
    assign _2272 = _491 & _484;
    assign _486 = host_lane0_clk_pin_en;
    assign _2273 = _486 | _2272;
    assign _2456 = _2273 ? _2455 : _2425;
    assign _2270 = g_mode_0 == _1847;
    assign _2271 = _2270 & _491;
    assign _2457 = _2271 & _2456;
    assign _6867 = _2457 ? _6866 : _6815;
    assign _2501 = f_lane_cmd == _2848;
    assign _6869 = _2501 ? _3315 : _6867;
    assign _6547 = f_lane_cmd == _3605;
    assign _6876 = _6547 ? _6875 : _6869;
    assign _2829 = f_lane_cmd == _2879;
    assign _6883 = _2829 ? _6882 : _6876;
    assign _2826 = f_lane_cmd == _2849;
    assign _2827 = _2826 | _525;
    assign _6885 = _2827 ? _3315 : _6883;
    assign _487 = _6885;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            g_mode_0 <= _3315;
        else
            g_mode_0 <= _487;
    end
    assign _2294 = g_mode_0 == _1846;
    assign _2678 = _2294 | _2270;
    assign _5879 = f_lane_cmd == _2879;
    assign _6891 = _5879 ? _2789 : _2676;
    assign _5875 = f_lane_cmd == _2849;
    assign _4547 = _1256[90:88];
    assign _4546 = _1250[90:88];
    assign _4545 = _1244[90:88];
    assign _4544 = _605[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4544;
        1:
            f_w_tx_pin = _4545;
        2:
            f_w_tx_pin = _4546;
        default:
            f_w_tx_pin = _4547;
        endcase
    end
    assign _4540 = _1256[87:87];
    assign _4539 = _1250[87:87];
    assign _4538 = _1244[87:87];
    assign _4537 = _605[87:87];
    always @* begin
        case (f_winner)
        0:
            _4541 = _4537;
        1:
            _4541 = _4538;
        2:
            _4541 = _4539;
        default:
            _4541 = _4540;
        endcase
    end
    assign _6886 = ~ _4541;
    assign _6887 = _1820 & _6886;
    assign _6889 = _6887 ? f_w_tx_pin : _1685;
    assign f_lane_cmd = _6889;
    assign _5873 = f_lane_cmd == _2848;
    assign _5876 = _5873 | _5875;
    assign _5877 = _5876 | _525;
    assign _6893 = _5877 ? _1677 : _6891;
    assign _489 = _6893;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2676 <= _1677;
        else
            _2676 <= _489;
    end
    assign _491 = host_lane0_dir;
    assign _2672 = ~ _491;
    assign _493 = host_pkt0_en;
    assign _2673 = _493 & _2672;
    assign _2677 = _2673 & _2676;
    assign _2679 = _2677 & _2678;
    assign _2684 = _2679 & _2683;
    assign _2689 = _2684 & _2688;
    assign f_pkt_tx_req0 = _2689 & _2568;
    assign _2693 = f_pkt_tx_req0 | _2692;
    assign f_pkt_g0 = _2671 & _2693;
    assign _6894 = f_pkt_g0 & _2692;
    assign _6896 = _6894 | _6895;
    assign _6898 = _6896 | _6897;
    assign _495 = host_spec_locs_we;
    assign f_spec_we = _495 & _547;
    assign _6900 = f_spec_we ? _1677 : _6898;
    assign _496 = _6900;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _2223 <= _1677;
        else
            _2223 <= _496;
    end
    assign _2670 = ~ _2223;
    assign _2235 = ~ f_sweeping;
    assign _498 = host_rec_we;
    assign _2234 = _498 & _547;
    assign f_store_we = _2234 & _2235;
    assign _6904 = f_pf_n + _2879;
    assign _6905 = _6902 ? _6904 : f_pf_n;
    assign _6907 = _4805 ? _1685 : _6905;
    assign _6908 = _5783 ? _1685 : _6907;
    assign _499 = _6908;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pf_n <= _1685;
        else
            f_pf_n <= _499;
    end
    assign _2229 = f_pf_n[2:2];
    assign _2230 = ~ _2229;
    assign _2225 = f_beat_r < _2849;
    assign _2231 = _710 ? _2230 : _2225;
    assign f_fetch_rd = f_in_fetch & _2231;
    assign _2233 = f_fetch_rd | f_sweeping;
    assign _2237 = _2233 | f_store_we;
    assign _2669 = ~ _2237;
    assign _2671 = _2669 & _2670;
    assign _2736 = _2671 & _2735;
    assign _2739 = _2736 & _2738;
    assign _2741 = _2739 & _2740;
    assign _2742 = _2741 & f_in_eval;
    assign _2743 = _2742 & _520;
    assign _2744 = _2743 & f_pf_on;
    assign _2747 = _2744 & _2746;
    assign _6902 = _2747 | _6901;
    assign _6910 = _4805 ? _1677 : _6902;
    assign _6911 = _5783 ? _1677 : _6910;
    assign _500 = _6911;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pf_infl <= _1677;
        else
            f_pf_infl <= _500;
    end
    assign _6915 = f_pf_infl & _6914;
    assign _6916 = _6915 ? _299 : f_shadow0;
    assign _501 = _6916;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_shadow0 <= _593;
        else
            f_shadow0 <= _501;
    end
    assign _724 = f_shadow0[63:0];
    assign _5664 = _724[26:24];
    assign _5663 = _685[26:24];
    assign _5665 = _710 ? _5664 : _5663;
    assign _5661 = _1256[93:91];
    assign _5660 = _1250[93:91];
    assign _5659 = _1244[93:91];
    assign _5658 = _605[93:91];
    always @* begin
        case (f_winner)
        0:
            _5662 = _5658;
        1:
            _5662 = _5659;
        2:
            _5662 = _5660;
        default:
            _5662 = _5661;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5665 : _5662;
    assign _6917 = f_a_rst[1:1];
    assign _6918 = f_act_en & _6917;
    assign _6934 = _6918 ? _6933 : _6931;
    assign _6936 = _2785 ? _1803 : _6934;
    assign _502 = _6936;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _638 <= _1803;
        else
            _638 <= _502;
    end
    assign _1288 = _1244[25:24];
    always @* begin
        case (_1288)
        0:
            _1289 = f_clk0;
        1:
            _1289 = _638;
        2:
            _1289 = _641;
        default:
            _1289 = _641;
        endcase
    end
    assign _1291 = _1289 == _1674;
    assign _1382 = _1291 ? _1381 : _1378;
    assign _621 = { f_in_eval,
                    f_in_eval };
    assign _622 = { _621,
                    _621 };
    assign _623 = { _622,
                    _622 };
    assign _1256 = f_rec[511:400];
    assign f_chgmask3 = _1256[23:16];
    assign _1250 = f_rec[399:288];
    assign f_chgmask2 = _1250[23:16];
    assign f_chgmask0 = _605[23:16];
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
    assign _6943 = _1820 ? _6942 : _1855;
    assign _6944 = ~ _6943;
    assign f_watch = _685[57:50];
    assign _6939 = ~ f_watch;
    assign _6940 = f_changed_all & _6939;
    assign _6945 = _6940 & _6944;
    assign _504 = host_keep_chg;
    assign _6937 = f_in_eval & _504;
    assign _6946 = _6937 ? _6945 : _1855;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6949 <= _1855;
        else
            _6949 <= _6946;
    end
    assign f_kept = _6949;
    assign _624 = f_kept & _623;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _563 <= _1855;
        else
            _563 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _563;
    assign _6951 = _545 == _1847;
    assign _6953 = _6951 ? _1855 : f_changed;
    assign _6950 = _545 == _1846;
    assign _6954 = _6950 ? f_changed_all : _6953;
    assign _6956 = _2785 ? _1855 : _6954;
    assign _506 = _6956;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_changed <= _1855;
        else
            f_changed <= _506;
    end
    assign _620 = f_changed | f_chg_now;
    assign f_changed_all = _620 | _624;
    assign _1282 = f_changed_all & f_chgmask1;
    assign _1284 = _1282 == _1855;
    assign _1285 = ~ _1284;
    assign f_chgmask1 = _1244[23:16];
    assign _1281 = f_chgmask1 == _1855;
    assign _1286 = _1281 | _1285;
    assign _1275 = _1244[7:0];
    assign _1273 = _1244[15:8];
    assign _508 = pins_in;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _557 <= _1855;
        else
            _557 <= _508;
    end
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pins_s <= _1855;
        else
            f_pins_s <= _557;
    end
    assign _1274 = f_pins_s ^ _1273;
    assign _1276 = _1274 & _1275;
    assign _1278 = _1276 == _1855;
    assign _1244 = f_rec[287:176];
    assign f_valid1 = _1244[111:111];
    assign _1279 = f_valid1 & _1278;
    assign _1287 = _1279 & _1286;
    assign _1383 = _1287 & _1382;
    assign _1393 = _1383 & _1392;
    assign _1432 = _1393 & _1431;
    assign _1433 = f_in_eval & _1432;
    assign _1437 = _1433 & _1436;
    assign f_fire1 = _1437 & _1271;
    assign _1609 = f_fire1 ? _1846 : _1607;
    assign f_winner = f_fire0 ? _3315 : _1609;
    always @* begin
        case (f_winner)
        0:
            _6966 = _4759;
        1:
            _6966 = _4763;
        2:
            _6966 = _4768;
        default:
            _6966 = _4773;
        endcase
    end
    assign _6967 = _6966 == _708;
    assign _6968 = ~ _6967;
    assign _6969 = _6968 ? _6966 : _708;
    assign _510 = host_recover_loc;
    assign _6960 = _2785 ? _510 : _6959;
    assign _511 = _6960;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _6959 <= _704;
        else
            _6959 <= _511;
    end
    assign f_policy = _685[59:58];
    assign _6963 = f_policy == _1847;
    assign _6964 = _6963 ? _6959 : _708;
    assign _6965 = f_viol_now ? _6964 : _708;
    assign _6970 = _1820 ? _6969 : _6965;
    assign _6961 = _545 == _1847;
    assign _6971 = _6961 ? _6970 : _708;
    assign _6972 = _2785 ? _184 : _6971;
    assign _512 = _6972;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _708 <= _704;
        else
            _708 <= _512;
    end
    assign _4759 = _605[110:105];
    assign _4760 = _4759 == _708;
    assign _4761 = ~ _4760;
    assign _4762 = f_valid0 & _4761;
    assign _4767 = _4762 | _4766;
    assign _4772 = _4767 | _4771;
    assign _4777 = _4772 | _4776;
    assign _4758 = f_in_eval & _520;
    assign _4778 = _4758 & _4777;
    assign _4805 = _4778 & _4804;
    assign _6974 = _4805 ? _2789 : f_pf_on;
    assign _5781 = ~ _710;
    assign _5782 = f_in_fetch & _5781;
    assign _5780 = _2785 | _722;
    assign _5783 = _5780 | _5782;
    assign _6976 = _5783 ? _1677 : _6974;
    assign _513 = _6976;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pf_on <= _1677;
        else
            f_pf_on <= _513;
    end
    assign vdd = 1'b1;
    assign _515 = clear;
    assign _517 = clock;
    assign _6977 = ~ _722;
    assign _6978 = _710 & _6977;
    assign _518 = _6978;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _696 <= _1677;
        else
            _696 <= _518;
    end
    assign _520 = host_fetch_ahead;
    assign _697 = _520 | _696;
    assign _692 = f_beat_r == _1685;
    assign _693 = f_in_fetch & _692;
    assign _698 = _693 & _697;
    assign _702 = _698 & f_pf_on;
    assign _710 = _702 & _709;
    assign _722 = _710 & _721;
    assign _3025 = f_beat_r == _2849;
    assign _3026 = f_in_fetch & _3025;
    assign f_entry_now = _3026 | _722;
    assign f_act_en = f_entry_now | _1820;
    assign _6980 = f_act_en & _6979;
    assign _6996 = _6980 ? _6995 : _6993;
    assign _6998 = _2785 ? _1803 : _6996;
    assign _521 = _6998;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_clk0 <= _1803;
        else
            f_clk0 <= _521;
    end
    assign _3286 = _685[33:32];
    always @* begin
        case (_3286)
        0:
            _3287 = f_clk0;
        1:
            _3287 = _638;
        2:
            _3287 = _641;
        default:
            _3287 = _641;
        endcase
    end
    assign _3285 = _685[49:34];
    assign _3288 = _3285 < _3287;
    assign _685 = f_rec[63:0];
    assign _3283 = _685[31:31];
    assign _3281 = ~ _1820;
    assign _3282 = f_in_eval & _3281;
    assign _3284 = _3282 & _3283;
    assign _3289 = _3284 & _3288;
    assign _3294 = _3289 & _3293;
    assign _3302 = _3294 | f_unexp_now;
    assign f_viol_now = _3302 | f_amb_now;
    assign _7004 = f_viol_now ? _7003 : f_beat_r;
    assign _7007 = _1820 ? _7006 : _7004;
    assign _7000 = _545 == _1847;
    assign _7008 = _7000 ? _7007 : f_beat_r;
    assign _6999 = _545 == _1846;
    assign _7013 = _6999 ? _7012 : _7008;
    assign _7015 = _2785 ? _1685 : _7013;
    assign _522 = _7015;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_beat_r <= _1685;
        else
            f_beat_r <= _522;
    end
    assign _653 = f_beat_r == _1685;
    assign f_in_fetch = _545 == _1846;
    assign _654 = f_in_fetch & _653;
    assign _7020 = _654 ? _1621 : _7019;
    assign _7016 = _545 == _1846;
    assign _7021 = _7016 ? _7020 : _594;
    assign _523 = _7021;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _594 <= _593;
        else
            _594 <= _523;
    end
    assign f_rec = { _594,
                     _597,
                     _600,
                     _603 };
    assign _605 = f_rec[175:64];
    assign f_valid0 = _605[111:111];
    assign _613 = f_valid0 & _612;
    assign _631 = _613 & _630;
    assign _1055 = _631 & _1054;
    assign _1182 = _1055 & _1181;
    assign _1229 = _1182 & _1228;
    assign f_in_eval = _545 == _1847;
    assign _1230 = f_in_eval & _1229;
    assign _1239 = _1230 & _1238;
    assign f_fire0 = _1239 & _1271;
    assign _1705 = f_fire0 | f_fire1;
    assign _1706 = _1705 | f_fire2;
    assign _1820 = _1706 | f_fire3;
    assign _7040 = _1820 ? _7039 : _7037;
    assign _7025 = _545 == _3236;
    assign _7027 = _7025 ? _3315 : _545;
    assign _7023 = _545 == _1847;
    assign _7041 = _7023 ? _7040 : _7027;
    assign _7022 = _545 == _1846;
    assign _7044 = _7022 ? _7043 : _7041;
    assign _525 = host_stop;
    assign _7046 = _525 ? _3315 : _7044;
    assign _7048 = _2785 ? _1846 : _7046;
    assign _526 = _7048;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            _545 <= _3315;
        else
            _545 <= _526;
    end
    assign _547 = _545 == _3315;
    assign _528 = host_verify;
    assign _4628 = _528 & _547;
    assign _4630 = _4628 & _4629;
    assign _7050 = _4630 ? _2789 : f_sweeping;
    assign _7060 = f_sweeping ? _7059 : _7050;
    assign _529 = _7060;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_sweeping <= _1677;
        else
            f_sweeping <= _529;
    end
    assign _7073 = f_sweeping ? _7072 : _7066;
    assign _530 = _7073;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_image_valid <= _1677;
        else
            f_image_valid <= _530;
    end
    assign _532 = host_start;
    assign _2776 = _532 & f_image_valid;
    assign _2782 = _2776 & _2781;
    assign _2785 = _2782 & _2784;
    assign _7108 = _2785 ? _1855 : _7106;
    assign _533 = _7108;
    always @(posedge _517 or posedge _515) begin
        if (_515)
            f_pout <= _1855;
        else
            f_pout <= _533;
    end
    assign _3123 = f_pout[7:7];
    assign _535 = host_pin_src;
    assign _3119 = _535[23:21];
    always @* begin
        case (_3119)
        0:
            _3130 = _3123;
        1:
            _3130 = f_lane0_out;
        2:
            _3130 = _3124;
        3:
            _3130 = _3125;
        4:
            _3130 = _3127;
        5:
            _3130 = f_lane1_out;
        6:
            _3130 = _3128;
        default:
            _3130 = _3129;
        endcase
    end
    assign _537 = host_pin_src_hi;
    assign _3118 = _537[7:7];
    assign _3140 = _3118 ? _3139 : _3130;
    assign _3225 = { _3140,
                     _3152,
                     _3164,
                     _3176,
                     _3188,
                     _3200,
                     _3212,
                     _3224 };
    assign _7110 = _3225 & _7109;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7110;
    assign pins_oe = _4583;
    assign st_running = _4509;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _708;
    assign st_accepting = _4508;
    assign st_taken = _3280;
    assign st_taken_edge = _3319;
    assign st_viol = _3306;
    assign st_viol_kind = _3316;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2954;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4504;
    assign st_rx_empty = _4290;
    assign st_vlog_data = _4288;
    assign st_vlog_empty = _3732;
    assign st_cov_rdata = _3740;
    assign st_irq = _3736;
    assign st_halted_viol = _3690;
    assign st_rx_overflow = _3683;
    assign st_vlog_overflow = _3665;
    assign st_cov_overrun = _3658;
    assign st_host_err = _3618;
    assign st_host_err_cause = _3623;
    assign st_lane_active = _3562;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3557;
    assign st_tx_underrun = _3533;
    assign st_digest = _3310;
    assign st_trip = trip_r;
    assign st_drops = _3117;
    assign st_lane_status = _2949;
    assign st_pkt_busy = _309;
    assign st_pkt_rdata = _2803;
    assign st_pkt_cnt = _2797;
    assign st_cnt = _1068;
    assign st_crc = _2796;
    assign st_spec_locs = _1915;
    assign st_trace_ptr = _1902;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _2788;
    assign ram_rec_addr = _2772;
    assign ram_rec_re = _2748;
    assign ram_rec_we = _2667;
    assign ram_rec_wdata = _2666;
    assign ram_cov_addr = _1911;
    assign ram_cov_re = _1899;
    assign ram_cov_we = _1894;
    assign ram_cov_wdata = _1880;

endmodule
