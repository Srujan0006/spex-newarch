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
    host_lane1_readback,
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
    host_pkt1_en,
    host_lane1_stuff,
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_clk_pin_en,
    host_lane1_ck_en,
    host_lane0_ck_en,
    host_lane1_samp_lane,
    host_lane1_dir,
    host_lane0_samp_dly,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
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
    ram_rec_bm,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input [7:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [11:0] host_rec_waddr;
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
    input host_lane1_readback;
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
    input host_pkt1_en;
    input [1:0] host_lane1_stuff;
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_clk_pin_en;
    input host_lane1_ck_en;
    input host_lane0_ck_en;
    input host_lane1_samp_lane;
    input host_lane1_dir;
    input [2:0] host_lane0_samp_dly;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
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
    output [15:0] ram_rec_bm;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _580;
    wire [23:0] _583;
    wire [23:0] _584;
    wire [23:0] _1;
    reg [23:0] _581;
    wire [31:0] _1789;
    wire [11:0] _1783;
    wire _1780;
    wire _1781;
    wire [11:0] _1782;
    wire _1784;
    wire [11:0] _1785;
    wire [11:0] _1786;
    wire [11:0] _1772;
    wire [11:0] _1609;
    wire [11:0] _1606;
    wire [12:0] _1603;
    wire [9:0] _1600;
    wire [12:0] _1601;
    wire [12:0] _1602;
    wire [2:0] _1596;
    reg [2:0] _1576;
    wire [2:0] _2;
    reg [2:0] _1597;
    wire [12:0] _1598;
    wire [12:0] _1583;
    wire [12:0] _1582;
    wire [15:0] _1577;
    wire _1581;
    wire [12:0] _1584;
    wire [12:0] _3;
    reg [12:0] _1593;
    wire _1599;
    wire [12:0] _1604;
    wire [12:0] _1590;
    wire _1605;
    wire [11:0] _1608;
    wire _1588;
    wire [15:0] _1585;
    wire _1586;
    wire _4;
    reg _1589;
    wire [11:0] _1610;
    wire [11:0] _5;
    reg [11:0] _1773;
    wire [11:0] _1613;
    reg [1:0] _1579;
    reg [15:0] _1580;
    wire [15:0] _1611;
    wire _1612;
    wire [11:0] _1615;
    wire [11:0] _6;
    reg [11:0] _1770;
    wire _1774;
    wire _1775;
    wire [11:0] _1776;
    wire [11:0] _1767;
    wire _1777;
    wire [11:0] _1778;
    wire [7:0] _1765;
    wire _1766;
    wire [11:0] _1779;
    wire [7:0] _1763;
    wire [7:0] _1762;
    wire [1:0] _1757;
    wire [1:0] _1756;
    wire _1742;
    wire _1734;
    wire _1743;
    wire _7;
    reg _1755;
    wire [1:0] _1758;
    wire [6:0] _1752;
    wire [8:0] _1759;
    wire [7:0] _1750;
    wire [8:0] _1751;
    wire [8:0] _1760;
    wire _1761;
    wire [7:0] _1764;
    wire [31:0] _1787;
    wire [31:0] _9;
    wire [31:0] _1788;
    wire [31:0] _1790;
    wire _1803;
    wire _1804;
    wire _1808;
    wire _1801;
    wire _1796;
    wire _1794;
    wire _1792;
    wire _1791;
    wire _1793;
    wire _1795;
    wire _1797;
    wire f_host_cov_we;
    wire _1806;
    wire _1805;
    wire _1807;
    wire _1809;
    wire [7:0] _13;
    reg [7:0] _1820;
    wire [7:0] _14;
    reg [7:0] _1816;
    wire [7:0] _16;
    wire [7:0] _1813;
    wire [7:0] _1817;
    wire [7:0] _1821;
    wire _1978;
    wire _1977;
    wire _1976;
    wire _1975;
    wire _1974;
    wire _1973;
    wire _1972;
    wire _1970;
    wire _1971;
    wire _1968;
    wire _1969;
    wire _1966;
    wire _1967;
    wire _1964;
    wire _1965;
    wire _1961;
    wire _1962;
    wire _1963;
    wire _1958;
    wire _1959;
    wire _1960;
    wire _1954;
    wire _1955;
    wire _1956;
    wire _1957;
    wire _1950;
    wire _1951;
    wire _1952;
    wire _1953;
    wire _1946;
    wire _1945;
    wire _1947;
    wire _1944;
    wire _1948;
    wire [3:0] _1941;
    wire [3:0] _1940;
    wire [3:0] _1942;
    wire _1943;
    wire _1949;
    wire [15:0] _1979;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2295;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2605;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _26;
    wire [7:0] _2618;
    wire [7:0] _27;
    reg [7:0] _2617;
    wire [7:0] _2619;
    wire [7:0] _2620;
    wire [7:0] _2621;
    wire [15:0] _2622;
    wire [31:0] _2623;
    wire [63:0] _2624;
    wire [127:0] _2625;
    wire _2644;
    wire _2642;
    wire _2627;
    wire _2626;
    wire _2628;
    wire _2643;
    wire _2648;
    wire _2646;
    wire _2647;
    wire _2649;
    wire _2645;
    wire _2650;
    wire [1:0] _2659;
    wire [7:0] _2660;
    wire [7:0] _2657;
    wire [11:0] _32;
    wire [7:0] _2652;
    wire [7:0] _2651;
    wire [7:0] _2653;
    wire [7:0] _2658;
    wire [7:0] _2661;
    wire _2678;
    wire _2679;
    wire _2680;
    wire _2682;
    wire _34;
    reg _2677;
    wire [23:0] _2686;
    wire [7:0] _2713;
    wire [7:0] _42;
    reg [7:0] _2692;
    wire [2:0] _2766;
    wire [2:0] _2767;
    wire [2:0] _2736;
    wire [2:0] _2735;
    wire [2:0] _2737;
    wire [2:0] _2738;
    wire [2:0] _2768;
    wire [2:0] _2770;
    wire [2:0] _2772;
    wire [2:0] _45;
    reg [2:0] _2734;
    wire [7:0] _2833;
    wire [2:0] _2826;
    wire [2:0] _2796;
    wire [2:0] _2797;
    wire [2:0] _2827;
    wire [2:0] _2829;
    wire [2:0] _2831;
    wire [2:0] _46;
    reg [2:0] _2793;
    wire [7:0] _2832;
    wire [15:0] _2834;
    wire [7:0] _2862;
    wire [7:0] _2863;
    wire _2859;
    wire _2860;
    wire _2851;
    wire _2848;
    wire _2849;
    wire _2845;
    wire _2842;
    wire _2843;
    wire _2844;
    wire _2846;
    wire _2850;
    wire _2852;
    wire _2841;
    wire _2853;
    wire _2854;
    wire _2861;
    wire [7:0] _2864;
    wire [7:0] _2866;
    wire [7:0] _48;
    reg [7:0] _2857;
    wire [7:0] _2902;
    wire _2898;
    wire _2899;
    wire _2890;
    wire _2887;
    wire _2888;
    wire _2884;
    wire _2881;
    wire _2882;
    wire _2883;
    wire _2885;
    wire _2889;
    wire _2891;
    wire _2840;
    wire _2879;
    wire _2880;
    wire _2892;
    wire _2893;
    wire _2900;
    wire [7:0] _2903;
    wire [7:0] _2905;
    wire [7:0] _49;
    reg [7:0] _2896;
    wire [7:0] _2962;
    wire _2958;
    wire _2959;
    wire _2952;
    wire _2953;
    wire _2960;
    wire [7:0] _2963;
    wire [7:0] _2965;
    wire [7:0] _50;
    reg [7:0] _2956;
    wire [7:0] _2977;
    wire _2973;
    wire _2974;
    wire _2975;
    wire [7:0] _2978;
    wire [7:0] _2980;
    wire [7:0] _51;
    reg [7:0] _2971;
    wire [7:0] _2997;
    wire _2993;
    wire _2994;
    wire _2988;
    wire _2995;
    wire [7:0] _2998;
    wire _53;
    wire [7:0] _3000;
    wire [7:0] _54;
    reg [7:0] _2991;
    wire [39:0] _3001;
    wire [3:0] _3111;
    wire _3151;
    wire _3152;
    wire _3149;
    wire _3153;
    reg [7:0] _3143;
    wire [7:0] _3134;
    wire [7:0] _3135;
    wire [7:0] _3136;
    reg [7:0] _3139;
    wire [7:0] _3126;
    wire [7:0] _56;
    wire [7:0] _3127;
    reg [7:0] _3130;
    wire [7:0] _3140;
    wire [7:0] _3144;
    wire _3146;
    wire _3147;
    wire _3123;
    wire _3124;
    wire [1:0] _3120;
    wire _3121;
    wire _3125;
    wire _3117;
    wire [5:0] _3115;
    wire _3116;
    wire _3118;
    wire _3114;
    wire _3119;
    wire [3:0] f_trip_now;
    wire [3:0] _3155;
    wire [3:0] _3157;
    wire [3:0] _57;
    reg [3:0] trip_r;
    wire [31:0] _3193;
    wire [31:0] _3369;
    wire _3367;
    wire [31:0] _3370;
    wire _3359;
    wire [31:0] _3362;
    wire _3351;
    wire [31:0] _3354;
    wire _3343;
    wire [31:0] _3346;
    wire _3335;
    wire [31:0] _3338;
    wire _3327;
    wire [31:0] _3330;
    wire _3319;
    wire [31:0] _3322;
    wire _3311;
    wire [31:0] _3314;
    wire _3303;
    wire [31:0] _3306;
    wire _3295;
    wire [31:0] _3298;
    wire _3287;
    wire [31:0] _3290;
    wire _3279;
    wire [31:0] _3282;
    wire _3271;
    wire [31:0] _3274;
    wire _3263;
    wire [31:0] _3266;
    wire _3255;
    wire [31:0] _3258;
    wire _3247;
    wire [31:0] _3250;
    wire _3239;
    wire [31:0] _3242;
    wire _3231;
    wire [31:0] _3234;
    wire _3223;
    wire [31:0] _3226;
    wire _3215;
    wire [31:0] _3218;
    wire [7:0] _3207;
    wire [5:0] _3206;
    wire [1:0] _3204;
    wire [1:0] _3205;
    wire [19:0] _3208;
    wire [31:0] _3210;
    wire [31:0] _3211;
    wire [30:0] _3212;
    wire [31:0] _3214;
    wire [31:0] _3219;
    wire [30:0] _3220;
    wire [31:0] _3222;
    wire [31:0] _3227;
    wire [30:0] _3228;
    wire [31:0] _3230;
    wire [31:0] _3235;
    wire [30:0] _3236;
    wire [31:0] _3238;
    wire [31:0] _3243;
    wire [30:0] _3244;
    wire [31:0] _3246;
    wire [31:0] _3251;
    wire [30:0] _3252;
    wire [31:0] _3254;
    wire [31:0] _3259;
    wire [30:0] _3260;
    wire [31:0] _3262;
    wire [31:0] _3267;
    wire [30:0] _3268;
    wire [31:0] _3270;
    wire [31:0] _3275;
    wire [30:0] _3276;
    wire [31:0] _3278;
    wire [31:0] _3283;
    wire [30:0] _3284;
    wire [31:0] _3286;
    wire [31:0] _3291;
    wire [30:0] _3292;
    wire [31:0] _3294;
    wire [31:0] _3299;
    wire [30:0] _3300;
    wire [31:0] _3302;
    wire [31:0] _3307;
    wire [30:0] _3308;
    wire [31:0] _3310;
    wire [31:0] _3315;
    wire [30:0] _3316;
    wire [31:0] _3318;
    wire [31:0] _3323;
    wire [30:0] _3324;
    wire [31:0] _3326;
    wire [31:0] _3331;
    wire [30:0] _3332;
    wire [31:0] _3334;
    wire [31:0] _3339;
    wire [30:0] _3340;
    wire [31:0] _3342;
    wire [31:0] _3347;
    wire [30:0] _3348;
    wire [31:0] _3350;
    wire [31:0] _3355;
    wire [30:0] _3356;
    wire [31:0] _3358;
    wire [31:0] _3363;
    wire [30:0] _3364;
    wire [31:0] _3366;
    wire [31:0] _3371;
    wire _3191;
    wire [31:0] _3372;
    reg _3160;
    wire _3161;
    wire [31:0] _3374;
    wire [31:0] _59;
    reg [31:0] _3194;
    wire _3405;
    wire _3410;
    wire _3394;
    wire _3399;
    wire _3411;
    wire _3387;
    wire _3388;
    wire _3412;
    wire _3417;
    wire _3419;
    wire _61;
    reg _3415;
    wire _3420;
    wire _3436;
    wire _3441;
    wire _3443;
    wire _63;
    reg _3439;
    wire [1:0] _3444;
    wire [2:0] _3506;
    wire [2:0] _3508;
    wire [2:0] _68;
    reg [2:0] _3505;
    wire _3501;
    wire [2:0] _3491;
    wire [2:0] _3487;
    wire [2:0] _3488;
    wire [2:0] _3492;
    wire [2:0] _3483;
    wire [2:0] _3482;
    wire [2:0] _3484;
    wire [2:0] _3481;
    wire [2:0] _3485;
    wire [2:0] _3493;
    wire _3476;
    wire _3472;
    wire _3473;
    wire _3474;
    wire _3475;
    wire _3477;
    wire _3478;
    wire _3465;
    wire _3466;
    wire _3464;
    wire _3467;
    wire _3468;
    wire _3469;
    wire _3461;
    wire _3462;
    wire [1:0] _71;
    wire _3459;
    wire _3460;
    wire _3463;
    wire _3470;
    wire _72;
    reg f_tw_v;
    wire _3455;
    wire _3456;
    wire _73;
    reg _1749;
    wire _3452;
    wire _3451;
    wire _3453;
    wire _3449;
    wire _75;
    wire _77;
    wire _3448;
    wire _3450;
    wire _3454;
    wire _3457;
    wire _3446;
    wire _3445;
    wire _3447;
    wire _3458;
    wire _3471;
    wire _3479;
    wire [2:0] _3494;
    wire _3496;
    wire _3497;
    wire _3502;
    wire _3510;
    wire _79;
    wire _3512;
    wire _80;
    reg _3500;
    wire _2986;
    wire [7:0] _3514;
    wire [7:0] _3515;
    wire [7:0] _3517;
    wire [7:0] _82;
    reg [7:0] _1812;
    wire _3524;
    wire _3526;
    wire _84;
    wire _576;
    wire _577;
    wire [23:0] _569;
    wire [23:0] _3520;
    wire [23:0] _3519;
    wire [23:0] _3521;
    wire [23:0] _3522;
    wire [23:0] _85;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _570;
    wire _565;
    wire _571;
    wire _572;
    wire _578;
    wire _3527;
    wire _3529;
    wire _86;
    reg tr_full;
    wire [7:0] _88;
    wire [7:0] _560;
    wire _562;
    wire _563;
    wire _3531;
    wire _3533;
    wire _89;
    reg f_tr_first;
    wire _548;
    wire _543;
    wire _544;
    wire _549;
    wire _564;
    wire _2985;
    wire _2987;
    wire [7:0] _90;
    reg [7:0] _1741;
    wire [7:0] _1738;
    wire _2982;
    wire _2983;
    wire _3534;
    wire _3535;
    wire _91;
    reg _1733;
    wire _3536;
    wire _92;
    reg f_tr_on;
    wire _1729;
    wire _1728;
    wire _1730;
    wire _2981;
    wire _2984;
    wire _3537;
    wire _3542;
    wire _3544;
    wire _93;
    reg _3540;
    wire _2968;
    wire _3549;
    wire _3551;
    wire _95;
    reg _3547;
    wire _3552;
    wire f_pkt_drop1;
    wire _97;
    wire _3554;
    wire f_pkt_drop0;
    wire _98;
    wire _3561;
    wire _3559;
    wire _2950;
    wire _2943;
    wire _2951;
    wire _2877;
    wire _2873;
    wire _2878;
    wire _3556;
    wire _99;
    wire _3557;
    wire _3558;
    wire _3560;
    wire _3562;
    wire _3567;
    wire _3569;
    wire _100;
    reg _3565;
    wire _3573;
    wire _3574;
    wire _3579;
    wire _104;
    wire _3581;
    wire _3583;
    wire _105;
    reg _3577;
    wire _3589;
    wire _3591;
    wire _3587;
    wire _3593;
    wire _3594;
    wire _3595;
    wire _3585;
    wire _3596;
    wire _3598;
    wire _106;
    reg _3572;
    wire _3613;
    wire [4:0] _108;
    wire [5:0] _3606;
    wire _3607;
    wire _3608;
    wire _110;
    wire _3609;
    wire [4:0] _3601;
    wire [4:0] _3599;
    wire [4:0] _112;
    wire _3600;
    wire [4:0] _3602;
    wire [5:0] _3603;
    wire _3604;
    wire _3605;
    wire _3610;
    wire _3614;
    wire _3615;
    wire _3616;
    wire [31:0] _115;
    wire _3617;
    wire _3618;
    wire [31:0] _3620;
    wire _4141;
    wire _4142;
    wire [47:0] _4139;
    reg [47:0] _4143;
    wire _4135;
    wire _4136;
    reg [47:0] _4137;
    wire _4129;
    wire _4130;
    reg [47:0] _4131;
    wire [1:0] _4122;
    wire [1:0] _3627;
    wire [1:0] _3628;
    wire [1:0] _118;
    reg [1:0] _3625;
    wire _4123;
    wire _4124;
    wire [2:0] _4096;
    wire [28:0] _3636;
    wire [28:0] _3638;
    wire [28:0] _3639;
    wire [2:0] _3632;
    wire _3634;
    wire [28:0] _3640;
    wire [28:0] _119;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4093;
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
    wire [2:0] _120;
    reg [2:0] _3645;
    wire _4084;
    wire [2:0] _4086;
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
    wire [2:0] _121;
    reg [2:0] _3666;
    wire _4081;
    wire [2:0] _4083;
    wire [2:0] _4087;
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
    wire [2:0] _122;
    reg [2:0] _3687;
    wire _4077;
    wire [2:0] _4079;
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
    wire [2:0] _123;
    reg [2:0] _3708;
    wire _4074;
    wire [2:0] _4076;
    wire [2:0] _4080;
    wire [2:0] _4088;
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
    wire [2:0] _124;
    reg [2:0] _3729;
    wire _4069;
    wire [2:0] _4071;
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
    wire [2:0] _125;
    reg [2:0] _3750;
    wire _4066;
    wire [2:0] _4068;
    wire [2:0] _4072;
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
    wire [2:0] _126;
    reg [2:0] _3771;
    wire _4062;
    wire [2:0] _4064;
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
    wire [2:0] _127;
    reg [2:0] _3792;
    wire _4059;
    wire [2:0] _4061;
    wire [2:0] _4065;
    wire [2:0] _4073;
    wire [2:0] _4089;
    wire _4054;
    wire _4053;
    wire _4055;
    wire _4051;
    wire _4050;
    wire _4052;
    wire _4056;
    wire _4047;
    wire _4046;
    wire _4048;
    wire _4044;
    wire _4043;
    wire _4045;
    wire _4049;
    wire _4057;
    wire [2:0] _4090;
    wire [2:0] _3827;
    wire _3823;
    wire _3824;
    wire _3821;
    wire _3825;
    wire [2:0] _3828;
    wire _3818;
    wire _3819;
    wire _3817;
    wire _3820;
    wire [2:0] _3830;
    wire _3811;
    wire [2:0] _3816;
    wire _3810;
    wire [2:0] _3831;
    wire [2:0] _128;
    reg [2:0] _3814;
    wire _4032;
    wire _4031;
    wire _4033;
    wire [2:0] _4035;
    wire [2:0] _3849;
    wire _3845;
    wire _3846;
    wire _3843;
    wire _3847;
    wire [2:0] _3850;
    wire _3840;
    wire _3841;
    wire _3839;
    wire _3842;
    wire [2:0] _3852;
    wire _3833;
    wire [2:0] _3838;
    wire _3832;
    wire [2:0] _3853;
    wire [2:0] _129;
    reg [2:0] _3836;
    wire _4027;
    wire _4026;
    wire _4028;
    wire [2:0] _4030;
    wire _4036;
    wire [2:0] _4037;
    wire [2:0] _3871;
    wire _3867;
    wire _3868;
    wire _3865;
    wire _3869;
    wire [2:0] _3872;
    wire _3862;
    wire _3863;
    wire _3861;
    wire _3864;
    wire [2:0] _3874;
    wire _3855;
    wire [2:0] _3860;
    wire _3854;
    wire [2:0] _3875;
    wire [2:0] _130;
    reg [2:0] _3858;
    wire _4020;
    wire _4019;
    wire _4021;
    wire [2:0] _4023;
    wire [2:0] _3893;
    wire _3889;
    wire _3890;
    wire _3887;
    wire _3891;
    wire [2:0] _3894;
    wire _3884;
    wire _3885;
    wire _3883;
    wire _3886;
    wire [2:0] _3896;
    wire _3877;
    wire [2:0] _3882;
    wire _3876;
    wire [2:0] _3897;
    wire [2:0] _131;
    reg [2:0] _3880;
    wire _4015;
    wire _4014;
    wire _4016;
    wire [2:0] _4018;
    wire _4024;
    wire [2:0] _4025;
    wire _4038;
    wire [2:0] _4039;
    wire [2:0] _3915;
    wire _3911;
    wire _3912;
    wire _3909;
    wire _3913;
    wire [2:0] _3916;
    wire _3906;
    wire _3907;
    wire _3905;
    wire _3908;
    wire [2:0] _3918;
    wire _3899;
    wire [2:0] _3904;
    wire _3898;
    wire [2:0] _3919;
    wire [2:0] _132;
    reg [2:0] _3902;
    wire _4006;
    wire _4005;
    wire _4007;
    wire [2:0] _4009;
    wire [2:0] _3937;
    wire _3933;
    wire _3934;
    wire _3931;
    wire _3935;
    wire [2:0] _3938;
    wire _3928;
    wire _3929;
    wire _3927;
    wire _3930;
    wire [2:0] _3940;
    wire _3921;
    wire [2:0] _3926;
    wire _3920;
    wire [2:0] _3941;
    wire [2:0] _133;
    reg [2:0] _3924;
    wire _4001;
    wire _4000;
    wire _4002;
    wire [2:0] _4004;
    wire _4010;
    wire [2:0] _4011;
    wire [2:0] _3959;
    wire _3955;
    wire _3956;
    wire _3953;
    wire _3957;
    wire [2:0] _3960;
    wire _3950;
    wire _3951;
    wire _3949;
    wire _3952;
    wire [2:0] _3962;
    wire _3943;
    wire [2:0] _3948;
    wire _3942;
    wire [2:0] _3963;
    wire [2:0] _134;
    reg [2:0] _3946;
    wire _3994;
    wire _3993;
    wire _3995;
    wire [2:0] _3997;
    wire [2:0] _3981;
    wire _3977;
    wire _3978;
    wire _3975;
    wire _3979;
    wire [2:0] _3982;
    wire _3972;
    wire _3973;
    wire _3971;
    wire _3974;
    wire [2:0] _3984;
    wire _3965;
    wire [2:0] _3970;
    wire _3964;
    wire [2:0] _3985;
    wire [2:0] _135;
    reg [2:0] _3968;
    wire _3989;
    wire _3988;
    wire _3990;
    wire [2:0] _3992;
    wire _3998;
    wire [2:0] _3999;
    wire _4012;
    wire [2:0] _4013;
    wire _4040;
    wire [2:0] _4041;
    wire [2:0] _4042;
    wire [2:0] _4091;
    wire [2:0] _3986;
    wire _4092;
    wire [28:0] _4095;
    wire [31:0] _4097;
    wire [47:0] _4098;
    reg [47:0] _4101;
    wire [47:0] _136;
    reg [47:0] _4125;
    wire [1:0] _4118;
    wire [2:0] _4108;
    wire [2:0] _4106;
    wire [2:0] _4109;
    wire _2967;
    wire _3621;
    wire _3622;
    wire _4104;
    wire [2:0] _4110;
    reg [2:0] _4113;
    wire [2:0] _137;
    wire _3612;
    wire _4102;
    wire _139;
    wire _4103;
    wire [1:0] _4119;
    wire [1:0] _140;
    reg [1:0] _4116;
    reg [47:0] _4144;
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
    wire [4:0] _4242;
    wire _4243;
    wire _4244;
    reg [7:0] _4245;
    wire [4:0] _4236;
    wire _4237;
    wire _4238;
    reg [7:0] _4239;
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
    wire _4177;
    wire _4178;
    reg [7:0] _4179;
    wire [4:0] _4157;
    wire [4:0] _4158;
    wire [4:0] _4152;
    wire [4:0] _4153;
    wire [4:0] _4159;
    reg [4:0] _4162;
    wire [4:0] _143;
    wire _4171;
    wire _4172;
    reg [7:0] _4173;
    wire [4:0] _4166;
    wire [4:0] _4167;
    wire [4:0] _144;
    reg [4:0] _4156;
    reg [7:0] _4360;
    wire [31:0] _4361;
    wire [31:0] _4362;
    wire [31:0] _148;
    reg [31:0] ts_reg;
    wire [1:0] _3195;
    wire [1:0] _3197;
    reg [1:0] _3200;
    reg _3190;
    reg [1:0] _3203;
    reg _3164;
    wire _4363;
    wire _4364;
    wire _4365;
    wire [7:0] _4433;
    wire [7:0] _4434;
    wire [7:0] _4384;
    wire [7:0] _4382;
    wire [7:0] _4381;
    wire [7:0] _4380;
    wire [7:0] _4379;
    reg [7:0] _4383;
    wire [7:0] _4385;
    wire [7:0] _4386;
    wire [7:0] _4377;
    wire [7:0] _4378;
    wire [7:0] _4387;
    wire [7:0] _4427;
    wire [7:0] _4428;
    wire [7:0] _4430;
    wire [7:0] _4432;
    wire [7:0] _158;
    reg [7:0] f_poe;
    wire [7:0] _4435;
    wire [7:0] _161;
    wire [7:0] _6903;
    reg _3107;
    wire _3105;
    wire _3104;
    wire _3102;
    wire _3103;
    wire _3101;
    wire _3100;
    wire _3099;
    wire [2:0] _3098;
    reg _3106;
    wire _3097;
    wire _3108;
    reg _3095;
    wire _3093;
    wire _3092;
    wire _3090;
    wire _3091;
    wire _3089;
    wire _3088;
    wire _3087;
    wire [2:0] _3086;
    reg _3094;
    wire _3085;
    wire _3096;
    reg _3083;
    wire _3081;
    wire _3080;
    wire _3078;
    wire _3079;
    wire _3077;
    wire _3076;
    wire _3075;
    wire [2:0] _3074;
    reg _3082;
    wire _3073;
    wire _3084;
    reg _3071;
    wire _3069;
    wire _3068;
    wire _3066;
    wire _3067;
    wire _3065;
    wire _3064;
    wire _3063;
    wire [2:0] _3062;
    reg _3070;
    wire _3061;
    wire _3072;
    reg _3059;
    wire _3057;
    wire _3056;
    wire _3054;
    wire _3055;
    wire _3053;
    wire _3052;
    wire _3051;
    wire [2:0] _3050;
    reg _3058;
    wire _3049;
    wire _3060;
    reg _3047;
    wire _3045;
    wire _3044;
    wire _3042;
    wire _3043;
    wire _3041;
    wire _3040;
    wire _3039;
    wire [2:0] _3038;
    reg _3046;
    wire _3037;
    wire _3048;
    reg _3035;
    wire _3033;
    wire _3032;
    wire _3030;
    wire _3031;
    wire _3029;
    wire _3028;
    wire _3027;
    wire [2:0] _3026;
    reg _3034;
    wire _3025;
    wire _3036;
    wire _4454;
    wire _163;
    wire _4452;
    wire _4453;
    wire _4455;
    wire _4457;
    wire _164;
    reg _3021;
    wire _166;
    wire f_lane1_ck;
    wire _4476;
    wire _168;
    wire _4474;
    wire _4475;
    wire _4477;
    wire _4479;
    wire _169;
    reg _3017;
    wire _171;
    wire f_lane0_ck;
    reg _3023;
    wire _3013;
    wire _3012;
    wire _3010;
    wire _3011;
    wire _3009;
    wire _3008;
    wire [3:0] _6894;
    wire [7:0] _6896;
    wire [5:0] _6890;
    wire [7:0] _6892;
    wire [6:0] _6886;
    wire [7:0] _6888;
    wire _6885;
    wire [7:0] _6889;
    wire _6884;
    wire [7:0] _6893;
    wire _6883;
    wire [7:0] _6897;
    wire [7:0] _6898;
    wire [3:0] _4422;
    wire [7:0] _4424;
    wire [5:0] _4418;
    wire [7:0] _4420;
    wire [6:0] _4414;
    wire [7:0] _4416;
    wire [7:0] _4411;
    wire [7:0] _4410;
    reg [7:0] _4413;
    wire _4403;
    wire [7:0] _4417;
    wire _4402;
    wire [7:0] _4421;
    wire _4401;
    wire [7:0] _4425;
    wire _4388;
    wire f_a_tx_en;
    wire [7:0] _4426;
    wire [7:0] _6881;
    wire [7:0] _6877;
    wire [7:0] _6875;
    wire [7:0] _6874;
    wire [7:0] _6873;
    wire [7:0] _6872;
    reg [7:0] _6876;
    wire [7:0] _6878;
    wire [7:0] _6879;
    wire [7:0] _4375;
    wire [7:0] _4373;
    wire [7:0] _4372;
    wire [7:0] _4371;
    wire [7:0] _4370;
    reg [7:0] _4374;
    wire [7:0] f_a_mask;
    wire [7:0] _6870;
    wire [7:0] _6871;
    wire [7:0] _6880;
    wire [7:0] _6882;
    wire [7:0] _6899;
    wire _4367;
    wire f_drive;
    wire _4369;
    wire [7:0] _6900;
    wire _173;
    wire _175;
    wire _2672;
    wire _2673;
    wire [6:0] _2668;
    wire _2669;
    wire [6:0] _2666;
    wire _2667;
    wire _2670;
    wire [31:0] _177;
    wire [31:0] _6863;
    wire [31:0] _4591;
    wire [30:0] _4589;
    wire [31:0] _4590;
    wire [31:0] _4592;
    wire [30:0] _4586;
    wire [31:0] _4587;
    wire [30:0] _4579;
    wire [31:0] _4580;
    wire [31:0] _4582;
    wire [30:0] _4576;
    wire [31:0] _4577;
    wire [30:0] _4569;
    wire [31:0] _4570;
    wire [31:0] _4572;
    wire [30:0] _4566;
    wire [31:0] _4567;
    wire [30:0] _4559;
    wire [31:0] _4560;
    wire [31:0] _4562;
    wire [30:0] _4556;
    wire [31:0] _4557;
    wire [30:0] _4549;
    wire [31:0] _4550;
    wire [31:0] _4552;
    wire [30:0] _4546;
    wire [31:0] _4547;
    wire [30:0] _4539;
    wire [31:0] _4540;
    wire [31:0] _4542;
    wire [30:0] _4536;
    wire [31:0] _4537;
    wire [30:0] _4529;
    wire [31:0] _4530;
    wire [31:0] _4532;
    wire [30:0] _4526;
    wire [31:0] _4527;
    wire [30:0] _4519;
    wire [31:0] _4520;
    wire [31:0] _4522;
    wire [30:0] _4516;
    wire [31:0] _4517;
    wire [7:0] _4510;
    wire [7:0] _4509;
    wire [7:0] _4508;
    wire [7:0] _4507;
    wire [7:0] _4506;
    wire [7:0] _4505;
    wire [7:0] _4504;
    wire [7:0] _4503;
    wire [7:0] _4502;
    wire [7:0] _4501;
    wire [7:0] _4500;
    wire [7:0] _4499;
    wire [7:0] _4498;
    wire [7:0] _4497;
    wire [7:0] _4496;
    wire [7:0] _4495;
    wire [3:0] _4493;
    wire [3:0] _4492;
    wire [3:0] _4494;
    reg [7:0] _4511;
    wire [31:0] _4512;
    wire _4489;
    wire _4490;
    wire [31:0] _4594;
    wire [31:0] _4487;
    wire [31:0] _4595;
    wire [31:0] _178;
    reg [31:0] _4485;
    wire [31:0] _4513;
    wire _4514;
    wire [31:0] _4523;
    wire _4524;
    wire [31:0] _4533;
    wire _4534;
    wire [31:0] _4543;
    wire _4544;
    wire [31:0] _4553;
    wire _4554;
    wire [31:0] _4563;
    wire _4564;
    wire [31:0] _4573;
    wire _4574;
    wire [31:0] _4583;
    wire _4584;
    wire [31:0] _4593;
    wire [31:0] _6864;
    wire f_sw_match;
    wire _6866;
    wire _6868;
    wire _6857;
    wire _6858;
    wire _6860;
    wire _6862;
    wire [12:0] _4598;
    wire [12:0] _4599;
    wire [12:0] _4597;
    wire [12:0] _4600;
    wire [12:0] _179;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6853;
    wire _181;
    wire _6847;
    wire _6848;
    wire _6849;
    wire _6850;
    wire _6855;
    wire _4481;
    wire [1:0] _6839;
    wire [1:0] _6835;
    wire _6826;
    wire [1:0] _6828;
    wire _6825;
    wire [1:0] _6830;
    wire _6824;
    wire [1:0] _6832;
    wire [1:0] _6833;
    wire [7:0] _1722;
    wire _1724;
    wire _1715;
    wire [15:0] _1710;
    wire _1711;
    wire _1712;
    wire _1709;
    wire _1713;
    wire _1716;
    wire [3:0] _1706;
    wire _1708;
    wire _1717;
    wire _1704;
    wire _1700;
    wire _1701;
    wire _1698;
    wire _1702;
    wire _1705;
    wire _1696;
    wire [15:0] _1691;
    wire _1692;
    wire _1689;
    wire _1693;
    wire _1687;
    wire _1694;
    wire _1697;
    wire [1:0] _1686;
    reg _1718;
    wire _1685;
    wire _1719;
    wire _1678;
    wire _1677;
    wire _1679;
    wire _1680;
    wire _1681;
    wire [3:0] _1675;
    reg _1682;
    wire _1683;
    wire [15:0] _1670;
    wire _1672;
    wire [16:0] _1665;
    wire [15:0] _1660;
    wire [15:0] _1659;
    wire _1657;
    wire _1658;
    wire [15:0] _1661;
    wire [16:0] _1662;
    wire [16:0] _1663;
    reg [16:0] _1666;
    wire _1667;
    wire _1668;
    wire [15:0] _1652;
    wire _1654;
    wire [13:0] _1644;
    wire [16:0] _1645;
    wire [15:0] _1641;
    wire [15:0] _1640;
    wire _1638;
    wire _1639;
    wire [15:0] _1642;
    wire [16:0] _1643;
    wire [16:0] _1646;
    reg [16:0] _1649;
    wire [16:0] _1636;
    wire _1650;
    wire _1651;
    wire _1655;
    wire _1669;
    wire [1:0] _1578;
    reg [15:0] _1633;
    wire _1635;
    wire _1673;
    wire [7:0] _1627;
    wire _1629;
    wire _1630;
    wire _1626;
    wire _1631;
    wire [7:0] _1620;
    wire [7:0] _1618;
    wire [7:0] _1619;
    wire [7:0] _1621;
    wire _1623;
    wire _1624;
    wire _1632;
    wire _1674;
    wire _1684;
    wire _1720;
    wire _1721;
    wire _1725;
    wire f_fire3;
    wire [7:0] _1171;
    wire _1173;
    wire _1159;
    wire _1155;
    wire _1156;
    wire _1153;
    wire _1157;
    wire _1160;
    wire [3:0] _1150;
    wire _1152;
    wire _1161;
    wire _1145;
    wire _1141;
    wire _1142;
    wire _1139;
    wire _1143;
    wire _1146;
    wire _1137;
    wire [15:0] _1132;
    wire _1133;
    wire _1127;
    wire _1134;
    wire _1125;
    wire _1135;
    wire _1138;
    wire [1:0] _1124;
    reg _1162;
    wire _1123;
    wire _1163;
    wire _994;
    wire _993;
    wire _995;
    wire _999;
    wire _1000;
    wire [3:0] _991;
    reg _1115;
    wire _1116;
    wire [15:0] _986;
    wire _988;
    wire [15:0] _976;
    wire [15:0] _975;
    wire _973;
    wire _974;
    wire [15:0] _977;
    wire [16:0] _978;
    wire [16:0] _979;
    reg [16:0] _982;
    wire _983;
    wire _984;
    wire [15:0] _968;
    wire _970;
    wire [16:0] _961;
    wire [15:0] _651;
    wire [15:0] _650;
    wire _648;
    wire _649;
    wire [15:0] _652;
    wire [16:0] _653;
    wire [16:0] _962;
    reg [16:0] _965;
    wire [16:0] _641;
    wire _966;
    wire _967;
    wire _971;
    wire _985;
    wire [1:0] _627;
    reg [15:0] _637;
    wire _639;
    wire _989;
    wire [7:0] _621;
    wire _623;
    wire _624;
    wire _611;
    wire _625;
    wire [7:0] _604;
    wire [7:0] _602;
    wire [7:0] _603;
    wire [7:0] _605;
    wire _607;
    wire [127:0] _588;
    wire [2:0] _6809;
    wire [5:0] _1736;
    wire [5:0] _183;
    wire [5:0] _4617;
    wire [5:0] _185;
    wire [5:0] _4604;
    wire [5:0] _186;
    reg [5:0] _4603;
    wire _4607;
    wire [5:0] _4608;
    wire [5:0] _4609;
    wire [5:0] _4618;
    wire _4605;
    wire [5:0] _4619;
    wire [5:0] _4620;
    wire [5:0] _187;
    reg [5:0] _1737;
    wire [5:0] _4613;
    wire [5:0] _4612;
    wire [5:0] _4611;
    wire [5:0] _4610;
    reg [5:0] _4614;
    wire _4615;
    wire _4616;
    wire [2:0] _6805;
    wire _6800;
    wire [2:0] _6802;
    wire [7:0] _3181;
    wire _3183;
    wire _3184;
    wire _3179;
    wire _3180;
    wire f_unexp_now;
    wire _4624;
    wire _4625;
    wire _4627;
    wire _4628;
    wire _4623;
    wire _4621;
    wire _4629;
    wire _188;
    reg _3176;
    wire _3177;
    wire [15:0] _6794;
    wire _6790;
    wire [14:0] _6789;
    wire [15:0] _6791;
    wire [15:0] _6786;
    wire [15:0] _6787;
    wire _6783;
    wire _6784;
    wire _6785;
    wire [15:0] _6788;
    wire _6780;
    wire _6781;
    wire [15:0] _6792;
    wire [2:0] _6646;
    wire [2:0] _6644;
    wire [2:0] _6643;
    wire [2:0] _6642;
    wire [2:0] _6641;
    wire [7:0] _1517;
    wire _1519;
    wire _1510;
    wire _1506;
    wire _1507;
    wire _1504;
    wire _1508;
    wire _1511;
    wire [3:0] _1501;
    wire _1503;
    wire _1512;
    wire _1499;
    wire _1495;
    wire _1496;
    wire _1493;
    wire _1497;
    wire _1500;
    wire _1491;
    wire [15:0] _1486;
    wire _1487;
    wire _1481;
    wire _1488;
    wire _1479;
    wire _1489;
    wire _1492;
    wire [1:0] _1478;
    reg _1513;
    wire _1477;
    wire _1514;
    wire _1470;
    wire _1469;
    wire _1471;
    wire _1472;
    wire _1473;
    wire [3:0] _1467;
    reg _1474;
    wire _1475;
    wire [15:0] _1462;
    wire _1464;
    wire [15:0] _1452;
    wire [15:0] _1451;
    wire _1449;
    wire _1450;
    wire [15:0] _1453;
    wire [16:0] _1454;
    wire [16:0] _1455;
    reg [16:0] _1458;
    wire _1459;
    wire _1460;
    wire [15:0] _1444;
    wire _1446;
    wire [16:0] _1437;
    wire [15:0] _1389;
    wire [15:0] _1388;
    wire _1386;
    wire _1387;
    wire [15:0] _1390;
    wire [16:0] _1391;
    wire [16:0] _1438;
    reg [16:0] _1441;
    wire [16:0] _1384;
    wire _1442;
    wire _1443;
    wire _1447;
    wire _1461;
    wire [1:0] _1380;
    reg [15:0] _1381;
    wire _1383;
    wire _1465;
    wire [7:0] _1374;
    wire _1376;
    wire _1377;
    wire _1373;
    wire _1378;
    wire [7:0] _1367;
    wire [7:0] _1365;
    wire [7:0] _1366;
    wire [7:0] _1368;
    wire _1370;
    wire _1371;
    wire _1379;
    wire _1466;
    wire _1476;
    wire _1515;
    wire _1516;
    wire _1520;
    wire f_fire2;
    wire [1:0] _1524;
    wire [1:0] f_policy;
    wire _1205;
    wire f_valid3;
    wire [7:0] _1195;
    wire f_valid2;
    wire [7:0] _1189;
    wire [7:0] _1183;
    wire [7:0] _1177;
    wire [7:0] _1178;
    wire [7:0] _1184;
    wire [7:0] _1190;
    wire [7:0] f_relevant;
    wire [7:0] _1197;
    wire _1199;
    wire _1200;
    wire f_amb_now;
    wire _1202;
    wire _1206;
    wire [7:0] _1169;
    wire [7:0] _4634;
    wire [7:0] _4635;
    wire _4631;
    wire [7:0] _4633;
    wire _4630;
    wire [7:0] _4636;
    wire [7:0] _4638;
    wire [7:0] _189;
    reg [7:0] _1168;
    wire [7:0] f_multi_eff;
    wire [7:0] _1360;
    wire _1362;
    wire _1353;
    wire _1349;
    wire _1350;
    wire _1347;
    wire _1351;
    wire _1354;
    wire [15:0] _1147;
    wire _4643;
    wire _4642;
    wire _4644;
    wire _4641;
    wire _4645;
    wire _4640;
    wire _4646;
    wire [14:0] _4639;
    wire [15:0] _4647;
    wire [15:0] _190;
    reg [15:0] _1149;
    wire [3:0] _1344;
    wire _1346;
    wire _1355;
    wire _1342;
    wire _1338;
    wire _1339;
    wire _1336;
    wire _1340;
    wire _1343;
    wire _1334;
    wire [15:0] _1329;
    wire _1330;
    wire _1324;
    wire _1331;
    wire _1322;
    wire _1332;
    wire _1335;
    wire [1:0] _1321;
    reg _1356;
    wire [1:0] _192;
    wire [1:0] _4648;
    wire [1:0] _193;
    reg [1:0] _1120;
    wire _1122;
    wire _1320;
    wire _1357;
    wire [7:0] _195;
    wire [7:0] _1110;
    wire [7:0] _1111;
    wire _1113;
    wire _4652;
    wire _4650;
    wire _4653;
    wire _4655;
    wire _4657;
    wire _196;
    reg _1109;
    wire f_flag15;
    wire [7:0] _5155;
    wire _5156;
    wire [7:0] _5121;
    wire [7:0] _5122;
    wire [15:0] _5123;
    wire [15:0] _5117;
    wire [14:0] _5115;
    wire [15:0] _5116;
    wire [15:0] _5118;
    wire [14:0] _5112;
    wire [15:0] _5113;
    wire [14:0] _5105;
    wire [15:0] _5106;
    wire [15:0] _5108;
    wire [14:0] _5102;
    wire [15:0] _5103;
    wire [14:0] _5095;
    wire [15:0] _5096;
    wire [15:0] _5098;
    wire [14:0] _5092;
    wire [15:0] _5093;
    wire [14:0] _5085;
    wire [15:0] _5086;
    wire [15:0] _5088;
    wire [14:0] _5082;
    wire [15:0] _5083;
    wire [14:0] _5075;
    wire [15:0] _5076;
    wire [15:0] _5078;
    wire [14:0] _5072;
    wire [15:0] _5073;
    wire [14:0] _5065;
    wire [15:0] _5066;
    wire [15:0] _5068;
    wire [14:0] _5062;
    wire [15:0] _5063;
    wire [14:0] _5055;
    wire [15:0] _5056;
    wire [15:0] _5058;
    wire [14:0] _5052;
    wire [15:0] _5053;
    wire [14:0] _5045;
    wire [15:0] _5046;
    wire [15:0] _5048;
    wire [14:0] _5042;
    wire [15:0] _5043;
    wire [15:0] _5038;
    wire [15:0] _5039;
    wire _5040;
    wire [15:0] _5049;
    wire _5050;
    wire [15:0] _5059;
    wire _5060;
    wire [15:0] _5069;
    wire _5070;
    wire [15:0] _5079;
    wire _5080;
    wire [15:0] _5089;
    wire _5090;
    wire [15:0] _5099;
    wire _5100;
    wire [15:0] _5109;
    wire _5110;
    wire [15:0] _5119;
    wire [7:0] _5033;
    wire [6:0] _5030;
    wire [7:0] _5032;
    wire [7:0] _5034;
    wire [6:0] _5027;
    wire [7:0] _5029;
    wire [6:0] _5020;
    wire [7:0] _5022;
    wire [7:0] _5024;
    wire [6:0] _5017;
    wire [7:0] _5019;
    wire [6:0] _5010;
    wire [7:0] _5012;
    wire [7:0] _5014;
    wire [6:0] _5007;
    wire [7:0] _5009;
    wire [6:0] _5000;
    wire [7:0] _5002;
    wire [7:0] _5004;
    wire [6:0] _4997;
    wire [7:0] _4999;
    wire [6:0] _4990;
    wire [7:0] _4992;
    wire [7:0] _4994;
    wire [6:0] _4987;
    wire [7:0] _4989;
    wire [6:0] _4980;
    wire [7:0] _4982;
    wire [7:0] _4984;
    wire [6:0] _4977;
    wire [7:0] _4979;
    wire [6:0] _4970;
    wire [7:0] _4972;
    wire [7:0] _4974;
    wire [6:0] _4967;
    wire [7:0] _4969;
    wire [6:0] _4960;
    wire [7:0] _4962;
    wire [7:0] _4964;
    wire [6:0] _4957;
    wire [7:0] _4959;
    reg [7:0] _4953;
    wire _4679;
    wire [7:0] _4954;
    wire [7:0] _4678;
    wire [7:0] _4955;
    wire _4956;
    wire [7:0] _4965;
    wire _4966;
    wire [7:0] _4975;
    wire _4976;
    wire [7:0] _4985;
    wire _4986;
    wire [7:0] _4995;
    wire _4996;
    wire [7:0] _5005;
    wire _5006;
    wire [7:0] _5015;
    wire _5016;
    wire [7:0] _5025;
    wire _5026;
    wire [7:0] _5035;
    wire [15:0] _5036;
    wire _4672;
    wire [15:0] _4675;
    wire _5127;
    wire [15:0] _5129;
    wire [15:0] _5125;
    wire [15:0] _5130;
    wire [15:0] _197;
    reg [15:0] _2685;
    wire _5146;
    wire _5142;
    wire _5140;
    wire _5141;
    wire _5143;
    wire _5138;
    wire _5144;
    wire _5148;
    wire _5150;
    wire _198;
    reg _4670;
    wire [15:0] _4676;
    reg [15:0] _5124;
    wire _5154;
    wire _5152;
    wire _5157;
    wire _4663;
    reg _4666;
    wire _4662;
    wire _4667;
    wire _5158;
    wire [1:0] _4658;
    wire _4660;
    wire _4661;
    wire _5160;
    wire _199;
    reg _1105;
    wire _5174;
    wire _5175;
    wire _5176;
    wire _5177;
    wire _5179;
    wire _5181;
    wire _200;
    reg _1102;
    wire [2:0] _202;
    wire [1:0] _1096;
    wire _1098;
    wire _1099;
    wire _1106;
    wire [7:0] _5182;
    wire [7:0] _5184;
    wire [7:0] _203;
    reg [7:0] f_prev_rx;
    wire [7:0] _1090;
    wire [7:0] _1091;
    wire [7:0] _1092;
    wire _1094;
    wire [31:0] _5229;
    wire _5230;
    wire [15:0] _5224;
    wire [15:0] _5225;
    wire [15:0] _5226;
    wire _5228;
    wire _5231;
    wire _5199;
    wire _5200;
    wire _5202;
    wire _5203;
    wire _5204;
    wire _5205;
    wire _5207;
    wire _204;
    reg g_crc_bad;
    wire _5201;
    wire _5218;
    wire [5:0] _5216;
    wire _5217;
    wire _5219;
    wire _5220;
    wire _5221;
    wire _5222;
    wire _5223;
    wire _5211;
    wire _5209;
    wire _5208;
    wire _5210;
    wire _5212;
    wire _205;
    reg g_resid_chk;
    wire _5232;
    wire _5234;
    wire _5236;
    wire _206;
    reg _1086;
    wire f_flag13;
    wire _5240;
    wire _5238;
    wire _5241;
    wire _5243;
    wire _5245;
    wire _207;
    reg _1078;
    wire _5259;
    wire _5260;
    wire _5261;
    wire _5262;
    wire _5264;
    wire _5266;
    wire _208;
    reg _1075;
    wire _5312;
    wire [15:0] _5306;
    wire [15:0] _5307;
    wire [15:0] _5308;
    wire _5310;
    wire _5313;
    wire _5281;
    wire _5282;
    wire _5284;
    wire _5285;
    wire _5286;
    wire _5287;
    wire _5289;
    wire _209;
    reg g_crc_bad_0;
    wire _5283;
    wire _5300;
    wire _5299;
    wire _5301;
    wire _5302;
    wire _5303;
    wire _5304;
    wire _5305;
    wire _5293;
    wire _5291;
    wire _5290;
    wire _5292;
    wire _5294;
    wire _210;
    reg g_resid_chk_0;
    wire _5314;
    wire _5316;
    wire _5318;
    wire _211;
    reg _1072;
    wire [7:0] _213;
    wire [7:0] _1060;
    wire [7:0] _1061;
    wire [7:0] _215;
    wire [6:0] _1056;
    wire [7:0] _1057;
    wire _217;
    wire [7:0] _1058;
    wire [7:0] _1059;
    wire [7:0] _1062;
    wire f_match_a;
    wire _1052;
    wire _1050;
    wire _1048;
    wire _1046;
    wire _1044;
    wire _1042;
    wire _1040;
    wire _5333;
    wire _5331;
    wire _5334;
    wire _5335;
    wire [7:0] _5382;
    wire [7:0] _5384;
    wire [7:0] _218;
    reg [7:0] _1038;
    wire _1039;
    wire _1041;
    wire _1043;
    wire _1045;
    wire _1047;
    wire _1049;
    wire _1051;
    wire _1053;
    wire _5325;
    wire _5324;
    wire _5326;
    wire _5321;
    wire _5320;
    wire _5322;
    wire _5327;
    wire _5328;
    wire _5329;
    wire _5386;
    wire _219;
    reg _1035;
    wire _1054;
    wire _1031;
    wire _1029;
    wire _1027;
    wire _1025;
    wire _1023;
    wire _1021;
    wire _1019;
    wire _1018;
    wire _1020;
    wire _1022;
    wire _1024;
    wire _1026;
    wire _1028;
    wire _1030;
    wire _1032;
    wire _221;
    wire f_flag6;
    wire [5:0] _5424;
    wire [5:0] _5422;
    wire [5:0] _5425;
    wire [5:0] _5418;
    wire [5:0] _5419;
    wire _5414;
    wire _5408;
    wire _5409;
    wire _5397;
    wire _5396;
    wire _5398;
    wire _5391;
    wire _5392;
    wire _5399;
    wire _5388;
    wire _5387;
    wire _5389;
    wire _5390;
    wire _5401;
    wire _222;
    reg _5395;
    wire _5410;
    wire _5407;
    wire _5411;
    wire _5404;
    wire _5405;
    wire _5133;
    wire _5131;
    wire _5132;
    wire _5134;
    reg _5137;
    wire _5402;
    wire _5403;
    wire _5406;
    wire _5412;
    wire _223;
    wire _5415;
    wire _5413;
    wire _5416;
    wire [5:0] _5427;
    reg [5:0] _5430;
    wire [5:0] f_rx_rc;
    wire _4146;
    wire _4163;
    wire _226;
    wire _4164;
    wire _4149;
    wire _4147;
    wire _5437;
    wire _5433;
    wire _5431;
    wire _5432;
    wire _5434;
    wire _5438;
    wire f_rx_push;
    wire _4148;
    wire _4150;
    wire _5420;
    wire [5:0] _5426;
    wire [5:0] _5439;
    reg [5:0] _5442;
    wire [5:0] f_rx_used;
    wire _1017;
    wire _1013;
    wire [6:0] _5462;
    wire [7:0] _5463;
    wire [3:0] _5458;
    wire [3:0] _5457;
    wire [7:0] _5459;
    wire [5:0] _5455;
    wire [7:0] _5456;
    wire [6:0] _5452;
    wire [7:0] _5453;
    wire [1:0] _4407;
    wire _4405;
    wire [1:0] _4408;
    reg [7:0] _5461;
    wire [7:0] _5464;
    wire _5450;
    wire _5449;
    wire _5448;
    wire _5447;
    wire _5446;
    wire _5445;
    wire _5444;
    wire _5443;
    wire [7:0] _5451;
    wire [7:0] _4950;
    reg [7:0] _5465;
    wire [7:0] _5466;
    wire [7:0] _229;
    reg [7:0] f_tx_sr;
    wire _1009;
    wire [7:0] _231;
    wire [7:0] _5477;
    wire [7:0] _233;
    wire _235;
    wire [7:0] _5478;
    wire [7:0] _5475;
    wire [1:0] _5472;
    wire [1:0] _5470;
    wire [1:0] _5469;
    wire [1:0] _5468;
    wire [1:0] _5467;
    reg [1:0] _5471;
    wire [1:0] _5473;
    reg [7:0] _5479;
    wire [7:0] _5480;
    wire [7:0] _236;
    reg [7:0] _1003;
    wire _1005;
    wire f_tx_head_mark;
    wire [5:0] _6625;
    wire [5:0] _6623;
    wire [5:0] _6626;
    wire _2839;
    wire _4752;
    wire _4749;
    wire _238;
    wire _4750;
    wire _2835;
    wire _2836;
    wire _2279;
    wire [2:0] _2273;
    wire _2268;
    wire g_tx_bit;
    wire _2269;
    wire _2270;
    wire _2271;
    wire [2:0] _2274;
    wire _2276;
    wire _2277;
    wire _2239;
    wire _2238;
    wire _2240;
    wire _2278;
    wire _2280;
    reg _2283;
    wire _2230;
    wire _2231;
    wire _2226;
    wire [5:0] _2217;
    wire _2218;
    wire _2219;
    wire [9:0] _2213;
    wire _2215;
    wire _2216;
    wire _2220;
    wire _2197;
    wire _6612;
    wire _6613;
    wire _6614;
    wire [1:0] _6617;
    wire _6605;
    wire _6606;
    wire _6607;
    wire _6608;
    wire [1:0] _6610;
    wire [2:0] _6591;
    wire [2:0] _6588;
    wire _6584;
    wire _6582;
    wire _6583;
    wire _6585;
    wire [2:0] _6589;
    wire _6580;
    wire [2:0] _6592;
    wire _6593;
    wire [2:0] _6574;
    wire _6570;
    wire _6568;
    wire _6569;
    wire _6571;
    wire [2:0] _6575;
    wire _6566;
    wire [2:0] _6577;
    wire _6578;
    wire _6594;
    wire _6595;
    wire _6596;
    wire _6562;
    wire _6560;
    wire _6563;
    wire [15:0] _6555;
    wire _6556;
    wire _6553;
    wire _6557;
    wire _6551;
    wire _6549;
    wire _6550;
    wire _6552;
    wire _6558;
    wire _6564;
    wire _6597;
    wire [1:0] _6599;
    wire [1:0] _6601;
    wire [1:0] _6545;
    wire _6539;
    wire [1:0] _6541;
    wire [1:0] _6543;
    wire [1:0] _6546;
    wire _5511;
    wire _5512;
    wire _239;
    reg _5483;
    wire _5524;
    wire _5522;
    wire _5523;
    reg _5525;
    wire _5526;
    wire _5527;
    wire _5519;
    wire _5516;
    wire _5513;
    wire _5514;
    wire _5517;
    wire _5518;
    wire _5520;
    wire _5528;
    wire _5530;
    wire _5532;
    wire _5534;
    wire _5536;
    wire _240;
    reg f_lane0_out;
    wire _2729;
    wire _2730;
    wire _2146;
    wire _2143;
    wire [13:0] _2134;
    wire [15:0] _2135;
    wire [14:0] _2131;
    wire [15:0] _2132;
    wire [15:0] _2136;
    wire [14:0] _2128;
    wire [15:0] _2129;
    wire _2126;
    wire [15:0] _2137;
    reg [15:0] _2140;
    wire _2141;
    wire _2125;
    wire _2142;
    wire _2144;
    wire _2147;
    wire _6527;
    wire _6525;
    wire _6523;
    wire _6524;
    wire _6526;
    wire _6528;
    wire _6521;
    wire _6522;
    wire _6529;
    wire _6530;
    wire _2763;
    wire _2764;
    wire [2:0] _242;
    wire [2:0] _6512;
    wire [2:0] _6513;
    wire [2:0] _6508;
    wire _6504;
    wire _6502;
    wire _6503;
    wire _6505;
    wire [2:0] _6509;
    wire _6500;
    wire [2:0] _6514;
    wire [2:0] _6515;
    wire [2:0] _6494;
    wire [2:0] _6495;
    wire [2:0] _6490;
    wire _5539;
    wire _5537;
    wire _5538;
    wire _5540;
    wire _5542;
    wire _243;
    reg g_last;
    wire _2761;
    wire _2758;
    wire _2762;
    wire _5507;
    wire _5506;
    wire _5505;
    wire _5504;
    wire _5503;
    wire _5502;
    wire _5501;
    wire _5497;
    wire _5496;
    wire _5495;
    wire _5494;
    wire _5493;
    wire _5492;
    wire _5491;
    wire _5490;
    wire [7:0] _5498;
    wire [7:0] _5499;
    wire _5500;
    reg _5508;
    wire _245;
    wire [31:0] _247;
    wire [30:0] _5578;
    wire [31:0] _5580;
    wire _5571;
    wire _5572;
    wire [31:0] _5574;
    wire [30:0] _5568;
    wire [31:0] _5570;
    wire [31:0] _5575;
    wire [5:0] _5564;
    wire _5565;
    wire _5566;
    wire [9:0] _5559;
    wire _5561;
    wire _5562;
    wire _5558;
    wire _5563;
    wire _5567;
    wire [31:0] _5576;
    wire [31:0] _5577;
    wire [31:0] _5581;
    wire [31:0] _5582;
    wire [31:0] _5583;
    wire [31:0] _249;
    wire _5549;
    wire _5550;
    wire [31:0] _5552;
    wire [30:0] _5546;
    wire [31:0] _5548;
    wire [31:0] _5553;
    wire [30:0] _5543;
    wire [31:0] _5545;
    wire [31:0] _5554;
    wire [31:0] _5555;
    wire [31:0] _5556;
    wire [31:0] _5557;
    wire [31:0] _5584;
    wire [31:0] _5585;
    wire [31:0] _5587;
    wire [31:0] _250;
    reg [31:0] g_crc;
    wire _5279;
    wire _5280;
    wire _5509;
    wire _5510;
    wire _6486;
    wire _6484;
    wire _6485;
    wire _6487;
    wire [2:0] _6491;
    wire _6482;
    wire [2:0] _6496;
    wire [2:0] _6497;
    wire _2179;
    wire _2178;
    wire _2177;
    wire _2176;
    wire _2175;
    wire _2174;
    wire _2173;
    wire _4450;
    wire _4443;
    wire _5588;
    wire _4436;
    wire _4437;
    wire _4438;
    wire _5590;
    wire _251;
    reg g_ck_slot;
    wire _6211;
    wire _6212;
    wire _6213;
    wire [1:0] _6216;
    wire _6204;
    wire _6205;
    wire _6206;
    wire _6207;
    wire [1:0] _6209;
    wire [2:0] _6190;
    wire [2:0] _6187;
    wire _6183;
    wire _6181;
    wire _6182;
    wire _6184;
    wire [2:0] _6188;
    wire _6179;
    wire [2:0] _6191;
    wire _6192;
    wire [2:0] _6173;
    wire _6169;
    wire _6167;
    wire _6168;
    wire _6170;
    wire [2:0] _6174;
    wire _6165;
    wire [2:0] _6176;
    wire _6177;
    wire _6193;
    wire _6194;
    wire _6195;
    wire _6161;
    wire _6159;
    wire _6162;
    wire [15:0] _6154;
    wire _6155;
    wire _6152;
    wire _6156;
    wire _6150;
    wire _6148;
    wire _6149;
    wire _6151;
    wire _6157;
    wire _6163;
    wire _6196;
    wire [1:0] _6198;
    wire [1:0] _6200;
    wire [1:0] _6144;
    wire _6138;
    wire [1:0] _6140;
    wire [1:0] _6142;
    wire [1:0] _6145;
    wire _5621;
    wire _5622;
    wire _252;
    reg _5593;
    wire _5634;
    wire _5632;
    wire _5633;
    reg _5635;
    wire _5636;
    wire _5637;
    wire _5629;
    wire _5626;
    wire _5623;
    wire _5624;
    wire _5627;
    wire _5628;
    wire _5630;
    wire _5638;
    wire _5640;
    wire _5642;
    wire _5644;
    wire _5646;
    wire _253;
    reg f_lane1_out;
    wire _2788;
    wire _2789;
    wire _2782;
    wire _2783;
    wire _2779;
    wire _255;
    wire _2776;
    wire _2777;
    wire _2778;
    wire _2780;
    wire _2784;
    wire _2785;
    wire _2790;
    wire [1:0] _6147;
    wire _2459;
    wire _2456;
    wire [13:0] _2447;
    wire [15:0] _2448;
    wire [14:0] _2444;
    wire [15:0] _2445;
    wire [15:0] _2449;
    wire [14:0] _2441;
    wire [15:0] _2442;
    wire _2439;
    wire [15:0] _2450;
    reg [15:0] _2453;
    wire _2454;
    wire _2438;
    wire _2455;
    wire _2457;
    wire _2460;
    wire _6130;
    wire _6128;
    wire _6126;
    wire _6127;
    wire _6129;
    wire _6131;
    wire _6124;
    wire _6125;
    wire _6132;
    wire _6133;
    wire _2822;
    wire _2823;
    wire [2:0] _257;
    wire [2:0] _6115;
    wire [2:0] _6116;
    wire [2:0] _6111;
    wire _6107;
    wire _6105;
    wire _6106;
    wire _6108;
    wire [2:0] _6112;
    wire _6103;
    wire [2:0] _6117;
    wire [2:0] _6118;
    wire [2:0] _6097;
    wire [2:0] _6098;
    wire [2:0] _6093;
    wire _5649;
    wire _5647;
    wire _5648;
    wire _5650;
    wire _5652;
    wire _258;
    reg g_last_0;
    wire _2820;
    wire _2817;
    wire _2821;
    wire _5617;
    wire _5616;
    wire _5615;
    wire _5614;
    wire _5613;
    wire _5612;
    wire _5611;
    wire _5607;
    wire _5606;
    wire _5605;
    wire _5604;
    wire _5603;
    wire _5602;
    wire _5601;
    wire [7:0] _5656;
    wire [7:0] _259;
    reg [7:0] _5655;
    wire [7:0] _260;
    wire _4944;
    wire _4945;
    wire [8:0] _4942;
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
    wire [4:0] _5658;
    wire [4:0] _5659;
    wire [4:0] _261;
    reg [4:0] _4756;
    wire _4758;
    wire _4759;
    wire [6:0] _5687;
    wire [7:0] _5688;
    wire [6:0] _5685;
    wire [7:0] _5686;
    wire _263;
    wire [7:0] _5689;
    wire [7:0] _5690;
    wire [7:0] _5691;
    wire [7:0] _5692;
    wire [7:0] _5693;
    wire [7:0] _2711;
    wire [7:0] _2710;
    wire [7:0] _2709;
    wire [7:0] _2708;
    wire [7:0] _2707;
    wire [7:0] _2706;
    wire [7:0] _2705;
    wire [7:0] _2704;
    wire [7:0] _2703;
    wire [7:0] _2702;
    wire [7:0] _2701;
    wire [7:0] _2700;
    wire [7:0] _2699;
    wire [7:0] _2698;
    wire [7:0] _2697;
    wire [7:0] _2696;
    wire [11:0] _1937;
    wire [11:0] _5660;
    wire [11:0] _5661;
    wire [11:0] _264;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _1938;
    wire [11:0] _1931;
    wire [11:0] _5662;
    wire [11:0] _5663;
    wire [11:0] _265;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _1932;
    wire _2613;
    wire [11:0] _267;
    wire [12:0] _2606;
    wire _2607;
    wire _2608;
    wire _269;
    wire _5664;
    wire _270;
    reg _2641;
    wire _5665;
    wire _5666;
    wire _271;
    reg _2689;
    wire _2632;
    wire _2633;
    wire _2629;
    wire _2630;
    wire _2631;
    wire _2634;
    wire f_pkt_gh;
    wire _5669;
    wire _5671;
    wire _5673;
    wire _272;
    reg f_pkt_host_v;
    wire _5674;
    wire _273;
    wire _2609;
    wire _2610;
    wire _2611;
    wire _275;
    wire _2612;
    wire _2614;
    wire [11:0] _5675;
    wire [11:0] _276;
    reg [11:0] _1927;
    wire [11:0] _1933;
    wire [11:0] _1939;
    wire [3:0] _5676;
    wire [3:0] _277;
    reg [3:0] _2695;
    reg [7:0] _2712;
    wire [7:0] _5680;
    wire [7:0] _278;
    reg [7:0] _5679;
    wire [7:0] _279;
    wire _5484;
    wire _5485;
    wire [7:0] _5486;
    wire [7:0] _5488;
    wire [7:0] _5489;
    wire [7:0] _5681;
    wire [7:0] _5682;
    wire [7:0] _5683;
    wire [7:0] _5684;
    wire [7:0] _5694;
    wire [7:0] _280;
    reg [7:0] g_byte;
    wire [7:0] _5702;
    wire [7:0] _5700;
    wire [7:0] _5703;
    wire [7:0] _281;
    reg [7:0] _5699;
    wire [7:0] _5783;
    wire [7:0] _5711;
    wire [7:0] _5709;
    wire [7:0] _5712;
    wire [7:0] _5713;
    wire [7:0] _282;
    reg [7:0] _5708;
    wire _4732;
    wire [7:0] _4734;
    wire _4730;
    wire [7:0] _4731;
    wire [7:0] _4735;
    wire [1:0] _4725;
    wire [7:0] _4727;
    wire [1:0] _4723;
    wire [7:0] _4724;
    wire [7:0] _4728;
    wire [2:0] _4718;
    wire [7:0] _4720;
    wire [2:0] _4716;
    wire [7:0] _4717;
    wire [7:0] _4721;
    wire [3:0] _4711;
    wire [7:0] _4713;
    wire [3:0] _4709;
    wire [7:0] _4710;
    wire [7:0] _4714;
    wire [4:0] _4704;
    wire [7:0] _4706;
    wire [4:0] _4702;
    wire [7:0] _4703;
    wire [7:0] _4707;
    wire [5:0] _4697;
    wire [7:0] _4699;
    wire [5:0] _4695;
    wire [7:0] _4696;
    wire [7:0] _4700;
    wire [6:0] _4690;
    wire [7:0] _4692;
    wire [6:0] _4688;
    wire [7:0] _4689;
    wire [7:0] _4693;
    wire _5717;
    wire _5719;
    wire _5715;
    wire _5721;
    wire _5722;
    wire _283;
    reg f_rx_msb;
    wire [7:0] _4686;
    wire [2:0] _4681;
    wire [2:0] _4682;
    reg [7:0] _4736;
    wire [3:0] _5740;
    wire [3:0] _5739;
    wire [7:0] _5741;
    wire [1:0] _5737;
    wire [5:0] _5736;
    wire [7:0] _5738;
    wire _5734;
    wire [6:0] _5733;
    wire [7:0] _5735;
    reg [7:0] _5742;
    wire [3:0] _5730;
    wire [3:0] _5729;
    wire [7:0] _5731;
    wire [5:0] _5727;
    wire [1:0] _5726;
    wire [7:0] _5728;
    wire [6:0] _5724;
    reg [7:0] _5380;
    wire [3:0] _5363;
    wire [7:0] _5364;
    wire [5:0] _5359;
    wire [7:0] _5360;
    wire [6:0] _5355;
    wire [7:0] _5356;
    wire _285;
    wire [1:0] _5350;
    wire [3:0] _5351;
    wire [7:0] _5352;
    wire [7:0] _5353;
    wire _5349;
    wire [7:0] _5357;
    wire _5348;
    wire [7:0] _5361;
    wire _5347;
    wire [7:0] _5365;
    wire [7:0] _5381;
    wire _5723;
    wire [7:0] _5725;
    reg [7:0] _5732;
    reg [7:0] _5743;
    wire [7:0] _5744;
    wire [7:0] _286;
    reg [7:0] f_rx_sr;
    wire [7:0] _4737;
    reg [7:0] f_eng_d;
    wire _5710;
    wire _5773;
    wire _5704;
    wire _5705;
    wire _5771;
    wire [3:0] _5761;
    wire [3:0] _5760;
    wire [1:0] _5373;
    wire [4:0] _288;
    wire [2:0] _5370;
    wire [2:0] _5346;
    wire _5371;
    wire [1:0] _5374;
    wire [4:0] _5344;
    wire [4:0] _5343;
    wire [4:0] _5342;
    wire [4:0] _5341;
    wire [4:0] _5340;
    wire [4:0] _5339;
    wire [4:0] _5338;
    wire [39:0] _290;
    wire [4:0] _5337;
    reg [4:0] _5345;
    wire [1:0] _5366;
    wire _5368;
    wire _5369;
    wire [1:0] _5375;
    reg [4:0] _5757;
    wire [4:0] _5752;
    wire [4:0] _5758;
    wire _5759;
    wire [3:0] _5762;
    wire _5748;
    wire [3:0] _5750;
    wire _5746;
    wire [3:0] _5763;
    wire _5745;
    wire [3:0] _5764;
    wire [3:0] _5765;
    wire [3:0] _291;
    reg [3:0] f_rx_n;
    wire _2936;
    wire _2937;
    wire [2:0] _2927;
    wire [2:0] _2926;
    wire [2:0] _2925;
    wire [2:0] _2924;
    reg [2:0] f_w_rx_pin;
    wire _2929;
    wire _2923;
    wire f_partial;
    wire _2931;
    wire _2938;
    wire [1:0] _2916;
    wire [1:0] _2915;
    wire [1:0] _2914;
    wire [1:0] _2913;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2921;
    wire _2922;
    wire _2939;
    reg f_eng_push;
    wire _2948;
    wire _2945;
    wire _2946;
    wire _2944;
    wire _2947;
    wire _2949;
    wire _5774;
    wire _293;
    reg _5768;
    wire _294;
    wire _5769;
    wire _295;
    wire _5776;
    wire _296;
    reg f_eng_wait;
    wire [7:0] _5782;
    wire _5701;
    wire _5780;
    wire _2870;
    wire _2871;
    wire _2872;
    wire _5695;
    wire _5696;
    wire _5778;
    wire _5781;
    wire _297;
    reg _2869;
    wire _2875;
    wire _2874;
    wire _2876;
    wire [7:0] _5784;
    wire [7:0] _5785;
    wire [7:0] _298;
    wire [7:0] _299;
    wire [8:0] _4745;
    wire [7:0] _301;
    wire _303;
    wire [8:0] _4744;
    wire [8:0] _4746;
    reg [8:0] _4760;
    wire [4:0] _5791;
    wire _5788;
    wire _3431;
    wire _3432;
    wire _3433;
    wire _3434;
    wire _3424;
    wire _3425;
    wire _3426;
    wire _3427;
    wire _3435;
    wire _3385;
    wire _3383;
    wire _3386;
    wire _5786;
    wire _5787;
    wire _304;
    wire _5789;
    wire [4:0] _5792;
    wire [4:0] _305;
    reg [4:0] _4743;
    reg [8:0] _4947;
    wire [7:0] _4948;
    wire _5594;
    wire _5595;
    wire [7:0] _5596;
    wire [7:0] _5598;
    wire [6:0] _5799;
    wire [7:0] _5800;
    wire [6:0] _5797;
    wire [7:0] _5798;
    wire [7:0] _5801;
    wire [7:0] _5802;
    wire [7:0] _5803;
    wire [7:0] _5804;
    wire [7:0] _5805;
    wire [7:0] _5793;
    wire [7:0] _5794;
    wire [7:0] _5795;
    wire [7:0] _5796;
    wire [7:0] _5806;
    wire [7:0] _306;
    reg [7:0] g_byte_0;
    wire [7:0] _5599;
    wire _5600;
    wire [7:0] _5608;
    wire _308;
    wire [7:0] _5609;
    wire _5610;
    reg _5618;
    wire _310;
    wire [31:0] _312;
    wire [30:0] _5842;
    wire [31:0] _5844;
    wire _5835;
    wire _5836;
    wire [31:0] _5838;
    wire [30:0] _5832;
    wire [31:0] _5834;
    wire [31:0] _5839;
    wire [5:0] _5828;
    wire _5829;
    wire _5830;
    wire [9:0] _5823;
    wire _5825;
    wire _5826;
    wire _5822;
    wire _5827;
    wire _5831;
    wire [31:0] _5840;
    wire [31:0] _5841;
    wire [31:0] _5845;
    wire [31:0] _5846;
    wire [31:0] _5847;
    wire [31:0] _314;
    wire _5813;
    wire _5814;
    wire [31:0] _5816;
    wire [30:0] _5810;
    wire [31:0] _5812;
    wire [31:0] _5817;
    wire [30:0] _5807;
    wire [31:0] _5809;
    wire [31:0] _5818;
    wire [31:0] _5819;
    wire [31:0] _5820;
    wire [31:0] _5821;
    wire [31:0] _5848;
    wire [31:0] _5849;
    wire [31:0] _5851;
    wire [31:0] _315;
    reg [31:0] g_crc_0;
    wire _5197;
    wire _5198;
    wire _5619;
    wire _5620;
    wire _6089;
    wire _6087;
    wire _6088;
    wire _6090;
    wire [2:0] _6094;
    wire _6085;
    wire [2:0] _6099;
    wire [2:0] _6100;
    wire _2489;
    wire _2488;
    wire _2487;
    wire _2486;
    wire _2485;
    wire _2484;
    wire _2483;
    wire _2482;
    wire [2:0] _317;
    reg f_samp1;
    wire _2479;
    wire _2480;
    reg _2476;
    wire _2477;
    wire _2469;
    wire _2468;
    wire _2467;
    wire _2466;
    wire _2465;
    wire _2464;
    wire _2463;
    wire _2462;
    wire [2:0] _319;
    reg _2470;
    reg _2473;
    wire _2478;
    wire _321;
    wire _2481;
    wire _2491;
    wire _2563;
    wire _2560;
    wire _2559;
    wire _2561;
    wire _2564;
    wire _2565;
    wire _2558;
    wire _2566;
    wire _2567;
    wire _2556;
    wire _6082;
    wire _1914;
    wire _1915;
    wire [12:0] _1909;
    wire [11:0] _323;
    wire [12:0] _1908;
    wire [12:0] f_pkt_addr1;
    wire _1911;
    wire _1912;
    wire [11:0] _325;
    wire [11:0] _5864;
    wire [11:0] _5865;
    wire [11:0] _5862;
    wire _5860;
    wire [11:0] _5863;
    wire _1918;
    wire _1922;
    wire f_pkt_wr1;
    wire _5853;
    wire _5855;
    wire _5857;
    wire _326;
    reg f_pkt_wv1;
    wire _2597;
    wire _2599;
    wire _2595;
    wire _2589;
    wire [2:0] _2583;
    wire _2578;
    wire g_tx_bit_0;
    wire _2579;
    wire _2580;
    wire _2581;
    wire [2:0] _2584;
    wire _2586;
    wire _2587;
    wire _2549;
    wire _2548;
    wire _2550;
    wire _2588;
    wire _2590;
    reg _2593;
    wire _2540;
    wire _2541;
    wire _2536;
    wire g_rx_push;
    wire _2542;
    reg g_push_r;
    wire _2594;
    wire f_pkt_push1;
    wire _2600;
    wire f_pkt_acc1;
    wire [11:0] _5866;
    wire [11:0] _5868;
    wire [11:0] _327;
    reg [11:0] _1906;
    wire _1907;
    wire _1913;
    wire _1916;
    wire _1902;
    wire _1897;
    wire _1892;
    wire _5876;
    wire _5878;
    wire _328;
    reg _1886;
    wire _1882;
    wire _1883;
    wire _1887;
    wire _1893;
    wire _1898;
    wire _1903;
    wire f_pkt_tx_req1;
    wire _1923;
    wire _1879;
    wire _1880;
    wire _1881;
    wire f_pkt_g1;
    wire _5879;
    wire _5881;
    wire _5883;
    wire _329;
    reg _1901;
    wire _6075;
    wire _330;
    wire _3408;
    wire _3406;
    wire _3407;
    wire _3409;
    wire _3429;
    wire [2:0] _5891;
    wire [5:0] _2527;
    wire _2528;
    wire _2529;
    wire [9:0] _2523;
    wire _2525;
    wire _2526;
    wire _2530;
    wire _2531;
    wire [2:0] _5892;
    wire [2:0] _5893;
    wire [2:0] _5894;
    wire [2:0] _5895;
    wire [2:0] _5885;
    wire [2:0] _5886;
    wire [2:0] _5887;
    wire [2:0] _5888;
    wire [2:0] _5889;
    wire [2:0] _5896;
    wire [2:0] _5898;
    wire [2:0] _331;
    reg [2:0] g_bitpos;
    wire _3403;
    wire [7:0] _5914;
    wire [7:0] _5915;
    wire [7:0] _332;
    reg [7:0] g_lim;
    wire [15:0] _2519;
    wire [15:0] _334;
    wire [3:0] _5906;
    wire [3:0] _336;
    wire _5907;
    wire [3:0] _5908;
    wire [7:0] _5910;
    wire [5:0] _338;
    wire [7:0] _5904;
    wire [7:0] _5911;
    wire [15:0] _5912;
    wire _5913;
    wire _5936;
    wire [5:0] _340;
    wire [5:0] _5922;
    wire _5923;
    wire [9:0] _5918;
    wire _5920;
    wire _5916;
    wire _342;
    wire _5917;
    wire _5921;
    wire _5924;
    wire _5926;
    wire _5927;
    wire _5928;
    wire _5929;
    wire _5930;
    wire _5932;
    wire _5934;
    wire _343;
    reg g_len_cap;
    wire _5937;
    wire _5939;
    wire _344;
    reg g_len_known;
    wire [15:0] _2520;
    wire [15:0] _6064;
    wire _2507;
    wire _2503;
    wire _2508;
    wire _2522;
    wire [15:0] _6065;
    wire [15:0] _6066;
    wire [15:0] _6067;
    wire [15:0] _6058;
    wire [15:0] _6059;
    wire [15:0] _6060;
    wire [5:0] _346;
    wire [5:0] _6049;
    wire _5191;
    wire _348;
    wire _6038;
    wire [15:0] _350;
    wire [15:0] _352;
    wire _5941;
    wire _5942;
    wire _5943;
    wire _5945;
    wire _353;
    reg g_prev;
    wire _2814;
    wire _5947;
    wire _5948;
    wire _354;
    reg _2810;
    wire _2806;
    wire _2410;
    wire [17:0] _2405;
    wire [18:0] _2401;
    wire [18:0] _2399;
    reg [18:0] _2402;
    wire _2403;
    wire _2404;
    wire [18:0] _2406;
    wire [17:0] _2397;
    wire _2395;
    wire _2396;
    wire [18:0] _2398;
    wire _2407;
    wire [17:0] _2392;
    wire _2387;
    wire _2386;
    wire _2388;
    wire [16:0] _2382;
    wire _2375;
    wire [1:0] _2376;
    wire [3:0] _2377;
    wire [7:0] _2378;
    wire [15:0] _2379;
    wire [16:0] _2380;
    wire [16:0] _2373;
    wire [16:0] _2381;
    wire _2366;
    wire _6017;
    wire _6014;
    wire _6015;
    wire _6016;
    wire _2433;
    wire _2434;
    wire [15:0] _2372;
    wire [15:0] _5999;
    wire [15:0] _6000;
    wire [15:0] _6001;
    wire [15:0] _6003;
    wire [15:0] _6004;
    wire [15:0] _6006;
    wire _5982;
    wire [16:0] _5974;
    reg [16:0] _5977;
    wire [16:0] _5969;
    wire [16:0] _5968;
    wire [16:0] _5970;
    reg [16:0] _5973;
    wire [7:0] _356;
    wire [8:0] _5986;
    wire [7:0] _5988;
    wire [7:0] _5989;
    wire [7:0] _5990;
    wire [7:0] _5992;
    wire [7:0] _357;
    reg [7:0] _5957;
    wire [8:0] _5985;
    wire [8:0] _5987;
    wire _5993;
    wire _5994;
    wire _5995;
    wire _5997;
    wire _358;
    reg g_extra;
    wire [16:0] _5978;
    wire [16:0] _5964;
    wire _5979;
    wire _2436;
    wire _2437;
    wire _5962;
    wire _2430;
    wire _2429;
    wire _2431;
    wire _5961;
    wire _5963;
    wire _5980;
    wire _2330;
    wire _2331;
    wire _2332;
    wire _5983;
    wire _5959;
    wire _5958;
    wire _5960;
    wire _5984;
    wire [15:0] _6008;
    wire _5953;
    wire _5950;
    wire _5949;
    wire _5951;
    wire _5952;
    wire _5954;
    wire [15:0] _6009;
    wire [15:0] _6011;
    wire [15:0] _359;
    reg [15:0] g_ph;
    wire _2432;
    wire _2360;
    wire _2359;
    wire _2358;
    wire _2357;
    wire _2356;
    wire _2355;
    wire _2354;
    wire _2353;
    reg _2361;
    reg _2364;
    wire _2365;
    wire _2384;
    wire _2385;
    wire _2435;
    wire [17:0] _2426;
    wire _2424;
    wire _2425;
    wire [18:0] _2427;
    wire [17:0] _2422;
    wire [14:0] _2413;
    wire [15:0] _2414;
    reg [15:0] _2417;
    wire [18:0] _2419;
    wire _2420;
    wire _2421;
    wire [18:0] _2423;
    wire _2428;
    wire _6012;
    wire _6013;
    wire _6018;
    wire _6019;
    wire _6021;
    wire _360;
    reg g_hoff;
    wire _2367;
    wire [16:0] _2383;
    wire [18:0] _2389;
    wire _2390;
    wire _2391;
    wire [18:0] _2393;
    wire [17:0] _2348;
    wire [18:0] _2341;
    wire [15:0] _362;
    wire [14:0] _2337;
    wire [18:0] _2339;
    wire [18:0] _2342;
    reg [18:0] _2345;
    wire _2346;
    wire _2347;
    wire [18:0] _2349;
    wire _2394;
    wire _2408;
    wire _1083;
    wire _2334;
    wire _2333;
    wire _2335;
    wire _2409;
    wire _2411;
    wire _5946;
    wire _6023;
    wire _6025;
    wire _6027;
    wire _363;
    reg _2804;
    wire _2800;
    wire _2801;
    wire _2805;
    wire _2807;
    wire _2811;
    wire _2799;
    wire _2815;
    wire [15:0] _6028;
    wire [15:0] _6029;
    wire [15:0] _6030;
    wire [15:0] _6032;
    wire [15:0] _364;
    reg [15:0] g_sr;
    wire [14:0] _5166;
    wire [15:0] _5167;
    wire [15:0] _5168;
    wire [15:0] _5169;
    wire _5171;
    wire _366;
    wire _5161;
    wire _5162;
    wire _5172;
    wire _6034;
    wire _6035;
    wire _6036;
    wire _6037;
    wire _6039;
    wire _367;
    reg g_hunt;
    wire _5189;
    wire _5188;
    wire _5190;
    wire _5192;
    wire _5193;
    wire [5:0] _6050;
    wire _2502;
    wire [5:0] _6051;
    wire [5:0] _6052;
    wire [5:0] _6043;
    wire [5:0] _6044;
    wire [5:0] _6045;
    wire [5:0] _6046;
    wire [5:0] _6047;
    wire [5:0] _6053;
    wire [5:0] _6054;
    wire [5:0] _6056;
    wire [5:0] _368;
    reg [5:0] g_left;
    wire _2574;
    wire _2575;
    wire _2569;
    wire _2576;
    wire [15:0] _6061;
    wire [15:0] _6062;
    wire [15:0] _6068;
    wire [15:0] _6070;
    wire [15:0] _369;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3400;
    wire _3401;
    wire _3404;
    wire _3428;
    wire _3430;
    wire _6071;
    wire _6072;
    wire _6073;
    wire _6077;
    wire _5859;
    wire _6079;
    wire _5872;
    wire _5870;
    wire _5873;
    wire _5874;
    wire _6081;
    wire _370;
    reg _1896;
    wire _6083;
    wire _371;
    wire _2551;
    wire _373;
    wire _2552;
    wire _1889;
    wire _2553;
    wire _2554;
    wire _2555;
    wire _2557;
    wire _2568;
    wire [2:0] _6101;
    wire [2:0] _6119;
    wire [2:0] _6121;
    wire [2:0] _374;
    reg [2:0] g_run;
    wire _2500;
    wire [1:0] _376;
    wire _2495;
    wire _2496;
    wire _2501;
    wire _2824;
    wire _6134;
    wire _6123;
    wire _6135;
    wire _6137;
    wire _377;
    reg g_slip;
    wire [1:0] _379;
    wire _2322;
    wire _2319;
    reg _2316;
    wire _2309;
    wire _2308;
    wire _2307;
    wire _2306;
    wire _2305;
    wire _2304;
    wire _2303;
    wire _2302;
    wire [2:0] _381;
    reg _2310;
    reg _2313;
    wire _2317;
    wire _2318;
    wire _2320;
    wire _2323;
    wire _2324;
    wire _2328;
    wire _2329;
    wire _2461;
    wire _2300;
    wire _2301;
    wire _2492;
    wire _2299;
    wire _2493;
    wire [1:0] _6201;
    wire _2547;
    wire [1:0] _6203;
    wire _6041;
    wire [1:0] _6210;
    wire _2539;
    wire [1:0] _6217;
    wire _2774;
    wire _2775;
    wire [1:0] _6219;
    wire [1:0] _382;
    reg [1:0] g_mode;
    wire _1891;
    wire _384;
    wire _4441;
    wire _386;
    wire _4439;
    wire _4440;
    wire _4442;
    wire _4444;
    wire _4448;
    wire _4449;
    wire f_strobe1;
    wire _4472;
    wire _4465;
    wire _6220;
    wire _4458;
    wire _4459;
    wire _4460;
    wire _6222;
    wire _387;
    reg g_ck_slot_0;
    wire _4463;
    wire _389;
    wire _4461;
    wire _4462;
    wire _4464;
    wire _4466;
    wire _4470;
    wire _4471;
    wire f_strobe0;
    wire _6223;
    wire _390;
    wire [6:0] _6237;
    wire [7:0] _6238;
    wire _392;
    wire _394;
    wire _6232;
    wire _6233;
    wire _6234;
    wire _6228;
    wire _6229;
    wire _6230;
    wire _6235;
    wire _6225;
    wire _6226;
    wire _6236;
    wire _395;
    wire [7:0] _6240;
    wire [7:0] _396;
    reg [7:0] f_strobes;
    wire _2172;
    wire [2:0] _398;
    reg f_samp0;
    wire _2166;
    wire _2167;
    reg _2163;
    wire _2164;
    wire _2156;
    wire _2155;
    wire _2154;
    wire _2153;
    wire _2152;
    wire _2151;
    wire _2150;
    wire _2149;
    wire [2:0] _400;
    reg _2157;
    reg _2160;
    wire _2165;
    wire _402;
    wire _2168;
    wire _2181;
    wire _2253;
    wire _2250;
    wire _2249;
    wire _2251;
    wire _2254;
    wire _2255;
    wire _2248;
    wire _2256;
    wire _2257;
    wire _2246;
    wire _6479;
    wire [6:0] _1863;
    wire _6244;
    wire [6:0] _404;
    wire _6242;
    wire _6245;
    wire [6:0] _6247;
    wire [6:0] _6248;
    wire [6:0] _405;
    reg [6:0] _1865;
    wire [12:0] _1867;
    wire _1868;
    wire _1869;
    wire [12:0] _1858;
    wire [11:0] _407;
    wire [12:0] _1857;
    wire [12:0] f_pkt_addr0;
    wire _1860;
    wire _1861;
    wire [11:0] _409;
    wire [11:0] _6262;
    wire [11:0] _6259;
    wire _6257;
    wire [11:0] _6260;
    wire _1872;
    wire _1876;
    wire f_pkt_wr0;
    wire _6250;
    wire _6252;
    wire _411;
    wire f_spec_we;
    wire _6254;
    wire _412;
    reg f_pkt_wv0;
    wire _2287;
    wire _2289;
    wire _2285;
    wire f_pkt_push0;
    wire _2290;
    wire f_pkt_acc0;
    wire [11:0] _6263;
    wire [11:0] _6265;
    wire [11:0] _413;
    reg [11:0] _1855;
    wire _1856;
    wire _1862;
    wire _1870;
    wire _1851;
    wire _1846;
    wire _1841;
    wire _6273;
    wire _6275;
    wire _414;
    reg _1835;
    wire _1831;
    wire _1832;
    wire _1836;
    wire _1842;
    wire _1847;
    wire _1852;
    wire f_pkt_tx_req0;
    wire _1877;
    wire _1823;
    wire _416;
    wire _1822;
    wire f_store_we;
    wire _1826;
    wire f_fetch_rd;
    wire _1828;
    wire _1829;
    wire _1830;
    wire f_pkt_g0;
    wire _6276;
    wire _6278;
    wire _6280;
    wire _417;
    reg _1850;
    wire _6472;
    wire _418;
    wire _3397;
    wire _3395;
    wire _3396;
    wire _3398;
    wire _3422;
    wire [2:0] _6288;
    wire [2:0] _6289;
    wire [2:0] _6290;
    wire [2:0] _6291;
    wire [2:0] _6292;
    wire [2:0] _6282;
    wire [2:0] _6283;
    wire [2:0] _6284;
    wire [2:0] _6285;
    wire [2:0] _6286;
    wire [2:0] _6293;
    wire [2:0] _6295;
    wire [2:0] _419;
    reg [2:0] g_bitpos_0;
    wire _3392;
    wire [7:0] _6311;
    wire [7:0] _6312;
    wire [7:0] _420;
    reg [7:0] g_lim_0;
    wire [15:0] _2209;
    wire [15:0] _422;
    wire [3:0] _6303;
    wire [3:0] _424;
    wire _6304;
    wire [3:0] _6305;
    wire [7:0] _6307;
    wire [5:0] _426;
    wire [7:0] _6301;
    wire [7:0] _6308;
    wire [15:0] _6309;
    wire _6310;
    wire _6333;
    wire [5:0] _428;
    wire [5:0] _6319;
    wire _6320;
    wire [9:0] _6315;
    wire _6317;
    wire _6313;
    wire _430;
    wire _6314;
    wire _6318;
    wire _6321;
    wire _6323;
    wire _6324;
    wire _6325;
    wire _6326;
    wire _6327;
    wire _6329;
    wire _6331;
    wire _431;
    reg g_len_cap_0;
    wire _6334;
    wire _6336;
    wire _432;
    reg g_len_known_0;
    wire [15:0] _2210;
    wire [15:0] _6461;
    wire [15:0] _6462;
    wire [15:0] _6463;
    wire [15:0] _6464;
    wire [15:0] _6455;
    wire [15:0] _6456;
    wire [15:0] _6457;
    wire [5:0] _434;
    wire [5:0] _6446;
    wire _5273;
    wire _436;
    wire _6435;
    wire [15:0] _438;
    wire [15:0] _440;
    wire _6338;
    wire _6339;
    wire _6340;
    wire _6342;
    wire _441;
    reg g_prev_0;
    wire _2755;
    wire _6344;
    wire _6345;
    wire _442;
    reg _2751;
    wire _2747;
    wire _2097;
    wire [17:0] _2092;
    wire [18:0] _2086;
    reg [18:0] _2089;
    wire _2090;
    wire _2091;
    wire [18:0] _2093;
    wire [17:0] _2084;
    wire _2082;
    wire _2083;
    wire [18:0] _2085;
    wire _2094;
    wire [17:0] _2079;
    wire _2074;
    wire _2073;
    wire _2075;
    wire [16:0] _2069;
    wire _2062;
    wire [1:0] _2063;
    wire [3:0] _2064;
    wire [7:0] _2065;
    wire [15:0] _2066;
    wire [16:0] _2067;
    wire [16:0] _2060;
    wire [16:0] _2068;
    wire _2053;
    wire _6414;
    wire _6411;
    wire _6412;
    wire _6413;
    wire _2120;
    wire _2121;
    wire [15:0] _2059;
    wire [15:0] _6396;
    wire [15:0] _6397;
    wire [15:0] _6398;
    wire [15:0] _6400;
    wire [15:0] _6401;
    wire [15:0] _6403;
    wire _6379;
    wire [16:0] _6371;
    reg [16:0] _6374;
    wire [16:0] _6365;
    wire [16:0] _6367;
    reg [16:0] _6370;
    wire [7:0] _444;
    wire [8:0] _6383;
    wire [7:0] _6385;
    wire [7:0] _6386;
    wire [7:0] _6387;
    wire [7:0] _6389;
    wire [7:0] _445;
    reg [7:0] _6354;
    wire [8:0] _6382;
    wire [8:0] _6384;
    wire _6390;
    wire _6391;
    wire _6392;
    wire _6394;
    wire _446;
    reg g_extra_0;
    wire [16:0] _6375;
    wire [16:0] _6361;
    wire _6376;
    wire _2123;
    wire _2124;
    wire _6359;
    wire _2117;
    wire _2116;
    wire _2118;
    wire _6358;
    wire _6360;
    wire _6377;
    wire _2014;
    wire _2015;
    wire _2016;
    wire _6380;
    wire _6356;
    wire _6355;
    wire _6357;
    wire _6381;
    wire [15:0] _6405;
    wire _6350;
    wire _6347;
    wire _6346;
    wire _6348;
    wire _6349;
    wire _6351;
    wire [15:0] _6406;
    wire [15:0] _6408;
    wire [15:0] _447;
    reg [15:0] g_ph_0;
    wire _2119;
    wire _2047;
    wire _2046;
    wire _2045;
    wire _2044;
    wire _2043;
    wire _2042;
    wire _2041;
    wire [7:0] _449;
    reg [7:0] _2039;
    wire _2040;
    reg _2048;
    reg _2051;
    wire _2052;
    wire _2071;
    wire _2072;
    wire _2122;
    wire [17:0] _2113;
    wire _2111;
    wire _2112;
    wire [18:0] _2114;
    wire [17:0] _2109;
    wire [14:0] _2100;
    wire [15:0] _2101;
    reg [15:0] _2104;
    wire [18:0] _2106;
    wire _2107;
    wire _2108;
    wire [18:0] _2110;
    wire _2115;
    wire _6409;
    wire _6410;
    wire _6415;
    wire _6416;
    wire _6418;
    wire _450;
    reg g_hoff_0;
    wire _2054;
    wire [16:0] _2070;
    wire [18:0] _2076;
    wire _2077;
    wire _2078;
    wire [18:0] _2080;
    wire [17:0] _2032;
    wire [18:0] _2025;
    wire [15:0] _452;
    wire [14:0] _2021;
    wire [18:0] _2023;
    wire [18:0] _2026;
    reg [18:0] _2029;
    wire _2030;
    wire _2031;
    wire [18:0] _2033;
    wire _2081;
    wire _2095;
    wire _1069;
    wire _2018;
    wire _2017;
    wire _2019;
    wire _2096;
    wire _2098;
    wire _6343;
    wire _6420;
    wire _6422;
    wire _6424;
    wire _453;
    reg _2745;
    wire _2741;
    wire _2742;
    wire _2746;
    wire _2748;
    wire _2752;
    wire _2740;
    wire _2756;
    wire [15:0] _6425;
    wire [15:0] _6426;
    wire [15:0] _6427;
    wire [15:0] _6429;
    wire [15:0] _454;
    reg [15:0] g_sr_0;
    wire [14:0] _5251;
    wire [15:0] _5252;
    wire [15:0] _5253;
    wire [15:0] _5254;
    wire _5256;
    wire _456;
    wire _5246;
    wire _5247;
    wire _5257;
    wire _6431;
    wire _6432;
    wire _6433;
    wire _6434;
    wire _6436;
    wire _457;
    reg g_hunt_0;
    wire _5271;
    wire _5270;
    wire _5272;
    wire _5274;
    wire _5275;
    wire [5:0] _6447;
    wire _2192;
    wire [5:0] _6448;
    wire [5:0] _6449;
    wire [5:0] _6440;
    wire [5:0] _6441;
    wire [5:0] _6442;
    wire [5:0] _6443;
    wire [5:0] _6444;
    wire [5:0] _6450;
    wire [5:0] _6451;
    wire [5:0] _6453;
    wire [5:0] _458;
    reg [5:0] g_left_0;
    wire _2264;
    wire _2265;
    wire _2259;
    wire _2266;
    wire [15:0] _6458;
    wire [15:0] _6459;
    wire [15:0] _6465;
    wire [15:0] _6467;
    wire [15:0] _459;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3389;
    wire _3390;
    wire _3393;
    wire _3421;
    wire _3423;
    wire _6468;
    wire _6469;
    wire _6470;
    wire _6474;
    wire _6256;
    wire _6476;
    wire _6269;
    wire _6267;
    wire _6270;
    wire _6271;
    wire _6478;
    wire _460;
    reg _1845;
    wire _6480;
    wire _461;
    wire _2241;
    wire _463;
    wire _2242;
    wire _1838;
    wire _2243;
    wire _2244;
    wire _2245;
    wire _2247;
    wire _2258;
    wire [2:0] _6498;
    wire [2:0] _6516;
    wire [2:0] _6518;
    wire [2:0] _464;
    reg [2:0] g_run_0;
    wire _2190;
    wire [1:0] _466;
    wire _2185;
    wire _2186;
    wire _2191;
    wire _2765;
    wire _6531;
    wire _6520;
    wire _6532;
    wire _6534;
    wire _467;
    reg g_slip_0;
    wire _2006;
    wire _2003;
    reg _2000;
    wire _1993;
    wire _1992;
    wire _1991;
    wire _1990;
    wire _1989;
    wire _1988;
    wire _1987;
    wire _1986;
    wire [2:0] _469;
    reg _1994;
    reg _1997;
    wire _2001;
    wire _2002;
    wire _2004;
    wire _2007;
    wire _2008;
    wire _2012;
    wire _2013;
    wire _2148;
    wire _471;
    wire _1984;
    wire _1985;
    wire _2182;
    wire [1:0] _473;
    wire _2723;
    wire _2724;
    wire _475;
    wire _2720;
    wire _477;
    wire _479;
    wire _2717;
    wire _2718;
    wire _2719;
    wire _2721;
    wire _2725;
    wire _2726;
    wire _2731;
    wire [1:0] _6548;
    wire [1:0] _6602;
    wire _2237;
    wire [1:0] _6604;
    wire _6438;
    wire [1:0] _6611;
    wire _2229;
    wire [1:0] _6618;
    wire [2:0] _4399;
    wire [2:0] _4398;
    wire [2:0] _4397;
    wire [2:0] _4396;
    reg [2:0] f_w_tx_pin;
    wire _4392;
    wire _4391;
    wire _4390;
    wire _4389;
    reg _4393;
    wire _6535;
    wire _6536;
    wire [2:0] _6538;
    wire [2:0] f_lane_cmd;
    wire _2715;
    wire _2716;
    wire [1:0] _6620;
    wire [1:0] _481;
    reg [1:0] g_mode_0;
    wire _1840;
    wire _1983;
    wire _2183;
    wire _2193;
    wire _2198;
    wire _2212;
    wire _2221;
    wire g_rx_push_0;
    wire _2232;
    reg g_push_r_0;
    wire _2284;
    wire _2837;
    wire _5435;
    wire _483;
    wire _5436;
    wire _484;
    wire _4751;
    wire _4753;
    wire _6621;
    wire [5:0] _6627;
    reg [5:0] _6630;
    wire [5:0] _485;
    wire f_tx_empty;
    wire _6637;
    wire _6639;
    wire _6634;
    wire [1:0] _3380;
    wire [1:0] _3378;
    wire [1:0] _3377;
    wire [1:0] _3376;
    wire [1:0] _3375;
    reg [1:0] _3379;
    wire [1:0] f_a_tx_op;
    wire _6632;
    wire _6635;
    wire _6636;
    wire _6640;
    wire _486;
    reg f_tx_last;
    wire _1313;
    wire _1312;
    wire _1314;
    wire _1315;
    wire _1316;
    wire [3:0] _1310;
    reg _1317;
    wire _1318;
    wire [15:0] _1305;
    wire _1307;
    wire [15:0] _1295;
    wire [15:0] _1294;
    wire _1292;
    wire _1293;
    wire [15:0] _1296;
    wire [16:0] _1297;
    wire [16:0] _1298;
    reg [16:0] _1301;
    wire _1302;
    wire _1303;
    wire [15:0] _1287;
    wire _1289;
    wire [16:0] _1280;
    wire [15:0] _1232;
    wire [15:0] _1231;
    wire _1229;
    wire _1230;
    wire [15:0] _1233;
    wire [16:0] _1234;
    wire [16:0] _1281;
    reg [16:0] _1284;
    wire gnd;
    wire [16:0] _1227;
    wire _1285;
    wire _1286;
    wire _1290;
    wire _1304;
    wire [15:0] _6670;
    wire _6663;
    wire [15:0] _6664;
    wire [15:0] _6660;
    wire _6656;
    wire _6657;
    wire _6658;
    wire [15:0] _6661;
    wire _6653;
    wire _6654;
    wire [15:0] _6665;
    wire _6648;
    wire _6649;
    wire [15:0] _6671;
    wire [15:0] _6673;
    wire [15:0] _487;
    reg [15:0] _636;
    wire _1564;
    wire [2:0] _1566;
    wire _1561;
    wire [2:0] _1563;
    wire _1567;
    wire [2:0] _1568;
    wire _1556;
    wire [2:0] _1558;
    wire _1553;
    wire [2:0] _1555;
    wire _1559;
    wire [2:0] _1560;
    wire _1569;
    wire [2:0] _1570;
    wire _1546;
    wire [2:0] _1548;
    wire _1543;
    wire [2:0] _1545;
    wire _1549;
    wire [2:0] _1550;
    wire _1538;
    wire [2:0] _1540;
    wire [7:0] _1533;
    wire [7:0] _1532;
    wire _1530;
    wire _1531;
    wire [7:0] _1534;
    wire _1535;
    wire [2:0] _1537;
    wire _1541;
    wire [2:0] _1542;
    wire _1551;
    wire [2:0] _1552;
    wire _1571;
    wire [2:0] _1572;
    reg [2:0] f_adjage3;
    wire _1428;
    wire [2:0] _1430;
    wire _1425;
    wire [2:0] _1427;
    wire _1431;
    wire [2:0] _1432;
    wire _1420;
    wire [2:0] _1422;
    wire _1417;
    wire [2:0] _1419;
    wire _1423;
    wire [2:0] _1424;
    wire _1433;
    wire [2:0] _1434;
    wire _1410;
    wire [2:0] _1412;
    wire _1407;
    wire [2:0] _1409;
    wire _1413;
    wire [2:0] _1414;
    wire _1402;
    wire [2:0] _1404;
    wire [7:0] _1397;
    wire _6676;
    wire [127:0] _6677;
    wire _6674;
    wire [127:0] _6678;
    wire [127:0] _488;
    reg [127:0] _592;
    wire [7:0] _1396;
    wire _1394;
    wire _1395;
    wire [7:0] _1398;
    wire _1399;
    wire [2:0] _1401;
    wire _1405;
    wire [2:0] _1406;
    wire _1415;
    wire [2:0] _1416;
    wire _1435;
    wire [2:0] _1436;
    reg [2:0] f_adjage2;
    wire _1271;
    wire [2:0] _1273;
    wire _1268;
    wire [2:0] _1270;
    wire _1274;
    wire [2:0] _1275;
    wire _1263;
    wire [2:0] _1265;
    wire _1260;
    wire [2:0] _1262;
    wire _1266;
    wire [2:0] _1267;
    wire _1276;
    wire [2:0] _1277;
    wire _1253;
    wire [2:0] _1255;
    wire _1250;
    wire [2:0] _1252;
    wire _1256;
    wire [2:0] _1257;
    wire _1245;
    wire [2:0] _1247;
    wire [7:0] _1240;
    wire _6681;
    wire [127:0] _6682;
    wire _6679;
    wire [127:0] _6683;
    wire [127:0] _489;
    reg [127:0] _595;
    wire [7:0] _1239;
    wire _1237;
    wire _1238;
    wire [7:0] _1241;
    wire _1242;
    wire [2:0] _1244;
    wire _1248;
    wire [2:0] _1249;
    wire _1258;
    wire [2:0] _1259;
    wire _1278;
    wire [2:0] _1279;
    reg [2:0] f_adjage1;
    wire [2:0] _951;
    wire [2:0] _948;
    wire [2:0] _945;
    wire _6685;
    wire [2:0] _6687;
    wire _6684;
    wire [2:0] _6688;
    wire [2:0] _490;
    reg [2:0] f_tage0;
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
    wire [2:0] _952;
    wire _924;
    wire _925;
    wire [2:0] _953;
    wire _922;
    wire [2:0] _954;
    wire [2:0] _918;
    wire [2:0] _915;
    wire [2:0] _912;
    wire _6690;
    wire [2:0] _6692;
    wire _6689;
    wire [2:0] _6693;
    wire [2:0] _491;
    reg [2:0] f_tage1;
    wire _907;
    wire _908;
    wire _902;
    wire _909;
    wire _910;
    wire [2:0] _913;
    wire _899;
    wire _900;
    wire _898;
    wire _901;
    wire [2:0] _916;
    wire _895;
    wire _894;
    wire _896;
    wire _897;
    wire [2:0] _919;
    wire _891;
    wire _892;
    wire [2:0] _920;
    wire _889;
    wire [2:0] _921;
    wire _955;
    wire [2:0] _956;
    wire [2:0] _883;
    wire [2:0] _880;
    wire [2:0] _877;
    wire _6695;
    wire [2:0] _6697;
    wire _6694;
    wire [2:0] _6698;
    wire [2:0] _492;
    reg [2:0] f_tage2;
    wire _872;
    wire _873;
    wire _867;
    wire _874;
    wire _875;
    wire [2:0] _878;
    wire _864;
    wire _865;
    wire _863;
    wire _866;
    wire [2:0] _881;
    wire _860;
    wire _859;
    wire _861;
    wire _862;
    wire [2:0] _884;
    wire _856;
    wire _857;
    wire [2:0] _885;
    wire _854;
    wire [2:0] _886;
    wire [2:0] _850;
    wire [2:0] _847;
    wire [2:0] _844;
    wire _6700;
    wire [2:0] _6702;
    wire _6699;
    wire [2:0] _6703;
    wire [2:0] _493;
    reg [2:0] f_tage3;
    wire _839;
    wire _840;
    wire _834;
    wire _841;
    wire _842;
    wire [2:0] _845;
    wire _831;
    wire _832;
    wire _830;
    wire _833;
    wire [2:0] _848;
    wire _827;
    wire _826;
    wire _828;
    wire _829;
    wire [2:0] _851;
    wire _823;
    wire _824;
    wire [2:0] _852;
    wire _821;
    wire [2:0] _853;
    wire _887;
    wire [2:0] _888;
    wire _957;
    wire [2:0] _958;
    wire [2:0] _813;
    wire [2:0] _810;
    wire [2:0] _807;
    wire _6705;
    wire [2:0] _6707;
    wire _6704;
    wire [2:0] _6708;
    wire [2:0] _494;
    reg [2:0] f_tage4;
    wire _802;
    wire _803;
    wire _797;
    wire _804;
    wire _805;
    wire [2:0] _808;
    wire _794;
    wire _795;
    wire _793;
    wire _796;
    wire [2:0] _811;
    wire _790;
    wire _789;
    wire _791;
    wire _792;
    wire [2:0] _814;
    wire _786;
    wire _787;
    wire [2:0] _815;
    wire _784;
    wire [2:0] _816;
    wire [2:0] _780;
    wire [2:0] _777;
    wire [2:0] _774;
    wire _6710;
    wire [2:0] _6712;
    wire _6709;
    wire [2:0] _6713;
    wire [2:0] _495;
    reg [2:0] f_tage5;
    wire _769;
    wire _770;
    wire _764;
    wire _771;
    wire _772;
    wire [2:0] _775;
    wire _761;
    wire _762;
    wire _760;
    wire _763;
    wire [2:0] _778;
    wire _757;
    wire _756;
    wire _758;
    wire _759;
    wire [2:0] _781;
    wire _753;
    wire _754;
    wire [2:0] _782;
    wire _751;
    wire [2:0] _783;
    wire _817;
    wire [2:0] _818;
    wire [2:0] _745;
    wire [2:0] _742;
    wire [2:0] _739;
    wire _6715;
    wire [2:0] _6717;
    wire _6714;
    wire [2:0] _6718;
    wire [2:0] _496;
    reg [2:0] f_tage6;
    wire _734;
    wire _735;
    wire _729;
    wire _736;
    wire _737;
    wire [2:0] _740;
    wire _726;
    wire _727;
    wire _725;
    wire _728;
    wire [2:0] _743;
    wire _722;
    wire _721;
    wire _723;
    wire _724;
    wire [2:0] _746;
    wire _718;
    wire _719;
    wire [2:0] _747;
    wire _716;
    wire [2:0] _748;
    wire [2:0] _712;
    wire [2:0] _709;
    wire [2:0] _706;
    wire _6720;
    wire [2:0] _6722;
    wire _6719;
    wire [2:0] _6723;
    wire [2:0] _497;
    reg [2:0] f_tage7;
    wire _689;
    wire _690;
    wire _684;
    wire _691;
    wire _704;
    wire [2:0] _707;
    wire _681;
    wire _682;
    wire _680;
    wire _683;
    wire [2:0] _710;
    wire _677;
    wire _676;
    wire _678;
    wire _679;
    wire [2:0] _713;
    wire _663;
    wire _664;
    wire [2:0] _714;
    wire [7:0] _659;
    wire [127:0] _499;
    wire _6726;
    wire [127:0] _6727;
    wire _6724;
    wire [127:0] _6728;
    wire [127:0] _500;
    reg [127:0] _598;
    wire [7:0] _658;
    wire _656;
    wire _657;
    wire [7:0] _660;
    wire _661;
    wire [2:0] _715;
    wire _749;
    wire [2:0] _750;
    wire _819;
    wire [2:0] _820;
    wire _959;
    wire [2:0] _960;
    reg [2:0] f_adjage0;
    reg [2:0] _6667;
    wire [2:0] _6669;
    wire [15:0] _6754;
    wire _6750;
    wire [15:0] _6751;
    wire [15:0] _6747;
    wire _6743;
    wire _6744;
    wire [8:0] _701;
    wire _702;
    wire [5:0] _699;
    wire [5:0] _698;
    wire _700;
    wire [8:0] _6729;
    wire [8:0] _6730;
    wire [8:0] _6732;
    wire [8:0] _501;
    reg [8:0] _694;
    wire [2:0] _695;
    wire _697;
    reg f_tick;
    wire _6745;
    wire [15:0] _6748;
    wire [2:0] _6734;
    wire [2:0] _6735;
    wire [2:0] _6737;
    wire [2:0] _502;
    reg [2:0] f_ent_rst;
    wire _6740;
    wire [1:0] _671;
    wire _673;
    wire _674;
    wire _668;
    wire _504;
    wire _666;
    wire _669;
    wire f_pre_fix;
    wire _6741;
    wire [15:0] _6752;
    wire _6738;
    wire _6739;
    wire [15:0] _6755;
    wire [15:0] _6757;
    wire [15:0] _505;
    reg [15:0] _633;
    wire [1:0] _1223;
    reg [15:0] _1224;
    wire _1226;
    wire _1308;
    wire [1:0] _616;
    wire [3:0] _617;
    wire [7:0] _618;
    wire [111:0] _1191;
    wire [7:0] f_chgmask3;
    wire [111:0] _1185;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6763;
    wire [7:0] _6764;
    wire [7:0] _6765;
    wire [7:0] f_watch;
    wire [7:0] _6760;
    wire [7:0] _6761;
    wire [7:0] _6766;
    wire _507;
    wire _6758;
    wire [7:0] _6767;
    reg [7:0] _6770;
    wire [7:0] f_kept;
    wire [7:0] _619;
    reg [7:0] _558;
    wire [7:0] f_chg_now;
    wire _6772;
    wire [7:0] _6774;
    wire _6771;
    wire [7:0] _6775;
    wire [7:0] _6777;
    wire [7:0] _509;
    reg [7:0] f_changed;
    wire [7:0] _615;
    wire [7:0] f_changed_all;
    wire [7:0] _1217;
    wire _1219;
    wire _1220;
    wire [7:0] f_chgmask1;
    wire _1216;
    wire _1221;
    wire [7:0] _1210;
    wire [7:0] _1208;
    wire vdd;
    wire _511;
    wire _513;
    wire [7:0] _515;
    reg [7:0] _552;
    reg [7:0] f_pins_s;
    wire [7:0] _1209;
    wire [7:0] _1211;
    wire _1213;
    wire [111:0] _1179;
    wire f_valid1;
    wire _1214;
    wire _1222;
    wire _1309;
    wire _1319;
    wire _1358;
    wire _1359;
    wire _1363;
    wire f_fire1;
    wire [1:0] _1526;
    wire [1:0] f_winner;
    reg [2:0] _6645;
    wire [2:0] f_a_rst;
    wire _6778;
    wire _2910;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6779;
    wire [15:0] _6795;
    wire [15:0] _6797;
    wire [15:0] _516;
    reg [15:0] f_clk0;
    wire [1:0] _3170;
    reg [15:0] _3171;
    wire [15:0] _3169;
    wire _3172;
    wire [63:0] _670;
    wire _3167;
    wire _3165;
    wire _3166;
    wire _3168;
    wire _3173;
    wire _3178;
    wire _3186;
    wire f_viol_now;
    wire [2:0] _6803;
    wire [2:0] _6806;
    wire _6799;
    wire [2:0] _6807;
    wire _6798;
    wire [2:0] _6810;
    wire [2:0] _6812;
    wire [2:0] _517;
    reg [2:0] f_beat;
    wire _6815;
    wire [127:0] _6816;
    wire _6813;
    wire [127:0] _6817;
    wire [127:0] _518;
    reg [127:0] _589;
    wire [511:0] f_rec;
    wire [111:0] _600;
    wire f_valid0;
    wire _608;
    wire _626;
    wire _990;
    wire _1117;
    wire _1164;
    wire f_in_eval;
    wire _1165;
    wire _1174;
    wire f_fire0;
    wire _1616;
    wire _1617;
    wire _1727;
    wire [1:0] _6836;
    wire _6821;
    wire [1:0] _6823;
    wire _6819;
    wire [1:0] _6837;
    wire _6818;
    wire [1:0] _6840;
    wire _520;
    wire [1:0] _6842;
    wire [1:0] _6844;
    wire [1:0] _521;
    reg [1:0] _540;
    wire _542;
    wire _523;
    wire _4480;
    wire _4482;
    wire _6846;
    wire _6856;
    wire _524;
    reg f_sweeping;
    wire _6869;
    wire _525;
    reg f_image_valid;
    wire _527;
    wire _2665;
    wire _2671;
    wire _2674;
    wire [7:0] _6902;
    wire [7:0] _528;
    reg [7:0] f_pout;
    wire _3007;
    wire [23:0] _530;
    wire [2:0] _3003;
    reg _3014;
    wire [7:0] _532;
    wire _3002;
    wire _3024;
    wire [7:0] _3109;
    wire [7:0] _6904;
    assign _580 = 24'b000000000000000000000000;
    assign _583 = f_tr_first ? _580 : f_tr_gap;
    assign _584 = _578 ? _583 : _581;
    assign _1 = _584;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _581 <= _580;
        else
            _581 <= _1;
    end
    assign _1789 = { _581,
                     _558 };
    assign _1783 = _115[11:0];
    assign _1780 = _1773 < _1770;
    assign _1781 = _1755 & _1780;
    assign _1782 = _1781 ? _1770 : _1773;
    assign _1784 = _1782 < _1783;
    assign _1785 = _1784 ? _1783 : _1782;
    assign _1786 = _1766 ? _1782 : _1785;
    assign _1772 = 12'b000000000000;
    assign _1609 = 12'b111111111111;
    assign _1606 = _1604[11:0];
    assign _1603 = 13'b0000000000000;
    assign _1600 = 10'b0000000000;
    assign _1601 = { _1600,
                     _1597 };
    assign _1602 = _1593 - _1601;
    assign _1596 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1576 = f_adjage0;
        1:
            _1576 = f_adjage1;
        2:
            _1576 = f_adjage2;
        default:
            _1576 = f_adjage3;
        endcase
    end
    assign _2 = _1576;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1597 <= _1596;
        else
            _1597 <= _2;
    end
    assign _1598 = { _1600,
                     _1597 };
    assign _1583 = 13'b1111111111111;
    assign _1582 = _1580[12:0];
    assign _1577 = 16'b0001111111111111;
    assign _1581 = _1577 < _1580;
    assign _1584 = _1581 ? _1583 : _1582;
    assign _3 = _1584;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1593 <= _1603;
        else
            _1593 <= _3;
    end
    assign _1599 = _1593 < _1598;
    assign _1604 = _1599 ? _1603 : _1602;
    assign _1590 = 13'b0111111111111;
    assign _1605 = _1590 < _1604;
    assign _1608 = _1605 ? _1609 : _1606;
    assign _1588 = 1'b0;
    assign _1585 = 16'b1111111111111111;
    assign _1586 = _1580 == _1585;
    assign _4 = _1586;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1589 <= _1588;
        else
            _1589 <= _4;
    end
    assign _1610 = _1589 ? _1609 : _1608;
    assign _5 = _1610;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1773 <= _1772;
        else
            _1773 <= _5;
    end
    assign _1613 = _1580[11:0];
    always @* begin
        case (f_winner)
        0:
            _1579 = _627;
        1:
            _1579 = _1223;
        2:
            _1579 = _1380;
        default:
            _1579 = _1578;
        endcase
    end
    always @* begin
        case (_1579)
        0:
            _1580 = f_clk0;
        1:
            _1580 = _633;
        2:
            _1580 = _636;
        default:
            _1580 = _636;
        endcase
    end
    assign _1611 = 16'b0000111111111111;
    assign _1612 = _1611 < _1580;
    assign _1615 = _1612 ? _1609 : _1613;
    assign _6 = _1615;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1770 <= _1772;
        else
            _1770 <= _6;
    end
    assign _1774 = _1770 < _1773;
    assign _1775 = _1755 & _1774;
    assign _1776 = _1775 ? _1770 : _1773;
    assign _1767 = _115[23:12];
    assign _1777 = _1767 < _1776;
    assign _1778 = _1777 ? _1767 : _1776;
    assign _1765 = 8'b00000000;
    assign _1766 = _1750 == _1765;
    assign _1779 = _1766 ? _1776 : _1778;
    assign _1763 = 8'b11111111;
    assign _1762 = _1760[7:0];
    assign _1757 = 2'b10;
    assign _1756 = 2'b01;
    assign _1742 = _1738 == _1741;
    assign _1734 = _1730 & _1733;
    assign _1743 = _1734 & _1742;
    assign _7 = _1743;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1755 <= _1588;
        else
            _1755 <= _7;
    end
    assign _1758 = _1755 ? _1757 : _1756;
    assign _1752 = 7'b0000000;
    assign _1759 = { _1752,
                     _1758 };
    assign _1750 = _115[31:24];
    assign _1751 = { gnd,
                     _1750 };
    assign _1760 = _1751 + _1759;
    assign _1761 = _1760[8:8];
    assign _1764 = _1761 ? _1763 : _1762;
    assign _1787 = { _1764,
                     _1779,
                     _1786 };
    assign _9 = host_cov_wdata;
    assign _1788 = _1749 ? _1787 : _9;
    assign _1790 = f_tw_v ? _1789 : _1788;
    assign _1803 = _1749 | f_host_cov_we;
    assign _1804 = _1803 | f_tw_v;
    assign _1808 = ~ f_tw_v;
    assign _1801 = ~ f_sweeping;
    assign _1796 = ~ f_tw_v;
    assign _1794 = ~ _1733;
    assign _1792 = ~ _1749;
    assign _1791 = _77 & _542;
    assign _1793 = _1791 & _1792;
    assign _1795 = _1793 & _1794;
    assign _1797 = _1795 & _1796;
    assign f_host_cov_we = _1797 & _1801;
    assign _1806 = ~ f_host_cov_we;
    assign _1805 = ~ _1749;
    assign _1807 = _1805 & _1806;
    assign _1809 = _1807 & _1808;
    assign _13 = _1812;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1820 <= _1765;
        else
            _1820 <= _13;
    end
    assign _14 = _1741;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1816 <= _1765;
        else
            _1816 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1813 = _1733 ? _1741 : _16;
    assign _1817 = _1749 ? _1816 : _1813;
    assign _1821 = f_tw_v ? _1820 : _1817;
    assign _1978 = _1970 & _1968;
    assign _1977 = _1970 & _1966;
    assign _1976 = _1970 & _1964;
    assign _1975 = _1970 & _1962;
    assign _1974 = _1970 & _1959;
    assign _1973 = _1970 & _1956;
    assign _1972 = _1970 & _1952;
    assign _1970 = ~ _1943;
    assign _1971 = _1970 & _1948;
    assign _1968 = _1961 & _1958;
    assign _1969 = _1943 & _1968;
    assign _1966 = _1961 & _1955;
    assign _1967 = _1943 & _1966;
    assign _1964 = _1961 & _1951;
    assign _1965 = _1943 & _1964;
    assign _1961 = ~ _1944;
    assign _1962 = _1961 & _1947;
    assign _1963 = _1943 & _1962;
    assign _1958 = _1954 & _1950;
    assign _1959 = _1944 & _1958;
    assign _1960 = _1943 & _1959;
    assign _1954 = ~ _1945;
    assign _1955 = _1954 & _1946;
    assign _1956 = _1944 & _1955;
    assign _1957 = _1943 & _1956;
    assign _1950 = ~ _1946;
    assign _1951 = _1945 & _1950;
    assign _1952 = _1944 & _1951;
    assign _1953 = _1943 & _1952;
    assign _1946 = _1942[0:0];
    assign _1945 = _1942[1:1];
    assign _1947 = _1945 & _1946;
    assign _1944 = _1942[2:2];
    assign _1948 = _1944 & _1947;
    assign _1941 = _32[3:0];
    assign _1940 = _1939[3:0];
    assign _1942 = f_store_we ? _1941 : _1940;
    assign _1943 = _1942[3:3];
    assign _1949 = _1943 & _1948;
    assign _1979 = { _1949,
                     _1953,
                     _1957,
                     _1960,
                     _1963,
                     _1965,
                     _1967,
                     _1969,
                     _1971,
                     _1972,
                     _1973,
                     _1974,
                     _1975,
                     _1976,
                     _1977,
                     _1978 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte;
    assign _2295 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2295;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_wd0 <= _1765;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2605 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2605;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_wd1 <= _1765;
        else
            f_pkt_wd1 <= _24;
    end
    assign _26 = host_pkt_wdata;
    assign _2618 = _2614 ? _26 : _2617;
    assign _27 = _2618;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2617 <= _1765;
        else
            _2617 <= _27;
    end
    assign _2619 = f_pkt_g1 ? f_pkt_wd1 : _2617;
    assign _2620 = f_pkt_g0 ? f_pkt_wd0 : _2619;
    assign _2621 = f_store_we ? _20 : _2620;
    assign _2622 = { _2621,
                     _2621 };
    assign _2623 = { _2622,
                     _2622 };
    assign _2624 = { _2623,
                     _2623 };
    assign _2625 = { _2624,
                     _2624 };
    assign _2644 = f_store_we | _2643;
    assign _2642 = f_pkt_gh & _2641;
    assign _2627 = f_pkt_g1 & _1922;
    assign _2626 = f_pkt_g0 & _1876;
    assign _2628 = _2626 | _2627;
    assign _2643 = _2628 | _2642;
    assign _2648 = ~ _2643;
    assign _2646 = f_pkt_g0 | f_pkt_g1;
    assign _2647 = _2646 | f_pkt_gh;
    assign _2649 = _2647 & _2648;
    assign _2645 = f_fetch_rd | f_sweeping;
    assign _2650 = _2645 | _2649;
    assign _2659 = f_beat[1:0];
    assign _2660 = { _1737,
                     _2659 };
    assign _2657 = f_sw_cnt[11:4];
    assign _32 = host_rec_waddr;
    assign _2652 = _32[11:4];
    assign _2651 = _1939[11:4];
    assign _2653 = f_store_we ? _2652 : _2651;
    assign _2658 = f_sweeping ? _2657 : _2653;
    assign _2661 = f_fetch_rd ? _2660 : _2658;
    assign _2678 = 1'b1;
    assign _2679 = tr_full ? _2678 : _2677;
    assign _2680 = _578 ? _2679 : _2677;
    assign _2682 = _2674 ? _1588 : _2680;
    assign _34 = _2682;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2677 <= _1588;
        else
            _2677 <= _34;
    end
    assign _2686 = { _1906,
                     _1855 };
    assign _2713 = _2689 ? _2712 : _2692;
    assign _42 = _2713;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2692 <= _1765;
        else
            _2692 <= _42;
    end
    assign _2766 = 3'b001;
    assign _2767 = _2765 ? _2766 : _2738;
    assign _2736 = 3'b100;
    assign _2735 = 3'b010;
    assign _2737 = f_lane0_out ? _2736 : _2735;
    assign _2738 = _2731 ? _2737 : _2734;
    assign _2768 = _2183 ? _2767 : _2738;
    assign _2770 = _2229 ? _1596 : _2768;
    assign _2772 = _2716 ? _1596 : _2770;
    assign _45 = _2772;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2734 <= _1596;
        else
            _2734 <= _45;
    end
    assign _2833 = { _1069,
                     _1072,
                     _1075,
                     _1078,
                     gnd,
                     _2734 };
    assign _2826 = _2824 ? _2766 : _2797;
    assign _2796 = f_lane1_out ? _2736 : _2735;
    assign _2797 = _2790 ? _2796 : _2793;
    assign _2827 = _2493 ? _2826 : _2797;
    assign _2829 = _2539 ? _1596 : _2827;
    assign _2831 = _2775 ? _1596 : _2829;
    assign _46 = _2831;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2793 <= _1596;
        else
            _2793 <= _46;
    end
    assign _2832 = { _1083,
                     _1086,
                     _1102,
                     _1109,
                     gnd,
                     _2793 };
    assign _2834 = { _2832,
                     _2833 };
    assign _2862 = 8'b00000001;
    assign _2863 = _2857 + _2862;
    assign _2859 = _2857 == _1763;
    assign _2860 = ~ _2859;
    assign _2851 = ~ g_rx_push_0;
    assign _2848 = _2274 == _1596;
    assign _2849 = ~ _2848;
    assign _2845 = _1840 | _1069;
    assign _2842 = ~ _2237;
    assign _2843 = _2716 & _2842;
    assign _2844 = _2843 & _479;
    assign _2846 = _2844 & _2845;
    assign _2850 = _2846 & _2849;
    assign _2852 = _2850 & _2851;
    assign _2841 = _2837 & _2840;
    assign _2853 = _2841 | _2852;
    assign _2854 = _2853 | _98;
    assign _2861 = _2854 & _2860;
    assign _2864 = _2861 ? _2863 : _2857;
    assign _2866 = _53 ? _1765 : _2864;
    assign _48 = _2866;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2857 <= _1765;
        else
            _2857 <= _48;
    end
    assign _2902 = _2896 + _2862;
    assign _2898 = _2896 == _1763;
    assign _2899 = ~ _2898;
    assign _2890 = ~ g_rx_push;
    assign _2887 = _2584 == _1596;
    assign _2888 = ~ _2887;
    assign _2884 = _1891 | _1083;
    assign _2881 = ~ _2547;
    assign _2882 = _2775 & _2881;
    assign _2883 = _2882 & _394;
    assign _2885 = _2883 & _2884;
    assign _2889 = _2885 & _2888;
    assign _2891 = _2889 & _2890;
    assign _2840 = _483 ? _2839 : _1017;
    assign _2879 = _2876 & _2840;
    assign _2880 = _2878 | _2879;
    assign _2892 = _2880 | _2891;
    assign _2893 = _2892 | _97;
    assign _2900 = _2893 & _2899;
    assign _2903 = _2900 ? _2902 : _2896;
    assign _2905 = _53 ? _1765 : _2903;
    assign _49 = _2905;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2896 <= _1765;
        else
            _2896 <= _49;
    end
    assign _2962 = _2956 + _2862;
    assign _2958 = _2956 == _1763;
    assign _2959 = ~ _2958;
    assign _2952 = _2949 & _1017;
    assign _2953 = _2951 | _2952;
    assign _2960 = _2953 & _2959;
    assign _2963 = _2960 ? _2962 : _2956;
    assign _2965 = _53 ? _1765 : _2963;
    assign _50 = _2965;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2956 <= _1765;
        else
            _2956 <= _50;
    end
    assign _2977 = _2971 + _2862;
    assign _2973 = _2971 == _1763;
    assign _2974 = ~ _2973;
    assign _2975 = _2968 & _2974;
    assign _2978 = _2975 ? _2977 : _2971;
    assign _2980 = _53 ? _1765 : _2978;
    assign _51 = _2980;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2971 <= _1765;
        else
            _2971 <= _51;
    end
    assign _2997 = _2991 + _2862;
    assign _2993 = _2991 == _1763;
    assign _2994 = ~ _2993;
    assign _2988 = _2984 | _2987;
    assign _2995 = _2988 & _2994;
    assign _2998 = _2995 ? _2997 : _2991;
    assign _53 = host_drop_clear;
    assign _3000 = _53 ? _1765 : _2998;
    assign _54 = _3000;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2991 <= _1765;
        else
            _2991 <= _54;
    end
    assign _3001 = { _2991,
                     _2971,
                     _2956,
                     _2896,
                     _2857 };
    assign _3111 = 4'b0000;
    assign _3151 = f_poe == _1765;
    assign _3152 = ~ _3151;
    assign _3149 = _1120 == _1756;
    assign _3153 = _3149 & _3152;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3143 <= _1765;
        else
            _3143 <= _161;
    end
    assign _3134 = _161 & _56;
    assign _3135 = ~ _3134;
    assign _3136 = f_poe & _3135;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3139 <= _1765;
        else
            _3139 <= _3136;
    end
    assign _3126 = ~ _161;
    assign _56 = _3109;
    assign _3127 = _56 & _3126;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3130 <= _1765;
        else
            _3130 <= _3127;
    end
    assign _3140 = _3130 & _3139;
    assign _3144 = _3140 & _3143;
    assign _3146 = _3144 == _1765;
    assign _3147 = ~ _3146;
    assign _3123 = _2736 < f_beat;
    assign _3124 = f_in_fetch & _3123;
    assign _3120 = 2'b11;
    assign _3121 = _540 == _3120;
    assign _3125 = _3121 | _3124;
    assign _3117 = f_rx_used < f_rx_rc;
    assign _3115 = 6'b100000;
    assign _3116 = _3115 < f_rx_used;
    assign _3118 = _3116 | _3117;
    assign _3114 = _3115 < _485;
    assign _3119 = _3114 | _3118;
    assign f_trip_now = { _3119,
                          _3125,
                          _3147,
                          _3153 };
    assign _3155 = trip_r | f_trip_now;
    assign _3157 = _79 ? _3111 : _3155;
    assign _57 = _3157;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            trip_r <= _3111;
        else
            trip_r <= _57;
    end
    assign _3193 = 32'b00000000000000000000000000000000;
    assign _3369 = 32'b00000000010000000000000000000111;
    assign _3367 = _3363[31:31];
    assign _3370 = _3367 ? _3369 : _3193;
    assign _3359 = _3355[31:31];
    assign _3362 = _3359 ? _3369 : _3193;
    assign _3351 = _3347[31:31];
    assign _3354 = _3351 ? _3369 : _3193;
    assign _3343 = _3339[31:31];
    assign _3346 = _3343 ? _3369 : _3193;
    assign _3335 = _3331[31:31];
    assign _3338 = _3335 ? _3369 : _3193;
    assign _3327 = _3323[31:31];
    assign _3330 = _3327 ? _3369 : _3193;
    assign _3319 = _3315[31:31];
    assign _3322 = _3319 ? _3369 : _3193;
    assign _3311 = _3307[31:31];
    assign _3314 = _3311 ? _3369 : _3193;
    assign _3303 = _3299[31:31];
    assign _3306 = _3303 ? _3369 : _3193;
    assign _3295 = _3291[31:31];
    assign _3298 = _3295 ? _3369 : _3193;
    assign _3287 = _3283[31:31];
    assign _3290 = _3287 ? _3369 : _3193;
    assign _3279 = _3275[31:31];
    assign _3282 = _3279 ? _3369 : _3193;
    assign _3271 = _3267[31:31];
    assign _3274 = _3271 ? _3369 : _3193;
    assign _3263 = _3259[31:31];
    assign _3266 = _3263 ? _3369 : _3193;
    assign _3255 = _3251[31:31];
    assign _3258 = _3255 ? _3369 : _3193;
    assign _3247 = _3243[31:31];
    assign _3250 = _3247 ? _3369 : _3193;
    assign _3239 = _3235[31:31];
    assign _3242 = _3239 ? _3369 : _3193;
    assign _3231 = _3227[31:31];
    assign _3234 = _3231 ? _3369 : _3193;
    assign _3223 = _3219[31:31];
    assign _3226 = _3223 ? _3369 : _3193;
    assign _3215 = _3211[31:31];
    assign _3218 = _3215 ? _3369 : _3193;
    assign _3207 = _136[7:0];
    assign _3206 = _136[15:10];
    assign _3204 = { _3164,
                     _3164 };
    assign _3205 = _3203 & _3204;
    assign _3208 = { _3164,
                     _3190,
                     _3200,
                     _3205,
                     _3206,
                     _3207 };
    assign _3210 = { _3208,
                     _1772 };
    assign _3211 = _3194 ^ _3210;
    assign _3212 = _3211[30:0];
    assign _3214 = { _3212,
                     _1588 };
    assign _3219 = _3214 ^ _3218;
    assign _3220 = _3219[30:0];
    assign _3222 = { _3220,
                     _1588 };
    assign _3227 = _3222 ^ _3226;
    assign _3228 = _3227[30:0];
    assign _3230 = { _3228,
                     _1588 };
    assign _3235 = _3230 ^ _3234;
    assign _3236 = _3235[30:0];
    assign _3238 = { _3236,
                     _1588 };
    assign _3243 = _3238 ^ _3242;
    assign _3244 = _3243[30:0];
    assign _3246 = { _3244,
                     _1588 };
    assign _3251 = _3246 ^ _3250;
    assign _3252 = _3251[30:0];
    assign _3254 = { _3252,
                     _1588 };
    assign _3259 = _3254 ^ _3258;
    assign _3260 = _3259[30:0];
    assign _3262 = { _3260,
                     _1588 };
    assign _3267 = _3262 ^ _3266;
    assign _3268 = _3267[30:0];
    assign _3270 = { _3268,
                     _1588 };
    assign _3275 = _3270 ^ _3274;
    assign _3276 = _3275[30:0];
    assign _3278 = { _3276,
                     _1588 };
    assign _3283 = _3278 ^ _3282;
    assign _3284 = _3283[30:0];
    assign _3286 = { _3284,
                     _1588 };
    assign _3291 = _3286 ^ _3290;
    assign _3292 = _3291[30:0];
    assign _3294 = { _3292,
                     _1588 };
    assign _3299 = _3294 ^ _3298;
    assign _3300 = _3299[30:0];
    assign _3302 = { _3300,
                     _1588 };
    assign _3307 = _3302 ^ _3306;
    assign _3308 = _3307[30:0];
    assign _3310 = { _3308,
                     _1588 };
    assign _3315 = _3310 ^ _3314;
    assign _3316 = _3315[30:0];
    assign _3318 = { _3316,
                     _1588 };
    assign _3323 = _3318 ^ _3322;
    assign _3324 = _3323[30:0];
    assign _3326 = { _3324,
                     _1588 };
    assign _3331 = _3326 ^ _3330;
    assign _3332 = _3331[30:0];
    assign _3334 = { _3332,
                     _1588 };
    assign _3339 = _3334 ^ _3338;
    assign _3340 = _3339[30:0];
    assign _3342 = { _3340,
                     _1588 };
    assign _3347 = _3342 ^ _3346;
    assign _3348 = _3347[30:0];
    assign _3350 = { _3348,
                     _1588 };
    assign _3355 = _3350 ^ _3354;
    assign _3356 = _3355[30:0];
    assign _3358 = { _3356,
                     _1588 };
    assign _3363 = _3358 ^ _3362;
    assign _3364 = _3363[30:0];
    assign _3366 = { _3364,
                     _1588 };
    assign _3371 = _3366 ^ _3370;
    assign _3191 = _3164 | _3190;
    assign _3372 = _3191 ? _3371 : _3194;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3160 <= _1588;
        else
            _3160 <= _2674;
    end
    assign _3161 = _2674 | _3160;
    assign _3374 = _3161 ? _3193 : _3372;
    assign _59 = _3374;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3194 <= _3193;
        else
            _3194 <= _59;
    end
    assign _3405 = _2568 & _3404;
    assign _3410 = _3405 & _3409;
    assign _3394 = _2258 & _3393;
    assign _3399 = _3394 & _3398;
    assign _3411 = _3399 | _3410;
    assign _3387 = f_act_en & _3386;
    assign _3388 = _3387 & f_tx_empty;
    assign _3412 = _3388 | _3411;
    assign _3417 = _3412 ? _2678 : _3415;
    assign _3419 = _79 ? _1588 : _3417;
    assign _61 = _3419;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3415 <= _1588;
        else
            _3415 <= _61;
    end
    assign _3420 = f_act_en & _3386;
    assign _3436 = _3420 & _3435;
    assign _3441 = _3436 ? _2678 : _3439;
    assign _3443 = _79 ? _1588 : _3441;
    assign _63 = _3443;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3439 <= _1588;
        else
            _3439 <= _63;
    end
    assign _3444 = { _1892,
                     _1841 };
    assign _3506 = _3502 ? _3494 : _3505;
    assign _3508 = _79 ? _1596 : _3506;
    assign _68 = _3508;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3505 <= _1596;
        else
            _3505 <= _68;
    end
    assign _3501 = ~ _3500;
    assign _3491 = _3447 ? _2766 : _2735;
    assign _3487 = 3'b011;
    assign _3488 = _3463 ? _3487 : _2736;
    assign _3492 = _3458 ? _3491 : _3488;
    assign _3483 = 3'b101;
    assign _3482 = 3'b110;
    assign _3484 = _3475 ? _3483 : _3482;
    assign _3481 = 3'b111;
    assign _3485 = _3477 ? _3484 : _3481;
    assign _3493 = _3471 ? _3492 : _3485;
    assign _3476 = _238 & _483;
    assign _3472 = _416 | _77;
    assign _3473 = _3472 | _75;
    assign _3474 = _3473 | _275;
    assign _3475 = f_sweeping & _3474;
    assign _3477 = _3475 | _3476;
    assign _3478 = _3477 | _2610;
    assign _3465 = _175 & _173;
    assign _3466 = ~ _3465;
    assign _3464 = f_image_valid & _2670;
    assign _3467 = _3464 & _3466;
    assign _3468 = ~ _3467;
    assign _3469 = _527 & _3468;
    assign _3461 = _71[1:1];
    assign _3462 = _3461 & _1892;
    assign _71 = host_lane_we;
    assign _3459 = _71[0:0];
    assign _3460 = _3459 & _1841;
    assign _3463 = _3460 | _3462;
    assign _3470 = _3463 | _3469;
    assign _72 = _578;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tw_v <= _1588;
        else
            f_tw_v <= _72;
    end
    assign _3455 = _77 | _75;
    assign _3456 = _3455 & f_tw_v;
    assign _73 = _1733;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1749 <= _1588;
        else
            _1749 <= _73;
    end
    assign _3452 = _1733 | _1749;
    assign _3451 = _77 & _542;
    assign _3453 = _3451 & _3452;
    assign _3449 = ~ _542;
    assign _75 = host_cov_re;
    assign _77 = host_cov_we;
    assign _3448 = _77 | _75;
    assign _3450 = _3448 & _3449;
    assign _3454 = _3450 | _3453;
    assign _3457 = _3454 | _3456;
    assign _3446 = ~ _542;
    assign _3445 = _416 | _411;
    assign _3447 = _3445 & _3446;
    assign _3458 = _3447 | _3457;
    assign _3471 = _3458 | _3470;
    assign _3479 = _3471 | _3478;
    assign _3494 = _3479 ? _3493 : _1596;
    assign _3496 = _3494 == _1596;
    assign _3497 = ~ _3496;
    assign _3502 = _3497 & _3501;
    assign _3510 = _3502 ? _2678 : _3500;
    assign _79 = host_err_clear;
    assign _3512 = _79 ? _1588 : _3510;
    assign _80 = _3512;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3500 <= _1588;
        else
            _3500 <= _80;
    end
    assign _2986 = ~ _84;
    assign _3514 = _1812 + _2862;
    assign _3515 = _578 ? _3514 : _1812;
    assign _3517 = _2674 ? _1765 : _3515;
    assign _82 = _3517;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1812 <= _1765;
        else
            _1812 <= _82;
    end
    assign _3524 = _1812 == _1763;
    assign _3526 = _3524 ? _2678 : tr_full;
    assign _84 = host_trace_wrap;
    assign _576 = ~ tr_full;
    assign _577 = _576 | _84;
    assign _569 = 24'b111111111111111111111111;
    assign _3520 = 24'b000000000000000000000001;
    assign _3519 = f_tr_gap + _3520;
    assign _3521 = _572 ? _3520 : _3519;
    assign _3522 = _544 ? _3521 : f_tr_gap;
    assign _85 = _3522;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tr_gap <= _580;
        else
            f_tr_gap <= _85;
    end
    assign _570 = f_tr_gap == _569;
    assign _565 = f_tr_first | _564;
    assign _571 = _565 | _570;
    assign _572 = _544 & _571;
    assign _578 = _572 & _577;
    assign _3527 = _578 ? _3526 : tr_full;
    assign _3529 = _2674 ? _1588 : _3527;
    assign _86 = _3529;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            tr_full <= _1588;
        else
            tr_full <= _86;
    end
    assign _88 = host_trace_mask;
    assign _560 = f_chg_now & _88;
    assign _562 = _560 == _1765;
    assign _563 = ~ _562;
    assign _3531 = _544 ? _1588 : f_tr_first;
    assign _3533 = _2674 ? _2678 : _3531;
    assign _89 = _3533;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tr_first <= _1588;
        else
            f_tr_first <= _89;
    end
    assign _548 = ~ f_tr_first;
    assign _543 = ~ _542;
    assign _544 = f_tr_on & _543;
    assign _549 = _544 & _548;
    assign _564 = _549 & _563;
    assign _2985 = _564 & tr_full;
    assign _2987 = _2985 & _2986;
    assign _90 = _1738;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1741 <= _1765;
        else
            _1741 <= _90;
    end
    assign _1738 = { _1737,
                     f_winner };
    assign _2982 = _1738 == _1741;
    assign _2983 = ~ _2982;
    assign _3534 = ~ _1733;
    assign _3535 = _1730 & _3534;
    assign _91 = _3535;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1733 <= _1588;
        else
            _1733 <= _91;
    end
    assign _3536 = _2674 ? _175 : f_tr_on;
    assign _92 = _3536;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tr_on <= _1588;
        else
            f_tr_on <= _92;
    end
    assign _1729 = ~ f_tr_on;
    assign _1728 = _1727 & _173;
    assign _1730 = _1728 & _1729;
    assign _2981 = _1730 & _1733;
    assign _2984 = _2981 & _2983;
    assign _3537 = _2984 | _2987;
    assign _3542 = _3537 ? _2678 : _3540;
    assign _3544 = _2674 ? _1588 : _3542;
    assign _93 = _3544;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3540 <= _1588;
        else
            _3540 <= _93;
    end
    assign _2968 = _294 & _2967;
    assign _3549 = _2968 ? _2678 : _3547;
    assign _3551 = _2674 ? _1588 : _3549;
    assign _95 = _3551;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3547 <= _1588;
        else
            _3547 <= _95;
    end
    assign _3552 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3552;
    assign _97 = f_pkt_drop1;
    assign _3554 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3554;
    assign _98 = f_pkt_drop0;
    assign _3561 = _98 | _97;
    assign _3559 = _484 & _2839;
    assign _2950 = ~ _2949;
    assign _2943 = f_eng_wait & f_eng_push;
    assign _2951 = _2943 & _2950;
    assign _2877 = ~ _2876;
    assign _2873 = _2869 & _2872;
    assign _2878 = _2873 & _2877;
    assign _3556 = _2878 | _2951;
    assign _99 = _3556;
    assign _3557 = f_rx_push & _1017;
    assign _3558 = _3557 | _99;
    assign _3560 = _3558 | _3559;
    assign _3562 = _3560 | _3561;
    assign _3567 = _3562 ? _2678 : _3565;
    assign _3569 = _2674 ? _1588 : _3567;
    assign _100 = _3569;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3565 <= _1588;
        else
            _3565 <= _100;
    end
    assign _3573 = _670[61:61];
    assign _3574 = f_entry_now & _3573;
    assign _3579 = _3574 ? _2678 : _3577;
    assign _104 = host_irq_ack;
    assign _3581 = _104 ? _1588 : _3579;
    assign _3583 = _2674 ? _1588 : _3581;
    assign _105 = _3583;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3577 <= _1588;
        else
            _3577 <= _105;
    end
    assign _3589 = f_policy == _3120;
    assign _3591 = _3589 ? _2678 : _3572;
    assign _3587 = f_policy == _4122;
    assign _3593 = _3587 ? _2678 : _3591;
    assign _3594 = f_viol_now ? _3593 : _3572;
    assign _3595 = _1727 ? _3572 : _3594;
    assign _3585 = _540 == _1757;
    assign _3596 = _3585 ? _3595 : _3572;
    assign _3598 = _2674 ? _1588 : _3596;
    assign _106 = _3598;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3572 <= _1588;
        else
            _3572 <= _106;
    end
    assign _3613 = ~ _3612;
    assign _108 = host_tx_wm;
    assign _3606 = { gnd,
                     _108 };
    assign _3607 = _3606 < _485;
    assign _3608 = ~ _3607;
    assign _110 = host_tx_wm_en;
    assign _3609 = _110 & _3608;
    assign _3601 = 5'b00001;
    assign _3599 = 5'b00000;
    assign _112 = host_rx_wm;
    assign _3600 = _112 == _3599;
    assign _3602 = _3600 ? _3601 : _112;
    assign _3603 = { gnd,
                     _3602 };
    assign _3604 = f_rx_rc < _3603;
    assign _3605 = ~ _3604;
    assign _3610 = _3605 | _3609;
    assign _3614 = _3610 | _3613;
    assign _3615 = _3614 | _3572;
    assign _3616 = _3615 | _3577;
    assign _115 = ram_cov_rdata;
    assign _3617 = ~ f_sweeping;
    assign _3618 = _542 & _3617;
    assign _3620 = _3618 ? _115 : _3193;
    assign _4141 = _3625 == _3120;
    assign _4142 = _3622 & _4141;
    assign _4139 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4143 <= _4139;
        else
            if (_4142)
                _4143 <= _136;
    end
    assign _4135 = _3625 == _1757;
    assign _4136 = _3622 & _4135;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4137 <= _4139;
        else
            if (_4136)
                _4137 <= _136;
    end
    assign _4129 = _3625 == _1756;
    assign _4130 = _3622 & _4129;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4131 <= _4139;
        else
            if (_4130)
                _4131 <= _136;
    end
    assign _4122 = 2'b00;
    assign _3627 = _3625 + _1756;
    assign _3628 = _3622 ? _3627 : _3625;
    assign _118 = _3628;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3625 <= _4122;
        else
            _3625 <= _118;
    end
    assign _4123 = _3625 == _4122;
    assign _4124 = _3622 & _4123;
    assign _4096 = _3986 - _4091;
    assign _3636 = 29'b00000000000000000000000000000;
    assign _3638 = 29'b00000000000000000000000000001;
    assign _3639 = ts_hi_m1_n - _3638;
    assign _3632 = ts_reg[2:0];
    assign _3634 = _3632 == _3481;
    assign _3640 = _3634 ? _3639 : ts_hi_m1_n;
    assign _119 = _3640;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            ts_hi_m1_n <= _3636;
        else
            ts_hi_m1_n <= _119;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4093 = ts_reg[31:3];
    assign _3658 = _3645 + _2766;
    assign _3654 = _3645 == _3481;
    assign _3655 = ~ _3654;
    assign _3652 = _1168[0:0];
    assign _3656 = _3652 & _3655;
    assign _3659 = _3656 ? _3658 : _3645;
    assign _3649 = _1168[0:0];
    assign _3650 = ~ _3649;
    assign _3647 = f_changed[0:0];
    assign _3646 = f_chg_now[0:0];
    assign _3648 = _3646 & _3647;
    assign _3651 = _3648 & _3650;
    assign _3661 = _3651 ? _2766 : _3659;
    assign _3642 = _540 == _1756;
    assign _3662 = _3642 ? _3661 : _3645;
    assign _120 = _3662;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3645 <= _1596;
        else
            _3645 <= _120;
    end
    assign _4084 = _1168[0:0];
    assign _4086 = _4084 ? _3645 : _1596;
    assign _3679 = _3666 + _2766;
    assign _3675 = _3666 == _3481;
    assign _3676 = ~ _3675;
    assign _3673 = _1168[1:1];
    assign _3677 = _3673 & _3676;
    assign _3680 = _3677 ? _3679 : _3666;
    assign _3670 = _1168[1:1];
    assign _3671 = ~ _3670;
    assign _3668 = f_changed[1:1];
    assign _3667 = f_chg_now[1:1];
    assign _3669 = _3667 & _3668;
    assign _3672 = _3669 & _3671;
    assign _3682 = _3672 ? _2766 : _3680;
    assign _3663 = _540 == _1756;
    assign _3683 = _3663 ? _3682 : _3666;
    assign _121 = _3683;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3666 <= _1596;
        else
            _3666 <= _121;
    end
    assign _4081 = _1168[1:1];
    assign _4083 = _4081 ? _3666 : _1596;
    assign _4087 = _4043 ? _4086 : _4083;
    assign _3700 = _3687 + _2766;
    assign _3696 = _3687 == _3481;
    assign _3697 = ~ _3696;
    assign _3694 = _1168[2:2];
    assign _3698 = _3694 & _3697;
    assign _3701 = _3698 ? _3700 : _3687;
    assign _3691 = _1168[2:2];
    assign _3692 = ~ _3691;
    assign _3689 = f_changed[2:2];
    assign _3688 = f_chg_now[2:2];
    assign _3690 = _3688 & _3689;
    assign _3693 = _3690 & _3692;
    assign _3703 = _3693 ? _2766 : _3701;
    assign _3684 = _540 == _1756;
    assign _3704 = _3684 ? _3703 : _3687;
    assign _122 = _3704;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3687 <= _1596;
        else
            _3687 <= _122;
    end
    assign _4077 = _1168[2:2];
    assign _4079 = _4077 ? _3687 : _1596;
    assign _3721 = _3708 + _2766;
    assign _3717 = _3708 == _3481;
    assign _3718 = ~ _3717;
    assign _3715 = _1168[3:3];
    assign _3719 = _3715 & _3718;
    assign _3722 = _3719 ? _3721 : _3708;
    assign _3712 = _1168[3:3];
    assign _3713 = ~ _3712;
    assign _3710 = f_changed[3:3];
    assign _3709 = f_chg_now[3:3];
    assign _3711 = _3709 & _3710;
    assign _3714 = _3711 & _3713;
    assign _3724 = _3714 ? _2766 : _3722;
    assign _3705 = _540 == _1756;
    assign _3725 = _3705 ? _3724 : _3708;
    assign _123 = _3725;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3708 <= _1596;
        else
            _3708 <= _123;
    end
    assign _4074 = _1168[3:3];
    assign _4076 = _4074 ? _3708 : _1596;
    assign _4080 = _4046 ? _4079 : _4076;
    assign _4088 = _4045 ? _4087 : _4080;
    assign _3742 = _3729 + _2766;
    assign _3738 = _3729 == _3481;
    assign _3739 = ~ _3738;
    assign _3736 = _1168[4:4];
    assign _3740 = _3736 & _3739;
    assign _3743 = _3740 ? _3742 : _3729;
    assign _3733 = _1168[4:4];
    assign _3734 = ~ _3733;
    assign _3731 = f_changed[4:4];
    assign _3730 = f_chg_now[4:4];
    assign _3732 = _3730 & _3731;
    assign _3735 = _3732 & _3734;
    assign _3745 = _3735 ? _2766 : _3743;
    assign _3726 = _540 == _1756;
    assign _3746 = _3726 ? _3745 : _3729;
    assign _124 = _3746;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3729 <= _1596;
        else
            _3729 <= _124;
    end
    assign _4069 = _1168[4:4];
    assign _4071 = _4069 ? _3729 : _1596;
    assign _3763 = _3750 + _2766;
    assign _3759 = _3750 == _3481;
    assign _3760 = ~ _3759;
    assign _3757 = _1168[5:5];
    assign _3761 = _3757 & _3760;
    assign _3764 = _3761 ? _3763 : _3750;
    assign _3754 = _1168[5:5];
    assign _3755 = ~ _3754;
    assign _3752 = f_changed[5:5];
    assign _3751 = f_chg_now[5:5];
    assign _3753 = _3751 & _3752;
    assign _3756 = _3753 & _3755;
    assign _3766 = _3756 ? _2766 : _3764;
    assign _3747 = _540 == _1756;
    assign _3767 = _3747 ? _3766 : _3750;
    assign _125 = _3767;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3750 <= _1596;
        else
            _3750 <= _125;
    end
    assign _4066 = _1168[5:5];
    assign _4068 = _4066 ? _3750 : _1596;
    assign _4072 = _4050 ? _4071 : _4068;
    assign _3784 = _3771 + _2766;
    assign _3780 = _3771 == _3481;
    assign _3781 = ~ _3780;
    assign _3778 = _1168[6:6];
    assign _3782 = _3778 & _3781;
    assign _3785 = _3782 ? _3784 : _3771;
    assign _3775 = _1168[6:6];
    assign _3776 = ~ _3775;
    assign _3773 = f_changed[6:6];
    assign _3772 = f_chg_now[6:6];
    assign _3774 = _3772 & _3773;
    assign _3777 = _3774 & _3776;
    assign _3787 = _3777 ? _2766 : _3785;
    assign _3768 = _540 == _1756;
    assign _3788 = _3768 ? _3787 : _3771;
    assign _126 = _3788;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3771 <= _1596;
        else
            _3771 <= _126;
    end
    assign _4062 = _1168[6:6];
    assign _4064 = _4062 ? _3771 : _1596;
    assign _3805 = _3792 + _2766;
    assign _3801 = _3792 == _3481;
    assign _3802 = ~ _3801;
    assign _3799 = _1168[7:7];
    assign _3803 = _3799 & _3802;
    assign _3806 = _3803 ? _3805 : _3792;
    assign _3796 = _1168[7:7];
    assign _3797 = ~ _3796;
    assign _3794 = f_changed[7:7];
    assign _3793 = f_chg_now[7:7];
    assign _3795 = _3793 & _3794;
    assign _3798 = _3795 & _3797;
    assign _3808 = _3798 ? _2766 : _3806;
    assign _3789 = _540 == _1756;
    assign _3809 = _3789 ? _3808 : _3792;
    assign _127 = _3809;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3792 <= _1596;
        else
            _3792 <= _127;
    end
    assign _4059 = _1168[7:7];
    assign _4061 = _4059 ? _3792 : _1596;
    assign _4065 = _4053 ? _4064 : _4061;
    assign _4073 = _4052 ? _4072 : _4065;
    assign _4089 = _4049 ? _4088 : _4073;
    assign _4054 = _1197[7:7];
    assign _4053 = _1197[6:6];
    assign _4055 = _4053 | _4054;
    assign _4051 = _1197[5:5];
    assign _4050 = _1197[4:4];
    assign _4052 = _4050 | _4051;
    assign _4056 = _4052 | _4055;
    assign _4047 = _1197[3:3];
    assign _4046 = _1197[2:2];
    assign _4048 = _4046 | _4047;
    assign _4044 = _1197[1:1];
    assign _4043 = _1197[0:0];
    assign _4045 = _4043 | _4044;
    assign _4049 = _4045 | _4048;
    assign _4057 = _4049 | _4056;
    assign _4090 = _4057 ? _4089 : _1596;
    assign _3827 = _3814 + _2766;
    assign _3823 = _3814 == _3481;
    assign _3824 = ~ _3823;
    assign _3821 = f_changed[0:0];
    assign _3825 = _3821 & _3824;
    assign _3828 = _3825 ? _3827 : _3814;
    assign _3818 = f_changed[0:0];
    assign _3819 = ~ _3818;
    assign _3817 = f_chg_now[0:0];
    assign _3820 = _3817 & _3819;
    assign _3830 = _3820 ? _2766 : _3828;
    assign _3811 = _540 == _1757;
    assign _3816 = _3811 ? _1596 : _3814;
    assign _3810 = _540 == _1756;
    assign _3831 = _3810 ? _3830 : _3816;
    assign _128 = _3831;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3814 <= _1596;
        else
            _3814 <= _128;
    end
    assign _4032 = f_watch[0:0];
    assign _4031 = f_changed[0:0];
    assign _4033 = _4031 & _4032;
    assign _4035 = _4033 ? _3814 : _1596;
    assign _3849 = _3836 + _2766;
    assign _3845 = _3836 == _3481;
    assign _3846 = ~ _3845;
    assign _3843 = f_changed[1:1];
    assign _3847 = _3843 & _3846;
    assign _3850 = _3847 ? _3849 : _3836;
    assign _3840 = f_changed[1:1];
    assign _3841 = ~ _3840;
    assign _3839 = f_chg_now[1:1];
    assign _3842 = _3839 & _3841;
    assign _3852 = _3842 ? _2766 : _3850;
    assign _3833 = _540 == _1757;
    assign _3838 = _3833 ? _1596 : _3836;
    assign _3832 = _540 == _1756;
    assign _3853 = _3832 ? _3852 : _3838;
    assign _129 = _3853;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3836 <= _1596;
        else
            _3836 <= _129;
    end
    assign _4027 = f_watch[1:1];
    assign _4026 = f_changed[1:1];
    assign _4028 = _4026 & _4027;
    assign _4030 = _4028 ? _3836 : _1596;
    assign _4036 = _4030 < _4035;
    assign _4037 = _4036 ? _4035 : _4030;
    assign _3871 = _3858 + _2766;
    assign _3867 = _3858 == _3481;
    assign _3868 = ~ _3867;
    assign _3865 = f_changed[2:2];
    assign _3869 = _3865 & _3868;
    assign _3872 = _3869 ? _3871 : _3858;
    assign _3862 = f_changed[2:2];
    assign _3863 = ~ _3862;
    assign _3861 = f_chg_now[2:2];
    assign _3864 = _3861 & _3863;
    assign _3874 = _3864 ? _2766 : _3872;
    assign _3855 = _540 == _1757;
    assign _3860 = _3855 ? _1596 : _3858;
    assign _3854 = _540 == _1756;
    assign _3875 = _3854 ? _3874 : _3860;
    assign _130 = _3875;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3858 <= _1596;
        else
            _3858 <= _130;
    end
    assign _4020 = f_watch[2:2];
    assign _4019 = f_changed[2:2];
    assign _4021 = _4019 & _4020;
    assign _4023 = _4021 ? _3858 : _1596;
    assign _3893 = _3880 + _2766;
    assign _3889 = _3880 == _3481;
    assign _3890 = ~ _3889;
    assign _3887 = f_changed[3:3];
    assign _3891 = _3887 & _3890;
    assign _3894 = _3891 ? _3893 : _3880;
    assign _3884 = f_changed[3:3];
    assign _3885 = ~ _3884;
    assign _3883 = f_chg_now[3:3];
    assign _3886 = _3883 & _3885;
    assign _3896 = _3886 ? _2766 : _3894;
    assign _3877 = _540 == _1757;
    assign _3882 = _3877 ? _1596 : _3880;
    assign _3876 = _540 == _1756;
    assign _3897 = _3876 ? _3896 : _3882;
    assign _131 = _3897;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3880 <= _1596;
        else
            _3880 <= _131;
    end
    assign _4015 = f_watch[3:3];
    assign _4014 = f_changed[3:3];
    assign _4016 = _4014 & _4015;
    assign _4018 = _4016 ? _3880 : _1596;
    assign _4024 = _4018 < _4023;
    assign _4025 = _4024 ? _4023 : _4018;
    assign _4038 = _4025 < _4037;
    assign _4039 = _4038 ? _4037 : _4025;
    assign _3915 = _3902 + _2766;
    assign _3911 = _3902 == _3481;
    assign _3912 = ~ _3911;
    assign _3909 = f_changed[4:4];
    assign _3913 = _3909 & _3912;
    assign _3916 = _3913 ? _3915 : _3902;
    assign _3906 = f_changed[4:4];
    assign _3907 = ~ _3906;
    assign _3905 = f_chg_now[4:4];
    assign _3908 = _3905 & _3907;
    assign _3918 = _3908 ? _2766 : _3916;
    assign _3899 = _540 == _1757;
    assign _3904 = _3899 ? _1596 : _3902;
    assign _3898 = _540 == _1756;
    assign _3919 = _3898 ? _3918 : _3904;
    assign _132 = _3919;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3902 <= _1596;
        else
            _3902 <= _132;
    end
    assign _4006 = f_watch[4:4];
    assign _4005 = f_changed[4:4];
    assign _4007 = _4005 & _4006;
    assign _4009 = _4007 ? _3902 : _1596;
    assign _3937 = _3924 + _2766;
    assign _3933 = _3924 == _3481;
    assign _3934 = ~ _3933;
    assign _3931 = f_changed[5:5];
    assign _3935 = _3931 & _3934;
    assign _3938 = _3935 ? _3937 : _3924;
    assign _3928 = f_changed[5:5];
    assign _3929 = ~ _3928;
    assign _3927 = f_chg_now[5:5];
    assign _3930 = _3927 & _3929;
    assign _3940 = _3930 ? _2766 : _3938;
    assign _3921 = _540 == _1757;
    assign _3926 = _3921 ? _1596 : _3924;
    assign _3920 = _540 == _1756;
    assign _3941 = _3920 ? _3940 : _3926;
    assign _133 = _3941;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3924 <= _1596;
        else
            _3924 <= _133;
    end
    assign _4001 = f_watch[5:5];
    assign _4000 = f_changed[5:5];
    assign _4002 = _4000 & _4001;
    assign _4004 = _4002 ? _3924 : _1596;
    assign _4010 = _4004 < _4009;
    assign _4011 = _4010 ? _4009 : _4004;
    assign _3959 = _3946 + _2766;
    assign _3955 = _3946 == _3481;
    assign _3956 = ~ _3955;
    assign _3953 = f_changed[6:6];
    assign _3957 = _3953 & _3956;
    assign _3960 = _3957 ? _3959 : _3946;
    assign _3950 = f_changed[6:6];
    assign _3951 = ~ _3950;
    assign _3949 = f_chg_now[6:6];
    assign _3952 = _3949 & _3951;
    assign _3962 = _3952 ? _2766 : _3960;
    assign _3943 = _540 == _1757;
    assign _3948 = _3943 ? _1596 : _3946;
    assign _3942 = _540 == _1756;
    assign _3963 = _3942 ? _3962 : _3948;
    assign _134 = _3963;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3946 <= _1596;
        else
            _3946 <= _134;
    end
    assign _3994 = f_watch[6:6];
    assign _3993 = f_changed[6:6];
    assign _3995 = _3993 & _3994;
    assign _3997 = _3995 ? _3946 : _1596;
    assign _3981 = _3968 + _2766;
    assign _3977 = _3968 == _3481;
    assign _3978 = ~ _3977;
    assign _3975 = f_changed[7:7];
    assign _3979 = _3975 & _3978;
    assign _3982 = _3979 ? _3981 : _3968;
    assign _3972 = f_changed[7:7];
    assign _3973 = ~ _3972;
    assign _3971 = f_chg_now[7:7];
    assign _3974 = _3971 & _3973;
    assign _3984 = _3974 ? _2766 : _3982;
    assign _3965 = _540 == _1757;
    assign _3970 = _3965 ? _1596 : _3968;
    assign _3964 = _540 == _1756;
    assign _3985 = _3964 ? _3984 : _3970;
    assign _135 = _3985;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3968 <= _1596;
        else
            _3968 <= _135;
    end
    assign _3989 = f_watch[7:7];
    assign _3988 = f_changed[7:7];
    assign _3990 = _3988 & _3989;
    assign _3992 = _3990 ? _3968 : _1596;
    assign _3998 = _3992 < _3997;
    assign _3999 = _3998 ? _3997 : _3992;
    assign _4012 = _3999 < _4011;
    assign _4013 = _4012 ? _4011 : _3999;
    assign _4040 = _4013 < _4039;
    assign _4041 = _4040 ? _4039 : _4013;
    assign _4042 = f_unexp_now ? _4041 : _1596;
    assign _4091 = f_amb_now ? _4090 : _4042;
    assign _3986 = ts_reg[2:0];
    assign _4092 = _3986 < _4091;
    assign _4095 = _4092 ? ts_hi_m1 : _4093;
    assign _4097 = { _4095,
                     _4096 };
    assign _4098 = { _4097,
                     _1737,
                     _3197,
                     f_pins_s };
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4101 <= _4139;
        else
            _4101 <= _4098;
    end
    assign _136 = _4101;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4125 <= _4139;
        else
            if (_4124)
                _4125 <= _136;
    end
    assign _4118 = _4116 + _1756;
    assign _4108 = _137 + _2766;
    assign _4106 = _137 - _2766;
    assign _4109 = _3622 ? _4108 : _4106;
    assign _2967 = _137 == _2736;
    assign _3621 = ~ _2967;
    assign _3622 = _294 & _3621;
    assign _4104 = _3622 ^ _4103;
    assign _4110 = _4104 ? _4109 : _137;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4113 <= _1596;
        else
            _4113 <= _4110;
    end
    assign _137 = _4113;
    assign _3612 = _137 == _1596;
    assign _4102 = ~ _3612;
    assign _139 = host_vlog_pop;
    assign _4103 = _139 & _4102;
    assign _4119 = _4103 ? _4118 : _4116;
    assign _140 = _4119;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4116 <= _4122;
        else
            _4116 <= _140;
    end
    always @* begin
        case (_4116)
        0:
            _4144 = _4125;
        1:
            _4144 = _4131;
        2:
            _4144 = _4137;
        default:
            _4144 = _4143;
        endcase
    end
    assign _4356 = 5'b11111;
    assign _4357 = _143 == _4356;
    assign _4358 = _4150 & _4357;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4359 <= _1765;
        else
            if (_4358)
                _4359 <= _298;
    end
    assign _4350 = 5'b11110;
    assign _4351 = _143 == _4350;
    assign _4352 = _4150 & _4351;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4353 <= _1765;
        else
            if (_4352)
                _4353 <= _298;
    end
    assign _4344 = 5'b11101;
    assign _4345 = _143 == _4344;
    assign _4346 = _4150 & _4345;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4347 <= _1765;
        else
            if (_4346)
                _4347 <= _298;
    end
    assign _4338 = 5'b11100;
    assign _4339 = _143 == _4338;
    assign _4340 = _4150 & _4339;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4341 <= _1765;
        else
            if (_4340)
                _4341 <= _298;
    end
    assign _4332 = 5'b11011;
    assign _4333 = _143 == _4332;
    assign _4334 = _4150 & _4333;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4335 <= _1765;
        else
            if (_4334)
                _4335 <= _298;
    end
    assign _4326 = 5'b11010;
    assign _4327 = _143 == _4326;
    assign _4328 = _4150 & _4327;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4329 <= _1765;
        else
            if (_4328)
                _4329 <= _298;
    end
    assign _4320 = 5'b11001;
    assign _4321 = _143 == _4320;
    assign _4322 = _4150 & _4321;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4323 <= _1765;
        else
            if (_4322)
                _4323 <= _298;
    end
    assign _4314 = 5'b11000;
    assign _4315 = _143 == _4314;
    assign _4316 = _4150 & _4315;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4317 <= _1765;
        else
            if (_4316)
                _4317 <= _298;
    end
    assign _4308 = 5'b10111;
    assign _4309 = _143 == _4308;
    assign _4310 = _4150 & _4309;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4311 <= _1765;
        else
            if (_4310)
                _4311 <= _298;
    end
    assign _4302 = 5'b10110;
    assign _4303 = _143 == _4302;
    assign _4304 = _4150 & _4303;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4305 <= _1765;
        else
            if (_4304)
                _4305 <= _298;
    end
    assign _4296 = 5'b10101;
    assign _4297 = _143 == _4296;
    assign _4298 = _4150 & _4297;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4299 <= _1765;
        else
            if (_4298)
                _4299 <= _298;
    end
    assign _4290 = 5'b10100;
    assign _4291 = _143 == _4290;
    assign _4292 = _4150 & _4291;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4293 <= _1765;
        else
            if (_4292)
                _4293 <= _298;
    end
    assign _4284 = 5'b10011;
    assign _4285 = _143 == _4284;
    assign _4286 = _4150 & _4285;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4287 <= _1765;
        else
            if (_4286)
                _4287 <= _298;
    end
    assign _4278 = 5'b10010;
    assign _4279 = _143 == _4278;
    assign _4280 = _4150 & _4279;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4281 <= _1765;
        else
            if (_4280)
                _4281 <= _298;
    end
    assign _4272 = 5'b10001;
    assign _4273 = _143 == _4272;
    assign _4274 = _4150 & _4273;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4275 <= _1765;
        else
            if (_4274)
                _4275 <= _298;
    end
    assign _4266 = 5'b10000;
    assign _4267 = _143 == _4266;
    assign _4268 = _4150 & _4267;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4269 <= _1765;
        else
            if (_4268)
                _4269 <= _298;
    end
    assign _4260 = 5'b01111;
    assign _4261 = _143 == _4260;
    assign _4262 = _4150 & _4261;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4263 <= _1765;
        else
            if (_4262)
                _4263 <= _298;
    end
    assign _4254 = 5'b01110;
    assign _4255 = _143 == _4254;
    assign _4256 = _4150 & _4255;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4257 <= _1765;
        else
            if (_4256)
                _4257 <= _298;
    end
    assign _4248 = 5'b01101;
    assign _4249 = _143 == _4248;
    assign _4250 = _4150 & _4249;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4251 <= _1765;
        else
            if (_4250)
                _4251 <= _298;
    end
    assign _4242 = 5'b01100;
    assign _4243 = _143 == _4242;
    assign _4244 = _4150 & _4243;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4245 <= _1765;
        else
            if (_4244)
                _4245 <= _298;
    end
    assign _4236 = 5'b01011;
    assign _4237 = _143 == _4236;
    assign _4238 = _4150 & _4237;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4239 <= _1765;
        else
            if (_4238)
                _4239 <= _298;
    end
    assign _4230 = 5'b01010;
    assign _4231 = _143 == _4230;
    assign _4232 = _4150 & _4231;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4233 <= _1765;
        else
            if (_4232)
                _4233 <= _298;
    end
    assign _4224 = 5'b01001;
    assign _4225 = _143 == _4224;
    assign _4226 = _4150 & _4225;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4227 <= _1765;
        else
            if (_4226)
                _4227 <= _298;
    end
    assign _4218 = 5'b01000;
    assign _4219 = _143 == _4218;
    assign _4220 = _4150 & _4219;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4221 <= _1765;
        else
            if (_4220)
                _4221 <= _298;
    end
    assign _4212 = 5'b00111;
    assign _4213 = _143 == _4212;
    assign _4214 = _4150 & _4213;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4215 <= _1765;
        else
            if (_4214)
                _4215 <= _298;
    end
    assign _4206 = 5'b00110;
    assign _4207 = _143 == _4206;
    assign _4208 = _4150 & _4207;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4209 <= _1765;
        else
            if (_4208)
                _4209 <= _298;
    end
    assign _4200 = 5'b00101;
    assign _4201 = _143 == _4200;
    assign _4202 = _4150 & _4201;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4203 <= _1765;
        else
            if (_4202)
                _4203 <= _298;
    end
    assign _4194 = 5'b00100;
    assign _4195 = _143 == _4194;
    assign _4196 = _4150 & _4195;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4197 <= _1765;
        else
            if (_4196)
                _4197 <= _298;
    end
    assign _4188 = 5'b00011;
    assign _4189 = _143 == _4188;
    assign _4190 = _4150 & _4189;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4191 <= _1765;
        else
            if (_4190)
                _4191 <= _298;
    end
    assign _4182 = 5'b00010;
    assign _4183 = _143 == _4182;
    assign _4184 = _4150 & _4183;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4185 <= _1765;
        else
            if (_4184)
                _4185 <= _298;
    end
    assign _4177 = _143 == _3601;
    assign _4178 = _4150 & _4177;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4179 <= _1765;
        else
            if (_4178)
                _4179 <= _298;
    end
    assign _4157 = f_rx_rc[4:0];
    assign _4158 = _4156 + _4157;
    assign _4152 = _143 + _3601;
    assign _4153 = _4150 ? _4152 : _143;
    assign _4159 = _295 ? _4158 : _4153;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4162 <= _3599;
        else
            _4162 <= _4159;
    end
    assign _143 = _4162;
    assign _4171 = _143 == _3599;
    assign _4172 = _4150 & _4171;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4173 <= _1765;
        else
            if (_4172)
                _4173 <= _298;
    end
    assign _4166 = _4156 + _3601;
    assign _4167 = _4164 ? _4166 : _4156;
    assign _144 = _4167;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4156 <= _3599;
        else
            _4156 <= _144;
    end
    always @* begin
        case (_4156)
        0:
            _4360 = _4173;
        1:
            _4360 = _4179;
        2:
            _4360 = _4185;
        3:
            _4360 = _4191;
        4:
            _4360 = _4197;
        5:
            _4360 = _4203;
        6:
            _4360 = _4209;
        7:
            _4360 = _4215;
        8:
            _4360 = _4221;
        9:
            _4360 = _4227;
        10:
            _4360 = _4233;
        11:
            _4360 = _4239;
        12:
            _4360 = _4245;
        13:
            _4360 = _4251;
        14:
            _4360 = _4257;
        15:
            _4360 = _4263;
        16:
            _4360 = _4269;
        17:
            _4360 = _4275;
        18:
            _4360 = _4281;
        19:
            _4360 = _4287;
        20:
            _4360 = _4293;
        21:
            _4360 = _4299;
        22:
            _4360 = _4305;
        23:
            _4360 = _4311;
        24:
            _4360 = _4317;
        25:
            _4360 = _4323;
        26:
            _4360 = _4329;
        27:
            _4360 = _4335;
        28:
            _4360 = _4341;
        29:
            _4360 = _4347;
        30:
            _4360 = _4353;
        default:
            _4360 = _4359;
        endcase
    end
    assign _4361 = 32'b00000000000000000000000000000001;
    assign _4362 = ts_reg + _4361;
    assign _148 = _4362;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            ts_reg <= _3193;
        else
            ts_reg <= _148;
    end
    assign _3195 = { _3178,
                     f_unexp_now };
    assign _3197 = f_amb_now ? _4122 : _3195;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3200 <= _4122;
        else
            _3200 <= _3197;
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3190 <= _1588;
        else
            _3190 <= f_viol_now;
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3203 <= _4122;
        else
            _3203 <= f_winner;
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3164 <= _1588;
        else
            _3164 <= _1727;
    end
    assign _4363 = _670[60:60];
    assign _4364 = f_in_eval & _4363;
    assign _4365 = ~ _542;
    assign _4433 = _161 & _3109;
    assign _4434 = ~ _4433;
    assign _4384 = _670[23:16];
    assign _4382 = _1191[86:79];
    assign _4381 = _1185[86:79];
    assign _4380 = _1179[86:79];
    assign _4379 = _600[86:79];
    always @* begin
        case (f_winner)
        0:
            _4383 = _4379;
        1:
            _4383 = _4380;
        2:
            _4383 = _4381;
        default:
            _4383 = _4382;
        endcase
    end
    assign _4385 = f_entry_now ? _4384 : _4383;
    assign _4386 = _4385 & f_a_mask;
    assign _4377 = ~ f_a_mask;
    assign _4378 = f_poe & _4377;
    assign _4387 = _4378 | _4386;
    assign _4427 = _4387 | _4426;
    assign _4428 = _4369 ? _4427 : f_poe;
    assign _4430 = _520 ? _1765 : _4428;
    assign _4432 = _2674 ? _1765 : _4430;
    assign _158 = _4432;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_poe <= _1765;
        else
            f_poe <= _158;
    end
    assign _4435 = f_poe & _4434;
    assign _161 = host_open_drain;
    assign _6903 = ~ _161;
    always @* begin
        case (_3098)
        0:
            _3107 = f_lane0_ck;
        1:
            _3107 = f_lane1_ck;
        default:
            _3107 = _3099;
        endcase
    end
    assign _3105 = f_lane1_out & _3099;
    assign _3104 = ~ f_lane1_out;
    assign _3102 = ~ f_lane0_out;
    assign _3103 = _3102 & _3099;
    assign _3101 = f_lane0_out & _3099;
    assign _3100 = ~ f_lane0_out;
    assign _3099 = f_pout[0:0];
    assign _3098 = _530[2:0];
    always @* begin
        case (_3098)
        0:
            _3106 = _3099;
        1:
            _3106 = f_lane0_out;
        2:
            _3106 = _3100;
        3:
            _3106 = _3101;
        4:
            _3106 = _3103;
        5:
            _3106 = f_lane1_out;
        6:
            _3106 = _3104;
        default:
            _3106 = _3105;
        endcase
    end
    assign _3097 = _532[0:0];
    assign _3108 = _3097 ? _3107 : _3106;
    always @* begin
        case (_3086)
        0:
            _3095 = f_lane0_ck;
        1:
            _3095 = f_lane1_ck;
        default:
            _3095 = _3087;
        endcase
    end
    assign _3093 = f_lane1_out & _3087;
    assign _3092 = ~ f_lane1_out;
    assign _3090 = ~ f_lane0_out;
    assign _3091 = _3090 & _3087;
    assign _3089 = f_lane0_out & _3087;
    assign _3088 = ~ f_lane0_out;
    assign _3087 = f_pout[1:1];
    assign _3086 = _530[5:3];
    always @* begin
        case (_3086)
        0:
            _3094 = _3087;
        1:
            _3094 = f_lane0_out;
        2:
            _3094 = _3088;
        3:
            _3094 = _3089;
        4:
            _3094 = _3091;
        5:
            _3094 = f_lane1_out;
        6:
            _3094 = _3092;
        default:
            _3094 = _3093;
        endcase
    end
    assign _3085 = _532[1:1];
    assign _3096 = _3085 ? _3095 : _3094;
    always @* begin
        case (_3074)
        0:
            _3083 = f_lane0_ck;
        1:
            _3083 = f_lane1_ck;
        default:
            _3083 = _3075;
        endcase
    end
    assign _3081 = f_lane1_out & _3075;
    assign _3080 = ~ f_lane1_out;
    assign _3078 = ~ f_lane0_out;
    assign _3079 = _3078 & _3075;
    assign _3077 = f_lane0_out & _3075;
    assign _3076 = ~ f_lane0_out;
    assign _3075 = f_pout[2:2];
    assign _3074 = _530[8:6];
    always @* begin
        case (_3074)
        0:
            _3082 = _3075;
        1:
            _3082 = f_lane0_out;
        2:
            _3082 = _3076;
        3:
            _3082 = _3077;
        4:
            _3082 = _3079;
        5:
            _3082 = f_lane1_out;
        6:
            _3082 = _3080;
        default:
            _3082 = _3081;
        endcase
    end
    assign _3073 = _532[2:2];
    assign _3084 = _3073 ? _3083 : _3082;
    always @* begin
        case (_3062)
        0:
            _3071 = f_lane0_ck;
        1:
            _3071 = f_lane1_ck;
        default:
            _3071 = _3063;
        endcase
    end
    assign _3069 = f_lane1_out & _3063;
    assign _3068 = ~ f_lane1_out;
    assign _3066 = ~ f_lane0_out;
    assign _3067 = _3066 & _3063;
    assign _3065 = f_lane0_out & _3063;
    assign _3064 = ~ f_lane0_out;
    assign _3063 = f_pout[3:3];
    assign _3062 = _530[11:9];
    always @* begin
        case (_3062)
        0:
            _3070 = _3063;
        1:
            _3070 = f_lane0_out;
        2:
            _3070 = _3064;
        3:
            _3070 = _3065;
        4:
            _3070 = _3067;
        5:
            _3070 = f_lane1_out;
        6:
            _3070 = _3068;
        default:
            _3070 = _3069;
        endcase
    end
    assign _3061 = _532[3:3];
    assign _3072 = _3061 ? _3071 : _3070;
    always @* begin
        case (_3050)
        0:
            _3059 = f_lane0_ck;
        1:
            _3059 = f_lane1_ck;
        default:
            _3059 = _3051;
        endcase
    end
    assign _3057 = f_lane1_out & _3051;
    assign _3056 = ~ f_lane1_out;
    assign _3054 = ~ f_lane0_out;
    assign _3055 = _3054 & _3051;
    assign _3053 = f_lane0_out & _3051;
    assign _3052 = ~ f_lane0_out;
    assign _3051 = f_pout[4:4];
    assign _3050 = _530[14:12];
    always @* begin
        case (_3050)
        0:
            _3058 = _3051;
        1:
            _3058 = f_lane0_out;
        2:
            _3058 = _3052;
        3:
            _3058 = _3053;
        4:
            _3058 = _3055;
        5:
            _3058 = f_lane1_out;
        6:
            _3058 = _3056;
        default:
            _3058 = _3057;
        endcase
    end
    assign _3049 = _532[4:4];
    assign _3060 = _3049 ? _3059 : _3058;
    always @* begin
        case (_3038)
        0:
            _3047 = f_lane0_ck;
        1:
            _3047 = f_lane1_ck;
        default:
            _3047 = _3039;
        endcase
    end
    assign _3045 = f_lane1_out & _3039;
    assign _3044 = ~ f_lane1_out;
    assign _3042 = ~ f_lane0_out;
    assign _3043 = _3042 & _3039;
    assign _3041 = f_lane0_out & _3039;
    assign _3040 = ~ f_lane0_out;
    assign _3039 = f_pout[5:5];
    assign _3038 = _530[17:15];
    always @* begin
        case (_3038)
        0:
            _3046 = _3039;
        1:
            _3046 = f_lane0_out;
        2:
            _3046 = _3040;
        3:
            _3046 = _3041;
        4:
            _3046 = _3043;
        5:
            _3046 = f_lane1_out;
        6:
            _3046 = _3044;
        default:
            _3046 = _3045;
        endcase
    end
    assign _3037 = _532[5:5];
    assign _3048 = _3037 ? _3047 : _3046;
    always @* begin
        case (_3026)
        0:
            _3035 = f_lane0_ck;
        1:
            _3035 = f_lane1_ck;
        default:
            _3035 = _3027;
        endcase
    end
    assign _3033 = f_lane1_out & _3027;
    assign _3032 = ~ f_lane1_out;
    assign _3030 = ~ f_lane0_out;
    assign _3031 = _3030 & _3027;
    assign _3029 = f_lane0_out & _3027;
    assign _3028 = ~ f_lane0_out;
    assign _3027 = f_pout[6:6];
    assign _3026 = _530[20:18];
    always @* begin
        case (_3026)
        0:
            _3034 = _3027;
        1:
            _3034 = f_lane0_out;
        2:
            _3034 = _3028;
        3:
            _3034 = _3029;
        4:
            _3034 = _3031;
        5:
            _3034 = f_lane1_out;
        6:
            _3034 = _3032;
        default:
            _3034 = _3033;
        endcase
    end
    assign _3025 = _532[6:6];
    assign _3036 = _3025 ? _3035 : _3034;
    assign _4454 = _2576 & _163;
    assign _163 = host_lane1_cpha;
    assign _4452 = ~ _163;
    assign _4453 = f_strobe1 ? _4452 : _3021;
    assign _4455 = _4443 ? _4454 : _4453;
    assign _4457 = _4438 ? _1588 : _4455;
    assign _164 = _4457;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3021 <= _1588;
        else
            _3021 <= _164;
    end
    assign _166 = host_lane1_cpol;
    assign f_lane1_ck = _166 ^ _3021;
    assign _4476 = _2266 & _168;
    assign _168 = host_lane0_cpha;
    assign _4474 = ~ _168;
    assign _4475 = f_strobe0 ? _4474 : _3017;
    assign _4477 = _4465 ? _4476 : _4475;
    assign _4479 = _4460 ? _1588 : _4477;
    assign _169 = _4479;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3017 <= _1588;
        else
            _3017 <= _169;
    end
    assign _171 = host_lane0_cpol;
    assign f_lane0_ck = _171 ^ _3017;
    always @* begin
        case (_3003)
        0:
            _3023 = f_lane0_ck;
        1:
            _3023 = f_lane1_ck;
        default:
            _3023 = _3007;
        endcase
    end
    assign _3013 = f_lane1_out & _3007;
    assign _3012 = ~ f_lane1_out;
    assign _3010 = ~ f_lane0_out;
    assign _3011 = _3010 & _3007;
    assign _3009 = f_lane0_out & _3007;
    assign _3008 = ~ f_lane0_out;
    assign _6894 = _6893[3:0];
    assign _6896 = { _6894,
                     _3111 };
    assign _6890 = _6889[5:0];
    assign _6892 = { _6890,
                     _4122 };
    assign _6886 = f_tx_sr[6:0];
    assign _6888 = { _6886,
                     _1588 };
    assign _6885 = f_w_tx_pin[0:0];
    assign _6889 = _6885 ? _6888 : f_tx_sr;
    assign _6884 = f_w_tx_pin[1:1];
    assign _6893 = _6884 ? _6892 : _6889;
    assign _6883 = f_w_tx_pin[2:2];
    assign _6897 = _6883 ? _6896 : _6893;
    assign _6898 = _6897 & _4426;
    assign _4422 = _4421[3:0];
    assign _4424 = { _4422,
                     _3111 };
    assign _4418 = _4417[5:0];
    assign _4420 = { _4418,
                     _4122 };
    assign _4414 = _4413[6:0];
    assign _4416 = { _4414,
                     _1588 };
    assign _4411 = 8'b00001111;
    assign _4410 = 8'b00000011;
    always @* begin
        case (_4408)
        0:
            _4413 = _2862;
        1:
            _4413 = _4410;
        2:
            _4413 = _4411;
        default:
            _4413 = _1763;
        endcase
    end
    assign _4403 = f_w_tx_pin[0:0];
    assign _4417 = _4403 ? _4416 : _4413;
    assign _4402 = f_w_tx_pin[1:1];
    assign _4421 = _4402 ? _4420 : _4417;
    assign _4401 = f_w_tx_pin[2:2];
    assign _4425 = _4401 ? _4424 : _4421;
    assign _4388 = ~ f_entry_now;
    assign f_a_tx_en = _4388 & _4393;
    assign _4426 = f_a_tx_en ? _4425 : _1765;
    assign _6881 = ~ _4426;
    assign _6877 = _670[15:8];
    assign _6875 = _1191[78:71];
    assign _6874 = _1185[78:71];
    assign _6873 = _1179[78:71];
    assign _6872 = _600[78:71];
    always @* begin
        case (f_winner)
        0:
            _6876 = _6872;
        1:
            _6876 = _6873;
        2:
            _6876 = _6874;
        default:
            _6876 = _6875;
        endcase
    end
    assign _6878 = f_entry_now ? _6877 : _6876;
    assign _6879 = _6878 & f_a_mask;
    assign _4375 = _670[7:0];
    assign _4373 = _1191[70:63];
    assign _4372 = _1185[70:63];
    assign _4371 = _1179[70:63];
    assign _4370 = _600[70:63];
    always @* begin
        case (f_winner)
        0:
            _4374 = _4370;
        1:
            _4374 = _4371;
        2:
            _4374 = _4372;
        default:
            _4374 = _4373;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4375 : _4374;
    assign _6870 = ~ f_a_mask;
    assign _6871 = f_pout & _6870;
    assign _6880 = _6871 | _6879;
    assign _6882 = _6880 & _6881;
    assign _6899 = _6882 | _6898;
    assign _4367 = _1120 == _4122;
    assign f_drive = _4367 | _1122;
    assign _4369 = f_act_en & f_drive;
    assign _6900 = _4369 ? _6899 : f_pout;
    assign _173 = host_cover_en;
    assign _175 = host_trace_en;
    assign _2672 = _175 & _173;
    assign _2673 = ~ _2672;
    assign _2668 = { gnd,
                     _185 };
    assign _2669 = _2668 < _1865;
    assign _2666 = { gnd,
                     _183 };
    assign _2667 = _2666 < _1865;
    assign _2670 = _2667 & _2669;
    assign _177 = host_crc_expect;
    assign _6863 = 32'b11111111111111111111111111111111;
    assign _4591 = 32'b11101101101110001000001100100000;
    assign _4589 = _4583[31:1];
    assign _4590 = { _1588,
                     _4589 };
    assign _4592 = _4590 ^ _4591;
    assign _4586 = _4583[31:1];
    assign _4587 = { _1588,
                     _4586 };
    assign _4579 = _4573[31:1];
    assign _4580 = { _1588,
                     _4579 };
    assign _4582 = _4580 ^ _4591;
    assign _4576 = _4573[31:1];
    assign _4577 = { _1588,
                     _4576 };
    assign _4569 = _4563[31:1];
    assign _4570 = { _1588,
                     _4569 };
    assign _4572 = _4570 ^ _4591;
    assign _4566 = _4563[31:1];
    assign _4567 = { _1588,
                     _4566 };
    assign _4559 = _4553[31:1];
    assign _4560 = { _1588,
                     _4559 };
    assign _4562 = _4560 ^ _4591;
    assign _4556 = _4553[31:1];
    assign _4557 = { _1588,
                     _4556 };
    assign _4549 = _4543[31:1];
    assign _4550 = { _1588,
                     _4549 };
    assign _4552 = _4550 ^ _4591;
    assign _4546 = _4543[31:1];
    assign _4547 = { _1588,
                     _4546 };
    assign _4539 = _4533[31:1];
    assign _4540 = { _1588,
                     _4539 };
    assign _4542 = _4540 ^ _4591;
    assign _4536 = _4533[31:1];
    assign _4537 = { _1588,
                     _4536 };
    assign _4529 = _4523[31:1];
    assign _4530 = { _1588,
                     _4529 };
    assign _4532 = _4530 ^ _4591;
    assign _4526 = _4523[31:1];
    assign _4527 = { _1588,
                     _4526 };
    assign _4519 = _4513[31:1];
    assign _4520 = { _1588,
                     _4519 };
    assign _4522 = _4520 ^ _4591;
    assign _4516 = _4513[31:1];
    assign _4517 = { _1588,
                     _4516 };
    assign _4510 = _499[127:120];
    assign _4509 = _499[119:112];
    assign _4508 = _499[111:104];
    assign _4507 = _499[103:96];
    assign _4506 = _499[95:88];
    assign _4505 = _499[87:80];
    assign _4504 = _499[79:72];
    assign _4503 = _499[71:64];
    assign _4502 = _499[63:56];
    assign _4501 = _499[55:48];
    assign _4500 = _499[47:40];
    assign _4499 = _499[39:32];
    assign _4498 = _499[31:24];
    assign _4497 = _499[23:16];
    assign _4496 = _499[15:8];
    assign _4495 = _499[7:0];
    assign _4493 = 4'b0001;
    assign _4492 = f_sw_cnt[3:0];
    assign _4494 = _4492 - _4493;
    always @* begin
        case (_4494)
        0:
            _4511 = _4495;
        1:
            _4511 = _4496;
        2:
            _4511 = _4497;
        3:
            _4511 = _4498;
        4:
            _4511 = _4499;
        5:
            _4511 = _4500;
        6:
            _4511 = _4501;
        7:
            _4511 = _4502;
        8:
            _4511 = _4503;
        9:
            _4511 = _4504;
        10:
            _4511 = _4505;
        11:
            _4511 = _4506;
        12:
            _4511 = _4507;
        13:
            _4511 = _4508;
        14:
            _4511 = _4509;
        default:
            _4511 = _4510;
        endcase
    end
    assign _4512 = { _580,
                     _4511 };
    assign _4489 = f_sw_cnt == _1603;
    assign _4490 = ~ _4489;
    assign _4594 = _4490 ? _4593 : _4487;
    assign _4487 = _4482 ? _6863 : _4485;
    assign _4595 = f_sweeping ? _4594 : _4487;
    assign _178 = _4595;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4485 <= _6863;
        else
            _4485 <= _178;
    end
    assign _4513 = _4485 ^ _4512;
    assign _4514 = _4513[0:0];
    assign _4523 = _4514 ? _4522 : _4517;
    assign _4524 = _4523[0:0];
    assign _4533 = _4524 ? _4532 : _4527;
    assign _4534 = _4533[0:0];
    assign _4543 = _4534 ? _4542 : _4537;
    assign _4544 = _4543[0:0];
    assign _4553 = _4544 ? _4552 : _4547;
    assign _4554 = _4553[0:0];
    assign _4563 = _4554 ? _4562 : _4557;
    assign _4564 = _4563[0:0];
    assign _4573 = _4564 ? _4572 : _4567;
    assign _4574 = _4573[0:0];
    assign _4583 = _4574 ? _4582 : _4577;
    assign _4584 = _4583[0:0];
    assign _4593 = _4584 ? _4592 : _4587;
    assign _6864 = _4593 ^ _6863;
    assign f_sw_match = _6864 == _177;
    assign _6866 = f_sw_last ? f_sw_match : _6862;
    assign _6868 = _6850 ? _1588 : _6866;
    assign _6857 = f_store_we | _181;
    assign _6858 = _6857 | f_spec_we;
    assign _6860 = _6858 ? _1588 : f_image_valid;
    assign _6862 = _4482 ? _1588 : _6860;
    assign _4598 = 13'b0000000000001;
    assign _4599 = f_sw_cnt + _4598;
    assign _4597 = _4482 ? _1603 : f_sw_cnt;
    assign _4600 = f_sweeping ? _4599 : _4597;
    assign _179 = _4600;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_sw_cnt <= _1603;
        else
            f_sw_cnt <= _179;
    end
    assign f_sw_last = f_sw_cnt == _1867;
    assign _6853 = f_sw_last ? _1588 : _6846;
    assign _181 = host_crc_expect_we;
    assign _6847 = _527 | _416;
    assign _6848 = _6847 | _181;
    assign _6849 = _6848 | f_spec_we;
    assign _6850 = f_sweeping & _6849;
    assign _6855 = _6850 ? _1588 : _6853;
    assign _4481 = ~ f_sweeping;
    assign _6839 = f_entry_now ? _1757 : _540;
    assign _6835 = _4616 ? _1756 : _540;
    assign _6826 = f_policy == _3120;
    assign _6828 = _6826 ? _4122 : _540;
    assign _6825 = f_policy == _1757;
    assign _6830 = _6825 ? _1756 : _6828;
    assign _6824 = f_policy == _4122;
    assign _6832 = _6824 ? _4122 : _6830;
    assign _6833 = f_viol_now ? _6832 : _540;
    assign _1722 = f_chgmask3 & f_multi_eff;
    assign _1724 = _1722 == _1765;
    assign _1715 = _1670 == _1585;
    assign _1710 = 16'b0000000000000000;
    assign _1711 = _1670 == _1710;
    assign _1712 = _1711 & _1692;
    assign _1709 = _1636 == _1666;
    assign _1713 = _1709 | _1712;
    assign _1716 = _1635 ? _1715 : _1713;
    assign _1706 = _1149[3:0];
    assign _1708 = _1706 == _3111;
    assign _1717 = _1708 | _1716;
    assign _1704 = _1670 == _1585;
    assign _1700 = _1670 == _1710;
    assign _1701 = _1700 & _1692;
    assign _1698 = _1636 == _1666;
    assign _1702 = _1698 | _1701;
    assign _1705 = _1635 ? _1704 : _1702;
    assign _1696 = _1652 == _1585;
    assign _1691 = { _1603,
                     f_adjage3 };
    assign _1692 = _1633 < _1691;
    assign _1689 = _1652 == _1710;
    assign _1693 = _1689 & _1692;
    assign _1687 = _1636 == _1649;
    assign _1694 = _1687 | _1693;
    assign _1697 = _1635 ? _1696 : _1694;
    assign _1686 = _1191[104:103];
    always @* begin
        case (_1686)
        0:
            _1718 = vdd;
        1:
            _1718 = _1697;
        2:
            _1718 = _1705;
        default:
            _1718 = _1717;
        endcase
    end
    assign _1685 = ~ _1122;
    assign _1719 = _1685 | _1718;
    assign _1678 = _1191[62:62];
    assign _1677 = _1675 == _3111;
    assign _1679 = _1677 & _1678;
    assign _1680 = _1679 & f_tx_last;
    assign _1681 = ~ _1680;
    assign _1675 = _1191[61:58];
    always @* begin
        case (_1675)
        0:
            _1682 = _1681;
        1:
            _1682 = _1005;
        2:
            _1682 = _1009;
        3:
            _1682 = _1013;
        4:
            _1682 = f_tx_empty;
        5:
            _1682 = _1017;
        6:
            _1682 = f_flag6;
        7:
            _1682 = f_match_a;
        8:
            _1682 = _1069;
        9:
            _1682 = _1072;
        10:
            _1682 = _1075;
        11:
            _1682 = _1078;
        12:
            _1682 = _1083;
        13:
            _1682 = f_flag13;
        14:
            _1682 = _1106;
        default:
            _1682 = f_flag15;
        endcase
    end
    assign _1683 = _1682 ^ _1678;
    assign _1670 = _1191[57:42];
    assign _1672 = _1670 == _1585;
    assign _1665 = 17'b00000000000000000;
    assign _1660 = _499[73:58];
    assign _1659 = _589[73:58];
    assign _1657 = f_beat == _2736;
    assign _1658 = f_in_fetch & _1657;
    assign _1661 = _1658 ? _1660 : _1659;
    assign _1662 = { gnd,
                     _1661 };
    assign _1663 = _1662 + _1645;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1666 <= _1665;
        else
            _1666 <= _1663;
    end
    assign _1667 = _1666 < _1636;
    assign _1668 = ~ _1667;
    assign _1652 = _1191[41:26];
    assign _1654 = _1652 == _1710;
    assign _1644 = 14'b00000000000000;
    assign _1645 = { _1644,
                     _1572 };
    assign _1641 = _499[57:42];
    assign _1640 = _589[57:42];
    assign _1638 = f_beat == _2736;
    assign _1639 = f_in_fetch & _1638;
    assign _1642 = _1639 ? _1641 : _1640;
    assign _1643 = { gnd,
                     _1642 };
    assign _1646 = _1643 + _1645;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1649 <= _1665;
        else
            _1649 <= _1646;
    end
    assign _1636 = { gnd,
                     _1633 };
    assign _1650 = _1636 < _1649;
    assign _1651 = ~ _1650;
    assign _1655 = _1651 | _1654;
    assign _1669 = _1655 & _1668;
    assign _1578 = _1191[25:24];
    always @* begin
        case (_1578)
        0:
            _1633 = f_clk0;
        1:
            _1633 = _633;
        2:
            _1633 = _636;
        default:
            _1633 = _636;
        endcase
    end
    assign _1635 = _1633 == _1585;
    assign _1673 = _1635 ? _1672 : _1669;
    assign _1627 = f_changed_all & f_chgmask3;
    assign _1629 = _1627 == _1765;
    assign _1630 = ~ _1629;
    assign _1626 = f_chgmask3 == _1765;
    assign _1631 = _1626 | _1630;
    assign _1620 = _1191[7:0];
    assign _1618 = _1191[15:8];
    assign _1619 = f_pins_s ^ _1618;
    assign _1621 = _1619 & _1620;
    assign _1623 = _1621 == _1765;
    assign _1624 = f_valid3 & _1623;
    assign _1632 = _1624 & _1631;
    assign _1674 = _1632 & _1673;
    assign _1684 = _1674 & _1683;
    assign _1720 = _1684 & _1719;
    assign _1721 = f_in_eval & _1720;
    assign _1725 = _1721 & _1724;
    assign f_fire3 = _1725 & _1206;
    assign _1171 = f_chgmask0 & f_multi_eff;
    assign _1173 = _1171 == _1765;
    assign _1159 = _986 == _1585;
    assign _1155 = _986 == _1710;
    assign _1156 = _1155 & _1133;
    assign _1153 = _641 == _982;
    assign _1157 = _1153 | _1156;
    assign _1160 = _639 ? _1159 : _1157;
    assign _1150 = _1149[3:0];
    assign _1152 = _1150 == _3111;
    assign _1161 = _1152 | _1160;
    assign _1145 = _986 == _1585;
    assign _1141 = _986 == _1710;
    assign _1142 = _1141 & _1133;
    assign _1139 = _641 == _982;
    assign _1143 = _1139 | _1142;
    assign _1146 = _639 ? _1145 : _1143;
    assign _1137 = _968 == _1585;
    assign _1132 = { _1603,
                     f_adjage0 };
    assign _1133 = _637 < _1132;
    assign _1127 = _968 == _1710;
    assign _1134 = _1127 & _1133;
    assign _1125 = _641 == _965;
    assign _1135 = _1125 | _1134;
    assign _1138 = _639 ? _1137 : _1135;
    assign _1124 = _600[104:103];
    always @* begin
        case (_1124)
        0:
            _1162 = vdd;
        1:
            _1162 = _1138;
        2:
            _1162 = _1146;
        default:
            _1162 = _1161;
        endcase
    end
    assign _1123 = ~ _1122;
    assign _1163 = _1123 | _1162;
    assign _994 = _600[62:62];
    assign _993 = _991 == _3111;
    assign _995 = _993 & _994;
    assign _999 = _995 & f_tx_last;
    assign _1000 = ~ _999;
    assign _991 = _600[61:58];
    always @* begin
        case (_991)
        0:
            _1115 = _1000;
        1:
            _1115 = _1005;
        2:
            _1115 = _1009;
        3:
            _1115 = _1013;
        4:
            _1115 = f_tx_empty;
        5:
            _1115 = _1017;
        6:
            _1115 = f_flag6;
        7:
            _1115 = f_match_a;
        8:
            _1115 = _1069;
        9:
            _1115 = _1072;
        10:
            _1115 = _1075;
        11:
            _1115 = _1078;
        12:
            _1115 = _1083;
        13:
            _1115 = f_flag13;
        14:
            _1115 = _1106;
        default:
            _1115 = f_flag15;
        endcase
    end
    assign _1116 = _1115 ^ _994;
    assign _986 = _600[57:42];
    assign _988 = _986 == _1585;
    assign _976 = _499[121:106];
    assign _975 = _598[121:106];
    assign _973 = f_beat == _2766;
    assign _974 = f_in_fetch & _973;
    assign _977 = _974 ? _976 : _975;
    assign _978 = { gnd,
                    _977 };
    assign _979 = _978 + _961;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _982 <= _1665;
        else
            _982 <= _979;
    end
    assign _983 = _982 < _641;
    assign _984 = ~ _983;
    assign _968 = _600[41:26];
    assign _970 = _968 == _1710;
    assign _961 = { _1644,
                    _960 };
    assign _651 = _499[105:90];
    assign _650 = _598[105:90];
    assign _648 = f_beat == _2766;
    assign _649 = f_in_fetch & _648;
    assign _652 = _649 ? _651 : _650;
    assign _653 = { gnd,
                    _652 };
    assign _962 = _653 + _961;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _965 <= _1665;
        else
            _965 <= _962;
    end
    assign _641 = { gnd,
                    _637 };
    assign _966 = _641 < _965;
    assign _967 = ~ _966;
    assign _971 = _967 | _970;
    assign _985 = _971 & _984;
    assign _627 = _600[25:24];
    always @* begin
        case (_627)
        0:
            _637 = f_clk0;
        1:
            _637 = _633;
        2:
            _637 = _636;
        default:
            _637 = _636;
        endcase
    end
    assign _639 = _637 == _1585;
    assign _989 = _639 ? _988 : _985;
    assign _621 = f_changed_all & f_chgmask0;
    assign _623 = _621 == _1765;
    assign _624 = ~ _623;
    assign _611 = f_chgmask0 == _1765;
    assign _625 = _611 | _624;
    assign _604 = _600[7:0];
    assign _602 = _600[15:8];
    assign _603 = f_pins_s ^ _602;
    assign _605 = _603 & _604;
    assign _607 = _605 == _1765;
    assign _588 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6809 = f_beat + _2766;
    assign _1736 = 6'b000000;
    assign _183 = host_start_loc;
    assign _4617 = _4616 ? _4614 : _1737;
    assign _185 = host_recover_loc;
    assign _4604 = _2674 ? _185 : _4603;
    assign _186 = _4604;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4603 <= _1736;
        else
            _4603 <= _186;
    end
    assign _4607 = f_policy == _1757;
    assign _4608 = _4607 ? _4603 : _1737;
    assign _4609 = f_viol_now ? _4608 : _1737;
    assign _4618 = _1727 ? _4617 : _4609;
    assign _4605 = _540 == _1757;
    assign _4619 = _4605 ? _4618 : _1737;
    assign _4620 = _2674 ? _183 : _4619;
    assign _187 = _4620;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1737 <= _1736;
        else
            _1737 <= _187;
    end
    assign _4613 = _1191[110:105];
    assign _4612 = _1185[110:105];
    assign _4611 = _1179[110:105];
    assign _4610 = _600[110:105];
    always @* begin
        case (f_winner)
        0:
            _4614 = _4610;
        1:
            _4614 = _4611;
        2:
            _4614 = _4612;
        default:
            _4614 = _4613;
        endcase
    end
    assign _4615 = _4614 == _1737;
    assign _4616 = ~ _4615;
    assign _6805 = _4616 ? _1596 : f_beat;
    assign _6800 = f_policy == _1757;
    assign _6802 = _6800 ? _1596 : f_beat;
    assign _3181 = f_changed_all & f_watch;
    assign _3183 = _3181 == _1765;
    assign _3184 = ~ _3183;
    assign _3179 = ~ _1727;
    assign _3180 = f_in_eval & _3179;
    assign f_unexp_now = _3180 & _3184;
    assign _4624 = ~ f_amb_now;
    assign _4625 = _3178 & _4624;
    assign _4627 = _4625 ? _2678 : _4623;
    assign _4628 = _1727 ? _4623 : _4627;
    assign _4623 = f_act_en ? _1588 : _3176;
    assign _4621 = _540 == _1757;
    assign _4629 = _4621 ? _4628 : _4623;
    assign _188 = _4629;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _3176 <= _1588;
        else
            _3176 <= _188;
    end
    assign _3177 = ~ _3176;
    assign _6794 = { _1603,
                     _6669 };
    assign _6790 = f_pre_fix & f_tick;
    assign _6789 = 15'b000000000000000;
    assign _6791 = { _6789,
                     _6790 };
    assign _6786 = 16'b0000000000000001;
    assign _6787 = f_clk0 + _6786;
    assign _6783 = f_clk0 == _1585;
    assign _6784 = ~ _6783;
    assign _6785 = f_tick & _6784;
    assign _6788 = _6785 ? _6787 : f_clk0;
    assign _6780 = f_ent_rst[0:0];
    assign _6781 = f_pre_fix & _6780;
    assign _6792 = _6781 ? _6791 : _6788;
    assign _6646 = _670[26:24];
    assign _6644 = _1191[93:91];
    assign _6643 = _1185[93:91];
    assign _6642 = _1179[93:91];
    assign _6641 = _600[93:91];
    assign _1517 = f_chgmask2 & f_multi_eff;
    assign _1519 = _1517 == _1765;
    assign _1510 = _1462 == _1585;
    assign _1506 = _1462 == _1710;
    assign _1507 = _1506 & _1487;
    assign _1504 = _1384 == _1458;
    assign _1508 = _1504 | _1507;
    assign _1511 = _1383 ? _1510 : _1508;
    assign _1501 = _1149[3:0];
    assign _1503 = _1501 == _3111;
    assign _1512 = _1503 | _1511;
    assign _1499 = _1462 == _1585;
    assign _1495 = _1462 == _1710;
    assign _1496 = _1495 & _1487;
    assign _1493 = _1384 == _1458;
    assign _1497 = _1493 | _1496;
    assign _1500 = _1383 ? _1499 : _1497;
    assign _1491 = _1444 == _1585;
    assign _1486 = { _1603,
                     f_adjage2 };
    assign _1487 = _1381 < _1486;
    assign _1481 = _1444 == _1710;
    assign _1488 = _1481 & _1487;
    assign _1479 = _1384 == _1441;
    assign _1489 = _1479 | _1488;
    assign _1492 = _1383 ? _1491 : _1489;
    assign _1478 = _1185[104:103];
    always @* begin
        case (_1478)
        0:
            _1513 = vdd;
        1:
            _1513 = _1492;
        2:
            _1513 = _1500;
        default:
            _1513 = _1512;
        endcase
    end
    assign _1477 = ~ _1122;
    assign _1514 = _1477 | _1513;
    assign _1470 = _1185[62:62];
    assign _1469 = _1467 == _3111;
    assign _1471 = _1469 & _1470;
    assign _1472 = _1471 & f_tx_last;
    assign _1473 = ~ _1472;
    assign _1467 = _1185[61:58];
    always @* begin
        case (_1467)
        0:
            _1474 = _1473;
        1:
            _1474 = _1005;
        2:
            _1474 = _1009;
        3:
            _1474 = _1013;
        4:
            _1474 = f_tx_empty;
        5:
            _1474 = _1017;
        6:
            _1474 = f_flag6;
        7:
            _1474 = f_match_a;
        8:
            _1474 = _1069;
        9:
            _1474 = _1072;
        10:
            _1474 = _1075;
        11:
            _1474 = _1078;
        12:
            _1474 = _1083;
        13:
            _1474 = f_flag13;
        14:
            _1474 = _1106;
        default:
            _1474 = f_flag15;
        endcase
    end
    assign _1475 = _1474 ^ _1470;
    assign _1462 = _1185[57:42];
    assign _1464 = _1462 == _1585;
    assign _1452 = _499[89:74];
    assign _1451 = _592[89:74];
    assign _1449 = f_beat == _3487;
    assign _1450 = f_in_fetch & _1449;
    assign _1453 = _1450 ? _1452 : _1451;
    assign _1454 = { gnd,
                     _1453 };
    assign _1455 = _1454 + _1437;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1458 <= _1665;
        else
            _1458 <= _1455;
    end
    assign _1459 = _1458 < _1384;
    assign _1460 = ~ _1459;
    assign _1444 = _1185[41:26];
    assign _1446 = _1444 == _1710;
    assign _1437 = { _1644,
                     _1436 };
    assign _1389 = _499[73:58];
    assign _1388 = _592[73:58];
    assign _1386 = f_beat == _3487;
    assign _1387 = f_in_fetch & _1386;
    assign _1390 = _1387 ? _1389 : _1388;
    assign _1391 = { gnd,
                     _1390 };
    assign _1438 = _1391 + _1437;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1441 <= _1665;
        else
            _1441 <= _1438;
    end
    assign _1384 = { gnd,
                     _1381 };
    assign _1442 = _1384 < _1441;
    assign _1443 = ~ _1442;
    assign _1447 = _1443 | _1446;
    assign _1461 = _1447 & _1460;
    assign _1380 = _1185[25:24];
    always @* begin
        case (_1380)
        0:
            _1381 = f_clk0;
        1:
            _1381 = _633;
        2:
            _1381 = _636;
        default:
            _1381 = _636;
        endcase
    end
    assign _1383 = _1381 == _1585;
    assign _1465 = _1383 ? _1464 : _1461;
    assign _1374 = f_changed_all & f_chgmask2;
    assign _1376 = _1374 == _1765;
    assign _1377 = ~ _1376;
    assign _1373 = f_chgmask2 == _1765;
    assign _1378 = _1373 | _1377;
    assign _1367 = _1185[7:0];
    assign _1365 = _1185[15:8];
    assign _1366 = f_pins_s ^ _1365;
    assign _1368 = _1366 & _1367;
    assign _1370 = _1368 == _1765;
    assign _1371 = f_valid2 & _1370;
    assign _1379 = _1371 & _1378;
    assign _1466 = _1379 & _1465;
    assign _1476 = _1466 & _1475;
    assign _1515 = _1476 & _1514;
    assign _1516 = f_in_eval & _1515;
    assign _1520 = _1516 & _1519;
    assign f_fire2 = _1520 & _1206;
    assign _1524 = f_fire2 ? _1757 : _3120;
    assign f_policy = _670[59:58];
    assign _1205 = f_policy == _1756;
    assign f_valid3 = _1191[111:111];
    assign _1195 = f_valid3 ? f_chgmask3 : _1765;
    assign f_valid2 = _1185[111:111];
    assign _1189 = f_valid2 ? f_chgmask2 : _1765;
    assign _1183 = f_valid1 ? f_chgmask1 : _1765;
    assign _1177 = f_valid0 ? f_chgmask0 : _1765;
    assign _1178 = f_watch | _1177;
    assign _1184 = _1178 | _1183;
    assign _1190 = _1184 | _1189;
    assign f_relevant = _1190 | _1195;
    assign _1197 = f_multi_eff & f_relevant;
    assign _1199 = _1197 == _1765;
    assign _1200 = ~ _1199;
    assign f_amb_now = f_in_eval & _1200;
    assign _1202 = ~ f_amb_now;
    assign _1206 = _1202 | _1205;
    assign _1169 = f_changed & f_chg_now;
    assign _4634 = f_changed & f_chg_now;
    assign _4635 = _1168 | _4634;
    assign _4631 = _540 == _1757;
    assign _4633 = _4631 ? _1765 : _1168;
    assign _4630 = _540 == _1756;
    assign _4636 = _4630 ? _4635 : _4633;
    assign _4638 = _2674 ? _1765 : _4636;
    assign _189 = _4638;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1168 <= _1765;
        else
            _1168 <= _189;
    end
    assign f_multi_eff = _1168 | _1169;
    assign _1360 = f_chgmask1 & f_multi_eff;
    assign _1362 = _1360 == _1765;
    assign _1353 = _1305 == _1585;
    assign _1349 = _1305 == _1710;
    assign _1350 = _1349 & _1330;
    assign _1347 = _1227 == _1301;
    assign _1351 = _1347 | _1350;
    assign _1354 = _1226 ? _1353 : _1351;
    assign _1147 = 16'b1010110011100001;
    assign _4643 = _1149[10:10];
    assign _4642 = _1149[12:12];
    assign _4644 = _4642 ^ _4643;
    assign _4641 = _1149[13:13];
    assign _4645 = _4641 ^ _4644;
    assign _4640 = _1149[15:15];
    assign _4646 = _4640 ^ _4645;
    assign _4639 = _1149[14:0];
    assign _4647 = { _4639,
                     _4646 };
    assign _190 = _4647;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1149 <= _1147;
        else
            _1149 <= _190;
    end
    assign _1344 = _1149[3:0];
    assign _1346 = _1344 == _3111;
    assign _1355 = _1346 | _1354;
    assign _1342 = _1305 == _1585;
    assign _1338 = _1305 == _1710;
    assign _1339 = _1338 & _1330;
    assign _1336 = _1227 == _1301;
    assign _1340 = _1336 | _1339;
    assign _1343 = _1226 ? _1342 : _1340;
    assign _1334 = _1287 == _1585;
    assign _1329 = { _1603,
                     f_adjage1 };
    assign _1330 = _1224 < _1329;
    assign _1324 = _1287 == _1710;
    assign _1331 = _1324 & _1330;
    assign _1322 = _1227 == _1284;
    assign _1332 = _1322 | _1331;
    assign _1335 = _1226 ? _1334 : _1332;
    assign _1321 = _1179[104:103];
    always @* begin
        case (_1321)
        0:
            _1356 = vdd;
        1:
            _1356 = _1335;
        2:
            _1356 = _1343;
        default:
            _1356 = _1355;
        endcase
    end
    assign _192 = host_role;
    assign _4648 = _2674 ? _192 : _1120;
    assign _193 = _4648;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1120 <= _4122;
        else
            _1120 <= _193;
    end
    assign _1122 = _1120 == _1757;
    assign _1320 = ~ _1122;
    assign _1357 = _1320 | _1356;
    assign _195 = host_match_b;
    assign _1110 = f_rx_sr ^ _195;
    assign _1111 = _1110 & _213;
    assign _1113 = _1111 == _1765;
    assign _4652 = _2824 ? _2678 : _4650;
    assign _4650 = _2790 ? _2678 : _1109;
    assign _4653 = _2493 ? _4652 : _4650;
    assign _4655 = _2539 ? _1588 : _4653;
    assign _4657 = _2775 ? _1588 : _4655;
    assign _196 = _4657;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1109 <= _1588;
        else
            _1109 <= _196;
    end
    assign f_flag15 = _217 ? _1113 : _1109;
    assign _5155 = _4676[7:0];
    assign _5156 = _5155 == _4954;
    assign _5121 = _4676[7:0];
    assign _5122 = _5121 + _4954;
    assign _5123 = { _1765,
                     _5122 };
    assign _5117 = 16'b1010000000000001;
    assign _5115 = _5109[15:1];
    assign _5116 = { _1588,
                     _5115 };
    assign _5118 = _5116 ^ _5117;
    assign _5112 = _5109[15:1];
    assign _5113 = { _1588,
                     _5112 };
    assign _5105 = _5099[15:1];
    assign _5106 = { _1588,
                     _5105 };
    assign _5108 = _5106 ^ _5117;
    assign _5102 = _5099[15:1];
    assign _5103 = { _1588,
                     _5102 };
    assign _5095 = _5089[15:1];
    assign _5096 = { _1588,
                     _5095 };
    assign _5098 = _5096 ^ _5117;
    assign _5092 = _5089[15:1];
    assign _5093 = { _1588,
                     _5092 };
    assign _5085 = _5079[15:1];
    assign _5086 = { _1588,
                     _5085 };
    assign _5088 = _5086 ^ _5117;
    assign _5082 = _5079[15:1];
    assign _5083 = { _1588,
                     _5082 };
    assign _5075 = _5069[15:1];
    assign _5076 = { _1588,
                     _5075 };
    assign _5078 = _5076 ^ _5117;
    assign _5072 = _5069[15:1];
    assign _5073 = { _1588,
                     _5072 };
    assign _5065 = _5059[15:1];
    assign _5066 = { _1588,
                     _5065 };
    assign _5068 = _5066 ^ _5117;
    assign _5062 = _5059[15:1];
    assign _5063 = { _1588,
                     _5062 };
    assign _5055 = _5049[15:1];
    assign _5056 = { _1588,
                     _5055 };
    assign _5058 = _5056 ^ _5117;
    assign _5052 = _5049[15:1];
    assign _5053 = { _1588,
                     _5052 };
    assign _5045 = _5039[15:1];
    assign _5046 = { _1588,
                     _5045 };
    assign _5048 = _5046 ^ _5117;
    assign _5042 = _5039[15:1];
    assign _5043 = { _1588,
                     _5042 };
    assign _5038 = { _1765,
                     _4954 };
    assign _5039 = _4676 ^ _5038;
    assign _5040 = _5039[0:0];
    assign _5049 = _5040 ? _5048 : _5043;
    assign _5050 = _5049[0:0];
    assign _5059 = _5050 ? _5058 : _5053;
    assign _5060 = _5059[0:0];
    assign _5069 = _5060 ? _5068 : _5063;
    assign _5070 = _5069[0:0];
    assign _5079 = _5070 ? _5078 : _5073;
    assign _5080 = _5079[0:0];
    assign _5089 = _5080 ? _5088 : _5083;
    assign _5090 = _5089[0:0];
    assign _5099 = _5090 ? _5098 : _5093;
    assign _5100 = _5099[0:0];
    assign _5109 = _5100 ? _5108 : _5103;
    assign _5110 = _5109[0:0];
    assign _5119 = _5110 ? _5118 : _5113;
    assign _5033 = 8'b00000111;
    assign _5030 = _5025[6:0];
    assign _5032 = { _5030,
                     _1588 };
    assign _5034 = _5032 ^ _5033;
    assign _5027 = _5025[6:0];
    assign _5029 = { _5027,
                     _1588 };
    assign _5020 = _5015[6:0];
    assign _5022 = { _5020,
                     _1588 };
    assign _5024 = _5022 ^ _5033;
    assign _5017 = _5015[6:0];
    assign _5019 = { _5017,
                     _1588 };
    assign _5010 = _5005[6:0];
    assign _5012 = { _5010,
                     _1588 };
    assign _5014 = _5012 ^ _5033;
    assign _5007 = _5005[6:0];
    assign _5009 = { _5007,
                     _1588 };
    assign _5000 = _4995[6:0];
    assign _5002 = { _5000,
                     _1588 };
    assign _5004 = _5002 ^ _5033;
    assign _4997 = _4995[6:0];
    assign _4999 = { _4997,
                     _1588 };
    assign _4990 = _4985[6:0];
    assign _4992 = { _4990,
                     _1588 };
    assign _4994 = _4992 ^ _5033;
    assign _4987 = _4985[6:0];
    assign _4989 = { _4987,
                     _1588 };
    assign _4980 = _4975[6:0];
    assign _4982 = { _4980,
                     _1588 };
    assign _4984 = _4982 ^ _5033;
    assign _4977 = _4975[6:0];
    assign _4979 = { _4977,
                     _1588 };
    assign _4970 = _4965[6:0];
    assign _4972 = { _4970,
                     _1588 };
    assign _4974 = _4972 ^ _5033;
    assign _4967 = _4965[6:0];
    assign _4969 = { _4967,
                     _1588 };
    assign _4960 = _4955[6:0];
    assign _4962 = { _4960,
                     _1588 };
    assign _4964 = _4962 ^ _5033;
    assign _4957 = _4955[6:0];
    assign _4959 = { _4957,
                     _1588 };
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4953 <= _1765;
        else
            _4953 <= _4950;
    end
    assign _4679 = _202[2:2];
    assign _4954 = _4679 ? _4953 : f_eng_d;
    assign _4678 = _4676[7:0];
    assign _4955 = _4678 ^ _4954;
    assign _4956 = _4955[7:7];
    assign _4965 = _4956 ? _4964 : _4959;
    assign _4966 = _4965[7:7];
    assign _4975 = _4966 ? _4974 : _4969;
    assign _4976 = _4975[7:7];
    assign _4985 = _4976 ? _4984 : _4979;
    assign _4986 = _4985[7:7];
    assign _4995 = _4986 ? _4994 : _4989;
    assign _4996 = _4995[7:7];
    assign _5005 = _4996 ? _5004 : _4999;
    assign _5006 = _5005[7:7];
    assign _5015 = _5006 ? _5014 : _5009;
    assign _5016 = _5015[7:7];
    assign _5025 = _5016 ? _5024 : _5019;
    assign _5026 = _5025[7:7];
    assign _5035 = _5026 ? _5034 : _5029;
    assign _5036 = { _1765,
                     _5035 };
    assign _4672 = _4658 == _1757;
    assign _4675 = _4672 ? _1585 : _1710;
    assign _5127 = _4658 == _4122;
    assign _5129 = _5127 ? _1710 : _4675;
    assign _5125 = _4667 ? _5124 : _2685;
    assign _5130 = _4661 ? _5129 : _5125;
    assign _197 = _5130;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2685 <= _1710;
        else
            _2685 <= _197;
    end
    assign _5146 = _4667 ? _1588 : _4670;
    assign _5142 = f_w_rx_pin[2:2];
    assign _5140 = f_w_rx_op == _4122;
    assign _5141 = _1727 & _5140;
    assign _5143 = _5141 & _5142;
    assign _5138 = _5137 | _295;
    assign _5144 = _5138 | _5143;
    assign _5148 = _5144 ? _2678 : _5146;
    assign _5150 = _4661 ? _1588 : _5148;
    assign _198 = _5150;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4670 <= _1588;
        else
            _4670 <= _198;
    end
    assign _4676 = _4670 ? _4675 : _2685;
    always @* begin
        case (_4658)
        0:
            _5124 = _4676;
        1:
            _5124 = _5036;
        2:
            _5124 = _5119;
        default:
            _5124 = _5123;
        endcase
    end
    assign _5154 = _5124 == _1710;
    assign _5152 = _4658 == _3120;
    assign _5157 = _5152 ? _5156 : _5154;
    assign _4663 = f_act_en & _3386;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4666 <= _1588;
        else
            _4666 <= _4663;
    end
    assign _4662 = _202[2:2];
    assign _4667 = _4662 ? _4666 : f_eng_push;
    assign _5158 = _4667 ? _5157 : _1105;
    assign _4658 = _202[1:0];
    assign _4660 = _4658 == _4122;
    assign _4661 = _2674 | _4660;
    assign _5160 = _4661 ? _1588 : _5158;
    assign _199 = _5160;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1105 <= _1588;
        else
            _1105 <= _199;
    end
    assign _5174 = _5172 ? _2678 : _1102;
    assign _5175 = _2502 ? _5174 : _1102;
    assign _5176 = _2824 ? _1102 : _5175;
    assign _5177 = _2493 ? _5176 : _1102;
    assign _5179 = _2539 ? _1588 : _5177;
    assign _5181 = _2775 ? _1588 : _5179;
    assign _200 = _5181;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1102 <= _1588;
        else
            _1102 <= _200;
    end
    assign _202 = host_crc_cfg;
    assign _1096 = _202[1:0];
    assign _1098 = _1096 == _4122;
    assign _1099 = ~ _1098;
    assign _1106 = _1099 ? _1105 : _1102;
    assign _5182 = _2939 ? _4737 : f_prev_rx;
    assign _5184 = _2674 ? _1765 : _5182;
    assign _203 = _5184;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_prev_rx <= _1765;
        else
            f_prev_rx <= _203;
    end
    assign _1090 = ~ f_prev_rx;
    assign _1091 = f_rx_sr ^ _1090;
    assign _1092 = _1091 & _213;
    assign _1094 = _1092 == _1765;
    assign _5229 = 32'b11000111000001001101110101111011;
    assign _5230 = g_crc_0 == _5229;
    assign _5224 = g_crc_0[31:16];
    assign _5225 = _5224 ^ _352;
    assign _5226 = _5225 & _350;
    assign _5228 = _5226 == _1710;
    assign _5231 = _348 ? _5230 : _5228;
    assign _5199 = _2815 == _5198;
    assign _5200 = ~ _5199;
    assign _5202 = _5193 ? _5201 : g_crc_bad;
    assign _5203 = _2502 ? _5202 : g_crc_bad;
    assign _5204 = _2824 ? g_crc_bad : _5203;
    assign _5205 = _2493 ? _5204 : g_crc_bad;
    assign _5207 = _2539 ? _1588 : _5205;
    assign _204 = _5207;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_crc_bad <= _1588;
        else
            g_crc_bad <= _204;
    end
    assign _5201 = g_crc_bad | _5200;
    assign _5218 = ~ _5201;
    assign _5216 = 6'b000001;
    assign _5217 = g_left == _5216;
    assign _5219 = _5217 ? _5218 : _1086;
    assign _5220 = _5193 ? _5219 : _1086;
    assign _5221 = _2502 ? _5220 : _1086;
    assign _5222 = _2824 ? _1086 : _5221;
    assign _5223 = _2493 ? _5222 : _1086;
    assign _5211 = ~ _2775;
    assign _5209 = ~ _2539;
    assign _5208 = g_rx_push & _366;
    assign _5210 = _5208 & _5209;
    assign _5212 = _5210 & _5211;
    assign _205 = _5212;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_resid_chk <= _1588;
        else
            g_resid_chk <= _205;
    end
    assign _5232 = g_resid_chk ? _5231 : _5223;
    assign _5234 = _2539 ? _1588 : _5232;
    assign _5236 = _2775 ? _1588 : _5234;
    assign _206 = _5236;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1086 <= _1588;
        else
            _1086 <= _206;
    end
    assign f_flag13 = _217 ? _1094 : _1086;
    assign _5240 = _2765 ? _2678 : _5238;
    assign _5238 = _2731 ? _2678 : _1078;
    assign _5241 = _2183 ? _5240 : _5238;
    assign _5243 = _2229 ? _1588 : _5241;
    assign _5245 = _2716 ? _1588 : _5243;
    assign _207 = _5245;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1078 <= _1588;
        else
            _1078 <= _207;
    end
    assign _5259 = _5257 ? _2678 : _1075;
    assign _5260 = _2192 ? _5259 : _1075;
    assign _5261 = _2765 ? _1075 : _5260;
    assign _5262 = _2183 ? _5261 : _1075;
    assign _5264 = _2229 ? _1588 : _5262;
    assign _5266 = _2716 ? _1588 : _5264;
    assign _208 = _5266;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1075 <= _1588;
        else
            _1075 <= _208;
    end
    assign _5312 = g_crc == _5229;
    assign _5306 = g_crc[31:16];
    assign _5307 = _5306 ^ _440;
    assign _5308 = _5307 & _438;
    assign _5310 = _5308 == _1710;
    assign _5313 = _436 ? _5312 : _5310;
    assign _5281 = _2756 == _5280;
    assign _5282 = ~ _5281;
    assign _5284 = _5275 ? _5283 : g_crc_bad_0;
    assign _5285 = _2192 ? _5284 : g_crc_bad_0;
    assign _5286 = _2765 ? g_crc_bad_0 : _5285;
    assign _5287 = _2183 ? _5286 : g_crc_bad_0;
    assign _5289 = _2229 ? _1588 : _5287;
    assign _209 = _5289;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_crc_bad_0 <= _1588;
        else
            g_crc_bad_0 <= _209;
    end
    assign _5283 = g_crc_bad_0 | _5282;
    assign _5300 = ~ _5283;
    assign _5299 = g_left_0 == _5216;
    assign _5301 = _5299 ? _5300 : _1072;
    assign _5302 = _5275 ? _5301 : _1072;
    assign _5303 = _2192 ? _5302 : _1072;
    assign _5304 = _2765 ? _1072 : _5303;
    assign _5305 = _2183 ? _5304 : _1072;
    assign _5293 = ~ _2716;
    assign _5291 = ~ _2229;
    assign _5290 = g_rx_push_0 & _456;
    assign _5292 = _5290 & _5291;
    assign _5294 = _5292 & _5293;
    assign _210 = _5294;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_resid_chk_0 <= _1588;
        else
            g_resid_chk_0 <= _210;
    end
    assign _5314 = g_resid_chk_0 ? _5313 : _5305;
    assign _5316 = _2229 ? _1588 : _5314;
    assign _5318 = _2716 ? _1588 : _5316;
    assign _211 = _5318;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1072 <= _1588;
        else
            _1072 <= _211;
    end
    assign _213 = host_match_mask;
    assign _1060 = 8'b11111110;
    assign _1061 = _217 ? _213 : _1060;
    assign _215 = host_match_addr;
    assign _1056 = _215[6:0];
    assign _1057 = { _1056,
                     gnd };
    assign _217 = host_match8;
    assign _1058 = _217 ? _215 : _1057;
    assign _1059 = f_rx_sr ^ _1058;
    assign _1062 = _1059 & _1061;
    assign f_match_a = _1062 == _1765;
    assign _1052 = _1038[7:7];
    assign _1050 = _1038[6:6];
    assign _1048 = _1038[5:5];
    assign _1046 = _1038[4:4];
    assign _1044 = _1038[3:3];
    assign _1042 = _1038[2:2];
    assign _1040 = _1038[1:1];
    assign _5333 = f_w_rx_op == _1757;
    assign _5331 = f_w_rx_op == _1756;
    assign _5334 = _5331 | _5333;
    assign _5335 = _1727 & _5334;
    assign _5382 = _5335 ? _5381 : _1765;
    assign _5384 = _5329 ? _1765 : _5382;
    assign _218 = _5384;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1038 <= _1765;
        else
            _1038 <= _218;
    end
    assign _1039 = _1038[0:0];
    assign _1041 = _1039 ^ _1040;
    assign _1043 = _1041 ^ _1042;
    assign _1045 = _1043 ^ _1044;
    assign _1047 = _1045 ^ _1046;
    assign _1049 = _1047 ^ _1048;
    assign _1051 = _1049 ^ _1050;
    assign _1053 = _1051 ^ _1052;
    assign _5325 = f_w_rx_pin[1:1];
    assign _5324 = f_w_rx_op == _3120;
    assign _5326 = _5324 & _5325;
    assign _5321 = f_w_rx_pin[2:2];
    assign _5320 = f_w_rx_op == _4122;
    assign _5322 = _5320 & _5321;
    assign _5327 = _5322 | _5326;
    assign _5328 = _1727 & _5327;
    assign _5329 = _2674 | _5328;
    assign _5386 = _5329 ? _1588 : _1054;
    assign _219 = _5386;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1035 <= _1588;
        else
            _1035 <= _219;
    end
    assign _1054 = _1035 ^ _1053;
    assign _1031 = f_rx_sr[7:7];
    assign _1029 = f_rx_sr[6:6];
    assign _1027 = f_rx_sr[5:5];
    assign _1025 = f_rx_sr[4:4];
    assign _1023 = f_rx_sr[3:3];
    assign _1021 = f_rx_sr[2:2];
    assign _1019 = f_rx_sr[1:1];
    assign _1018 = f_rx_sr[0:0];
    assign _1020 = _1018 ^ _1019;
    assign _1022 = _1020 ^ _1021;
    assign _1024 = _1022 ^ _1023;
    assign _1026 = _1024 ^ _1025;
    assign _1028 = _1026 ^ _1027;
    assign _1030 = _1028 ^ _1029;
    assign _1032 = _1030 ^ _1031;
    assign _221 = host_par_run;
    assign f_flag6 = _221 ? _1054 : _1032;
    assign _5424 = f_rx_used + _5216;
    assign _5422 = f_rx_used - _5216;
    assign _5425 = _4150 ? _5424 : _5422;
    assign _5418 = f_rx_rc - _5216;
    assign _5419 = _4164 ? _5418 : f_rx_rc;
    assign _5414 = ~ _295;
    assign _5408 = ~ f_eng_push;
    assign _5409 = _5137 & _5408;
    assign _5397 = _5137 & f_eng_push;
    assign _5396 = _5395 | _5137;
    assign _5398 = _2949 ? _5397 : _5396;
    assign _5391 = ~ _2949;
    assign _5392 = _5391 & _5137;
    assign _5399 = f_eng_wait ? _5398 : _5392;
    assign _5388 = ~ f_eng_push;
    assign _5387 = ~ f_eng_wait;
    assign _5389 = _5387 & _5388;
    assign _5390 = _295 | _5389;
    assign _5401 = _5390 ? _1588 : _5399;
    assign _222 = _5401;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5395 <= _1588;
        else
            _5395 <= _222;
    end
    assign _5410 = _5395 | _5409;
    assign _5407 = f_eng_wait & _2949;
    assign _5411 = _5407 & _5410;
    assign _5404 = ~ f_eng_push;
    assign _5405 = _5404 | _2949;
    assign _5133 = f_w_rx_pin[1:1];
    assign _5131 = ~ f_entry_now;
    assign _5132 = _2922 & _5131;
    assign _5134 = _5132 & _5133;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5137 <= _1588;
        else
            _5137 <= _5134;
    end
    assign _5402 = ~ f_eng_wait;
    assign _5403 = _5402 & _5137;
    assign _5406 = _5403 & _5405;
    assign _5412 = _5406 | _5411;
    assign _223 = _5412;
    assign _5415 = _223 & _5414;
    assign _5413 = ~ _293;
    assign _5416 = _5413 | _5415;
    assign _5427 = _5416 ? _5426 : _5419;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5430 <= _1736;
        else
            _5430 <= _5427;
    end
    assign f_rx_rc = _5430;
    assign _4146 = f_rx_rc == _1736;
    assign _4163 = ~ _4146;
    assign _226 = host_rx_pop;
    assign _4164 = _226 & _4163;
    assign _4149 = ~ _295;
    assign _4147 = ~ _1017;
    assign _5437 = ~ _5436;
    assign _5433 = f_eng_wait | f_eng_push;
    assign _5431 = _2869 | _2872;
    assign _5432 = _2837 | _5431;
    assign _5434 = _5432 | _5433;
    assign _5438 = _5434 & _5437;
    assign f_rx_push = _5438;
    assign _4148 = f_rx_push & _4147;
    assign _4150 = _4148 & _4149;
    assign _5420 = _4150 ^ _4164;
    assign _5426 = _5420 ? _5425 : f_rx_used;
    assign _5439 = _295 ? _5419 : _5426;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5442 <= _1736;
        else
            _5442 <= _5439;
    end
    assign f_rx_used = _5442;
    assign _1017 = f_rx_used == _3115;
    assign _1013 = f_rx_sr[0:0];
    assign _5462 = f_tx_sr[7:1];
    assign _5463 = { vdd,
                     _5462 };
    assign _5458 = f_tx_sr[7:4];
    assign _5457 = 4'b1111;
    assign _5459 = { _5457,
                     _5458 };
    assign _5455 = f_tx_sr[7:2];
    assign _5456 = { _3120,
                     _5455 };
    assign _5452 = f_tx_sr[7:1];
    assign _5453 = { vdd,
                     _5452 };
    assign _4407 = f_w_rx_pin[1:0];
    assign _4405 = f_w_rx_op == _4122;
    assign _4408 = _4405 ? _4407 : _4122;
    always @* begin
        case (_4408)
        0:
            _5461 = _5453;
        1:
            _5461 = _5456;
        2:
            _5461 = _5459;
        default:
            _5461 = _1763;
        endcase
    end
    assign _5464 = f_entry_now ? _5463 : _5461;
    assign _5450 = _4950[7:7];
    assign _5449 = _4950[6:6];
    assign _5448 = _4950[5:5];
    assign _5447 = _4950[4:4];
    assign _5446 = _4950[3:3];
    assign _5445 = _4950[2:2];
    assign _5444 = _4950[1:1];
    assign _5443 = _4950[0:0];
    assign _5451 = { _5443,
                     _5444,
                     _5445,
                     _5446,
                     _5447,
                     _5448,
                     _5449,
                     _5450 };
    assign _4950 = f_tx_empty ? _1763 : _4948;
    always @* begin
        case (f_a_tx_op)
        0:
            _5465 = f_tx_sr;
        1:
            _5465 = _4950;
        2:
            _5465 = _5451;
        default:
            _5465 = _5464;
        endcase
    end
    assign _5466 = f_act_en ? _5465 : f_tx_sr;
    assign _229 = _5466;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tx_sr <= _1765;
        else
            f_tx_sr <= _229;
    end
    assign _1009 = f_tx_sr[0:0];
    assign _231 = host_cnt_b;
    assign _5477 = _1003 + _2862;
    assign _233 = host_cnt_a;
    assign _235 = host_cnt_updown;
    assign _5478 = _235 ? _5477 : _233;
    assign _5475 = _1003 - _2862;
    assign _5472 = _670[30:29];
    assign _5470 = _1191[99:98];
    assign _5469 = _1185[99:98];
    assign _5468 = _1179[99:98];
    assign _5467 = _600[99:98];
    always @* begin
        case (f_winner)
        0:
            _5471 = _5467;
        1:
            _5471 = _5468;
        2:
            _5471 = _5469;
        default:
            _5471 = _5470;
        endcase
    end
    assign _5473 = f_entry_now ? _5472 : _5471;
    always @* begin
        case (_5473)
        0:
            _5479 = _1003;
        1:
            _5479 = _5475;
        2:
            _5479 = _5478;
        default:
            _5479 = _231;
        endcase
    end
    assign _5480 = f_act_en ? _5479 : _1003;
    assign _236 = _5480;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1003 <= _1765;
        else
            _1003 <= _236;
    end
    assign _1005 = _1003 == _1765;
    assign f_tx_head_mark = _4947[8:8];
    assign _6625 = _485 + _5216;
    assign _6623 = _485 - _5216;
    assign _6626 = _4753 ? _6625 : _6623;
    assign _2839 = _485 == _3115;
    assign _4752 = ~ _2839;
    assign _4749 = ~ _483;
    assign _238 = host_tx_push;
    assign _4750 = _238 & _4749;
    assign _2835 = _463 & _479;
    assign _2836 = ~ _2835;
    assign _2279 = ~ g_rx_push_0;
    assign _2273 = g_bitpos_0 + _2766;
    assign _2268 = ~ _2191;
    assign g_tx_bit = _2258 & _2266;
    assign _2269 = g_tx_bit & _2268;
    assign _2270 = _2269 & g_data_left_0;
    assign _2271 = _2221 | _2270;
    assign _2274 = _2271 ? _2273 : g_bitpos_0;
    assign _2276 = _2274 == _1596;
    assign _2277 = ~ _2276;
    assign _2239 = ~ _436;
    assign _2238 = _2237 & _479;
    assign _2240 = _2238 & _2239;
    assign _2278 = _2240 & _2277;
    assign _2280 = _2278 & _2279;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2283 <= _1588;
        else
            _2283 <= _2280;
    end
    assign _2230 = _2229 & _436;
    assign _2231 = ~ _2230;
    assign _2226 = g_bitpos_0 == _3481;
    assign _2217 = g_cnt_0[5:0];
    assign _2218 = _2217 < _426;
    assign _2219 = ~ _2218;
    assign _2213 = g_cnt_0[15:6];
    assign _2215 = _2213 == _1600;
    assign _2216 = ~ _2215;
    assign _2220 = _2216 | _2219;
    assign _2197 = ~ g_hunt_0;
    assign _6612 = ~ _1985;
    assign _6613 = _479 & _6612;
    assign _6614 = _6613 | _2242;
    assign _6617 = _6614 ? _1756 : _1757;
    assign _6605 = ~ _2266;
    assign _6606 = _2258 & _6605;
    assign _6607 = _1069 | _6606;
    assign _6608 = _6607 | _6597;
    assign _6610 = _6608 ? _1757 : _6604;
    assign _6591 = g_run_0 + _2766;
    assign _6588 = g_run_0 + _2766;
    assign _6584 = vdd == g_last;
    assign _6582 = g_run_0 == _1596;
    assign _6583 = ~ _6582;
    assign _6585 = _6583 & _6584;
    assign _6589 = _6585 ? _6588 : _2766;
    assign _6580 = _466 == _1757;
    assign _6592 = _6580 ? _6591 : _6589;
    assign _6593 = _6592 == _242;
    assign _6574 = g_run_0 + _2766;
    assign _6570 = gnd == g_last;
    assign _6568 = g_run_0 == _1596;
    assign _6569 = ~ _6568;
    assign _6571 = _6569 & _6570;
    assign _6575 = _6571 ? _6574 : _2766;
    assign _6566 = _466 == _1757;
    assign _6577 = _6566 ? _1596 : _6575;
    assign _6578 = _6577 == _242;
    assign _6594 = _2756 ? _6593 : _6578;
    assign _6595 = _2186 & _6594;
    assign _6596 = ~ _6595;
    assign _6562 = g_left_0 == _5216;
    assign _6560 = g_left_0 == _1736;
    assign _6563 = _5275 ? _6562 : _6560;
    assign _6555 = g_cnt_0 + _6786;
    assign _6556 = _6555 == _2210;
    assign _6553 = g_cnt_0 == _2210;
    assign _6557 = _2212 ? _6556 : _6553;
    assign _6551 = ~ _2765;
    assign _6549 = ~ g_hunt_0;
    assign _6550 = _2183 & _6549;
    assign _6552 = _6550 & _6551;
    assign _6558 = _6552 & _6557;
    assign _6564 = _6558 & _6563;
    assign _6597 = _6564 & _6596;
    assign _6599 = _6597 ? _3120 : _6548;
    assign _6601 = _2765 ? _4122 : _6599;
    assign _6545 = _2266 ? _6543 : _3120;
    assign _6539 = _1838 & _2004;
    assign _6541 = _6539 ? _1757 : g_mode_0;
    assign _6543 = _2244 ? _1757 : _6541;
    assign _6546 = _2258 ? _6545 : _6543;
    assign _5511 = _2266 ? _5510 : _5483;
    assign _5512 = _2258 ? _5511 : _5483;
    assign _239 = _5512;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5483 <= _1588;
        else
            _5483 <= _239;
    end
    assign _5524 = ~ _5510;
    assign _5522 = ~ f_lane0_out;
    assign _5523 = _5510 ? f_lane0_out : _5522;
    always @* begin
        case (_473)
        0:
            _5525 = _5510;
        1:
            _5525 = _5523;
        2:
            _5525 = _5524;
        default:
            _5525 = _5510;
        endcase
    end
    assign _5526 = _2266 ? _5525 : _2678;
    assign _5527 = _2258 ? _5526 : f_lane0_out;
    assign _5519 = ~ _2257;
    assign _5516 = _473 == _1757;
    assign _5513 = ~ _479;
    assign _5514 = _1840 & _5513;
    assign _5517 = _5514 & _5516;
    assign _5518 = _5517 & _2182;
    assign _5520 = _5518 & _5519;
    assign _5528 = _5520 ? _5483 : _5527;
    assign _5530 = _2731 ? _2678 : _5528;
    assign _5532 = _2237 ? _2678 : _5530;
    assign _5534 = _2229 ? _2678 : _5532;
    assign _5536 = _2716 ? _2678 : _5534;
    assign _240 = _5536;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _240;
    end
    assign _2729 = _1997 == f_lane0_out;
    assign _2730 = ~ _2729;
    assign _2146 = _2140 == _1710;
    assign _2143 = _2059 == _2140;
    assign _2134 = _452[15:2];
    assign _2135 = { _4122,
                     _2134 };
    assign _2131 = _452[15:1];
    assign _2132 = { _1588,
                     _2131 };
    assign _2136 = _2132 + _2135;
    assign _2128 = _452[15:1];
    assign _2129 = { _1588,
                     _2128 };
    assign _2126 = _479 & _2006;
    assign _2137 = _2126 ? _2136 : _2129;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2140 <= _1710;
        else
            _2140 <= _2137;
    end
    assign _2141 = g_ph_0 == _2140;
    assign _2125 = ~ _2124;
    assign _2142 = _2125 & _2141;
    assign _2144 = _2118 ? _2143 : _2142;
    assign _2147 = _2016 ? _2146 : _2144;
    assign _6527 = ~ _2098;
    assign _6525 = ~ _2745;
    assign _6523 = ~ _1985;
    assign _6524 = _2006 & _6523;
    assign _6526 = _6524 & _6525;
    assign _6528 = _6526 & _6527;
    assign _6521 = ~ _5256;
    assign _6522 = g_hunt_0 & _6521;
    assign _6529 = _6522 & _6528;
    assign _6530 = _2192 ? _6529 : _6520;
    assign _2763 = _2756 == _2762;
    assign _2764 = ~ _2763;
    assign _242 = host_lane0_stuff_len;
    assign _6512 = g_run_0 + _2766;
    assign _6513 = _2756 ? _6512 : _1596;
    assign _6508 = g_run_0 + _2766;
    assign _6504 = _2756 == g_last;
    assign _6502 = g_run_0 == _1596;
    assign _6503 = ~ _6502;
    assign _6505 = _6503 & _6504;
    assign _6509 = _6505 ? _6508 : _2766;
    assign _6500 = _466 == _1757;
    assign _6514 = _6500 ? _6513 : _6509;
    assign _6515 = _2765 ? _6498 : _6514;
    assign _6494 = g_run_0 + _2766;
    assign _6495 = _5510 ? _6494 : _1596;
    assign _6490 = g_run_0 + _2766;
    assign _5539 = _2765 ? _5538 : _2756;
    assign _5537 = _2266 ? _5510 : g_last;
    assign _5538 = _2258 ? _5537 : g_last;
    assign _5540 = _2183 ? _5539 : _5538;
    assign _5542 = _2229 ? _2678 : _5540;
    assign _243 = _5542;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_last <= vdd;
        else
            g_last <= _243;
    end
    assign _2761 = ~ g_last;
    assign _2758 = _466 == _1756;
    assign _2762 = _2758 ? _2761 : gnd;
    assign _5507 = _5499[7:7];
    assign _5506 = _5499[6:6];
    assign _5505 = _5499[5:5];
    assign _5504 = _5499[4:4];
    assign _5503 = _5499[3:3];
    assign _5502 = _5499[2:2];
    assign _5501 = _5499[1:1];
    assign _5497 = _5489[7:7];
    assign _5496 = _5489[6:6];
    assign _5495 = _5489[5:5];
    assign _5494 = _5489[4:4];
    assign _5493 = _5489[3:3];
    assign _5492 = _5489[2:2];
    assign _5491 = _5489[1:1];
    assign _5490 = _5489[0:0];
    assign _5498 = { _5490,
                     _5491,
                     _5492,
                     _5493,
                     _5494,
                     _5495,
                     _5496,
                     _5497 };
    assign _5499 = _263 ? _5489 : _5498;
    assign _5500 = _5499[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5508 = _5500;
        1:
            _5508 = _5501;
        2:
            _5508 = _5502;
        3:
            _5508 = _5503;
        4:
            _5508 = _5504;
        5:
            _5508 = _5505;
        6:
            _5508 = _5506;
        default:
            _5508 = _5507;
        endcase
    end
    assign _245 = host_lane0_crc_inv;
    assign _247 = host_lane0_init;
    assign _5578 = g_crc[30:0];
    assign _5580 = { _5578,
                     _1588 };
    assign _5571 = g_crc[31:31];
    assign _5572 = _2756 ^ _5571;
    assign _5574 = _5572 ? _249 : _3193;
    assign _5568 = g_crc[30:0];
    assign _5570 = { _5568,
                     _1588 };
    assign _5575 = _5570 ^ _5574;
    assign _5564 = g_cnt_0[5:0];
    assign _5565 = _5564 < _428;
    assign _5566 = ~ _5565;
    assign _5559 = g_cnt_0[15:6];
    assign _5561 = _5559 == _1600;
    assign _5562 = ~ _5561;
    assign _5558 = ~ _456;
    assign _5563 = _5558 | _5562;
    assign _5567 = _5563 | _5566;
    assign _5576 = _5567 ? _5575 : _5557;
    assign _5577 = _2212 ? _5576 : _5557;
    assign _5581 = _5275 ? _5580 : _5577;
    assign _5582 = _2192 ? _5581 : _5557;
    assign _5583 = _2765 ? _5557 : _5582;
    assign _249 = host_lane0_poly;
    assign _5549 = g_crc[31:31];
    assign _5550 = _5510 ^ _5549;
    assign _5552 = _5550 ? _249 : _3193;
    assign _5546 = g_crc[30:0];
    assign _5548 = { _5546,
                     _1588 };
    assign _5553 = _5548 ^ _5552;
    assign _5543 = g_crc[30:0];
    assign _5545 = { _5543,
                     _1588 };
    assign _5554 = g_data_left_0 ? _5553 : _5545;
    assign _5555 = _2191 ? g_crc : _5554;
    assign _5556 = _2266 ? _5555 : g_crc;
    assign _5557 = _2258 ? _5556 : g_crc;
    assign _5584 = _2183 ? _5583 : _5557;
    assign _5585 = _2229 ? _247 : _5584;
    assign _5587 = _2716 ? _3193 : _5585;
    assign _250 = _5587;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_crc <= _3193;
        else
            g_crc <= _250;
    end
    assign _5279 = g_crc[31:31];
    assign _5280 = _5279 ^ _245;
    assign _5509 = g_data_left_0 ? _5508 : _5280;
    assign _5510 = _2191 ? _2762 : _5509;
    assign _6486 = _5510 == g_last;
    assign _6484 = g_run_0 == _1596;
    assign _6485 = ~ _6484;
    assign _6487 = _6485 & _6486;
    assign _6491 = _6487 ? _6490 : _2766;
    assign _6482 = _466 == _1757;
    assign _6496 = _6482 ? _6495 : _6491;
    assign _6497 = _2266 ? _6496 : g_run_0;
    assign _2179 = f_strobes[7:7];
    assign _2178 = f_strobes[6:6];
    assign _2177 = f_strobes[5:5];
    assign _2176 = f_strobes[4:4];
    assign _2175 = f_strobes[3:3];
    assign _2174 = f_strobes[2:2];
    assign _2173 = f_strobes[1:1];
    assign _4450 = ~ _2567;
    assign _4443 = _2568 & _4442;
    assign _5588 = _4443 ? _2576 : g_ck_slot;
    assign _4436 = _2790 | _2547;
    assign _4437 = _4436 | _2539;
    assign _4438 = _4437 | _2775;
    assign _5590 = _4438 ? _1588 : _5588;
    assign _251 = _5590;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_ck_slot <= _1588;
        else
            g_ck_slot <= _251;
    end
    assign _6211 = ~ _2301;
    assign _6212 = _394 & _6211;
    assign _6213 = _6212 | _2552;
    assign _6216 = _6213 ? _1756 : _1757;
    assign _6204 = ~ _2576;
    assign _6205 = _2568 & _6204;
    assign _6206 = _1083 | _6205;
    assign _6207 = _6206 | _6196;
    assign _6209 = _6207 ? _1757 : _6203;
    assign _6190 = g_run + _2766;
    assign _6187 = g_run + _2766;
    assign _6183 = vdd == g_last_0;
    assign _6181 = g_run == _1596;
    assign _6182 = ~ _6181;
    assign _6184 = _6182 & _6183;
    assign _6188 = _6184 ? _6187 : _2766;
    assign _6179 = _376 == _1757;
    assign _6191 = _6179 ? _6190 : _6188;
    assign _6192 = _6191 == _257;
    assign _6173 = g_run + _2766;
    assign _6169 = gnd == g_last_0;
    assign _6167 = g_run == _1596;
    assign _6168 = ~ _6167;
    assign _6170 = _6168 & _6169;
    assign _6174 = _6170 ? _6173 : _2766;
    assign _6165 = _376 == _1757;
    assign _6176 = _6165 ? _1596 : _6174;
    assign _6177 = _6176 == _257;
    assign _6193 = _2815 ? _6192 : _6177;
    assign _6194 = _2496 & _6193;
    assign _6195 = ~ _6194;
    assign _6161 = g_left == _5216;
    assign _6159 = g_left == _1736;
    assign _6162 = _5193 ? _6161 : _6159;
    assign _6154 = g_cnt + _6786;
    assign _6155 = _6154 == _2520;
    assign _6152 = g_cnt == _2520;
    assign _6156 = _2522 ? _6155 : _6152;
    assign _6150 = ~ _2824;
    assign _6148 = ~ g_hunt;
    assign _6149 = _2493 & _6148;
    assign _6151 = _6149 & _6150;
    assign _6157 = _6151 & _6156;
    assign _6163 = _6157 & _6162;
    assign _6196 = _6163 & _6195;
    assign _6198 = _6196 ? _3120 : _6147;
    assign _6200 = _2824 ? _4122 : _6198;
    assign _6144 = _2576 ? _6142 : _3120;
    assign _6138 = _1889 & _2320;
    assign _6140 = _6138 ? _1757 : g_mode;
    assign _6142 = _2554 ? _1757 : _6140;
    assign _6145 = _2568 ? _6144 : _6142;
    assign _5621 = _2576 ? _5620 : _5593;
    assign _5622 = _2568 ? _5621 : _5593;
    assign _252 = _5622;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5593 <= _1588;
        else
            _5593 <= _252;
    end
    assign _5634 = ~ _5620;
    assign _5632 = ~ f_lane1_out;
    assign _5633 = _5620 ? f_lane1_out : _5632;
    always @* begin
        case (_379)
        0:
            _5635 = _5620;
        1:
            _5635 = _5633;
        2:
            _5635 = _5634;
        default:
            _5635 = _5620;
        endcase
    end
    assign _5636 = _2576 ? _5635 : _2678;
    assign _5637 = _2568 ? _5636 : f_lane1_out;
    assign _5629 = ~ _2567;
    assign _5626 = _379 == _1757;
    assign _5623 = ~ _394;
    assign _5624 = _1891 & _5623;
    assign _5627 = _5624 & _5626;
    assign _5628 = _5627 & _2492;
    assign _5630 = _5628 & _5629;
    assign _5638 = _5630 ? _5593 : _5637;
    assign _5640 = _2790 ? _2678 : _5638;
    assign _5642 = _2547 ? _2678 : _5640;
    assign _5644 = _2539 ? _2678 : _5642;
    assign _5646 = _2775 ? _2678 : _5644;
    assign _253 = _5646;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _253;
    end
    assign _2788 = _2313 == f_lane1_out;
    assign _2789 = ~ _2788;
    assign _2782 = _379 == _1757;
    assign _2783 = ~ _2782;
    assign _2779 = ~ _384;
    assign _255 = host_lane1_readback;
    assign _2776 = ~ _394;
    assign _2777 = _1891 & _2776;
    assign _2778 = _2777 & _255;
    assign _2780 = _2778 & _2779;
    assign _2784 = _2780 & _2783;
    assign _2785 = _2784 & _2492;
    assign _2790 = _2785 & _2789;
    assign _6147 = _2790 ? _4122 : _6145;
    assign _2459 = _2453 == _1710;
    assign _2456 = _2372 == _2453;
    assign _2447 = _362[15:2];
    assign _2448 = { _4122,
                     _2447 };
    assign _2444 = _362[15:1];
    assign _2445 = { _1588,
                     _2444 };
    assign _2449 = _2445 + _2448;
    assign _2441 = _362[15:1];
    assign _2442 = { _1588,
                     _2441 };
    assign _2439 = _394 & _2322;
    assign _2450 = _2439 ? _2449 : _2442;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2453 <= _1710;
        else
            _2453 <= _2450;
    end
    assign _2454 = g_ph == _2453;
    assign _2438 = ~ _2437;
    assign _2455 = _2438 & _2454;
    assign _2457 = _2431 ? _2456 : _2455;
    assign _2460 = _2332 ? _2459 : _2457;
    assign _6130 = ~ _2411;
    assign _6128 = ~ _2804;
    assign _6126 = ~ _2301;
    assign _6127 = _2322 & _6126;
    assign _6129 = _6127 & _6128;
    assign _6131 = _6129 & _6130;
    assign _6124 = ~ _5171;
    assign _6125 = g_hunt & _6124;
    assign _6132 = _6125 & _6131;
    assign _6133 = _2502 ? _6132 : _6123;
    assign _2822 = _2815 == _2821;
    assign _2823 = ~ _2822;
    assign _257 = host_lane1_stuff_len;
    assign _6115 = g_run + _2766;
    assign _6116 = _2815 ? _6115 : _1596;
    assign _6111 = g_run + _2766;
    assign _6107 = _2815 == g_last_0;
    assign _6105 = g_run == _1596;
    assign _6106 = ~ _6105;
    assign _6108 = _6106 & _6107;
    assign _6112 = _6108 ? _6111 : _2766;
    assign _6103 = _376 == _1757;
    assign _6117 = _6103 ? _6116 : _6112;
    assign _6118 = _2824 ? _6101 : _6117;
    assign _6097 = g_run + _2766;
    assign _6098 = _5620 ? _6097 : _1596;
    assign _6093 = g_run + _2766;
    assign _5649 = _2824 ? _5648 : _2815;
    assign _5647 = _2576 ? _5620 : g_last_0;
    assign _5648 = _2568 ? _5647 : g_last_0;
    assign _5650 = _2493 ? _5649 : _5648;
    assign _5652 = _2539 ? _2678 : _5650;
    assign _258 = _5652;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_last_0 <= vdd;
        else
            g_last_0 <= _258;
    end
    assign _2820 = ~ g_last_0;
    assign _2817 = _376 == _1756;
    assign _2821 = _2817 ? _2820 : gnd;
    assign _5617 = _5609[7:7];
    assign _5616 = _5609[6:6];
    assign _5615 = _5609[5:5];
    assign _5614 = _5609[4:4];
    assign _5613 = _5609[3:3];
    assign _5612 = _5609[2:2];
    assign _5611 = _5609[1:1];
    assign _5607 = _5599[7:7];
    assign _5606 = _5599[6:6];
    assign _5605 = _5599[5:5];
    assign _5604 = _5599[4:4];
    assign _5603 = _5599[3:3];
    assign _5602 = _5599[2:2];
    assign _5601 = _5599[1:1];
    assign _5656 = _1901 ? _2712 : _5655;
    assign _259 = _5656;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5655 <= _1765;
        else
            _5655 <= _259;
    end
    assign _260 = _5655;
    assign _4944 = _4756 == _4356;
    assign _4945 = _4753 & _4944;
    assign _4942 = 9'b000000000;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4946 <= _4942;
        else
            if (_4945)
                _4946 <= _4746;
    end
    assign _4938 = _4756 == _4350;
    assign _4939 = _4753 & _4938;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4940 <= _4942;
        else
            if (_4939)
                _4940 <= _4746;
    end
    assign _4932 = _4756 == _4344;
    assign _4933 = _4753 & _4932;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4934 <= _4942;
        else
            if (_4933)
                _4934 <= _4746;
    end
    assign _4926 = _4756 == _4338;
    assign _4927 = _4753 & _4926;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4928 <= _4942;
        else
            if (_4927)
                _4928 <= _4746;
    end
    assign _4920 = _4756 == _4332;
    assign _4921 = _4753 & _4920;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4922 <= _4942;
        else
            if (_4921)
                _4922 <= _4746;
    end
    assign _4914 = _4756 == _4326;
    assign _4915 = _4753 & _4914;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4916 <= _4942;
        else
            if (_4915)
                _4916 <= _4746;
    end
    assign _4908 = _4756 == _4320;
    assign _4909 = _4753 & _4908;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4910 <= _4942;
        else
            if (_4909)
                _4910 <= _4746;
    end
    assign _4902 = _4756 == _4314;
    assign _4903 = _4753 & _4902;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4904 <= _4942;
        else
            if (_4903)
                _4904 <= _4746;
    end
    assign _4896 = _4756 == _4308;
    assign _4897 = _4753 & _4896;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4898 <= _4942;
        else
            if (_4897)
                _4898 <= _4746;
    end
    assign _4890 = _4756 == _4302;
    assign _4891 = _4753 & _4890;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4892 <= _4942;
        else
            if (_4891)
                _4892 <= _4746;
    end
    assign _4884 = _4756 == _4296;
    assign _4885 = _4753 & _4884;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4886 <= _4942;
        else
            if (_4885)
                _4886 <= _4746;
    end
    assign _4878 = _4756 == _4290;
    assign _4879 = _4753 & _4878;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4880 <= _4942;
        else
            if (_4879)
                _4880 <= _4746;
    end
    assign _4872 = _4756 == _4284;
    assign _4873 = _4753 & _4872;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4874 <= _4942;
        else
            if (_4873)
                _4874 <= _4746;
    end
    assign _4866 = _4756 == _4278;
    assign _4867 = _4753 & _4866;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4868 <= _4942;
        else
            if (_4867)
                _4868 <= _4746;
    end
    assign _4860 = _4756 == _4272;
    assign _4861 = _4753 & _4860;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4862 <= _4942;
        else
            if (_4861)
                _4862 <= _4746;
    end
    assign _4854 = _4756 == _4266;
    assign _4855 = _4753 & _4854;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4856 <= _4942;
        else
            if (_4855)
                _4856 <= _4746;
    end
    assign _4848 = _4756 == _4260;
    assign _4849 = _4753 & _4848;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4850 <= _4942;
        else
            if (_4849)
                _4850 <= _4746;
    end
    assign _4842 = _4756 == _4254;
    assign _4843 = _4753 & _4842;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4844 <= _4942;
        else
            if (_4843)
                _4844 <= _4746;
    end
    assign _4836 = _4756 == _4248;
    assign _4837 = _4753 & _4836;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4838 <= _4942;
        else
            if (_4837)
                _4838 <= _4746;
    end
    assign _4830 = _4756 == _4242;
    assign _4831 = _4753 & _4830;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4832 <= _4942;
        else
            if (_4831)
                _4832 <= _4746;
    end
    assign _4824 = _4756 == _4236;
    assign _4825 = _4753 & _4824;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4826 <= _4942;
        else
            if (_4825)
                _4826 <= _4746;
    end
    assign _4818 = _4756 == _4230;
    assign _4819 = _4753 & _4818;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4820 <= _4942;
        else
            if (_4819)
                _4820 <= _4746;
    end
    assign _4812 = _4756 == _4224;
    assign _4813 = _4753 & _4812;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4814 <= _4942;
        else
            if (_4813)
                _4814 <= _4746;
    end
    assign _4806 = _4756 == _4218;
    assign _4807 = _4753 & _4806;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4808 <= _4942;
        else
            if (_4807)
                _4808 <= _4746;
    end
    assign _4800 = _4756 == _4212;
    assign _4801 = _4753 & _4800;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4802 <= _4942;
        else
            if (_4801)
                _4802 <= _4746;
    end
    assign _4794 = _4756 == _4206;
    assign _4795 = _4753 & _4794;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4796 <= _4942;
        else
            if (_4795)
                _4796 <= _4746;
    end
    assign _4788 = _4756 == _4200;
    assign _4789 = _4753 & _4788;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4790 <= _4942;
        else
            if (_4789)
                _4790 <= _4746;
    end
    assign _4782 = _4756 == _4194;
    assign _4783 = _4753 & _4782;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4784 <= _4942;
        else
            if (_4783)
                _4784 <= _4746;
    end
    assign _4776 = _4756 == _4188;
    assign _4777 = _4753 & _4776;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4778 <= _4942;
        else
            if (_4777)
                _4778 <= _4746;
    end
    assign _4770 = _4756 == _4182;
    assign _4771 = _4753 & _4770;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4772 <= _4942;
        else
            if (_4771)
                _4772 <= _4746;
    end
    assign _4764 = _4756 == _3601;
    assign _4765 = _4753 & _4764;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4766 <= _4942;
        else
            if (_4765)
                _4766 <= _4746;
    end
    assign _5658 = _4756 + _3601;
    assign _5659 = _4753 ? _5658 : _4756;
    assign _261 = _5659;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4756 <= _3599;
        else
            _4756 <= _261;
    end
    assign _4758 = _4756 == _3599;
    assign _4759 = _4753 & _4758;
    assign _5687 = g_byte[7:1];
    assign _5688 = { _2756,
                     _5687 };
    assign _5685 = g_byte[6:0];
    assign _5686 = { _5685,
                     _2756 };
    assign _263 = host_lane0_lsb_first;
    assign _5689 = _263 ? _5688 : _5686;
    assign _5690 = _2221 ? _5689 : _5684;
    assign _5691 = _2212 ? _5690 : _5684;
    assign _5692 = _2192 ? _5691 : _5684;
    assign _5693 = _2765 ? _5684 : _5692;
    assign _2711 = _499[127:120];
    assign _2710 = _499[119:112];
    assign _2709 = _499[111:104];
    assign _2708 = _499[103:96];
    assign _2707 = _499[95:88];
    assign _2706 = _499[87:80];
    assign _2705 = _499[79:72];
    assign _2704 = _499[71:64];
    assign _2703 = _499[63:56];
    assign _2702 = _499[55:48];
    assign _2701 = _499[47:40];
    assign _2700 = _499[39:32];
    assign _2699 = _499[31:24];
    assign _2698 = _499[23:16];
    assign _2697 = _499[15:8];
    assign _2696 = _499[7:0];
    assign _1937 = f_pkt_addr0[11:0];
    assign _5660 = f_pkt_addr0[11:0];
    assign _5661 = f_pkt_acc0 ? _5660 : f_pkt_wa0;
    assign _264 = _5661;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_wa0 <= _1772;
        else
            f_pkt_wa0 <= _264;
    end
    assign _1938 = f_pkt_tx_req0 ? _1937 : f_pkt_wa0;
    assign _1931 = f_pkt_addr1[11:0];
    assign _5662 = f_pkt_addr1[11:0];
    assign _5663 = f_pkt_acc1 ? _5662 : f_pkt_wa1;
    assign _265 = _5663;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_wa1 <= _1772;
        else
            f_pkt_wa1 <= _265;
    end
    assign _1932 = f_pkt_tx_req1 ? _1931 : f_pkt_wa1;
    assign _2613 = ~ f_sweeping;
    assign _267 = host_pkt_addr;
    assign _2606 = { gnd,
                     _267 };
    assign _2607 = _2606 < _1867;
    assign _2608 = _269 & _2607;
    assign _269 = host_pkt_we;
    assign _5664 = _2614 ? _269 : _2641;
    assign _270 = _5664;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2641 <= _1588;
        else
            _2641 <= _270;
    end
    assign _5665 = ~ _2641;
    assign _5666 = f_pkt_gh & _5665;
    assign _271 = _5666;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2689 <= _1588;
        else
            _2689 <= _271;
    end
    assign _2632 = f_pkt_tx_req1 | _1922;
    assign _2633 = ~ _2632;
    assign _2629 = f_pkt_tx_req0 | _1876;
    assign _2630 = ~ _2629;
    assign _2631 = _1830 & _2630;
    assign _2634 = _2631 & _2633;
    assign f_pkt_gh = _2634 & f_pkt_host_v;
    assign _5669 = f_pkt_gh ? _1588 : f_pkt_host_v;
    assign _5671 = _2614 ? _2678 : _5669;
    assign _5673 = f_spec_we ? _1588 : _5671;
    assign _272 = _5673;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_host_v <= _1588;
        else
            f_pkt_host_v <= _272;
    end
    assign _5674 = f_pkt_host_v | _2689;
    assign _273 = _5674;
    assign _2609 = _273 | _2608;
    assign _2610 = _275 & _2609;
    assign _2611 = ~ _2610;
    assign _275 = host_pkt_req;
    assign _2612 = _275 & _2611;
    assign _2614 = _2612 & _2613;
    assign _5675 = _2614 ? _267 : _1927;
    assign _276 = _5675;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1927 <= _1772;
        else
            _1927 <= _276;
    end
    assign _1933 = f_pkt_g1 ? _1932 : _1927;
    assign _1939 = f_pkt_g0 ? _1938 : _1933;
    assign _5676 = _1939[3:0];
    assign _277 = _5676;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2695 <= _3111;
        else
            _2695 <= _277;
    end
    always @* begin
        case (_2695)
        0:
            _2712 = _2696;
        1:
            _2712 = _2697;
        2:
            _2712 = _2698;
        3:
            _2712 = _2699;
        4:
            _2712 = _2700;
        5:
            _2712 = _2701;
        6:
            _2712 = _2702;
        7:
            _2712 = _2703;
        8:
            _2712 = _2704;
        9:
            _2712 = _2705;
        10:
            _2712 = _2706;
        11:
            _2712 = _2707;
        12:
            _2712 = _2708;
        13:
            _2712 = _2709;
        14:
            _2712 = _2710;
        default:
            _2712 = _2711;
        endcase
    end
    assign _5680 = _1850 ? _2712 : _5679;
    assign _278 = _5680;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5679 <= _1765;
        else
            _5679 <= _278;
    end
    assign _279 = _5679;
    assign _5484 = ~ _479;
    assign _5485 = _463 & _5484;
    assign _5486 = _5485 ? _279 : _4948;
    assign _5488 = _3398 ? _1763 : _5486;
    assign _5489 = _3393 ? _5488 : g_byte;
    assign _5681 = g_data_left_0 ? _5489 : g_byte;
    assign _5682 = _2191 ? g_byte : _5681;
    assign _5683 = _2266 ? _5682 : g_byte;
    assign _5684 = _2258 ? _5683 : g_byte;
    assign _5694 = _2183 ? _5693 : _5684;
    assign _280 = _5694;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_byte <= _1765;
        else
            g_byte <= _280;
    end
    assign _5702 = _5701 ? g_byte_0 : _5699;
    assign _5700 = _5696 ? g_byte_0 : _5699;
    assign _5703 = _2876 ? _5702 : _5700;
    assign _281 = _5703;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5699 <= _1765;
        else
            _5699 <= _281;
    end
    assign _5783 = _2869 ? _5699 : g_byte_0;
    assign _5711 = _5710 ? f_eng_d : _5708;
    assign _5709 = _5705 ? f_eng_d : _5708;
    assign _5712 = _2949 ? _5711 : _5709;
    assign _5713 = _295 ? _5708 : _5712;
    assign _282 = _5713;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5708 <= _1765;
        else
            _5708 <= _282;
    end
    assign _4732 = f_rx_sr[0:0];
    assign _4734 = { _4732,
                     _1752 };
    assign _4730 = f_rx_sr[7:7];
    assign _4731 = { _1752,
                     _4730 };
    assign _4735 = f_rx_msb ? _4734 : _4731;
    assign _4725 = f_rx_sr[1:0];
    assign _4727 = { _4725,
                     _1736 };
    assign _4723 = f_rx_sr[7:6];
    assign _4724 = { _1736,
                     _4723 };
    assign _4728 = f_rx_msb ? _4727 : _4724;
    assign _4718 = f_rx_sr[2:0];
    assign _4720 = { _4718,
                     _3599 };
    assign _4716 = f_rx_sr[7:5];
    assign _4717 = { _3599,
                     _4716 };
    assign _4721 = f_rx_msb ? _4720 : _4717;
    assign _4711 = f_rx_sr[3:0];
    assign _4713 = { _4711,
                     _3111 };
    assign _4709 = f_rx_sr[7:4];
    assign _4710 = { _3111,
                     _4709 };
    assign _4714 = f_rx_msb ? _4713 : _4710;
    assign _4704 = f_rx_sr[4:0];
    assign _4706 = { _4704,
                     _1596 };
    assign _4702 = f_rx_sr[7:3];
    assign _4703 = { _1596,
                     _4702 };
    assign _4707 = f_rx_msb ? _4706 : _4703;
    assign _4697 = f_rx_sr[5:0];
    assign _4699 = { _4697,
                     _4122 };
    assign _4695 = f_rx_sr[7:2];
    assign _4696 = { _4122,
                     _4695 };
    assign _4700 = f_rx_msb ? _4699 : _4696;
    assign _4690 = f_rx_sr[6:0];
    assign _4692 = { _4690,
                     _1588 };
    assign _4688 = f_rx_sr[7:1];
    assign _4689 = { _1588,
                     _4688 };
    assign _4693 = f_rx_msb ? _4692 : _4689;
    assign _5717 = f_a_rx_op == _1757;
    assign _5719 = _5717 ? _2678 : f_rx_msb;
    assign _5715 = f_a_rx_op == _1756;
    assign _5721 = _5715 ? _1588 : _5719;
    assign _5722 = f_act_en ? _5721 : f_rx_msb;
    assign _283 = _5722;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_rx_msb <= _1588;
        else
            f_rx_msb <= _283;
    end
    assign _4686 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4681 = f_rx_n[2:0];
    assign _4682 = _1596 - _4681;
    always @* begin
        case (_4682)
        0:
            _4736 = _4686;
        1:
            _4736 = _4693;
        2:
            _4736 = _4700;
        3:
            _4736 = _4707;
        4:
            _4736 = _4714;
        5:
            _4736 = _4721;
        6:
            _4736 = _4728;
        default:
            _4736 = _4735;
        endcase
    end
    assign _5740 = _5381[3:0];
    assign _5739 = f_rx_sr[3:0];
    assign _5741 = { _5739,
                     _5740 };
    assign _5737 = _5381[1:0];
    assign _5736 = f_rx_sr[5:0];
    assign _5738 = { _5736,
                     _5737 };
    assign _5734 = _5381[0:0];
    assign _5733 = f_rx_sr[6:0];
    assign _5735 = { _5733,
                     _5734 };
    always @* begin
        case (_5375)
        0:
            _5742 = _5735;
        1:
            _5742 = _5738;
        2:
            _5742 = _5741;
        default:
            _5742 = _5381;
        endcase
    end
    assign _5730 = f_rx_sr[7:4];
    assign _5729 = _5381[3:0];
    assign _5731 = { _5729,
                     _5730 };
    assign _5727 = f_rx_sr[7:2];
    assign _5726 = _5381[1:0];
    assign _5728 = { _5726,
                     _5727 };
    assign _5724 = f_rx_sr[7:1];
    always @* begin
        case (_5375)
        0:
            _5380 = _2862;
        1:
            _5380 = _4410;
        2:
            _5380 = _4411;
        default:
            _5380 = _1763;
        endcase
    end
    assign _5363 = _5361[7:4];
    assign _5364 = { _3111,
                     _5363 };
    assign _5359 = _5357[7:2];
    assign _5360 = { _4122,
                     _5359 };
    assign _5355 = _5353[7:1];
    assign _5356 = { _1588,
                     _5355 };
    assign _285 = host_rx_inv;
    assign _5350 = { _285,
                     _285 };
    assign _5351 = { _5350,
                     _5350 };
    assign _5352 = { _5351,
                     _5351 };
    assign _5353 = f_pins_s ^ _5352;
    assign _5349 = _5346[0:0];
    assign _5357 = _5349 ? _5356 : _5353;
    assign _5348 = _5346[1:1];
    assign _5361 = _5348 ? _5360 : _5357;
    assign _5347 = _5346[2:2];
    assign _5365 = _5347 ? _5364 : _5361;
    assign _5381 = _5365 & _5380;
    assign _5723 = _5381[0:0];
    assign _5725 = { _5723,
                     _5724 };
    always @* begin
        case (_5375)
        0:
            _5732 = _5725;
        1:
            _5732 = _5728;
        2:
            _5732 = _5731;
        default:
            _5732 = _5381;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5743 = f_rx_sr;
        1:
            _5743 = _5732;
        2:
            _5743 = _5742;
        default:
            _5743 = f_rx_sr;
        endcase
    end
    assign _5744 = f_act_en ? _5743 : f_rx_sr;
    assign _286 = _5744;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_rx_sr <= _1765;
        else
            f_rx_sr <= _286;
    end
    assign _4737 = f_partial ? _4736 : f_rx_sr;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_eng_d <= _1765;
        else
            f_eng_d <= _4737;
    end
    assign _5710 = f_eng_wait & f_eng_push;
    assign _5773 = _5710 ? f_eng_wait : _1588;
    assign _5704 = ~ f_eng_wait;
    assign _5705 = _5704 & f_eng_push;
    assign _5771 = _5705 ? _2678 : f_eng_wait;
    assign _5761 = 4'b1000;
    assign _5760 = _5758[3:0];
    assign _5373 = _288[4:3];
    assign _288 = host_rx_group;
    assign _5370 = _288[2:0];
    assign _5346 = _5345[2:0];
    assign _5371 = _5346 == _5370;
    assign _5374 = _5371 ? _5373 : _4122;
    assign _5344 = _290[39:35];
    assign _5343 = _290[34:30];
    assign _5342 = _290[29:25];
    assign _5341 = _290[24:20];
    assign _5340 = _290[19:15];
    assign _5339 = _290[14:10];
    assign _5338 = _290[9:5];
    assign _290 = host_rx_map;
    assign _5337 = _290[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5345 = _5337;
        1:
            _5345 = _5338;
        2:
            _5345 = _5339;
        3:
            _5345 = _5340;
        4:
            _5345 = _5341;
        5:
            _5345 = _5342;
        6:
            _5345 = _5343;
        default:
            _5345 = _5344;
        endcase
    end
    assign _5366 = _5345[4:3];
    assign _5368 = _5366 == _4122;
    assign _5369 = ~ _5368;
    assign _5375 = _5369 ? _5366 : _5374;
    always @* begin
        case (_5375)
        0:
            _5757 = _3601;
        1:
            _5757 = _4182;
        2:
            _5757 = _4194;
        default:
            _5757 = _4218;
        endcase
    end
    assign _5752 = { gnd,
                     f_rx_n };
    assign _5758 = _5752 + _5757;
    assign _5759 = _4218 < _5758;
    assign _5762 = _5759 ? _5761 : _5760;
    assign _5748 = f_a_rx_op == _3120;
    assign _5750 = _5748 ? _3111 : f_rx_n;
    assign _5746 = f_a_rx_op == _1757;
    assign _5763 = _5746 ? _5762 : _5750;
    assign _5745 = f_a_rx_op == _1756;
    assign _5764 = _5745 ? _5762 : _5763;
    assign _5765 = f_act_en ? _5764 : f_rx_n;
    assign _291 = _5765;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_rx_n <= _3111;
        else
            f_rx_n <= _291;
    end
    assign _2936 = f_rx_n == _3111;
    assign _2937 = ~ _2936;
    assign _2927 = _1191[102:100];
    assign _2926 = _1185[102:100];
    assign _2925 = _1179[102:100];
    assign _2924 = _600[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2924;
        1:
            f_w_rx_pin = _2925;
        2:
            f_w_rx_pin = _2926;
        default:
            f_w_rx_pin = _2927;
        endcase
    end
    assign _2929 = f_w_rx_pin[0:0];
    assign _2923 = ~ f_entry_now;
    assign f_partial = _2923 & _2929;
    assign _2931 = ~ f_partial;
    assign _2938 = _2931 | _2937;
    assign _2916 = _1191[97:96];
    assign _2915 = _1185[97:96];
    assign _2914 = _1179[97:96];
    assign _2913 = _600[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2913;
        1:
            f_w_rx_op = _2914;
        2:
            f_w_rx_op = _2915;
        default:
            f_w_rx_op = _2916;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _4122 : f_w_rx_op;
    assign _2921 = f_a_rx_op == _3120;
    assign _2922 = f_act_en & _2921;
    assign _2939 = _2922 & _2938;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_eng_push <= _1588;
        else
            f_eng_push <= _2939;
    end
    assign _2948 = f_eng_wait | f_eng_push;
    assign _2945 = _2869 | _2872;
    assign _2946 = ~ _2945;
    assign _2944 = ~ _2837;
    assign _2947 = _2944 & _2946;
    assign _2949 = _2947 & _2948;
    assign _5774 = _2949 ? _5773 : _5771;
    assign _293 = host_rx_commit;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5768 <= _1588;
        else
            _5768 <= f_viol_now;
    end
    assign _294 = _5768;
    assign _5769 = _294 & _293;
    assign _295 = _5769;
    assign _5776 = _295 ? _1588 : _5774;
    assign _296 = _5776;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_eng_wait <= _1588;
        else
            f_eng_wait <= _296;
    end
    assign _5782 = f_eng_wait ? _5708 : f_eng_d;
    assign _5701 = _2869 & _2872;
    assign _5780 = _5701 ? _2869 : _1588;
    assign _2870 = _373 & _394;
    assign _2871 = ~ _2870;
    assign _2872 = _2594 & _2871;
    assign _5695 = ~ _2869;
    assign _5696 = _5695 & _2872;
    assign _5778 = _5696 ? _2678 : _2869;
    assign _5781 = _2876 ? _5780 : _5778;
    assign _297 = _5781;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2869 <= _1588;
        else
            _2869 <= _297;
    end
    assign _2875 = _2869 | _2872;
    assign _2874 = ~ _2837;
    assign _2876 = _2874 & _2875;
    assign _5784 = _2876 ? _5783 : _5782;
    assign _5785 = _2837 ? g_byte : _5784;
    assign _298 = _5785;
    assign _299 = _298;
    assign _4745 = { gnd,
                     _299 };
    assign _301 = host_tx_data;
    assign _303 = host_tx_mark;
    assign _4744 = { _303,
                     _301 };
    assign _4746 = _484 ? _4745 : _4744;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4760 <= _4942;
        else
            if (_4759)
                _4760 <= _4746;
    end
    assign _5791 = _4743 + _3601;
    assign _5788 = ~ f_tx_empty;
    assign _3431 = ~ _394;
    assign _3432 = _373 & _3431;
    assign _3433 = ~ _3432;
    assign _3434 = _3430 & _3433;
    assign _3424 = ~ _479;
    assign _3425 = _463 & _3424;
    assign _3426 = ~ _3425;
    assign _3427 = _3423 & _3426;
    assign _3435 = _3427 | _3434;
    assign _3385 = f_a_tx_op == _1757;
    assign _3383 = f_a_tx_op == _1756;
    assign _3386 = _3383 | _3385;
    assign _5786 = f_act_en & _3386;
    assign _5787 = _5786 | _3435;
    assign _304 = _5787;
    assign _5789 = _304 & _5788;
    assign _5792 = _5789 ? _5791 : _4743;
    assign _305 = _5792;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _4743 <= _3599;
        else
            _4743 <= _305;
    end
    always @* begin
        case (_4743)
        0:
            _4947 = _4760;
        1:
            _4947 = _4766;
        2:
            _4947 = _4772;
        3:
            _4947 = _4778;
        4:
            _4947 = _4784;
        5:
            _4947 = _4790;
        6:
            _4947 = _4796;
        7:
            _4947 = _4802;
        8:
            _4947 = _4808;
        9:
            _4947 = _4814;
        10:
            _4947 = _4820;
        11:
            _4947 = _4826;
        12:
            _4947 = _4832;
        13:
            _4947 = _4838;
        14:
            _4947 = _4844;
        15:
            _4947 = _4850;
        16:
            _4947 = _4856;
        17:
            _4947 = _4862;
        18:
            _4947 = _4868;
        19:
            _4947 = _4874;
        20:
            _4947 = _4880;
        21:
            _4947 = _4886;
        22:
            _4947 = _4892;
        23:
            _4947 = _4898;
        24:
            _4947 = _4904;
        25:
            _4947 = _4910;
        26:
            _4947 = _4916;
        27:
            _4947 = _4922;
        28:
            _4947 = _4928;
        29:
            _4947 = _4934;
        30:
            _4947 = _4940;
        default:
            _4947 = _4946;
        endcase
    end
    assign _4948 = _4947[7:0];
    assign _5594 = ~ _394;
    assign _5595 = _373 & _5594;
    assign _5596 = _5595 ? _260 : _4948;
    assign _5598 = _3409 ? _1763 : _5596;
    assign _5799 = g_byte_0[7:1];
    assign _5800 = { _2815,
                     _5799 };
    assign _5797 = g_byte_0[6:0];
    assign _5798 = { _5797,
                     _2815 };
    assign _5801 = _308 ? _5800 : _5798;
    assign _5802 = _2531 ? _5801 : _5796;
    assign _5803 = _2522 ? _5802 : _5796;
    assign _5804 = _2502 ? _5803 : _5796;
    assign _5805 = _2824 ? _5796 : _5804;
    assign _5793 = g_data_left ? _5599 : g_byte_0;
    assign _5794 = _2501 ? g_byte_0 : _5793;
    assign _5795 = _2576 ? _5794 : g_byte_0;
    assign _5796 = _2568 ? _5795 : g_byte_0;
    assign _5806 = _2493 ? _5805 : _5796;
    assign _306 = _5806;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_byte_0 <= _1765;
        else
            g_byte_0 <= _306;
    end
    assign _5599 = _3404 ? _5598 : g_byte_0;
    assign _5600 = _5599[0:0];
    assign _5608 = { _5600,
                     _5601,
                     _5602,
                     _5603,
                     _5604,
                     _5605,
                     _5606,
                     _5607 };
    assign _308 = host_lane1_lsb_first;
    assign _5609 = _308 ? _5599 : _5608;
    assign _5610 = _5609[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5618 = _5610;
        1:
            _5618 = _5611;
        2:
            _5618 = _5612;
        3:
            _5618 = _5613;
        4:
            _5618 = _5614;
        5:
            _5618 = _5615;
        6:
            _5618 = _5616;
        default:
            _5618 = _5617;
        endcase
    end
    assign _310 = host_lane1_crc_inv;
    assign _312 = host_lane1_init;
    assign _5842 = g_crc_0[30:0];
    assign _5844 = { _5842,
                     _1588 };
    assign _5835 = g_crc_0[31:31];
    assign _5836 = _2815 ^ _5835;
    assign _5838 = _5836 ? _314 : _3193;
    assign _5832 = g_crc_0[30:0];
    assign _5834 = { _5832,
                     _1588 };
    assign _5839 = _5834 ^ _5838;
    assign _5828 = g_cnt[5:0];
    assign _5829 = _5828 < _340;
    assign _5830 = ~ _5829;
    assign _5823 = g_cnt[15:6];
    assign _5825 = _5823 == _1600;
    assign _5826 = ~ _5825;
    assign _5822 = ~ _366;
    assign _5827 = _5822 | _5826;
    assign _5831 = _5827 | _5830;
    assign _5840 = _5831 ? _5839 : _5821;
    assign _5841 = _2522 ? _5840 : _5821;
    assign _5845 = _5193 ? _5844 : _5841;
    assign _5846 = _2502 ? _5845 : _5821;
    assign _5847 = _2824 ? _5821 : _5846;
    assign _314 = host_lane1_poly;
    assign _5813 = g_crc_0[31:31];
    assign _5814 = _5620 ^ _5813;
    assign _5816 = _5814 ? _314 : _3193;
    assign _5810 = g_crc_0[30:0];
    assign _5812 = { _5810,
                     _1588 };
    assign _5817 = _5812 ^ _5816;
    assign _5807 = g_crc_0[30:0];
    assign _5809 = { _5807,
                     _1588 };
    assign _5818 = g_data_left ? _5817 : _5809;
    assign _5819 = _2501 ? g_crc_0 : _5818;
    assign _5820 = _2576 ? _5819 : g_crc_0;
    assign _5821 = _2568 ? _5820 : g_crc_0;
    assign _5848 = _2493 ? _5847 : _5821;
    assign _5849 = _2539 ? _312 : _5848;
    assign _5851 = _2775 ? _3193 : _5849;
    assign _315 = _5851;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_crc_0 <= _3193;
        else
            g_crc_0 <= _315;
    end
    assign _5197 = g_crc_0[31:31];
    assign _5198 = _5197 ^ _310;
    assign _5619 = g_data_left ? _5618 : _5198;
    assign _5620 = _2501 ? _2821 : _5619;
    assign _6089 = _5620 == g_last_0;
    assign _6087 = g_run == _1596;
    assign _6088 = ~ _6087;
    assign _6090 = _6088 & _6089;
    assign _6094 = _6090 ? _6093 : _2766;
    assign _6085 = _376 == _1757;
    assign _6099 = _6085 ? _6098 : _6094;
    assign _6100 = _2576 ? _6099 : g_run;
    assign _2489 = f_strobes[7:7];
    assign _2488 = f_strobes[6:6];
    assign _2487 = f_strobes[5:5];
    assign _2486 = f_strobes[4:4];
    assign _2485 = f_strobes[3:3];
    assign _2484 = f_strobes[2:2];
    assign _2483 = f_strobes[1:1];
    assign _2482 = f_strobes[0:0];
    assign _317 = host_lane1_samp_dly;
    always @* begin
        case (_317)
        0:
            f_samp1 = _2482;
        1:
            f_samp1 = _2483;
        2:
            f_samp1 = _2484;
        3:
            f_samp1 = _2485;
        4:
            f_samp1 = _2486;
        5:
            f_samp1 = _2487;
        6:
            f_samp1 = _2488;
        default:
            f_samp1 = _2489;
        endcase
    end
    assign _2479 = ~ _2473;
    assign _2480 = _2476 & _2479;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2476 <= _1588;
        else
            _2476 <= _2473;
    end
    assign _2477 = ~ _2476;
    assign _2469 = _552[7:7];
    assign _2468 = _552[6:6];
    assign _2467 = _552[5:5];
    assign _2466 = _552[4:4];
    assign _2465 = _552[3:3];
    assign _2464 = _552[2:2];
    assign _2463 = _552[1:1];
    assign _2462 = _552[0:0];
    assign _319 = host_lane1_clk_pin;
    always @* begin
        case (_319)
        0:
            _2470 = _2462;
        1:
            _2470 = _2463;
        2:
            _2470 = _2464;
        3:
            _2470 = _2465;
        4:
            _2470 = _2466;
        5:
            _2470 = _2467;
        6:
            _2470 = _2468;
        default:
            _2470 = _2469;
        endcase
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2473 <= _1588;
        else
            _2473 <= _2470;
    end
    assign _2478 = _2473 & _2477;
    assign _321 = host_lane1_clk_edge;
    assign _2481 = _321 ? _2480 : _2478;
    assign _2491 = _2300 ? f_samp1 : _2481;
    assign _2563 = g_ph == _1710;
    assign _2560 = ~ _2437;
    assign _2559 = ~ _2431;
    assign _2561 = _2559 & _2560;
    assign _2564 = _2561 & _2563;
    assign _2565 = _2332 ? vdd : _2564;
    assign _2558 = ~ _2328;
    assign _2566 = _2558 & _2565;
    assign _2567 = _2301 ? _2491 : _2566;
    assign _2556 = ~ _394;
    assign _6082 = ~ _1916;
    assign _1914 = f_pkt_addr1 < _1867;
    assign _1915 = ~ _1914;
    assign _1909 = { gnd,
                     _1906 };
    assign _323 = host_pkt1_start;
    assign _1908 = { gnd,
                     _323 };
    assign f_pkt_addr1 = _1908 + _1909;
    assign _1911 = f_pkt_addr1[12:12];
    assign _1912 = ~ _1911;
    assign _325 = host_pkt1_len;
    assign _5864 = 12'b000000000001;
    assign _5865 = _1906 + _5864;
    assign _5862 = _1906 + _5864;
    assign _5860 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5863 = _5860 ? _5862 : _1906;
    assign _1918 = _373 & _394;
    assign _1922 = _1918 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _1922;
    assign _5853 = f_pkt_wr1 ? _1588 : f_pkt_wv1;
    assign _5855 = f_pkt_acc1 ? _2678 : _5853;
    assign _5857 = f_spec_we ? _1588 : _5855;
    assign _326 = _5857;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_wv1 <= _1588;
        else
            f_pkt_wv1 <= _326;
    end
    assign _2597 = ~ f_pkt_wv1;
    assign _2599 = _2597 | f_pkt_wr1;
    assign _2595 = _373 & _394;
    assign _2589 = ~ g_rx_push;
    assign _2583 = g_bitpos + _2766;
    assign _2578 = ~ _2501;
    assign g_tx_bit_0 = _2568 & _2576;
    assign _2579 = g_tx_bit_0 & _2578;
    assign _2580 = _2579 & g_data_left;
    assign _2581 = _2531 | _2580;
    assign _2584 = _2581 ? _2583 : g_bitpos;
    assign _2586 = _2584 == _1596;
    assign _2587 = ~ _2586;
    assign _2549 = ~ _348;
    assign _2548 = _2547 & _394;
    assign _2550 = _2548 & _2549;
    assign _2588 = _2550 & _2587;
    assign _2590 = _2588 & _2589;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2593 <= _1588;
        else
            _2593 <= _2590;
    end
    assign _2540 = _2539 & _348;
    assign _2541 = ~ _2540;
    assign _2536 = g_bitpos == _3481;
    assign g_rx_push = _2531 & _2536;
    assign _2542 = g_rx_push & _2541;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_push_r <= _1588;
        else
            g_push_r <= _2542;
    end
    assign _2594 = g_push_r | _2593;
    assign f_pkt_push1 = _2594 & _2595;
    assign _2600 = f_pkt_push1 & _2599;
    assign f_pkt_acc1 = _2600 & _1916;
    assign _5866 = f_pkt_acc1 ? _5865 : _5863;
    assign _5868 = _5859 ? _1772 : _5866;
    assign _327 = _5868;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1906 <= _1772;
        else
            _1906 <= _327;
    end
    assign _1907 = _1906 < _325;
    assign _1913 = _1907 & _1912;
    assign _1916 = _1913 & _1915;
    assign _1902 = ~ _1901;
    assign _1897 = ~ _1896;
    assign _1892 = _1889 | _1891;
    assign _5876 = _5859 ? _2678 : _1886;
    assign _5878 = _5874 ? _1588 : _5876;
    assign _328 = _5878;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1886 <= _1588;
        else
            _1886 <= _328;
    end
    assign _1882 = ~ _394;
    assign _1883 = _373 & _1882;
    assign _1887 = _1883 & _1886;
    assign _1893 = _1887 & _1892;
    assign _1898 = _1893 & _1897;
    assign _1903 = _1898 & _1902;
    assign f_pkt_tx_req1 = _1903 & _1916;
    assign _1923 = f_pkt_tx_req1 | _1922;
    assign _1879 = f_pkt_tx_req0 | _1876;
    assign _1880 = ~ _1879;
    assign _1881 = _1830 & _1880;
    assign f_pkt_g1 = _1881 & _1923;
    assign _5879 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5881 = _5859 ? _1588 : _5879;
    assign _5883 = _5874 ? _1588 : _5881;
    assign _329 = _5883;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1901 <= _1588;
        else
            _1901 <= _329;
    end
    assign _6075 = _1901 ? _2678 : _1896;
    assign _330 = _1896;
    assign _3408 = ~ _330;
    assign _3406 = ~ _394;
    assign _3407 = _373 & _3406;
    assign _3409 = _3407 ? _3408 : f_tx_empty;
    assign _3429 = ~ _3409;
    assign _5891 = g_bitpos + _2766;
    assign _2527 = g_cnt[5:0];
    assign _2528 = _2527 < _338;
    assign _2529 = ~ _2528;
    assign _2523 = g_cnt[15:6];
    assign _2525 = _2523 == _1600;
    assign _2526 = ~ _2525;
    assign _2530 = _2526 | _2529;
    assign _2531 = _2522 & _2530;
    assign _5892 = _2531 ? _5891 : _5889;
    assign _5893 = _2522 ? _5892 : _5889;
    assign _5894 = _2502 ? _5893 : _5889;
    assign _5895 = _2824 ? _5889 : _5894;
    assign _5885 = g_bitpos + _2766;
    assign _5886 = g_data_left ? _5885 : g_bitpos;
    assign _5887 = _2501 ? g_bitpos : _5886;
    assign _5888 = _2576 ? _5887 : g_bitpos;
    assign _5889 = _2568 ? _5888 : g_bitpos;
    assign _5896 = _2493 ? _5895 : _5889;
    assign _5898 = _2539 ? _1596 : _5896;
    assign _331 = _5898;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_bitpos <= _1596;
        else
            g_bitpos <= _331;
    end
    assign _3403 = g_bitpos == _1596;
    assign _5914 = _5913 ? _5911 : g_lim;
    assign _5915 = g_len_cap ? _5914 : g_lim;
    assign _332 = _5915;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_lim <= _1765;
        else
            g_lim <= _332;
    end
    assign _2519 = { _1765,
                     g_lim };
    assign _334 = host_lane1_frame_bits;
    assign _5906 = g_sr[3:0];
    assign _336 = host_lane1_len_max;
    assign _5907 = _336 < _5906;
    assign _5908 = _5907 ? _336 : _5906;
    assign _5910 = { _1588,
                     _5908,
                     _1596 };
    assign _338 = host_lane1_skip;
    assign _5904 = { _4122,
                     _338 };
    assign _5911 = _5904 + _5910;
    assign _5912 = { _1765,
                     _5911 };
    assign _5913 = _5912 < _334;
    assign _5936 = _5913 ? _2678 : g_len_known;
    assign _340 = host_lane1_len_pos;
    assign _5922 = g_cnt[5:0];
    assign _5923 = _5922 == _340;
    assign _5918 = g_cnt[15:6];
    assign _5920 = _5918 == _1600;
    assign _5916 = ~ _366;
    assign _342 = host_lane1_len_en;
    assign _5917 = _342 & _5916;
    assign _5921 = _5917 & _5920;
    assign _5924 = _5921 & _5923;
    assign _5926 = _5924 ? _2678 : g_len_cap;
    assign _5927 = _2522 ? _5926 : g_len_cap;
    assign _5928 = _2502 ? _5927 : g_len_cap;
    assign _5929 = _2824 ? g_len_cap : _5928;
    assign _5930 = _2493 ? _5929 : g_len_cap;
    assign _5932 = g_len_cap ? _1588 : _5930;
    assign _5934 = _2539 ? _1588 : _5932;
    assign _343 = _5934;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_len_cap <= _1588;
        else
            g_len_cap <= _343;
    end
    assign _5937 = g_len_cap ? _5936 : g_len_known;
    assign _5939 = _2539 ? _1588 : _5937;
    assign _344 = _5939;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_len_known <= _1588;
        else
            g_len_known <= _344;
    end
    assign _2520 = g_len_known ? _2519 : _334;
    assign _6064 = g_cnt + _6786;
    assign _2507 = ~ g_hunt;
    assign _2503 = _2493 & _2502;
    assign _2508 = _2503 & _2507;
    assign _2522 = _2508 & g_data_left;
    assign _6065 = _2522 ? _6064 : _6062;
    assign _6066 = _2502 ? _6065 : _6062;
    assign _6067 = _2824 ? _6062 : _6066;
    assign _6058 = g_cnt + _6786;
    assign _6059 = g_data_left ? _6058 : g_cnt;
    assign _6060 = _2501 ? g_cnt : _6059;
    assign _346 = host_lane1_crc_width;
    assign _6049 = g_left - _5216;
    assign _5191 = ~ g_data_left;
    assign _348 = host_lane1_align;
    assign _6038 = _394 & _348;
    assign _350 = host_lane1_sync_mask;
    assign _352 = host_lane1_sync;
    assign _5941 = _379 == _1756;
    assign _5942 = _5941 ? _2313 : g_prev;
    assign _5943 = _2493 ? _5942 : g_prev;
    assign _5945 = _2539 ? _2678 : _5943;
    assign _353 = _5945;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_prev <= vdd;
        else
            g_prev <= _353;
    end
    assign _2814 = _2313 == g_prev;
    assign _5947 = _5946 ? _2313 : _2810;
    assign _5948 = _2493 ? _2810 : _5947;
    assign _354 = _5948;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2810 <= _1588;
        else
            _2810 <= _354;
    end
    assign _2806 = ~ _2411;
    assign _2410 = ~ g_slip;
    assign _2405 = _2402[17:0];
    assign _2401 = 19'b0000000000000000000;
    assign _2399 = _2339 + _2341;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2402 <= _2401;
        else
            _2402 <= _2399;
    end
    assign _2403 = _2402[18:18];
    assign _2404 = ~ _2403;
    assign _2406 = { _2404,
                     _2405 };
    assign _2397 = _2389[17:0];
    assign _2395 = _2389[18:18];
    assign _2396 = ~ _2395;
    assign _2398 = { _2396,
                     _2397 };
    assign _2407 = _2398 < _2406;
    assign _2392 = _2389[17:0];
    assign _2387 = ~ _2367;
    assign _2386 = ~ _2385;
    assign _2388 = _2386 & _2387;
    assign _2382 = { gnd,
                     g_ph };
    assign _2375 = g_ph == _1710;
    assign _2376 = { _2375,
                     _2375 };
    assign _2377 = { _2376,
                     _2376 };
    assign _2378 = { _2377,
                     _2377 };
    assign _2379 = { _2378,
                     _2378 };
    assign _2380 = { _2379,
                     _2375 };
    assign _2373 = { gnd,
                     _2372 };
    assign _2381 = _2373 | _2380;
    assign _2366 = ~ _2365;
    assign _6017 = ~ g_hoff;
    assign _6014 = _1889 & _2320;
    assign _6015 = _6014 & _2322;
    assign _6016 = _6015 ? _2365 : g_hoff;
    assign _2433 = _2417 < g_ph;
    assign _2434 = ~ _2433;
    assign _2372 = g_ph - _6786;
    assign _5999 = g_ph + _6786;
    assign _6000 = _2437 ? _5999 : g_ph;
    assign _6001 = _2431 ? _2372 : _6000;
    assign _6003 = _2332 ? _1710 : _6001;
    assign _6004 = _2328 ? _2417 : _6003;
    assign _6006 = _6004 + _6786;
    assign _5982 = _5978 == _1665;
    assign _5974 = { gnd,
                     _362 };
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5977 <= _1665;
        else
            _5977 <= _5974;
    end
    assign _5969 = 17'b00000000000000001;
    assign _5968 = { gnd,
                     _362 };
    assign _5970 = _5968 - _5969;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5973 <= _1665;
        else
            _5973 <= _5970;
    end
    assign _356 = host_lane1_div_frac;
    assign _5986 = { gnd,
                     _356 };
    assign _5988 = _5987[7:0];
    assign _5989 = _5984 ? _5988 : _5957;
    assign _5990 = _5954 ? _5989 : _5957;
    assign _5992 = _2539 ? _1765 : _5990;
    assign _357 = _5992;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _5957 <= _1765;
        else
            _5957 <= _357;
    end
    assign _5985 = { gnd,
                     _5957 };
    assign _5987 = _5985 + _5986;
    assign _5993 = _5987[8:8];
    assign _5994 = _5984 ? _5993 : g_extra;
    assign _5995 = _5954 ? _5994 : g_extra;
    assign _5997 = _2539 ? _1588 : _5995;
    assign _358 = _5997;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_extra <= _1588;
        else
            g_extra <= _358;
    end
    assign _5978 = g_extra ? _5977 : _5973;
    assign _5964 = { gnd,
                     g_ph };
    assign _5979 = _5964 == _5978;
    assign _2436 = _2411 & _2435;
    assign _2437 = _2436 & g_hoff;
    assign _5962 = ~ _2437;
    assign _2430 = ~ g_hoff;
    assign _2429 = _2411 & _2428;
    assign _2431 = _2429 & _2430;
    assign _5961 = ~ _2431;
    assign _5963 = _5961 & _5962;
    assign _5980 = _5963 & _5979;
    assign _2330 = ~ _2322;
    assign _2331 = _1889 | _2330;
    assign _2332 = _2320 & _2331;
    assign _5983 = _2332 ? _5982 : _5980;
    assign _5959 = ~ _2328;
    assign _5958 = ~ _2301;
    assign _5960 = _5958 & _5959;
    assign _5984 = _5960 & _5983;
    assign _6008 = _5984 ? _1710 : _6006;
    assign _5953 = ~ _2301;
    assign _5950 = _1889 & _2320;
    assign _5949 = _1891 | _1083;
    assign _5951 = _5949 | _5950;
    assign _5952 = _5951 | _2554;
    assign _5954 = _5952 & _5953;
    assign _6009 = _5954 ? _6008 : g_ph;
    assign _6011 = _2539 ? _1710 : _6009;
    assign _359 = _6011;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_ph <= _1710;
        else
            g_ph <= _359;
    end
    assign _2432 = g_ph < _2417;
    assign _2360 = _2039[7:7];
    assign _2359 = _2039[6:6];
    assign _2358 = _2039[5:5];
    assign _2357 = _2039[4:4];
    assign _2356 = _2039[3:3];
    assign _2355 = _2039[2:2];
    assign _2354 = _2039[1:1];
    assign _2353 = _2039[0:0];
    always @* begin
        case (_381)
        0:
            _2361 = _2353;
        1:
            _2361 = _2354;
        2:
            _2361 = _2355;
        3:
            _2361 = _2356;
        4:
            _2361 = _2357;
        5:
            _2361 = _2358;
        6:
            _2361 = _2359;
        default:
            _2361 = _2360;
        endcase
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2364 <= _1588;
        else
            _2364 <= _2361;
    end
    assign _2365 = _2364 == _2313;
    assign _2384 = ~ g_hoff;
    assign _2385 = _2384 & _2365;
    assign _2435 = _2385 ? _2434 : _2432;
    assign _2426 = _2389[17:0];
    assign _2424 = _2389[18:18];
    assign _2425 = ~ _2424;
    assign _2427 = { _2425,
                     _2426 };
    assign _2422 = _2419[17:0];
    assign _2413 = _362[15:1];
    assign _2414 = { _1588,
                     _2413 };
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2417 <= _1710;
        else
            _2417 <= _2414;
    end
    assign _2419 = { gnd,
                     _2417,
                     _1756 };
    assign _2420 = _2419[18:18];
    assign _2421 = ~ _2420;
    assign _2423 = { _2421,
                     _2422 };
    assign _2428 = _2423 < _2427;
    assign _6012 = _2428 | _2435;
    assign _6013 = _2411 & _6012;
    assign _6018 = _6013 ? _6017 : _6016;
    assign _6019 = _2328 ? _2365 : _6018;
    assign _6021 = _2539 ? _1588 : _6019;
    assign _360 = _6021;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_hoff <= _1588;
        else
            g_hoff <= _360;
    end
    assign _2367 = g_hoff & _2366;
    assign _2383 = _2367 ? _2382 : _2381;
    assign _2389 = { _2383,
                     _2388,
                     vdd };
    assign _2390 = _2389[18:18];
    assign _2391 = ~ _2390;
    assign _2393 = { _2391,
                     _2392 };
    assign _2348 = _2345[17:0];
    assign _2341 = { _1596,
                     _362 };
    assign _362 = host_lane1_div_int;
    assign _2337 = _362[15:1];
    assign _2339 = { _4122,
                     _2337,
                     _4122 };
    assign _2342 = _2339 - _2341;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2345 <= _2401;
        else
            _2345 <= _2342;
    end
    assign _2346 = _2345[18:18];
    assign _2347 = ~ _2346;
    assign _2349 = { _2347,
                     _2348 };
    assign _2394 = _2349 < _2393;
    assign _2408 = _2394 & _2407;
    assign _1083 = g_mode == _3120;
    assign _2334 = _1891 | _1083;
    assign _2333 = _2320 & _2322;
    assign _2335 = _2333 & _2334;
    assign _2409 = _2335 & _2408;
    assign _2411 = _2409 & _2410;
    assign _5946 = _2411 | _2328;
    assign _6023 = _5946 ? _2678 : _2804;
    assign _6025 = _2493 ? _1588 : _6023;
    assign _6027 = _2539 ? _1588 : _6025;
    assign _363 = _6027;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2804 <= _1588;
        else
            _2804 <= _363;
    end
    assign _2800 = ~ _2301;
    assign _2801 = _2322 & _2800;
    assign _2805 = _2801 & _2804;
    assign _2807 = _2805 & _2806;
    assign _2811 = _2807 ? _2810 : _2313;
    assign _2799 = _379 == _1756;
    assign _2815 = _2799 ? _2814 : _2811;
    assign _6028 = _2502 ? _5167 : g_sr;
    assign _6029 = _2824 ? g_sr : _6028;
    assign _6030 = _2493 ? _6029 : g_sr;
    assign _6032 = _2539 ? _1710 : _6030;
    assign _364 = _6032;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_sr <= _1710;
        else
            g_sr <= _364;
    end
    assign _5166 = g_sr[14:0];
    assign _5167 = { _5166,
                     _2815 };
    assign _5168 = _5167 ^ _352;
    assign _5169 = _5168 & _350;
    assign _5171 = _5169 == _1710;
    assign _366 = host_lane1_crc_resid;
    assign _5161 = ~ _366;
    assign _5162 = _5161 | g_hunt;
    assign _5172 = _5162 & _5171;
    assign _6034 = _5172 ? _1588 : g_hunt;
    assign _6035 = _2502 ? _6034 : g_hunt;
    assign _6036 = _2824 ? g_hunt : _6035;
    assign _6037 = _2493 ? _6036 : g_hunt;
    assign _6039 = _2539 ? _6038 : _6037;
    assign _367 = _6039;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_hunt <= _1588;
        else
            g_hunt <= _367;
    end
    assign _5189 = ~ g_hunt;
    assign _5188 = _2493 & _2502;
    assign _5190 = _5188 & _5189;
    assign _5192 = _5190 & _5191;
    assign _5193 = _5192 & _2575;
    assign _6050 = _5193 ? _6049 : _6047;
    assign _2502 = ~ _2501;
    assign _6051 = _2502 ? _6050 : _6047;
    assign _6052 = _2824 ? _6047 : _6051;
    assign _6043 = g_left - _5216;
    assign _6044 = g_data_left ? g_left : _6043;
    assign _6045 = _2501 ? g_left : _6044;
    assign _6046 = _2576 ? _6045 : g_left;
    assign _6047 = _2568 ? _6046 : g_left;
    assign _6053 = _2493 ? _6052 : _6047;
    assign _6054 = _6041 ? _346 : _6053;
    assign _6056 = _2539 ? _1736 : _6054;
    assign _368 = _6056;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_left <= _1736;
        else
            g_left <= _368;
    end
    assign _2574 = g_left == _1736;
    assign _2575 = ~ _2574;
    assign _2569 = _2501 | g_data_left;
    assign _2576 = _2569 | _2575;
    assign _6061 = _2576 ? _6060 : g_cnt;
    assign _6062 = _2568 ? _6061 : g_cnt;
    assign _6068 = _2493 ? _6067 : _6062;
    assign _6070 = _2539 ? _1710 : _6068;
    assign _369 = _6070;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_cnt <= _1710;
        else
            g_cnt <= _369;
    end
    assign g_data_left = g_cnt < _2520;
    assign _3400 = ~ _2501;
    assign _3401 = _3400 & g_data_left;
    assign _3404 = _3401 & _3403;
    assign _3428 = _2568 & _3404;
    assign _3430 = _3428 & _3429;
    assign _6071 = ~ _394;
    assign _6072 = _373 & _6071;
    assign _6073 = _6072 & _3430;
    assign _6077 = _6073 ? _1588 : _6075;
    assign _5859 = f_lane_cmd == _3483;
    assign _6079 = _5859 ? _1588 : _6077;
    assign _5872 = f_lane_cmd == _2736;
    assign _5870 = f_lane_cmd == _3482;
    assign _5873 = _5870 | _5872;
    assign _5874 = _5873 | _520;
    assign _6081 = _5874 ? _1588 : _6079;
    assign _370 = _6081;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1896 <= _1588;
        else
            _1896 <= _370;
    end
    assign _6083 = _1896 | _6082;
    assign _371 = _6083;
    assign _2551 = ~ _394;
    assign _373 = host_pkt1_en;
    assign _2552 = _373 & _2551;
    assign _1889 = g_mode == _1756;
    assign _2553 = _1889 & _2552;
    assign _2554 = _2553 & _371;
    assign _2555 = _1891 | _2554;
    assign _2557 = _2555 & _2556;
    assign _2568 = _2557 & _2567;
    assign _6101 = _2568 ? _6100 : g_run;
    assign _6119 = _2493 ? _6118 : _6101;
    assign _6121 = _2539 ? _1596 : _6119;
    assign _374 = _6121;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_run <= _1596;
        else
            g_run <= _374;
    end
    assign _2500 = g_run == _257;
    assign _376 = host_lane1_stuff;
    assign _2495 = _376 == _4122;
    assign _2496 = ~ _2495;
    assign _2501 = _2496 & _2500;
    assign _2824 = _2501 & _2823;
    assign _6134 = _2824 ? _6123 : _6133;
    assign _6123 = _2328 ? _1588 : g_slip;
    assign _6135 = _2493 ? _6134 : _6123;
    assign _6137 = _2539 ? _1588 : _6135;
    assign _377 = _6137;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_slip <= _1588;
        else
            g_slip <= _377;
    end
    assign _379 = host_lane1_code;
    assign _2322 = _379 == _1757;
    assign _2319 = ~ _2301;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2316 <= _1588;
        else
            _2316 <= _2313;
    end
    assign _2309 = _552[7:7];
    assign _2308 = _552[6:6];
    assign _2307 = _552[5:5];
    assign _2306 = _552[4:4];
    assign _2305 = _552[3:3];
    assign _2304 = _552[2:2];
    assign _2303 = _552[1:1];
    assign _2302 = _552[0:0];
    assign _381 = host_lane1_data_pin;
    always @* begin
        case (_381)
        0:
            _2310 = _2302;
        1:
            _2310 = _2303;
        2:
            _2310 = _2304;
        3:
            _2310 = _2305;
        4:
            _2310 = _2306;
        5:
            _2310 = _2307;
        6:
            _2310 = _2308;
        default:
            _2310 = _2309;
        endcase
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2313 <= _1588;
        else
            _2313 <= _2310;
    end
    assign _2317 = _2313 ^ _2316;
    assign _2318 = _394 & _2317;
    assign _2320 = _2318 & _2319;
    assign _2323 = _2320 & _2322;
    assign _2324 = _2323 & _1891;
    assign _2328 = _2324 & g_slip;
    assign _2329 = ~ _2328;
    assign _2461 = _2329 & _2460;
    assign _2300 = _394 & _392;
    assign _2301 = _384 | _2300;
    assign _2492 = _2301 ? _2491 : _2461;
    assign _2299 = _1891 & _394;
    assign _2493 = _2299 & _2492;
    assign _6201 = _2493 ? _6200 : _6147;
    assign _2547 = f_lane_cmd == _3482;
    assign _6203 = _2547 ? _4122 : _6201;
    assign _6041 = f_lane_cmd == _3481;
    assign _6210 = _6041 ? _6209 : _6203;
    assign _2539 = f_lane_cmd == _3483;
    assign _6217 = _2539 ? _6216 : _6210;
    assign _2774 = f_lane_cmd == _2736;
    assign _2775 = _2774 | _520;
    assign _6219 = _2775 ? _4122 : _6217;
    assign _382 = _6219;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_mode <= _4122;
        else
            g_mode <= _382;
    end
    assign _1891 = g_mode == _1757;
    assign _384 = host_lane1_clk_pin_en;
    assign _4441 = ~ _384;
    assign _386 = host_lane1_ck_en;
    assign _4439 = ~ _394;
    assign _4440 = _4439 & _386;
    assign _4442 = _4440 & _4441;
    assign _4444 = _4442 & _1891;
    assign _4448 = _4444 & g_ck_slot;
    assign _4449 = _4448 & _2492;
    assign f_strobe1 = _4449 & _4450;
    assign _4472 = ~ _2257;
    assign _4465 = _2258 & _4464;
    assign _6220 = _4465 ? _2266 : g_ck_slot_0;
    assign _4458 = _2731 | _2237;
    assign _4459 = _4458 | _2229;
    assign _4460 = _4459 | _2716;
    assign _6222 = _4460 ? _1588 : _6220;
    assign _387 = _6222;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_ck_slot_0 <= _1588;
        else
            g_ck_slot_0 <= _387;
    end
    assign _4463 = ~ _475;
    assign _389 = host_lane0_ck_en;
    assign _4461 = ~ _479;
    assign _4462 = _4461 & _389;
    assign _4464 = _4462 & _4463;
    assign _4466 = _4464 & _1840;
    assign _4470 = _4466 & g_ck_slot_0;
    assign _4471 = _4470 & _2182;
    assign f_strobe0 = _4471 & _4472;
    assign _6223 = f_strobe0 | f_strobe1;
    assign _390 = _6223;
    assign _6237 = f_strobes[6:0];
    assign _6238 = { _6237,
                     _390 };
    assign _392 = host_lane1_samp_lane;
    assign _394 = host_lane1_dir;
    assign _6232 = f_lane_cmd == _3483;
    assign _6233 = _6232 & _394;
    assign _6234 = _6233 & _392;
    assign _6228 = f_lane_cmd == _2766;
    assign _6229 = _6228 & _479;
    assign _6230 = _6229 & _471;
    assign _6235 = _6230 | _6234;
    assign _6225 = f_lane_cmd == _2736;
    assign _6226 = _6225 | _520;
    assign _6236 = _6226 | _6235;
    assign _395 = _6236;
    assign _6240 = _395 ? _1765 : _6238;
    assign _396 = _6240;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_strobes <= _1765;
        else
            f_strobes <= _396;
    end
    assign _2172 = f_strobes[0:0];
    assign _398 = host_lane0_samp_dly;
    always @* begin
        case (_398)
        0:
            f_samp0 = _2172;
        1:
            f_samp0 = _2173;
        2:
            f_samp0 = _2174;
        3:
            f_samp0 = _2175;
        4:
            f_samp0 = _2176;
        5:
            f_samp0 = _2177;
        6:
            f_samp0 = _2178;
        default:
            f_samp0 = _2179;
        endcase
    end
    assign _2166 = ~ _2160;
    assign _2167 = _2163 & _2166;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2163 <= _1588;
        else
            _2163 <= _2160;
    end
    assign _2164 = ~ _2163;
    assign _2156 = _552[7:7];
    assign _2155 = _552[6:6];
    assign _2154 = _552[5:5];
    assign _2153 = _552[4:4];
    assign _2152 = _552[3:3];
    assign _2151 = _552[2:2];
    assign _2150 = _552[1:1];
    assign _2149 = _552[0:0];
    assign _400 = host_lane0_clk_pin;
    always @* begin
        case (_400)
        0:
            _2157 = _2149;
        1:
            _2157 = _2150;
        2:
            _2157 = _2151;
        3:
            _2157 = _2152;
        4:
            _2157 = _2153;
        5:
            _2157 = _2154;
        6:
            _2157 = _2155;
        default:
            _2157 = _2156;
        endcase
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2160 <= _1588;
        else
            _2160 <= _2157;
    end
    assign _2165 = _2160 & _2164;
    assign _402 = host_lane0_clk_edge;
    assign _2168 = _402 ? _2167 : _2165;
    assign _2181 = _1984 ? f_samp0 : _2168;
    assign _2253 = g_ph_0 == _1710;
    assign _2250 = ~ _2124;
    assign _2249 = ~ _2118;
    assign _2251 = _2249 & _2250;
    assign _2254 = _2251 & _2253;
    assign _2255 = _2016 ? vdd : _2254;
    assign _2248 = ~ _2012;
    assign _2256 = _2248 & _2255;
    assign _2257 = _1985 ? _2181 : _2256;
    assign _2246 = ~ _479;
    assign _6479 = ~ _1870;
    assign _1863 = 7'b1000000;
    assign _6244 = _1863 < _404;
    assign _404 = host_spec_locs;
    assign _6242 = _404 == _1752;
    assign _6245 = _6242 | _6244;
    assign _6247 = _6245 ? _1863 : _404;
    assign _6248 = f_spec_we ? _6247 : _1865;
    assign _405 = _6248;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1865 <= _1863;
        else
            _1865 <= _405;
    end
    assign _1867 = { _1865,
                     _1736 };
    assign _1868 = f_pkt_addr0 < _1867;
    assign _1869 = ~ _1868;
    assign _1858 = { gnd,
                     _1855 };
    assign _407 = host_pkt0_start;
    assign _1857 = { gnd,
                     _407 };
    assign f_pkt_addr0 = _1857 + _1858;
    assign _1860 = f_pkt_addr0[12:12];
    assign _1861 = ~ _1860;
    assign _409 = host_pkt0_len;
    assign _6262 = _1855 + _5864;
    assign _6259 = _1855 + _5864;
    assign _6257 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6260 = _6257 ? _6259 : _1855;
    assign _1872 = _463 & _479;
    assign _1876 = _1872 & f_pkt_wv0;
    assign f_pkt_wr0 = f_pkt_g0 & _1876;
    assign _6250 = f_pkt_wr0 ? _1588 : f_pkt_wv0;
    assign _6252 = f_pkt_acc0 ? _2678 : _6250;
    assign _411 = host_spec_locs_we;
    assign f_spec_we = _411 & _542;
    assign _6254 = f_spec_we ? _1588 : _6252;
    assign _412 = _6254;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pkt_wv0 <= _1588;
        else
            f_pkt_wv0 <= _412;
    end
    assign _2287 = ~ f_pkt_wv0;
    assign _2289 = _2287 | f_pkt_wr0;
    assign _2285 = _463 & _479;
    assign f_pkt_push0 = _2284 & _2285;
    assign _2290 = f_pkt_push0 & _2289;
    assign f_pkt_acc0 = _2290 & _1870;
    assign _6263 = f_pkt_acc0 ? _6262 : _6260;
    assign _6265 = _6256 ? _1772 : _6263;
    assign _413 = _6265;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1855 <= _1772;
        else
            _1855 <= _413;
    end
    assign _1856 = _1855 < _409;
    assign _1862 = _1856 & _1861;
    assign _1870 = _1862 & _1869;
    assign _1851 = ~ _1850;
    assign _1846 = ~ _1845;
    assign _1841 = _1838 | _1840;
    assign _6273 = _6256 ? _2678 : _1835;
    assign _6275 = _6271 ? _1588 : _6273;
    assign _414 = _6275;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1835 <= _1588;
        else
            _1835 <= _414;
    end
    assign _1831 = ~ _479;
    assign _1832 = _463 & _1831;
    assign _1836 = _1832 & _1835;
    assign _1842 = _1836 & _1841;
    assign _1847 = _1842 & _1846;
    assign _1852 = _1847 & _1851;
    assign f_pkt_tx_req0 = _1852 & _1870;
    assign _1877 = f_pkt_tx_req0 | _1876;
    assign _1823 = ~ f_sweeping;
    assign _416 = host_rec_we;
    assign _1822 = _416 & _542;
    assign f_store_we = _1822 & _1823;
    assign _1826 = f_beat < _2736;
    assign f_fetch_rd = f_in_fetch & _1826;
    assign _1828 = f_fetch_rd | f_sweeping;
    assign _1829 = _1828 | f_store_we;
    assign _1830 = ~ _1829;
    assign f_pkt_g0 = _1830 & _1877;
    assign _6276 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6278 = _6256 ? _1588 : _6276;
    assign _6280 = _6271 ? _1588 : _6278;
    assign _417 = _6280;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1850 <= _1588;
        else
            _1850 <= _417;
    end
    assign _6472 = _1850 ? _2678 : _1845;
    assign _418 = _1845;
    assign _3397 = ~ _418;
    assign _3395 = ~ _479;
    assign _3396 = _463 & _3395;
    assign _3398 = _3396 ? _3397 : f_tx_empty;
    assign _3422 = ~ _3398;
    assign _6288 = g_bitpos_0 + _2766;
    assign _6289 = _2221 ? _6288 : _6286;
    assign _6290 = _2212 ? _6289 : _6286;
    assign _6291 = _2192 ? _6290 : _6286;
    assign _6292 = _2765 ? _6286 : _6291;
    assign _6282 = g_bitpos_0 + _2766;
    assign _6283 = g_data_left_0 ? _6282 : g_bitpos_0;
    assign _6284 = _2191 ? g_bitpos_0 : _6283;
    assign _6285 = _2266 ? _6284 : g_bitpos_0;
    assign _6286 = _2258 ? _6285 : g_bitpos_0;
    assign _6293 = _2183 ? _6292 : _6286;
    assign _6295 = _2229 ? _1596 : _6293;
    assign _419 = _6295;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_bitpos_0 <= _1596;
        else
            g_bitpos_0 <= _419;
    end
    assign _3392 = g_bitpos_0 == _1596;
    assign _6311 = _6310 ? _6308 : g_lim_0;
    assign _6312 = g_len_cap_0 ? _6311 : g_lim_0;
    assign _420 = _6312;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_lim_0 <= _1765;
        else
            g_lim_0 <= _420;
    end
    assign _2209 = { _1765,
                     g_lim_0 };
    assign _422 = host_lane0_frame_bits;
    assign _6303 = g_sr_0[3:0];
    assign _424 = host_lane0_len_max;
    assign _6304 = _424 < _6303;
    assign _6305 = _6304 ? _424 : _6303;
    assign _6307 = { _1588,
                     _6305,
                     _1596 };
    assign _426 = host_lane0_skip;
    assign _6301 = { _4122,
                     _426 };
    assign _6308 = _6301 + _6307;
    assign _6309 = { _1765,
                     _6308 };
    assign _6310 = _6309 < _422;
    assign _6333 = _6310 ? _2678 : g_len_known_0;
    assign _428 = host_lane0_len_pos;
    assign _6319 = g_cnt_0[5:0];
    assign _6320 = _6319 == _428;
    assign _6315 = g_cnt_0[15:6];
    assign _6317 = _6315 == _1600;
    assign _6313 = ~ _456;
    assign _430 = host_lane0_len_en;
    assign _6314 = _430 & _6313;
    assign _6318 = _6314 & _6317;
    assign _6321 = _6318 & _6320;
    assign _6323 = _6321 ? _2678 : g_len_cap_0;
    assign _6324 = _2212 ? _6323 : g_len_cap_0;
    assign _6325 = _2192 ? _6324 : g_len_cap_0;
    assign _6326 = _2765 ? g_len_cap_0 : _6325;
    assign _6327 = _2183 ? _6326 : g_len_cap_0;
    assign _6329 = g_len_cap_0 ? _1588 : _6327;
    assign _6331 = _2229 ? _1588 : _6329;
    assign _431 = _6331;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_len_cap_0 <= _1588;
        else
            g_len_cap_0 <= _431;
    end
    assign _6334 = g_len_cap_0 ? _6333 : g_len_known_0;
    assign _6336 = _2229 ? _1588 : _6334;
    assign _432 = _6336;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_len_known_0 <= _1588;
        else
            g_len_known_0 <= _432;
    end
    assign _2210 = g_len_known_0 ? _2209 : _422;
    assign _6461 = g_cnt_0 + _6786;
    assign _6462 = _2212 ? _6461 : _6459;
    assign _6463 = _2192 ? _6462 : _6459;
    assign _6464 = _2765 ? _6459 : _6463;
    assign _6455 = g_cnt_0 + _6786;
    assign _6456 = g_data_left_0 ? _6455 : g_cnt_0;
    assign _6457 = _2191 ? g_cnt_0 : _6456;
    assign _434 = host_lane0_crc_width;
    assign _6446 = g_left_0 - _5216;
    assign _5273 = ~ g_data_left_0;
    assign _436 = host_lane0_align;
    assign _6435 = _479 & _436;
    assign _438 = host_lane0_sync_mask;
    assign _440 = host_lane0_sync;
    assign _6338 = _473 == _1756;
    assign _6339 = _6338 ? _1997 : g_prev_0;
    assign _6340 = _2183 ? _6339 : g_prev_0;
    assign _6342 = _2229 ? _2678 : _6340;
    assign _441 = _6342;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _441;
    end
    assign _2755 = _1997 == g_prev_0;
    assign _6344 = _6343 ? _1997 : _2751;
    assign _6345 = _2183 ? _2751 : _6344;
    assign _442 = _6345;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2751 <= _1588;
        else
            _2751 <= _442;
    end
    assign _2747 = ~ _2098;
    assign _2097 = ~ g_slip_0;
    assign _2092 = _2089[17:0];
    assign _2086 = _2023 + _2025;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2089 <= _2401;
        else
            _2089 <= _2086;
    end
    assign _2090 = _2089[18:18];
    assign _2091 = ~ _2090;
    assign _2093 = { _2091,
                     _2092 };
    assign _2084 = _2076[17:0];
    assign _2082 = _2076[18:18];
    assign _2083 = ~ _2082;
    assign _2085 = { _2083,
                     _2084 };
    assign _2094 = _2085 < _2093;
    assign _2079 = _2076[17:0];
    assign _2074 = ~ _2054;
    assign _2073 = ~ _2072;
    assign _2075 = _2073 & _2074;
    assign _2069 = { gnd,
                     g_ph_0 };
    assign _2062 = g_ph_0 == _1710;
    assign _2063 = { _2062,
                     _2062 };
    assign _2064 = { _2063,
                     _2063 };
    assign _2065 = { _2064,
                     _2064 };
    assign _2066 = { _2065,
                     _2065 };
    assign _2067 = { _2066,
                     _2062 };
    assign _2060 = { gnd,
                     _2059 };
    assign _2068 = _2060 | _2067;
    assign _2053 = ~ _2052;
    assign _6414 = ~ g_hoff_0;
    assign _6411 = _1838 & _2004;
    assign _6412 = _6411 & _2006;
    assign _6413 = _6412 ? _2052 : g_hoff_0;
    assign _2120 = _2104 < g_ph_0;
    assign _2121 = ~ _2120;
    assign _2059 = g_ph_0 - _6786;
    assign _6396 = g_ph_0 + _6786;
    assign _6397 = _2124 ? _6396 : g_ph_0;
    assign _6398 = _2118 ? _2059 : _6397;
    assign _6400 = _2016 ? _1710 : _6398;
    assign _6401 = _2012 ? _2104 : _6400;
    assign _6403 = _6401 + _6786;
    assign _6379 = _6375 == _1665;
    assign _6371 = { gnd,
                     _452 };
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _6374 <= _1665;
        else
            _6374 <= _6371;
    end
    assign _6365 = { gnd,
                     _452 };
    assign _6367 = _6365 - _5969;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _6370 <= _1665;
        else
            _6370 <= _6367;
    end
    assign _444 = host_lane0_div_frac;
    assign _6383 = { gnd,
                     _444 };
    assign _6385 = _6384[7:0];
    assign _6386 = _6381 ? _6385 : _6354;
    assign _6387 = _6351 ? _6386 : _6354;
    assign _6389 = _2229 ? _1765 : _6387;
    assign _445 = _6389;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _6354 <= _1765;
        else
            _6354 <= _445;
    end
    assign _6382 = { gnd,
                     _6354 };
    assign _6384 = _6382 + _6383;
    assign _6390 = _6384[8:8];
    assign _6391 = _6381 ? _6390 : g_extra_0;
    assign _6392 = _6351 ? _6391 : g_extra_0;
    assign _6394 = _2229 ? _1588 : _6392;
    assign _446 = _6394;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_extra_0 <= _1588;
        else
            g_extra_0 <= _446;
    end
    assign _6375 = g_extra_0 ? _6374 : _6370;
    assign _6361 = { gnd,
                     g_ph_0 };
    assign _6376 = _6361 == _6375;
    assign _2123 = _2098 & _2122;
    assign _2124 = _2123 & g_hoff_0;
    assign _6359 = ~ _2124;
    assign _2117 = ~ g_hoff_0;
    assign _2116 = _2098 & _2115;
    assign _2118 = _2116 & _2117;
    assign _6358 = ~ _2118;
    assign _6360 = _6358 & _6359;
    assign _6377 = _6360 & _6376;
    assign _2014 = ~ _2006;
    assign _2015 = _1838 | _2014;
    assign _2016 = _2004 & _2015;
    assign _6380 = _2016 ? _6379 : _6377;
    assign _6356 = ~ _2012;
    assign _6355 = ~ _1985;
    assign _6357 = _6355 & _6356;
    assign _6381 = _6357 & _6380;
    assign _6405 = _6381 ? _1710 : _6403;
    assign _6350 = ~ _1985;
    assign _6347 = _1838 & _2004;
    assign _6346 = _1840 | _1069;
    assign _6348 = _6346 | _6347;
    assign _6349 = _6348 | _2244;
    assign _6351 = _6349 & _6350;
    assign _6406 = _6351 ? _6405 : g_ph_0;
    assign _6408 = _2229 ? _1710 : _6406;
    assign _447 = _6408;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_ph_0 <= _1710;
        else
            g_ph_0 <= _447;
    end
    assign _2119 = g_ph_0 < _2104;
    assign _2047 = _2039[7:7];
    assign _2046 = _2039[6:6];
    assign _2045 = _2039[5:5];
    assign _2044 = _2039[4:4];
    assign _2043 = _2039[3:3];
    assign _2042 = _2039[2:2];
    assign _2041 = _2039[1:1];
    assign _449 = pins_hn;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2039 <= _1765;
        else
            _2039 <= _449;
    end
    assign _2040 = _2039[0:0];
    always @* begin
        case (_469)
        0:
            _2048 = _2040;
        1:
            _2048 = _2041;
        2:
            _2048 = _2042;
        3:
            _2048 = _2043;
        4:
            _2048 = _2044;
        5:
            _2048 = _2045;
        6:
            _2048 = _2046;
        default:
            _2048 = _2047;
        endcase
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2051 <= _1588;
        else
            _2051 <= _2048;
    end
    assign _2052 = _2051 == _1997;
    assign _2071 = ~ g_hoff_0;
    assign _2072 = _2071 & _2052;
    assign _2122 = _2072 ? _2121 : _2119;
    assign _2113 = _2076[17:0];
    assign _2111 = _2076[18:18];
    assign _2112 = ~ _2111;
    assign _2114 = { _2112,
                     _2113 };
    assign _2109 = _2106[17:0];
    assign _2100 = _452[15:1];
    assign _2101 = { _1588,
                     _2100 };
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2104 <= _1710;
        else
            _2104 <= _2101;
    end
    assign _2106 = { gnd,
                     _2104,
                     _1756 };
    assign _2107 = _2106[18:18];
    assign _2108 = ~ _2107;
    assign _2110 = { _2108,
                     _2109 };
    assign _2115 = _2110 < _2114;
    assign _6409 = _2115 | _2122;
    assign _6410 = _2098 & _6409;
    assign _6415 = _6410 ? _6414 : _6413;
    assign _6416 = _2012 ? _2052 : _6415;
    assign _6418 = _2229 ? _1588 : _6416;
    assign _450 = _6418;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_hoff_0 <= _1588;
        else
            g_hoff_0 <= _450;
    end
    assign _2054 = g_hoff_0 & _2053;
    assign _2070 = _2054 ? _2069 : _2068;
    assign _2076 = { _2070,
                     _2075,
                     vdd };
    assign _2077 = _2076[18:18];
    assign _2078 = ~ _2077;
    assign _2080 = { _2078,
                     _2079 };
    assign _2032 = _2029[17:0];
    assign _2025 = { _1596,
                     _452 };
    assign _452 = host_lane0_div_int;
    assign _2021 = _452[15:1];
    assign _2023 = { _4122,
                     _2021,
                     _4122 };
    assign _2026 = _2023 - _2025;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2029 <= _2401;
        else
            _2029 <= _2026;
    end
    assign _2030 = _2029[18:18];
    assign _2031 = ~ _2030;
    assign _2033 = { _2031,
                     _2032 };
    assign _2081 = _2033 < _2080;
    assign _2095 = _2081 & _2094;
    assign _1069 = g_mode_0 == _3120;
    assign _2018 = _1840 | _1069;
    assign _2017 = _2004 & _2006;
    assign _2019 = _2017 & _2018;
    assign _2096 = _2019 & _2095;
    assign _2098 = _2096 & _2097;
    assign _6343 = _2098 | _2012;
    assign _6420 = _6343 ? _2678 : _2745;
    assign _6422 = _2183 ? _1588 : _6420;
    assign _6424 = _2229 ? _1588 : _6422;
    assign _453 = _6424;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2745 <= _1588;
        else
            _2745 <= _453;
    end
    assign _2741 = ~ _1985;
    assign _2742 = _2006 & _2741;
    assign _2746 = _2742 & _2745;
    assign _2748 = _2746 & _2747;
    assign _2752 = _2748 ? _2751 : _1997;
    assign _2740 = _473 == _1756;
    assign _2756 = _2740 ? _2755 : _2752;
    assign _6425 = _2192 ? _5252 : g_sr_0;
    assign _6426 = _2765 ? g_sr_0 : _6425;
    assign _6427 = _2183 ? _6426 : g_sr_0;
    assign _6429 = _2229 ? _1710 : _6427;
    assign _454 = _6429;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_sr_0 <= _1710;
        else
            g_sr_0 <= _454;
    end
    assign _5251 = g_sr_0[14:0];
    assign _5252 = { _5251,
                     _2756 };
    assign _5253 = _5252 ^ _440;
    assign _5254 = _5253 & _438;
    assign _5256 = _5254 == _1710;
    assign _456 = host_lane0_crc_resid;
    assign _5246 = ~ _456;
    assign _5247 = _5246 | g_hunt_0;
    assign _5257 = _5247 & _5256;
    assign _6431 = _5257 ? _1588 : g_hunt_0;
    assign _6432 = _2192 ? _6431 : g_hunt_0;
    assign _6433 = _2765 ? g_hunt_0 : _6432;
    assign _6434 = _2183 ? _6433 : g_hunt_0;
    assign _6436 = _2229 ? _6435 : _6434;
    assign _457 = _6436;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_hunt_0 <= _1588;
        else
            g_hunt_0 <= _457;
    end
    assign _5271 = ~ g_hunt_0;
    assign _5270 = _2183 & _2192;
    assign _5272 = _5270 & _5271;
    assign _5274 = _5272 & _5273;
    assign _5275 = _5274 & _2265;
    assign _6447 = _5275 ? _6446 : _6444;
    assign _2192 = ~ _2191;
    assign _6448 = _2192 ? _6447 : _6444;
    assign _6449 = _2765 ? _6444 : _6448;
    assign _6440 = g_left_0 - _5216;
    assign _6441 = g_data_left_0 ? g_left_0 : _6440;
    assign _6442 = _2191 ? g_left_0 : _6441;
    assign _6443 = _2266 ? _6442 : g_left_0;
    assign _6444 = _2258 ? _6443 : g_left_0;
    assign _6450 = _2183 ? _6449 : _6444;
    assign _6451 = _6438 ? _434 : _6450;
    assign _6453 = _2229 ? _1736 : _6451;
    assign _458 = _6453;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_left_0 <= _1736;
        else
            g_left_0 <= _458;
    end
    assign _2264 = g_left_0 == _1736;
    assign _2265 = ~ _2264;
    assign _2259 = _2191 | g_data_left_0;
    assign _2266 = _2259 | _2265;
    assign _6458 = _2266 ? _6457 : g_cnt_0;
    assign _6459 = _2258 ? _6458 : g_cnt_0;
    assign _6465 = _2183 ? _6464 : _6459;
    assign _6467 = _2229 ? _1710 : _6465;
    assign _459 = _6467;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_cnt_0 <= _1710;
        else
            g_cnt_0 <= _459;
    end
    assign g_data_left_0 = g_cnt_0 < _2210;
    assign _3389 = ~ _2191;
    assign _3390 = _3389 & g_data_left_0;
    assign _3393 = _3390 & _3392;
    assign _3421 = _2258 & _3393;
    assign _3423 = _3421 & _3422;
    assign _6468 = ~ _479;
    assign _6469 = _463 & _6468;
    assign _6470 = _6469 & _3423;
    assign _6474 = _6470 ? _1588 : _6472;
    assign _6256 = f_lane_cmd == _2766;
    assign _6476 = _6256 ? _1588 : _6474;
    assign _6269 = f_lane_cmd == _2736;
    assign _6267 = f_lane_cmd == _2735;
    assign _6270 = _6267 | _6269;
    assign _6271 = _6270 | _520;
    assign _6478 = _6271 ? _1588 : _6476;
    assign _460 = _6478;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1845 <= _1588;
        else
            _1845 <= _460;
    end
    assign _6480 = _1845 | _6479;
    assign _461 = _6480;
    assign _2241 = ~ _479;
    assign _463 = host_pkt0_en;
    assign _2242 = _463 & _2241;
    assign _1838 = g_mode_0 == _1756;
    assign _2243 = _1838 & _2242;
    assign _2244 = _2243 & _461;
    assign _2245 = _1840 | _2244;
    assign _2247 = _2245 & _2246;
    assign _2258 = _2247 & _2257;
    assign _6498 = _2258 ? _6497 : g_run_0;
    assign _6516 = _2183 ? _6515 : _6498;
    assign _6518 = _2229 ? _1596 : _6516;
    assign _464 = _6518;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_run_0 <= _1596;
        else
            g_run_0 <= _464;
    end
    assign _2190 = g_run_0 == _242;
    assign _466 = host_lane0_stuff;
    assign _2185 = _466 == _4122;
    assign _2186 = ~ _2185;
    assign _2191 = _2186 & _2190;
    assign _2765 = _2191 & _2764;
    assign _6531 = _2765 ? _6520 : _6530;
    assign _6520 = _2012 ? _1588 : g_slip_0;
    assign _6532 = _2183 ? _6531 : _6520;
    assign _6534 = _2229 ? _1588 : _6532;
    assign _467 = _6534;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_slip_0 <= _1588;
        else
            g_slip_0 <= _467;
    end
    assign _2006 = _473 == _1757;
    assign _2003 = ~ _1985;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _2000 <= _1588;
        else
            _2000 <= _1997;
    end
    assign _1993 = _552[7:7];
    assign _1992 = _552[6:6];
    assign _1991 = _552[5:5];
    assign _1990 = _552[4:4];
    assign _1989 = _552[3:3];
    assign _1988 = _552[2:2];
    assign _1987 = _552[1:1];
    assign _1986 = _552[0:0];
    assign _469 = host_lane0_data_pin;
    always @* begin
        case (_469)
        0:
            _1994 = _1986;
        1:
            _1994 = _1987;
        2:
            _1994 = _1988;
        3:
            _1994 = _1989;
        4:
            _1994 = _1990;
        5:
            _1994 = _1991;
        6:
            _1994 = _1992;
        default:
            _1994 = _1993;
        endcase
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1997 <= _1588;
        else
            _1997 <= _1994;
    end
    assign _2001 = _1997 ^ _2000;
    assign _2002 = _479 & _2001;
    assign _2004 = _2002 & _2003;
    assign _2007 = _2004 & _2006;
    assign _2008 = _2007 & _1840;
    assign _2012 = _2008 & g_slip_0;
    assign _2013 = ~ _2012;
    assign _2148 = _2013 & _2147;
    assign _471 = host_lane0_samp_lane;
    assign _1984 = _479 & _471;
    assign _1985 = _475 | _1984;
    assign _2182 = _1985 ? _2181 : _2148;
    assign _473 = host_lane0_code;
    assign _2723 = _473 == _1757;
    assign _2724 = ~ _2723;
    assign _475 = host_lane0_clk_pin_en;
    assign _2720 = ~ _475;
    assign _477 = host_lane0_readback;
    assign _479 = host_lane0_dir;
    assign _2717 = ~ _479;
    assign _2718 = _1840 & _2717;
    assign _2719 = _2718 & _477;
    assign _2721 = _2719 & _2720;
    assign _2725 = _2721 & _2724;
    assign _2726 = _2725 & _2182;
    assign _2731 = _2726 & _2730;
    assign _6548 = _2731 ? _4122 : _6546;
    assign _6602 = _2183 ? _6601 : _6548;
    assign _2237 = f_lane_cmd == _2735;
    assign _6604 = _2237 ? _4122 : _6602;
    assign _6438 = f_lane_cmd == _3487;
    assign _6611 = _6438 ? _6610 : _6604;
    assign _2229 = f_lane_cmd == _2766;
    assign _6618 = _2229 ? _6617 : _6611;
    assign _4399 = _1191[90:88];
    assign _4398 = _1185[90:88];
    assign _4397 = _1179[90:88];
    assign _4396 = _600[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4396;
        1:
            f_w_tx_pin = _4397;
        2:
            f_w_tx_pin = _4398;
        default:
            f_w_tx_pin = _4399;
        endcase
    end
    assign _4392 = _1191[87:87];
    assign _4391 = _1185[87:87];
    assign _4390 = _1179[87:87];
    assign _4389 = _600[87:87];
    always @* begin
        case (f_winner)
        0:
            _4393 = _4389;
        1:
            _4393 = _4390;
        2:
            _4393 = _4391;
        default:
            _4393 = _4392;
        endcase
    end
    assign _6535 = ~ _4393;
    assign _6536 = _1727 & _6535;
    assign _6538 = _6536 ? f_w_tx_pin : _1596;
    assign f_lane_cmd = _6538;
    assign _2715 = f_lane_cmd == _2736;
    assign _2716 = _2715 | _520;
    assign _6620 = _2716 ? _4122 : _6618;
    assign _481 = _6620;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_mode_0 <= _4122;
        else
            g_mode_0 <= _481;
    end
    assign _1840 = g_mode_0 == _1757;
    assign _1983 = _1840 & _479;
    assign _2183 = _1983 & _2182;
    assign _2193 = _2183 & _2192;
    assign _2198 = _2193 & _2197;
    assign _2212 = _2198 & g_data_left_0;
    assign _2221 = _2212 & _2220;
    assign g_rx_push_0 = _2221 & _2226;
    assign _2232 = g_rx_push_0 & _2231;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            g_push_r_0 <= _1588;
        else
            g_push_r_0 <= _2232;
    end
    assign _2284 = g_push_r_0 | _2283;
    assign _2837 = _2284 & _2836;
    assign _5435 = _2837 | _2876;
    assign _483 = host_rx_to_tx;
    assign _5436 = _483 & _5435;
    assign _484 = _5436;
    assign _4751 = _484 | _4750;
    assign _4753 = _4751 & _4752;
    assign _6621 = _4753 ^ _5789;
    assign _6627 = _6621 ? _6626 : _485;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _6630 <= _1736;
        else
            _6630 <= _6627;
    end
    assign _485 = _6630;
    assign f_tx_empty = _485 == _1736;
    assign _6637 = ~ f_tx_empty;
    assign _6639 = _6637 & f_tx_head_mark;
    assign _6634 = f_a_tx_op == _1757;
    assign _3380 = _670[28:27];
    assign _3378 = _1191[95:94];
    assign _3377 = _1185[95:94];
    assign _3376 = _1179[95:94];
    assign _3375 = _600[95:94];
    always @* begin
        case (f_winner)
        0:
            _3379 = _3375;
        1:
            _3379 = _3376;
        2:
            _3379 = _3377;
        default:
            _3379 = _3378;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3380 : _3379;
    assign _6632 = f_a_tx_op == _1756;
    assign _6635 = _6632 | _6634;
    assign _6636 = f_act_en & _6635;
    assign _6640 = _6636 ? _6639 : f_tx_last;
    assign _486 = _6640;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tx_last <= _1588;
        else
            f_tx_last <= _486;
    end
    assign _1313 = _1179[62:62];
    assign _1312 = _1310 == _3111;
    assign _1314 = _1312 & _1313;
    assign _1315 = _1314 & f_tx_last;
    assign _1316 = ~ _1315;
    assign _1310 = _1179[61:58];
    always @* begin
        case (_1310)
        0:
            _1317 = _1316;
        1:
            _1317 = _1005;
        2:
            _1317 = _1009;
        3:
            _1317 = _1013;
        4:
            _1317 = f_tx_empty;
        5:
            _1317 = _1017;
        6:
            _1317 = f_flag6;
        7:
            _1317 = f_match_a;
        8:
            _1317 = _1069;
        9:
            _1317 = _1072;
        10:
            _1317 = _1075;
        11:
            _1317 = _1078;
        12:
            _1317 = _1083;
        13:
            _1317 = f_flag13;
        14:
            _1317 = _1106;
        default:
            _1317 = f_flag15;
        endcase
    end
    assign _1318 = _1317 ^ _1313;
    assign _1305 = _1179[57:42];
    assign _1307 = _1305 == _1585;
    assign _1295 = _499[105:90];
    assign _1294 = _595[105:90];
    assign _1292 = f_beat == _2735;
    assign _1293 = f_in_fetch & _1292;
    assign _1296 = _1293 ? _1295 : _1294;
    assign _1297 = { gnd,
                     _1296 };
    assign _1298 = _1297 + _1280;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1301 <= _1665;
        else
            _1301 <= _1298;
    end
    assign _1302 = _1301 < _1227;
    assign _1303 = ~ _1302;
    assign _1287 = _1179[41:26];
    assign _1289 = _1287 == _1710;
    assign _1280 = { _1644,
                     _1279 };
    assign _1232 = _499[89:74];
    assign _1231 = _595[89:74];
    assign _1229 = f_beat == _2735;
    assign _1230 = f_in_fetch & _1229;
    assign _1233 = _1230 ? _1232 : _1231;
    assign _1234 = { gnd,
                     _1233 };
    assign _1281 = _1234 + _1280;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _1284 <= _1665;
        else
            _1284 <= _1281;
    end
    assign gnd = 1'b0;
    assign _1227 = { gnd,
                     _1224 };
    assign _1285 = _1227 < _1284;
    assign _1286 = ~ _1285;
    assign _1290 = _1286 | _1289;
    assign _1304 = _1290 & _1303;
    assign _6670 = { _1603,
                     _6669 };
    assign _6663 = f_pre_fix & f_tick;
    assign _6664 = { _6789,
                     _6663 };
    assign _6660 = _636 + _6786;
    assign _6656 = _636 == _1585;
    assign _6657 = ~ _6656;
    assign _6658 = f_tick & _6657;
    assign _6661 = _6658 ? _6660 : _636;
    assign _6653 = f_ent_rst[2:2];
    assign _6654 = f_pre_fix & _6653;
    assign _6665 = _6654 ? _6664 : _6661;
    assign _6648 = f_a_rst[2:2];
    assign _6649 = f_act_en & _6648;
    assign _6671 = _6649 ? _6670 : _6665;
    assign _6673 = _2674 ? _1710 : _6671;
    assign _487 = _6673;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _636 <= _1710;
        else
            _636 <= _487;
    end
    assign _1564 = _1534[0:0];
    assign _1566 = _1564 ? _953 : _1596;
    assign _1561 = _1534[1:1];
    assign _1563 = _1561 ? _920 : _1596;
    assign _1567 = _1563 < _1566;
    assign _1568 = _1567 ? _1566 : _1563;
    assign _1556 = _1534[2:2];
    assign _1558 = _1556 ? _885 : _1596;
    assign _1553 = _1534[3:3];
    assign _1555 = _1553 ? _852 : _1596;
    assign _1559 = _1555 < _1558;
    assign _1560 = _1559 ? _1558 : _1555;
    assign _1569 = _1560 < _1568;
    assign _1570 = _1569 ? _1568 : _1560;
    assign _1546 = _1534[4:4];
    assign _1548 = _1546 ? _815 : _1596;
    assign _1543 = _1534[5:5];
    assign _1545 = _1543 ? _782 : _1596;
    assign _1549 = _1545 < _1548;
    assign _1550 = _1549 ? _1548 : _1545;
    assign _1538 = _1534[6:6];
    assign _1540 = _1538 ? _747 : _1596;
    assign _1533 = _499[39:32];
    assign _1532 = _589[39:32];
    assign _1530 = f_beat == _2736;
    assign _1531 = f_in_fetch & _1530;
    assign _1534 = _1531 ? _1533 : _1532;
    assign _1535 = _1534[7:7];
    assign _1537 = _1535 ? _714 : _1596;
    assign _1541 = _1537 < _1540;
    assign _1542 = _1541 ? _1540 : _1537;
    assign _1551 = _1542 < _1550;
    assign _1552 = _1551 ? _1550 : _1542;
    assign _1571 = _1552 < _1570;
    assign _1572 = _1571 ? _1570 : _1552;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_adjage3 <= _1596;
        else
            f_adjage3 <= _1572;
    end
    assign _1428 = _1398[0:0];
    assign _1430 = _1428 ? _953 : _1596;
    assign _1425 = _1398[1:1];
    assign _1427 = _1425 ? _920 : _1596;
    assign _1431 = _1427 < _1430;
    assign _1432 = _1431 ? _1430 : _1427;
    assign _1420 = _1398[2:2];
    assign _1422 = _1420 ? _885 : _1596;
    assign _1417 = _1398[3:3];
    assign _1419 = _1417 ? _852 : _1596;
    assign _1423 = _1419 < _1422;
    assign _1424 = _1423 ? _1422 : _1419;
    assign _1433 = _1424 < _1432;
    assign _1434 = _1433 ? _1432 : _1424;
    assign _1410 = _1398[4:4];
    assign _1412 = _1410 ? _815 : _1596;
    assign _1407 = _1398[5:5];
    assign _1409 = _1407 ? _782 : _1596;
    assign _1413 = _1409 < _1412;
    assign _1414 = _1413 ? _1412 : _1409;
    assign _1402 = _1398[6:6];
    assign _1404 = _1402 ? _747 : _1596;
    assign _1397 = _499[55:48];
    assign _6676 = f_beat == _3487;
    assign _6677 = _6676 ? _499 : _592;
    assign _6674 = _540 == _1756;
    assign _6678 = _6674 ? _6677 : _592;
    assign _488 = _6678;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _592 <= _588;
        else
            _592 <= _488;
    end
    assign _1396 = _592[55:48];
    assign _1394 = f_beat == _3487;
    assign _1395 = f_in_fetch & _1394;
    assign _1398 = _1395 ? _1397 : _1396;
    assign _1399 = _1398[7:7];
    assign _1401 = _1399 ? _714 : _1596;
    assign _1405 = _1401 < _1404;
    assign _1406 = _1405 ? _1404 : _1401;
    assign _1415 = _1406 < _1414;
    assign _1416 = _1415 ? _1414 : _1406;
    assign _1435 = _1416 < _1434;
    assign _1436 = _1435 ? _1434 : _1416;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_adjage2 <= _1596;
        else
            f_adjage2 <= _1436;
    end
    assign _1271 = _1241[0:0];
    assign _1273 = _1271 ? _953 : _1596;
    assign _1268 = _1241[1:1];
    assign _1270 = _1268 ? _920 : _1596;
    assign _1274 = _1270 < _1273;
    assign _1275 = _1274 ? _1273 : _1270;
    assign _1263 = _1241[2:2];
    assign _1265 = _1263 ? _885 : _1596;
    assign _1260 = _1241[3:3];
    assign _1262 = _1260 ? _852 : _1596;
    assign _1266 = _1262 < _1265;
    assign _1267 = _1266 ? _1265 : _1262;
    assign _1276 = _1267 < _1275;
    assign _1277 = _1276 ? _1275 : _1267;
    assign _1253 = _1241[4:4];
    assign _1255 = _1253 ? _815 : _1596;
    assign _1250 = _1241[5:5];
    assign _1252 = _1250 ? _782 : _1596;
    assign _1256 = _1252 < _1255;
    assign _1257 = _1256 ? _1255 : _1252;
    assign _1245 = _1241[6:6];
    assign _1247 = _1245 ? _747 : _1596;
    assign _1240 = _499[71:64];
    assign _6681 = f_beat == _2735;
    assign _6682 = _6681 ? _499 : _595;
    assign _6679 = _540 == _1756;
    assign _6683 = _6679 ? _6682 : _595;
    assign _489 = _6683;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _595 <= _588;
        else
            _595 <= _489;
    end
    assign _1239 = _595[71:64];
    assign _1237 = f_beat == _2735;
    assign _1238 = f_in_fetch & _1237;
    assign _1241 = _1238 ? _1240 : _1239;
    assign _1242 = _1241[7:7];
    assign _1244 = _1242 ? _714 : _1596;
    assign _1248 = _1244 < _1247;
    assign _1249 = _1248 ? _1247 : _1244;
    assign _1258 = _1249 < _1257;
    assign _1259 = _1258 ? _1257 : _1249;
    assign _1278 = _1259 < _1277;
    assign _1279 = _1278 ? _1277 : _1259;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_adjage1 <= _1596;
        else
            f_adjage1 <= _1279;
    end
    assign _951 = { _4122,
                    f_tick };
    assign _948 = { _4122,
                    f_tick };
    assign _945 = f_tage0 + _2766;
    assign _6685 = _540 == _1757;
    assign _6687 = _6685 ? _1596 : f_tage0;
    assign _6684 = _540 == _1756;
    assign _6688 = _6684 ? _952 : _6687;
    assign _490 = _6688;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage0 <= _1596;
        else
            f_tage0 <= _490;
    end
    assign _940 = f_tage0 == _3481;
    assign _941 = ~ _940;
    assign _935 = f_changed[0:0];
    assign _942 = _935 & _941;
    assign _943 = _942 & f_tick;
    assign _946 = _943 ? _945 : f_tage0;
    assign _932 = f_changed[0:0];
    assign _933 = ~ _932;
    assign _931 = f_chg_now[0:0];
    assign _934 = _931 & _933;
    assign _949 = _934 ? _948 : _946;
    assign _928 = f_changed[0:0];
    assign _927 = f_chg_now[0:0];
    assign _929 = _927 | _928;
    assign _930 = f_pre_fix & _929;
    assign _952 = _930 ? _951 : _949;
    assign _924 = f_changed_all[0:0];
    assign _925 = f_in_fetch & _924;
    assign _953 = _925 ? _952 : _1596;
    assign _922 = _660[0:0];
    assign _954 = _922 ? _953 : _1596;
    assign _918 = { _4122,
                    f_tick };
    assign _915 = { _4122,
                    f_tick };
    assign _912 = f_tage1 + _2766;
    assign _6690 = _540 == _1757;
    assign _6692 = _6690 ? _1596 : f_tage1;
    assign _6689 = _540 == _1756;
    assign _6693 = _6689 ? _919 : _6692;
    assign _491 = _6693;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage1 <= _1596;
        else
            f_tage1 <= _491;
    end
    assign _907 = f_tage1 == _3481;
    assign _908 = ~ _907;
    assign _902 = f_changed[1:1];
    assign _909 = _902 & _908;
    assign _910 = _909 & f_tick;
    assign _913 = _910 ? _912 : f_tage1;
    assign _899 = f_changed[1:1];
    assign _900 = ~ _899;
    assign _898 = f_chg_now[1:1];
    assign _901 = _898 & _900;
    assign _916 = _901 ? _915 : _913;
    assign _895 = f_changed[1:1];
    assign _894 = f_chg_now[1:1];
    assign _896 = _894 | _895;
    assign _897 = f_pre_fix & _896;
    assign _919 = _897 ? _918 : _916;
    assign _891 = f_changed_all[1:1];
    assign _892 = f_in_fetch & _891;
    assign _920 = _892 ? _919 : _1596;
    assign _889 = _660[1:1];
    assign _921 = _889 ? _920 : _1596;
    assign _955 = _921 < _954;
    assign _956 = _955 ? _954 : _921;
    assign _883 = { _4122,
                    f_tick };
    assign _880 = { _4122,
                    f_tick };
    assign _877 = f_tage2 + _2766;
    assign _6695 = _540 == _1757;
    assign _6697 = _6695 ? _1596 : f_tage2;
    assign _6694 = _540 == _1756;
    assign _6698 = _6694 ? _884 : _6697;
    assign _492 = _6698;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage2 <= _1596;
        else
            f_tage2 <= _492;
    end
    assign _872 = f_tage2 == _3481;
    assign _873 = ~ _872;
    assign _867 = f_changed[2:2];
    assign _874 = _867 & _873;
    assign _875 = _874 & f_tick;
    assign _878 = _875 ? _877 : f_tage2;
    assign _864 = f_changed[2:2];
    assign _865 = ~ _864;
    assign _863 = f_chg_now[2:2];
    assign _866 = _863 & _865;
    assign _881 = _866 ? _880 : _878;
    assign _860 = f_changed[2:2];
    assign _859 = f_chg_now[2:2];
    assign _861 = _859 | _860;
    assign _862 = f_pre_fix & _861;
    assign _884 = _862 ? _883 : _881;
    assign _856 = f_changed_all[2:2];
    assign _857 = f_in_fetch & _856;
    assign _885 = _857 ? _884 : _1596;
    assign _854 = _660[2:2];
    assign _886 = _854 ? _885 : _1596;
    assign _850 = { _4122,
                    f_tick };
    assign _847 = { _4122,
                    f_tick };
    assign _844 = f_tage3 + _2766;
    assign _6700 = _540 == _1757;
    assign _6702 = _6700 ? _1596 : f_tage3;
    assign _6699 = _540 == _1756;
    assign _6703 = _6699 ? _851 : _6702;
    assign _493 = _6703;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage3 <= _1596;
        else
            f_tage3 <= _493;
    end
    assign _839 = f_tage3 == _3481;
    assign _840 = ~ _839;
    assign _834 = f_changed[3:3];
    assign _841 = _834 & _840;
    assign _842 = _841 & f_tick;
    assign _845 = _842 ? _844 : f_tage3;
    assign _831 = f_changed[3:3];
    assign _832 = ~ _831;
    assign _830 = f_chg_now[3:3];
    assign _833 = _830 & _832;
    assign _848 = _833 ? _847 : _845;
    assign _827 = f_changed[3:3];
    assign _826 = f_chg_now[3:3];
    assign _828 = _826 | _827;
    assign _829 = f_pre_fix & _828;
    assign _851 = _829 ? _850 : _848;
    assign _823 = f_changed_all[3:3];
    assign _824 = f_in_fetch & _823;
    assign _852 = _824 ? _851 : _1596;
    assign _821 = _660[3:3];
    assign _853 = _821 ? _852 : _1596;
    assign _887 = _853 < _886;
    assign _888 = _887 ? _886 : _853;
    assign _957 = _888 < _956;
    assign _958 = _957 ? _956 : _888;
    assign _813 = { _4122,
                    f_tick };
    assign _810 = { _4122,
                    f_tick };
    assign _807 = f_tage4 + _2766;
    assign _6705 = _540 == _1757;
    assign _6707 = _6705 ? _1596 : f_tage4;
    assign _6704 = _540 == _1756;
    assign _6708 = _6704 ? _814 : _6707;
    assign _494 = _6708;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage4 <= _1596;
        else
            f_tage4 <= _494;
    end
    assign _802 = f_tage4 == _3481;
    assign _803 = ~ _802;
    assign _797 = f_changed[4:4];
    assign _804 = _797 & _803;
    assign _805 = _804 & f_tick;
    assign _808 = _805 ? _807 : f_tage4;
    assign _794 = f_changed[4:4];
    assign _795 = ~ _794;
    assign _793 = f_chg_now[4:4];
    assign _796 = _793 & _795;
    assign _811 = _796 ? _810 : _808;
    assign _790 = f_changed[4:4];
    assign _789 = f_chg_now[4:4];
    assign _791 = _789 | _790;
    assign _792 = f_pre_fix & _791;
    assign _814 = _792 ? _813 : _811;
    assign _786 = f_changed_all[4:4];
    assign _787 = f_in_fetch & _786;
    assign _815 = _787 ? _814 : _1596;
    assign _784 = _660[4:4];
    assign _816 = _784 ? _815 : _1596;
    assign _780 = { _4122,
                    f_tick };
    assign _777 = { _4122,
                    f_tick };
    assign _774 = f_tage5 + _2766;
    assign _6710 = _540 == _1757;
    assign _6712 = _6710 ? _1596 : f_tage5;
    assign _6709 = _540 == _1756;
    assign _6713 = _6709 ? _781 : _6712;
    assign _495 = _6713;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage5 <= _1596;
        else
            f_tage5 <= _495;
    end
    assign _769 = f_tage5 == _3481;
    assign _770 = ~ _769;
    assign _764 = f_changed[5:5];
    assign _771 = _764 & _770;
    assign _772 = _771 & f_tick;
    assign _775 = _772 ? _774 : f_tage5;
    assign _761 = f_changed[5:5];
    assign _762 = ~ _761;
    assign _760 = f_chg_now[5:5];
    assign _763 = _760 & _762;
    assign _778 = _763 ? _777 : _775;
    assign _757 = f_changed[5:5];
    assign _756 = f_chg_now[5:5];
    assign _758 = _756 | _757;
    assign _759 = f_pre_fix & _758;
    assign _781 = _759 ? _780 : _778;
    assign _753 = f_changed_all[5:5];
    assign _754 = f_in_fetch & _753;
    assign _782 = _754 ? _781 : _1596;
    assign _751 = _660[5:5];
    assign _783 = _751 ? _782 : _1596;
    assign _817 = _783 < _816;
    assign _818 = _817 ? _816 : _783;
    assign _745 = { _4122,
                    f_tick };
    assign _742 = { _4122,
                    f_tick };
    assign _739 = f_tage6 + _2766;
    assign _6715 = _540 == _1757;
    assign _6717 = _6715 ? _1596 : f_tage6;
    assign _6714 = _540 == _1756;
    assign _6718 = _6714 ? _746 : _6717;
    assign _496 = _6718;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage6 <= _1596;
        else
            f_tage6 <= _496;
    end
    assign _734 = f_tage6 == _3481;
    assign _735 = ~ _734;
    assign _729 = f_changed[6:6];
    assign _736 = _729 & _735;
    assign _737 = _736 & f_tick;
    assign _740 = _737 ? _739 : f_tage6;
    assign _726 = f_changed[6:6];
    assign _727 = ~ _726;
    assign _725 = f_chg_now[6:6];
    assign _728 = _725 & _727;
    assign _743 = _728 ? _742 : _740;
    assign _722 = f_changed[6:6];
    assign _721 = f_chg_now[6:6];
    assign _723 = _721 | _722;
    assign _724 = f_pre_fix & _723;
    assign _746 = _724 ? _745 : _743;
    assign _718 = f_changed_all[6:6];
    assign _719 = f_in_fetch & _718;
    assign _747 = _719 ? _746 : _1596;
    assign _716 = _660[6:6];
    assign _748 = _716 ? _747 : _1596;
    assign _712 = { _4122,
                    f_tick };
    assign _709 = { _4122,
                    f_tick };
    assign _706 = f_tage7 + _2766;
    assign _6720 = _540 == _1757;
    assign _6722 = _6720 ? _1596 : f_tage7;
    assign _6719 = _540 == _1756;
    assign _6723 = _6719 ? _713 : _6722;
    assign _497 = _6723;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_tage7 <= _1596;
        else
            f_tage7 <= _497;
    end
    assign _689 = f_tage7 == _3481;
    assign _690 = ~ _689;
    assign _684 = f_changed[7:7];
    assign _691 = _684 & _690;
    assign _704 = _691 & f_tick;
    assign _707 = _704 ? _706 : f_tage7;
    assign _681 = f_changed[7:7];
    assign _682 = ~ _681;
    assign _680 = f_chg_now[7:7];
    assign _683 = _680 & _682;
    assign _710 = _683 ? _709 : _707;
    assign _677 = f_changed[7:7];
    assign _676 = f_chg_now[7:7];
    assign _678 = _676 | _677;
    assign _679 = f_pre_fix & _678;
    assign _713 = _679 ? _712 : _710;
    assign _663 = f_changed_all[7:7];
    assign _664 = f_in_fetch & _663;
    assign _714 = _664 ? _713 : _1596;
    assign _659 = _499[87:80];
    assign _499 = ram_rec_rdata;
    assign _6726 = f_beat == _2766;
    assign _6727 = _6726 ? _499 : _598;
    assign _6724 = _540 == _1756;
    assign _6728 = _6724 ? _6727 : _598;
    assign _500 = _6728;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _598 <= _588;
        else
            _598 <= _500;
    end
    assign _658 = _598[87:80];
    assign _656 = f_beat == _2766;
    assign _657 = f_in_fetch & _656;
    assign _660 = _657 ? _659 : _658;
    assign _661 = _660[7:7];
    assign _715 = _661 ? _714 : _1596;
    assign _749 = _715 < _748;
    assign _750 = _749 ? _748 : _715;
    assign _819 = _750 < _818;
    assign _820 = _819 ? _818 : _750;
    assign _959 = _820 < _958;
    assign _960 = _959 ? _958 : _820;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_adjage0 <= _1596;
        else
            f_adjage0 <= _960;
    end
    always @* begin
        case (f_winner)
        0:
            _6667 = f_adjage0;
        1:
            _6667 = f_adjage1;
        2:
            _6667 = f_adjage2;
        default:
            _6667 = f_adjage3;
        endcase
    end
    assign _6669 = f_entry_now ? _1596 : _6667;
    assign _6754 = { _1603,
                     _6669 };
    assign _6750 = f_pre_fix & f_tick;
    assign _6751 = { _6789,
                     _6750 };
    assign _6747 = _633 + _6786;
    assign _6743 = _633 == _1585;
    assign _6744 = ~ _6743;
    assign _701 = 9'b111111111;
    assign _702 = _694 == _701;
    assign _699 = 6'b111111;
    assign _698 = _694[5:0];
    assign _700 = _698 == _699;
    assign _6729 = 9'b000000001;
    assign _6730 = _694 + _6729;
    assign _6732 = _2674 ? _4942 : _6730;
    assign _501 = _6732;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _694 <= _4942;
        else
            _694 <= _501;
    end
    assign _695 = _694[2:0];
    assign _697 = _695 == _3481;
    always @* begin
        case (_671)
        0:
            f_tick = vdd;
        1:
            f_tick = _697;
        2:
            f_tick = _700;
        default:
            f_tick = _702;
        endcase
    end
    assign _6745 = f_tick & _6744;
    assign _6748 = _6745 ? _6747 : _633;
    assign _6734 = _1727 ? _6645 : _1596;
    assign _6735 = f_in_eval ? _6734 : f_ent_rst;
    assign _6737 = _2674 ? _3481 : _6735;
    assign _502 = _6737;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_ent_rst <= _1596;
        else
            f_ent_rst <= _502;
    end
    assign _6740 = f_ent_rst[1:1];
    assign _671 = _670[63:62];
    assign _673 = _671 == _4122;
    assign _674 = ~ _673;
    assign _668 = f_beat == _2735;
    assign _504 = host_pre_entry;
    assign _666 = _504 & f_in_fetch;
    assign _669 = _666 & _668;
    assign f_pre_fix = _669 & _674;
    assign _6741 = f_pre_fix & _6740;
    assign _6752 = _6741 ? _6751 : _6748;
    assign _6738 = f_a_rst[1:1];
    assign _6739 = f_act_en & _6738;
    assign _6755 = _6739 ? _6754 : _6752;
    assign _6757 = _2674 ? _1710 : _6755;
    assign _505 = _6757;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _633 <= _1710;
        else
            _633 <= _505;
    end
    assign _1223 = _1179[25:24];
    always @* begin
        case (_1223)
        0:
            _1224 = f_clk0;
        1:
            _1224 = _633;
        2:
            _1224 = _636;
        default:
            _1224 = _636;
        endcase
    end
    assign _1226 = _1224 == _1585;
    assign _1308 = _1226 ? _1307 : _1304;
    assign _616 = { f_in_eval,
                    f_in_eval };
    assign _617 = { _616,
                    _616 };
    assign _618 = { _617,
                    _617 };
    assign _1191 = f_rec[511:400];
    assign f_chgmask3 = _1191[23:16];
    assign _1185 = f_rec[399:288];
    assign f_chgmask2 = _1185[23:16];
    assign f_chgmask0 = _600[23:16];
    always @* begin
        case (f_winner)
        0:
            _6763 = f_chgmask0;
        1:
            _6763 = f_chgmask1;
        2:
            _6763 = f_chgmask2;
        default:
            _6763 = f_chgmask3;
        endcase
    end
    assign _6764 = _1727 ? _6763 : _1765;
    assign _6765 = ~ _6764;
    assign f_watch = _670[57:50];
    assign _6760 = ~ f_watch;
    assign _6761 = f_changed_all & _6760;
    assign _6766 = _6761 & _6765;
    assign _507 = host_keep_chg;
    assign _6758 = f_in_eval & _507;
    assign _6767 = _6758 ? _6766 : _1765;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _6770 <= _1765;
        else
            _6770 <= _6767;
    end
    assign f_kept = _6770;
    assign _619 = f_kept & _618;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _558 <= _1765;
        else
            _558 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _558;
    assign _6772 = _540 == _1757;
    assign _6774 = _6772 ? _1765 : f_changed;
    assign _6771 = _540 == _1756;
    assign _6775 = _6771 ? f_changed_all : _6774;
    assign _6777 = _2674 ? _1765 : _6775;
    assign _509 = _6777;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_changed <= _1765;
        else
            f_changed <= _509;
    end
    assign _615 = f_changed | f_chg_now;
    assign f_changed_all = _615 | _619;
    assign _1217 = f_changed_all & f_chgmask1;
    assign _1219 = _1217 == _1765;
    assign _1220 = ~ _1219;
    assign f_chgmask1 = _1179[23:16];
    assign _1216 = f_chgmask1 == _1765;
    assign _1221 = _1216 | _1220;
    assign _1210 = _1179[7:0];
    assign _1208 = _1179[15:8];
    assign vdd = 1'b1;
    assign _511 = clear;
    assign _513 = clock;
    assign _515 = pins_in;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _552 <= _1765;
        else
            _552 <= _515;
    end
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pins_s <= _1765;
        else
            f_pins_s <= _552;
    end
    assign _1209 = f_pins_s ^ _1208;
    assign _1211 = _1209 & _1210;
    assign _1213 = _1211 == _1765;
    assign _1179 = f_rec[287:176];
    assign f_valid1 = _1179[111:111];
    assign _1214 = f_valid1 & _1213;
    assign _1222 = _1214 & _1221;
    assign _1309 = _1222 & _1308;
    assign _1319 = _1309 & _1318;
    assign _1358 = _1319 & _1357;
    assign _1359 = f_in_eval & _1358;
    assign _1363 = _1359 & _1362;
    assign f_fire1 = _1363 & _1206;
    assign _1526 = f_fire1 ? _1756 : _1524;
    assign f_winner = f_fire0 ? _4122 : _1526;
    always @* begin
        case (f_winner)
        0:
            _6645 = _6641;
        1:
            _6645 = _6642;
        2:
            _6645 = _6643;
        default:
            _6645 = _6644;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6646 : _6645;
    assign _6778 = f_a_rst[0:0];
    assign _2910 = f_beat == _2736;
    assign f_in_fetch = _540 == _1756;
    assign f_entry_now = f_in_fetch & _2910;
    assign f_act_en = f_entry_now | _1727;
    assign _6779 = f_act_en & _6778;
    assign _6795 = _6779 ? _6794 : _6792;
    assign _6797 = _2674 ? _1710 : _6795;
    assign _516 = _6797;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_clk0 <= _1710;
        else
            f_clk0 <= _516;
    end
    assign _3170 = _670[33:32];
    always @* begin
        case (_3170)
        0:
            _3171 = f_clk0;
        1:
            _3171 = _633;
        2:
            _3171 = _636;
        default:
            _3171 = _636;
        endcase
    end
    assign _3169 = _670[49:34];
    assign _3172 = _3169 < _3171;
    assign _670 = f_rec[63:0];
    assign _3167 = _670[31:31];
    assign _3165 = ~ _1727;
    assign _3166 = f_in_eval & _3165;
    assign _3168 = _3166 & _3167;
    assign _3173 = _3168 & _3172;
    assign _3178 = _3173 & _3177;
    assign _3186 = _3178 | f_unexp_now;
    assign f_viol_now = _3186 | f_amb_now;
    assign _6803 = f_viol_now ? _6802 : f_beat;
    assign _6806 = _1727 ? _6805 : _6803;
    assign _6799 = _540 == _1757;
    assign _6807 = _6799 ? _6806 : f_beat;
    assign _6798 = _540 == _1756;
    assign _6810 = _6798 ? _6809 : _6807;
    assign _6812 = _2674 ? _1596 : _6810;
    assign _517 = _6812;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_beat <= _1596;
        else
            f_beat <= _517;
    end
    assign _6815 = f_beat == _2736;
    assign _6816 = _6815 ? _499 : _589;
    assign _6813 = _540 == _1756;
    assign _6817 = _6813 ? _6816 : _589;
    assign _518 = _6817;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _589 <= _588;
        else
            _589 <= _518;
    end
    assign f_rec = { _589,
                     _592,
                     _595,
                     _598 };
    assign _600 = f_rec[175:64];
    assign f_valid0 = _600[111:111];
    assign _608 = f_valid0 & _607;
    assign _626 = _608 & _625;
    assign _990 = _626 & _989;
    assign _1117 = _990 & _1116;
    assign _1164 = _1117 & _1163;
    assign f_in_eval = _540 == _1757;
    assign _1165 = f_in_eval & _1164;
    assign _1174 = _1165 & _1173;
    assign f_fire0 = _1174 & _1206;
    assign _1616 = f_fire0 | f_fire1;
    assign _1617 = _1616 | f_fire2;
    assign _1727 = _1617 | f_fire3;
    assign _6836 = _1727 ? _6835 : _6833;
    assign _6821 = _540 == _3120;
    assign _6823 = _6821 ? _4122 : _540;
    assign _6819 = _540 == _1757;
    assign _6837 = _6819 ? _6836 : _6823;
    assign _6818 = _540 == _1756;
    assign _6840 = _6818 ? _6839 : _6837;
    assign _520 = host_stop;
    assign _6842 = _520 ? _4122 : _6840;
    assign _6844 = _2674 ? _1756 : _6842;
    assign _521 = _6844;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            _540 <= _4122;
        else
            _540 <= _521;
    end
    assign _542 = _540 == _4122;
    assign _523 = host_verify;
    assign _4480 = _523 & _542;
    assign _4482 = _4480 & _4481;
    assign _6846 = _4482 ? _2678 : f_sweeping;
    assign _6856 = f_sweeping ? _6855 : _6846;
    assign _524 = _6856;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_sweeping <= _1588;
        else
            f_sweeping <= _524;
    end
    assign _6869 = f_sweeping ? _6868 : _6862;
    assign _525 = _6869;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_image_valid <= _1588;
        else
            f_image_valid <= _525;
    end
    assign _527 = host_start;
    assign _2665 = _527 & f_image_valid;
    assign _2671 = _2665 & _2670;
    assign _2674 = _2671 & _2673;
    assign _6902 = _2674 ? _1765 : _6900;
    assign _528 = _6902;
    always @(posedge _513 or posedge _511) begin
        if (_511)
            f_pout <= _1765;
        else
            f_pout <= _528;
    end
    assign _3007 = f_pout[7:7];
    assign _530 = host_pin_src;
    assign _3003 = _530[23:21];
    always @* begin
        case (_3003)
        0:
            _3014 = _3007;
        1:
            _3014 = f_lane0_out;
        2:
            _3014 = _3008;
        3:
            _3014 = _3009;
        4:
            _3014 = _3011;
        5:
            _3014 = f_lane1_out;
        6:
            _3014 = _3012;
        default:
            _3014 = _3013;
        endcase
    end
    assign _532 = host_pin_src_hi;
    assign _3002 = _532[7:7];
    assign _3024 = _3002 ? _3023 : _3014;
    assign _3109 = { _3024,
                     _3036,
                     _3048,
                     _3060,
                     _3072,
                     _3084,
                     _3096,
                     _3108 };
    assign _6904 = _3109 & _6903;
    assign tr_gap = f_tr_gap;
    assign pins_out = _6904;
    assign pins_oe = _4435;
    assign st_running = _4365;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1737;
    assign st_accepting = _4364;
    assign st_taken = _3164;
    assign st_taken_edge = _3203;
    assign st_viol = _3190;
    assign st_viol_kind = _3200;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2839;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4360;
    assign st_rx_empty = _4146;
    assign st_vlog_data = _4144;
    assign st_vlog_empty = _3612;
    assign st_cov_rdata = _3620;
    assign st_irq = _3616;
    assign st_halted_viol = _3572;
    assign st_rx_overflow = _3565;
    assign st_vlog_overflow = _3547;
    assign st_cov_overrun = _3540;
    assign st_host_err = _3500;
    assign st_host_err_cause = _3505;
    assign st_lane_active = _3444;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3439;
    assign st_tx_underrun = _3415;
    assign st_digest = _3194;
    assign st_trip = trip_r;
    assign st_drops = _3001;
    assign st_lane_status = _2834;
    assign st_pkt_busy = _273;
    assign st_pkt_rdata = _2692;
    assign st_pkt_cnt = _2686;
    assign st_cnt = _1003;
    assign st_crc = _2685;
    assign st_spec_locs = _1865;
    assign st_trace_ptr = _1812;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _2677;
    assign ram_rec_addr = _2661;
    assign ram_rec_re = _2650;
    assign ram_rec_we = _2644;
    assign ram_rec_wdata = _2625;
    assign ram_rec_bm = _1979;
    assign ram_cov_addr = _1821;
    assign ram_cov_re = _1809;
    assign ram_cov_we = _1804;
    assign ram_cov_wdata = _1790;

endmodule
