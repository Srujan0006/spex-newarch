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
    host_tbl_we,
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
    host_tbl_size,
    host_tbl_base,
    host_tbl_ro,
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
    host_tbl_en,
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
    st_tbl_late,
    st_tbl_drops,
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
    input host_tbl_we;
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
    input [3:0] host_tbl_size;
    input [7:0] host_tbl_base;
    input host_tbl_ro;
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
    input host_tbl_en;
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
    output st_tbl_late;
    output [3:0] st_tbl_drops;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [15:0] ram_rec_bm;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _602;
    wire [23:0] _605;
    wire [23:0] _606;
    wire [23:0] _1;
    reg [23:0] _603;
    wire [31:0] _1811;
    wire [11:0] _1805;
    wire _1802;
    wire _1803;
    wire [11:0] _1804;
    wire _1806;
    wire [11:0] _1807;
    wire [11:0] _1808;
    wire [11:0] _1794;
    wire [11:0] _1631;
    wire [11:0] _1628;
    wire [12:0] _1625;
    wire [9:0] _1622;
    wire [12:0] _1623;
    wire [12:0] _1624;
    wire [2:0] _1618;
    reg [2:0] _1598;
    wire [2:0] _2;
    reg [2:0] _1619;
    wire [12:0] _1620;
    wire [12:0] _1605;
    wire [12:0] _1604;
    wire [15:0] _1599;
    wire _1603;
    wire [12:0] _1606;
    wire [12:0] _3;
    reg [12:0] _1615;
    wire _1621;
    wire [12:0] _1626;
    wire [12:0] _1612;
    wire _1627;
    wire [11:0] _1630;
    wire _1610;
    wire [15:0] _1607;
    wire _1608;
    wire _4;
    reg _1611;
    wire [11:0] _1632;
    wire [11:0] _5;
    reg [11:0] _1795;
    wire [11:0] _1635;
    reg [1:0] _1601;
    reg [15:0] _1602;
    wire [15:0] _1633;
    wire _1634;
    wire [11:0] _1637;
    wire [11:0] _6;
    reg [11:0] _1792;
    wire _1796;
    wire _1797;
    wire [11:0] _1798;
    wire [11:0] _1789;
    wire _1799;
    wire [11:0] _1800;
    wire [7:0] _1787;
    wire _1788;
    wire [11:0] _1801;
    wire [7:0] _1785;
    wire [7:0] _1784;
    wire [1:0] _1779;
    wire [1:0] _1778;
    wire _1764;
    wire _1756;
    wire _1765;
    wire _7;
    reg _1777;
    wire [1:0] _1780;
    wire [6:0] _1774;
    wire [8:0] _1781;
    wire [7:0] _1772;
    wire [8:0] _1773;
    wire [8:0] _1782;
    wire _1783;
    wire [7:0] _1786;
    wire [31:0] _1809;
    wire [31:0] _9;
    wire [31:0] _1810;
    wire [31:0] _1812;
    wire _1825;
    wire _1826;
    wire _1830;
    wire _1823;
    wire _1818;
    wire _1816;
    wire _1814;
    wire _1813;
    wire _1815;
    wire _1817;
    wire _1819;
    wire f_host_cov_we;
    wire _1828;
    wire _1827;
    wire _1829;
    wire _1831;
    wire [7:0] _13;
    reg [7:0] _1842;
    wire [7:0] _14;
    reg [7:0] _1838;
    wire [7:0] _16;
    wire [7:0] _1835;
    wire [7:0] _1839;
    wire [7:0] _1843;
    wire _2043;
    wire _2042;
    wire _2041;
    wire _2040;
    wire _2039;
    wire _2038;
    wire _2037;
    wire _2035;
    wire _2036;
    wire _2033;
    wire _2034;
    wire _2031;
    wire _2032;
    wire _2029;
    wire _2030;
    wire _2026;
    wire _2027;
    wire _2028;
    wire _2023;
    wire _2024;
    wire _2025;
    wire _2019;
    wire _2020;
    wire _2021;
    wire _2022;
    wire _2015;
    wire _2016;
    wire _2017;
    wire _2018;
    wire _2011;
    wire _2010;
    wire _2012;
    wire _2009;
    wire _2013;
    wire [3:0] _2006;
    wire [3:0] _2005;
    wire [3:0] _2007;
    wire _2008;
    wire _2014;
    wire [15:0] _2044;
    wire [7:0] _20;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2360;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2670;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2706;
    wire [7:0] _25;
    reg [7:0] f_tb_w;
    wire [7:0] _27;
    wire [7:0] _2719;
    wire [7:0] _28;
    reg [7:0] _2718;
    wire [7:0] _2720;
    wire [7:0] _2721;
    wire [7:0] _2722;
    wire [7:0] _2723;
    wire [15:0] _2724;
    wire [31:0] _2725;
    wire [63:0] _2726;
    wire [127:0] _2727;
    wire _2745;
    wire _2743;
    wire _2729;
    wire _2728;
    wire _2730;
    wire _2731;
    wire _2744;
    wire _2753;
    wire _2747;
    wire _2751;
    wire _2752;
    wire _2754;
    wire _2746;
    wire _2755;
    wire [1:0] _2764;
    wire [7:0] _2765;
    wire [7:0] _2762;
    wire [11:0] _33;
    wire [7:0] _2757;
    wire [7:0] _2756;
    wire [7:0] _2758;
    wire [7:0] _2763;
    wire [7:0] _2766;
    wire [3:0] _2783;
    wire [3:0] _2789;
    wire [3:0] _2790;
    wire [3:0] _2785;
    wire _2786;
    wire _2787;
    wire _2788;
    wire [3:0] _2791;
    wire [3:0] _2793;
    wire [3:0] _35;
    reg [3:0] _2784;
    wire _2829;
    wire _2780;
    wire f_tb_lost;
    wire _2823;
    wire _2824;
    wire _2825;
    wire _2830;
    wire _2832;
    wire _37;
    reg _2828;
    wire _2837;
    wire _2838;
    wire _2840;
    wire _39;
    reg _2835;
    wire [23:0] _2844;
    wire [7:0] _2871;
    wire [7:0] _47;
    reg [7:0] _2850;
    wire [2:0] _2924;
    wire [2:0] _2925;
    wire [2:0] _2894;
    wire [2:0] _2893;
    wire [2:0] _2895;
    wire [2:0] _2896;
    wire [2:0] _2926;
    wire [2:0] _2928;
    wire [2:0] _2930;
    wire [2:0] _50;
    reg [2:0] _2892;
    wire [7:0] _2991;
    wire [2:0] _2984;
    wire [2:0] _2954;
    wire [2:0] _2955;
    wire [2:0] _2985;
    wire [2:0] _2987;
    wire [2:0] _2989;
    wire [2:0] _51;
    reg [2:0] _2951;
    wire [7:0] _2990;
    wire [15:0] _2992;
    wire [7:0] _3020;
    wire [7:0] _3021;
    wire _3017;
    wire _3018;
    wire _3009;
    wire _3006;
    wire _3007;
    wire _3003;
    wire _3000;
    wire _3001;
    wire _3002;
    wire _3004;
    wire _3008;
    wire _3010;
    wire _2999;
    wire _3011;
    wire _3012;
    wire _3019;
    wire [7:0] _3022;
    wire [7:0] _3024;
    wire [7:0] _53;
    reg [7:0] _3015;
    wire [7:0] _3060;
    wire _3056;
    wire _3057;
    wire _3048;
    wire _3045;
    wire _3046;
    wire _3042;
    wire _3039;
    wire _3040;
    wire _3041;
    wire _3043;
    wire _3047;
    wire _3049;
    wire _2998;
    wire _3037;
    wire _3038;
    wire _3050;
    wire _3051;
    wire _3058;
    wire [7:0] _3061;
    wire [7:0] _3063;
    wire [7:0] _54;
    reg [7:0] _3054;
    wire [7:0] _3112;
    wire _3108;
    wire _3109;
    wire _3102;
    wire _3103;
    wire _3110;
    wire [7:0] _3113;
    wire [7:0] _3115;
    wire [7:0] _55;
    reg [7:0] _3106;
    wire [7:0] _3127;
    wire _3123;
    wire _3124;
    wire _3125;
    wire [7:0] _3128;
    wire [7:0] _3130;
    wire [7:0] _56;
    reg [7:0] _3121;
    wire [7:0] _3147;
    wire _3143;
    wire _3144;
    wire _3138;
    wire _3145;
    wire [7:0] _3148;
    wire _58;
    wire [7:0] _3150;
    wire [7:0] _59;
    reg [7:0] _3141;
    wire [39:0] _3151;
    wire _3301;
    wire _3302;
    wire _3299;
    wire _3303;
    reg [7:0] _3293;
    wire [7:0] _3284;
    wire [7:0] _3285;
    wire [7:0] _3286;
    reg [7:0] _3289;
    wire [7:0] _3276;
    wire [7:0] _61;
    wire [7:0] _3277;
    reg [7:0] _3280;
    wire [7:0] _3290;
    wire [7:0] _3294;
    wire _3296;
    wire _3297;
    wire _3273;
    wire _3274;
    wire [1:0] _3270;
    wire _3271;
    wire _3275;
    wire _3267;
    wire [5:0] _3265;
    wire _3266;
    wire _3268;
    wire _3264;
    wire _3269;
    wire [3:0] f_trip_now;
    wire [3:0] _3305;
    wire [3:0] _3307;
    wire [3:0] _62;
    reg [3:0] trip_r;
    wire [31:0] _3343;
    wire [31:0] _3519;
    wire _3517;
    wire [31:0] _3520;
    wire _3509;
    wire [31:0] _3512;
    wire _3501;
    wire [31:0] _3504;
    wire _3493;
    wire [31:0] _3496;
    wire _3485;
    wire [31:0] _3488;
    wire _3477;
    wire [31:0] _3480;
    wire _3469;
    wire [31:0] _3472;
    wire _3461;
    wire [31:0] _3464;
    wire _3453;
    wire [31:0] _3456;
    wire _3445;
    wire [31:0] _3448;
    wire _3437;
    wire [31:0] _3440;
    wire _3429;
    wire [31:0] _3432;
    wire _3421;
    wire [31:0] _3424;
    wire _3413;
    wire [31:0] _3416;
    wire _3405;
    wire [31:0] _3408;
    wire _3397;
    wire [31:0] _3400;
    wire _3389;
    wire [31:0] _3392;
    wire _3381;
    wire [31:0] _3384;
    wire _3373;
    wire [31:0] _3376;
    wire _3365;
    wire [31:0] _3368;
    wire [7:0] _3357;
    wire [5:0] _3356;
    wire [1:0] _3354;
    wire [1:0] _3355;
    wire [19:0] _3358;
    wire [31:0] _3360;
    wire [31:0] _3361;
    wire [30:0] _3362;
    wire [31:0] _3364;
    wire [31:0] _3369;
    wire [30:0] _3370;
    wire [31:0] _3372;
    wire [31:0] _3377;
    wire [30:0] _3378;
    wire [31:0] _3380;
    wire [31:0] _3385;
    wire [30:0] _3386;
    wire [31:0] _3388;
    wire [31:0] _3393;
    wire [30:0] _3394;
    wire [31:0] _3396;
    wire [31:0] _3401;
    wire [30:0] _3402;
    wire [31:0] _3404;
    wire [31:0] _3409;
    wire [30:0] _3410;
    wire [31:0] _3412;
    wire [31:0] _3417;
    wire [30:0] _3418;
    wire [31:0] _3420;
    wire [31:0] _3425;
    wire [30:0] _3426;
    wire [31:0] _3428;
    wire [31:0] _3433;
    wire [30:0] _3434;
    wire [31:0] _3436;
    wire [31:0] _3441;
    wire [30:0] _3442;
    wire [31:0] _3444;
    wire [31:0] _3449;
    wire [30:0] _3450;
    wire [31:0] _3452;
    wire [31:0] _3457;
    wire [30:0] _3458;
    wire [31:0] _3460;
    wire [31:0] _3465;
    wire [30:0] _3466;
    wire [31:0] _3468;
    wire [31:0] _3473;
    wire [30:0] _3474;
    wire [31:0] _3476;
    wire [31:0] _3481;
    wire [30:0] _3482;
    wire [31:0] _3484;
    wire [31:0] _3489;
    wire [30:0] _3490;
    wire [31:0] _3492;
    wire [31:0] _3497;
    wire [30:0] _3498;
    wire [31:0] _3500;
    wire [31:0] _3505;
    wire [30:0] _3506;
    wire [31:0] _3508;
    wire [31:0] _3513;
    wire [30:0] _3514;
    wire [31:0] _3516;
    wire [31:0] _3521;
    wire _3341;
    wire [31:0] _3522;
    reg _3310;
    wire _3311;
    wire [31:0] _3524;
    wire [31:0] _64;
    reg [31:0] _3344;
    wire _3552;
    wire _3557;
    wire _3541;
    wire _3546;
    wire _3558;
    wire _3535;
    wire _3559;
    wire _3564;
    wire _3566;
    wire _66;
    reg _3562;
    wire _3582;
    wire _3587;
    wire _3589;
    wire _68;
    reg _3585;
    wire [1:0] _3590;
    wire [2:0] _3653;
    wire [2:0] _3655;
    wire [2:0] _73;
    reg [2:0] _3652;
    wire _3648;
    wire [2:0] _3638;
    wire [2:0] _3634;
    wire [2:0] _3635;
    wire [2:0] _3639;
    wire [2:0] _3630;
    wire [2:0] _3629;
    wire [2:0] _3631;
    wire [2:0] _3628;
    wire [2:0] _3632;
    wire [2:0] _3640;
    wire _3623;
    wire _3619;
    wire _3620;
    wire _3621;
    wire _3622;
    wire _3624;
    wire _3625;
    wire _3612;
    wire _3613;
    wire _3611;
    wire _3614;
    wire _3615;
    wire _3616;
    wire _3608;
    wire _3609;
    wire [1:0] _76;
    wire _3606;
    wire _3607;
    wire _3610;
    wire _3617;
    wire _77;
    reg f_tw_v;
    wire _3602;
    wire _3603;
    wire _78;
    reg _1771;
    wire _3599;
    wire _3598;
    wire _3600;
    wire _3596;
    wire _80;
    wire _82;
    wire _3595;
    wire _3597;
    wire _3601;
    wire _3604;
    wire _3593;
    wire _84;
    wire _3591;
    wire _3592;
    wire _3594;
    wire _3605;
    wire _3618;
    wire _3626;
    wire [2:0] _3641;
    wire _3643;
    wire _3644;
    wire _3649;
    wire _3657;
    wire _86;
    wire _3659;
    wire _87;
    reg _3647;
    wire _3136;
    wire [7:0] _3661;
    wire [7:0] _3662;
    wire [7:0] _3664;
    wire [7:0] _89;
    reg [7:0] _1834;
    wire _3671;
    wire _3673;
    wire _91;
    wire _598;
    wire _599;
    wire [23:0] _591;
    wire [23:0] _3667;
    wire [23:0] _3666;
    wire [23:0] _3668;
    wire [23:0] _3669;
    wire [23:0] _92;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _592;
    wire _587;
    wire _593;
    wire _594;
    wire _600;
    wire _3674;
    wire _3676;
    wire _93;
    reg tr_full;
    wire [7:0] _95;
    wire [7:0] _582;
    wire _584;
    wire _585;
    wire _3678;
    wire _3680;
    wire _96;
    reg f_tr_first;
    wire _570;
    wire _565;
    wire _566;
    wire _571;
    wire _586;
    wire _3135;
    wire _3137;
    wire [7:0] _97;
    reg [7:0] _1763;
    wire [7:0] _1760;
    wire _3132;
    wire _3133;
    wire _3681;
    wire _3682;
    wire _98;
    reg _1755;
    wire _3683;
    wire _99;
    reg f_tr_on;
    wire _1751;
    wire _1750;
    wire _1752;
    wire _3131;
    wire _3134;
    wire _3684;
    wire _3689;
    wire _3691;
    wire _100;
    reg _3687;
    wire _3118;
    wire _3696;
    wire _3698;
    wire _102;
    reg _3694;
    wire _3699;
    wire f_pkt_drop1;
    wire _104;
    wire _3701;
    wire f_pkt_drop0;
    wire _105;
    wire _3708;
    wire _3706;
    wire _3100;
    wire _3093;
    wire _3101;
    wire _3035;
    wire _3031;
    wire _3036;
    wire _3703;
    wire _106;
    wire _3704;
    wire _3705;
    wire _3707;
    wire _3709;
    wire _3714;
    wire _3716;
    wire _107;
    reg _3712;
    wire _3720;
    wire _3721;
    wire _3726;
    wire _111;
    wire _3728;
    wire _3730;
    wire _112;
    reg _3724;
    wire _3736;
    wire _3738;
    wire _3734;
    wire _3740;
    wire _3741;
    wire _3742;
    wire _3732;
    wire _3743;
    wire _3745;
    wire _113;
    reg _3719;
    wire _3760;
    wire [4:0] _115;
    wire [5:0] _3753;
    wire _3754;
    wire _3755;
    wire _117;
    wire _3756;
    wire [4:0] _3748;
    wire [4:0] _3746;
    wire [4:0] _119;
    wire _3747;
    wire [4:0] _3749;
    wire [5:0] _3750;
    wire _3751;
    wire _3752;
    wire _3757;
    wire _3761;
    wire _3762;
    wire _3763;
    wire [31:0] _122;
    wire _3764;
    wire _3765;
    wire [31:0] _3767;
    wire _4288;
    wire _4289;
    wire [47:0] _4286;
    reg [47:0] _4290;
    wire _4282;
    wire _4283;
    reg [47:0] _4284;
    wire _4276;
    wire _4277;
    reg [47:0] _4278;
    wire [1:0] _4269;
    wire [1:0] _3774;
    wire [1:0] _3775;
    wire [1:0] _125;
    reg [1:0] _3772;
    wire _4270;
    wire _4271;
    wire [2:0] _4243;
    wire [28:0] _3783;
    wire [28:0] _3785;
    wire [28:0] _3786;
    wire [2:0] _3779;
    wire _3781;
    wire [28:0] _3787;
    wire [28:0] _126;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4240;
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
    wire _4231;
    wire [2:0] _4233;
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
    wire [2:0] _128;
    reg [2:0] _3813;
    wire _4228;
    wire [2:0] _4230;
    wire [2:0] _4234;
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
    wire [2:0] _129;
    reg [2:0] _3834;
    wire _4224;
    wire [2:0] _4226;
    wire [2:0] _3868;
    wire _3864;
    wire _3865;
    wire _3862;
    wire _3866;
    wire [2:0] _3869;
    wire _3859;
    wire _3860;
    wire _3857;
    wire _3856;
    wire _3858;
    wire _3861;
    wire [2:0] _3871;
    wire _3852;
    wire [2:0] _3872;
    wire [2:0] _130;
    reg [2:0] _3855;
    wire _4221;
    wire [2:0] _4223;
    wire [2:0] _4227;
    wire [2:0] _4235;
    wire [2:0] _3889;
    wire _3885;
    wire _3886;
    wire _3883;
    wire _3887;
    wire [2:0] _3890;
    wire _3880;
    wire _3881;
    wire _3878;
    wire _3877;
    wire _3879;
    wire _3882;
    wire [2:0] _3892;
    wire _3873;
    wire [2:0] _3893;
    wire [2:0] _131;
    reg [2:0] _3876;
    wire _4216;
    wire [2:0] _4218;
    wire [2:0] _3910;
    wire _3906;
    wire _3907;
    wire _3904;
    wire _3908;
    wire [2:0] _3911;
    wire _3901;
    wire _3902;
    wire _3899;
    wire _3898;
    wire _3900;
    wire _3903;
    wire [2:0] _3913;
    wire _3894;
    wire [2:0] _3914;
    wire [2:0] _132;
    reg [2:0] _3897;
    wire _4213;
    wire [2:0] _4215;
    wire [2:0] _4219;
    wire [2:0] _3931;
    wire _3927;
    wire _3928;
    wire _3925;
    wire _3929;
    wire [2:0] _3932;
    wire _3922;
    wire _3923;
    wire _3920;
    wire _3919;
    wire _3921;
    wire _3924;
    wire [2:0] _3934;
    wire _3915;
    wire [2:0] _3935;
    wire [2:0] _133;
    reg [2:0] _3918;
    wire _4209;
    wire [2:0] _4211;
    wire [2:0] _3952;
    wire _3948;
    wire _3949;
    wire _3946;
    wire _3950;
    wire [2:0] _3953;
    wire _3943;
    wire _3944;
    wire _3941;
    wire _3940;
    wire _3942;
    wire _3945;
    wire [2:0] _3955;
    wire _3936;
    wire [2:0] _3956;
    wire [2:0] _134;
    reg [2:0] _3939;
    wire _4206;
    wire [2:0] _4208;
    wire [2:0] _4212;
    wire [2:0] _4220;
    wire [2:0] _4236;
    wire _4201;
    wire _4200;
    wire _4202;
    wire _4198;
    wire _4197;
    wire _4199;
    wire _4203;
    wire _4194;
    wire _4193;
    wire _4195;
    wire _4191;
    wire _4190;
    wire _4192;
    wire _4196;
    wire _4204;
    wire [2:0] _4237;
    wire [2:0] _3974;
    wire _3970;
    wire _3971;
    wire _3968;
    wire _3972;
    wire [2:0] _3975;
    wire _3965;
    wire _3966;
    wire _3964;
    wire _3967;
    wire [2:0] _3977;
    wire _3958;
    wire [2:0] _3963;
    wire _3957;
    wire [2:0] _3978;
    wire [2:0] _135;
    reg [2:0] _3961;
    wire _4179;
    wire _4178;
    wire _4180;
    wire [2:0] _4182;
    wire [2:0] _3996;
    wire _3992;
    wire _3993;
    wire _3990;
    wire _3994;
    wire [2:0] _3997;
    wire _3987;
    wire _3988;
    wire _3986;
    wire _3989;
    wire [2:0] _3999;
    wire _3980;
    wire [2:0] _3985;
    wire _3979;
    wire [2:0] _4000;
    wire [2:0] _136;
    reg [2:0] _3983;
    wire _4174;
    wire _4173;
    wire _4175;
    wire [2:0] _4177;
    wire _4183;
    wire [2:0] _4184;
    wire [2:0] _4018;
    wire _4014;
    wire _4015;
    wire _4012;
    wire _4016;
    wire [2:0] _4019;
    wire _4009;
    wire _4010;
    wire _4008;
    wire _4011;
    wire [2:0] _4021;
    wire _4002;
    wire [2:0] _4007;
    wire _4001;
    wire [2:0] _4022;
    wire [2:0] _137;
    reg [2:0] _4005;
    wire _4167;
    wire _4166;
    wire _4168;
    wire [2:0] _4170;
    wire [2:0] _4040;
    wire _4036;
    wire _4037;
    wire _4034;
    wire _4038;
    wire [2:0] _4041;
    wire _4031;
    wire _4032;
    wire _4030;
    wire _4033;
    wire [2:0] _4043;
    wire _4024;
    wire [2:0] _4029;
    wire _4023;
    wire [2:0] _4044;
    wire [2:0] _138;
    reg [2:0] _4027;
    wire _4162;
    wire _4161;
    wire _4163;
    wire [2:0] _4165;
    wire _4171;
    wire [2:0] _4172;
    wire _4185;
    wire [2:0] _4186;
    wire [2:0] _4062;
    wire _4058;
    wire _4059;
    wire _4056;
    wire _4060;
    wire [2:0] _4063;
    wire _4053;
    wire _4054;
    wire _4052;
    wire _4055;
    wire [2:0] _4065;
    wire _4046;
    wire [2:0] _4051;
    wire _4045;
    wire [2:0] _4066;
    wire [2:0] _139;
    reg [2:0] _4049;
    wire _4153;
    wire _4152;
    wire _4154;
    wire [2:0] _4156;
    wire [2:0] _4084;
    wire _4080;
    wire _4081;
    wire _4078;
    wire _4082;
    wire [2:0] _4085;
    wire _4075;
    wire _4076;
    wire _4074;
    wire _4077;
    wire [2:0] _4087;
    wire _4068;
    wire [2:0] _4073;
    wire _4067;
    wire [2:0] _4088;
    wire [2:0] _140;
    reg [2:0] _4071;
    wire _4148;
    wire _4147;
    wire _4149;
    wire [2:0] _4151;
    wire _4157;
    wire [2:0] _4158;
    wire [2:0] _4106;
    wire _4102;
    wire _4103;
    wire _4100;
    wire _4104;
    wire [2:0] _4107;
    wire _4097;
    wire _4098;
    wire _4096;
    wire _4099;
    wire [2:0] _4109;
    wire _4090;
    wire [2:0] _4095;
    wire _4089;
    wire [2:0] _4110;
    wire [2:0] _141;
    reg [2:0] _4093;
    wire _4141;
    wire _4140;
    wire _4142;
    wire [2:0] _4144;
    wire [2:0] _4128;
    wire _4124;
    wire _4125;
    wire _4122;
    wire _4126;
    wire [2:0] _4129;
    wire _4119;
    wire _4120;
    wire _4118;
    wire _4121;
    wire [2:0] _4131;
    wire _4112;
    wire [2:0] _4117;
    wire _4111;
    wire [2:0] _4132;
    wire [2:0] _142;
    reg [2:0] _4115;
    wire _4136;
    wire _4135;
    wire _4137;
    wire [2:0] _4139;
    wire _4145;
    wire [2:0] _4146;
    wire _4159;
    wire [2:0] _4160;
    wire _4187;
    wire [2:0] _4188;
    wire [2:0] _4189;
    wire [2:0] _4238;
    wire [2:0] _4133;
    wire _4239;
    wire [28:0] _4242;
    wire [31:0] _4244;
    wire [47:0] _4245;
    reg [47:0] _4248;
    wire [47:0] _143;
    reg [47:0] _4272;
    wire [1:0] _4265;
    wire [2:0] _4255;
    wire [2:0] _4253;
    wire [2:0] _4256;
    wire _3117;
    wire _3768;
    wire _3769;
    wire _4251;
    wire [2:0] _4257;
    reg [2:0] _4260;
    wire [2:0] _144;
    wire _3759;
    wire _4249;
    wire _146;
    wire _4250;
    wire [1:0] _4266;
    wire [1:0] _147;
    reg [1:0] _4263;
    reg [47:0] _4291;
    wire [4:0] _4503;
    wire _4504;
    wire _4505;
    reg [7:0] _4506;
    wire [4:0] _4497;
    wire _4498;
    wire _4499;
    reg [7:0] _4500;
    wire [4:0] _4491;
    wire _4492;
    wire _4493;
    reg [7:0] _4494;
    wire [4:0] _4485;
    wire _4486;
    wire _4487;
    reg [7:0] _4488;
    wire [4:0] _4479;
    wire _4480;
    wire _4481;
    reg [7:0] _4482;
    wire [4:0] _4473;
    wire _4474;
    wire _4475;
    reg [7:0] _4476;
    wire [4:0] _4467;
    wire _4468;
    wire _4469;
    reg [7:0] _4470;
    wire [4:0] _4461;
    wire _4462;
    wire _4463;
    reg [7:0] _4464;
    wire [4:0] _4455;
    wire _4456;
    wire _4457;
    reg [7:0] _4458;
    wire [4:0] _4449;
    wire _4450;
    wire _4451;
    reg [7:0] _4452;
    wire [4:0] _4443;
    wire _4444;
    wire _4445;
    reg [7:0] _4446;
    wire [4:0] _4437;
    wire _4438;
    wire _4439;
    reg [7:0] _4440;
    wire [4:0] _4431;
    wire _4432;
    wire _4433;
    reg [7:0] _4434;
    wire [4:0] _4425;
    wire _4426;
    wire _4427;
    reg [7:0] _4428;
    wire [4:0] _4419;
    wire _4420;
    wire _4421;
    reg [7:0] _4422;
    wire [4:0] _4413;
    wire _4414;
    wire _4415;
    reg [7:0] _4416;
    wire [4:0] _4407;
    wire _4408;
    wire _4409;
    reg [7:0] _4410;
    wire [4:0] _4401;
    wire _4402;
    wire _4403;
    reg [7:0] _4404;
    wire [4:0] _4395;
    wire _4396;
    wire _4397;
    reg [7:0] _4398;
    wire [4:0] _4389;
    wire _4390;
    wire _4391;
    reg [7:0] _4392;
    wire [4:0] _4383;
    wire _4384;
    wire _4385;
    reg [7:0] _4386;
    wire [4:0] _4377;
    wire _4378;
    wire _4379;
    reg [7:0] _4380;
    wire [4:0] _4371;
    wire _4372;
    wire _4373;
    reg [7:0] _4374;
    wire [4:0] _4365;
    wire _4366;
    wire _4367;
    reg [7:0] _4368;
    wire [4:0] _4359;
    wire _4360;
    wire _4361;
    reg [7:0] _4362;
    wire [4:0] _4353;
    wire _4354;
    wire _4355;
    reg [7:0] _4356;
    wire [4:0] _4347;
    wire _4348;
    wire _4349;
    reg [7:0] _4350;
    wire [4:0] _4341;
    wire _4342;
    wire _4343;
    reg [7:0] _4344;
    wire [4:0] _4335;
    wire _4336;
    wire _4337;
    reg [7:0] _4338;
    wire [4:0] _4329;
    wire _4330;
    wire _4331;
    reg [7:0] _4332;
    wire _4324;
    wire _4325;
    reg [7:0] _4326;
    wire [4:0] _4304;
    wire [4:0] _4305;
    wire [4:0] _4299;
    wire [4:0] _4300;
    wire [4:0] _4306;
    reg [4:0] _4309;
    wire [4:0] _150;
    wire _4318;
    wire _4319;
    reg [7:0] _4320;
    wire [4:0] _4313;
    wire [4:0] _4314;
    wire [4:0] _151;
    reg [4:0] _4303;
    reg [7:0] _4507;
    wire [31:0] _4508;
    wire [31:0] _4509;
    wire [31:0] _155;
    reg [31:0] ts_reg;
    wire [1:0] _3345;
    wire [1:0] _3347;
    reg [1:0] _3350;
    reg _3340;
    reg [1:0] _3353;
    reg _3314;
    wire _4510;
    wire _4511;
    wire _4512;
    wire [7:0] _4575;
    wire [7:0] _4576;
    wire [7:0] _4531;
    wire [7:0] _4529;
    wire [7:0] _4528;
    wire [7:0] _4527;
    wire [7:0] _4526;
    reg [7:0] _4530;
    wire [7:0] _4532;
    wire [7:0] _4533;
    wire [7:0] _4524;
    wire [7:0] _4525;
    wire [7:0] _4534;
    wire [7:0] _4569;
    wire [7:0] _4570;
    wire [7:0] _4572;
    wire [7:0] _4574;
    wire [7:0] _165;
    reg [7:0] f_poe;
    wire [7:0] _4577;
    wire [7:0] _168;
    wire [7:0] _7119;
    reg _3257;
    wire _3255;
    wire _3254;
    wire _3252;
    wire _3253;
    wire _3251;
    wire _3250;
    wire _3249;
    wire [2:0] _3248;
    reg _3256;
    wire _3247;
    wire _3258;
    reg _3245;
    wire _3243;
    wire _3242;
    wire _3240;
    wire _3241;
    wire _3239;
    wire _3238;
    wire _3237;
    wire [2:0] _3236;
    reg _3244;
    wire _3235;
    wire _3246;
    reg _3233;
    wire _3231;
    wire _3230;
    wire _3228;
    wire _3229;
    wire _3227;
    wire _3226;
    wire _3225;
    wire [2:0] _3224;
    reg _3232;
    wire _3223;
    wire _3234;
    reg _3221;
    wire _3219;
    wire _3218;
    wire _3216;
    wire _3217;
    wire _3215;
    wire _3214;
    wire _3213;
    wire [2:0] _3212;
    reg _3220;
    wire _3211;
    wire _3222;
    reg _3209;
    wire _3207;
    wire _3206;
    wire _3204;
    wire _3205;
    wire _3203;
    wire _3202;
    wire _3201;
    wire [2:0] _3200;
    reg _3208;
    wire _3199;
    wire _3210;
    reg _3197;
    wire _3195;
    wire _3194;
    wire _3192;
    wire _3193;
    wire _3191;
    wire _3190;
    wire _3189;
    wire [2:0] _3188;
    reg _3196;
    wire _3187;
    wire _3198;
    reg _3185;
    wire _3183;
    wire _3182;
    wire _3180;
    wire _3181;
    wire _3179;
    wire _3178;
    wire _3177;
    wire [2:0] _3176;
    reg _3184;
    wire _3175;
    wire _3186;
    wire _4596;
    wire _170;
    wire _4594;
    wire _4595;
    wire _4597;
    wire _4599;
    wire _171;
    reg _3171;
    wire _173;
    wire f_lane1_ck;
    wire _4618;
    wire _175;
    wire _4616;
    wire _4617;
    wire _4619;
    wire _4621;
    wire _176;
    reg _3167;
    wire _178;
    wire f_lane0_ck;
    reg _3173;
    wire _3163;
    wire _3162;
    wire _3160;
    wire _3161;
    wire _3159;
    wire _3158;
    wire [3:0] _7110;
    wire [7:0] _7112;
    wire [5:0] _7106;
    wire [7:0] _7108;
    wire [6:0] _7102;
    wire [7:0] _7104;
    wire _7101;
    wire [7:0] _7105;
    wire _7100;
    wire [7:0] _7109;
    wire _7099;
    wire [7:0] _7113;
    wire [7:0] _7114;
    wire [3:0] _4564;
    wire [7:0] _4566;
    wire [5:0] _4560;
    wire [7:0] _4562;
    wire [6:0] _4556;
    wire [7:0] _4558;
    wire [7:0] _4553;
    wire [7:0] _4552;
    reg [7:0] _4555;
    wire _4545;
    wire [7:0] _4559;
    wire _4544;
    wire [7:0] _4563;
    wire _4543;
    wire [7:0] _4567;
    wire _4535;
    wire f_a_tx_en;
    wire [7:0] _4568;
    wire [7:0] _7097;
    wire [7:0] _7093;
    wire [7:0] _7091;
    wire [7:0] _7090;
    wire [7:0] _7089;
    wire [7:0] _7088;
    reg [7:0] _7092;
    wire [7:0] _7094;
    wire [7:0] _7095;
    wire [7:0] _4522;
    wire [7:0] _4520;
    wire [7:0] _4519;
    wire [7:0] _4518;
    wire [7:0] _4517;
    reg [7:0] _4521;
    wire [7:0] f_a_mask;
    wire [7:0] _7086;
    wire [7:0] _7087;
    wire [7:0] _7096;
    wire [7:0] _7098;
    wire [7:0] _7115;
    wire _4514;
    wire f_drive;
    wire _4516;
    wire [7:0] _7116;
    wire _180;
    wire _182;
    wire _2777;
    wire _2778;
    wire [6:0] _2773;
    wire _2774;
    wire [6:0] _2771;
    wire _2772;
    wire _2775;
    wire [31:0] _184;
    wire [31:0] _7079;
    wire [31:0] _4733;
    wire [30:0] _4731;
    wire [31:0] _4732;
    wire [31:0] _4734;
    wire [30:0] _4728;
    wire [31:0] _4729;
    wire [30:0] _4721;
    wire [31:0] _4722;
    wire [31:0] _4724;
    wire [30:0] _4718;
    wire [31:0] _4719;
    wire [30:0] _4711;
    wire [31:0] _4712;
    wire [31:0] _4714;
    wire [30:0] _4708;
    wire [31:0] _4709;
    wire [30:0] _4701;
    wire [31:0] _4702;
    wire [31:0] _4704;
    wire [30:0] _4698;
    wire [31:0] _4699;
    wire [30:0] _4691;
    wire [31:0] _4692;
    wire [31:0] _4694;
    wire [30:0] _4688;
    wire [31:0] _4689;
    wire [30:0] _4681;
    wire [31:0] _4682;
    wire [31:0] _4684;
    wire [30:0] _4678;
    wire [31:0] _4679;
    wire [30:0] _4671;
    wire [31:0] _4672;
    wire [31:0] _4674;
    wire [30:0] _4668;
    wire [31:0] _4669;
    wire [30:0] _4661;
    wire [31:0] _4662;
    wire [31:0] _4664;
    wire [30:0] _4658;
    wire [31:0] _4659;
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
    wire [7:0] _4642;
    wire [7:0] _4641;
    wire [7:0] _4640;
    wire [7:0] _4639;
    wire [7:0] _4638;
    wire [7:0] _4637;
    wire [3:0] _4634;
    wire [3:0] _4636;
    reg [7:0] _4653;
    wire [31:0] _4654;
    wire _4631;
    wire _4632;
    wire [31:0] _4736;
    wire [31:0] _4629;
    wire [31:0] _4737;
    wire [31:0] _185;
    reg [31:0] _4627;
    wire [31:0] _4655;
    wire _4656;
    wire [31:0] _4665;
    wire _4666;
    wire [31:0] _4675;
    wire _4676;
    wire [31:0] _4685;
    wire _4686;
    wire [31:0] _4695;
    wire _4696;
    wire [31:0] _4705;
    wire _4706;
    wire [31:0] _4715;
    wire _4716;
    wire [31:0] _4725;
    wire _4726;
    wire [31:0] _4735;
    wire [31:0] _7080;
    wire f_sw_match;
    wire _7082;
    wire _7084;
    wire _7073;
    wire _7074;
    wire _7076;
    wire _7078;
    wire [12:0] _4740;
    wire [12:0] _4741;
    wire [12:0] _4739;
    wire [12:0] _4742;
    wire [12:0] _186;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7069;
    wire _188;
    wire _7063;
    wire _7064;
    wire _7065;
    wire _7066;
    wire _7071;
    wire _4623;
    wire [1:0] _7055;
    wire [1:0] _7051;
    wire _7042;
    wire [1:0] _7044;
    wire _7041;
    wire [1:0] _7046;
    wire _7040;
    wire [1:0] _7048;
    wire [1:0] _7049;
    wire [7:0] _1744;
    wire _1746;
    wire _1737;
    wire [15:0] _1732;
    wire _1733;
    wire _1734;
    wire _1731;
    wire _1735;
    wire _1738;
    wire [3:0] _1728;
    wire _1730;
    wire _1739;
    wire _1726;
    wire _1722;
    wire _1723;
    wire _1720;
    wire _1724;
    wire _1727;
    wire _1718;
    wire [15:0] _1713;
    wire _1714;
    wire _1711;
    wire _1715;
    wire _1709;
    wire _1716;
    wire _1719;
    wire [1:0] _1708;
    reg _1740;
    wire _1707;
    wire _1741;
    wire _1700;
    wire _1699;
    wire _1701;
    wire _1702;
    wire _1703;
    wire [3:0] _1697;
    reg _1704;
    wire _1705;
    wire [15:0] _1692;
    wire _1694;
    wire [16:0] _1687;
    wire [15:0] _1682;
    wire [15:0] _1681;
    wire _1679;
    wire _1680;
    wire [15:0] _1683;
    wire [16:0] _1684;
    wire [16:0] _1685;
    reg [16:0] _1688;
    wire _1689;
    wire _1690;
    wire [15:0] _1674;
    wire _1676;
    wire [13:0] _1666;
    wire [16:0] _1667;
    wire [15:0] _1663;
    wire [15:0] _1662;
    wire _1660;
    wire _1661;
    wire [15:0] _1664;
    wire [16:0] _1665;
    wire [16:0] _1668;
    reg [16:0] _1671;
    wire [16:0] _1658;
    wire _1672;
    wire _1673;
    wire _1677;
    wire _1691;
    wire [1:0] _1600;
    reg [15:0] _1655;
    wire _1657;
    wire _1695;
    wire [7:0] _1649;
    wire _1651;
    wire _1652;
    wire _1648;
    wire _1653;
    wire [7:0] _1642;
    wire [7:0] _1640;
    wire [7:0] _1641;
    wire [7:0] _1643;
    wire _1645;
    wire _1646;
    wire _1654;
    wire _1696;
    wire _1706;
    wire _1742;
    wire _1743;
    wire _1747;
    wire f_fire3;
    wire [7:0] _1193;
    wire _1195;
    wire _1181;
    wire _1177;
    wire _1178;
    wire _1175;
    wire _1179;
    wire _1182;
    wire [3:0] _1172;
    wire _1174;
    wire _1183;
    wire _1167;
    wire _1163;
    wire _1164;
    wire _1161;
    wire _1165;
    wire _1168;
    wire _1159;
    wire [15:0] _1154;
    wire _1155;
    wire _1149;
    wire _1156;
    wire _1147;
    wire _1157;
    wire _1160;
    wire [1:0] _1146;
    reg _1184;
    wire _1145;
    wire _1185;
    wire _1016;
    wire _1015;
    wire _1017;
    wire _1021;
    wire _1022;
    wire [3:0] _1013;
    reg _1137;
    wire _1138;
    wire [15:0] _1008;
    wire _1010;
    wire [15:0] _998;
    wire [15:0] _997;
    wire _995;
    wire _996;
    wire [15:0] _999;
    wire [16:0] _1000;
    wire [16:0] _1001;
    reg [16:0] _1004;
    wire _1005;
    wire _1006;
    wire [15:0] _990;
    wire _992;
    wire [16:0] _983;
    wire [15:0] _673;
    wire [15:0] _672;
    wire _670;
    wire _671;
    wire [15:0] _674;
    wire [16:0] _675;
    wire [16:0] _984;
    reg [16:0] _987;
    wire [16:0] _663;
    wire _988;
    wire _989;
    wire _993;
    wire _1007;
    wire [1:0] _649;
    reg [15:0] _659;
    wire _661;
    wire _1011;
    wire [7:0] _643;
    wire _645;
    wire _646;
    wire _633;
    wire _647;
    wire [7:0] _626;
    wire [7:0] _624;
    wire [7:0] _625;
    wire [7:0] _627;
    wire _629;
    wire [127:0] _610;
    wire [2:0] _7025;
    wire [5:0] _1758;
    wire [5:0] _190;
    wire [5:0] _4759;
    wire [5:0] _192;
    wire [5:0] _4746;
    wire [5:0] _193;
    reg [5:0] _4745;
    wire _4749;
    wire [5:0] _4750;
    wire [5:0] _4751;
    wire [5:0] _4760;
    wire _4747;
    wire [5:0] _4761;
    wire [5:0] _4762;
    wire [5:0] _194;
    reg [5:0] _1759;
    wire [5:0] _4755;
    wire [5:0] _4754;
    wire [5:0] _4753;
    wire [5:0] _4752;
    reg [5:0] _4756;
    wire _4757;
    wire _4758;
    wire [2:0] _7021;
    wire _7016;
    wire [2:0] _7018;
    wire [7:0] _3331;
    wire _3333;
    wire _3334;
    wire _3329;
    wire _3330;
    wire f_unexp_now;
    wire _4766;
    wire _4767;
    wire _4769;
    wire _4770;
    wire _4765;
    wire _4763;
    wire _4771;
    wire _195;
    reg _3326;
    wire _3327;
    wire [15:0] _7010;
    wire _7006;
    wire [14:0] _7005;
    wire [15:0] _7007;
    wire [15:0] _7002;
    wire [15:0] _7003;
    wire _6999;
    wire _7000;
    wire _7001;
    wire [15:0] _7004;
    wire _6996;
    wire _6997;
    wire [15:0] _7008;
    wire [2:0] _6862;
    wire [2:0] _6860;
    wire [2:0] _6859;
    wire [2:0] _6858;
    wire [2:0] _6857;
    wire [7:0] _1539;
    wire _1541;
    wire _1532;
    wire _1528;
    wire _1529;
    wire _1526;
    wire _1530;
    wire _1533;
    wire [3:0] _1523;
    wire _1525;
    wire _1534;
    wire _1521;
    wire _1517;
    wire _1518;
    wire _1515;
    wire _1519;
    wire _1522;
    wire _1513;
    wire [15:0] _1508;
    wire _1509;
    wire _1503;
    wire _1510;
    wire _1501;
    wire _1511;
    wire _1514;
    wire [1:0] _1500;
    reg _1535;
    wire _1499;
    wire _1536;
    wire _1492;
    wire _1491;
    wire _1493;
    wire _1494;
    wire _1495;
    wire [3:0] _1489;
    reg _1496;
    wire _1497;
    wire [15:0] _1484;
    wire _1486;
    wire [15:0] _1474;
    wire [15:0] _1473;
    wire _1471;
    wire _1472;
    wire [15:0] _1475;
    wire [16:0] _1476;
    wire [16:0] _1477;
    reg [16:0] _1480;
    wire _1481;
    wire _1482;
    wire [15:0] _1466;
    wire _1468;
    wire [16:0] _1459;
    wire [15:0] _1411;
    wire [15:0] _1410;
    wire _1408;
    wire _1409;
    wire [15:0] _1412;
    wire [16:0] _1413;
    wire [16:0] _1460;
    reg [16:0] _1463;
    wire [16:0] _1406;
    wire _1464;
    wire _1465;
    wire _1469;
    wire _1483;
    wire [1:0] _1402;
    reg [15:0] _1403;
    wire _1405;
    wire _1487;
    wire [7:0] _1396;
    wire _1398;
    wire _1399;
    wire _1395;
    wire _1400;
    wire [7:0] _1389;
    wire [7:0] _1387;
    wire [7:0] _1388;
    wire [7:0] _1390;
    wire _1392;
    wire _1393;
    wire _1401;
    wire _1488;
    wire _1498;
    wire _1537;
    wire _1538;
    wire _1542;
    wire f_fire2;
    wire [1:0] _1546;
    wire _1227;
    wire f_valid3;
    wire [7:0] _1217;
    wire f_valid2;
    wire [7:0] _1211;
    wire [7:0] _1205;
    wire [7:0] _1199;
    wire [7:0] _1200;
    wire [7:0] _1206;
    wire [7:0] _1212;
    wire [7:0] f_relevant;
    wire [7:0] _1219;
    wire _1221;
    wire _1222;
    wire f_amb_now;
    wire _1224;
    wire _1228;
    wire [7:0] _1191;
    wire [7:0] _4776;
    wire [7:0] _4777;
    wire _4773;
    wire [7:0] _4775;
    wire _4772;
    wire [7:0] _4778;
    wire [7:0] _4780;
    wire [7:0] _196;
    reg [7:0] _1190;
    wire [7:0] f_multi_eff;
    wire [7:0] _1382;
    wire _1384;
    wire _1375;
    wire _1371;
    wire _1372;
    wire _1369;
    wire _1373;
    wire _1376;
    wire [15:0] _1169;
    wire _4785;
    wire _4784;
    wire _4786;
    wire _4783;
    wire _4787;
    wire _4782;
    wire _4788;
    wire [14:0] _4781;
    wire [15:0] _4789;
    wire [15:0] _197;
    reg [15:0] _1171;
    wire [3:0] _1366;
    wire _1368;
    wire _1377;
    wire _1364;
    wire _1360;
    wire _1361;
    wire _1358;
    wire _1362;
    wire _1365;
    wire _1356;
    wire [15:0] _1351;
    wire _1352;
    wire _1346;
    wire _1353;
    wire _1344;
    wire _1354;
    wire _1357;
    wire [1:0] _1343;
    reg _1378;
    wire [1:0] _199;
    wire [1:0] _4790;
    wire [1:0] _200;
    reg [1:0] _1142;
    wire _1144;
    wire _1342;
    wire _1379;
    wire [7:0] _202;
    wire [7:0] _1132;
    wire [7:0] _1133;
    wire _1135;
    wire _4794;
    wire _4792;
    wire _4795;
    wire _4797;
    wire _4799;
    wire _203;
    reg _1131;
    wire f_flag15;
    wire [7:0] _5306;
    wire _5307;
    wire [7:0] _5272;
    wire [7:0] _5273;
    wire [15:0] _5274;
    wire [15:0] _5268;
    wire [14:0] _5266;
    wire [15:0] _5267;
    wire [15:0] _5269;
    wire [14:0] _5263;
    wire [15:0] _5264;
    wire [14:0] _5256;
    wire [15:0] _5257;
    wire [15:0] _5259;
    wire [14:0] _5253;
    wire [15:0] _5254;
    wire [14:0] _5246;
    wire [15:0] _5247;
    wire [15:0] _5249;
    wire [14:0] _5243;
    wire [15:0] _5244;
    wire [14:0] _5236;
    wire [15:0] _5237;
    wire [15:0] _5239;
    wire [14:0] _5233;
    wire [15:0] _5234;
    wire [14:0] _5226;
    wire [15:0] _5227;
    wire [15:0] _5229;
    wire [14:0] _5223;
    wire [15:0] _5224;
    wire [14:0] _5216;
    wire [15:0] _5217;
    wire [15:0] _5219;
    wire [14:0] _5213;
    wire [15:0] _5214;
    wire [14:0] _5206;
    wire [15:0] _5207;
    wire [15:0] _5209;
    wire [14:0] _5203;
    wire [15:0] _5204;
    wire [14:0] _5196;
    wire [15:0] _5197;
    wire [15:0] _5199;
    wire [14:0] _5193;
    wire [15:0] _5194;
    wire [15:0] _5189;
    wire [15:0] _5190;
    wire _5191;
    wire [15:0] _5200;
    wire _5201;
    wire [15:0] _5210;
    wire _5211;
    wire [15:0] _5220;
    wire _5221;
    wire [15:0] _5230;
    wire _5231;
    wire [15:0] _5240;
    wire _5241;
    wire [15:0] _5250;
    wire _5251;
    wire [15:0] _5260;
    wire _5261;
    wire [15:0] _5270;
    wire [7:0] _5184;
    wire [6:0] _5181;
    wire [7:0] _5183;
    wire [7:0] _5185;
    wire [6:0] _5178;
    wire [7:0] _5180;
    wire [6:0] _5171;
    wire [7:0] _5173;
    wire [7:0] _5175;
    wire [6:0] _5168;
    wire [7:0] _5170;
    wire [6:0] _5161;
    wire [7:0] _5163;
    wire [7:0] _5165;
    wire [6:0] _5158;
    wire [7:0] _5160;
    wire [6:0] _5151;
    wire [7:0] _5153;
    wire [7:0] _5155;
    wire [6:0] _5148;
    wire [7:0] _5150;
    wire [6:0] _5141;
    wire [7:0] _5143;
    wire [7:0] _5145;
    wire [6:0] _5138;
    wire [7:0] _5140;
    wire [6:0] _5131;
    wire [7:0] _5133;
    wire [7:0] _5135;
    wire [6:0] _5128;
    wire [7:0] _5130;
    wire [6:0] _5121;
    wire [7:0] _5123;
    wire [7:0] _5125;
    wire [6:0] _5118;
    wire [7:0] _5120;
    wire [6:0] _5111;
    wire [7:0] _5113;
    wire [7:0] _5115;
    wire [6:0] _5108;
    wire [7:0] _5110;
    reg [7:0] _5104;
    wire _4821;
    wire [7:0] _5105;
    wire [7:0] _4820;
    wire [7:0] _5106;
    wire _5107;
    wire [7:0] _5116;
    wire _5117;
    wire [7:0] _5126;
    wire _5127;
    wire [7:0] _5136;
    wire _5137;
    wire [7:0] _5146;
    wire _5147;
    wire [7:0] _5156;
    wire _5157;
    wire [7:0] _5166;
    wire _5167;
    wire [7:0] _5176;
    wire _5177;
    wire [7:0] _5186;
    wire [15:0] _5187;
    wire _4814;
    wire [15:0] _4817;
    wire _5278;
    wire [15:0] _5280;
    wire [15:0] _5276;
    wire [15:0] _5281;
    wire [15:0] _204;
    reg [15:0] _2843;
    wire _5297;
    wire _5293;
    wire _5291;
    wire _5292;
    wire _5294;
    wire _5289;
    wire _5295;
    wire _5299;
    wire _5301;
    wire _205;
    reg _4812;
    wire [15:0] _4818;
    reg [15:0] _5275;
    wire _5305;
    wire _5303;
    wire _5308;
    wire _4805;
    reg _4808;
    wire _4804;
    wire _4809;
    wire _5309;
    wire [1:0] _4800;
    wire _4802;
    wire _4803;
    wire _5311;
    wire _206;
    reg _1127;
    wire _5325;
    wire _5326;
    wire _5327;
    wire _5328;
    wire _5330;
    wire _5332;
    wire _207;
    reg _1124;
    wire [2:0] _209;
    wire [1:0] _1118;
    wire _1120;
    wire _1121;
    wire _1128;
    wire [7:0] _5333;
    wire [7:0] _5335;
    wire [7:0] _210;
    reg [7:0] f_prev_rx;
    wire [7:0] _1112;
    wire [7:0] _1113;
    wire [7:0] _1114;
    wire _1116;
    wire [31:0] _5380;
    wire _5381;
    wire [15:0] _5375;
    wire [15:0] _5376;
    wire [15:0] _5377;
    wire _5379;
    wire _5382;
    wire _5350;
    wire _5351;
    wire _5353;
    wire _5354;
    wire _5355;
    wire _5356;
    wire _5358;
    wire _211;
    reg g_crc_bad;
    wire _5352;
    wire _5369;
    wire [5:0] _5367;
    wire _5368;
    wire _5370;
    wire _5371;
    wire _5372;
    wire _5373;
    wire _5374;
    wire _5362;
    wire _5360;
    wire _5359;
    wire _5361;
    wire _5363;
    wire _212;
    reg g_resid_chk;
    wire _5383;
    wire _5385;
    wire _5387;
    wire _213;
    reg _1108;
    wire f_flag13;
    wire _5391;
    wire _5389;
    wire _5392;
    wire _5394;
    wire _5396;
    wire _214;
    reg _1100;
    wire _5410;
    wire _5411;
    wire _5412;
    wire _5413;
    wire _5415;
    wire _5417;
    wire _215;
    reg _1097;
    wire _5463;
    wire [15:0] _5457;
    wire [15:0] _5458;
    wire [15:0] _5459;
    wire _5461;
    wire _5464;
    wire _5432;
    wire _5433;
    wire _5435;
    wire _5436;
    wire _5437;
    wire _5438;
    wire _5440;
    wire _216;
    reg g_crc_bad_0;
    wire _5434;
    wire _5451;
    wire _5450;
    wire _5452;
    wire _5453;
    wire _5454;
    wire _5455;
    wire _5456;
    wire _5444;
    wire _5442;
    wire _5441;
    wire _5443;
    wire _5445;
    wire _217;
    reg g_resid_chk_0;
    wire _5465;
    wire _5467;
    wire _5469;
    wire _218;
    reg _1094;
    wire [7:0] _220;
    wire [7:0] _1082;
    wire [7:0] _1083;
    wire [7:0] _222;
    wire [6:0] _1078;
    wire [7:0] _1079;
    wire _224;
    wire [7:0] _1080;
    wire [7:0] _1081;
    wire [7:0] _1084;
    wire f_match_a;
    wire _1074;
    wire _1072;
    wire _1070;
    wire _1068;
    wire _1066;
    wire _1064;
    wire _1062;
    wire _5486;
    wire _5484;
    wire _5487;
    wire _5488;
    wire [7:0] _5535;
    wire [7:0] _5537;
    wire [7:0] _225;
    reg [7:0] _1060;
    wire _1061;
    wire _1063;
    wire _1065;
    wire _1067;
    wire _1069;
    wire _1071;
    wire _1073;
    wire _1075;
    wire _5478;
    wire _5476;
    wire _5475;
    wire _5477;
    wire _5479;
    wire _5472;
    wire _5471;
    wire _5473;
    wire _5480;
    wire _5481;
    wire _5482;
    wire _5539;
    wire _226;
    reg _1057;
    wire _1076;
    wire _1053;
    wire _1051;
    wire _1049;
    wire _1047;
    wire _1045;
    wire _1043;
    wire _1041;
    wire _1040;
    wire _1042;
    wire _1044;
    wire _1046;
    wire _1048;
    wire _1050;
    wire _1052;
    wire _1054;
    wire _228;
    wire f_flag6;
    wire [5:0] _5577;
    wire [5:0] _5575;
    wire [5:0] _5578;
    wire [5:0] _5571;
    wire [5:0] _5572;
    wire _5567;
    wire _5561;
    wire _5562;
    wire _5550;
    wire _5549;
    wire _5551;
    wire _5544;
    wire _5545;
    wire _5552;
    wire _5541;
    wire _5540;
    wire _5542;
    wire _5543;
    wire _5554;
    wire _229;
    reg _5548;
    wire _5563;
    wire _5560;
    wire _5564;
    wire _5557;
    wire _5558;
    wire _5284;
    wire _5282;
    wire _5283;
    wire _5285;
    reg _5288;
    wire _5555;
    wire _5556;
    wire _5559;
    wire _5565;
    wire _230;
    wire _5568;
    wire _5566;
    wire _5569;
    wire [5:0] _5580;
    reg [5:0] _5583;
    wire [5:0] f_rx_rc;
    wire _4293;
    wire _4310;
    wire _233;
    wire _4311;
    wire _4296;
    wire _4294;
    wire _5590;
    wire _5586;
    wire _5584;
    wire _5585;
    wire _5587;
    wire _5591;
    wire f_rx_push;
    wire _4295;
    wire _4297;
    wire _5573;
    wire [5:0] _5579;
    wire [5:0] _5592;
    reg [5:0] _5595;
    wire [5:0] f_rx_used;
    wire _1039;
    wire _1035;
    wire [6:0] _5653;
    wire [7:0] _5654;
    wire [3:0] _5649;
    wire [7:0] _5650;
    wire [5:0] _5646;
    wire [7:0] _5647;
    wire [6:0] _5643;
    wire [7:0] _5644;
    wire [1:0] _4549;
    wire _4547;
    wire [1:0] _4550;
    reg [7:0] _5652;
    wire [7:0] _5655;
    wire _5641;
    wire _5640;
    wire _5639;
    wire _5638;
    wire _5637;
    wire _5636;
    wire _5635;
    wire _5634;
    wire [7:0] _5642;
    wire _5611;
    wire _5613;
    wire _5615;
    wire _236;
    reg f_tb_ok;
    wire _5096;
    wire [1:0] _5097;
    wire [3:0] _5098;
    wire [7:0] _5099;
    wire _5628;
    wire _5630;
    wire _5632;
    wire _237;
    reg f_tb_infl;
    wire [7:0] _5633;
    wire [7:0] _238;
    reg [7:0] f_tb_q;
    wire [7:0] _5100;
    wire [7:0] _5092;
    wire [7:0] _5101;
    reg [7:0] _5656;
    wire [7:0] _5657;
    wire [7:0] _239;
    reg [7:0] f_tx_sr;
    wire _1031;
    wire [7:0] _241;
    wire [7:0] _5668;
    wire [7:0] _243;
    wire _245;
    wire [7:0] _5669;
    wire [7:0] _5666;
    wire [1:0] _5663;
    wire [1:0] _5661;
    wire [1:0] _5660;
    wire [1:0] _5659;
    wire [1:0] _5658;
    reg [1:0] _5662;
    wire [1:0] _5664;
    reg [7:0] _5670;
    wire [7:0] _5671;
    wire [7:0] _246;
    reg [7:0] _1025;
    wire _1027;
    wire f_tx_head_mark;
    wire [5:0] _6839;
    wire [5:0] _6837;
    wire [5:0] _6840;
    wire _2997;
    wire _4894;
    wire _4891;
    wire _248;
    wire _4892;
    wire _2993;
    wire _2994;
    wire _2344;
    wire [2:0] _2338;
    wire _2333;
    wire g_tx_bit;
    wire _2334;
    wire _2335;
    wire _2336;
    wire [2:0] _2339;
    wire _2341;
    wire _2342;
    wire _2304;
    wire _2303;
    wire _2305;
    wire _2343;
    wire _2345;
    reg _2348;
    wire _2295;
    wire _2296;
    wire _2291;
    wire [5:0] _2282;
    wire _2283;
    wire _2284;
    wire [9:0] _2278;
    wire _2280;
    wire _2281;
    wire _2285;
    wire _2262;
    wire _6826;
    wire _6827;
    wire _6828;
    wire [1:0] _6831;
    wire _6819;
    wire _6820;
    wire _6821;
    wire _6822;
    wire [1:0] _6824;
    wire [2:0] _6805;
    wire [2:0] _6802;
    wire _6798;
    wire _6796;
    wire _6797;
    wire _6799;
    wire [2:0] _6803;
    wire _6794;
    wire [2:0] _6806;
    wire _6807;
    wire [2:0] _6788;
    wire _6784;
    wire _6782;
    wire _6783;
    wire _6785;
    wire [2:0] _6789;
    wire _6780;
    wire [2:0] _6791;
    wire _6792;
    wire _6808;
    wire _6809;
    wire _6810;
    wire _6776;
    wire _6774;
    wire _6777;
    wire [15:0] _6769;
    wire _6770;
    wire _6767;
    wire _6771;
    wire _6765;
    wire _6763;
    wire _6764;
    wire _6766;
    wire _6772;
    wire _6778;
    wire _6811;
    wire [1:0] _6813;
    wire [1:0] _6815;
    wire [1:0] _6759;
    wire _6753;
    wire [1:0] _6755;
    wire [1:0] _6757;
    wire [1:0] _6760;
    wire _5702;
    wire _5703;
    wire _249;
    reg _5674;
    wire _5715;
    wire _5713;
    wire _5714;
    reg _5716;
    wire _5717;
    wire _5718;
    wire _5710;
    wire _5707;
    wire _5704;
    wire _5705;
    wire _5708;
    wire _5709;
    wire _5711;
    wire _5719;
    wire _5721;
    wire _5723;
    wire _5725;
    wire _5727;
    wire _250;
    reg f_lane0_out;
    wire _2887;
    wire _2888;
    wire _2211;
    wire _2208;
    wire [13:0] _2199;
    wire [15:0] _2200;
    wire [14:0] _2196;
    wire [15:0] _2197;
    wire [15:0] _2201;
    wire [14:0] _2193;
    wire [15:0] _2194;
    wire _2191;
    wire [15:0] _2202;
    reg [15:0] _2205;
    wire _2206;
    wire _2190;
    wire _2207;
    wire _2209;
    wire _2212;
    wire _6741;
    wire _6739;
    wire _6737;
    wire _6738;
    wire _6740;
    wire _6742;
    wire _6735;
    wire _6736;
    wire _6743;
    wire _6744;
    wire _2921;
    wire _2922;
    wire [2:0] _252;
    wire [2:0] _6726;
    wire [2:0] _6727;
    wire [2:0] _6722;
    wire _6718;
    wire _6716;
    wire _6717;
    wire _6719;
    wire [2:0] _6723;
    wire _6714;
    wire [2:0] _6728;
    wire [2:0] _6729;
    wire [2:0] _6708;
    wire [2:0] _6709;
    wire [2:0] _6704;
    wire _5730;
    wire _5728;
    wire _5729;
    wire _5731;
    wire _5733;
    wire _253;
    reg g_last;
    wire _2919;
    wire _2916;
    wire _2920;
    wire _5698;
    wire _5697;
    wire _5696;
    wire _5695;
    wire _5694;
    wire _5693;
    wire _5692;
    wire _5688;
    wire _5687;
    wire _5686;
    wire _5685;
    wire _5684;
    wire _5683;
    wire _5682;
    wire _5681;
    wire [7:0] _5689;
    wire [7:0] _5690;
    wire _5691;
    reg _5699;
    wire _255;
    wire [31:0] _257;
    wire [30:0] _5769;
    wire [31:0] _5771;
    wire _5762;
    wire _5763;
    wire [31:0] _5765;
    wire [30:0] _5759;
    wire [31:0] _5761;
    wire [31:0] _5766;
    wire [5:0] _5755;
    wire _5756;
    wire _5757;
    wire [9:0] _5750;
    wire _5752;
    wire _5753;
    wire _5749;
    wire _5754;
    wire _5758;
    wire [31:0] _5767;
    wire [31:0] _5768;
    wire [31:0] _5772;
    wire [31:0] _5773;
    wire [31:0] _5774;
    wire [31:0] _259;
    wire _5740;
    wire _5741;
    wire [31:0] _5743;
    wire [30:0] _5737;
    wire [31:0] _5739;
    wire [31:0] _5744;
    wire [30:0] _5734;
    wire [31:0] _5736;
    wire [31:0] _5745;
    wire [31:0] _5746;
    wire [31:0] _5747;
    wire [31:0] _5748;
    wire [31:0] _5775;
    wire [31:0] _5776;
    wire [31:0] _5778;
    wire [31:0] _260;
    reg [31:0] g_crc;
    wire _5430;
    wire _5431;
    wire _5700;
    wire _5701;
    wire _6700;
    wire _6698;
    wire _6699;
    wire _6701;
    wire [2:0] _6705;
    wire _6696;
    wire [2:0] _6710;
    wire [2:0] _6711;
    wire _2244;
    wire _2243;
    wire _2242;
    wire _2241;
    wire _2240;
    wire _2239;
    wire _2238;
    wire _4592;
    wire _4585;
    wire _5779;
    wire _4578;
    wire _4579;
    wire _4580;
    wire _5781;
    wire _261;
    reg g_ck_slot;
    wire _6425;
    wire _6426;
    wire _6427;
    wire [1:0] _6430;
    wire _6418;
    wire _6419;
    wire _6420;
    wire _6421;
    wire [1:0] _6423;
    wire [2:0] _6404;
    wire [2:0] _6401;
    wire _6397;
    wire _6395;
    wire _6396;
    wire _6398;
    wire [2:0] _6402;
    wire _6393;
    wire [2:0] _6405;
    wire _6406;
    wire [2:0] _6387;
    wire _6383;
    wire _6381;
    wire _6382;
    wire _6384;
    wire [2:0] _6388;
    wire _6379;
    wire [2:0] _6390;
    wire _6391;
    wire _6407;
    wire _6408;
    wire _6409;
    wire _6375;
    wire _6373;
    wire _6376;
    wire [15:0] _6368;
    wire _6369;
    wire _6366;
    wire _6370;
    wire _6364;
    wire _6362;
    wire _6363;
    wire _6365;
    wire _6371;
    wire _6377;
    wire _6410;
    wire [1:0] _6412;
    wire [1:0] _6414;
    wire [1:0] _6358;
    wire _6352;
    wire [1:0] _6354;
    wire [1:0] _6356;
    wire [1:0] _6359;
    wire _5812;
    wire _5813;
    wire _262;
    reg _5784;
    wire _5825;
    wire _5823;
    wire _5824;
    reg _5826;
    wire _5827;
    wire _5828;
    wire _5820;
    wire _5817;
    wire _5814;
    wire _5815;
    wire _5818;
    wire _5819;
    wire _5821;
    wire _5829;
    wire _5831;
    wire _5833;
    wire _5835;
    wire _5837;
    wire _263;
    reg f_lane1_out;
    wire _2946;
    wire _2947;
    wire _2940;
    wire _2941;
    wire _2937;
    wire _265;
    wire _2934;
    wire _2935;
    wire _2936;
    wire _2938;
    wire _2942;
    wire _2943;
    wire _2948;
    wire [1:0] _6361;
    wire _2524;
    wire _2521;
    wire [13:0] _2512;
    wire [15:0] _2513;
    wire [14:0] _2509;
    wire [15:0] _2510;
    wire [15:0] _2514;
    wire [14:0] _2506;
    wire [15:0] _2507;
    wire _2504;
    wire [15:0] _2515;
    reg [15:0] _2518;
    wire _2519;
    wire _2503;
    wire _2520;
    wire _2522;
    wire _2525;
    wire _6344;
    wire _6342;
    wire _6340;
    wire _6341;
    wire _6343;
    wire _6345;
    wire _6338;
    wire _6339;
    wire _6346;
    wire _6347;
    wire _2980;
    wire _2981;
    wire [2:0] _267;
    wire [2:0] _6329;
    wire [2:0] _6330;
    wire [2:0] _6325;
    wire _6321;
    wire _6319;
    wire _6320;
    wire _6322;
    wire [2:0] _6326;
    wire _6317;
    wire [2:0] _6331;
    wire [2:0] _6332;
    wire [2:0] _6311;
    wire [2:0] _6312;
    wire [2:0] _6307;
    wire _5840;
    wire _5838;
    wire _5839;
    wire _5841;
    wire _5843;
    wire _268;
    reg g_last_0;
    wire _2978;
    wire _2975;
    wire _2979;
    wire _5808;
    wire _5807;
    wire _5806;
    wire _5805;
    wire _5804;
    wire _5803;
    wire _5802;
    wire _5798;
    wire _5797;
    wire _5796;
    wire _5795;
    wire _5794;
    wire _5793;
    wire _5792;
    wire [7:0] _5847;
    wire [7:0] _269;
    reg [7:0] _5846;
    wire [7:0] _270;
    wire _5086;
    wire _5087;
    wire [8:0] _5084;
    reg [8:0] _5088;
    wire _5080;
    wire _5081;
    reg [8:0] _5082;
    wire _5074;
    wire _5075;
    reg [8:0] _5076;
    wire _5068;
    wire _5069;
    reg [8:0] _5070;
    wire _5062;
    wire _5063;
    reg [8:0] _5064;
    wire _5056;
    wire _5057;
    reg [8:0] _5058;
    wire _5050;
    wire _5051;
    reg [8:0] _5052;
    wire _5044;
    wire _5045;
    reg [8:0] _5046;
    wire _5038;
    wire _5039;
    reg [8:0] _5040;
    wire _5032;
    wire _5033;
    reg [8:0] _5034;
    wire _5026;
    wire _5027;
    reg [8:0] _5028;
    wire _5020;
    wire _5021;
    reg [8:0] _5022;
    wire _5014;
    wire _5015;
    reg [8:0] _5016;
    wire _5008;
    wire _5009;
    reg [8:0] _5010;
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
    wire [4:0] _5849;
    wire [4:0] _5850;
    wire [4:0] _271;
    reg [4:0] _4898;
    wire _4900;
    wire _4901;
    wire [6:0] _5902;
    wire [7:0] _5903;
    wire [6:0] _5900;
    wire [7:0] _5901;
    wire _273;
    wire [7:0] _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _5907;
    wire [7:0] _5908;
    wire [7:0] _2869;
    wire [7:0] _2868;
    wire [7:0] _2867;
    wire [7:0] _2866;
    wire [7:0] _2865;
    wire [7:0] _2864;
    wire [7:0] _2863;
    wire [7:0] _2862;
    wire [7:0] _2861;
    wire [7:0] _2860;
    wire [7:0] _2859;
    wire [7:0] _2858;
    wire [7:0] _2857;
    wire [7:0] _2856;
    wire [7:0] _2855;
    wire [7:0] _2854;
    wire [11:0] _2002;
    wire [11:0] _5851;
    wire [11:0] _5852;
    wire [11:0] _274;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2003;
    wire [11:0] _1996;
    wire [11:0] _5853;
    wire [11:0] _5854;
    wire [11:0] _275;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _1997;
    wire [11:0] _5855;
    wire [11:0] _276;
    reg [11:0] f_tb_wa;
    wire [11:0] _1991;
    wire _2714;
    wire [11:0] _278;
    wire [12:0] _2707;
    wire _2708;
    wire _2709;
    wire _280;
    wire _5856;
    wire _281;
    reg _2742;
    wire _5857;
    wire _5858;
    wire _282;
    reg _2847;
    wire _2734;
    wire _2732;
    wire _2733;
    wire _2735;
    wire f_pkt_gh;
    wire _5861;
    wire _5863;
    wire _5865;
    wire _283;
    reg f_pkt_host_v;
    wire _5866;
    wire _284;
    wire _2710;
    wire _2711;
    wire _2712;
    wire _286;
    wire _2713;
    wire _2715;
    wire [11:0] _5867;
    wire [11:0] _287;
    reg [11:0] _1956;
    wire _2748;
    wire _2749;
    wire f_tb_rd;
    wire _5869;
    wire _5871;
    wire _5622;
    wire [1:0] f_policy;
    wire _5620;
    wire _5623;
    wire _5624;
    wire _5616;
    wire _5617;
    wire _5618;
    wire _5625;
    wire _5626;
    wire _5873;
    wire _5874;
    wire _288;
    reg f_tb_rv;
    wire _5886;
    wire _2697;
    wire _2698;
    wire _2694;
    wire _2695;
    wire _2696;
    wire _2699;
    wire f_tb_wr;
    wire _2693;
    wire _2701;
    wire [3:0] _1980;
    wire _1981;
    wire _1982;
    wire [3:0] _1977;
    wire _1978;
    wire _1979;
    wire [3:0] _1974;
    wire _1975;
    wire _1976;
    wire [3:0] _1971;
    wire _1972;
    wire _1973;
    wire [3:0] _1968;
    wire _1969;
    wire _1970;
    wire [3:0] _1965;
    wire _1966;
    wire _1967;
    wire [3:0] _1962;
    wire [3:0] _290;
    wire _1963;
    wire _1964;
    wire [10:0] _1984;
    wire [10:0] _1960;
    wire [2:0] _5877;
    wire [10:0] _5878;
    wire [10:0] _5875;
    wire [10:0] _5876;
    wire [10:0] _5879;
    wire [10:0] _5881;
    wire [1:0] _5600;
    wire _5602;
    wire f_tb_addr;
    wire [1:0] _5596;
    wire _5598;
    wire f_tb_home;
    wire _5604;
    wire _5605;
    wire _5606;
    wire [10:0] _5882;
    wire [10:0] _5884;
    wire [10:0] _291;
    reg [10:0] f_tb_ptr;
    wire [10:0] _1985;
    wire [11:0] _1986;
    wire [7:0] _293;
    wire [11:0] _1958;
    wire [11:0] f_tb_addr_now;
    wire [12:0] _2689;
    wire _2690;
    wire _2691;
    wire _295;
    wire _2687;
    wire _2688;
    wire _2692;
    wire f_tb_acc;
    wire _5888;
    wire _5890;
    wire _296;
    reg f_tb_wv;
    wire _1953;
    wire [11:0] _1992;
    wire [11:0] _1998;
    wire [11:0] _2004;
    wire [3:0] _5891;
    wire [3:0] _297;
    reg [3:0] _2853;
    reg [7:0] _2870;
    wire [7:0] _5895;
    wire [7:0] _298;
    reg [7:0] _5894;
    wire [7:0] _299;
    wire _5675;
    wire _5676;
    wire [7:0] _5677;
    wire [7:0] _5679;
    wire [7:0] _5680;
    wire [7:0] _5896;
    wire [7:0] _5897;
    wire [7:0] _5898;
    wire [7:0] _5899;
    wire [7:0] _5909;
    wire [7:0] _300;
    reg [7:0] g_byte;
    wire [7:0] _5917;
    wire [7:0] _5915;
    wire [7:0] _5918;
    wire [7:0] _301;
    reg [7:0] _5914;
    wire [7:0] _5998;
    wire [7:0] _5926;
    wire [7:0] _5924;
    wire [7:0] _5927;
    wire [7:0] _5928;
    wire [7:0] _302;
    reg [7:0] _5923;
    wire _4874;
    wire [7:0] _4876;
    wire _4872;
    wire [7:0] _4873;
    wire [7:0] _4877;
    wire [1:0] _4867;
    wire [7:0] _4869;
    wire [1:0] _4865;
    wire [7:0] _4866;
    wire [7:0] _4870;
    wire [2:0] _4860;
    wire [7:0] _4862;
    wire [2:0] _4858;
    wire [7:0] _4859;
    wire [7:0] _4863;
    wire [3:0] _4853;
    wire [7:0] _4855;
    wire [3:0] _4851;
    wire [7:0] _4852;
    wire [7:0] _4856;
    wire [4:0] _4846;
    wire [7:0] _4848;
    wire [4:0] _4844;
    wire [7:0] _4845;
    wire [7:0] _4849;
    wire [5:0] _4839;
    wire [7:0] _4841;
    wire [5:0] _4837;
    wire [7:0] _4838;
    wire [7:0] _4842;
    wire [6:0] _4832;
    wire [7:0] _4834;
    wire [6:0] _4830;
    wire [7:0] _4831;
    wire [7:0] _4835;
    wire _5932;
    wire _5934;
    wire _5930;
    wire _5936;
    wire _5937;
    wire _303;
    reg f_rx_msb;
    wire [7:0] _4828;
    wire [2:0] _4823;
    wire [2:0] _4824;
    reg [7:0] _4878;
    wire [3:0] _5955;
    wire [3:0] _5954;
    wire [7:0] _5956;
    wire [1:0] _5952;
    wire [5:0] _5951;
    wire [7:0] _5953;
    wire _5949;
    wire [6:0] _5948;
    wire [7:0] _5950;
    reg [7:0] _5957;
    wire [3:0] _5945;
    wire [3:0] _5944;
    wire [7:0] _5946;
    wire [5:0] _5942;
    wire [1:0] _5941;
    wire [7:0] _5943;
    wire [6:0] _5939;
    reg [7:0] _5533;
    wire [3:0] _5516;
    wire [7:0] _5517;
    wire [5:0] _5512;
    wire [7:0] _5513;
    wire [6:0] _5508;
    wire [7:0] _5509;
    wire _305;
    wire [1:0] _5503;
    wire [3:0] _5504;
    wire [7:0] _5505;
    wire [7:0] _5506;
    wire _5502;
    wire [7:0] _5510;
    wire _5501;
    wire [7:0] _5514;
    wire _5500;
    wire [7:0] _5518;
    wire [7:0] _5534;
    wire _5938;
    wire [7:0] _5940;
    reg [7:0] _5947;
    reg [7:0] _5958;
    wire [7:0] _5959;
    wire [7:0] _306;
    reg [7:0] f_rx_sr;
    wire [7:0] _4879;
    reg [7:0] f_eng_d;
    wire _5925;
    wire _5988;
    wire _5919;
    wire _5920;
    wire _5986;
    wire [3:0] _5975;
    wire [1:0] _5526;
    wire [4:0] _308;
    wire [2:0] _5523;
    wire [2:0] _5499;
    wire _5524;
    wire [1:0] _5527;
    wire [4:0] _5497;
    wire [4:0] _5496;
    wire [4:0] _5495;
    wire [4:0] _5494;
    wire [4:0] _5493;
    wire [4:0] _5492;
    wire [4:0] _5491;
    wire [39:0] _310;
    wire [4:0] _5490;
    reg [4:0] _5498;
    wire [1:0] _5519;
    wire _5521;
    wire _5522;
    wire [1:0] _5528;
    reg [4:0] _5972;
    wire [4:0] _5967;
    wire [4:0] _5973;
    wire _5974;
    wire [3:0] _5977;
    wire _5963;
    wire [3:0] _5965;
    wire _5961;
    wire [3:0] _5978;
    wire _5960;
    wire [3:0] _5979;
    wire [3:0] _5980;
    wire [3:0] _311;
    reg [3:0] f_rx_n;
    wire _3086;
    wire _3087;
    wire _3079;
    wire _3078;
    wire f_partial;
    wire _3081;
    wire _3088;
    wire _2684;
    wire _2676;
    wire _2677;
    wire _2685;
    wire f_tb_store;
    wire _3076;
    wire [1:0] f_a_rx_op;
    wire _3074;
    wire _3075;
    wire _3077;
    wire _3089;
    reg f_eng_push;
    wire _3098;
    wire _3095;
    wire _3096;
    wire _3094;
    wire _3097;
    wire _3099;
    wire _5989;
    wire _313;
    reg _5983;
    wire _314;
    wire _5984;
    wire _315;
    wire _5991;
    wire _316;
    reg f_eng_wait;
    wire [7:0] _5997;
    wire _5916;
    wire _5995;
    wire _3028;
    wire _3029;
    wire _3030;
    wire _5910;
    wire _5911;
    wire _5993;
    wire _5996;
    wire _317;
    reg _3027;
    wire _3033;
    wire _3032;
    wire _3034;
    wire [7:0] _5999;
    wire [7:0] _6000;
    wire [7:0] _318;
    wire [7:0] _319;
    wire [8:0] _4887;
    wire [7:0] _321;
    wire _323;
    wire [8:0] _4886;
    wire [8:0] _4888;
    reg [8:0] _4902;
    wire [4:0] _6005;
    wire _6002;
    wire _3577;
    wire _3578;
    wire _3579;
    wire _3580;
    wire _3570;
    wire _3571;
    wire _3572;
    wire _3573;
    wire _3581;
    wire _3533;
    wire _3530;
    wire _3528;
    wire _3531;
    wire _3532;
    wire _3534;
    wire _6001;
    wire _324;
    wire _6003;
    wire [4:0] _6006;
    wire [4:0] _325;
    reg [4:0] _4885;
    reg [8:0] _5089;
    wire [7:0] _5090;
    wire _5785;
    wire _5786;
    wire [7:0] _5787;
    wire [7:0] _5789;
    wire [6:0] _6013;
    wire [7:0] _6014;
    wire [6:0] _6011;
    wire [7:0] _6012;
    wire [7:0] _6015;
    wire [7:0] _6016;
    wire [7:0] _6017;
    wire [7:0] _6018;
    wire [7:0] _6019;
    wire [7:0] _6007;
    wire [7:0] _6008;
    wire [7:0] _6009;
    wire [7:0] _6010;
    wire [7:0] _6020;
    wire [7:0] _326;
    reg [7:0] g_byte_0;
    wire [7:0] _5790;
    wire _5791;
    wire [7:0] _5799;
    wire _328;
    wire [7:0] _5800;
    wire _5801;
    reg _5809;
    wire _330;
    wire [31:0] _332;
    wire [30:0] _6056;
    wire [31:0] _6058;
    wire _6049;
    wire _6050;
    wire [31:0] _6052;
    wire [30:0] _6046;
    wire [31:0] _6048;
    wire [31:0] _6053;
    wire [5:0] _6042;
    wire _6043;
    wire _6044;
    wire [9:0] _6037;
    wire _6039;
    wire _6040;
    wire _6036;
    wire _6041;
    wire _6045;
    wire [31:0] _6054;
    wire [31:0] _6055;
    wire [31:0] _6059;
    wire [31:0] _6060;
    wire [31:0] _6061;
    wire [31:0] _334;
    wire _6027;
    wire _6028;
    wire [31:0] _6030;
    wire [30:0] _6024;
    wire [31:0] _6026;
    wire [31:0] _6031;
    wire [30:0] _6021;
    wire [31:0] _6023;
    wire [31:0] _6032;
    wire [31:0] _6033;
    wire [31:0] _6034;
    wire [31:0] _6035;
    wire [31:0] _6062;
    wire [31:0] _6063;
    wire [31:0] _6065;
    wire [31:0] _335;
    reg [31:0] g_crc_0;
    wire _5348;
    wire _5349;
    wire _5810;
    wire _5811;
    wire _6303;
    wire _6301;
    wire _6302;
    wire _6304;
    wire [2:0] _6308;
    wire _6299;
    wire [2:0] _6313;
    wire [2:0] _6314;
    wire _2554;
    wire _2553;
    wire _2552;
    wire _2551;
    wire _2550;
    wire _2549;
    wire _2548;
    wire _2547;
    wire [2:0] _337;
    reg f_samp1;
    wire _2544;
    wire _2545;
    reg _2541;
    wire _2542;
    wire _2534;
    wire _2533;
    wire _2532;
    wire _2531;
    wire _2530;
    wire _2529;
    wire _2528;
    wire _2527;
    wire [2:0] _339;
    reg _2535;
    reg _2538;
    wire _2543;
    wire _341;
    wire _2546;
    wire _2556;
    wire _2628;
    wire _2625;
    wire _2624;
    wire _2626;
    wire _2629;
    wire _2630;
    wire _2623;
    wire _2631;
    wire _2632;
    wire _2621;
    wire _6296;
    wire _1936;
    wire _1937;
    wire [12:0] _1931;
    wire [11:0] _343;
    wire [12:0] _1930;
    wire [12:0] f_pkt_addr1;
    wire _1933;
    wire _1934;
    wire [11:0] _345;
    wire [11:0] _6078;
    wire [11:0] _6079;
    wire [11:0] _6076;
    wire _6074;
    wire [11:0] _6077;
    wire _1940;
    wire _1944;
    wire f_pkt_wr1;
    wire _6067;
    wire _6069;
    wire _6071;
    wire _346;
    reg f_pkt_wv1;
    wire _2662;
    wire _2664;
    wire _2660;
    wire _2654;
    wire [2:0] _2648;
    wire _2643;
    wire g_tx_bit_0;
    wire _2644;
    wire _2645;
    wire _2646;
    wire [2:0] _2649;
    wire _2651;
    wire _2652;
    wire _2614;
    wire _2613;
    wire _2615;
    wire _2653;
    wire _2655;
    reg _2658;
    wire _2605;
    wire _2606;
    wire _2601;
    wire g_rx_push;
    wire _2607;
    reg g_push_r;
    wire _2659;
    wire f_pkt_push1;
    wire _2665;
    wire f_pkt_acc1;
    wire [11:0] _6080;
    wire [11:0] _6082;
    wire [11:0] _347;
    reg [11:0] _1928;
    wire _1929;
    wire _1935;
    wire _1938;
    wire _1924;
    wire _1919;
    wire _1914;
    wire _6090;
    wire _6092;
    wire _348;
    reg _1908;
    wire _1904;
    wire _1905;
    wire _1909;
    wire _1915;
    wire _1920;
    wire _1925;
    wire f_pkt_tx_req1;
    wire _1945;
    wire _1901;
    wire _1902;
    wire _1903;
    wire f_pkt_g1;
    wire _6093;
    wire _6095;
    wire _6097;
    wire _349;
    reg _1923;
    wire _6289;
    wire _350;
    wire _3555;
    wire _3553;
    wire _3554;
    wire _3556;
    wire _3575;
    wire [2:0] _6105;
    wire [5:0] _2592;
    wire _2593;
    wire _2594;
    wire [9:0] _2588;
    wire _2590;
    wire _2591;
    wire _2595;
    wire _2596;
    wire [2:0] _6106;
    wire [2:0] _6107;
    wire [2:0] _6108;
    wire [2:0] _6109;
    wire [2:0] _6099;
    wire [2:0] _6100;
    wire [2:0] _6101;
    wire [2:0] _6102;
    wire [2:0] _6103;
    wire [2:0] _6110;
    wire [2:0] _6112;
    wire [2:0] _351;
    reg [2:0] g_bitpos;
    wire _3550;
    wire [7:0] _6128;
    wire [7:0] _6129;
    wire [7:0] _352;
    reg [7:0] g_lim;
    wire [15:0] _2584;
    wire [15:0] _354;
    wire [3:0] _6120;
    wire [3:0] _356;
    wire _6121;
    wire [3:0] _6122;
    wire [7:0] _6124;
    wire [5:0] _358;
    wire [7:0] _6118;
    wire [7:0] _6125;
    wire [15:0] _6126;
    wire _6127;
    wire _6150;
    wire [5:0] _360;
    wire [5:0] _6136;
    wire _6137;
    wire [9:0] _6132;
    wire _6134;
    wire _6130;
    wire _362;
    wire _6131;
    wire _6135;
    wire _6138;
    wire _6140;
    wire _6141;
    wire _6142;
    wire _6143;
    wire _6144;
    wire _6146;
    wire _6148;
    wire _363;
    reg g_len_cap;
    wire _6151;
    wire _6153;
    wire _364;
    reg g_len_known;
    wire [15:0] _2585;
    wire [15:0] _6278;
    wire _2572;
    wire _2568;
    wire _2573;
    wire _2587;
    wire [15:0] _6279;
    wire [15:0] _6280;
    wire [15:0] _6281;
    wire [15:0] _6272;
    wire [15:0] _6273;
    wire [15:0] _6274;
    wire [5:0] _366;
    wire [5:0] _6263;
    wire _5342;
    wire _368;
    wire _6252;
    wire [15:0] _370;
    wire [15:0] _372;
    wire _6155;
    wire _6156;
    wire _6157;
    wire _6159;
    wire _373;
    reg g_prev;
    wire _2972;
    wire _6161;
    wire _6162;
    wire _374;
    reg _2968;
    wire _2964;
    wire _2475;
    wire [17:0] _2470;
    wire [18:0] _2466;
    wire [18:0] _2464;
    reg [18:0] _2467;
    wire _2468;
    wire _2469;
    wire [18:0] _2471;
    wire [17:0] _2462;
    wire _2460;
    wire _2461;
    wire [18:0] _2463;
    wire _2472;
    wire [17:0] _2457;
    wire _2452;
    wire _2451;
    wire _2453;
    wire [16:0] _2447;
    wire _2440;
    wire [1:0] _2441;
    wire [3:0] _2442;
    wire [7:0] _2443;
    wire [15:0] _2444;
    wire [16:0] _2445;
    wire [16:0] _2438;
    wire [16:0] _2446;
    wire _2431;
    wire _6231;
    wire _6228;
    wire _6229;
    wire _6230;
    wire _2498;
    wire _2499;
    wire [15:0] _2437;
    wire [15:0] _6213;
    wire [15:0] _6214;
    wire [15:0] _6215;
    wire [15:0] _6217;
    wire [15:0] _6218;
    wire [15:0] _6220;
    wire _6196;
    wire [16:0] _6188;
    reg [16:0] _6191;
    wire [16:0] _6183;
    wire [16:0] _6182;
    wire [16:0] _6184;
    reg [16:0] _6187;
    wire [7:0] _376;
    wire [8:0] _6200;
    wire [7:0] _6202;
    wire [7:0] _6203;
    wire [7:0] _6204;
    wire [7:0] _6206;
    wire [7:0] _377;
    reg [7:0] _6171;
    wire [8:0] _6199;
    wire [8:0] _6201;
    wire _6207;
    wire _6208;
    wire _6209;
    wire _6211;
    wire _378;
    reg g_extra;
    wire [16:0] _6192;
    wire [16:0] _6178;
    wire _6193;
    wire _2501;
    wire _2502;
    wire _6176;
    wire _2495;
    wire _2494;
    wire _2496;
    wire _6175;
    wire _6177;
    wire _6194;
    wire _2395;
    wire _2396;
    wire _2397;
    wire _6197;
    wire _6173;
    wire _6172;
    wire _6174;
    wire _6198;
    wire [15:0] _6222;
    wire _6167;
    wire _6164;
    wire _6163;
    wire _6165;
    wire _6166;
    wire _6168;
    wire [15:0] _6223;
    wire [15:0] _6225;
    wire [15:0] _379;
    reg [15:0] g_ph;
    wire _2497;
    wire _2425;
    wire _2424;
    wire _2423;
    wire _2422;
    wire _2421;
    wire _2420;
    wire _2419;
    wire _2418;
    reg _2426;
    reg _2429;
    wire _2430;
    wire _2449;
    wire _2450;
    wire _2500;
    wire [17:0] _2491;
    wire _2489;
    wire _2490;
    wire [18:0] _2492;
    wire [17:0] _2487;
    wire [14:0] _2478;
    wire [15:0] _2479;
    reg [15:0] _2482;
    wire [18:0] _2484;
    wire _2485;
    wire _2486;
    wire [18:0] _2488;
    wire _2493;
    wire _6226;
    wire _6227;
    wire _6232;
    wire _6233;
    wire _6235;
    wire _380;
    reg g_hoff;
    wire _2432;
    wire [16:0] _2448;
    wire [18:0] _2454;
    wire _2455;
    wire _2456;
    wire [18:0] _2458;
    wire [17:0] _2413;
    wire [18:0] _2406;
    wire [15:0] _382;
    wire [14:0] _2402;
    wire [18:0] _2404;
    wire [18:0] _2407;
    reg [18:0] _2410;
    wire _2411;
    wire _2412;
    wire [18:0] _2414;
    wire _2459;
    wire _2473;
    wire _1105;
    wire _2399;
    wire _2398;
    wire _2400;
    wire _2474;
    wire _2476;
    wire _6160;
    wire _6237;
    wire _6239;
    wire _6241;
    wire _383;
    reg _2962;
    wire _2958;
    wire _2959;
    wire _2963;
    wire _2965;
    wire _2969;
    wire _2957;
    wire _2973;
    wire [15:0] _6242;
    wire [15:0] _6243;
    wire [15:0] _6244;
    wire [15:0] _6246;
    wire [15:0] _384;
    reg [15:0] g_sr;
    wire [14:0] _5317;
    wire [15:0] _5318;
    wire [15:0] _5319;
    wire [15:0] _5320;
    wire _5322;
    wire _386;
    wire _5312;
    wire _5313;
    wire _5323;
    wire _6248;
    wire _6249;
    wire _6250;
    wire _6251;
    wire _6253;
    wire _387;
    reg g_hunt;
    wire _5340;
    wire _5339;
    wire _5341;
    wire _5343;
    wire _5344;
    wire [5:0] _6264;
    wire _2567;
    wire [5:0] _6265;
    wire [5:0] _6266;
    wire [5:0] _6257;
    wire [5:0] _6258;
    wire [5:0] _6259;
    wire [5:0] _6260;
    wire [5:0] _6261;
    wire [5:0] _6267;
    wire [5:0] _6268;
    wire [5:0] _6270;
    wire [5:0] _388;
    reg [5:0] g_left;
    wire _2639;
    wire _2640;
    wire _2634;
    wire _2641;
    wire [15:0] _6275;
    wire [15:0] _6276;
    wire [15:0] _6282;
    wire [15:0] _6284;
    wire [15:0] _389;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3547;
    wire _3548;
    wire _3551;
    wire _3574;
    wire _3576;
    wire _6285;
    wire _6286;
    wire _6287;
    wire _6291;
    wire _6073;
    wire _6293;
    wire _6086;
    wire _6084;
    wire _6087;
    wire _6088;
    wire _6295;
    wire _390;
    reg _1918;
    wire _6297;
    wire _391;
    wire _2616;
    wire _393;
    wire _2617;
    wire _1911;
    wire _2618;
    wire _2619;
    wire _2620;
    wire _2622;
    wire _2633;
    wire [2:0] _6315;
    wire [2:0] _6333;
    wire [2:0] _6335;
    wire [2:0] _394;
    reg [2:0] g_run;
    wire _2565;
    wire [1:0] _396;
    wire _2560;
    wire _2561;
    wire _2566;
    wire _2982;
    wire _6348;
    wire _6337;
    wire _6349;
    wire _6351;
    wire _397;
    reg g_slip;
    wire [1:0] _399;
    wire _2387;
    wire _2384;
    reg _2381;
    wire _2374;
    wire _2373;
    wire _2372;
    wire _2371;
    wire _2370;
    wire _2369;
    wire _2368;
    wire _2367;
    wire [2:0] _401;
    reg _2375;
    reg _2378;
    wire _2382;
    wire _2383;
    wire _2385;
    wire _2388;
    wire _2389;
    wire _2393;
    wire _2394;
    wire _2526;
    wire _2365;
    wire _2366;
    wire _2557;
    wire _2364;
    wire _2558;
    wire [1:0] _6415;
    wire _2612;
    wire [1:0] _6417;
    wire _6255;
    wire [1:0] _6424;
    wire _2604;
    wire [1:0] _6431;
    wire _2932;
    wire _2933;
    wire [1:0] _6433;
    wire [1:0] _402;
    reg [1:0] g_mode;
    wire _1913;
    wire _404;
    wire _4583;
    wire _406;
    wire _4581;
    wire _4582;
    wire _4584;
    wire _4586;
    wire _4590;
    wire _4591;
    wire f_strobe1;
    wire _4614;
    wire _4607;
    wire _6434;
    wire _4600;
    wire _4601;
    wire _4602;
    wire _6436;
    wire _407;
    reg g_ck_slot_0;
    wire _4605;
    wire _409;
    wire _4603;
    wire _4604;
    wire _4606;
    wire _4608;
    wire _4612;
    wire _4613;
    wire f_strobe0;
    wire _6437;
    wire _410;
    wire [6:0] _6451;
    wire [7:0] _6452;
    wire _412;
    wire _414;
    wire _6446;
    wire _6447;
    wire _6448;
    wire _6442;
    wire _6443;
    wire _6444;
    wire _6449;
    wire _6439;
    wire _6440;
    wire _6450;
    wire _415;
    wire [7:0] _6454;
    wire [7:0] _416;
    reg [7:0] f_strobes;
    wire _2237;
    wire [2:0] _418;
    reg f_samp0;
    wire _2231;
    wire _2232;
    reg _2228;
    wire _2229;
    wire _2221;
    wire _2220;
    wire _2219;
    wire _2218;
    wire _2217;
    wire _2216;
    wire _2215;
    wire _2214;
    wire [2:0] _420;
    reg _2222;
    reg _2225;
    wire _2230;
    wire _422;
    wire _2233;
    wire _2246;
    wire _2318;
    wire _2315;
    wire _2314;
    wire _2316;
    wire _2319;
    wire _2320;
    wire _2313;
    wire _2321;
    wire _2322;
    wire _2311;
    wire _6693;
    wire [6:0] _1885;
    wire _6458;
    wire [6:0] _424;
    wire _6456;
    wire _6459;
    wire [6:0] _6461;
    wire [6:0] _6462;
    wire [6:0] _425;
    reg [6:0] _1887;
    wire [12:0] _1889;
    wire _1890;
    wire _1891;
    wire [12:0] _1880;
    wire [11:0] _427;
    wire [12:0] _1879;
    wire [12:0] f_pkt_addr0;
    wire _1882;
    wire _1883;
    wire [11:0] _429;
    wire [11:0] _6476;
    wire [11:0] _6473;
    wire _6471;
    wire [11:0] _6474;
    wire _1894;
    wire _1898;
    wire f_pkt_wr0;
    wire _6464;
    wire _6466;
    wire _431;
    wire f_spec_we;
    wire _6468;
    wire _432;
    reg f_pkt_wv0;
    wire _2352;
    wire _2354;
    wire _2350;
    wire f_pkt_push0;
    wire _2355;
    wire f_pkt_acc0;
    wire [11:0] _6477;
    wire [11:0] _6479;
    wire [11:0] _433;
    reg [11:0] _1877;
    wire _1878;
    wire _1884;
    wire _1892;
    wire _1873;
    wire _1868;
    wire _1863;
    wire _6487;
    wire _6489;
    wire _434;
    reg _1857;
    wire _1853;
    wire _1854;
    wire _1858;
    wire _1864;
    wire _1869;
    wire _1874;
    wire f_pkt_tx_req0;
    wire _1899;
    wire _1845;
    wire _436;
    wire _1844;
    wire f_store_we;
    wire _1848;
    wire f_fetch_rd;
    wire _1850;
    wire _1851;
    wire _1852;
    wire f_pkt_g0;
    wire _6490;
    wire _6492;
    wire _6494;
    wire _437;
    reg _1872;
    wire _6686;
    wire _438;
    wire _3544;
    wire _3542;
    wire _3543;
    wire _3545;
    wire _3568;
    wire [2:0] _6502;
    wire [2:0] _6503;
    wire [2:0] _6504;
    wire [2:0] _6505;
    wire [2:0] _6506;
    wire [2:0] _6496;
    wire [2:0] _6497;
    wire [2:0] _6498;
    wire [2:0] _6499;
    wire [2:0] _6500;
    wire [2:0] _6507;
    wire [2:0] _6509;
    wire [2:0] _439;
    reg [2:0] g_bitpos_0;
    wire _3539;
    wire [7:0] _6525;
    wire [7:0] _6526;
    wire [7:0] _440;
    reg [7:0] g_lim_0;
    wire [15:0] _2274;
    wire [15:0] _442;
    wire [3:0] _6517;
    wire [3:0] _444;
    wire _6518;
    wire [3:0] _6519;
    wire [7:0] _6521;
    wire [5:0] _446;
    wire [7:0] _6515;
    wire [7:0] _6522;
    wire [15:0] _6523;
    wire _6524;
    wire _6547;
    wire [5:0] _448;
    wire [5:0] _6533;
    wire _6534;
    wire [9:0] _6529;
    wire _6531;
    wire _6527;
    wire _450;
    wire _6528;
    wire _6532;
    wire _6535;
    wire _6537;
    wire _6538;
    wire _6539;
    wire _6540;
    wire _6541;
    wire _6543;
    wire _6545;
    wire _451;
    reg g_len_cap_0;
    wire _6548;
    wire _6550;
    wire _452;
    reg g_len_known_0;
    wire [15:0] _2275;
    wire [15:0] _6675;
    wire [15:0] _6676;
    wire [15:0] _6677;
    wire [15:0] _6678;
    wire [15:0] _6669;
    wire [15:0] _6670;
    wire [15:0] _6671;
    wire [5:0] _454;
    wire [5:0] _6660;
    wire _5424;
    wire _456;
    wire _6649;
    wire [15:0] _458;
    wire [15:0] _460;
    wire _6552;
    wire _6553;
    wire _6554;
    wire _6556;
    wire _461;
    reg g_prev_0;
    wire _2913;
    wire _6558;
    wire _6559;
    wire _462;
    reg _2909;
    wire _2905;
    wire _2162;
    wire [17:0] _2157;
    wire [18:0] _2151;
    reg [18:0] _2154;
    wire _2155;
    wire _2156;
    wire [18:0] _2158;
    wire [17:0] _2149;
    wire _2147;
    wire _2148;
    wire [18:0] _2150;
    wire _2159;
    wire [17:0] _2144;
    wire _2139;
    wire _2138;
    wire _2140;
    wire [16:0] _2134;
    wire _2127;
    wire [1:0] _2128;
    wire [3:0] _2129;
    wire [7:0] _2130;
    wire [15:0] _2131;
    wire [16:0] _2132;
    wire [16:0] _2125;
    wire [16:0] _2133;
    wire _2118;
    wire _6628;
    wire _6625;
    wire _6626;
    wire _6627;
    wire _2185;
    wire _2186;
    wire [15:0] _2124;
    wire [15:0] _6610;
    wire [15:0] _6611;
    wire [15:0] _6612;
    wire [15:0] _6614;
    wire [15:0] _6615;
    wire [15:0] _6617;
    wire _6593;
    wire [16:0] _6585;
    reg [16:0] _6588;
    wire [16:0] _6579;
    wire [16:0] _6581;
    reg [16:0] _6584;
    wire [7:0] _464;
    wire [8:0] _6597;
    wire [7:0] _6599;
    wire [7:0] _6600;
    wire [7:0] _6601;
    wire [7:0] _6603;
    wire [7:0] _465;
    reg [7:0] _6568;
    wire [8:0] _6596;
    wire [8:0] _6598;
    wire _6604;
    wire _6605;
    wire _6606;
    wire _6608;
    wire _466;
    reg g_extra_0;
    wire [16:0] _6589;
    wire [16:0] _6575;
    wire _6590;
    wire _2188;
    wire _2189;
    wire _6573;
    wire _2182;
    wire _2181;
    wire _2183;
    wire _6572;
    wire _6574;
    wire _6591;
    wire _2079;
    wire _2080;
    wire _2081;
    wire _6594;
    wire _6570;
    wire _6569;
    wire _6571;
    wire _6595;
    wire [15:0] _6619;
    wire _6564;
    wire _6561;
    wire _6560;
    wire _6562;
    wire _6563;
    wire _6565;
    wire [15:0] _6620;
    wire [15:0] _6622;
    wire [15:0] _467;
    reg [15:0] g_ph_0;
    wire _2184;
    wire _2112;
    wire _2111;
    wire _2110;
    wire _2109;
    wire _2108;
    wire _2107;
    wire _2106;
    wire [7:0] _469;
    reg [7:0] _2104;
    wire _2105;
    reg _2113;
    reg _2116;
    wire _2117;
    wire _2136;
    wire _2137;
    wire _2187;
    wire [17:0] _2178;
    wire _2176;
    wire _2177;
    wire [18:0] _2179;
    wire [17:0] _2174;
    wire [14:0] _2165;
    wire [15:0] _2166;
    reg [15:0] _2169;
    wire [18:0] _2171;
    wire _2172;
    wire _2173;
    wire [18:0] _2175;
    wire _2180;
    wire _6623;
    wire _6624;
    wire _6629;
    wire _6630;
    wire _6632;
    wire _470;
    reg g_hoff_0;
    wire _2119;
    wire [16:0] _2135;
    wire [18:0] _2141;
    wire _2142;
    wire _2143;
    wire [18:0] _2145;
    wire [17:0] _2097;
    wire [18:0] _2090;
    wire [15:0] _472;
    wire [14:0] _2086;
    wire [18:0] _2088;
    wire [18:0] _2091;
    reg [18:0] _2094;
    wire _2095;
    wire _2096;
    wire [18:0] _2098;
    wire _2146;
    wire _2160;
    wire _1091;
    wire _2083;
    wire _2082;
    wire _2084;
    wire _2161;
    wire _2163;
    wire _6557;
    wire _6634;
    wire _6636;
    wire _6638;
    wire _473;
    reg _2903;
    wire _2899;
    wire _2900;
    wire _2904;
    wire _2906;
    wire _2910;
    wire _2898;
    wire _2914;
    wire [15:0] _6639;
    wire [15:0] _6640;
    wire [15:0] _6641;
    wire [15:0] _6643;
    wire [15:0] _474;
    reg [15:0] g_sr_0;
    wire [14:0] _5402;
    wire [15:0] _5403;
    wire [15:0] _5404;
    wire [15:0] _5405;
    wire _5407;
    wire _476;
    wire _5397;
    wire _5398;
    wire _5408;
    wire _6645;
    wire _6646;
    wire _6647;
    wire _6648;
    wire _6650;
    wire _477;
    reg g_hunt_0;
    wire _5422;
    wire _5421;
    wire _5423;
    wire _5425;
    wire _5426;
    wire [5:0] _6661;
    wire _2257;
    wire [5:0] _6662;
    wire [5:0] _6663;
    wire [5:0] _6654;
    wire [5:0] _6655;
    wire [5:0] _6656;
    wire [5:0] _6657;
    wire [5:0] _6658;
    wire [5:0] _6664;
    wire [5:0] _6665;
    wire [5:0] _6667;
    wire [5:0] _478;
    reg [5:0] g_left_0;
    wire _2329;
    wire _2330;
    wire _2324;
    wire _2331;
    wire [15:0] _6672;
    wire [15:0] _6673;
    wire [15:0] _6679;
    wire [15:0] _6681;
    wire [15:0] _479;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3536;
    wire _3537;
    wire _3540;
    wire _3567;
    wire _3569;
    wire _6682;
    wire _6683;
    wire _6684;
    wire _6688;
    wire _6470;
    wire _6690;
    wire _6483;
    wire _6481;
    wire _6484;
    wire _6485;
    wire _6692;
    wire _480;
    reg _1867;
    wire _6694;
    wire _481;
    wire _2306;
    wire _483;
    wire _2307;
    wire _1860;
    wire _2308;
    wire _2309;
    wire _2310;
    wire _2312;
    wire _2323;
    wire [2:0] _6712;
    wire [2:0] _6730;
    wire [2:0] _6732;
    wire [2:0] _484;
    reg [2:0] g_run_0;
    wire _2255;
    wire [1:0] _486;
    wire _2250;
    wire _2251;
    wire _2256;
    wire _2923;
    wire _6745;
    wire _6734;
    wire _6746;
    wire _6748;
    wire _487;
    reg g_slip_0;
    wire _2071;
    wire _2068;
    reg _2065;
    wire _2058;
    wire _2057;
    wire _2056;
    wire _2055;
    wire _2054;
    wire _2053;
    wire _2052;
    wire _2051;
    wire [2:0] _489;
    reg _2059;
    reg _2062;
    wire _2066;
    wire _2067;
    wire _2069;
    wire _2072;
    wire _2073;
    wire _2077;
    wire _2078;
    wire _2213;
    wire _491;
    wire _2049;
    wire _2050;
    wire _2247;
    wire [1:0] _493;
    wire _2881;
    wire _2882;
    wire _495;
    wire _2878;
    wire _497;
    wire _499;
    wire _2875;
    wire _2876;
    wire _2877;
    wire _2879;
    wire _2883;
    wire _2884;
    wire _2889;
    wire [1:0] _6762;
    wire [1:0] _6816;
    wire _2302;
    wire [1:0] _6818;
    wire _6652;
    wire [1:0] _6825;
    wire _2294;
    wire [1:0] _6832;
    wire [2:0] _4541;
    wire [2:0] _4540;
    wire [2:0] _4539;
    wire [2:0] _4538;
    reg [2:0] f_w_tx_pin;
    wire _6749;
    wire _6750;
    wire [2:0] _6752;
    wire [2:0] f_lane_cmd;
    wire _2873;
    wire _2874;
    wire [1:0] _6834;
    wire [1:0] _501;
    reg [1:0] g_mode_0;
    wire _1862;
    wire _2048;
    wire _2248;
    wire _2258;
    wire _2263;
    wire _2277;
    wire _2286;
    wire g_rx_push_0;
    wire _2297;
    reg g_push_r_0;
    wire _2349;
    wire _2995;
    wire _5588;
    wire _503;
    wire _5589;
    wire _504;
    wire _4893;
    wire _4895;
    wire _6835;
    wire [5:0] _6841;
    reg [5:0] _6844;
    wire [5:0] _505;
    wire f_tx_empty;
    wire _6852;
    wire _2817;
    wire _2815;
    wire _2818;
    wire [2:0] _2674;
    wire [2:0] _2673;
    wire [2:0] _2672;
    wire [2:0] _2671;
    reg [2:0] f_w_rx_pin;
    wire [1:0] _2805;
    wire _2807;
    wire _2801;
    wire _2800;
    wire _2799;
    wire _2798;
    reg _2802;
    wire _2803;
    wire [1:0] _2681;
    wire [1:0] _2680;
    wire [1:0] _2679;
    wire [1:0] _2678;
    reg [1:0] f_w_rx_op;
    wire _2796;
    wire _507;
    wire _2794;
    wire _2797;
    wire _2804;
    wire _2808;
    wire f_tb_load;
    wire _6851;
    wire _6853;
    wire _6855;
    wire _6848;
    wire [1:0] _3525;
    wire [1:0] _2812;
    wire [1:0] _2811;
    wire [1:0] _2810;
    wire [1:0] _2809;
    reg [1:0] _2813;
    wire [1:0] f_a_tx_op;
    wire _6846;
    wire _6849;
    wire _6850;
    wire _6856;
    wire _508;
    reg f_tx_last;
    wire _1335;
    wire _1334;
    wire _1336;
    wire _1337;
    wire _1338;
    wire [3:0] _1332;
    reg _1339;
    wire _1340;
    wire [15:0] _1327;
    wire _1329;
    wire [15:0] _1317;
    wire [15:0] _1316;
    wire _1314;
    wire _1315;
    wire [15:0] _1318;
    wire [16:0] _1319;
    wire [16:0] _1320;
    reg [16:0] _1323;
    wire _1324;
    wire _1325;
    wire [15:0] _1309;
    wire _1311;
    wire [16:0] _1302;
    wire [15:0] _1254;
    wire [15:0] _1253;
    wire _1251;
    wire _1252;
    wire [15:0] _1255;
    wire [16:0] _1256;
    wire [16:0] _1303;
    reg [16:0] _1306;
    wire gnd;
    wire [16:0] _1249;
    wire _1307;
    wire _1308;
    wire _1312;
    wire _1326;
    wire [15:0] _6886;
    wire _6879;
    wire [15:0] _6880;
    wire [15:0] _6876;
    wire _6872;
    wire _6873;
    wire _6874;
    wire [15:0] _6877;
    wire _6869;
    wire _6870;
    wire [15:0] _6881;
    wire _6864;
    wire _6865;
    wire [15:0] _6887;
    wire [15:0] _6889;
    wire [15:0] _509;
    reg [15:0] _658;
    wire _1586;
    wire [2:0] _1588;
    wire _1583;
    wire [2:0] _1585;
    wire _1589;
    wire [2:0] _1590;
    wire _1578;
    wire [2:0] _1580;
    wire _1575;
    wire [2:0] _1577;
    wire _1581;
    wire [2:0] _1582;
    wire _1591;
    wire [2:0] _1592;
    wire _1568;
    wire [2:0] _1570;
    wire _1565;
    wire [2:0] _1567;
    wire _1571;
    wire [2:0] _1572;
    wire _1560;
    wire [2:0] _1562;
    wire [7:0] _1555;
    wire [7:0] _1554;
    wire _1552;
    wire _1553;
    wire [7:0] _1556;
    wire _1557;
    wire [2:0] _1559;
    wire _1563;
    wire [2:0] _1564;
    wire _1573;
    wire [2:0] _1574;
    wire _1593;
    wire [2:0] _1594;
    reg [2:0] f_adjage3;
    wire _1450;
    wire [2:0] _1452;
    wire _1447;
    wire [2:0] _1449;
    wire _1453;
    wire [2:0] _1454;
    wire _1442;
    wire [2:0] _1444;
    wire _1439;
    wire [2:0] _1441;
    wire _1445;
    wire [2:0] _1446;
    wire _1455;
    wire [2:0] _1456;
    wire _1432;
    wire [2:0] _1434;
    wire _1429;
    wire [2:0] _1431;
    wire _1435;
    wire [2:0] _1436;
    wire _1424;
    wire [2:0] _1426;
    wire [7:0] _1419;
    wire _6892;
    wire [127:0] _6893;
    wire _6890;
    wire [127:0] _6894;
    wire [127:0] _510;
    reg [127:0] _614;
    wire [7:0] _1418;
    wire _1416;
    wire _1417;
    wire [7:0] _1420;
    wire _1421;
    wire [2:0] _1423;
    wire _1427;
    wire [2:0] _1428;
    wire _1437;
    wire [2:0] _1438;
    wire _1457;
    wire [2:0] _1458;
    reg [2:0] f_adjage2;
    wire _1293;
    wire [2:0] _1295;
    wire _1290;
    wire [2:0] _1292;
    wire _1296;
    wire [2:0] _1297;
    wire _1285;
    wire [2:0] _1287;
    wire _1282;
    wire [2:0] _1284;
    wire _1288;
    wire [2:0] _1289;
    wire _1298;
    wire [2:0] _1299;
    wire _1275;
    wire [2:0] _1277;
    wire _1272;
    wire [2:0] _1274;
    wire _1278;
    wire [2:0] _1279;
    wire _1267;
    wire [2:0] _1269;
    wire [7:0] _1262;
    wire _6897;
    wire [127:0] _6898;
    wire _6895;
    wire [127:0] _6899;
    wire [127:0] _511;
    reg [127:0] _617;
    wire [7:0] _1261;
    wire _1259;
    wire _1260;
    wire [7:0] _1263;
    wire _1264;
    wire [2:0] _1266;
    wire _1270;
    wire [2:0] _1271;
    wire _1280;
    wire [2:0] _1281;
    wire _1300;
    wire [2:0] _1301;
    reg [2:0] f_adjage1;
    wire [2:0] _973;
    wire [2:0] _970;
    wire [2:0] _967;
    wire _6901;
    wire [2:0] _6903;
    wire _6900;
    wire [2:0] _6904;
    wire [2:0] _512;
    reg [2:0] f_tage0;
    wire _962;
    wire _963;
    wire _957;
    wire _964;
    wire _965;
    wire [2:0] _968;
    wire _954;
    wire _955;
    wire _953;
    wire _956;
    wire [2:0] _971;
    wire _950;
    wire _949;
    wire _951;
    wire _952;
    wire [2:0] _974;
    wire _946;
    wire _947;
    wire [2:0] _975;
    wire _944;
    wire [2:0] _976;
    wire [2:0] _940;
    wire [2:0] _937;
    wire [2:0] _934;
    wire _6906;
    wire [2:0] _6908;
    wire _6905;
    wire [2:0] _6909;
    wire [2:0] _513;
    reg [2:0] f_tage1;
    wire _929;
    wire _930;
    wire _924;
    wire _931;
    wire _932;
    wire [2:0] _935;
    wire _921;
    wire _922;
    wire _920;
    wire _923;
    wire [2:0] _938;
    wire _917;
    wire _916;
    wire _918;
    wire _919;
    wire [2:0] _941;
    wire _913;
    wire _914;
    wire [2:0] _942;
    wire _911;
    wire [2:0] _943;
    wire _977;
    wire [2:0] _978;
    wire [2:0] _905;
    wire [2:0] _902;
    wire [2:0] _899;
    wire _6911;
    wire [2:0] _6913;
    wire _6910;
    wire [2:0] _6914;
    wire [2:0] _514;
    reg [2:0] f_tage2;
    wire _894;
    wire _895;
    wire _889;
    wire _896;
    wire _897;
    wire [2:0] _900;
    wire _886;
    wire _887;
    wire _885;
    wire _888;
    wire [2:0] _903;
    wire _882;
    wire _881;
    wire _883;
    wire _884;
    wire [2:0] _906;
    wire _878;
    wire _879;
    wire [2:0] _907;
    wire _876;
    wire [2:0] _908;
    wire [2:0] _872;
    wire [2:0] _869;
    wire [2:0] _866;
    wire _6916;
    wire [2:0] _6918;
    wire _6915;
    wire [2:0] _6919;
    wire [2:0] _515;
    reg [2:0] f_tage3;
    wire _861;
    wire _862;
    wire _856;
    wire _863;
    wire _864;
    wire [2:0] _867;
    wire _853;
    wire _854;
    wire _852;
    wire _855;
    wire [2:0] _870;
    wire _849;
    wire _848;
    wire _850;
    wire _851;
    wire [2:0] _873;
    wire _845;
    wire _846;
    wire [2:0] _874;
    wire _843;
    wire [2:0] _875;
    wire _909;
    wire [2:0] _910;
    wire _979;
    wire [2:0] _980;
    wire [2:0] _835;
    wire [2:0] _832;
    wire [2:0] _829;
    wire _6921;
    wire [2:0] _6923;
    wire _6920;
    wire [2:0] _6924;
    wire [2:0] _516;
    reg [2:0] f_tage4;
    wire _824;
    wire _825;
    wire _819;
    wire _826;
    wire _827;
    wire [2:0] _830;
    wire _816;
    wire _817;
    wire _815;
    wire _818;
    wire [2:0] _833;
    wire _812;
    wire _811;
    wire _813;
    wire _814;
    wire [2:0] _836;
    wire _808;
    wire _809;
    wire [2:0] _837;
    wire _806;
    wire [2:0] _838;
    wire [2:0] _802;
    wire [2:0] _799;
    wire [2:0] _796;
    wire _6926;
    wire [2:0] _6928;
    wire _6925;
    wire [2:0] _6929;
    wire [2:0] _517;
    reg [2:0] f_tage5;
    wire _791;
    wire _792;
    wire _786;
    wire _793;
    wire _794;
    wire [2:0] _797;
    wire _783;
    wire _784;
    wire _782;
    wire _785;
    wire [2:0] _800;
    wire _779;
    wire _778;
    wire _780;
    wire _781;
    wire [2:0] _803;
    wire _775;
    wire _776;
    wire [2:0] _804;
    wire _773;
    wire [2:0] _805;
    wire _839;
    wire [2:0] _840;
    wire [2:0] _767;
    wire [2:0] _764;
    wire [2:0] _761;
    wire _6931;
    wire [2:0] _6933;
    wire _6930;
    wire [2:0] _6934;
    wire [2:0] _518;
    reg [2:0] f_tage6;
    wire _756;
    wire _757;
    wire _751;
    wire _758;
    wire _759;
    wire [2:0] _762;
    wire _748;
    wire _749;
    wire _747;
    wire _750;
    wire [2:0] _765;
    wire _744;
    wire _743;
    wire _745;
    wire _746;
    wire [2:0] _768;
    wire _740;
    wire _741;
    wire [2:0] _769;
    wire _738;
    wire [2:0] _770;
    wire [2:0] _734;
    wire [2:0] _731;
    wire [2:0] _728;
    wire _6936;
    wire [2:0] _6938;
    wire _6935;
    wire [2:0] _6939;
    wire [2:0] _519;
    reg [2:0] f_tage7;
    wire _711;
    wire _712;
    wire _706;
    wire _713;
    wire _726;
    wire [2:0] _729;
    wire _703;
    wire _704;
    wire _702;
    wire _705;
    wire [2:0] _732;
    wire _699;
    wire _698;
    wire _700;
    wire _701;
    wire [2:0] _735;
    wire _685;
    wire _686;
    wire [2:0] _736;
    wire [7:0] _681;
    wire [127:0] _521;
    wire _6942;
    wire [127:0] _6943;
    wire _6940;
    wire [127:0] _6944;
    wire [127:0] _522;
    reg [127:0] _620;
    wire [7:0] _680;
    wire _678;
    wire _679;
    wire [7:0] _682;
    wire _683;
    wire [2:0] _737;
    wire _771;
    wire [2:0] _772;
    wire _841;
    wire [2:0] _842;
    wire _981;
    wire [2:0] _982;
    reg [2:0] f_adjage0;
    reg [2:0] _6883;
    wire [2:0] _6885;
    wire [15:0] _6970;
    wire _6966;
    wire [15:0] _6967;
    wire [15:0] _6963;
    wire _6959;
    wire _6960;
    wire [8:0] _723;
    wire _724;
    wire [5:0] _721;
    wire [5:0] _720;
    wire _722;
    wire [8:0] _6945;
    wire [8:0] _6946;
    wire [8:0] _6948;
    wire [8:0] _523;
    reg [8:0] _716;
    wire [2:0] _717;
    wire _719;
    reg f_tick;
    wire _6961;
    wire [15:0] _6964;
    wire [2:0] _6950;
    wire [2:0] _6951;
    wire [2:0] _6953;
    wire [2:0] _524;
    reg [2:0] f_ent_rst;
    wire _6956;
    wire [1:0] _693;
    wire _695;
    wire _696;
    wire _690;
    wire _526;
    wire _688;
    wire _691;
    wire f_pre_fix;
    wire _6957;
    wire [15:0] _6968;
    wire _6954;
    wire _6955;
    wire [15:0] _6971;
    wire [15:0] _6973;
    wire [15:0] _527;
    reg [15:0] _655;
    wire [1:0] _1245;
    reg [15:0] _1246;
    wire _1248;
    wire _1330;
    wire [1:0] _638;
    wire [3:0] _639;
    wire [7:0] _640;
    wire [111:0] _1213;
    wire [7:0] f_chgmask3;
    wire [111:0] _1207;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6979;
    wire [7:0] _6980;
    wire [7:0] _6981;
    wire [7:0] f_watch;
    wire [7:0] _6976;
    wire [7:0] _6977;
    wire [7:0] _6982;
    wire _529;
    wire _6974;
    wire [7:0] _6983;
    reg [7:0] _6986;
    wire [7:0] f_kept;
    wire [7:0] _641;
    reg [7:0] _580;
    wire [7:0] f_chg_now;
    wire _6988;
    wire [7:0] _6990;
    wire _6987;
    wire [7:0] _6991;
    wire [7:0] _6993;
    wire [7:0] _531;
    reg [7:0] f_changed;
    wire [7:0] _637;
    wire [7:0] f_changed_all;
    wire [7:0] _1239;
    wire _1241;
    wire _1242;
    wire [7:0] f_chgmask1;
    wire _1238;
    wire _1243;
    wire [7:0] _1232;
    wire [7:0] _1230;
    wire vdd;
    wire _533;
    wire _535;
    wire [7:0] _537;
    reg [7:0] _574;
    reg [7:0] f_pins_s;
    wire [7:0] _1231;
    wire [7:0] _1233;
    wire _1235;
    wire [111:0] _1201;
    wire f_valid1;
    wire _1236;
    wire _1244;
    wire _1331;
    wire _1341;
    wire _1380;
    wire _1381;
    wire _1385;
    wire f_fire1;
    wire [1:0] _1548;
    wire [1:0] f_winner;
    reg [2:0] _6861;
    wire [2:0] f_a_rst;
    wire _6994;
    wire _3068;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6995;
    wire [15:0] _7011;
    wire [15:0] _7013;
    wire [15:0] _538;
    reg [15:0] f_clk0;
    wire [1:0] _3320;
    reg [15:0] _3321;
    wire [15:0] _3319;
    wire _3322;
    wire [63:0] _692;
    wire _3317;
    wire _3315;
    wire _3316;
    wire _3318;
    wire _3323;
    wire _3328;
    wire _3336;
    wire f_viol_now;
    wire [2:0] _7019;
    wire [2:0] _7022;
    wire _7015;
    wire [2:0] _7023;
    wire _7014;
    wire [2:0] _7026;
    wire [2:0] _7028;
    wire [2:0] _539;
    reg [2:0] f_beat;
    wire _7031;
    wire [127:0] _7032;
    wire _7029;
    wire [127:0] _7033;
    wire [127:0] _540;
    reg [127:0] _611;
    wire [511:0] f_rec;
    wire [111:0] _622;
    wire f_valid0;
    wire _630;
    wire _648;
    wire _1012;
    wire _1139;
    wire _1186;
    wire f_in_eval;
    wire _1187;
    wire _1196;
    wire f_fire0;
    wire _1638;
    wire _1639;
    wire _1749;
    wire [1:0] _7052;
    wire _7037;
    wire [1:0] _7039;
    wire _7035;
    wire [1:0] _7053;
    wire _7034;
    wire [1:0] _7056;
    wire _542;
    wire [1:0] _7058;
    wire [1:0] _7060;
    wire [1:0] _543;
    reg [1:0] _562;
    wire _564;
    wire _545;
    wire _4622;
    wire _4624;
    wire _7062;
    wire _7072;
    wire _546;
    reg f_sweeping;
    wire _7085;
    wire _547;
    reg f_image_valid;
    wire _549;
    wire _2770;
    wire _2776;
    wire f_start_ok;
    wire [7:0] _7118;
    wire [7:0] _550;
    reg [7:0] f_pout;
    wire _3157;
    wire [23:0] _552;
    wire [2:0] _3153;
    reg _3164;
    wire [7:0] _554;
    wire _3152;
    wire _3174;
    wire [7:0] _3259;
    wire [7:0] _7120;
    assign _602 = 24'b000000000000000000000000;
    assign _605 = f_tr_first ? _602 : f_tr_gap;
    assign _606 = _600 ? _605 : _603;
    assign _1 = _606;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _603 <= _602;
        else
            _603 <= _1;
    end
    assign _1811 = { _603,
                     _580 };
    assign _1805 = _122[11:0];
    assign _1802 = _1795 < _1792;
    assign _1803 = _1777 & _1802;
    assign _1804 = _1803 ? _1792 : _1795;
    assign _1806 = _1804 < _1805;
    assign _1807 = _1806 ? _1805 : _1804;
    assign _1808 = _1788 ? _1804 : _1807;
    assign _1794 = 12'b000000000000;
    assign _1631 = 12'b111111111111;
    assign _1628 = _1626[11:0];
    assign _1625 = 13'b0000000000000;
    assign _1622 = 10'b0000000000;
    assign _1623 = { _1622,
                     _1619 };
    assign _1624 = _1615 - _1623;
    assign _1618 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1598 = f_adjage0;
        1:
            _1598 = f_adjage1;
        2:
            _1598 = f_adjage2;
        default:
            _1598 = f_adjage3;
        endcase
    end
    assign _2 = _1598;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1619 <= _1618;
        else
            _1619 <= _2;
    end
    assign _1620 = { _1622,
                     _1619 };
    assign _1605 = 13'b1111111111111;
    assign _1604 = _1602[12:0];
    assign _1599 = 16'b0001111111111111;
    assign _1603 = _1599 < _1602;
    assign _1606 = _1603 ? _1605 : _1604;
    assign _3 = _1606;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1615 <= _1625;
        else
            _1615 <= _3;
    end
    assign _1621 = _1615 < _1620;
    assign _1626 = _1621 ? _1625 : _1624;
    assign _1612 = 13'b0111111111111;
    assign _1627 = _1612 < _1626;
    assign _1630 = _1627 ? _1631 : _1628;
    assign _1610 = 1'b0;
    assign _1607 = 16'b1111111111111111;
    assign _1608 = _1602 == _1607;
    assign _4 = _1608;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1611 <= _1610;
        else
            _1611 <= _4;
    end
    assign _1632 = _1611 ? _1631 : _1630;
    assign _5 = _1632;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1795 <= _1794;
        else
            _1795 <= _5;
    end
    assign _1635 = _1602[11:0];
    always @* begin
        case (f_winner)
        0:
            _1601 = _649;
        1:
            _1601 = _1245;
        2:
            _1601 = _1402;
        default:
            _1601 = _1600;
        endcase
    end
    always @* begin
        case (_1601)
        0:
            _1602 = f_clk0;
        1:
            _1602 = _655;
        2:
            _1602 = _658;
        default:
            _1602 = _658;
        endcase
    end
    assign _1633 = 16'b0000111111111111;
    assign _1634 = _1633 < _1602;
    assign _1637 = _1634 ? _1631 : _1635;
    assign _6 = _1637;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1792 <= _1794;
        else
            _1792 <= _6;
    end
    assign _1796 = _1792 < _1795;
    assign _1797 = _1777 & _1796;
    assign _1798 = _1797 ? _1792 : _1795;
    assign _1789 = _122[23:12];
    assign _1799 = _1789 < _1798;
    assign _1800 = _1799 ? _1789 : _1798;
    assign _1787 = 8'b00000000;
    assign _1788 = _1772 == _1787;
    assign _1801 = _1788 ? _1798 : _1800;
    assign _1785 = 8'b11111111;
    assign _1784 = _1782[7:0];
    assign _1779 = 2'b10;
    assign _1778 = 2'b01;
    assign _1764 = _1760 == _1763;
    assign _1756 = _1752 & _1755;
    assign _1765 = _1756 & _1764;
    assign _7 = _1765;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1777 <= _1610;
        else
            _1777 <= _7;
    end
    assign _1780 = _1777 ? _1779 : _1778;
    assign _1774 = 7'b0000000;
    assign _1781 = { _1774,
                     _1780 };
    assign _1772 = _122[31:24];
    assign _1773 = { gnd,
                     _1772 };
    assign _1782 = _1773 + _1781;
    assign _1783 = _1782[8:8];
    assign _1786 = _1783 ? _1785 : _1784;
    assign _1809 = { _1786,
                     _1801,
                     _1808 };
    assign _9 = host_cov_wdata;
    assign _1810 = _1771 ? _1809 : _9;
    assign _1812 = f_tw_v ? _1811 : _1810;
    assign _1825 = _1771 | f_host_cov_we;
    assign _1826 = _1825 | f_tw_v;
    assign _1830 = ~ f_tw_v;
    assign _1823 = ~ f_sweeping;
    assign _1818 = ~ f_tw_v;
    assign _1816 = ~ _1755;
    assign _1814 = ~ _1771;
    assign _1813 = _82 & _564;
    assign _1815 = _1813 & _1814;
    assign _1817 = _1815 & _1816;
    assign _1819 = _1817 & _1818;
    assign f_host_cov_we = _1819 & _1823;
    assign _1828 = ~ f_host_cov_we;
    assign _1827 = ~ _1771;
    assign _1829 = _1827 & _1828;
    assign _1831 = _1829 & _1830;
    assign _13 = _1834;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1842 <= _1787;
        else
            _1842 <= _13;
    end
    assign _14 = _1763;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1838 <= _1787;
        else
            _1838 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1835 = _1755 ? _1763 : _16;
    assign _1839 = _1771 ? _1838 : _1835;
    assign _1843 = f_tw_v ? _1842 : _1839;
    assign _2043 = _2035 & _2033;
    assign _2042 = _2035 & _2031;
    assign _2041 = _2035 & _2029;
    assign _2040 = _2035 & _2027;
    assign _2039 = _2035 & _2024;
    assign _2038 = _2035 & _2021;
    assign _2037 = _2035 & _2017;
    assign _2035 = ~ _2008;
    assign _2036 = _2035 & _2013;
    assign _2033 = _2026 & _2023;
    assign _2034 = _2008 & _2033;
    assign _2031 = _2026 & _2020;
    assign _2032 = _2008 & _2031;
    assign _2029 = _2026 & _2016;
    assign _2030 = _2008 & _2029;
    assign _2026 = ~ _2009;
    assign _2027 = _2026 & _2012;
    assign _2028 = _2008 & _2027;
    assign _2023 = _2019 & _2015;
    assign _2024 = _2009 & _2023;
    assign _2025 = _2008 & _2024;
    assign _2019 = ~ _2010;
    assign _2020 = _2019 & _2011;
    assign _2021 = _2009 & _2020;
    assign _2022 = _2008 & _2021;
    assign _2015 = ~ _2011;
    assign _2016 = _2010 & _2015;
    assign _2017 = _2009 & _2016;
    assign _2018 = _2008 & _2017;
    assign _2011 = _2007[0:0];
    assign _2010 = _2007[1:1];
    assign _2012 = _2010 & _2011;
    assign _2009 = _2007[2:2];
    assign _2013 = _2009 & _2012;
    assign _2006 = _33[3:0];
    assign _2005 = _2004[3:0];
    assign _2007 = f_store_we ? _2006 : _2005;
    assign _2008 = _2007[3:3];
    assign _2014 = _2008 & _2013;
    assign _2044 = { _2014,
                     _2018,
                     _2022,
                     _2025,
                     _2028,
                     _2030,
                     _2032,
                     _2034,
                     _2036,
                     _2037,
                     _2038,
                     _2039,
                     _2040,
                     _2041,
                     _2042,
                     _2043 };
    assign _20 = host_rec_wdata;
    assign f_pkt_pd0 = g_byte;
    assign _2360 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2360;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_wd0 <= _1787;
        else
            f_pkt_wd0 <= _22;
    end
    assign f_pkt_pd1 = g_byte_0;
    assign _2670 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2670;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_wd1 <= _1787;
        else
            f_pkt_wd1 <= _24;
    end
    assign _2706 = f_tb_acc ? f_rx_sr : f_tb_w;
    assign _25 = _2706;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_w <= _1787;
        else
            f_tb_w <= _25;
    end
    assign _27 = host_pkt_wdata;
    assign _2719 = _2715 ? _27 : _2718;
    assign _28 = _2719;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2718 <= _1787;
        else
            _2718 <= _28;
    end
    assign _2720 = f_tb_wv ? f_tb_w : _2718;
    assign _2721 = f_pkt_g1 ? f_pkt_wd1 : _2720;
    assign _2722 = f_pkt_g0 ? f_pkt_wd0 : _2721;
    assign _2723 = f_store_we ? _20 : _2722;
    assign _2724 = { _2723,
                     _2723 };
    assign _2725 = { _2724,
                     _2724 };
    assign _2726 = { _2725,
                     _2725 };
    assign _2727 = { _2726,
                     _2726 };
    assign _2745 = f_store_we | _2744;
    assign _2743 = f_pkt_gh & _2742;
    assign _2729 = f_pkt_g1 & _1944;
    assign _2728 = f_pkt_g0 & _1898;
    assign _2730 = _2728 | _2729;
    assign _2731 = _2730 | f_tb_wr;
    assign _2744 = _2731 | _2743;
    assign _2753 = ~ _2744;
    assign _2747 = f_pkt_g0 | f_pkt_g1;
    assign _2751 = _2747 | f_tb_rd;
    assign _2752 = _2751 | f_pkt_gh;
    assign _2754 = _2752 & _2753;
    assign _2746 = f_fetch_rd | f_sweeping;
    assign _2755 = _2746 | _2754;
    assign _2764 = f_beat[1:0];
    assign _2765 = { _1759,
                     _2764 };
    assign _2762 = f_sw_cnt[11:4];
    assign _33 = host_rec_waddr;
    assign _2757 = _33[11:4];
    assign _2756 = _2004[11:4];
    assign _2758 = f_store_we ? _2757 : _2756;
    assign _2763 = f_sweeping ? _2762 : _2758;
    assign _2766 = f_fetch_rd ? _2765 : _2763;
    assign _2783 = 4'b0000;
    assign _2789 = 4'b0001;
    assign _2790 = _2784 + _2789;
    assign _2785 = 4'b1111;
    assign _2786 = _2784 == _2785;
    assign _2787 = ~ _2786;
    assign _2788 = f_tb_lost & _2787;
    assign _2791 = _2788 ? _2790 : _2784;
    assign _2793 = f_start_ok ? _2783 : _2791;
    assign _35 = _2793;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2784 <= _2783;
        else
            _2784 <= _35;
    end
    assign _2829 = 1'b1;
    assign _2780 = ~ f_tb_acc;
    assign f_tb_lost = _2688 & _2780;
    assign _2823 = ~ f_tb_ok;
    assign _2824 = f_tb_load & _2823;
    assign _2825 = _2824 | f_tb_lost;
    assign _2830 = _2825 ? _2829 : _2828;
    assign _2832 = f_start_ok ? _1610 : _2830;
    assign _37 = _2832;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2828 <= _1610;
        else
            _2828 <= _37;
    end
    assign _2837 = tr_full ? _2829 : _2835;
    assign _2838 = _600 ? _2837 : _2835;
    assign _2840 = f_start_ok ? _1610 : _2838;
    assign _39 = _2840;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2835 <= _1610;
        else
            _2835 <= _39;
    end
    assign _2844 = { _1928,
                     _1877 };
    assign _2871 = _2847 ? _2870 : _2850;
    assign _47 = _2871;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2850 <= _1787;
        else
            _2850 <= _47;
    end
    assign _2924 = 3'b001;
    assign _2925 = _2923 ? _2924 : _2896;
    assign _2894 = 3'b100;
    assign _2893 = 3'b010;
    assign _2895 = f_lane0_out ? _2894 : _2893;
    assign _2896 = _2889 ? _2895 : _2892;
    assign _2926 = _2248 ? _2925 : _2896;
    assign _2928 = _2294 ? _1618 : _2926;
    assign _2930 = _2874 ? _1618 : _2928;
    assign _50 = _2930;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2892 <= _1618;
        else
            _2892 <= _50;
    end
    assign _2991 = { _1091,
                     _1094,
                     _1097,
                     _1100,
                     gnd,
                     _2892 };
    assign _2984 = _2982 ? _2924 : _2955;
    assign _2954 = f_lane1_out ? _2894 : _2893;
    assign _2955 = _2948 ? _2954 : _2951;
    assign _2985 = _2558 ? _2984 : _2955;
    assign _2987 = _2604 ? _1618 : _2985;
    assign _2989 = _2933 ? _1618 : _2987;
    assign _51 = _2989;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2951 <= _1618;
        else
            _2951 <= _51;
    end
    assign _2990 = { _1105,
                     _1108,
                     _1124,
                     _1131,
                     gnd,
                     _2951 };
    assign _2992 = { _2990,
                     _2991 };
    assign _3020 = 8'b00000001;
    assign _3021 = _3015 + _3020;
    assign _3017 = _3015 == _1785;
    assign _3018 = ~ _3017;
    assign _3009 = ~ g_rx_push_0;
    assign _3006 = _2339 == _1618;
    assign _3007 = ~ _3006;
    assign _3003 = _1862 | _1091;
    assign _3000 = ~ _2302;
    assign _3001 = _2874 & _3000;
    assign _3002 = _3001 & _499;
    assign _3004 = _3002 & _3003;
    assign _3008 = _3004 & _3007;
    assign _3010 = _3008 & _3009;
    assign _2999 = _2995 & _2998;
    assign _3011 = _2999 | _3010;
    assign _3012 = _3011 | _105;
    assign _3019 = _3012 & _3018;
    assign _3022 = _3019 ? _3021 : _3015;
    assign _3024 = _58 ? _1787 : _3022;
    assign _53 = _3024;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3015 <= _1787;
        else
            _3015 <= _53;
    end
    assign _3060 = _3054 + _3020;
    assign _3056 = _3054 == _1785;
    assign _3057 = ~ _3056;
    assign _3048 = ~ g_rx_push;
    assign _3045 = _2649 == _1618;
    assign _3046 = ~ _3045;
    assign _3042 = _1913 | _1105;
    assign _3039 = ~ _2612;
    assign _3040 = _2933 & _3039;
    assign _3041 = _3040 & _414;
    assign _3043 = _3041 & _3042;
    assign _3047 = _3043 & _3046;
    assign _3049 = _3047 & _3048;
    assign _2998 = _503 ? _2997 : _1039;
    assign _3037 = _3034 & _2998;
    assign _3038 = _3036 | _3037;
    assign _3050 = _3038 | _3049;
    assign _3051 = _3050 | _104;
    assign _3058 = _3051 & _3057;
    assign _3061 = _3058 ? _3060 : _3054;
    assign _3063 = _58 ? _1787 : _3061;
    assign _54 = _3063;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3054 <= _1787;
        else
            _3054 <= _54;
    end
    assign _3112 = _3106 + _3020;
    assign _3108 = _3106 == _1785;
    assign _3109 = ~ _3108;
    assign _3102 = _3099 & _1039;
    assign _3103 = _3101 | _3102;
    assign _3110 = _3103 & _3109;
    assign _3113 = _3110 ? _3112 : _3106;
    assign _3115 = _58 ? _1787 : _3113;
    assign _55 = _3115;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3106 <= _1787;
        else
            _3106 <= _55;
    end
    assign _3127 = _3121 + _3020;
    assign _3123 = _3121 == _1785;
    assign _3124 = ~ _3123;
    assign _3125 = _3118 & _3124;
    assign _3128 = _3125 ? _3127 : _3121;
    assign _3130 = _58 ? _1787 : _3128;
    assign _56 = _3130;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3121 <= _1787;
        else
            _3121 <= _56;
    end
    assign _3147 = _3141 + _3020;
    assign _3143 = _3141 == _1785;
    assign _3144 = ~ _3143;
    assign _3138 = _3134 | _3137;
    assign _3145 = _3138 & _3144;
    assign _3148 = _3145 ? _3147 : _3141;
    assign _58 = host_drop_clear;
    assign _3150 = _58 ? _1787 : _3148;
    assign _59 = _3150;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3141 <= _1787;
        else
            _3141 <= _59;
    end
    assign _3151 = { _3141,
                     _3121,
                     _3106,
                     _3054,
                     _3015 };
    assign _3301 = f_poe == _1787;
    assign _3302 = ~ _3301;
    assign _3299 = _1142 == _1778;
    assign _3303 = _3299 & _3302;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3293 <= _1787;
        else
            _3293 <= _168;
    end
    assign _3284 = _168 & _61;
    assign _3285 = ~ _3284;
    assign _3286 = f_poe & _3285;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3289 <= _1787;
        else
            _3289 <= _3286;
    end
    assign _3276 = ~ _168;
    assign _61 = _3259;
    assign _3277 = _61 & _3276;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3280 <= _1787;
        else
            _3280 <= _3277;
    end
    assign _3290 = _3280 & _3289;
    assign _3294 = _3290 & _3293;
    assign _3296 = _3294 == _1787;
    assign _3297 = ~ _3296;
    assign _3273 = _2894 < f_beat;
    assign _3274 = f_in_fetch & _3273;
    assign _3270 = 2'b11;
    assign _3271 = _562 == _3270;
    assign _3275 = _3271 | _3274;
    assign _3267 = f_rx_used < f_rx_rc;
    assign _3265 = 6'b100000;
    assign _3266 = _3265 < f_rx_used;
    assign _3268 = _3266 | _3267;
    assign _3264 = _3265 < _505;
    assign _3269 = _3264 | _3268;
    assign f_trip_now = { _3269,
                          _3275,
                          _3297,
                          _3303 };
    assign _3305 = trip_r | f_trip_now;
    assign _3307 = _86 ? _2783 : _3305;
    assign _62 = _3307;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            trip_r <= _2783;
        else
            trip_r <= _62;
    end
    assign _3343 = 32'b00000000000000000000000000000000;
    assign _3519 = 32'b00000000010000000000000000000111;
    assign _3517 = _3513[31:31];
    assign _3520 = _3517 ? _3519 : _3343;
    assign _3509 = _3505[31:31];
    assign _3512 = _3509 ? _3519 : _3343;
    assign _3501 = _3497[31:31];
    assign _3504 = _3501 ? _3519 : _3343;
    assign _3493 = _3489[31:31];
    assign _3496 = _3493 ? _3519 : _3343;
    assign _3485 = _3481[31:31];
    assign _3488 = _3485 ? _3519 : _3343;
    assign _3477 = _3473[31:31];
    assign _3480 = _3477 ? _3519 : _3343;
    assign _3469 = _3465[31:31];
    assign _3472 = _3469 ? _3519 : _3343;
    assign _3461 = _3457[31:31];
    assign _3464 = _3461 ? _3519 : _3343;
    assign _3453 = _3449[31:31];
    assign _3456 = _3453 ? _3519 : _3343;
    assign _3445 = _3441[31:31];
    assign _3448 = _3445 ? _3519 : _3343;
    assign _3437 = _3433[31:31];
    assign _3440 = _3437 ? _3519 : _3343;
    assign _3429 = _3425[31:31];
    assign _3432 = _3429 ? _3519 : _3343;
    assign _3421 = _3417[31:31];
    assign _3424 = _3421 ? _3519 : _3343;
    assign _3413 = _3409[31:31];
    assign _3416 = _3413 ? _3519 : _3343;
    assign _3405 = _3401[31:31];
    assign _3408 = _3405 ? _3519 : _3343;
    assign _3397 = _3393[31:31];
    assign _3400 = _3397 ? _3519 : _3343;
    assign _3389 = _3385[31:31];
    assign _3392 = _3389 ? _3519 : _3343;
    assign _3381 = _3377[31:31];
    assign _3384 = _3381 ? _3519 : _3343;
    assign _3373 = _3369[31:31];
    assign _3376 = _3373 ? _3519 : _3343;
    assign _3365 = _3361[31:31];
    assign _3368 = _3365 ? _3519 : _3343;
    assign _3357 = _143[7:0];
    assign _3356 = _143[15:10];
    assign _3354 = { _3314,
                     _3314 };
    assign _3355 = _3353 & _3354;
    assign _3358 = { _3314,
                     _3340,
                     _3350,
                     _3355,
                     _3356,
                     _3357 };
    assign _3360 = { _3358,
                     _1794 };
    assign _3361 = _3344 ^ _3360;
    assign _3362 = _3361[30:0];
    assign _3364 = { _3362,
                     _1610 };
    assign _3369 = _3364 ^ _3368;
    assign _3370 = _3369[30:0];
    assign _3372 = { _3370,
                     _1610 };
    assign _3377 = _3372 ^ _3376;
    assign _3378 = _3377[30:0];
    assign _3380 = { _3378,
                     _1610 };
    assign _3385 = _3380 ^ _3384;
    assign _3386 = _3385[30:0];
    assign _3388 = { _3386,
                     _1610 };
    assign _3393 = _3388 ^ _3392;
    assign _3394 = _3393[30:0];
    assign _3396 = { _3394,
                     _1610 };
    assign _3401 = _3396 ^ _3400;
    assign _3402 = _3401[30:0];
    assign _3404 = { _3402,
                     _1610 };
    assign _3409 = _3404 ^ _3408;
    assign _3410 = _3409[30:0];
    assign _3412 = { _3410,
                     _1610 };
    assign _3417 = _3412 ^ _3416;
    assign _3418 = _3417[30:0];
    assign _3420 = { _3418,
                     _1610 };
    assign _3425 = _3420 ^ _3424;
    assign _3426 = _3425[30:0];
    assign _3428 = { _3426,
                     _1610 };
    assign _3433 = _3428 ^ _3432;
    assign _3434 = _3433[30:0];
    assign _3436 = { _3434,
                     _1610 };
    assign _3441 = _3436 ^ _3440;
    assign _3442 = _3441[30:0];
    assign _3444 = { _3442,
                     _1610 };
    assign _3449 = _3444 ^ _3448;
    assign _3450 = _3449[30:0];
    assign _3452 = { _3450,
                     _1610 };
    assign _3457 = _3452 ^ _3456;
    assign _3458 = _3457[30:0];
    assign _3460 = { _3458,
                     _1610 };
    assign _3465 = _3460 ^ _3464;
    assign _3466 = _3465[30:0];
    assign _3468 = { _3466,
                     _1610 };
    assign _3473 = _3468 ^ _3472;
    assign _3474 = _3473[30:0];
    assign _3476 = { _3474,
                     _1610 };
    assign _3481 = _3476 ^ _3480;
    assign _3482 = _3481[30:0];
    assign _3484 = { _3482,
                     _1610 };
    assign _3489 = _3484 ^ _3488;
    assign _3490 = _3489[30:0];
    assign _3492 = { _3490,
                     _1610 };
    assign _3497 = _3492 ^ _3496;
    assign _3498 = _3497[30:0];
    assign _3500 = { _3498,
                     _1610 };
    assign _3505 = _3500 ^ _3504;
    assign _3506 = _3505[30:0];
    assign _3508 = { _3506,
                     _1610 };
    assign _3513 = _3508 ^ _3512;
    assign _3514 = _3513[30:0];
    assign _3516 = { _3514,
                     _1610 };
    assign _3521 = _3516 ^ _3520;
    assign _3341 = _3314 | _3340;
    assign _3522 = _3341 ? _3521 : _3344;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3310 <= _1610;
        else
            _3310 <= f_start_ok;
    end
    assign _3311 = f_start_ok | _3310;
    assign _3524 = _3311 ? _3343 : _3522;
    assign _64 = _3524;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3344 <= _3343;
        else
            _3344 <= _64;
    end
    assign _3552 = _2633 & _3551;
    assign _3557 = _3552 & _3556;
    assign _3541 = _2323 & _3540;
    assign _3546 = _3541 & _3545;
    assign _3558 = _3546 | _3557;
    assign _3535 = _3534 & f_tx_empty;
    assign _3559 = _3535 | _3558;
    assign _3564 = _3559 ? _2829 : _3562;
    assign _3566 = _86 ? _1610 : _3564;
    assign _66 = _3566;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3562 <= _1610;
        else
            _3562 <= _66;
    end
    assign _3582 = _3534 & _3581;
    assign _3587 = _3582 ? _2829 : _3585;
    assign _3589 = _86 ? _1610 : _3587;
    assign _68 = _3589;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3585 <= _1610;
        else
            _3585 <= _68;
    end
    assign _3590 = { _1914,
                     _1863 };
    assign _3653 = _3649 ? _3641 : _3652;
    assign _3655 = _86 ? _1618 : _3653;
    assign _73 = _3655;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3652 <= _1618;
        else
            _3652 <= _73;
    end
    assign _3648 = ~ _3647;
    assign _3638 = _3594 ? _2924 : _2893;
    assign _3634 = 3'b011;
    assign _3635 = _3610 ? _3634 : _2894;
    assign _3639 = _3605 ? _3638 : _3635;
    assign _3630 = 3'b101;
    assign _3629 = 3'b110;
    assign _3631 = _3622 ? _3630 : _3629;
    assign _3628 = 3'b111;
    assign _3632 = _3624 ? _3631 : _3628;
    assign _3640 = _3618 ? _3639 : _3632;
    assign _3623 = _248 & _503;
    assign _3619 = _436 | _82;
    assign _3620 = _3619 | _80;
    assign _3621 = _3620 | _286;
    assign _3622 = f_sweeping & _3621;
    assign _3624 = _3622 | _3623;
    assign _3625 = _3624 | _2711;
    assign _3612 = _182 & _180;
    assign _3613 = ~ _3612;
    assign _3611 = f_image_valid & _2775;
    assign _3614 = _3611 & _3613;
    assign _3615 = ~ _3614;
    assign _3616 = _549 & _3615;
    assign _3608 = _76[1:1];
    assign _3609 = _3608 & _1914;
    assign _76 = host_lane_we;
    assign _3606 = _76[0:0];
    assign _3607 = _3606 & _1863;
    assign _3610 = _3607 | _3609;
    assign _3617 = _3610 | _3616;
    assign _77 = _600;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tw_v <= _1610;
        else
            f_tw_v <= _77;
    end
    assign _3602 = _82 | _80;
    assign _3603 = _3602 & f_tw_v;
    assign _78 = _1755;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1771 <= _1610;
        else
            _1771 <= _78;
    end
    assign _3599 = _1755 | _1771;
    assign _3598 = _82 & _564;
    assign _3600 = _3598 & _3599;
    assign _3596 = ~ _564;
    assign _80 = host_cov_re;
    assign _82 = host_cov_we;
    assign _3595 = _82 | _80;
    assign _3597 = _3595 & _3596;
    assign _3601 = _3597 | _3600;
    assign _3604 = _3601 | _3603;
    assign _3593 = ~ _564;
    assign _84 = host_tbl_we;
    assign _3591 = _436 | _431;
    assign _3592 = _3591 | _84;
    assign _3594 = _3592 & _3593;
    assign _3605 = _3594 | _3604;
    assign _3618 = _3605 | _3617;
    assign _3626 = _3618 | _3625;
    assign _3641 = _3626 ? _3640 : _1618;
    assign _3643 = _3641 == _1618;
    assign _3644 = ~ _3643;
    assign _3649 = _3644 & _3648;
    assign _3657 = _3649 ? _2829 : _3647;
    assign _86 = host_err_clear;
    assign _3659 = _86 ? _1610 : _3657;
    assign _87 = _3659;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3647 <= _1610;
        else
            _3647 <= _87;
    end
    assign _3136 = ~ _91;
    assign _3661 = _1834 + _3020;
    assign _3662 = _600 ? _3661 : _1834;
    assign _3664 = f_start_ok ? _1787 : _3662;
    assign _89 = _3664;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1834 <= _1787;
        else
            _1834 <= _89;
    end
    assign _3671 = _1834 == _1785;
    assign _3673 = _3671 ? _2829 : tr_full;
    assign _91 = host_trace_wrap;
    assign _598 = ~ tr_full;
    assign _599 = _598 | _91;
    assign _591 = 24'b111111111111111111111111;
    assign _3667 = 24'b000000000000000000000001;
    assign _3666 = f_tr_gap + _3667;
    assign _3668 = _594 ? _3667 : _3666;
    assign _3669 = _566 ? _3668 : f_tr_gap;
    assign _92 = _3669;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tr_gap <= _602;
        else
            f_tr_gap <= _92;
    end
    assign _592 = f_tr_gap == _591;
    assign _587 = f_tr_first | _586;
    assign _593 = _587 | _592;
    assign _594 = _566 & _593;
    assign _600 = _594 & _599;
    assign _3674 = _600 ? _3673 : tr_full;
    assign _3676 = f_start_ok ? _1610 : _3674;
    assign _93 = _3676;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            tr_full <= _1610;
        else
            tr_full <= _93;
    end
    assign _95 = host_trace_mask;
    assign _582 = f_chg_now & _95;
    assign _584 = _582 == _1787;
    assign _585 = ~ _584;
    assign _3678 = _566 ? _1610 : f_tr_first;
    assign _3680 = f_start_ok ? _2829 : _3678;
    assign _96 = _3680;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tr_first <= _1610;
        else
            f_tr_first <= _96;
    end
    assign _570 = ~ f_tr_first;
    assign _565 = ~ _564;
    assign _566 = f_tr_on & _565;
    assign _571 = _566 & _570;
    assign _586 = _571 & _585;
    assign _3135 = _586 & tr_full;
    assign _3137 = _3135 & _3136;
    assign _97 = _1760;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1763 <= _1787;
        else
            _1763 <= _97;
    end
    assign _1760 = { _1759,
                     f_winner };
    assign _3132 = _1760 == _1763;
    assign _3133 = ~ _3132;
    assign _3681 = ~ _1755;
    assign _3682 = _1752 & _3681;
    assign _98 = _3682;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1755 <= _1610;
        else
            _1755 <= _98;
    end
    assign _3683 = f_start_ok ? _182 : f_tr_on;
    assign _99 = _3683;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tr_on <= _1610;
        else
            f_tr_on <= _99;
    end
    assign _1751 = ~ f_tr_on;
    assign _1750 = _1749 & _180;
    assign _1752 = _1750 & _1751;
    assign _3131 = _1752 & _1755;
    assign _3134 = _3131 & _3133;
    assign _3684 = _3134 | _3137;
    assign _3689 = _3684 ? _2829 : _3687;
    assign _3691 = f_start_ok ? _1610 : _3689;
    assign _100 = _3691;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3687 <= _1610;
        else
            _3687 <= _100;
    end
    assign _3118 = _314 & _3117;
    assign _3696 = _3118 ? _2829 : _3694;
    assign _3698 = f_start_ok ? _1610 : _3696;
    assign _102 = _3698;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3694 <= _1610;
        else
            _3694 <= _102;
    end
    assign _3699 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3699;
    assign _104 = f_pkt_drop1;
    assign _3701 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3701;
    assign _105 = f_pkt_drop0;
    assign _3708 = _105 | _104;
    assign _3706 = _504 & _2997;
    assign _3100 = ~ _3099;
    assign _3093 = f_eng_wait & f_eng_push;
    assign _3101 = _3093 & _3100;
    assign _3035 = ~ _3034;
    assign _3031 = _3027 & _3030;
    assign _3036 = _3031 & _3035;
    assign _3703 = _3036 | _3101;
    assign _106 = _3703;
    assign _3704 = f_rx_push & _1039;
    assign _3705 = _3704 | _106;
    assign _3707 = _3705 | _3706;
    assign _3709 = _3707 | _3708;
    assign _3714 = _3709 ? _2829 : _3712;
    assign _3716 = f_start_ok ? _1610 : _3714;
    assign _107 = _3716;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3712 <= _1610;
        else
            _3712 <= _107;
    end
    assign _3720 = _692[61:61];
    assign _3721 = f_entry_now & _3720;
    assign _3726 = _3721 ? _2829 : _3724;
    assign _111 = host_irq_ack;
    assign _3728 = _111 ? _1610 : _3726;
    assign _3730 = f_start_ok ? _1610 : _3728;
    assign _112 = _3730;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3724 <= _1610;
        else
            _3724 <= _112;
    end
    assign _3736 = f_policy == _3270;
    assign _3738 = _3736 ? _2829 : _3719;
    assign _3734 = f_policy == _4269;
    assign _3740 = _3734 ? _2829 : _3738;
    assign _3741 = f_viol_now ? _3740 : _3719;
    assign _3742 = _1749 ? _3719 : _3741;
    assign _3732 = _562 == _1779;
    assign _3743 = _3732 ? _3742 : _3719;
    assign _3745 = f_start_ok ? _1610 : _3743;
    assign _113 = _3745;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3719 <= _1610;
        else
            _3719 <= _113;
    end
    assign _3760 = ~ _3759;
    assign _115 = host_tx_wm;
    assign _3753 = { gnd,
                     _115 };
    assign _3754 = _3753 < _505;
    assign _3755 = ~ _3754;
    assign _117 = host_tx_wm_en;
    assign _3756 = _117 & _3755;
    assign _3748 = 5'b00001;
    assign _3746 = 5'b00000;
    assign _119 = host_rx_wm;
    assign _3747 = _119 == _3746;
    assign _3749 = _3747 ? _3748 : _119;
    assign _3750 = { gnd,
                     _3749 };
    assign _3751 = f_rx_rc < _3750;
    assign _3752 = ~ _3751;
    assign _3757 = _3752 | _3756;
    assign _3761 = _3757 | _3760;
    assign _3762 = _3761 | _3719;
    assign _3763 = _3762 | _3724;
    assign _122 = ram_cov_rdata;
    assign _3764 = ~ f_sweeping;
    assign _3765 = _564 & _3764;
    assign _3767 = _3765 ? _122 : _3343;
    assign _4288 = _3772 == _3270;
    assign _4289 = _3769 & _4288;
    assign _4286 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4290 <= _4286;
        else
            if (_4289)
                _4290 <= _143;
    end
    assign _4282 = _3772 == _1779;
    assign _4283 = _3769 & _4282;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4284 <= _4286;
        else
            if (_4283)
                _4284 <= _143;
    end
    assign _4276 = _3772 == _1778;
    assign _4277 = _3769 & _4276;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4278 <= _4286;
        else
            if (_4277)
                _4278 <= _143;
    end
    assign _4269 = 2'b00;
    assign _3774 = _3772 + _1778;
    assign _3775 = _3769 ? _3774 : _3772;
    assign _125 = _3775;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3772 <= _4269;
        else
            _3772 <= _125;
    end
    assign _4270 = _3772 == _4269;
    assign _4271 = _3769 & _4270;
    assign _4243 = _4133 - _4238;
    assign _3783 = 29'b00000000000000000000000000000;
    assign _3785 = 29'b00000000000000000000000000001;
    assign _3786 = ts_hi_m1_n - _3785;
    assign _3779 = ts_reg[2:0];
    assign _3781 = _3779 == _3628;
    assign _3787 = _3781 ? _3786 : ts_hi_m1_n;
    assign _126 = _3787;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            ts_hi_m1_n <= _3783;
        else
            ts_hi_m1_n <= _126;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4240 = ts_reg[31:3];
    assign _3805 = _3792 + _2924;
    assign _3801 = _3792 == _3628;
    assign _3802 = ~ _3801;
    assign _3799 = _1190[0:0];
    assign _3803 = _3799 & _3802;
    assign _3806 = _3803 ? _3805 : _3792;
    assign _3796 = _1190[0:0];
    assign _3797 = ~ _3796;
    assign _3794 = f_changed[0:0];
    assign _3793 = f_chg_now[0:0];
    assign _3795 = _3793 & _3794;
    assign _3798 = _3795 & _3797;
    assign _3808 = _3798 ? _2924 : _3806;
    assign _3789 = _562 == _1778;
    assign _3809 = _3789 ? _3808 : _3792;
    assign _127 = _3809;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3792 <= _1618;
        else
            _3792 <= _127;
    end
    assign _4231 = _1190[0:0];
    assign _4233 = _4231 ? _3792 : _1618;
    assign _3826 = _3813 + _2924;
    assign _3822 = _3813 == _3628;
    assign _3823 = ~ _3822;
    assign _3820 = _1190[1:1];
    assign _3824 = _3820 & _3823;
    assign _3827 = _3824 ? _3826 : _3813;
    assign _3817 = _1190[1:1];
    assign _3818 = ~ _3817;
    assign _3815 = f_changed[1:1];
    assign _3814 = f_chg_now[1:1];
    assign _3816 = _3814 & _3815;
    assign _3819 = _3816 & _3818;
    assign _3829 = _3819 ? _2924 : _3827;
    assign _3810 = _562 == _1778;
    assign _3830 = _3810 ? _3829 : _3813;
    assign _128 = _3830;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3813 <= _1618;
        else
            _3813 <= _128;
    end
    assign _4228 = _1190[1:1];
    assign _4230 = _4228 ? _3813 : _1618;
    assign _4234 = _4190 ? _4233 : _4230;
    assign _3847 = _3834 + _2924;
    assign _3843 = _3834 == _3628;
    assign _3844 = ~ _3843;
    assign _3841 = _1190[2:2];
    assign _3845 = _3841 & _3844;
    assign _3848 = _3845 ? _3847 : _3834;
    assign _3838 = _1190[2:2];
    assign _3839 = ~ _3838;
    assign _3836 = f_changed[2:2];
    assign _3835 = f_chg_now[2:2];
    assign _3837 = _3835 & _3836;
    assign _3840 = _3837 & _3839;
    assign _3850 = _3840 ? _2924 : _3848;
    assign _3831 = _562 == _1778;
    assign _3851 = _3831 ? _3850 : _3834;
    assign _129 = _3851;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3834 <= _1618;
        else
            _3834 <= _129;
    end
    assign _4224 = _1190[2:2];
    assign _4226 = _4224 ? _3834 : _1618;
    assign _3868 = _3855 + _2924;
    assign _3864 = _3855 == _3628;
    assign _3865 = ~ _3864;
    assign _3862 = _1190[3:3];
    assign _3866 = _3862 & _3865;
    assign _3869 = _3866 ? _3868 : _3855;
    assign _3859 = _1190[3:3];
    assign _3860 = ~ _3859;
    assign _3857 = f_changed[3:3];
    assign _3856 = f_chg_now[3:3];
    assign _3858 = _3856 & _3857;
    assign _3861 = _3858 & _3860;
    assign _3871 = _3861 ? _2924 : _3869;
    assign _3852 = _562 == _1778;
    assign _3872 = _3852 ? _3871 : _3855;
    assign _130 = _3872;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3855 <= _1618;
        else
            _3855 <= _130;
    end
    assign _4221 = _1190[3:3];
    assign _4223 = _4221 ? _3855 : _1618;
    assign _4227 = _4193 ? _4226 : _4223;
    assign _4235 = _4192 ? _4234 : _4227;
    assign _3889 = _3876 + _2924;
    assign _3885 = _3876 == _3628;
    assign _3886 = ~ _3885;
    assign _3883 = _1190[4:4];
    assign _3887 = _3883 & _3886;
    assign _3890 = _3887 ? _3889 : _3876;
    assign _3880 = _1190[4:4];
    assign _3881 = ~ _3880;
    assign _3878 = f_changed[4:4];
    assign _3877 = f_chg_now[4:4];
    assign _3879 = _3877 & _3878;
    assign _3882 = _3879 & _3881;
    assign _3892 = _3882 ? _2924 : _3890;
    assign _3873 = _562 == _1778;
    assign _3893 = _3873 ? _3892 : _3876;
    assign _131 = _3893;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3876 <= _1618;
        else
            _3876 <= _131;
    end
    assign _4216 = _1190[4:4];
    assign _4218 = _4216 ? _3876 : _1618;
    assign _3910 = _3897 + _2924;
    assign _3906 = _3897 == _3628;
    assign _3907 = ~ _3906;
    assign _3904 = _1190[5:5];
    assign _3908 = _3904 & _3907;
    assign _3911 = _3908 ? _3910 : _3897;
    assign _3901 = _1190[5:5];
    assign _3902 = ~ _3901;
    assign _3899 = f_changed[5:5];
    assign _3898 = f_chg_now[5:5];
    assign _3900 = _3898 & _3899;
    assign _3903 = _3900 & _3902;
    assign _3913 = _3903 ? _2924 : _3911;
    assign _3894 = _562 == _1778;
    assign _3914 = _3894 ? _3913 : _3897;
    assign _132 = _3914;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3897 <= _1618;
        else
            _3897 <= _132;
    end
    assign _4213 = _1190[5:5];
    assign _4215 = _4213 ? _3897 : _1618;
    assign _4219 = _4197 ? _4218 : _4215;
    assign _3931 = _3918 + _2924;
    assign _3927 = _3918 == _3628;
    assign _3928 = ~ _3927;
    assign _3925 = _1190[6:6];
    assign _3929 = _3925 & _3928;
    assign _3932 = _3929 ? _3931 : _3918;
    assign _3922 = _1190[6:6];
    assign _3923 = ~ _3922;
    assign _3920 = f_changed[6:6];
    assign _3919 = f_chg_now[6:6];
    assign _3921 = _3919 & _3920;
    assign _3924 = _3921 & _3923;
    assign _3934 = _3924 ? _2924 : _3932;
    assign _3915 = _562 == _1778;
    assign _3935 = _3915 ? _3934 : _3918;
    assign _133 = _3935;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3918 <= _1618;
        else
            _3918 <= _133;
    end
    assign _4209 = _1190[6:6];
    assign _4211 = _4209 ? _3918 : _1618;
    assign _3952 = _3939 + _2924;
    assign _3948 = _3939 == _3628;
    assign _3949 = ~ _3948;
    assign _3946 = _1190[7:7];
    assign _3950 = _3946 & _3949;
    assign _3953 = _3950 ? _3952 : _3939;
    assign _3943 = _1190[7:7];
    assign _3944 = ~ _3943;
    assign _3941 = f_changed[7:7];
    assign _3940 = f_chg_now[7:7];
    assign _3942 = _3940 & _3941;
    assign _3945 = _3942 & _3944;
    assign _3955 = _3945 ? _2924 : _3953;
    assign _3936 = _562 == _1778;
    assign _3956 = _3936 ? _3955 : _3939;
    assign _134 = _3956;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3939 <= _1618;
        else
            _3939 <= _134;
    end
    assign _4206 = _1190[7:7];
    assign _4208 = _4206 ? _3939 : _1618;
    assign _4212 = _4200 ? _4211 : _4208;
    assign _4220 = _4199 ? _4219 : _4212;
    assign _4236 = _4196 ? _4235 : _4220;
    assign _4201 = _1219[7:7];
    assign _4200 = _1219[6:6];
    assign _4202 = _4200 | _4201;
    assign _4198 = _1219[5:5];
    assign _4197 = _1219[4:4];
    assign _4199 = _4197 | _4198;
    assign _4203 = _4199 | _4202;
    assign _4194 = _1219[3:3];
    assign _4193 = _1219[2:2];
    assign _4195 = _4193 | _4194;
    assign _4191 = _1219[1:1];
    assign _4190 = _1219[0:0];
    assign _4192 = _4190 | _4191;
    assign _4196 = _4192 | _4195;
    assign _4204 = _4196 | _4203;
    assign _4237 = _4204 ? _4236 : _1618;
    assign _3974 = _3961 + _2924;
    assign _3970 = _3961 == _3628;
    assign _3971 = ~ _3970;
    assign _3968 = f_changed[0:0];
    assign _3972 = _3968 & _3971;
    assign _3975 = _3972 ? _3974 : _3961;
    assign _3965 = f_changed[0:0];
    assign _3966 = ~ _3965;
    assign _3964 = f_chg_now[0:0];
    assign _3967 = _3964 & _3966;
    assign _3977 = _3967 ? _2924 : _3975;
    assign _3958 = _562 == _1779;
    assign _3963 = _3958 ? _1618 : _3961;
    assign _3957 = _562 == _1778;
    assign _3978 = _3957 ? _3977 : _3963;
    assign _135 = _3978;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3961 <= _1618;
        else
            _3961 <= _135;
    end
    assign _4179 = f_watch[0:0];
    assign _4178 = f_changed[0:0];
    assign _4180 = _4178 & _4179;
    assign _4182 = _4180 ? _3961 : _1618;
    assign _3996 = _3983 + _2924;
    assign _3992 = _3983 == _3628;
    assign _3993 = ~ _3992;
    assign _3990 = f_changed[1:1];
    assign _3994 = _3990 & _3993;
    assign _3997 = _3994 ? _3996 : _3983;
    assign _3987 = f_changed[1:1];
    assign _3988 = ~ _3987;
    assign _3986 = f_chg_now[1:1];
    assign _3989 = _3986 & _3988;
    assign _3999 = _3989 ? _2924 : _3997;
    assign _3980 = _562 == _1779;
    assign _3985 = _3980 ? _1618 : _3983;
    assign _3979 = _562 == _1778;
    assign _4000 = _3979 ? _3999 : _3985;
    assign _136 = _4000;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3983 <= _1618;
        else
            _3983 <= _136;
    end
    assign _4174 = f_watch[1:1];
    assign _4173 = f_changed[1:1];
    assign _4175 = _4173 & _4174;
    assign _4177 = _4175 ? _3983 : _1618;
    assign _4183 = _4177 < _4182;
    assign _4184 = _4183 ? _4182 : _4177;
    assign _4018 = _4005 + _2924;
    assign _4014 = _4005 == _3628;
    assign _4015 = ~ _4014;
    assign _4012 = f_changed[2:2];
    assign _4016 = _4012 & _4015;
    assign _4019 = _4016 ? _4018 : _4005;
    assign _4009 = f_changed[2:2];
    assign _4010 = ~ _4009;
    assign _4008 = f_chg_now[2:2];
    assign _4011 = _4008 & _4010;
    assign _4021 = _4011 ? _2924 : _4019;
    assign _4002 = _562 == _1779;
    assign _4007 = _4002 ? _1618 : _4005;
    assign _4001 = _562 == _1778;
    assign _4022 = _4001 ? _4021 : _4007;
    assign _137 = _4022;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4005 <= _1618;
        else
            _4005 <= _137;
    end
    assign _4167 = f_watch[2:2];
    assign _4166 = f_changed[2:2];
    assign _4168 = _4166 & _4167;
    assign _4170 = _4168 ? _4005 : _1618;
    assign _4040 = _4027 + _2924;
    assign _4036 = _4027 == _3628;
    assign _4037 = ~ _4036;
    assign _4034 = f_changed[3:3];
    assign _4038 = _4034 & _4037;
    assign _4041 = _4038 ? _4040 : _4027;
    assign _4031 = f_changed[3:3];
    assign _4032 = ~ _4031;
    assign _4030 = f_chg_now[3:3];
    assign _4033 = _4030 & _4032;
    assign _4043 = _4033 ? _2924 : _4041;
    assign _4024 = _562 == _1779;
    assign _4029 = _4024 ? _1618 : _4027;
    assign _4023 = _562 == _1778;
    assign _4044 = _4023 ? _4043 : _4029;
    assign _138 = _4044;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4027 <= _1618;
        else
            _4027 <= _138;
    end
    assign _4162 = f_watch[3:3];
    assign _4161 = f_changed[3:3];
    assign _4163 = _4161 & _4162;
    assign _4165 = _4163 ? _4027 : _1618;
    assign _4171 = _4165 < _4170;
    assign _4172 = _4171 ? _4170 : _4165;
    assign _4185 = _4172 < _4184;
    assign _4186 = _4185 ? _4184 : _4172;
    assign _4062 = _4049 + _2924;
    assign _4058 = _4049 == _3628;
    assign _4059 = ~ _4058;
    assign _4056 = f_changed[4:4];
    assign _4060 = _4056 & _4059;
    assign _4063 = _4060 ? _4062 : _4049;
    assign _4053 = f_changed[4:4];
    assign _4054 = ~ _4053;
    assign _4052 = f_chg_now[4:4];
    assign _4055 = _4052 & _4054;
    assign _4065 = _4055 ? _2924 : _4063;
    assign _4046 = _562 == _1779;
    assign _4051 = _4046 ? _1618 : _4049;
    assign _4045 = _562 == _1778;
    assign _4066 = _4045 ? _4065 : _4051;
    assign _139 = _4066;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4049 <= _1618;
        else
            _4049 <= _139;
    end
    assign _4153 = f_watch[4:4];
    assign _4152 = f_changed[4:4];
    assign _4154 = _4152 & _4153;
    assign _4156 = _4154 ? _4049 : _1618;
    assign _4084 = _4071 + _2924;
    assign _4080 = _4071 == _3628;
    assign _4081 = ~ _4080;
    assign _4078 = f_changed[5:5];
    assign _4082 = _4078 & _4081;
    assign _4085 = _4082 ? _4084 : _4071;
    assign _4075 = f_changed[5:5];
    assign _4076 = ~ _4075;
    assign _4074 = f_chg_now[5:5];
    assign _4077 = _4074 & _4076;
    assign _4087 = _4077 ? _2924 : _4085;
    assign _4068 = _562 == _1779;
    assign _4073 = _4068 ? _1618 : _4071;
    assign _4067 = _562 == _1778;
    assign _4088 = _4067 ? _4087 : _4073;
    assign _140 = _4088;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4071 <= _1618;
        else
            _4071 <= _140;
    end
    assign _4148 = f_watch[5:5];
    assign _4147 = f_changed[5:5];
    assign _4149 = _4147 & _4148;
    assign _4151 = _4149 ? _4071 : _1618;
    assign _4157 = _4151 < _4156;
    assign _4158 = _4157 ? _4156 : _4151;
    assign _4106 = _4093 + _2924;
    assign _4102 = _4093 == _3628;
    assign _4103 = ~ _4102;
    assign _4100 = f_changed[6:6];
    assign _4104 = _4100 & _4103;
    assign _4107 = _4104 ? _4106 : _4093;
    assign _4097 = f_changed[6:6];
    assign _4098 = ~ _4097;
    assign _4096 = f_chg_now[6:6];
    assign _4099 = _4096 & _4098;
    assign _4109 = _4099 ? _2924 : _4107;
    assign _4090 = _562 == _1779;
    assign _4095 = _4090 ? _1618 : _4093;
    assign _4089 = _562 == _1778;
    assign _4110 = _4089 ? _4109 : _4095;
    assign _141 = _4110;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4093 <= _1618;
        else
            _4093 <= _141;
    end
    assign _4141 = f_watch[6:6];
    assign _4140 = f_changed[6:6];
    assign _4142 = _4140 & _4141;
    assign _4144 = _4142 ? _4093 : _1618;
    assign _4128 = _4115 + _2924;
    assign _4124 = _4115 == _3628;
    assign _4125 = ~ _4124;
    assign _4122 = f_changed[7:7];
    assign _4126 = _4122 & _4125;
    assign _4129 = _4126 ? _4128 : _4115;
    assign _4119 = f_changed[7:7];
    assign _4120 = ~ _4119;
    assign _4118 = f_chg_now[7:7];
    assign _4121 = _4118 & _4120;
    assign _4131 = _4121 ? _2924 : _4129;
    assign _4112 = _562 == _1779;
    assign _4117 = _4112 ? _1618 : _4115;
    assign _4111 = _562 == _1778;
    assign _4132 = _4111 ? _4131 : _4117;
    assign _142 = _4132;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4115 <= _1618;
        else
            _4115 <= _142;
    end
    assign _4136 = f_watch[7:7];
    assign _4135 = f_changed[7:7];
    assign _4137 = _4135 & _4136;
    assign _4139 = _4137 ? _4115 : _1618;
    assign _4145 = _4139 < _4144;
    assign _4146 = _4145 ? _4144 : _4139;
    assign _4159 = _4146 < _4158;
    assign _4160 = _4159 ? _4158 : _4146;
    assign _4187 = _4160 < _4186;
    assign _4188 = _4187 ? _4186 : _4160;
    assign _4189 = f_unexp_now ? _4188 : _1618;
    assign _4238 = f_amb_now ? _4237 : _4189;
    assign _4133 = ts_reg[2:0];
    assign _4239 = _4133 < _4238;
    assign _4242 = _4239 ? ts_hi_m1 : _4240;
    assign _4244 = { _4242,
                     _4243 };
    assign _4245 = { _4244,
                     _1759,
                     _3347,
                     f_pins_s };
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4248 <= _4286;
        else
            _4248 <= _4245;
    end
    assign _143 = _4248;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4272 <= _4286;
        else
            if (_4271)
                _4272 <= _143;
    end
    assign _4265 = _4263 + _1778;
    assign _4255 = _144 + _2924;
    assign _4253 = _144 - _2924;
    assign _4256 = _3769 ? _4255 : _4253;
    assign _3117 = _144 == _2894;
    assign _3768 = ~ _3117;
    assign _3769 = _314 & _3768;
    assign _4251 = _3769 ^ _4250;
    assign _4257 = _4251 ? _4256 : _144;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4260 <= _1618;
        else
            _4260 <= _4257;
    end
    assign _144 = _4260;
    assign _3759 = _144 == _1618;
    assign _4249 = ~ _3759;
    assign _146 = host_vlog_pop;
    assign _4250 = _146 & _4249;
    assign _4266 = _4250 ? _4265 : _4263;
    assign _147 = _4266;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4263 <= _4269;
        else
            _4263 <= _147;
    end
    always @* begin
        case (_4263)
        0:
            _4291 = _4272;
        1:
            _4291 = _4278;
        2:
            _4291 = _4284;
        default:
            _4291 = _4290;
        endcase
    end
    assign _4503 = 5'b11111;
    assign _4504 = _150 == _4503;
    assign _4505 = _4297 & _4504;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4506 <= _1787;
        else
            if (_4505)
                _4506 <= _318;
    end
    assign _4497 = 5'b11110;
    assign _4498 = _150 == _4497;
    assign _4499 = _4297 & _4498;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4500 <= _1787;
        else
            if (_4499)
                _4500 <= _318;
    end
    assign _4491 = 5'b11101;
    assign _4492 = _150 == _4491;
    assign _4493 = _4297 & _4492;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4494 <= _1787;
        else
            if (_4493)
                _4494 <= _318;
    end
    assign _4485 = 5'b11100;
    assign _4486 = _150 == _4485;
    assign _4487 = _4297 & _4486;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4488 <= _1787;
        else
            if (_4487)
                _4488 <= _318;
    end
    assign _4479 = 5'b11011;
    assign _4480 = _150 == _4479;
    assign _4481 = _4297 & _4480;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4482 <= _1787;
        else
            if (_4481)
                _4482 <= _318;
    end
    assign _4473 = 5'b11010;
    assign _4474 = _150 == _4473;
    assign _4475 = _4297 & _4474;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4476 <= _1787;
        else
            if (_4475)
                _4476 <= _318;
    end
    assign _4467 = 5'b11001;
    assign _4468 = _150 == _4467;
    assign _4469 = _4297 & _4468;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4470 <= _1787;
        else
            if (_4469)
                _4470 <= _318;
    end
    assign _4461 = 5'b11000;
    assign _4462 = _150 == _4461;
    assign _4463 = _4297 & _4462;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4464 <= _1787;
        else
            if (_4463)
                _4464 <= _318;
    end
    assign _4455 = 5'b10111;
    assign _4456 = _150 == _4455;
    assign _4457 = _4297 & _4456;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4458 <= _1787;
        else
            if (_4457)
                _4458 <= _318;
    end
    assign _4449 = 5'b10110;
    assign _4450 = _150 == _4449;
    assign _4451 = _4297 & _4450;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4452 <= _1787;
        else
            if (_4451)
                _4452 <= _318;
    end
    assign _4443 = 5'b10101;
    assign _4444 = _150 == _4443;
    assign _4445 = _4297 & _4444;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4446 <= _1787;
        else
            if (_4445)
                _4446 <= _318;
    end
    assign _4437 = 5'b10100;
    assign _4438 = _150 == _4437;
    assign _4439 = _4297 & _4438;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4440 <= _1787;
        else
            if (_4439)
                _4440 <= _318;
    end
    assign _4431 = 5'b10011;
    assign _4432 = _150 == _4431;
    assign _4433 = _4297 & _4432;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4434 <= _1787;
        else
            if (_4433)
                _4434 <= _318;
    end
    assign _4425 = 5'b10010;
    assign _4426 = _150 == _4425;
    assign _4427 = _4297 & _4426;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4428 <= _1787;
        else
            if (_4427)
                _4428 <= _318;
    end
    assign _4419 = 5'b10001;
    assign _4420 = _150 == _4419;
    assign _4421 = _4297 & _4420;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4422 <= _1787;
        else
            if (_4421)
                _4422 <= _318;
    end
    assign _4413 = 5'b10000;
    assign _4414 = _150 == _4413;
    assign _4415 = _4297 & _4414;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4416 <= _1787;
        else
            if (_4415)
                _4416 <= _318;
    end
    assign _4407 = 5'b01111;
    assign _4408 = _150 == _4407;
    assign _4409 = _4297 & _4408;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4410 <= _1787;
        else
            if (_4409)
                _4410 <= _318;
    end
    assign _4401 = 5'b01110;
    assign _4402 = _150 == _4401;
    assign _4403 = _4297 & _4402;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4404 <= _1787;
        else
            if (_4403)
                _4404 <= _318;
    end
    assign _4395 = 5'b01101;
    assign _4396 = _150 == _4395;
    assign _4397 = _4297 & _4396;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4398 <= _1787;
        else
            if (_4397)
                _4398 <= _318;
    end
    assign _4389 = 5'b01100;
    assign _4390 = _150 == _4389;
    assign _4391 = _4297 & _4390;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4392 <= _1787;
        else
            if (_4391)
                _4392 <= _318;
    end
    assign _4383 = 5'b01011;
    assign _4384 = _150 == _4383;
    assign _4385 = _4297 & _4384;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4386 <= _1787;
        else
            if (_4385)
                _4386 <= _318;
    end
    assign _4377 = 5'b01010;
    assign _4378 = _150 == _4377;
    assign _4379 = _4297 & _4378;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4380 <= _1787;
        else
            if (_4379)
                _4380 <= _318;
    end
    assign _4371 = 5'b01001;
    assign _4372 = _150 == _4371;
    assign _4373 = _4297 & _4372;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4374 <= _1787;
        else
            if (_4373)
                _4374 <= _318;
    end
    assign _4365 = 5'b01000;
    assign _4366 = _150 == _4365;
    assign _4367 = _4297 & _4366;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4368 <= _1787;
        else
            if (_4367)
                _4368 <= _318;
    end
    assign _4359 = 5'b00111;
    assign _4360 = _150 == _4359;
    assign _4361 = _4297 & _4360;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4362 <= _1787;
        else
            if (_4361)
                _4362 <= _318;
    end
    assign _4353 = 5'b00110;
    assign _4354 = _150 == _4353;
    assign _4355 = _4297 & _4354;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4356 <= _1787;
        else
            if (_4355)
                _4356 <= _318;
    end
    assign _4347 = 5'b00101;
    assign _4348 = _150 == _4347;
    assign _4349 = _4297 & _4348;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4350 <= _1787;
        else
            if (_4349)
                _4350 <= _318;
    end
    assign _4341 = 5'b00100;
    assign _4342 = _150 == _4341;
    assign _4343 = _4297 & _4342;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4344 <= _1787;
        else
            if (_4343)
                _4344 <= _318;
    end
    assign _4335 = 5'b00011;
    assign _4336 = _150 == _4335;
    assign _4337 = _4297 & _4336;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4338 <= _1787;
        else
            if (_4337)
                _4338 <= _318;
    end
    assign _4329 = 5'b00010;
    assign _4330 = _150 == _4329;
    assign _4331 = _4297 & _4330;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4332 <= _1787;
        else
            if (_4331)
                _4332 <= _318;
    end
    assign _4324 = _150 == _3748;
    assign _4325 = _4297 & _4324;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4326 <= _1787;
        else
            if (_4325)
                _4326 <= _318;
    end
    assign _4304 = f_rx_rc[4:0];
    assign _4305 = _4303 + _4304;
    assign _4299 = _150 + _3748;
    assign _4300 = _4297 ? _4299 : _150;
    assign _4306 = _315 ? _4305 : _4300;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4309 <= _3746;
        else
            _4309 <= _4306;
    end
    assign _150 = _4309;
    assign _4318 = _150 == _3746;
    assign _4319 = _4297 & _4318;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4320 <= _1787;
        else
            if (_4319)
                _4320 <= _318;
    end
    assign _4313 = _4303 + _3748;
    assign _4314 = _4311 ? _4313 : _4303;
    assign _151 = _4314;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4303 <= _3746;
        else
            _4303 <= _151;
    end
    always @* begin
        case (_4303)
        0:
            _4507 = _4320;
        1:
            _4507 = _4326;
        2:
            _4507 = _4332;
        3:
            _4507 = _4338;
        4:
            _4507 = _4344;
        5:
            _4507 = _4350;
        6:
            _4507 = _4356;
        7:
            _4507 = _4362;
        8:
            _4507 = _4368;
        9:
            _4507 = _4374;
        10:
            _4507 = _4380;
        11:
            _4507 = _4386;
        12:
            _4507 = _4392;
        13:
            _4507 = _4398;
        14:
            _4507 = _4404;
        15:
            _4507 = _4410;
        16:
            _4507 = _4416;
        17:
            _4507 = _4422;
        18:
            _4507 = _4428;
        19:
            _4507 = _4434;
        20:
            _4507 = _4440;
        21:
            _4507 = _4446;
        22:
            _4507 = _4452;
        23:
            _4507 = _4458;
        24:
            _4507 = _4464;
        25:
            _4507 = _4470;
        26:
            _4507 = _4476;
        27:
            _4507 = _4482;
        28:
            _4507 = _4488;
        29:
            _4507 = _4494;
        30:
            _4507 = _4500;
        default:
            _4507 = _4506;
        endcase
    end
    assign _4508 = 32'b00000000000000000000000000000001;
    assign _4509 = ts_reg + _4508;
    assign _155 = _4509;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            ts_reg <= _3343;
        else
            ts_reg <= _155;
    end
    assign _3345 = { _3328,
                     f_unexp_now };
    assign _3347 = f_amb_now ? _4269 : _3345;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3350 <= _4269;
        else
            _3350 <= _3347;
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3340 <= _1610;
        else
            _3340 <= f_viol_now;
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3353 <= _4269;
        else
            _3353 <= f_winner;
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3314 <= _1610;
        else
            _3314 <= _1749;
    end
    assign _4510 = _692[60:60];
    assign _4511 = f_in_eval & _4510;
    assign _4512 = ~ _564;
    assign _4575 = _168 & _3259;
    assign _4576 = ~ _4575;
    assign _4531 = _692[23:16];
    assign _4529 = _1213[86:79];
    assign _4528 = _1207[86:79];
    assign _4527 = _1201[86:79];
    assign _4526 = _622[86:79];
    always @* begin
        case (f_winner)
        0:
            _4530 = _4526;
        1:
            _4530 = _4527;
        2:
            _4530 = _4528;
        default:
            _4530 = _4529;
        endcase
    end
    assign _4532 = f_entry_now ? _4531 : _4530;
    assign _4533 = _4532 & f_a_mask;
    assign _4524 = ~ f_a_mask;
    assign _4525 = f_poe & _4524;
    assign _4534 = _4525 | _4533;
    assign _4569 = _4534 | _4568;
    assign _4570 = _4516 ? _4569 : f_poe;
    assign _4572 = _542 ? _1787 : _4570;
    assign _4574 = f_start_ok ? _1787 : _4572;
    assign _165 = _4574;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_poe <= _1787;
        else
            f_poe <= _165;
    end
    assign _4577 = f_poe & _4576;
    assign _168 = host_open_drain;
    assign _7119 = ~ _168;
    always @* begin
        case (_3248)
        0:
            _3257 = f_lane0_ck;
        1:
            _3257 = f_lane1_ck;
        default:
            _3257 = _3249;
        endcase
    end
    assign _3255 = f_lane1_out & _3249;
    assign _3254 = ~ f_lane1_out;
    assign _3252 = ~ f_lane0_out;
    assign _3253 = _3252 & _3249;
    assign _3251 = f_lane0_out & _3249;
    assign _3250 = ~ f_lane0_out;
    assign _3249 = f_pout[0:0];
    assign _3248 = _552[2:0];
    always @* begin
        case (_3248)
        0:
            _3256 = _3249;
        1:
            _3256 = f_lane0_out;
        2:
            _3256 = _3250;
        3:
            _3256 = _3251;
        4:
            _3256 = _3253;
        5:
            _3256 = f_lane1_out;
        6:
            _3256 = _3254;
        default:
            _3256 = _3255;
        endcase
    end
    assign _3247 = _554[0:0];
    assign _3258 = _3247 ? _3257 : _3256;
    always @* begin
        case (_3236)
        0:
            _3245 = f_lane0_ck;
        1:
            _3245 = f_lane1_ck;
        default:
            _3245 = _3237;
        endcase
    end
    assign _3243 = f_lane1_out & _3237;
    assign _3242 = ~ f_lane1_out;
    assign _3240 = ~ f_lane0_out;
    assign _3241 = _3240 & _3237;
    assign _3239 = f_lane0_out & _3237;
    assign _3238 = ~ f_lane0_out;
    assign _3237 = f_pout[1:1];
    assign _3236 = _552[5:3];
    always @* begin
        case (_3236)
        0:
            _3244 = _3237;
        1:
            _3244 = f_lane0_out;
        2:
            _3244 = _3238;
        3:
            _3244 = _3239;
        4:
            _3244 = _3241;
        5:
            _3244 = f_lane1_out;
        6:
            _3244 = _3242;
        default:
            _3244 = _3243;
        endcase
    end
    assign _3235 = _554[1:1];
    assign _3246 = _3235 ? _3245 : _3244;
    always @* begin
        case (_3224)
        0:
            _3233 = f_lane0_ck;
        1:
            _3233 = f_lane1_ck;
        default:
            _3233 = _3225;
        endcase
    end
    assign _3231 = f_lane1_out & _3225;
    assign _3230 = ~ f_lane1_out;
    assign _3228 = ~ f_lane0_out;
    assign _3229 = _3228 & _3225;
    assign _3227 = f_lane0_out & _3225;
    assign _3226 = ~ f_lane0_out;
    assign _3225 = f_pout[2:2];
    assign _3224 = _552[8:6];
    always @* begin
        case (_3224)
        0:
            _3232 = _3225;
        1:
            _3232 = f_lane0_out;
        2:
            _3232 = _3226;
        3:
            _3232 = _3227;
        4:
            _3232 = _3229;
        5:
            _3232 = f_lane1_out;
        6:
            _3232 = _3230;
        default:
            _3232 = _3231;
        endcase
    end
    assign _3223 = _554[2:2];
    assign _3234 = _3223 ? _3233 : _3232;
    always @* begin
        case (_3212)
        0:
            _3221 = f_lane0_ck;
        1:
            _3221 = f_lane1_ck;
        default:
            _3221 = _3213;
        endcase
    end
    assign _3219 = f_lane1_out & _3213;
    assign _3218 = ~ f_lane1_out;
    assign _3216 = ~ f_lane0_out;
    assign _3217 = _3216 & _3213;
    assign _3215 = f_lane0_out & _3213;
    assign _3214 = ~ f_lane0_out;
    assign _3213 = f_pout[3:3];
    assign _3212 = _552[11:9];
    always @* begin
        case (_3212)
        0:
            _3220 = _3213;
        1:
            _3220 = f_lane0_out;
        2:
            _3220 = _3214;
        3:
            _3220 = _3215;
        4:
            _3220 = _3217;
        5:
            _3220 = f_lane1_out;
        6:
            _3220 = _3218;
        default:
            _3220 = _3219;
        endcase
    end
    assign _3211 = _554[3:3];
    assign _3222 = _3211 ? _3221 : _3220;
    always @* begin
        case (_3200)
        0:
            _3209 = f_lane0_ck;
        1:
            _3209 = f_lane1_ck;
        default:
            _3209 = _3201;
        endcase
    end
    assign _3207 = f_lane1_out & _3201;
    assign _3206 = ~ f_lane1_out;
    assign _3204 = ~ f_lane0_out;
    assign _3205 = _3204 & _3201;
    assign _3203 = f_lane0_out & _3201;
    assign _3202 = ~ f_lane0_out;
    assign _3201 = f_pout[4:4];
    assign _3200 = _552[14:12];
    always @* begin
        case (_3200)
        0:
            _3208 = _3201;
        1:
            _3208 = f_lane0_out;
        2:
            _3208 = _3202;
        3:
            _3208 = _3203;
        4:
            _3208 = _3205;
        5:
            _3208 = f_lane1_out;
        6:
            _3208 = _3206;
        default:
            _3208 = _3207;
        endcase
    end
    assign _3199 = _554[4:4];
    assign _3210 = _3199 ? _3209 : _3208;
    always @* begin
        case (_3188)
        0:
            _3197 = f_lane0_ck;
        1:
            _3197 = f_lane1_ck;
        default:
            _3197 = _3189;
        endcase
    end
    assign _3195 = f_lane1_out & _3189;
    assign _3194 = ~ f_lane1_out;
    assign _3192 = ~ f_lane0_out;
    assign _3193 = _3192 & _3189;
    assign _3191 = f_lane0_out & _3189;
    assign _3190 = ~ f_lane0_out;
    assign _3189 = f_pout[5:5];
    assign _3188 = _552[17:15];
    always @* begin
        case (_3188)
        0:
            _3196 = _3189;
        1:
            _3196 = f_lane0_out;
        2:
            _3196 = _3190;
        3:
            _3196 = _3191;
        4:
            _3196 = _3193;
        5:
            _3196 = f_lane1_out;
        6:
            _3196 = _3194;
        default:
            _3196 = _3195;
        endcase
    end
    assign _3187 = _554[5:5];
    assign _3198 = _3187 ? _3197 : _3196;
    always @* begin
        case (_3176)
        0:
            _3185 = f_lane0_ck;
        1:
            _3185 = f_lane1_ck;
        default:
            _3185 = _3177;
        endcase
    end
    assign _3183 = f_lane1_out & _3177;
    assign _3182 = ~ f_lane1_out;
    assign _3180 = ~ f_lane0_out;
    assign _3181 = _3180 & _3177;
    assign _3179 = f_lane0_out & _3177;
    assign _3178 = ~ f_lane0_out;
    assign _3177 = f_pout[6:6];
    assign _3176 = _552[20:18];
    always @* begin
        case (_3176)
        0:
            _3184 = _3177;
        1:
            _3184 = f_lane0_out;
        2:
            _3184 = _3178;
        3:
            _3184 = _3179;
        4:
            _3184 = _3181;
        5:
            _3184 = f_lane1_out;
        6:
            _3184 = _3182;
        default:
            _3184 = _3183;
        endcase
    end
    assign _3175 = _554[6:6];
    assign _3186 = _3175 ? _3185 : _3184;
    assign _4596 = _2641 & _170;
    assign _170 = host_lane1_cpha;
    assign _4594 = ~ _170;
    assign _4595 = f_strobe1 ? _4594 : _3171;
    assign _4597 = _4585 ? _4596 : _4595;
    assign _4599 = _4580 ? _1610 : _4597;
    assign _171 = _4599;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3171 <= _1610;
        else
            _3171 <= _171;
    end
    assign _173 = host_lane1_cpol;
    assign f_lane1_ck = _173 ^ _3171;
    assign _4618 = _2331 & _175;
    assign _175 = host_lane0_cpha;
    assign _4616 = ~ _175;
    assign _4617 = f_strobe0 ? _4616 : _3167;
    assign _4619 = _4607 ? _4618 : _4617;
    assign _4621 = _4602 ? _1610 : _4619;
    assign _176 = _4621;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3167 <= _1610;
        else
            _3167 <= _176;
    end
    assign _178 = host_lane0_cpol;
    assign f_lane0_ck = _178 ^ _3167;
    always @* begin
        case (_3153)
        0:
            _3173 = f_lane0_ck;
        1:
            _3173 = f_lane1_ck;
        default:
            _3173 = _3157;
        endcase
    end
    assign _3163 = f_lane1_out & _3157;
    assign _3162 = ~ f_lane1_out;
    assign _3160 = ~ f_lane0_out;
    assign _3161 = _3160 & _3157;
    assign _3159 = f_lane0_out & _3157;
    assign _3158 = ~ f_lane0_out;
    assign _7110 = _7109[3:0];
    assign _7112 = { _7110,
                     _2783 };
    assign _7106 = _7105[5:0];
    assign _7108 = { _7106,
                     _4269 };
    assign _7102 = f_tx_sr[6:0];
    assign _7104 = { _7102,
                     _1610 };
    assign _7101 = f_w_tx_pin[0:0];
    assign _7105 = _7101 ? _7104 : f_tx_sr;
    assign _7100 = f_w_tx_pin[1:1];
    assign _7109 = _7100 ? _7108 : _7105;
    assign _7099 = f_w_tx_pin[2:2];
    assign _7113 = _7099 ? _7112 : _7109;
    assign _7114 = _7113 & _4568;
    assign _4564 = _4563[3:0];
    assign _4566 = { _4564,
                     _2783 };
    assign _4560 = _4559[5:0];
    assign _4562 = { _4560,
                     _4269 };
    assign _4556 = _4555[6:0];
    assign _4558 = { _4556,
                     _1610 };
    assign _4553 = 8'b00001111;
    assign _4552 = 8'b00000011;
    always @* begin
        case (_4550)
        0:
            _4555 = _3020;
        1:
            _4555 = _4552;
        2:
            _4555 = _4553;
        default:
            _4555 = _1785;
        endcase
    end
    assign _4545 = f_w_tx_pin[0:0];
    assign _4559 = _4545 ? _4558 : _4555;
    assign _4544 = f_w_tx_pin[1:1];
    assign _4563 = _4544 ? _4562 : _4559;
    assign _4543 = f_w_tx_pin[2:2];
    assign _4567 = _4543 ? _4566 : _4563;
    assign _4535 = ~ f_entry_now;
    assign f_a_tx_en = _4535 & _2802;
    assign _4568 = f_a_tx_en ? _4567 : _1787;
    assign _7097 = ~ _4568;
    assign _7093 = _692[15:8];
    assign _7091 = _1213[78:71];
    assign _7090 = _1207[78:71];
    assign _7089 = _1201[78:71];
    assign _7088 = _622[78:71];
    always @* begin
        case (f_winner)
        0:
            _7092 = _7088;
        1:
            _7092 = _7089;
        2:
            _7092 = _7090;
        default:
            _7092 = _7091;
        endcase
    end
    assign _7094 = f_entry_now ? _7093 : _7092;
    assign _7095 = _7094 & f_a_mask;
    assign _4522 = _692[7:0];
    assign _4520 = _1213[70:63];
    assign _4519 = _1207[70:63];
    assign _4518 = _1201[70:63];
    assign _4517 = _622[70:63];
    always @* begin
        case (f_winner)
        0:
            _4521 = _4517;
        1:
            _4521 = _4518;
        2:
            _4521 = _4519;
        default:
            _4521 = _4520;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4522 : _4521;
    assign _7086 = ~ f_a_mask;
    assign _7087 = f_pout & _7086;
    assign _7096 = _7087 | _7095;
    assign _7098 = _7096 & _7097;
    assign _7115 = _7098 | _7114;
    assign _4514 = _1142 == _4269;
    assign f_drive = _4514 | _1144;
    assign _4516 = f_act_en & f_drive;
    assign _7116 = _4516 ? _7115 : f_pout;
    assign _180 = host_cover_en;
    assign _182 = host_trace_en;
    assign _2777 = _182 & _180;
    assign _2778 = ~ _2777;
    assign _2773 = { gnd,
                     _192 };
    assign _2774 = _2773 < _1887;
    assign _2771 = { gnd,
                     _190 };
    assign _2772 = _2771 < _1887;
    assign _2775 = _2772 & _2774;
    assign _184 = host_crc_expect;
    assign _7079 = 32'b11111111111111111111111111111111;
    assign _4733 = 32'b11101101101110001000001100100000;
    assign _4731 = _4725[31:1];
    assign _4732 = { _1610,
                     _4731 };
    assign _4734 = _4732 ^ _4733;
    assign _4728 = _4725[31:1];
    assign _4729 = { _1610,
                     _4728 };
    assign _4721 = _4715[31:1];
    assign _4722 = { _1610,
                     _4721 };
    assign _4724 = _4722 ^ _4733;
    assign _4718 = _4715[31:1];
    assign _4719 = { _1610,
                     _4718 };
    assign _4711 = _4705[31:1];
    assign _4712 = { _1610,
                     _4711 };
    assign _4714 = _4712 ^ _4733;
    assign _4708 = _4705[31:1];
    assign _4709 = { _1610,
                     _4708 };
    assign _4701 = _4695[31:1];
    assign _4702 = { _1610,
                     _4701 };
    assign _4704 = _4702 ^ _4733;
    assign _4698 = _4695[31:1];
    assign _4699 = { _1610,
                     _4698 };
    assign _4691 = _4685[31:1];
    assign _4692 = { _1610,
                     _4691 };
    assign _4694 = _4692 ^ _4733;
    assign _4688 = _4685[31:1];
    assign _4689 = { _1610,
                     _4688 };
    assign _4681 = _4675[31:1];
    assign _4682 = { _1610,
                     _4681 };
    assign _4684 = _4682 ^ _4733;
    assign _4678 = _4675[31:1];
    assign _4679 = { _1610,
                     _4678 };
    assign _4671 = _4665[31:1];
    assign _4672 = { _1610,
                     _4671 };
    assign _4674 = _4672 ^ _4733;
    assign _4668 = _4665[31:1];
    assign _4669 = { _1610,
                     _4668 };
    assign _4661 = _4655[31:1];
    assign _4662 = { _1610,
                     _4661 };
    assign _4664 = _4662 ^ _4733;
    assign _4658 = _4655[31:1];
    assign _4659 = { _1610,
                     _4658 };
    assign _4652 = _521[127:120];
    assign _4651 = _521[119:112];
    assign _4650 = _521[111:104];
    assign _4649 = _521[103:96];
    assign _4648 = _521[95:88];
    assign _4647 = _521[87:80];
    assign _4646 = _521[79:72];
    assign _4645 = _521[71:64];
    assign _4644 = _521[63:56];
    assign _4643 = _521[55:48];
    assign _4642 = _521[47:40];
    assign _4641 = _521[39:32];
    assign _4640 = _521[31:24];
    assign _4639 = _521[23:16];
    assign _4638 = _521[15:8];
    assign _4637 = _521[7:0];
    assign _4634 = f_sw_cnt[3:0];
    assign _4636 = _4634 - _2789;
    always @* begin
        case (_4636)
        0:
            _4653 = _4637;
        1:
            _4653 = _4638;
        2:
            _4653 = _4639;
        3:
            _4653 = _4640;
        4:
            _4653 = _4641;
        5:
            _4653 = _4642;
        6:
            _4653 = _4643;
        7:
            _4653 = _4644;
        8:
            _4653 = _4645;
        9:
            _4653 = _4646;
        10:
            _4653 = _4647;
        11:
            _4653 = _4648;
        12:
            _4653 = _4649;
        13:
            _4653 = _4650;
        14:
            _4653 = _4651;
        default:
            _4653 = _4652;
        endcase
    end
    assign _4654 = { _602,
                     _4653 };
    assign _4631 = f_sw_cnt == _1625;
    assign _4632 = ~ _4631;
    assign _4736 = _4632 ? _4735 : _4629;
    assign _4629 = _4624 ? _7079 : _4627;
    assign _4737 = f_sweeping ? _4736 : _4629;
    assign _185 = _4737;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4627 <= _7079;
        else
            _4627 <= _185;
    end
    assign _4655 = _4627 ^ _4654;
    assign _4656 = _4655[0:0];
    assign _4665 = _4656 ? _4664 : _4659;
    assign _4666 = _4665[0:0];
    assign _4675 = _4666 ? _4674 : _4669;
    assign _4676 = _4675[0:0];
    assign _4685 = _4676 ? _4684 : _4679;
    assign _4686 = _4685[0:0];
    assign _4695 = _4686 ? _4694 : _4689;
    assign _4696 = _4695[0:0];
    assign _4705 = _4696 ? _4704 : _4699;
    assign _4706 = _4705[0:0];
    assign _4715 = _4706 ? _4714 : _4709;
    assign _4716 = _4715[0:0];
    assign _4725 = _4716 ? _4724 : _4719;
    assign _4726 = _4725[0:0];
    assign _4735 = _4726 ? _4734 : _4729;
    assign _7080 = _4735 ^ _7079;
    assign f_sw_match = _7080 == _184;
    assign _7082 = f_sw_last ? f_sw_match : _7078;
    assign _7084 = _7066 ? _1610 : _7082;
    assign _7073 = f_store_we | _188;
    assign _7074 = _7073 | f_spec_we;
    assign _7076 = _7074 ? _1610 : f_image_valid;
    assign _7078 = _4624 ? _1610 : _7076;
    assign _4740 = 13'b0000000000001;
    assign _4741 = f_sw_cnt + _4740;
    assign _4739 = _4624 ? _1625 : f_sw_cnt;
    assign _4742 = f_sweeping ? _4741 : _4739;
    assign _186 = _4742;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_sw_cnt <= _1625;
        else
            f_sw_cnt <= _186;
    end
    assign f_sw_last = f_sw_cnt == _1889;
    assign _7069 = f_sw_last ? _1610 : _7062;
    assign _188 = host_crc_expect_we;
    assign _7063 = _549 | _436;
    assign _7064 = _7063 | _188;
    assign _7065 = _7064 | f_spec_we;
    assign _7066 = f_sweeping & _7065;
    assign _7071 = _7066 ? _1610 : _7069;
    assign _4623 = ~ f_sweeping;
    assign _7055 = f_entry_now ? _1779 : _562;
    assign _7051 = _4758 ? _1778 : _562;
    assign _7042 = f_policy == _3270;
    assign _7044 = _7042 ? _4269 : _562;
    assign _7041 = f_policy == _1779;
    assign _7046 = _7041 ? _1778 : _7044;
    assign _7040 = f_policy == _4269;
    assign _7048 = _7040 ? _4269 : _7046;
    assign _7049 = f_viol_now ? _7048 : _562;
    assign _1744 = f_chgmask3 & f_multi_eff;
    assign _1746 = _1744 == _1787;
    assign _1737 = _1692 == _1607;
    assign _1732 = 16'b0000000000000000;
    assign _1733 = _1692 == _1732;
    assign _1734 = _1733 & _1714;
    assign _1731 = _1658 == _1688;
    assign _1735 = _1731 | _1734;
    assign _1738 = _1657 ? _1737 : _1735;
    assign _1728 = _1171[3:0];
    assign _1730 = _1728 == _2783;
    assign _1739 = _1730 | _1738;
    assign _1726 = _1692 == _1607;
    assign _1722 = _1692 == _1732;
    assign _1723 = _1722 & _1714;
    assign _1720 = _1658 == _1688;
    assign _1724 = _1720 | _1723;
    assign _1727 = _1657 ? _1726 : _1724;
    assign _1718 = _1674 == _1607;
    assign _1713 = { _1625,
                     f_adjage3 };
    assign _1714 = _1655 < _1713;
    assign _1711 = _1674 == _1732;
    assign _1715 = _1711 & _1714;
    assign _1709 = _1658 == _1671;
    assign _1716 = _1709 | _1715;
    assign _1719 = _1657 ? _1718 : _1716;
    assign _1708 = _1213[104:103];
    always @* begin
        case (_1708)
        0:
            _1740 = vdd;
        1:
            _1740 = _1719;
        2:
            _1740 = _1727;
        default:
            _1740 = _1739;
        endcase
    end
    assign _1707 = ~ _1144;
    assign _1741 = _1707 | _1740;
    assign _1700 = _1213[62:62];
    assign _1699 = _1697 == _2783;
    assign _1701 = _1699 & _1700;
    assign _1702 = _1701 & f_tx_last;
    assign _1703 = ~ _1702;
    assign _1697 = _1213[61:58];
    always @* begin
        case (_1697)
        0:
            _1704 = _1703;
        1:
            _1704 = _1027;
        2:
            _1704 = _1031;
        3:
            _1704 = _1035;
        4:
            _1704 = f_tx_empty;
        5:
            _1704 = _1039;
        6:
            _1704 = f_flag6;
        7:
            _1704 = f_match_a;
        8:
            _1704 = _1091;
        9:
            _1704 = _1094;
        10:
            _1704 = _1097;
        11:
            _1704 = _1100;
        12:
            _1704 = _1105;
        13:
            _1704 = f_flag13;
        14:
            _1704 = _1128;
        default:
            _1704 = f_flag15;
        endcase
    end
    assign _1705 = _1704 ^ _1700;
    assign _1692 = _1213[57:42];
    assign _1694 = _1692 == _1607;
    assign _1687 = 17'b00000000000000000;
    assign _1682 = _521[73:58];
    assign _1681 = _611[73:58];
    assign _1679 = f_beat == _2894;
    assign _1680 = f_in_fetch & _1679;
    assign _1683 = _1680 ? _1682 : _1681;
    assign _1684 = { gnd,
                     _1683 };
    assign _1685 = _1684 + _1667;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1688 <= _1687;
        else
            _1688 <= _1685;
    end
    assign _1689 = _1688 < _1658;
    assign _1690 = ~ _1689;
    assign _1674 = _1213[41:26];
    assign _1676 = _1674 == _1732;
    assign _1666 = 14'b00000000000000;
    assign _1667 = { _1666,
                     _1594 };
    assign _1663 = _521[57:42];
    assign _1662 = _611[57:42];
    assign _1660 = f_beat == _2894;
    assign _1661 = f_in_fetch & _1660;
    assign _1664 = _1661 ? _1663 : _1662;
    assign _1665 = { gnd,
                     _1664 };
    assign _1668 = _1665 + _1667;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1671 <= _1687;
        else
            _1671 <= _1668;
    end
    assign _1658 = { gnd,
                     _1655 };
    assign _1672 = _1658 < _1671;
    assign _1673 = ~ _1672;
    assign _1677 = _1673 | _1676;
    assign _1691 = _1677 & _1690;
    assign _1600 = _1213[25:24];
    always @* begin
        case (_1600)
        0:
            _1655 = f_clk0;
        1:
            _1655 = _655;
        2:
            _1655 = _658;
        default:
            _1655 = _658;
        endcase
    end
    assign _1657 = _1655 == _1607;
    assign _1695 = _1657 ? _1694 : _1691;
    assign _1649 = f_changed_all & f_chgmask3;
    assign _1651 = _1649 == _1787;
    assign _1652 = ~ _1651;
    assign _1648 = f_chgmask3 == _1787;
    assign _1653 = _1648 | _1652;
    assign _1642 = _1213[7:0];
    assign _1640 = _1213[15:8];
    assign _1641 = f_pins_s ^ _1640;
    assign _1643 = _1641 & _1642;
    assign _1645 = _1643 == _1787;
    assign _1646 = f_valid3 & _1645;
    assign _1654 = _1646 & _1653;
    assign _1696 = _1654 & _1695;
    assign _1706 = _1696 & _1705;
    assign _1742 = _1706 & _1741;
    assign _1743 = f_in_eval & _1742;
    assign _1747 = _1743 & _1746;
    assign f_fire3 = _1747 & _1228;
    assign _1193 = f_chgmask0 & f_multi_eff;
    assign _1195 = _1193 == _1787;
    assign _1181 = _1008 == _1607;
    assign _1177 = _1008 == _1732;
    assign _1178 = _1177 & _1155;
    assign _1175 = _663 == _1004;
    assign _1179 = _1175 | _1178;
    assign _1182 = _661 ? _1181 : _1179;
    assign _1172 = _1171[3:0];
    assign _1174 = _1172 == _2783;
    assign _1183 = _1174 | _1182;
    assign _1167 = _1008 == _1607;
    assign _1163 = _1008 == _1732;
    assign _1164 = _1163 & _1155;
    assign _1161 = _663 == _1004;
    assign _1165 = _1161 | _1164;
    assign _1168 = _661 ? _1167 : _1165;
    assign _1159 = _990 == _1607;
    assign _1154 = { _1625,
                     f_adjage0 };
    assign _1155 = _659 < _1154;
    assign _1149 = _990 == _1732;
    assign _1156 = _1149 & _1155;
    assign _1147 = _663 == _987;
    assign _1157 = _1147 | _1156;
    assign _1160 = _661 ? _1159 : _1157;
    assign _1146 = _622[104:103];
    always @* begin
        case (_1146)
        0:
            _1184 = vdd;
        1:
            _1184 = _1160;
        2:
            _1184 = _1168;
        default:
            _1184 = _1183;
        endcase
    end
    assign _1145 = ~ _1144;
    assign _1185 = _1145 | _1184;
    assign _1016 = _622[62:62];
    assign _1015 = _1013 == _2783;
    assign _1017 = _1015 & _1016;
    assign _1021 = _1017 & f_tx_last;
    assign _1022 = ~ _1021;
    assign _1013 = _622[61:58];
    always @* begin
        case (_1013)
        0:
            _1137 = _1022;
        1:
            _1137 = _1027;
        2:
            _1137 = _1031;
        3:
            _1137 = _1035;
        4:
            _1137 = f_tx_empty;
        5:
            _1137 = _1039;
        6:
            _1137 = f_flag6;
        7:
            _1137 = f_match_a;
        8:
            _1137 = _1091;
        9:
            _1137 = _1094;
        10:
            _1137 = _1097;
        11:
            _1137 = _1100;
        12:
            _1137 = _1105;
        13:
            _1137 = f_flag13;
        14:
            _1137 = _1128;
        default:
            _1137 = f_flag15;
        endcase
    end
    assign _1138 = _1137 ^ _1016;
    assign _1008 = _622[57:42];
    assign _1010 = _1008 == _1607;
    assign _998 = _521[121:106];
    assign _997 = _620[121:106];
    assign _995 = f_beat == _2924;
    assign _996 = f_in_fetch & _995;
    assign _999 = _996 ? _998 : _997;
    assign _1000 = { gnd,
                     _999 };
    assign _1001 = _1000 + _983;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1004 <= _1687;
        else
            _1004 <= _1001;
    end
    assign _1005 = _1004 < _663;
    assign _1006 = ~ _1005;
    assign _990 = _622[41:26];
    assign _992 = _990 == _1732;
    assign _983 = { _1666,
                    _982 };
    assign _673 = _521[105:90];
    assign _672 = _620[105:90];
    assign _670 = f_beat == _2924;
    assign _671 = f_in_fetch & _670;
    assign _674 = _671 ? _673 : _672;
    assign _675 = { gnd,
                    _674 };
    assign _984 = _675 + _983;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _987 <= _1687;
        else
            _987 <= _984;
    end
    assign _663 = { gnd,
                    _659 };
    assign _988 = _663 < _987;
    assign _989 = ~ _988;
    assign _993 = _989 | _992;
    assign _1007 = _993 & _1006;
    assign _649 = _622[25:24];
    always @* begin
        case (_649)
        0:
            _659 = f_clk0;
        1:
            _659 = _655;
        2:
            _659 = _658;
        default:
            _659 = _658;
        endcase
    end
    assign _661 = _659 == _1607;
    assign _1011 = _661 ? _1010 : _1007;
    assign _643 = f_changed_all & f_chgmask0;
    assign _645 = _643 == _1787;
    assign _646 = ~ _645;
    assign _633 = f_chgmask0 == _1787;
    assign _647 = _633 | _646;
    assign _626 = _622[7:0];
    assign _624 = _622[15:8];
    assign _625 = f_pins_s ^ _624;
    assign _627 = _625 & _626;
    assign _629 = _627 == _1787;
    assign _610 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _7025 = f_beat + _2924;
    assign _1758 = 6'b000000;
    assign _190 = host_start_loc;
    assign _4759 = _4758 ? _4756 : _1759;
    assign _192 = host_recover_loc;
    assign _4746 = f_start_ok ? _192 : _4745;
    assign _193 = _4746;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4745 <= _1758;
        else
            _4745 <= _193;
    end
    assign _4749 = f_policy == _1779;
    assign _4750 = _4749 ? _4745 : _1759;
    assign _4751 = f_viol_now ? _4750 : _1759;
    assign _4760 = _1749 ? _4759 : _4751;
    assign _4747 = _562 == _1779;
    assign _4761 = _4747 ? _4760 : _1759;
    assign _4762 = f_start_ok ? _190 : _4761;
    assign _194 = _4762;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1759 <= _1758;
        else
            _1759 <= _194;
    end
    assign _4755 = _1213[110:105];
    assign _4754 = _1207[110:105];
    assign _4753 = _1201[110:105];
    assign _4752 = _622[110:105];
    always @* begin
        case (f_winner)
        0:
            _4756 = _4752;
        1:
            _4756 = _4753;
        2:
            _4756 = _4754;
        default:
            _4756 = _4755;
        endcase
    end
    assign _4757 = _4756 == _1759;
    assign _4758 = ~ _4757;
    assign _7021 = _4758 ? _1618 : f_beat;
    assign _7016 = f_policy == _1779;
    assign _7018 = _7016 ? _1618 : f_beat;
    assign _3331 = f_changed_all & f_watch;
    assign _3333 = _3331 == _1787;
    assign _3334 = ~ _3333;
    assign _3329 = ~ _1749;
    assign _3330 = f_in_eval & _3329;
    assign f_unexp_now = _3330 & _3334;
    assign _4766 = ~ f_amb_now;
    assign _4767 = _3328 & _4766;
    assign _4769 = _4767 ? _2829 : _4765;
    assign _4770 = _1749 ? _4765 : _4769;
    assign _4765 = f_act_en ? _1610 : _3326;
    assign _4763 = _562 == _1779;
    assign _4771 = _4763 ? _4770 : _4765;
    assign _195 = _4771;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3326 <= _1610;
        else
            _3326 <= _195;
    end
    assign _3327 = ~ _3326;
    assign _7010 = { _1625,
                     _6885 };
    assign _7006 = f_pre_fix & f_tick;
    assign _7005 = 15'b000000000000000;
    assign _7007 = { _7005,
                     _7006 };
    assign _7002 = 16'b0000000000000001;
    assign _7003 = f_clk0 + _7002;
    assign _6999 = f_clk0 == _1607;
    assign _7000 = ~ _6999;
    assign _7001 = f_tick & _7000;
    assign _7004 = _7001 ? _7003 : f_clk0;
    assign _6996 = f_ent_rst[0:0];
    assign _6997 = f_pre_fix & _6996;
    assign _7008 = _6997 ? _7007 : _7004;
    assign _6862 = _692[26:24];
    assign _6860 = _1213[93:91];
    assign _6859 = _1207[93:91];
    assign _6858 = _1201[93:91];
    assign _6857 = _622[93:91];
    assign _1539 = f_chgmask2 & f_multi_eff;
    assign _1541 = _1539 == _1787;
    assign _1532 = _1484 == _1607;
    assign _1528 = _1484 == _1732;
    assign _1529 = _1528 & _1509;
    assign _1526 = _1406 == _1480;
    assign _1530 = _1526 | _1529;
    assign _1533 = _1405 ? _1532 : _1530;
    assign _1523 = _1171[3:0];
    assign _1525 = _1523 == _2783;
    assign _1534 = _1525 | _1533;
    assign _1521 = _1484 == _1607;
    assign _1517 = _1484 == _1732;
    assign _1518 = _1517 & _1509;
    assign _1515 = _1406 == _1480;
    assign _1519 = _1515 | _1518;
    assign _1522 = _1405 ? _1521 : _1519;
    assign _1513 = _1466 == _1607;
    assign _1508 = { _1625,
                     f_adjage2 };
    assign _1509 = _1403 < _1508;
    assign _1503 = _1466 == _1732;
    assign _1510 = _1503 & _1509;
    assign _1501 = _1406 == _1463;
    assign _1511 = _1501 | _1510;
    assign _1514 = _1405 ? _1513 : _1511;
    assign _1500 = _1207[104:103];
    always @* begin
        case (_1500)
        0:
            _1535 = vdd;
        1:
            _1535 = _1514;
        2:
            _1535 = _1522;
        default:
            _1535 = _1534;
        endcase
    end
    assign _1499 = ~ _1144;
    assign _1536 = _1499 | _1535;
    assign _1492 = _1207[62:62];
    assign _1491 = _1489 == _2783;
    assign _1493 = _1491 & _1492;
    assign _1494 = _1493 & f_tx_last;
    assign _1495 = ~ _1494;
    assign _1489 = _1207[61:58];
    always @* begin
        case (_1489)
        0:
            _1496 = _1495;
        1:
            _1496 = _1027;
        2:
            _1496 = _1031;
        3:
            _1496 = _1035;
        4:
            _1496 = f_tx_empty;
        5:
            _1496 = _1039;
        6:
            _1496 = f_flag6;
        7:
            _1496 = f_match_a;
        8:
            _1496 = _1091;
        9:
            _1496 = _1094;
        10:
            _1496 = _1097;
        11:
            _1496 = _1100;
        12:
            _1496 = _1105;
        13:
            _1496 = f_flag13;
        14:
            _1496 = _1128;
        default:
            _1496 = f_flag15;
        endcase
    end
    assign _1497 = _1496 ^ _1492;
    assign _1484 = _1207[57:42];
    assign _1486 = _1484 == _1607;
    assign _1474 = _521[89:74];
    assign _1473 = _614[89:74];
    assign _1471 = f_beat == _3634;
    assign _1472 = f_in_fetch & _1471;
    assign _1475 = _1472 ? _1474 : _1473;
    assign _1476 = { gnd,
                     _1475 };
    assign _1477 = _1476 + _1459;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1480 <= _1687;
        else
            _1480 <= _1477;
    end
    assign _1481 = _1480 < _1406;
    assign _1482 = ~ _1481;
    assign _1466 = _1207[41:26];
    assign _1468 = _1466 == _1732;
    assign _1459 = { _1666,
                     _1458 };
    assign _1411 = _521[73:58];
    assign _1410 = _614[73:58];
    assign _1408 = f_beat == _3634;
    assign _1409 = f_in_fetch & _1408;
    assign _1412 = _1409 ? _1411 : _1410;
    assign _1413 = { gnd,
                     _1412 };
    assign _1460 = _1413 + _1459;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1463 <= _1687;
        else
            _1463 <= _1460;
    end
    assign _1406 = { gnd,
                     _1403 };
    assign _1464 = _1406 < _1463;
    assign _1465 = ~ _1464;
    assign _1469 = _1465 | _1468;
    assign _1483 = _1469 & _1482;
    assign _1402 = _1207[25:24];
    always @* begin
        case (_1402)
        0:
            _1403 = f_clk0;
        1:
            _1403 = _655;
        2:
            _1403 = _658;
        default:
            _1403 = _658;
        endcase
    end
    assign _1405 = _1403 == _1607;
    assign _1487 = _1405 ? _1486 : _1483;
    assign _1396 = f_changed_all & f_chgmask2;
    assign _1398 = _1396 == _1787;
    assign _1399 = ~ _1398;
    assign _1395 = f_chgmask2 == _1787;
    assign _1400 = _1395 | _1399;
    assign _1389 = _1207[7:0];
    assign _1387 = _1207[15:8];
    assign _1388 = f_pins_s ^ _1387;
    assign _1390 = _1388 & _1389;
    assign _1392 = _1390 == _1787;
    assign _1393 = f_valid2 & _1392;
    assign _1401 = _1393 & _1400;
    assign _1488 = _1401 & _1487;
    assign _1498 = _1488 & _1497;
    assign _1537 = _1498 & _1536;
    assign _1538 = f_in_eval & _1537;
    assign _1542 = _1538 & _1541;
    assign f_fire2 = _1542 & _1228;
    assign _1546 = f_fire2 ? _1779 : _3270;
    assign _1227 = f_policy == _1778;
    assign f_valid3 = _1213[111:111];
    assign _1217 = f_valid3 ? f_chgmask3 : _1787;
    assign f_valid2 = _1207[111:111];
    assign _1211 = f_valid2 ? f_chgmask2 : _1787;
    assign _1205 = f_valid1 ? f_chgmask1 : _1787;
    assign _1199 = f_valid0 ? f_chgmask0 : _1787;
    assign _1200 = f_watch | _1199;
    assign _1206 = _1200 | _1205;
    assign _1212 = _1206 | _1211;
    assign f_relevant = _1212 | _1217;
    assign _1219 = f_multi_eff & f_relevant;
    assign _1221 = _1219 == _1787;
    assign _1222 = ~ _1221;
    assign f_amb_now = f_in_eval & _1222;
    assign _1224 = ~ f_amb_now;
    assign _1228 = _1224 | _1227;
    assign _1191 = f_changed & f_chg_now;
    assign _4776 = f_changed & f_chg_now;
    assign _4777 = _1190 | _4776;
    assign _4773 = _562 == _1779;
    assign _4775 = _4773 ? _1787 : _1190;
    assign _4772 = _562 == _1778;
    assign _4778 = _4772 ? _4777 : _4775;
    assign _4780 = f_start_ok ? _1787 : _4778;
    assign _196 = _4780;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1190 <= _1787;
        else
            _1190 <= _196;
    end
    assign f_multi_eff = _1190 | _1191;
    assign _1382 = f_chgmask1 & f_multi_eff;
    assign _1384 = _1382 == _1787;
    assign _1375 = _1327 == _1607;
    assign _1371 = _1327 == _1732;
    assign _1372 = _1371 & _1352;
    assign _1369 = _1249 == _1323;
    assign _1373 = _1369 | _1372;
    assign _1376 = _1248 ? _1375 : _1373;
    assign _1169 = 16'b1010110011100001;
    assign _4785 = _1171[10:10];
    assign _4784 = _1171[12:12];
    assign _4786 = _4784 ^ _4785;
    assign _4783 = _1171[13:13];
    assign _4787 = _4783 ^ _4786;
    assign _4782 = _1171[15:15];
    assign _4788 = _4782 ^ _4787;
    assign _4781 = _1171[14:0];
    assign _4789 = { _4781,
                     _4788 };
    assign _197 = _4789;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1171 <= _1169;
        else
            _1171 <= _197;
    end
    assign _1366 = _1171[3:0];
    assign _1368 = _1366 == _2783;
    assign _1377 = _1368 | _1376;
    assign _1364 = _1327 == _1607;
    assign _1360 = _1327 == _1732;
    assign _1361 = _1360 & _1352;
    assign _1358 = _1249 == _1323;
    assign _1362 = _1358 | _1361;
    assign _1365 = _1248 ? _1364 : _1362;
    assign _1356 = _1309 == _1607;
    assign _1351 = { _1625,
                     f_adjage1 };
    assign _1352 = _1246 < _1351;
    assign _1346 = _1309 == _1732;
    assign _1353 = _1346 & _1352;
    assign _1344 = _1249 == _1306;
    assign _1354 = _1344 | _1353;
    assign _1357 = _1248 ? _1356 : _1354;
    assign _1343 = _1201[104:103];
    always @* begin
        case (_1343)
        0:
            _1378 = vdd;
        1:
            _1378 = _1357;
        2:
            _1378 = _1365;
        default:
            _1378 = _1377;
        endcase
    end
    assign _199 = host_role;
    assign _4790 = f_start_ok ? _199 : _1142;
    assign _200 = _4790;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1142 <= _4269;
        else
            _1142 <= _200;
    end
    assign _1144 = _1142 == _1779;
    assign _1342 = ~ _1144;
    assign _1379 = _1342 | _1378;
    assign _202 = host_match_b;
    assign _1132 = f_rx_sr ^ _202;
    assign _1133 = _1132 & _220;
    assign _1135 = _1133 == _1787;
    assign _4794 = _2982 ? _2829 : _4792;
    assign _4792 = _2948 ? _2829 : _1131;
    assign _4795 = _2558 ? _4794 : _4792;
    assign _4797 = _2604 ? _1610 : _4795;
    assign _4799 = _2933 ? _1610 : _4797;
    assign _203 = _4799;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1131 <= _1610;
        else
            _1131 <= _203;
    end
    assign f_flag15 = _224 ? _1135 : _1131;
    assign _5306 = _4818[7:0];
    assign _5307 = _5306 == _5105;
    assign _5272 = _4818[7:0];
    assign _5273 = _5272 + _5105;
    assign _5274 = { _1787,
                     _5273 };
    assign _5268 = 16'b1010000000000001;
    assign _5266 = _5260[15:1];
    assign _5267 = { _1610,
                     _5266 };
    assign _5269 = _5267 ^ _5268;
    assign _5263 = _5260[15:1];
    assign _5264 = { _1610,
                     _5263 };
    assign _5256 = _5250[15:1];
    assign _5257 = { _1610,
                     _5256 };
    assign _5259 = _5257 ^ _5268;
    assign _5253 = _5250[15:1];
    assign _5254 = { _1610,
                     _5253 };
    assign _5246 = _5240[15:1];
    assign _5247 = { _1610,
                     _5246 };
    assign _5249 = _5247 ^ _5268;
    assign _5243 = _5240[15:1];
    assign _5244 = { _1610,
                     _5243 };
    assign _5236 = _5230[15:1];
    assign _5237 = { _1610,
                     _5236 };
    assign _5239 = _5237 ^ _5268;
    assign _5233 = _5230[15:1];
    assign _5234 = { _1610,
                     _5233 };
    assign _5226 = _5220[15:1];
    assign _5227 = { _1610,
                     _5226 };
    assign _5229 = _5227 ^ _5268;
    assign _5223 = _5220[15:1];
    assign _5224 = { _1610,
                     _5223 };
    assign _5216 = _5210[15:1];
    assign _5217 = { _1610,
                     _5216 };
    assign _5219 = _5217 ^ _5268;
    assign _5213 = _5210[15:1];
    assign _5214 = { _1610,
                     _5213 };
    assign _5206 = _5200[15:1];
    assign _5207 = { _1610,
                     _5206 };
    assign _5209 = _5207 ^ _5268;
    assign _5203 = _5200[15:1];
    assign _5204 = { _1610,
                     _5203 };
    assign _5196 = _5190[15:1];
    assign _5197 = { _1610,
                     _5196 };
    assign _5199 = _5197 ^ _5268;
    assign _5193 = _5190[15:1];
    assign _5194 = { _1610,
                     _5193 };
    assign _5189 = { _1787,
                     _5105 };
    assign _5190 = _4818 ^ _5189;
    assign _5191 = _5190[0:0];
    assign _5200 = _5191 ? _5199 : _5194;
    assign _5201 = _5200[0:0];
    assign _5210 = _5201 ? _5209 : _5204;
    assign _5211 = _5210[0:0];
    assign _5220 = _5211 ? _5219 : _5214;
    assign _5221 = _5220[0:0];
    assign _5230 = _5221 ? _5229 : _5224;
    assign _5231 = _5230[0:0];
    assign _5240 = _5231 ? _5239 : _5234;
    assign _5241 = _5240[0:0];
    assign _5250 = _5241 ? _5249 : _5244;
    assign _5251 = _5250[0:0];
    assign _5260 = _5251 ? _5259 : _5254;
    assign _5261 = _5260[0:0];
    assign _5270 = _5261 ? _5269 : _5264;
    assign _5184 = 8'b00000111;
    assign _5181 = _5176[6:0];
    assign _5183 = { _5181,
                     _1610 };
    assign _5185 = _5183 ^ _5184;
    assign _5178 = _5176[6:0];
    assign _5180 = { _5178,
                     _1610 };
    assign _5171 = _5166[6:0];
    assign _5173 = { _5171,
                     _1610 };
    assign _5175 = _5173 ^ _5184;
    assign _5168 = _5166[6:0];
    assign _5170 = { _5168,
                     _1610 };
    assign _5161 = _5156[6:0];
    assign _5163 = { _5161,
                     _1610 };
    assign _5165 = _5163 ^ _5184;
    assign _5158 = _5156[6:0];
    assign _5160 = { _5158,
                     _1610 };
    assign _5151 = _5146[6:0];
    assign _5153 = { _5151,
                     _1610 };
    assign _5155 = _5153 ^ _5184;
    assign _5148 = _5146[6:0];
    assign _5150 = { _5148,
                     _1610 };
    assign _5141 = _5136[6:0];
    assign _5143 = { _5141,
                     _1610 };
    assign _5145 = _5143 ^ _5184;
    assign _5138 = _5136[6:0];
    assign _5140 = { _5138,
                     _1610 };
    assign _5131 = _5126[6:0];
    assign _5133 = { _5131,
                     _1610 };
    assign _5135 = _5133 ^ _5184;
    assign _5128 = _5126[6:0];
    assign _5130 = { _5128,
                     _1610 };
    assign _5121 = _5116[6:0];
    assign _5123 = { _5121,
                     _1610 };
    assign _5125 = _5123 ^ _5184;
    assign _5118 = _5116[6:0];
    assign _5120 = { _5118,
                     _1610 };
    assign _5111 = _5106[6:0];
    assign _5113 = { _5111,
                     _1610 };
    assign _5115 = _5113 ^ _5184;
    assign _5108 = _5106[6:0];
    assign _5110 = { _5108,
                     _1610 };
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5104 <= _1787;
        else
            _5104 <= _5101;
    end
    assign _4821 = _209[2:2];
    assign _5105 = _4821 ? _5104 : f_eng_d;
    assign _4820 = _4818[7:0];
    assign _5106 = _4820 ^ _5105;
    assign _5107 = _5106[7:7];
    assign _5116 = _5107 ? _5115 : _5110;
    assign _5117 = _5116[7:7];
    assign _5126 = _5117 ? _5125 : _5120;
    assign _5127 = _5126[7:7];
    assign _5136 = _5127 ? _5135 : _5130;
    assign _5137 = _5136[7:7];
    assign _5146 = _5137 ? _5145 : _5140;
    assign _5147 = _5146[7:7];
    assign _5156 = _5147 ? _5155 : _5150;
    assign _5157 = _5156[7:7];
    assign _5166 = _5157 ? _5165 : _5160;
    assign _5167 = _5166[7:7];
    assign _5176 = _5167 ? _5175 : _5170;
    assign _5177 = _5176[7:7];
    assign _5186 = _5177 ? _5185 : _5180;
    assign _5187 = { _1787,
                     _5186 };
    assign _4814 = _4800 == _1779;
    assign _4817 = _4814 ? _1607 : _1732;
    assign _5278 = _4800 == _4269;
    assign _5280 = _5278 ? _1732 : _4817;
    assign _5276 = _4809 ? _5275 : _2843;
    assign _5281 = _4803 ? _5280 : _5276;
    assign _204 = _5281;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2843 <= _1732;
        else
            _2843 <= _204;
    end
    assign _5297 = _4809 ? _1610 : _4812;
    assign _5293 = f_w_rx_pin[2:2];
    assign _5291 = f_w_rx_op == _4269;
    assign _5292 = _1749 & _5291;
    assign _5294 = _5292 & _5293;
    assign _5289 = _5288 | _315;
    assign _5295 = _5289 | _5294;
    assign _5299 = _5295 ? _2829 : _5297;
    assign _5301 = _4803 ? _1610 : _5299;
    assign _205 = _5301;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4812 <= _1610;
        else
            _4812 <= _205;
    end
    assign _4818 = _4812 ? _4817 : _2843;
    always @* begin
        case (_4800)
        0:
            _5275 = _4818;
        1:
            _5275 = _5187;
        2:
            _5275 = _5270;
        default:
            _5275 = _5274;
        endcase
    end
    assign _5305 = _5275 == _1732;
    assign _5303 = _4800 == _3270;
    assign _5308 = _5303 ? _5307 : _5305;
    assign _4805 = f_act_en & _3531;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4808 <= _1610;
        else
            _4808 <= _4805;
    end
    assign _4804 = _209[2:2];
    assign _4809 = _4804 ? _4808 : f_eng_push;
    assign _5309 = _4809 ? _5308 : _1127;
    assign _4800 = _209[1:0];
    assign _4802 = _4800 == _4269;
    assign _4803 = f_start_ok | _4802;
    assign _5311 = _4803 ? _1610 : _5309;
    assign _206 = _5311;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1127 <= _1610;
        else
            _1127 <= _206;
    end
    assign _5325 = _5323 ? _2829 : _1124;
    assign _5326 = _2567 ? _5325 : _1124;
    assign _5327 = _2982 ? _1124 : _5326;
    assign _5328 = _2558 ? _5327 : _1124;
    assign _5330 = _2604 ? _1610 : _5328;
    assign _5332 = _2933 ? _1610 : _5330;
    assign _207 = _5332;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1124 <= _1610;
        else
            _1124 <= _207;
    end
    assign _209 = host_crc_cfg;
    assign _1118 = _209[1:0];
    assign _1120 = _1118 == _4269;
    assign _1121 = ~ _1120;
    assign _1128 = _1121 ? _1127 : _1124;
    assign _5333 = _3089 ? _4879 : f_prev_rx;
    assign _5335 = f_start_ok ? _1787 : _5333;
    assign _210 = _5335;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_prev_rx <= _1787;
        else
            f_prev_rx <= _210;
    end
    assign _1112 = ~ f_prev_rx;
    assign _1113 = f_rx_sr ^ _1112;
    assign _1114 = _1113 & _220;
    assign _1116 = _1114 == _1787;
    assign _5380 = 32'b11000111000001001101110101111011;
    assign _5381 = g_crc_0 == _5380;
    assign _5375 = g_crc_0[31:16];
    assign _5376 = _5375 ^ _372;
    assign _5377 = _5376 & _370;
    assign _5379 = _5377 == _1732;
    assign _5382 = _368 ? _5381 : _5379;
    assign _5350 = _2973 == _5349;
    assign _5351 = ~ _5350;
    assign _5353 = _5344 ? _5352 : g_crc_bad;
    assign _5354 = _2567 ? _5353 : g_crc_bad;
    assign _5355 = _2982 ? g_crc_bad : _5354;
    assign _5356 = _2558 ? _5355 : g_crc_bad;
    assign _5358 = _2604 ? _1610 : _5356;
    assign _211 = _5358;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_crc_bad <= _1610;
        else
            g_crc_bad <= _211;
    end
    assign _5352 = g_crc_bad | _5351;
    assign _5369 = ~ _5352;
    assign _5367 = 6'b000001;
    assign _5368 = g_left == _5367;
    assign _5370 = _5368 ? _5369 : _1108;
    assign _5371 = _5344 ? _5370 : _1108;
    assign _5372 = _2567 ? _5371 : _1108;
    assign _5373 = _2982 ? _1108 : _5372;
    assign _5374 = _2558 ? _5373 : _1108;
    assign _5362 = ~ _2933;
    assign _5360 = ~ _2604;
    assign _5359 = g_rx_push & _386;
    assign _5361 = _5359 & _5360;
    assign _5363 = _5361 & _5362;
    assign _212 = _5363;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_resid_chk <= _1610;
        else
            g_resid_chk <= _212;
    end
    assign _5383 = g_resid_chk ? _5382 : _5374;
    assign _5385 = _2604 ? _1610 : _5383;
    assign _5387 = _2933 ? _1610 : _5385;
    assign _213 = _5387;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1108 <= _1610;
        else
            _1108 <= _213;
    end
    assign f_flag13 = _224 ? _1116 : _1108;
    assign _5391 = _2923 ? _2829 : _5389;
    assign _5389 = _2889 ? _2829 : _1100;
    assign _5392 = _2248 ? _5391 : _5389;
    assign _5394 = _2294 ? _1610 : _5392;
    assign _5396 = _2874 ? _1610 : _5394;
    assign _214 = _5396;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1100 <= _1610;
        else
            _1100 <= _214;
    end
    assign _5410 = _5408 ? _2829 : _1097;
    assign _5411 = _2257 ? _5410 : _1097;
    assign _5412 = _2923 ? _1097 : _5411;
    assign _5413 = _2248 ? _5412 : _1097;
    assign _5415 = _2294 ? _1610 : _5413;
    assign _5417 = _2874 ? _1610 : _5415;
    assign _215 = _5417;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1097 <= _1610;
        else
            _1097 <= _215;
    end
    assign _5463 = g_crc == _5380;
    assign _5457 = g_crc[31:16];
    assign _5458 = _5457 ^ _460;
    assign _5459 = _5458 & _458;
    assign _5461 = _5459 == _1732;
    assign _5464 = _456 ? _5463 : _5461;
    assign _5432 = _2914 == _5431;
    assign _5433 = ~ _5432;
    assign _5435 = _5426 ? _5434 : g_crc_bad_0;
    assign _5436 = _2257 ? _5435 : g_crc_bad_0;
    assign _5437 = _2923 ? g_crc_bad_0 : _5436;
    assign _5438 = _2248 ? _5437 : g_crc_bad_0;
    assign _5440 = _2294 ? _1610 : _5438;
    assign _216 = _5440;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_crc_bad_0 <= _1610;
        else
            g_crc_bad_0 <= _216;
    end
    assign _5434 = g_crc_bad_0 | _5433;
    assign _5451 = ~ _5434;
    assign _5450 = g_left_0 == _5367;
    assign _5452 = _5450 ? _5451 : _1094;
    assign _5453 = _5426 ? _5452 : _1094;
    assign _5454 = _2257 ? _5453 : _1094;
    assign _5455 = _2923 ? _1094 : _5454;
    assign _5456 = _2248 ? _5455 : _1094;
    assign _5444 = ~ _2874;
    assign _5442 = ~ _2294;
    assign _5441 = g_rx_push_0 & _476;
    assign _5443 = _5441 & _5442;
    assign _5445 = _5443 & _5444;
    assign _217 = _5445;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_resid_chk_0 <= _1610;
        else
            g_resid_chk_0 <= _217;
    end
    assign _5465 = g_resid_chk_0 ? _5464 : _5456;
    assign _5467 = _2294 ? _1610 : _5465;
    assign _5469 = _2874 ? _1610 : _5467;
    assign _218 = _5469;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1094 <= _1610;
        else
            _1094 <= _218;
    end
    assign _220 = host_match_mask;
    assign _1082 = 8'b11111110;
    assign _1083 = _224 ? _220 : _1082;
    assign _222 = host_match_addr;
    assign _1078 = _222[6:0];
    assign _1079 = { _1078,
                     gnd };
    assign _224 = host_match8;
    assign _1080 = _224 ? _222 : _1079;
    assign _1081 = f_rx_sr ^ _1080;
    assign _1084 = _1081 & _1083;
    assign f_match_a = _1084 == _1787;
    assign _1074 = _1060[7:7];
    assign _1072 = _1060[6:6];
    assign _1070 = _1060[5:5];
    assign _1068 = _1060[4:4];
    assign _1066 = _1060[3:3];
    assign _1064 = _1060[2:2];
    assign _1062 = _1060[1:1];
    assign _5486 = f_w_rx_op == _1779;
    assign _5484 = f_w_rx_op == _1778;
    assign _5487 = _5484 | _5486;
    assign _5488 = _1749 & _5487;
    assign _5535 = _5488 ? _5534 : _1787;
    assign _5537 = _5482 ? _1787 : _5535;
    assign _225 = _5537;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1060 <= _1787;
        else
            _1060 <= _225;
    end
    assign _1061 = _1060[0:0];
    assign _1063 = _1061 ^ _1062;
    assign _1065 = _1063 ^ _1064;
    assign _1067 = _1065 ^ _1066;
    assign _1069 = _1067 ^ _1068;
    assign _1071 = _1069 ^ _1070;
    assign _1073 = _1071 ^ _1072;
    assign _1075 = _1073 ^ _1074;
    assign _5478 = ~ _2685;
    assign _5476 = f_w_rx_pin[1:1];
    assign _5475 = f_w_rx_op == _3270;
    assign _5477 = _5475 & _5476;
    assign _5479 = _5477 & _5478;
    assign _5472 = f_w_rx_pin[2:2];
    assign _5471 = f_w_rx_op == _4269;
    assign _5473 = _5471 & _5472;
    assign _5480 = _5473 | _5479;
    assign _5481 = _1749 & _5480;
    assign _5482 = f_start_ok | _5481;
    assign _5539 = _5482 ? _1610 : _1076;
    assign _226 = _5539;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1057 <= _1610;
        else
            _1057 <= _226;
    end
    assign _1076 = _1057 ^ _1075;
    assign _1053 = f_rx_sr[7:7];
    assign _1051 = f_rx_sr[6:6];
    assign _1049 = f_rx_sr[5:5];
    assign _1047 = f_rx_sr[4:4];
    assign _1045 = f_rx_sr[3:3];
    assign _1043 = f_rx_sr[2:2];
    assign _1041 = f_rx_sr[1:1];
    assign _1040 = f_rx_sr[0:0];
    assign _1042 = _1040 ^ _1041;
    assign _1044 = _1042 ^ _1043;
    assign _1046 = _1044 ^ _1045;
    assign _1048 = _1046 ^ _1047;
    assign _1050 = _1048 ^ _1049;
    assign _1052 = _1050 ^ _1051;
    assign _1054 = _1052 ^ _1053;
    assign _228 = host_par_run;
    assign f_flag6 = _228 ? _1076 : _1054;
    assign _5577 = f_rx_used + _5367;
    assign _5575 = f_rx_used - _5367;
    assign _5578 = _4297 ? _5577 : _5575;
    assign _5571 = f_rx_rc - _5367;
    assign _5572 = _4311 ? _5571 : f_rx_rc;
    assign _5567 = ~ _315;
    assign _5561 = ~ f_eng_push;
    assign _5562 = _5288 & _5561;
    assign _5550 = _5288 & f_eng_push;
    assign _5549 = _5548 | _5288;
    assign _5551 = _3099 ? _5550 : _5549;
    assign _5544 = ~ _3099;
    assign _5545 = _5544 & _5288;
    assign _5552 = f_eng_wait ? _5551 : _5545;
    assign _5541 = ~ f_eng_push;
    assign _5540 = ~ f_eng_wait;
    assign _5542 = _5540 & _5541;
    assign _5543 = _315 | _5542;
    assign _5554 = _5543 ? _1610 : _5552;
    assign _229 = _5554;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5548 <= _1610;
        else
            _5548 <= _229;
    end
    assign _5563 = _5548 | _5562;
    assign _5560 = f_eng_wait & _3099;
    assign _5564 = _5560 & _5563;
    assign _5557 = ~ f_eng_push;
    assign _5558 = _5557 | _3099;
    assign _5284 = f_w_rx_pin[1:1];
    assign _5282 = ~ f_entry_now;
    assign _5283 = _3077 & _5282;
    assign _5285 = _5283 & _5284;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5288 <= _1610;
        else
            _5288 <= _5285;
    end
    assign _5555 = ~ f_eng_wait;
    assign _5556 = _5555 & _5288;
    assign _5559 = _5556 & _5558;
    assign _5565 = _5559 | _5564;
    assign _230 = _5565;
    assign _5568 = _230 & _5567;
    assign _5566 = ~ _313;
    assign _5569 = _5566 | _5568;
    assign _5580 = _5569 ? _5579 : _5572;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5583 <= _1758;
        else
            _5583 <= _5580;
    end
    assign f_rx_rc = _5583;
    assign _4293 = f_rx_rc == _1758;
    assign _4310 = ~ _4293;
    assign _233 = host_rx_pop;
    assign _4311 = _233 & _4310;
    assign _4296 = ~ _315;
    assign _4294 = ~ _1039;
    assign _5590 = ~ _5589;
    assign _5586 = f_eng_wait | f_eng_push;
    assign _5584 = _3027 | _3030;
    assign _5585 = _2995 | _5584;
    assign _5587 = _5585 | _5586;
    assign _5591 = _5587 & _5590;
    assign f_rx_push = _5591;
    assign _4295 = f_rx_push & _4294;
    assign _4297 = _4295 & _4296;
    assign _5573 = _4297 ^ _4311;
    assign _5579 = _5573 ? _5578 : f_rx_used;
    assign _5592 = _315 ? _5572 : _5579;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5595 <= _1758;
        else
            _5595 <= _5592;
    end
    assign f_rx_used = _5595;
    assign _1039 = f_rx_used == _3265;
    assign _1035 = f_rx_sr[0:0];
    assign _5653 = f_tx_sr[7:1];
    assign _5654 = { vdd,
                     _5653 };
    assign _5649 = f_tx_sr[7:4];
    assign _5650 = { _2785,
                     _5649 };
    assign _5646 = f_tx_sr[7:2];
    assign _5647 = { _3270,
                     _5646 };
    assign _5643 = f_tx_sr[7:1];
    assign _5644 = { vdd,
                     _5643 };
    assign _4549 = f_w_rx_pin[1:0];
    assign _4547 = f_w_rx_op == _4269;
    assign _4550 = _4547 ? _4549 : _4269;
    always @* begin
        case (_4550)
        0:
            _5652 = _5644;
        1:
            _5652 = _5647;
        2:
            _5652 = _5650;
        default:
            _5652 = _1785;
        endcase
    end
    assign _5655 = f_entry_now ? _5654 : _5652;
    assign _5641 = _5101[7:7];
    assign _5640 = _5101[6:6];
    assign _5639 = _5101[5:5];
    assign _5638 = _5101[4:4];
    assign _5637 = _5101[3:3];
    assign _5636 = _5101[2:2];
    assign _5635 = _5101[1:1];
    assign _5634 = _5101[0:0];
    assign _5642 = { _5634,
                     _5635,
                     _5636,
                     _5637,
                     _5638,
                     _5639,
                     _5640,
                     _5641 };
    assign _5611 = f_tb_infl ? _2829 : f_tb_ok;
    assign _5613 = _5606 ? _1610 : _5611;
    assign _5615 = f_start_ok ? _1610 : _5613;
    assign _236 = _5615;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_ok <= _1610;
        else
            f_tb_ok <= _236;
    end
    assign _5096 = ~ f_tb_ok;
    assign _5097 = { _5096,
                     _5096 };
    assign _5098 = { _5097,
                     _5097 };
    assign _5099 = { _5098,
                     _5098 };
    assign _5628 = _5606 ? _1610 : f_tb_rd;
    assign _5630 = _5626 ? _1610 : _5628;
    assign _5632 = f_start_ok ? _1610 : _5630;
    assign _237 = _5632;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_infl <= _1610;
        else
            f_tb_infl <= _237;
    end
    assign _5633 = f_tb_infl ? _2870 : f_tb_q;
    assign _238 = _5633;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_q <= _1787;
        else
            f_tb_q <= _238;
    end
    assign _5100 = f_tb_q | _5099;
    assign _5092 = f_tx_empty ? _1785 : _5090;
    assign _5101 = f_tb_load ? _5100 : _5092;
    always @* begin
        case (f_a_tx_op)
        0:
            _5656 = f_tx_sr;
        1:
            _5656 = _5101;
        2:
            _5656 = _5642;
        default:
            _5656 = _5655;
        endcase
    end
    assign _5657 = f_act_en ? _5656 : f_tx_sr;
    assign _239 = _5657;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tx_sr <= _1787;
        else
            f_tx_sr <= _239;
    end
    assign _1031 = f_tx_sr[0:0];
    assign _241 = host_cnt_b;
    assign _5668 = _1025 + _3020;
    assign _243 = host_cnt_a;
    assign _245 = host_cnt_updown;
    assign _5669 = _245 ? _5668 : _243;
    assign _5666 = _1025 - _3020;
    assign _5663 = _692[30:29];
    assign _5661 = _1213[99:98];
    assign _5660 = _1207[99:98];
    assign _5659 = _1201[99:98];
    assign _5658 = _622[99:98];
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
    assign _5664 = f_entry_now ? _5663 : _5662;
    always @* begin
        case (_5664)
        0:
            _5670 = _1025;
        1:
            _5670 = _5666;
        2:
            _5670 = _5669;
        default:
            _5670 = _241;
        endcase
    end
    assign _5671 = f_act_en ? _5670 : _1025;
    assign _246 = _5671;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1025 <= _1787;
        else
            _1025 <= _246;
    end
    assign _1027 = _1025 == _1787;
    assign f_tx_head_mark = _5089[8:8];
    assign _6839 = _505 + _5367;
    assign _6837 = _505 - _5367;
    assign _6840 = _4895 ? _6839 : _6837;
    assign _2997 = _505 == _3265;
    assign _4894 = ~ _2997;
    assign _4891 = ~ _503;
    assign _248 = host_tx_push;
    assign _4892 = _248 & _4891;
    assign _2993 = _483 & _499;
    assign _2994 = ~ _2993;
    assign _2344 = ~ g_rx_push_0;
    assign _2338 = g_bitpos_0 + _2924;
    assign _2333 = ~ _2256;
    assign g_tx_bit = _2323 & _2331;
    assign _2334 = g_tx_bit & _2333;
    assign _2335 = _2334 & g_data_left_0;
    assign _2336 = _2286 | _2335;
    assign _2339 = _2336 ? _2338 : g_bitpos_0;
    assign _2341 = _2339 == _1618;
    assign _2342 = ~ _2341;
    assign _2304 = ~ _456;
    assign _2303 = _2302 & _499;
    assign _2305 = _2303 & _2304;
    assign _2343 = _2305 & _2342;
    assign _2345 = _2343 & _2344;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2348 <= _1610;
        else
            _2348 <= _2345;
    end
    assign _2295 = _2294 & _456;
    assign _2296 = ~ _2295;
    assign _2291 = g_bitpos_0 == _3628;
    assign _2282 = g_cnt_0[5:0];
    assign _2283 = _2282 < _446;
    assign _2284 = ~ _2283;
    assign _2278 = g_cnt_0[15:6];
    assign _2280 = _2278 == _1622;
    assign _2281 = ~ _2280;
    assign _2285 = _2281 | _2284;
    assign _2262 = ~ g_hunt_0;
    assign _6826 = ~ _2050;
    assign _6827 = _499 & _6826;
    assign _6828 = _6827 | _2307;
    assign _6831 = _6828 ? _1778 : _1779;
    assign _6819 = ~ _2331;
    assign _6820 = _2323 & _6819;
    assign _6821 = _1091 | _6820;
    assign _6822 = _6821 | _6811;
    assign _6824 = _6822 ? _1779 : _6818;
    assign _6805 = g_run_0 + _2924;
    assign _6802 = g_run_0 + _2924;
    assign _6798 = vdd == g_last;
    assign _6796 = g_run_0 == _1618;
    assign _6797 = ~ _6796;
    assign _6799 = _6797 & _6798;
    assign _6803 = _6799 ? _6802 : _2924;
    assign _6794 = _486 == _1779;
    assign _6806 = _6794 ? _6805 : _6803;
    assign _6807 = _6806 == _252;
    assign _6788 = g_run_0 + _2924;
    assign _6784 = gnd == g_last;
    assign _6782 = g_run_0 == _1618;
    assign _6783 = ~ _6782;
    assign _6785 = _6783 & _6784;
    assign _6789 = _6785 ? _6788 : _2924;
    assign _6780 = _486 == _1779;
    assign _6791 = _6780 ? _1618 : _6789;
    assign _6792 = _6791 == _252;
    assign _6808 = _2914 ? _6807 : _6792;
    assign _6809 = _2251 & _6808;
    assign _6810 = ~ _6809;
    assign _6776 = g_left_0 == _5367;
    assign _6774 = g_left_0 == _1758;
    assign _6777 = _5426 ? _6776 : _6774;
    assign _6769 = g_cnt_0 + _7002;
    assign _6770 = _6769 == _2275;
    assign _6767 = g_cnt_0 == _2275;
    assign _6771 = _2277 ? _6770 : _6767;
    assign _6765 = ~ _2923;
    assign _6763 = ~ g_hunt_0;
    assign _6764 = _2248 & _6763;
    assign _6766 = _6764 & _6765;
    assign _6772 = _6766 & _6771;
    assign _6778 = _6772 & _6777;
    assign _6811 = _6778 & _6810;
    assign _6813 = _6811 ? _3270 : _6762;
    assign _6815 = _2923 ? _4269 : _6813;
    assign _6759 = _2331 ? _6757 : _3270;
    assign _6753 = _1860 & _2069;
    assign _6755 = _6753 ? _1779 : g_mode_0;
    assign _6757 = _2309 ? _1779 : _6755;
    assign _6760 = _2323 ? _6759 : _6757;
    assign _5702 = _2331 ? _5701 : _5674;
    assign _5703 = _2323 ? _5702 : _5674;
    assign _249 = _5703;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5674 <= _1610;
        else
            _5674 <= _249;
    end
    assign _5715 = ~ _5701;
    assign _5713 = ~ f_lane0_out;
    assign _5714 = _5701 ? f_lane0_out : _5713;
    always @* begin
        case (_493)
        0:
            _5716 = _5701;
        1:
            _5716 = _5714;
        2:
            _5716 = _5715;
        default:
            _5716 = _5701;
        endcase
    end
    assign _5717 = _2331 ? _5716 : _2829;
    assign _5718 = _2323 ? _5717 : f_lane0_out;
    assign _5710 = ~ _2322;
    assign _5707 = _493 == _1779;
    assign _5704 = ~ _499;
    assign _5705 = _1862 & _5704;
    assign _5708 = _5705 & _5707;
    assign _5709 = _5708 & _2247;
    assign _5711 = _5709 & _5710;
    assign _5719 = _5711 ? _5674 : _5718;
    assign _5721 = _2889 ? _2829 : _5719;
    assign _5723 = _2302 ? _2829 : _5721;
    assign _5725 = _2294 ? _2829 : _5723;
    assign _5727 = _2874 ? _2829 : _5725;
    assign _250 = _5727;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _250;
    end
    assign _2887 = _2062 == f_lane0_out;
    assign _2888 = ~ _2887;
    assign _2211 = _2205 == _1732;
    assign _2208 = _2124 == _2205;
    assign _2199 = _472[15:2];
    assign _2200 = { _4269,
                     _2199 };
    assign _2196 = _472[15:1];
    assign _2197 = { _1610,
                     _2196 };
    assign _2201 = _2197 + _2200;
    assign _2193 = _472[15:1];
    assign _2194 = { _1610,
                     _2193 };
    assign _2191 = _499 & _2071;
    assign _2202 = _2191 ? _2201 : _2194;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2205 <= _1732;
        else
            _2205 <= _2202;
    end
    assign _2206 = g_ph_0 == _2205;
    assign _2190 = ~ _2189;
    assign _2207 = _2190 & _2206;
    assign _2209 = _2183 ? _2208 : _2207;
    assign _2212 = _2081 ? _2211 : _2209;
    assign _6741 = ~ _2163;
    assign _6739 = ~ _2903;
    assign _6737 = ~ _2050;
    assign _6738 = _2071 & _6737;
    assign _6740 = _6738 & _6739;
    assign _6742 = _6740 & _6741;
    assign _6735 = ~ _5407;
    assign _6736 = g_hunt_0 & _6735;
    assign _6743 = _6736 & _6742;
    assign _6744 = _2257 ? _6743 : _6734;
    assign _2921 = _2914 == _2920;
    assign _2922 = ~ _2921;
    assign _252 = host_lane0_stuff_len;
    assign _6726 = g_run_0 + _2924;
    assign _6727 = _2914 ? _6726 : _1618;
    assign _6722 = g_run_0 + _2924;
    assign _6718 = _2914 == g_last;
    assign _6716 = g_run_0 == _1618;
    assign _6717 = ~ _6716;
    assign _6719 = _6717 & _6718;
    assign _6723 = _6719 ? _6722 : _2924;
    assign _6714 = _486 == _1779;
    assign _6728 = _6714 ? _6727 : _6723;
    assign _6729 = _2923 ? _6712 : _6728;
    assign _6708 = g_run_0 + _2924;
    assign _6709 = _5701 ? _6708 : _1618;
    assign _6704 = g_run_0 + _2924;
    assign _5730 = _2923 ? _5729 : _2914;
    assign _5728 = _2331 ? _5701 : g_last;
    assign _5729 = _2323 ? _5728 : g_last;
    assign _5731 = _2248 ? _5730 : _5729;
    assign _5733 = _2294 ? _2829 : _5731;
    assign _253 = _5733;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_last <= vdd;
        else
            g_last <= _253;
    end
    assign _2919 = ~ g_last;
    assign _2916 = _486 == _1778;
    assign _2920 = _2916 ? _2919 : gnd;
    assign _5698 = _5690[7:7];
    assign _5697 = _5690[6:6];
    assign _5696 = _5690[5:5];
    assign _5695 = _5690[4:4];
    assign _5694 = _5690[3:3];
    assign _5693 = _5690[2:2];
    assign _5692 = _5690[1:1];
    assign _5688 = _5680[7:7];
    assign _5687 = _5680[6:6];
    assign _5686 = _5680[5:5];
    assign _5685 = _5680[4:4];
    assign _5684 = _5680[3:3];
    assign _5683 = _5680[2:2];
    assign _5682 = _5680[1:1];
    assign _5681 = _5680[0:0];
    assign _5689 = { _5681,
                     _5682,
                     _5683,
                     _5684,
                     _5685,
                     _5686,
                     _5687,
                     _5688 };
    assign _5690 = _273 ? _5680 : _5689;
    assign _5691 = _5690[0:0];
    always @* begin
        case (g_bitpos_0)
        0:
            _5699 = _5691;
        1:
            _5699 = _5692;
        2:
            _5699 = _5693;
        3:
            _5699 = _5694;
        4:
            _5699 = _5695;
        5:
            _5699 = _5696;
        6:
            _5699 = _5697;
        default:
            _5699 = _5698;
        endcase
    end
    assign _255 = host_lane0_crc_inv;
    assign _257 = host_lane0_init;
    assign _5769 = g_crc[30:0];
    assign _5771 = { _5769,
                     _1610 };
    assign _5762 = g_crc[31:31];
    assign _5763 = _2914 ^ _5762;
    assign _5765 = _5763 ? _259 : _3343;
    assign _5759 = g_crc[30:0];
    assign _5761 = { _5759,
                     _1610 };
    assign _5766 = _5761 ^ _5765;
    assign _5755 = g_cnt_0[5:0];
    assign _5756 = _5755 < _448;
    assign _5757 = ~ _5756;
    assign _5750 = g_cnt_0[15:6];
    assign _5752 = _5750 == _1622;
    assign _5753 = ~ _5752;
    assign _5749 = ~ _476;
    assign _5754 = _5749 | _5753;
    assign _5758 = _5754 | _5757;
    assign _5767 = _5758 ? _5766 : _5748;
    assign _5768 = _2277 ? _5767 : _5748;
    assign _5772 = _5426 ? _5771 : _5768;
    assign _5773 = _2257 ? _5772 : _5748;
    assign _5774 = _2923 ? _5748 : _5773;
    assign _259 = host_lane0_poly;
    assign _5740 = g_crc[31:31];
    assign _5741 = _5701 ^ _5740;
    assign _5743 = _5741 ? _259 : _3343;
    assign _5737 = g_crc[30:0];
    assign _5739 = { _5737,
                     _1610 };
    assign _5744 = _5739 ^ _5743;
    assign _5734 = g_crc[30:0];
    assign _5736 = { _5734,
                     _1610 };
    assign _5745 = g_data_left_0 ? _5744 : _5736;
    assign _5746 = _2256 ? g_crc : _5745;
    assign _5747 = _2331 ? _5746 : g_crc;
    assign _5748 = _2323 ? _5747 : g_crc;
    assign _5775 = _2248 ? _5774 : _5748;
    assign _5776 = _2294 ? _257 : _5775;
    assign _5778 = _2874 ? _3343 : _5776;
    assign _260 = _5778;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_crc <= _3343;
        else
            g_crc <= _260;
    end
    assign _5430 = g_crc[31:31];
    assign _5431 = _5430 ^ _255;
    assign _5700 = g_data_left_0 ? _5699 : _5431;
    assign _5701 = _2256 ? _2920 : _5700;
    assign _6700 = _5701 == g_last;
    assign _6698 = g_run_0 == _1618;
    assign _6699 = ~ _6698;
    assign _6701 = _6699 & _6700;
    assign _6705 = _6701 ? _6704 : _2924;
    assign _6696 = _486 == _1779;
    assign _6710 = _6696 ? _6709 : _6705;
    assign _6711 = _2331 ? _6710 : g_run_0;
    assign _2244 = f_strobes[7:7];
    assign _2243 = f_strobes[6:6];
    assign _2242 = f_strobes[5:5];
    assign _2241 = f_strobes[4:4];
    assign _2240 = f_strobes[3:3];
    assign _2239 = f_strobes[2:2];
    assign _2238 = f_strobes[1:1];
    assign _4592 = ~ _2632;
    assign _4585 = _2633 & _4584;
    assign _5779 = _4585 ? _2641 : g_ck_slot;
    assign _4578 = _2948 | _2612;
    assign _4579 = _4578 | _2604;
    assign _4580 = _4579 | _2933;
    assign _5781 = _4580 ? _1610 : _5779;
    assign _261 = _5781;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_ck_slot <= _1610;
        else
            g_ck_slot <= _261;
    end
    assign _6425 = ~ _2366;
    assign _6426 = _414 & _6425;
    assign _6427 = _6426 | _2617;
    assign _6430 = _6427 ? _1778 : _1779;
    assign _6418 = ~ _2641;
    assign _6419 = _2633 & _6418;
    assign _6420 = _1105 | _6419;
    assign _6421 = _6420 | _6410;
    assign _6423 = _6421 ? _1779 : _6417;
    assign _6404 = g_run + _2924;
    assign _6401 = g_run + _2924;
    assign _6397 = vdd == g_last_0;
    assign _6395 = g_run == _1618;
    assign _6396 = ~ _6395;
    assign _6398 = _6396 & _6397;
    assign _6402 = _6398 ? _6401 : _2924;
    assign _6393 = _396 == _1779;
    assign _6405 = _6393 ? _6404 : _6402;
    assign _6406 = _6405 == _267;
    assign _6387 = g_run + _2924;
    assign _6383 = gnd == g_last_0;
    assign _6381 = g_run == _1618;
    assign _6382 = ~ _6381;
    assign _6384 = _6382 & _6383;
    assign _6388 = _6384 ? _6387 : _2924;
    assign _6379 = _396 == _1779;
    assign _6390 = _6379 ? _1618 : _6388;
    assign _6391 = _6390 == _267;
    assign _6407 = _2973 ? _6406 : _6391;
    assign _6408 = _2561 & _6407;
    assign _6409 = ~ _6408;
    assign _6375 = g_left == _5367;
    assign _6373 = g_left == _1758;
    assign _6376 = _5344 ? _6375 : _6373;
    assign _6368 = g_cnt + _7002;
    assign _6369 = _6368 == _2585;
    assign _6366 = g_cnt == _2585;
    assign _6370 = _2587 ? _6369 : _6366;
    assign _6364 = ~ _2982;
    assign _6362 = ~ g_hunt;
    assign _6363 = _2558 & _6362;
    assign _6365 = _6363 & _6364;
    assign _6371 = _6365 & _6370;
    assign _6377 = _6371 & _6376;
    assign _6410 = _6377 & _6409;
    assign _6412 = _6410 ? _3270 : _6361;
    assign _6414 = _2982 ? _4269 : _6412;
    assign _6358 = _2641 ? _6356 : _3270;
    assign _6352 = _1911 & _2385;
    assign _6354 = _6352 ? _1779 : g_mode;
    assign _6356 = _2619 ? _1779 : _6354;
    assign _6359 = _2633 ? _6358 : _6356;
    assign _5812 = _2641 ? _5811 : _5784;
    assign _5813 = _2633 ? _5812 : _5784;
    assign _262 = _5813;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5784 <= _1610;
        else
            _5784 <= _262;
    end
    assign _5825 = ~ _5811;
    assign _5823 = ~ f_lane1_out;
    assign _5824 = _5811 ? f_lane1_out : _5823;
    always @* begin
        case (_399)
        0:
            _5826 = _5811;
        1:
            _5826 = _5824;
        2:
            _5826 = _5825;
        default:
            _5826 = _5811;
        endcase
    end
    assign _5827 = _2641 ? _5826 : _2829;
    assign _5828 = _2633 ? _5827 : f_lane1_out;
    assign _5820 = ~ _2632;
    assign _5817 = _399 == _1779;
    assign _5814 = ~ _414;
    assign _5815 = _1913 & _5814;
    assign _5818 = _5815 & _5817;
    assign _5819 = _5818 & _2557;
    assign _5821 = _5819 & _5820;
    assign _5829 = _5821 ? _5784 : _5828;
    assign _5831 = _2948 ? _2829 : _5829;
    assign _5833 = _2612 ? _2829 : _5831;
    assign _5835 = _2604 ? _2829 : _5833;
    assign _5837 = _2933 ? _2829 : _5835;
    assign _263 = _5837;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _263;
    end
    assign _2946 = _2378 == f_lane1_out;
    assign _2947 = ~ _2946;
    assign _2940 = _399 == _1779;
    assign _2941 = ~ _2940;
    assign _2937 = ~ _404;
    assign _265 = host_lane1_readback;
    assign _2934 = ~ _414;
    assign _2935 = _1913 & _2934;
    assign _2936 = _2935 & _265;
    assign _2938 = _2936 & _2937;
    assign _2942 = _2938 & _2941;
    assign _2943 = _2942 & _2557;
    assign _2948 = _2943 & _2947;
    assign _6361 = _2948 ? _4269 : _6359;
    assign _2524 = _2518 == _1732;
    assign _2521 = _2437 == _2518;
    assign _2512 = _382[15:2];
    assign _2513 = { _4269,
                     _2512 };
    assign _2509 = _382[15:1];
    assign _2510 = { _1610,
                     _2509 };
    assign _2514 = _2510 + _2513;
    assign _2506 = _382[15:1];
    assign _2507 = { _1610,
                     _2506 };
    assign _2504 = _414 & _2387;
    assign _2515 = _2504 ? _2514 : _2507;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2518 <= _1732;
        else
            _2518 <= _2515;
    end
    assign _2519 = g_ph == _2518;
    assign _2503 = ~ _2502;
    assign _2520 = _2503 & _2519;
    assign _2522 = _2496 ? _2521 : _2520;
    assign _2525 = _2397 ? _2524 : _2522;
    assign _6344 = ~ _2476;
    assign _6342 = ~ _2962;
    assign _6340 = ~ _2366;
    assign _6341 = _2387 & _6340;
    assign _6343 = _6341 & _6342;
    assign _6345 = _6343 & _6344;
    assign _6338 = ~ _5322;
    assign _6339 = g_hunt & _6338;
    assign _6346 = _6339 & _6345;
    assign _6347 = _2567 ? _6346 : _6337;
    assign _2980 = _2973 == _2979;
    assign _2981 = ~ _2980;
    assign _267 = host_lane1_stuff_len;
    assign _6329 = g_run + _2924;
    assign _6330 = _2973 ? _6329 : _1618;
    assign _6325 = g_run + _2924;
    assign _6321 = _2973 == g_last_0;
    assign _6319 = g_run == _1618;
    assign _6320 = ~ _6319;
    assign _6322 = _6320 & _6321;
    assign _6326 = _6322 ? _6325 : _2924;
    assign _6317 = _396 == _1779;
    assign _6331 = _6317 ? _6330 : _6326;
    assign _6332 = _2982 ? _6315 : _6331;
    assign _6311 = g_run + _2924;
    assign _6312 = _5811 ? _6311 : _1618;
    assign _6307 = g_run + _2924;
    assign _5840 = _2982 ? _5839 : _2973;
    assign _5838 = _2641 ? _5811 : g_last_0;
    assign _5839 = _2633 ? _5838 : g_last_0;
    assign _5841 = _2558 ? _5840 : _5839;
    assign _5843 = _2604 ? _2829 : _5841;
    assign _268 = _5843;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_last_0 <= vdd;
        else
            g_last_0 <= _268;
    end
    assign _2978 = ~ g_last_0;
    assign _2975 = _396 == _1778;
    assign _2979 = _2975 ? _2978 : gnd;
    assign _5808 = _5800[7:7];
    assign _5807 = _5800[6:6];
    assign _5806 = _5800[5:5];
    assign _5805 = _5800[4:4];
    assign _5804 = _5800[3:3];
    assign _5803 = _5800[2:2];
    assign _5802 = _5800[1:1];
    assign _5798 = _5790[7:7];
    assign _5797 = _5790[6:6];
    assign _5796 = _5790[5:5];
    assign _5795 = _5790[4:4];
    assign _5794 = _5790[3:3];
    assign _5793 = _5790[2:2];
    assign _5792 = _5790[1:1];
    assign _5847 = _1923 ? _2870 : _5846;
    assign _269 = _5847;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5846 <= _1787;
        else
            _5846 <= _269;
    end
    assign _270 = _5846;
    assign _5086 = _4898 == _4503;
    assign _5087 = _4895 & _5086;
    assign _5084 = 9'b000000000;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5088 <= _5084;
        else
            if (_5087)
                _5088 <= _4888;
    end
    assign _5080 = _4898 == _4497;
    assign _5081 = _4895 & _5080;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5082 <= _5084;
        else
            if (_5081)
                _5082 <= _4888;
    end
    assign _5074 = _4898 == _4491;
    assign _5075 = _4895 & _5074;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5076 <= _5084;
        else
            if (_5075)
                _5076 <= _4888;
    end
    assign _5068 = _4898 == _4485;
    assign _5069 = _4895 & _5068;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5070 <= _5084;
        else
            if (_5069)
                _5070 <= _4888;
    end
    assign _5062 = _4898 == _4479;
    assign _5063 = _4895 & _5062;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5064 <= _5084;
        else
            if (_5063)
                _5064 <= _4888;
    end
    assign _5056 = _4898 == _4473;
    assign _5057 = _4895 & _5056;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5058 <= _5084;
        else
            if (_5057)
                _5058 <= _4888;
    end
    assign _5050 = _4898 == _4467;
    assign _5051 = _4895 & _5050;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5052 <= _5084;
        else
            if (_5051)
                _5052 <= _4888;
    end
    assign _5044 = _4898 == _4461;
    assign _5045 = _4895 & _5044;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5046 <= _5084;
        else
            if (_5045)
                _5046 <= _4888;
    end
    assign _5038 = _4898 == _4455;
    assign _5039 = _4895 & _5038;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5040 <= _5084;
        else
            if (_5039)
                _5040 <= _4888;
    end
    assign _5032 = _4898 == _4449;
    assign _5033 = _4895 & _5032;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5034 <= _5084;
        else
            if (_5033)
                _5034 <= _4888;
    end
    assign _5026 = _4898 == _4443;
    assign _5027 = _4895 & _5026;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5028 <= _5084;
        else
            if (_5027)
                _5028 <= _4888;
    end
    assign _5020 = _4898 == _4437;
    assign _5021 = _4895 & _5020;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5022 <= _5084;
        else
            if (_5021)
                _5022 <= _4888;
    end
    assign _5014 = _4898 == _4431;
    assign _5015 = _4895 & _5014;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5016 <= _5084;
        else
            if (_5015)
                _5016 <= _4888;
    end
    assign _5008 = _4898 == _4425;
    assign _5009 = _4895 & _5008;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5010 <= _5084;
        else
            if (_5009)
                _5010 <= _4888;
    end
    assign _5002 = _4898 == _4419;
    assign _5003 = _4895 & _5002;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5004 <= _5084;
        else
            if (_5003)
                _5004 <= _4888;
    end
    assign _4996 = _4898 == _4413;
    assign _4997 = _4895 & _4996;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4998 <= _5084;
        else
            if (_4997)
                _4998 <= _4888;
    end
    assign _4990 = _4898 == _4407;
    assign _4991 = _4895 & _4990;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4992 <= _5084;
        else
            if (_4991)
                _4992 <= _4888;
    end
    assign _4984 = _4898 == _4401;
    assign _4985 = _4895 & _4984;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4986 <= _5084;
        else
            if (_4985)
                _4986 <= _4888;
    end
    assign _4978 = _4898 == _4395;
    assign _4979 = _4895 & _4978;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4980 <= _5084;
        else
            if (_4979)
                _4980 <= _4888;
    end
    assign _4972 = _4898 == _4389;
    assign _4973 = _4895 & _4972;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4974 <= _5084;
        else
            if (_4973)
                _4974 <= _4888;
    end
    assign _4966 = _4898 == _4383;
    assign _4967 = _4895 & _4966;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4968 <= _5084;
        else
            if (_4967)
                _4968 <= _4888;
    end
    assign _4960 = _4898 == _4377;
    assign _4961 = _4895 & _4960;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4962 <= _5084;
        else
            if (_4961)
                _4962 <= _4888;
    end
    assign _4954 = _4898 == _4371;
    assign _4955 = _4895 & _4954;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4956 <= _5084;
        else
            if (_4955)
                _4956 <= _4888;
    end
    assign _4948 = _4898 == _4365;
    assign _4949 = _4895 & _4948;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4950 <= _5084;
        else
            if (_4949)
                _4950 <= _4888;
    end
    assign _4942 = _4898 == _4359;
    assign _4943 = _4895 & _4942;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4944 <= _5084;
        else
            if (_4943)
                _4944 <= _4888;
    end
    assign _4936 = _4898 == _4353;
    assign _4937 = _4895 & _4936;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4938 <= _5084;
        else
            if (_4937)
                _4938 <= _4888;
    end
    assign _4930 = _4898 == _4347;
    assign _4931 = _4895 & _4930;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4932 <= _5084;
        else
            if (_4931)
                _4932 <= _4888;
    end
    assign _4924 = _4898 == _4341;
    assign _4925 = _4895 & _4924;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4926 <= _5084;
        else
            if (_4925)
                _4926 <= _4888;
    end
    assign _4918 = _4898 == _4335;
    assign _4919 = _4895 & _4918;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4920 <= _5084;
        else
            if (_4919)
                _4920 <= _4888;
    end
    assign _4912 = _4898 == _4329;
    assign _4913 = _4895 & _4912;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4914 <= _5084;
        else
            if (_4913)
                _4914 <= _4888;
    end
    assign _4906 = _4898 == _3748;
    assign _4907 = _4895 & _4906;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4908 <= _5084;
        else
            if (_4907)
                _4908 <= _4888;
    end
    assign _5849 = _4898 + _3748;
    assign _5850 = _4895 ? _5849 : _4898;
    assign _271 = _5850;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4898 <= _3746;
        else
            _4898 <= _271;
    end
    assign _4900 = _4898 == _3746;
    assign _4901 = _4895 & _4900;
    assign _5902 = g_byte[7:1];
    assign _5903 = { _2914,
                     _5902 };
    assign _5900 = g_byte[6:0];
    assign _5901 = { _5900,
                     _2914 };
    assign _273 = host_lane0_lsb_first;
    assign _5904 = _273 ? _5903 : _5901;
    assign _5905 = _2286 ? _5904 : _5899;
    assign _5906 = _2277 ? _5905 : _5899;
    assign _5907 = _2257 ? _5906 : _5899;
    assign _5908 = _2923 ? _5899 : _5907;
    assign _2869 = _521[127:120];
    assign _2868 = _521[119:112];
    assign _2867 = _521[111:104];
    assign _2866 = _521[103:96];
    assign _2865 = _521[95:88];
    assign _2864 = _521[87:80];
    assign _2863 = _521[79:72];
    assign _2862 = _521[71:64];
    assign _2861 = _521[63:56];
    assign _2860 = _521[55:48];
    assign _2859 = _521[47:40];
    assign _2858 = _521[39:32];
    assign _2857 = _521[31:24];
    assign _2856 = _521[23:16];
    assign _2855 = _521[15:8];
    assign _2854 = _521[7:0];
    assign _2002 = f_pkt_addr0[11:0];
    assign _5851 = f_pkt_addr0[11:0];
    assign _5852 = f_pkt_acc0 ? _5851 : f_pkt_wa0;
    assign _274 = _5852;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_wa0 <= _1794;
        else
            f_pkt_wa0 <= _274;
    end
    assign _2003 = f_pkt_tx_req0 ? _2002 : f_pkt_wa0;
    assign _1996 = f_pkt_addr1[11:0];
    assign _5853 = f_pkt_addr1[11:0];
    assign _5854 = f_pkt_acc1 ? _5853 : f_pkt_wa1;
    assign _275 = _5854;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_wa1 <= _1794;
        else
            f_pkt_wa1 <= _275;
    end
    assign _1997 = f_pkt_tx_req1 ? _1996 : f_pkt_wa1;
    assign _5855 = f_tb_acc ? f_tb_addr_now : f_tb_wa;
    assign _276 = _5855;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_wa <= _1794;
        else
            f_tb_wa <= _276;
    end
    assign _1991 = f_tb_wv ? f_tb_wa : f_tb_addr_now;
    assign _2714 = ~ f_sweeping;
    assign _278 = host_pkt_addr;
    assign _2707 = { gnd,
                     _278 };
    assign _2708 = _2707 < _1889;
    assign _2709 = _280 & _2708;
    assign _280 = host_pkt_we;
    assign _5856 = _2715 ? _280 : _2742;
    assign _281 = _5856;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2742 <= _1610;
        else
            _2742 <= _281;
    end
    assign _5857 = ~ _2742;
    assign _5858 = f_pkt_gh & _5857;
    assign _282 = _5858;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2847 <= _1610;
        else
            _2847 <= _282;
    end
    assign _2734 = ~ f_tb_rv;
    assign _2732 = ~ f_tb_wv;
    assign _2733 = _2699 & _2732;
    assign _2735 = _2733 & _2734;
    assign f_pkt_gh = _2735 & f_pkt_host_v;
    assign _5861 = f_pkt_gh ? _1610 : f_pkt_host_v;
    assign _5863 = _2715 ? _2829 : _5861;
    assign _5865 = f_spec_we ? _1610 : _5863;
    assign _283 = _5865;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_host_v <= _1610;
        else
            f_pkt_host_v <= _283;
    end
    assign _5866 = f_pkt_host_v | _2847;
    assign _284 = _5866;
    assign _2710 = _284 | _2709;
    assign _2711 = _286 & _2710;
    assign _2712 = ~ _2711;
    assign _286 = host_pkt_req;
    assign _2713 = _286 & _2712;
    assign _2715 = _2713 & _2714;
    assign _5867 = _2715 ? _278 : _1956;
    assign _287 = _5867;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1956 <= _1794;
        else
            _1956 <= _287;
    end
    assign _2748 = ~ f_tb_wv;
    assign _2749 = _2699 & _2748;
    assign f_tb_rd = _2749 & f_tb_rv;
    assign _5869 = f_tb_rd ? _1610 : f_tb_rv;
    assign _5871 = _5606 ? _2829 : _5869;
    assign _5622 = f_policy == _1779;
    assign f_policy = _692[59:58];
    assign _5620 = f_policy == _1778;
    assign _5623 = _5620 | _5622;
    assign _5624 = ~ _5623;
    assign _5616 = ~ _1749;
    assign _5617 = f_in_eval & _5616;
    assign _5618 = _5617 & f_viol_now;
    assign _5625 = _5618 & _5624;
    assign _5626 = _542 | _5625;
    assign _5873 = _5626 ? _1610 : _5871;
    assign _5874 = f_start_ok ? _507 : _5873;
    assign _288 = _5874;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_rv <= _1610;
        else
            f_tb_rv <= _288;
    end
    assign _5886 = f_tb_wr ? _1610 : f_tb_wv;
    assign _2697 = f_pkt_tx_req1 | _1944;
    assign _2698 = ~ _2697;
    assign _2694 = f_pkt_tx_req0 | _1898;
    assign _2695 = ~ _2694;
    assign _2696 = _1852 & _2695;
    assign _2699 = _2696 & _2698;
    assign f_tb_wr = _2699 & f_tb_wv;
    assign _2693 = ~ f_tb_wv;
    assign _2701 = _2693 | f_tb_wr;
    assign _1980 = 4'b0101;
    assign _1981 = _290 < _1980;
    assign _1982 = ~ _1981;
    assign _1977 = 4'b0110;
    assign _1978 = _290 < _1977;
    assign _1979 = ~ _1978;
    assign _1974 = 4'b0111;
    assign _1975 = _290 < _1974;
    assign _1976 = ~ _1975;
    assign _1971 = 4'b1000;
    assign _1972 = _290 < _1971;
    assign _1973 = ~ _1972;
    assign _1968 = 4'b1001;
    assign _1969 = _290 < _1968;
    assign _1970 = ~ _1969;
    assign _1965 = 4'b1010;
    assign _1966 = _290 < _1965;
    assign _1967 = ~ _1966;
    assign _1962 = 4'b1011;
    assign _290 = host_tbl_size;
    assign _1963 = _290 < _1962;
    assign _1964 = ~ _1963;
    assign _1984 = { _1964,
                     _1967,
                     _1970,
                     _1973,
                     _1976,
                     _1979,
                     _1982,
                     _2785 };
    assign _1960 = 11'b00000000000;
    assign _5877 = f_tb_ptr[2:0];
    assign _5878 = { _5877,
                     f_rx_sr };
    assign _5875 = 11'b00000000001;
    assign _5876 = f_tb_ptr + _5875;
    assign _5879 = f_tb_addr ? _5878 : _5876;
    assign _5881 = f_tb_home ? _1960 : _5879;
    assign _5600 = f_w_rx_pin[1:0];
    assign _5602 = _5600 == _1779;
    assign f_tb_addr = _2804 & _5602;
    assign _5596 = f_w_rx_pin[1:0];
    assign _5598 = _5596 == _1778;
    assign f_tb_home = _2804 & _5598;
    assign _5604 = f_tb_home | f_tb_addr;
    assign _5605 = _5604 | f_tb_load;
    assign _5606 = _5605 | f_tb_store;
    assign _5882 = _5606 ? _5881 : f_tb_ptr;
    assign _5884 = f_start_ok ? _1960 : _5882;
    assign _291 = _5884;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_ptr <= _1960;
        else
            f_tb_ptr <= _291;
    end
    assign _1985 = f_tb_ptr & _1984;
    assign _1986 = { gnd,
                     _1985 };
    assign _293 = host_tbl_base;
    assign _1958 = { _293,
                     _2783 };
    assign f_tb_addr_now = _1958 | _1986;
    assign _2689 = { gnd,
                     f_tb_addr_now };
    assign _2690 = _2689 < _1889;
    assign _2691 = ~ _2690;
    assign _295 = host_tbl_ro;
    assign _2687 = ~ _295;
    assign _2688 = f_tb_store & _2687;
    assign _2692 = _2688 & _2691;
    assign f_tb_acc = _2692 & _2701;
    assign _5888 = f_tb_acc ? _2829 : _5886;
    assign _5890 = f_spec_we ? _1610 : _5888;
    assign _296 = _5890;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tb_wv <= _1610;
        else
            f_tb_wv <= _296;
    end
    assign _1953 = f_tb_wv | f_tb_rv;
    assign _1992 = _1953 ? _1991 : _1956;
    assign _1998 = f_pkt_g1 ? _1997 : _1992;
    assign _2004 = f_pkt_g0 ? _2003 : _1998;
    assign _5891 = _2004[3:0];
    assign _297 = _5891;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2853 <= _2783;
        else
            _2853 <= _297;
    end
    always @* begin
        case (_2853)
        0:
            _2870 = _2854;
        1:
            _2870 = _2855;
        2:
            _2870 = _2856;
        3:
            _2870 = _2857;
        4:
            _2870 = _2858;
        5:
            _2870 = _2859;
        6:
            _2870 = _2860;
        7:
            _2870 = _2861;
        8:
            _2870 = _2862;
        9:
            _2870 = _2863;
        10:
            _2870 = _2864;
        11:
            _2870 = _2865;
        12:
            _2870 = _2866;
        13:
            _2870 = _2867;
        14:
            _2870 = _2868;
        default:
            _2870 = _2869;
        endcase
    end
    assign _5895 = _1872 ? _2870 : _5894;
    assign _298 = _5895;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5894 <= _1787;
        else
            _5894 <= _298;
    end
    assign _299 = _5894;
    assign _5675 = ~ _499;
    assign _5676 = _483 & _5675;
    assign _5677 = _5676 ? _299 : _5090;
    assign _5679 = _3545 ? _1785 : _5677;
    assign _5680 = _3540 ? _5679 : g_byte;
    assign _5896 = g_data_left_0 ? _5680 : g_byte;
    assign _5897 = _2256 ? g_byte : _5896;
    assign _5898 = _2331 ? _5897 : g_byte;
    assign _5899 = _2323 ? _5898 : g_byte;
    assign _5909 = _2248 ? _5908 : _5899;
    assign _300 = _5909;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_byte <= _1787;
        else
            g_byte <= _300;
    end
    assign _5917 = _5916 ? g_byte_0 : _5914;
    assign _5915 = _5911 ? g_byte_0 : _5914;
    assign _5918 = _3034 ? _5917 : _5915;
    assign _301 = _5918;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5914 <= _1787;
        else
            _5914 <= _301;
    end
    assign _5998 = _3027 ? _5914 : g_byte_0;
    assign _5926 = _5925 ? f_eng_d : _5923;
    assign _5924 = _5920 ? f_eng_d : _5923;
    assign _5927 = _3099 ? _5926 : _5924;
    assign _5928 = _315 ? _5923 : _5927;
    assign _302 = _5928;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5923 <= _1787;
        else
            _5923 <= _302;
    end
    assign _4874 = f_rx_sr[0:0];
    assign _4876 = { _4874,
                     _1774 };
    assign _4872 = f_rx_sr[7:7];
    assign _4873 = { _1774,
                     _4872 };
    assign _4877 = f_rx_msb ? _4876 : _4873;
    assign _4867 = f_rx_sr[1:0];
    assign _4869 = { _4867,
                     _1758 };
    assign _4865 = f_rx_sr[7:6];
    assign _4866 = { _1758,
                     _4865 };
    assign _4870 = f_rx_msb ? _4869 : _4866;
    assign _4860 = f_rx_sr[2:0];
    assign _4862 = { _4860,
                     _3746 };
    assign _4858 = f_rx_sr[7:5];
    assign _4859 = { _3746,
                     _4858 };
    assign _4863 = f_rx_msb ? _4862 : _4859;
    assign _4853 = f_rx_sr[3:0];
    assign _4855 = { _4853,
                     _2783 };
    assign _4851 = f_rx_sr[7:4];
    assign _4852 = { _2783,
                     _4851 };
    assign _4856 = f_rx_msb ? _4855 : _4852;
    assign _4846 = f_rx_sr[4:0];
    assign _4848 = { _4846,
                     _1618 };
    assign _4844 = f_rx_sr[7:3];
    assign _4845 = { _1618,
                     _4844 };
    assign _4849 = f_rx_msb ? _4848 : _4845;
    assign _4839 = f_rx_sr[5:0];
    assign _4841 = { _4839,
                     _4269 };
    assign _4837 = f_rx_sr[7:2];
    assign _4838 = { _4269,
                     _4837 };
    assign _4842 = f_rx_msb ? _4841 : _4838;
    assign _4832 = f_rx_sr[6:0];
    assign _4834 = { _4832,
                     _1610 };
    assign _4830 = f_rx_sr[7:1];
    assign _4831 = { _1610,
                     _4830 };
    assign _4835 = f_rx_msb ? _4834 : _4831;
    assign _5932 = f_a_rx_op == _1779;
    assign _5934 = _5932 ? _2829 : f_rx_msb;
    assign _5930 = f_a_rx_op == _1778;
    assign _5936 = _5930 ? _1610 : _5934;
    assign _5937 = f_act_en ? _5936 : f_rx_msb;
    assign _303 = _5937;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_rx_msb <= _1610;
        else
            f_rx_msb <= _303;
    end
    assign _4828 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4823 = f_rx_n[2:0];
    assign _4824 = _1618 - _4823;
    always @* begin
        case (_4824)
        0:
            _4878 = _4828;
        1:
            _4878 = _4835;
        2:
            _4878 = _4842;
        3:
            _4878 = _4849;
        4:
            _4878 = _4856;
        5:
            _4878 = _4863;
        6:
            _4878 = _4870;
        default:
            _4878 = _4877;
        endcase
    end
    assign _5955 = _5534[3:0];
    assign _5954 = f_rx_sr[3:0];
    assign _5956 = { _5954,
                     _5955 };
    assign _5952 = _5534[1:0];
    assign _5951 = f_rx_sr[5:0];
    assign _5953 = { _5951,
                     _5952 };
    assign _5949 = _5534[0:0];
    assign _5948 = f_rx_sr[6:0];
    assign _5950 = { _5948,
                     _5949 };
    always @* begin
        case (_5528)
        0:
            _5957 = _5950;
        1:
            _5957 = _5953;
        2:
            _5957 = _5956;
        default:
            _5957 = _5534;
        endcase
    end
    assign _5945 = f_rx_sr[7:4];
    assign _5944 = _5534[3:0];
    assign _5946 = { _5944,
                     _5945 };
    assign _5942 = f_rx_sr[7:2];
    assign _5941 = _5534[1:0];
    assign _5943 = { _5941,
                     _5942 };
    assign _5939 = f_rx_sr[7:1];
    always @* begin
        case (_5528)
        0:
            _5533 = _3020;
        1:
            _5533 = _4552;
        2:
            _5533 = _4553;
        default:
            _5533 = _1785;
        endcase
    end
    assign _5516 = _5514[7:4];
    assign _5517 = { _2783,
                     _5516 };
    assign _5512 = _5510[7:2];
    assign _5513 = { _4269,
                     _5512 };
    assign _5508 = _5506[7:1];
    assign _5509 = { _1610,
                     _5508 };
    assign _305 = host_rx_inv;
    assign _5503 = { _305,
                     _305 };
    assign _5504 = { _5503,
                     _5503 };
    assign _5505 = { _5504,
                     _5504 };
    assign _5506 = f_pins_s ^ _5505;
    assign _5502 = _5499[0:0];
    assign _5510 = _5502 ? _5509 : _5506;
    assign _5501 = _5499[1:1];
    assign _5514 = _5501 ? _5513 : _5510;
    assign _5500 = _5499[2:2];
    assign _5518 = _5500 ? _5517 : _5514;
    assign _5534 = _5518 & _5533;
    assign _5938 = _5534[0:0];
    assign _5940 = { _5938,
                     _5939 };
    always @* begin
        case (_5528)
        0:
            _5947 = _5940;
        1:
            _5947 = _5943;
        2:
            _5947 = _5946;
        default:
            _5947 = _5534;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5958 = f_rx_sr;
        1:
            _5958 = _5947;
        2:
            _5958 = _5957;
        default:
            _5958 = f_rx_sr;
        endcase
    end
    assign _5959 = f_act_en ? _5958 : f_rx_sr;
    assign _306 = _5959;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_rx_sr <= _1787;
        else
            f_rx_sr <= _306;
    end
    assign _4879 = f_partial ? _4878 : f_rx_sr;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_eng_d <= _1787;
        else
            f_eng_d <= _4879;
    end
    assign _5925 = f_eng_wait & f_eng_push;
    assign _5988 = _5925 ? f_eng_wait : _1610;
    assign _5919 = ~ f_eng_wait;
    assign _5920 = _5919 & f_eng_push;
    assign _5986 = _5920 ? _2829 : f_eng_wait;
    assign _5975 = _5973[3:0];
    assign _5526 = _308[4:3];
    assign _308 = host_rx_group;
    assign _5523 = _308[2:0];
    assign _5499 = _5498[2:0];
    assign _5524 = _5499 == _5523;
    assign _5527 = _5524 ? _5526 : _4269;
    assign _5497 = _310[39:35];
    assign _5496 = _310[34:30];
    assign _5495 = _310[29:25];
    assign _5494 = _310[24:20];
    assign _5493 = _310[19:15];
    assign _5492 = _310[14:10];
    assign _5491 = _310[9:5];
    assign _310 = host_rx_map;
    assign _5490 = _310[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5498 = _5490;
        1:
            _5498 = _5491;
        2:
            _5498 = _5492;
        3:
            _5498 = _5493;
        4:
            _5498 = _5494;
        5:
            _5498 = _5495;
        6:
            _5498 = _5496;
        default:
            _5498 = _5497;
        endcase
    end
    assign _5519 = _5498[4:3];
    assign _5521 = _5519 == _4269;
    assign _5522 = ~ _5521;
    assign _5528 = _5522 ? _5519 : _5527;
    always @* begin
        case (_5528)
        0:
            _5972 = _3748;
        1:
            _5972 = _4329;
        2:
            _5972 = _4341;
        default:
            _5972 = _4365;
        endcase
    end
    assign _5967 = { gnd,
                     f_rx_n };
    assign _5973 = _5967 + _5972;
    assign _5974 = _4365 < _5973;
    assign _5977 = _5974 ? _1971 : _5975;
    assign _5963 = f_a_rx_op == _3270;
    assign _5965 = _5963 ? _2783 : f_rx_n;
    assign _5961 = f_a_rx_op == _1779;
    assign _5978 = _5961 ? _5977 : _5965;
    assign _5960 = f_a_rx_op == _1778;
    assign _5979 = _5960 ? _5977 : _5978;
    assign _5980 = f_act_en ? _5979 : f_rx_n;
    assign _311 = _5980;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_rx_n <= _2783;
        else
            f_rx_n <= _311;
    end
    assign _3086 = f_rx_n == _2783;
    assign _3087 = ~ _3086;
    assign _3079 = f_w_rx_pin[0:0];
    assign _3078 = ~ f_entry_now;
    assign f_partial = _3078 & _3079;
    assign _3081 = ~ f_partial;
    assign _3088 = _3081 | _3087;
    assign _2684 = f_w_rx_op == _3270;
    assign _2676 = f_w_rx_pin[2:2];
    assign _2677 = _507 & _2676;
    assign _2685 = _2677 & _2684;
    assign f_tb_store = _2685 & _1749;
    assign _3076 = ~ f_tb_store;
    assign f_a_rx_op = f_entry_now ? _4269 : f_w_rx_op;
    assign _3074 = f_a_rx_op == _3270;
    assign _3075 = f_act_en & _3074;
    assign _3077 = _3075 & _3076;
    assign _3089 = _3077 & _3088;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_eng_push <= _1610;
        else
            f_eng_push <= _3089;
    end
    assign _3098 = f_eng_wait | f_eng_push;
    assign _3095 = _3027 | _3030;
    assign _3096 = ~ _3095;
    assign _3094 = ~ _2995;
    assign _3097 = _3094 & _3096;
    assign _3099 = _3097 & _3098;
    assign _5989 = _3099 ? _5988 : _5986;
    assign _313 = host_rx_commit;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _5983 <= _1610;
        else
            _5983 <= f_viol_now;
    end
    assign _314 = _5983;
    assign _5984 = _314 & _313;
    assign _315 = _5984;
    assign _5991 = _315 ? _1610 : _5989;
    assign _316 = _5991;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_eng_wait <= _1610;
        else
            f_eng_wait <= _316;
    end
    assign _5997 = f_eng_wait ? _5923 : f_eng_d;
    assign _5916 = _3027 & _3030;
    assign _5995 = _5916 ? _3027 : _1610;
    assign _3028 = _393 & _414;
    assign _3029 = ~ _3028;
    assign _3030 = _2659 & _3029;
    assign _5910 = ~ _3027;
    assign _5911 = _5910 & _3030;
    assign _5993 = _5911 ? _2829 : _3027;
    assign _5996 = _3034 ? _5995 : _5993;
    assign _317 = _5996;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _3027 <= _1610;
        else
            _3027 <= _317;
    end
    assign _3033 = _3027 | _3030;
    assign _3032 = ~ _2995;
    assign _3034 = _3032 & _3033;
    assign _5999 = _3034 ? _5998 : _5997;
    assign _6000 = _2995 ? g_byte : _5999;
    assign _318 = _6000;
    assign _319 = _318;
    assign _4887 = { gnd,
                     _319 };
    assign _321 = host_tx_data;
    assign _323 = host_tx_mark;
    assign _4886 = { _323,
                     _321 };
    assign _4888 = _504 ? _4887 : _4886;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4902 <= _5084;
        else
            if (_4901)
                _4902 <= _4888;
    end
    assign _6005 = _4885 + _3748;
    assign _6002 = ~ f_tx_empty;
    assign _3577 = ~ _414;
    assign _3578 = _393 & _3577;
    assign _3579 = ~ _3578;
    assign _3580 = _3576 & _3579;
    assign _3570 = ~ _499;
    assign _3571 = _483 & _3570;
    assign _3572 = ~ _3571;
    assign _3573 = _3569 & _3572;
    assign _3581 = _3573 | _3580;
    assign _3533 = ~ f_tb_load;
    assign _3530 = f_a_tx_op == _1779;
    assign _3528 = f_a_tx_op == _1778;
    assign _3531 = _3528 | _3530;
    assign _3532 = f_act_en & _3531;
    assign _3534 = _3532 & _3533;
    assign _6001 = _3534 | _3581;
    assign _324 = _6001;
    assign _6003 = _324 & _6002;
    assign _6006 = _6003 ? _6005 : _4885;
    assign _325 = _6006;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _4885 <= _3746;
        else
            _4885 <= _325;
    end
    always @* begin
        case (_4885)
        0:
            _5089 = _4902;
        1:
            _5089 = _4908;
        2:
            _5089 = _4914;
        3:
            _5089 = _4920;
        4:
            _5089 = _4926;
        5:
            _5089 = _4932;
        6:
            _5089 = _4938;
        7:
            _5089 = _4944;
        8:
            _5089 = _4950;
        9:
            _5089 = _4956;
        10:
            _5089 = _4962;
        11:
            _5089 = _4968;
        12:
            _5089 = _4974;
        13:
            _5089 = _4980;
        14:
            _5089 = _4986;
        15:
            _5089 = _4992;
        16:
            _5089 = _4998;
        17:
            _5089 = _5004;
        18:
            _5089 = _5010;
        19:
            _5089 = _5016;
        20:
            _5089 = _5022;
        21:
            _5089 = _5028;
        22:
            _5089 = _5034;
        23:
            _5089 = _5040;
        24:
            _5089 = _5046;
        25:
            _5089 = _5052;
        26:
            _5089 = _5058;
        27:
            _5089 = _5064;
        28:
            _5089 = _5070;
        29:
            _5089 = _5076;
        30:
            _5089 = _5082;
        default:
            _5089 = _5088;
        endcase
    end
    assign _5090 = _5089[7:0];
    assign _5785 = ~ _414;
    assign _5786 = _393 & _5785;
    assign _5787 = _5786 ? _270 : _5090;
    assign _5789 = _3556 ? _1785 : _5787;
    assign _6013 = g_byte_0[7:1];
    assign _6014 = { _2973,
                     _6013 };
    assign _6011 = g_byte_0[6:0];
    assign _6012 = { _6011,
                     _2973 };
    assign _6015 = _328 ? _6014 : _6012;
    assign _6016 = _2596 ? _6015 : _6010;
    assign _6017 = _2587 ? _6016 : _6010;
    assign _6018 = _2567 ? _6017 : _6010;
    assign _6019 = _2982 ? _6010 : _6018;
    assign _6007 = g_data_left ? _5790 : g_byte_0;
    assign _6008 = _2566 ? g_byte_0 : _6007;
    assign _6009 = _2641 ? _6008 : g_byte_0;
    assign _6010 = _2633 ? _6009 : g_byte_0;
    assign _6020 = _2558 ? _6019 : _6010;
    assign _326 = _6020;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_byte_0 <= _1787;
        else
            g_byte_0 <= _326;
    end
    assign _5790 = _3551 ? _5789 : g_byte_0;
    assign _5791 = _5790[0:0];
    assign _5799 = { _5791,
                     _5792,
                     _5793,
                     _5794,
                     _5795,
                     _5796,
                     _5797,
                     _5798 };
    assign _328 = host_lane1_lsb_first;
    assign _5800 = _328 ? _5790 : _5799;
    assign _5801 = _5800[0:0];
    always @* begin
        case (g_bitpos)
        0:
            _5809 = _5801;
        1:
            _5809 = _5802;
        2:
            _5809 = _5803;
        3:
            _5809 = _5804;
        4:
            _5809 = _5805;
        5:
            _5809 = _5806;
        6:
            _5809 = _5807;
        default:
            _5809 = _5808;
        endcase
    end
    assign _330 = host_lane1_crc_inv;
    assign _332 = host_lane1_init;
    assign _6056 = g_crc_0[30:0];
    assign _6058 = { _6056,
                     _1610 };
    assign _6049 = g_crc_0[31:31];
    assign _6050 = _2973 ^ _6049;
    assign _6052 = _6050 ? _334 : _3343;
    assign _6046 = g_crc_0[30:0];
    assign _6048 = { _6046,
                     _1610 };
    assign _6053 = _6048 ^ _6052;
    assign _6042 = g_cnt[5:0];
    assign _6043 = _6042 < _360;
    assign _6044 = ~ _6043;
    assign _6037 = g_cnt[15:6];
    assign _6039 = _6037 == _1622;
    assign _6040 = ~ _6039;
    assign _6036 = ~ _386;
    assign _6041 = _6036 | _6040;
    assign _6045 = _6041 | _6044;
    assign _6054 = _6045 ? _6053 : _6035;
    assign _6055 = _2587 ? _6054 : _6035;
    assign _6059 = _5344 ? _6058 : _6055;
    assign _6060 = _2567 ? _6059 : _6035;
    assign _6061 = _2982 ? _6035 : _6060;
    assign _334 = host_lane1_poly;
    assign _6027 = g_crc_0[31:31];
    assign _6028 = _5811 ^ _6027;
    assign _6030 = _6028 ? _334 : _3343;
    assign _6024 = g_crc_0[30:0];
    assign _6026 = { _6024,
                     _1610 };
    assign _6031 = _6026 ^ _6030;
    assign _6021 = g_crc_0[30:0];
    assign _6023 = { _6021,
                     _1610 };
    assign _6032 = g_data_left ? _6031 : _6023;
    assign _6033 = _2566 ? g_crc_0 : _6032;
    assign _6034 = _2641 ? _6033 : g_crc_0;
    assign _6035 = _2633 ? _6034 : g_crc_0;
    assign _6062 = _2558 ? _6061 : _6035;
    assign _6063 = _2604 ? _332 : _6062;
    assign _6065 = _2933 ? _3343 : _6063;
    assign _335 = _6065;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_crc_0 <= _3343;
        else
            g_crc_0 <= _335;
    end
    assign _5348 = g_crc_0[31:31];
    assign _5349 = _5348 ^ _330;
    assign _5810 = g_data_left ? _5809 : _5349;
    assign _5811 = _2566 ? _2979 : _5810;
    assign _6303 = _5811 == g_last_0;
    assign _6301 = g_run == _1618;
    assign _6302 = ~ _6301;
    assign _6304 = _6302 & _6303;
    assign _6308 = _6304 ? _6307 : _2924;
    assign _6299 = _396 == _1779;
    assign _6313 = _6299 ? _6312 : _6308;
    assign _6314 = _2641 ? _6313 : g_run;
    assign _2554 = f_strobes[7:7];
    assign _2553 = f_strobes[6:6];
    assign _2552 = f_strobes[5:5];
    assign _2551 = f_strobes[4:4];
    assign _2550 = f_strobes[3:3];
    assign _2549 = f_strobes[2:2];
    assign _2548 = f_strobes[1:1];
    assign _2547 = f_strobes[0:0];
    assign _337 = host_lane1_samp_dly;
    always @* begin
        case (_337)
        0:
            f_samp1 = _2547;
        1:
            f_samp1 = _2548;
        2:
            f_samp1 = _2549;
        3:
            f_samp1 = _2550;
        4:
            f_samp1 = _2551;
        5:
            f_samp1 = _2552;
        6:
            f_samp1 = _2553;
        default:
            f_samp1 = _2554;
        endcase
    end
    assign _2544 = ~ _2538;
    assign _2545 = _2541 & _2544;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2541 <= _1610;
        else
            _2541 <= _2538;
    end
    assign _2542 = ~ _2541;
    assign _2534 = _574[7:7];
    assign _2533 = _574[6:6];
    assign _2532 = _574[5:5];
    assign _2531 = _574[4:4];
    assign _2530 = _574[3:3];
    assign _2529 = _574[2:2];
    assign _2528 = _574[1:1];
    assign _2527 = _574[0:0];
    assign _339 = host_lane1_clk_pin;
    always @* begin
        case (_339)
        0:
            _2535 = _2527;
        1:
            _2535 = _2528;
        2:
            _2535 = _2529;
        3:
            _2535 = _2530;
        4:
            _2535 = _2531;
        5:
            _2535 = _2532;
        6:
            _2535 = _2533;
        default:
            _2535 = _2534;
        endcase
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2538 <= _1610;
        else
            _2538 <= _2535;
    end
    assign _2543 = _2538 & _2542;
    assign _341 = host_lane1_clk_edge;
    assign _2546 = _341 ? _2545 : _2543;
    assign _2556 = _2365 ? f_samp1 : _2546;
    assign _2628 = g_ph == _1732;
    assign _2625 = ~ _2502;
    assign _2624 = ~ _2496;
    assign _2626 = _2624 & _2625;
    assign _2629 = _2626 & _2628;
    assign _2630 = _2397 ? vdd : _2629;
    assign _2623 = ~ _2393;
    assign _2631 = _2623 & _2630;
    assign _2632 = _2366 ? _2556 : _2631;
    assign _2621 = ~ _414;
    assign _6296 = ~ _1938;
    assign _1936 = f_pkt_addr1 < _1889;
    assign _1937 = ~ _1936;
    assign _1931 = { gnd,
                     _1928 };
    assign _343 = host_pkt1_start;
    assign _1930 = { gnd,
                     _343 };
    assign f_pkt_addr1 = _1930 + _1931;
    assign _1933 = f_pkt_addr1[12:12];
    assign _1934 = ~ _1933;
    assign _345 = host_pkt1_len;
    assign _6078 = 12'b000000000001;
    assign _6079 = _1928 + _6078;
    assign _6076 = _1928 + _6078;
    assign _6074 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6077 = _6074 ? _6076 : _1928;
    assign _1940 = _393 & _414;
    assign _1944 = _1940 & f_pkt_wv1;
    assign f_pkt_wr1 = f_pkt_g1 & _1944;
    assign _6067 = f_pkt_wr1 ? _1610 : f_pkt_wv1;
    assign _6069 = f_pkt_acc1 ? _2829 : _6067;
    assign _6071 = f_spec_we ? _1610 : _6069;
    assign _346 = _6071;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_wv1 <= _1610;
        else
            f_pkt_wv1 <= _346;
    end
    assign _2662 = ~ f_pkt_wv1;
    assign _2664 = _2662 | f_pkt_wr1;
    assign _2660 = _393 & _414;
    assign _2654 = ~ g_rx_push;
    assign _2648 = g_bitpos + _2924;
    assign _2643 = ~ _2566;
    assign g_tx_bit_0 = _2633 & _2641;
    assign _2644 = g_tx_bit_0 & _2643;
    assign _2645 = _2644 & g_data_left;
    assign _2646 = _2596 | _2645;
    assign _2649 = _2646 ? _2648 : g_bitpos;
    assign _2651 = _2649 == _1618;
    assign _2652 = ~ _2651;
    assign _2614 = ~ _368;
    assign _2613 = _2612 & _414;
    assign _2615 = _2613 & _2614;
    assign _2653 = _2615 & _2652;
    assign _2655 = _2653 & _2654;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2658 <= _1610;
        else
            _2658 <= _2655;
    end
    assign _2605 = _2604 & _368;
    assign _2606 = ~ _2605;
    assign _2601 = g_bitpos == _3628;
    assign g_rx_push = _2596 & _2601;
    assign _2607 = g_rx_push & _2606;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_push_r <= _1610;
        else
            g_push_r <= _2607;
    end
    assign _2659 = g_push_r | _2658;
    assign f_pkt_push1 = _2659 & _2660;
    assign _2665 = f_pkt_push1 & _2664;
    assign f_pkt_acc1 = _2665 & _1938;
    assign _6080 = f_pkt_acc1 ? _6079 : _6077;
    assign _6082 = _6073 ? _1794 : _6080;
    assign _347 = _6082;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1928 <= _1794;
        else
            _1928 <= _347;
    end
    assign _1929 = _1928 < _345;
    assign _1935 = _1929 & _1934;
    assign _1938 = _1935 & _1937;
    assign _1924 = ~ _1923;
    assign _1919 = ~ _1918;
    assign _1914 = _1911 | _1913;
    assign _6090 = _6073 ? _2829 : _1908;
    assign _6092 = _6088 ? _1610 : _6090;
    assign _348 = _6092;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1908 <= _1610;
        else
            _1908 <= _348;
    end
    assign _1904 = ~ _414;
    assign _1905 = _393 & _1904;
    assign _1909 = _1905 & _1908;
    assign _1915 = _1909 & _1914;
    assign _1920 = _1915 & _1919;
    assign _1925 = _1920 & _1924;
    assign f_pkt_tx_req1 = _1925 & _1938;
    assign _1945 = f_pkt_tx_req1 | _1944;
    assign _1901 = f_pkt_tx_req0 | _1898;
    assign _1902 = ~ _1901;
    assign _1903 = _1852 & _1902;
    assign f_pkt_g1 = _1903 & _1945;
    assign _6093 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6095 = _6073 ? _1610 : _6093;
    assign _6097 = _6088 ? _1610 : _6095;
    assign _349 = _6097;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1923 <= _1610;
        else
            _1923 <= _349;
    end
    assign _6289 = _1923 ? _2829 : _1918;
    assign _350 = _1918;
    assign _3555 = ~ _350;
    assign _3553 = ~ _414;
    assign _3554 = _393 & _3553;
    assign _3556 = _3554 ? _3555 : f_tx_empty;
    assign _3575 = ~ _3556;
    assign _6105 = g_bitpos + _2924;
    assign _2592 = g_cnt[5:0];
    assign _2593 = _2592 < _358;
    assign _2594 = ~ _2593;
    assign _2588 = g_cnt[15:6];
    assign _2590 = _2588 == _1622;
    assign _2591 = ~ _2590;
    assign _2595 = _2591 | _2594;
    assign _2596 = _2587 & _2595;
    assign _6106 = _2596 ? _6105 : _6103;
    assign _6107 = _2587 ? _6106 : _6103;
    assign _6108 = _2567 ? _6107 : _6103;
    assign _6109 = _2982 ? _6103 : _6108;
    assign _6099 = g_bitpos + _2924;
    assign _6100 = g_data_left ? _6099 : g_bitpos;
    assign _6101 = _2566 ? g_bitpos : _6100;
    assign _6102 = _2641 ? _6101 : g_bitpos;
    assign _6103 = _2633 ? _6102 : g_bitpos;
    assign _6110 = _2558 ? _6109 : _6103;
    assign _6112 = _2604 ? _1618 : _6110;
    assign _351 = _6112;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_bitpos <= _1618;
        else
            g_bitpos <= _351;
    end
    assign _3550 = g_bitpos == _1618;
    assign _6128 = _6127 ? _6125 : g_lim;
    assign _6129 = g_len_cap ? _6128 : g_lim;
    assign _352 = _6129;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_lim <= _1787;
        else
            g_lim <= _352;
    end
    assign _2584 = { _1787,
                     g_lim };
    assign _354 = host_lane1_frame_bits;
    assign _6120 = g_sr[3:0];
    assign _356 = host_lane1_len_max;
    assign _6121 = _356 < _6120;
    assign _6122 = _6121 ? _356 : _6120;
    assign _6124 = { _1610,
                     _6122,
                     _1618 };
    assign _358 = host_lane1_skip;
    assign _6118 = { _4269,
                     _358 };
    assign _6125 = _6118 + _6124;
    assign _6126 = { _1787,
                     _6125 };
    assign _6127 = _6126 < _354;
    assign _6150 = _6127 ? _2829 : g_len_known;
    assign _360 = host_lane1_len_pos;
    assign _6136 = g_cnt[5:0];
    assign _6137 = _6136 == _360;
    assign _6132 = g_cnt[15:6];
    assign _6134 = _6132 == _1622;
    assign _6130 = ~ _386;
    assign _362 = host_lane1_len_en;
    assign _6131 = _362 & _6130;
    assign _6135 = _6131 & _6134;
    assign _6138 = _6135 & _6137;
    assign _6140 = _6138 ? _2829 : g_len_cap;
    assign _6141 = _2587 ? _6140 : g_len_cap;
    assign _6142 = _2567 ? _6141 : g_len_cap;
    assign _6143 = _2982 ? g_len_cap : _6142;
    assign _6144 = _2558 ? _6143 : g_len_cap;
    assign _6146 = g_len_cap ? _1610 : _6144;
    assign _6148 = _2604 ? _1610 : _6146;
    assign _363 = _6148;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_len_cap <= _1610;
        else
            g_len_cap <= _363;
    end
    assign _6151 = g_len_cap ? _6150 : g_len_known;
    assign _6153 = _2604 ? _1610 : _6151;
    assign _364 = _6153;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_len_known <= _1610;
        else
            g_len_known <= _364;
    end
    assign _2585 = g_len_known ? _2584 : _354;
    assign _6278 = g_cnt + _7002;
    assign _2572 = ~ g_hunt;
    assign _2568 = _2558 & _2567;
    assign _2573 = _2568 & _2572;
    assign _2587 = _2573 & g_data_left;
    assign _6279 = _2587 ? _6278 : _6276;
    assign _6280 = _2567 ? _6279 : _6276;
    assign _6281 = _2982 ? _6276 : _6280;
    assign _6272 = g_cnt + _7002;
    assign _6273 = g_data_left ? _6272 : g_cnt;
    assign _6274 = _2566 ? g_cnt : _6273;
    assign _366 = host_lane1_crc_width;
    assign _6263 = g_left - _5367;
    assign _5342 = ~ g_data_left;
    assign _368 = host_lane1_align;
    assign _6252 = _414 & _368;
    assign _370 = host_lane1_sync_mask;
    assign _372 = host_lane1_sync;
    assign _6155 = _399 == _1778;
    assign _6156 = _6155 ? _2378 : g_prev;
    assign _6157 = _2558 ? _6156 : g_prev;
    assign _6159 = _2604 ? _2829 : _6157;
    assign _373 = _6159;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_prev <= vdd;
        else
            g_prev <= _373;
    end
    assign _2972 = _2378 == g_prev;
    assign _6161 = _6160 ? _2378 : _2968;
    assign _6162 = _2558 ? _2968 : _6161;
    assign _374 = _6162;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2968 <= _1610;
        else
            _2968 <= _374;
    end
    assign _2964 = ~ _2476;
    assign _2475 = ~ g_slip;
    assign _2470 = _2467[17:0];
    assign _2466 = 19'b0000000000000000000;
    assign _2464 = _2404 + _2406;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2467 <= _2466;
        else
            _2467 <= _2464;
    end
    assign _2468 = _2467[18:18];
    assign _2469 = ~ _2468;
    assign _2471 = { _2469,
                     _2470 };
    assign _2462 = _2454[17:0];
    assign _2460 = _2454[18:18];
    assign _2461 = ~ _2460;
    assign _2463 = { _2461,
                     _2462 };
    assign _2472 = _2463 < _2471;
    assign _2457 = _2454[17:0];
    assign _2452 = ~ _2432;
    assign _2451 = ~ _2450;
    assign _2453 = _2451 & _2452;
    assign _2447 = { gnd,
                     g_ph };
    assign _2440 = g_ph == _1732;
    assign _2441 = { _2440,
                     _2440 };
    assign _2442 = { _2441,
                     _2441 };
    assign _2443 = { _2442,
                     _2442 };
    assign _2444 = { _2443,
                     _2443 };
    assign _2445 = { _2444,
                     _2440 };
    assign _2438 = { gnd,
                     _2437 };
    assign _2446 = _2438 | _2445;
    assign _2431 = ~ _2430;
    assign _6231 = ~ g_hoff;
    assign _6228 = _1911 & _2385;
    assign _6229 = _6228 & _2387;
    assign _6230 = _6229 ? _2430 : g_hoff;
    assign _2498 = _2482 < g_ph;
    assign _2499 = ~ _2498;
    assign _2437 = g_ph - _7002;
    assign _6213 = g_ph + _7002;
    assign _6214 = _2502 ? _6213 : g_ph;
    assign _6215 = _2496 ? _2437 : _6214;
    assign _6217 = _2397 ? _1732 : _6215;
    assign _6218 = _2393 ? _2482 : _6217;
    assign _6220 = _6218 + _7002;
    assign _6196 = _6192 == _1687;
    assign _6188 = { gnd,
                     _382 };
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6191 <= _1687;
        else
            _6191 <= _6188;
    end
    assign _6183 = 17'b00000000000000001;
    assign _6182 = { gnd,
                     _382 };
    assign _6184 = _6182 - _6183;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6187 <= _1687;
        else
            _6187 <= _6184;
    end
    assign _376 = host_lane1_div_frac;
    assign _6200 = { gnd,
                     _376 };
    assign _6202 = _6201[7:0];
    assign _6203 = _6198 ? _6202 : _6171;
    assign _6204 = _6168 ? _6203 : _6171;
    assign _6206 = _2604 ? _1787 : _6204;
    assign _377 = _6206;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6171 <= _1787;
        else
            _6171 <= _377;
    end
    assign _6199 = { gnd,
                     _6171 };
    assign _6201 = _6199 + _6200;
    assign _6207 = _6201[8:8];
    assign _6208 = _6198 ? _6207 : g_extra;
    assign _6209 = _6168 ? _6208 : g_extra;
    assign _6211 = _2604 ? _1610 : _6209;
    assign _378 = _6211;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_extra <= _1610;
        else
            g_extra <= _378;
    end
    assign _6192 = g_extra ? _6191 : _6187;
    assign _6178 = { gnd,
                     g_ph };
    assign _6193 = _6178 == _6192;
    assign _2501 = _2476 & _2500;
    assign _2502 = _2501 & g_hoff;
    assign _6176 = ~ _2502;
    assign _2495 = ~ g_hoff;
    assign _2494 = _2476 & _2493;
    assign _2496 = _2494 & _2495;
    assign _6175 = ~ _2496;
    assign _6177 = _6175 & _6176;
    assign _6194 = _6177 & _6193;
    assign _2395 = ~ _2387;
    assign _2396 = _1911 | _2395;
    assign _2397 = _2385 & _2396;
    assign _6197 = _2397 ? _6196 : _6194;
    assign _6173 = ~ _2393;
    assign _6172 = ~ _2366;
    assign _6174 = _6172 & _6173;
    assign _6198 = _6174 & _6197;
    assign _6222 = _6198 ? _1732 : _6220;
    assign _6167 = ~ _2366;
    assign _6164 = _1911 & _2385;
    assign _6163 = _1913 | _1105;
    assign _6165 = _6163 | _6164;
    assign _6166 = _6165 | _2619;
    assign _6168 = _6166 & _6167;
    assign _6223 = _6168 ? _6222 : g_ph;
    assign _6225 = _2604 ? _1732 : _6223;
    assign _379 = _6225;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_ph <= _1732;
        else
            g_ph <= _379;
    end
    assign _2497 = g_ph < _2482;
    assign _2425 = _2104[7:7];
    assign _2424 = _2104[6:6];
    assign _2423 = _2104[5:5];
    assign _2422 = _2104[4:4];
    assign _2421 = _2104[3:3];
    assign _2420 = _2104[2:2];
    assign _2419 = _2104[1:1];
    assign _2418 = _2104[0:0];
    always @* begin
        case (_401)
        0:
            _2426 = _2418;
        1:
            _2426 = _2419;
        2:
            _2426 = _2420;
        3:
            _2426 = _2421;
        4:
            _2426 = _2422;
        5:
            _2426 = _2423;
        6:
            _2426 = _2424;
        default:
            _2426 = _2425;
        endcase
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2429 <= _1610;
        else
            _2429 <= _2426;
    end
    assign _2430 = _2429 == _2378;
    assign _2449 = ~ g_hoff;
    assign _2450 = _2449 & _2430;
    assign _2500 = _2450 ? _2499 : _2497;
    assign _2491 = _2454[17:0];
    assign _2489 = _2454[18:18];
    assign _2490 = ~ _2489;
    assign _2492 = { _2490,
                     _2491 };
    assign _2487 = _2484[17:0];
    assign _2478 = _382[15:1];
    assign _2479 = { _1610,
                     _2478 };
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2482 <= _1732;
        else
            _2482 <= _2479;
    end
    assign _2484 = { gnd,
                     _2482,
                     _1778 };
    assign _2485 = _2484[18:18];
    assign _2486 = ~ _2485;
    assign _2488 = { _2486,
                     _2487 };
    assign _2493 = _2488 < _2492;
    assign _6226 = _2493 | _2500;
    assign _6227 = _2476 & _6226;
    assign _6232 = _6227 ? _6231 : _6230;
    assign _6233 = _2393 ? _2430 : _6232;
    assign _6235 = _2604 ? _1610 : _6233;
    assign _380 = _6235;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_hoff <= _1610;
        else
            g_hoff <= _380;
    end
    assign _2432 = g_hoff & _2431;
    assign _2448 = _2432 ? _2447 : _2446;
    assign _2454 = { _2448,
                     _2453,
                     vdd };
    assign _2455 = _2454[18:18];
    assign _2456 = ~ _2455;
    assign _2458 = { _2456,
                     _2457 };
    assign _2413 = _2410[17:0];
    assign _2406 = { _1618,
                     _382 };
    assign _382 = host_lane1_div_int;
    assign _2402 = _382[15:1];
    assign _2404 = { _4269,
                     _2402,
                     _4269 };
    assign _2407 = _2404 - _2406;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2410 <= _2466;
        else
            _2410 <= _2407;
    end
    assign _2411 = _2410[18:18];
    assign _2412 = ~ _2411;
    assign _2414 = { _2412,
                     _2413 };
    assign _2459 = _2414 < _2458;
    assign _2473 = _2459 & _2472;
    assign _1105 = g_mode == _3270;
    assign _2399 = _1913 | _1105;
    assign _2398 = _2385 & _2387;
    assign _2400 = _2398 & _2399;
    assign _2474 = _2400 & _2473;
    assign _2476 = _2474 & _2475;
    assign _6160 = _2476 | _2393;
    assign _6237 = _6160 ? _2829 : _2962;
    assign _6239 = _2558 ? _1610 : _6237;
    assign _6241 = _2604 ? _1610 : _6239;
    assign _383 = _6241;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2962 <= _1610;
        else
            _2962 <= _383;
    end
    assign _2958 = ~ _2366;
    assign _2959 = _2387 & _2958;
    assign _2963 = _2959 & _2962;
    assign _2965 = _2963 & _2964;
    assign _2969 = _2965 ? _2968 : _2378;
    assign _2957 = _399 == _1778;
    assign _2973 = _2957 ? _2972 : _2969;
    assign _6242 = _2567 ? _5318 : g_sr;
    assign _6243 = _2982 ? g_sr : _6242;
    assign _6244 = _2558 ? _6243 : g_sr;
    assign _6246 = _2604 ? _1732 : _6244;
    assign _384 = _6246;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_sr <= _1732;
        else
            g_sr <= _384;
    end
    assign _5317 = g_sr[14:0];
    assign _5318 = { _5317,
                     _2973 };
    assign _5319 = _5318 ^ _372;
    assign _5320 = _5319 & _370;
    assign _5322 = _5320 == _1732;
    assign _386 = host_lane1_crc_resid;
    assign _5312 = ~ _386;
    assign _5313 = _5312 | g_hunt;
    assign _5323 = _5313 & _5322;
    assign _6248 = _5323 ? _1610 : g_hunt;
    assign _6249 = _2567 ? _6248 : g_hunt;
    assign _6250 = _2982 ? g_hunt : _6249;
    assign _6251 = _2558 ? _6250 : g_hunt;
    assign _6253 = _2604 ? _6252 : _6251;
    assign _387 = _6253;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_hunt <= _1610;
        else
            g_hunt <= _387;
    end
    assign _5340 = ~ g_hunt;
    assign _5339 = _2558 & _2567;
    assign _5341 = _5339 & _5340;
    assign _5343 = _5341 & _5342;
    assign _5344 = _5343 & _2640;
    assign _6264 = _5344 ? _6263 : _6261;
    assign _2567 = ~ _2566;
    assign _6265 = _2567 ? _6264 : _6261;
    assign _6266 = _2982 ? _6261 : _6265;
    assign _6257 = g_left - _5367;
    assign _6258 = g_data_left ? g_left : _6257;
    assign _6259 = _2566 ? g_left : _6258;
    assign _6260 = _2641 ? _6259 : g_left;
    assign _6261 = _2633 ? _6260 : g_left;
    assign _6267 = _2558 ? _6266 : _6261;
    assign _6268 = _6255 ? _366 : _6267;
    assign _6270 = _2604 ? _1758 : _6268;
    assign _388 = _6270;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_left <= _1758;
        else
            g_left <= _388;
    end
    assign _2639 = g_left == _1758;
    assign _2640 = ~ _2639;
    assign _2634 = _2566 | g_data_left;
    assign _2641 = _2634 | _2640;
    assign _6275 = _2641 ? _6274 : g_cnt;
    assign _6276 = _2633 ? _6275 : g_cnt;
    assign _6282 = _2558 ? _6281 : _6276;
    assign _6284 = _2604 ? _1732 : _6282;
    assign _389 = _6284;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_cnt <= _1732;
        else
            g_cnt <= _389;
    end
    assign g_data_left = g_cnt < _2585;
    assign _3547 = ~ _2566;
    assign _3548 = _3547 & g_data_left;
    assign _3551 = _3548 & _3550;
    assign _3574 = _2633 & _3551;
    assign _3576 = _3574 & _3575;
    assign _6285 = ~ _414;
    assign _6286 = _393 & _6285;
    assign _6287 = _6286 & _3576;
    assign _6291 = _6287 ? _1610 : _6289;
    assign _6073 = f_lane_cmd == _3630;
    assign _6293 = _6073 ? _1610 : _6291;
    assign _6086 = f_lane_cmd == _2894;
    assign _6084 = f_lane_cmd == _3629;
    assign _6087 = _6084 | _6086;
    assign _6088 = _6087 | _542;
    assign _6295 = _6088 ? _1610 : _6293;
    assign _390 = _6295;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1918 <= _1610;
        else
            _1918 <= _390;
    end
    assign _6297 = _1918 | _6296;
    assign _391 = _6297;
    assign _2616 = ~ _414;
    assign _393 = host_pkt1_en;
    assign _2617 = _393 & _2616;
    assign _1911 = g_mode == _1778;
    assign _2618 = _1911 & _2617;
    assign _2619 = _2618 & _391;
    assign _2620 = _1913 | _2619;
    assign _2622 = _2620 & _2621;
    assign _2633 = _2622 & _2632;
    assign _6315 = _2633 ? _6314 : g_run;
    assign _6333 = _2558 ? _6332 : _6315;
    assign _6335 = _2604 ? _1618 : _6333;
    assign _394 = _6335;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_run <= _1618;
        else
            g_run <= _394;
    end
    assign _2565 = g_run == _267;
    assign _396 = host_lane1_stuff;
    assign _2560 = _396 == _4269;
    assign _2561 = ~ _2560;
    assign _2566 = _2561 & _2565;
    assign _2982 = _2566 & _2981;
    assign _6348 = _2982 ? _6337 : _6347;
    assign _6337 = _2393 ? _1610 : g_slip;
    assign _6349 = _2558 ? _6348 : _6337;
    assign _6351 = _2604 ? _1610 : _6349;
    assign _397 = _6351;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_slip <= _1610;
        else
            g_slip <= _397;
    end
    assign _399 = host_lane1_code;
    assign _2387 = _399 == _1779;
    assign _2384 = ~ _2366;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2381 <= _1610;
        else
            _2381 <= _2378;
    end
    assign _2374 = _574[7:7];
    assign _2373 = _574[6:6];
    assign _2372 = _574[5:5];
    assign _2371 = _574[4:4];
    assign _2370 = _574[3:3];
    assign _2369 = _574[2:2];
    assign _2368 = _574[1:1];
    assign _2367 = _574[0:0];
    assign _401 = host_lane1_data_pin;
    always @* begin
        case (_401)
        0:
            _2375 = _2367;
        1:
            _2375 = _2368;
        2:
            _2375 = _2369;
        3:
            _2375 = _2370;
        4:
            _2375 = _2371;
        5:
            _2375 = _2372;
        6:
            _2375 = _2373;
        default:
            _2375 = _2374;
        endcase
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2378 <= _1610;
        else
            _2378 <= _2375;
    end
    assign _2382 = _2378 ^ _2381;
    assign _2383 = _414 & _2382;
    assign _2385 = _2383 & _2384;
    assign _2388 = _2385 & _2387;
    assign _2389 = _2388 & _1913;
    assign _2393 = _2389 & g_slip;
    assign _2394 = ~ _2393;
    assign _2526 = _2394 & _2525;
    assign _2365 = _414 & _412;
    assign _2366 = _404 | _2365;
    assign _2557 = _2366 ? _2556 : _2526;
    assign _2364 = _1913 & _414;
    assign _2558 = _2364 & _2557;
    assign _6415 = _2558 ? _6414 : _6361;
    assign _2612 = f_lane_cmd == _3629;
    assign _6417 = _2612 ? _4269 : _6415;
    assign _6255 = f_lane_cmd == _3628;
    assign _6424 = _6255 ? _6423 : _6417;
    assign _2604 = f_lane_cmd == _3630;
    assign _6431 = _2604 ? _6430 : _6424;
    assign _2932 = f_lane_cmd == _2894;
    assign _2933 = _2932 | _542;
    assign _6433 = _2933 ? _4269 : _6431;
    assign _402 = _6433;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_mode <= _4269;
        else
            g_mode <= _402;
    end
    assign _1913 = g_mode == _1779;
    assign _404 = host_lane1_clk_pin_en;
    assign _4583 = ~ _404;
    assign _406 = host_lane1_ck_en;
    assign _4581 = ~ _414;
    assign _4582 = _4581 & _406;
    assign _4584 = _4582 & _4583;
    assign _4586 = _4584 & _1913;
    assign _4590 = _4586 & g_ck_slot;
    assign _4591 = _4590 & _2557;
    assign f_strobe1 = _4591 & _4592;
    assign _4614 = ~ _2322;
    assign _4607 = _2323 & _4606;
    assign _6434 = _4607 ? _2331 : g_ck_slot_0;
    assign _4600 = _2889 | _2302;
    assign _4601 = _4600 | _2294;
    assign _4602 = _4601 | _2874;
    assign _6436 = _4602 ? _1610 : _6434;
    assign _407 = _6436;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_ck_slot_0 <= _1610;
        else
            g_ck_slot_0 <= _407;
    end
    assign _4605 = ~ _495;
    assign _409 = host_lane0_ck_en;
    assign _4603 = ~ _499;
    assign _4604 = _4603 & _409;
    assign _4606 = _4604 & _4605;
    assign _4608 = _4606 & _1862;
    assign _4612 = _4608 & g_ck_slot_0;
    assign _4613 = _4612 & _2247;
    assign f_strobe0 = _4613 & _4614;
    assign _6437 = f_strobe0 | f_strobe1;
    assign _410 = _6437;
    assign _6451 = f_strobes[6:0];
    assign _6452 = { _6451,
                     _410 };
    assign _412 = host_lane1_samp_lane;
    assign _414 = host_lane1_dir;
    assign _6446 = f_lane_cmd == _3630;
    assign _6447 = _6446 & _414;
    assign _6448 = _6447 & _412;
    assign _6442 = f_lane_cmd == _2924;
    assign _6443 = _6442 & _499;
    assign _6444 = _6443 & _491;
    assign _6449 = _6444 | _6448;
    assign _6439 = f_lane_cmd == _2894;
    assign _6440 = _6439 | _542;
    assign _6450 = _6440 | _6449;
    assign _415 = _6450;
    assign _6454 = _415 ? _1787 : _6452;
    assign _416 = _6454;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_strobes <= _1787;
        else
            f_strobes <= _416;
    end
    assign _2237 = f_strobes[0:0];
    assign _418 = host_lane0_samp_dly;
    always @* begin
        case (_418)
        0:
            f_samp0 = _2237;
        1:
            f_samp0 = _2238;
        2:
            f_samp0 = _2239;
        3:
            f_samp0 = _2240;
        4:
            f_samp0 = _2241;
        5:
            f_samp0 = _2242;
        6:
            f_samp0 = _2243;
        default:
            f_samp0 = _2244;
        endcase
    end
    assign _2231 = ~ _2225;
    assign _2232 = _2228 & _2231;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2228 <= _1610;
        else
            _2228 <= _2225;
    end
    assign _2229 = ~ _2228;
    assign _2221 = _574[7:7];
    assign _2220 = _574[6:6];
    assign _2219 = _574[5:5];
    assign _2218 = _574[4:4];
    assign _2217 = _574[3:3];
    assign _2216 = _574[2:2];
    assign _2215 = _574[1:1];
    assign _2214 = _574[0:0];
    assign _420 = host_lane0_clk_pin;
    always @* begin
        case (_420)
        0:
            _2222 = _2214;
        1:
            _2222 = _2215;
        2:
            _2222 = _2216;
        3:
            _2222 = _2217;
        4:
            _2222 = _2218;
        5:
            _2222 = _2219;
        6:
            _2222 = _2220;
        default:
            _2222 = _2221;
        endcase
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2225 <= _1610;
        else
            _2225 <= _2222;
    end
    assign _2230 = _2225 & _2229;
    assign _422 = host_lane0_clk_edge;
    assign _2233 = _422 ? _2232 : _2230;
    assign _2246 = _2049 ? f_samp0 : _2233;
    assign _2318 = g_ph_0 == _1732;
    assign _2315 = ~ _2189;
    assign _2314 = ~ _2183;
    assign _2316 = _2314 & _2315;
    assign _2319 = _2316 & _2318;
    assign _2320 = _2081 ? vdd : _2319;
    assign _2313 = ~ _2077;
    assign _2321 = _2313 & _2320;
    assign _2322 = _2050 ? _2246 : _2321;
    assign _2311 = ~ _499;
    assign _6693 = ~ _1892;
    assign _1885 = 7'b1000000;
    assign _6458 = _1885 < _424;
    assign _424 = host_spec_locs;
    assign _6456 = _424 == _1774;
    assign _6459 = _6456 | _6458;
    assign _6461 = _6459 ? _1885 : _424;
    assign _6462 = f_spec_we ? _6461 : _1887;
    assign _425 = _6462;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1887 <= _1885;
        else
            _1887 <= _425;
    end
    assign _1889 = { _1887,
                     _1758 };
    assign _1890 = f_pkt_addr0 < _1889;
    assign _1891 = ~ _1890;
    assign _1880 = { gnd,
                     _1877 };
    assign _427 = host_pkt0_start;
    assign _1879 = { gnd,
                     _427 };
    assign f_pkt_addr0 = _1879 + _1880;
    assign _1882 = f_pkt_addr0[12:12];
    assign _1883 = ~ _1882;
    assign _429 = host_pkt0_len;
    assign _6476 = _1877 + _6078;
    assign _6473 = _1877 + _6078;
    assign _6471 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6474 = _6471 ? _6473 : _1877;
    assign _1894 = _483 & _499;
    assign _1898 = _1894 & f_pkt_wv0;
    assign f_pkt_wr0 = f_pkt_g0 & _1898;
    assign _6464 = f_pkt_wr0 ? _1610 : f_pkt_wv0;
    assign _6466 = f_pkt_acc0 ? _2829 : _6464;
    assign _431 = host_spec_locs_we;
    assign f_spec_we = _431 & _564;
    assign _6468 = f_spec_we ? _1610 : _6466;
    assign _432 = _6468;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pkt_wv0 <= _1610;
        else
            f_pkt_wv0 <= _432;
    end
    assign _2352 = ~ f_pkt_wv0;
    assign _2354 = _2352 | f_pkt_wr0;
    assign _2350 = _483 & _499;
    assign f_pkt_push0 = _2349 & _2350;
    assign _2355 = f_pkt_push0 & _2354;
    assign f_pkt_acc0 = _2355 & _1892;
    assign _6477 = f_pkt_acc0 ? _6476 : _6474;
    assign _6479 = _6470 ? _1794 : _6477;
    assign _433 = _6479;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1877 <= _1794;
        else
            _1877 <= _433;
    end
    assign _1878 = _1877 < _429;
    assign _1884 = _1878 & _1883;
    assign _1892 = _1884 & _1891;
    assign _1873 = ~ _1872;
    assign _1868 = ~ _1867;
    assign _1863 = _1860 | _1862;
    assign _6487 = _6470 ? _2829 : _1857;
    assign _6489 = _6485 ? _1610 : _6487;
    assign _434 = _6489;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1857 <= _1610;
        else
            _1857 <= _434;
    end
    assign _1853 = ~ _499;
    assign _1854 = _483 & _1853;
    assign _1858 = _1854 & _1857;
    assign _1864 = _1858 & _1863;
    assign _1869 = _1864 & _1868;
    assign _1874 = _1869 & _1873;
    assign f_pkt_tx_req0 = _1874 & _1892;
    assign _1899 = f_pkt_tx_req0 | _1898;
    assign _1845 = ~ f_sweeping;
    assign _436 = host_rec_we;
    assign _1844 = _436 & _564;
    assign f_store_we = _1844 & _1845;
    assign _1848 = f_beat < _2894;
    assign f_fetch_rd = f_in_fetch & _1848;
    assign _1850 = f_fetch_rd | f_sweeping;
    assign _1851 = _1850 | f_store_we;
    assign _1852 = ~ _1851;
    assign f_pkt_g0 = _1852 & _1899;
    assign _6490 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6492 = _6470 ? _1610 : _6490;
    assign _6494 = _6485 ? _1610 : _6492;
    assign _437 = _6494;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1872 <= _1610;
        else
            _1872 <= _437;
    end
    assign _6686 = _1872 ? _2829 : _1867;
    assign _438 = _1867;
    assign _3544 = ~ _438;
    assign _3542 = ~ _499;
    assign _3543 = _483 & _3542;
    assign _3545 = _3543 ? _3544 : f_tx_empty;
    assign _3568 = ~ _3545;
    assign _6502 = g_bitpos_0 + _2924;
    assign _6503 = _2286 ? _6502 : _6500;
    assign _6504 = _2277 ? _6503 : _6500;
    assign _6505 = _2257 ? _6504 : _6500;
    assign _6506 = _2923 ? _6500 : _6505;
    assign _6496 = g_bitpos_0 + _2924;
    assign _6497 = g_data_left_0 ? _6496 : g_bitpos_0;
    assign _6498 = _2256 ? g_bitpos_0 : _6497;
    assign _6499 = _2331 ? _6498 : g_bitpos_0;
    assign _6500 = _2323 ? _6499 : g_bitpos_0;
    assign _6507 = _2248 ? _6506 : _6500;
    assign _6509 = _2294 ? _1618 : _6507;
    assign _439 = _6509;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_bitpos_0 <= _1618;
        else
            g_bitpos_0 <= _439;
    end
    assign _3539 = g_bitpos_0 == _1618;
    assign _6525 = _6524 ? _6522 : g_lim_0;
    assign _6526 = g_len_cap_0 ? _6525 : g_lim_0;
    assign _440 = _6526;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_lim_0 <= _1787;
        else
            g_lim_0 <= _440;
    end
    assign _2274 = { _1787,
                     g_lim_0 };
    assign _442 = host_lane0_frame_bits;
    assign _6517 = g_sr_0[3:0];
    assign _444 = host_lane0_len_max;
    assign _6518 = _444 < _6517;
    assign _6519 = _6518 ? _444 : _6517;
    assign _6521 = { _1610,
                     _6519,
                     _1618 };
    assign _446 = host_lane0_skip;
    assign _6515 = { _4269,
                     _446 };
    assign _6522 = _6515 + _6521;
    assign _6523 = { _1787,
                     _6522 };
    assign _6524 = _6523 < _442;
    assign _6547 = _6524 ? _2829 : g_len_known_0;
    assign _448 = host_lane0_len_pos;
    assign _6533 = g_cnt_0[5:0];
    assign _6534 = _6533 == _448;
    assign _6529 = g_cnt_0[15:6];
    assign _6531 = _6529 == _1622;
    assign _6527 = ~ _476;
    assign _450 = host_lane0_len_en;
    assign _6528 = _450 & _6527;
    assign _6532 = _6528 & _6531;
    assign _6535 = _6532 & _6534;
    assign _6537 = _6535 ? _2829 : g_len_cap_0;
    assign _6538 = _2277 ? _6537 : g_len_cap_0;
    assign _6539 = _2257 ? _6538 : g_len_cap_0;
    assign _6540 = _2923 ? g_len_cap_0 : _6539;
    assign _6541 = _2248 ? _6540 : g_len_cap_0;
    assign _6543 = g_len_cap_0 ? _1610 : _6541;
    assign _6545 = _2294 ? _1610 : _6543;
    assign _451 = _6545;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_len_cap_0 <= _1610;
        else
            g_len_cap_0 <= _451;
    end
    assign _6548 = g_len_cap_0 ? _6547 : g_len_known_0;
    assign _6550 = _2294 ? _1610 : _6548;
    assign _452 = _6550;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_len_known_0 <= _1610;
        else
            g_len_known_0 <= _452;
    end
    assign _2275 = g_len_known_0 ? _2274 : _442;
    assign _6675 = g_cnt_0 + _7002;
    assign _6676 = _2277 ? _6675 : _6673;
    assign _6677 = _2257 ? _6676 : _6673;
    assign _6678 = _2923 ? _6673 : _6677;
    assign _6669 = g_cnt_0 + _7002;
    assign _6670 = g_data_left_0 ? _6669 : g_cnt_0;
    assign _6671 = _2256 ? g_cnt_0 : _6670;
    assign _454 = host_lane0_crc_width;
    assign _6660 = g_left_0 - _5367;
    assign _5424 = ~ g_data_left_0;
    assign _456 = host_lane0_align;
    assign _6649 = _499 & _456;
    assign _458 = host_lane0_sync_mask;
    assign _460 = host_lane0_sync;
    assign _6552 = _493 == _1778;
    assign _6553 = _6552 ? _2062 : g_prev_0;
    assign _6554 = _2248 ? _6553 : g_prev_0;
    assign _6556 = _2294 ? _2829 : _6554;
    assign _461 = _6556;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _461;
    end
    assign _2913 = _2062 == g_prev_0;
    assign _6558 = _6557 ? _2062 : _2909;
    assign _6559 = _2248 ? _2909 : _6558;
    assign _462 = _6559;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2909 <= _1610;
        else
            _2909 <= _462;
    end
    assign _2905 = ~ _2163;
    assign _2162 = ~ g_slip_0;
    assign _2157 = _2154[17:0];
    assign _2151 = _2088 + _2090;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2154 <= _2466;
        else
            _2154 <= _2151;
    end
    assign _2155 = _2154[18:18];
    assign _2156 = ~ _2155;
    assign _2158 = { _2156,
                     _2157 };
    assign _2149 = _2141[17:0];
    assign _2147 = _2141[18:18];
    assign _2148 = ~ _2147;
    assign _2150 = { _2148,
                     _2149 };
    assign _2159 = _2150 < _2158;
    assign _2144 = _2141[17:0];
    assign _2139 = ~ _2119;
    assign _2138 = ~ _2137;
    assign _2140 = _2138 & _2139;
    assign _2134 = { gnd,
                     g_ph_0 };
    assign _2127 = g_ph_0 == _1732;
    assign _2128 = { _2127,
                     _2127 };
    assign _2129 = { _2128,
                     _2128 };
    assign _2130 = { _2129,
                     _2129 };
    assign _2131 = { _2130,
                     _2130 };
    assign _2132 = { _2131,
                     _2127 };
    assign _2125 = { gnd,
                     _2124 };
    assign _2133 = _2125 | _2132;
    assign _2118 = ~ _2117;
    assign _6628 = ~ g_hoff_0;
    assign _6625 = _1860 & _2069;
    assign _6626 = _6625 & _2071;
    assign _6627 = _6626 ? _2117 : g_hoff_0;
    assign _2185 = _2169 < g_ph_0;
    assign _2186 = ~ _2185;
    assign _2124 = g_ph_0 - _7002;
    assign _6610 = g_ph_0 + _7002;
    assign _6611 = _2189 ? _6610 : g_ph_0;
    assign _6612 = _2183 ? _2124 : _6611;
    assign _6614 = _2081 ? _1732 : _6612;
    assign _6615 = _2077 ? _2169 : _6614;
    assign _6617 = _6615 + _7002;
    assign _6593 = _6589 == _1687;
    assign _6585 = { gnd,
                     _472 };
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6588 <= _1687;
        else
            _6588 <= _6585;
    end
    assign _6579 = { gnd,
                     _472 };
    assign _6581 = _6579 - _6183;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6584 <= _1687;
        else
            _6584 <= _6581;
    end
    assign _464 = host_lane0_div_frac;
    assign _6597 = { gnd,
                     _464 };
    assign _6599 = _6598[7:0];
    assign _6600 = _6595 ? _6599 : _6568;
    assign _6601 = _6565 ? _6600 : _6568;
    assign _6603 = _2294 ? _1787 : _6601;
    assign _465 = _6603;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6568 <= _1787;
        else
            _6568 <= _465;
    end
    assign _6596 = { gnd,
                     _6568 };
    assign _6598 = _6596 + _6597;
    assign _6604 = _6598[8:8];
    assign _6605 = _6595 ? _6604 : g_extra_0;
    assign _6606 = _6565 ? _6605 : g_extra_0;
    assign _6608 = _2294 ? _1610 : _6606;
    assign _466 = _6608;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_extra_0 <= _1610;
        else
            g_extra_0 <= _466;
    end
    assign _6589 = g_extra_0 ? _6588 : _6584;
    assign _6575 = { gnd,
                     g_ph_0 };
    assign _6590 = _6575 == _6589;
    assign _2188 = _2163 & _2187;
    assign _2189 = _2188 & g_hoff_0;
    assign _6573 = ~ _2189;
    assign _2182 = ~ g_hoff_0;
    assign _2181 = _2163 & _2180;
    assign _2183 = _2181 & _2182;
    assign _6572 = ~ _2183;
    assign _6574 = _6572 & _6573;
    assign _6591 = _6574 & _6590;
    assign _2079 = ~ _2071;
    assign _2080 = _1860 | _2079;
    assign _2081 = _2069 & _2080;
    assign _6594 = _2081 ? _6593 : _6591;
    assign _6570 = ~ _2077;
    assign _6569 = ~ _2050;
    assign _6571 = _6569 & _6570;
    assign _6595 = _6571 & _6594;
    assign _6619 = _6595 ? _1732 : _6617;
    assign _6564 = ~ _2050;
    assign _6561 = _1860 & _2069;
    assign _6560 = _1862 | _1091;
    assign _6562 = _6560 | _6561;
    assign _6563 = _6562 | _2309;
    assign _6565 = _6563 & _6564;
    assign _6620 = _6565 ? _6619 : g_ph_0;
    assign _6622 = _2294 ? _1732 : _6620;
    assign _467 = _6622;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_ph_0 <= _1732;
        else
            g_ph_0 <= _467;
    end
    assign _2184 = g_ph_0 < _2169;
    assign _2112 = _2104[7:7];
    assign _2111 = _2104[6:6];
    assign _2110 = _2104[5:5];
    assign _2109 = _2104[4:4];
    assign _2108 = _2104[3:3];
    assign _2107 = _2104[2:2];
    assign _2106 = _2104[1:1];
    assign _469 = pins_hn;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2104 <= _1787;
        else
            _2104 <= _469;
    end
    assign _2105 = _2104[0:0];
    always @* begin
        case (_489)
        0:
            _2113 = _2105;
        1:
            _2113 = _2106;
        2:
            _2113 = _2107;
        3:
            _2113 = _2108;
        4:
            _2113 = _2109;
        5:
            _2113 = _2110;
        6:
            _2113 = _2111;
        default:
            _2113 = _2112;
        endcase
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2116 <= _1610;
        else
            _2116 <= _2113;
    end
    assign _2117 = _2116 == _2062;
    assign _2136 = ~ g_hoff_0;
    assign _2137 = _2136 & _2117;
    assign _2187 = _2137 ? _2186 : _2184;
    assign _2178 = _2141[17:0];
    assign _2176 = _2141[18:18];
    assign _2177 = ~ _2176;
    assign _2179 = { _2177,
                     _2178 };
    assign _2174 = _2171[17:0];
    assign _2165 = _472[15:1];
    assign _2166 = { _1610,
                     _2165 };
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2169 <= _1732;
        else
            _2169 <= _2166;
    end
    assign _2171 = { gnd,
                     _2169,
                     _1778 };
    assign _2172 = _2171[18:18];
    assign _2173 = ~ _2172;
    assign _2175 = { _2173,
                     _2174 };
    assign _2180 = _2175 < _2179;
    assign _6623 = _2180 | _2187;
    assign _6624 = _2163 & _6623;
    assign _6629 = _6624 ? _6628 : _6627;
    assign _6630 = _2077 ? _2117 : _6629;
    assign _6632 = _2294 ? _1610 : _6630;
    assign _470 = _6632;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_hoff_0 <= _1610;
        else
            g_hoff_0 <= _470;
    end
    assign _2119 = g_hoff_0 & _2118;
    assign _2135 = _2119 ? _2134 : _2133;
    assign _2141 = { _2135,
                     _2140,
                     vdd };
    assign _2142 = _2141[18:18];
    assign _2143 = ~ _2142;
    assign _2145 = { _2143,
                     _2144 };
    assign _2097 = _2094[17:0];
    assign _2090 = { _1618,
                     _472 };
    assign _472 = host_lane0_div_int;
    assign _2086 = _472[15:1];
    assign _2088 = { _4269,
                     _2086,
                     _4269 };
    assign _2091 = _2088 - _2090;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2094 <= _2466;
        else
            _2094 <= _2091;
    end
    assign _2095 = _2094[18:18];
    assign _2096 = ~ _2095;
    assign _2098 = { _2096,
                     _2097 };
    assign _2146 = _2098 < _2145;
    assign _2160 = _2146 & _2159;
    assign _1091 = g_mode_0 == _3270;
    assign _2083 = _1862 | _1091;
    assign _2082 = _2069 & _2071;
    assign _2084 = _2082 & _2083;
    assign _2161 = _2084 & _2160;
    assign _2163 = _2161 & _2162;
    assign _6557 = _2163 | _2077;
    assign _6634 = _6557 ? _2829 : _2903;
    assign _6636 = _2248 ? _1610 : _6634;
    assign _6638 = _2294 ? _1610 : _6636;
    assign _473 = _6638;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2903 <= _1610;
        else
            _2903 <= _473;
    end
    assign _2899 = ~ _2050;
    assign _2900 = _2071 & _2899;
    assign _2904 = _2900 & _2903;
    assign _2906 = _2904 & _2905;
    assign _2910 = _2906 ? _2909 : _2062;
    assign _2898 = _493 == _1778;
    assign _2914 = _2898 ? _2913 : _2910;
    assign _6639 = _2257 ? _5403 : g_sr_0;
    assign _6640 = _2923 ? g_sr_0 : _6639;
    assign _6641 = _2248 ? _6640 : g_sr_0;
    assign _6643 = _2294 ? _1732 : _6641;
    assign _474 = _6643;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_sr_0 <= _1732;
        else
            g_sr_0 <= _474;
    end
    assign _5402 = g_sr_0[14:0];
    assign _5403 = { _5402,
                     _2914 };
    assign _5404 = _5403 ^ _460;
    assign _5405 = _5404 & _458;
    assign _5407 = _5405 == _1732;
    assign _476 = host_lane0_crc_resid;
    assign _5397 = ~ _476;
    assign _5398 = _5397 | g_hunt_0;
    assign _5408 = _5398 & _5407;
    assign _6645 = _5408 ? _1610 : g_hunt_0;
    assign _6646 = _2257 ? _6645 : g_hunt_0;
    assign _6647 = _2923 ? g_hunt_0 : _6646;
    assign _6648 = _2248 ? _6647 : g_hunt_0;
    assign _6650 = _2294 ? _6649 : _6648;
    assign _477 = _6650;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_hunt_0 <= _1610;
        else
            g_hunt_0 <= _477;
    end
    assign _5422 = ~ g_hunt_0;
    assign _5421 = _2248 & _2257;
    assign _5423 = _5421 & _5422;
    assign _5425 = _5423 & _5424;
    assign _5426 = _5425 & _2330;
    assign _6661 = _5426 ? _6660 : _6658;
    assign _2257 = ~ _2256;
    assign _6662 = _2257 ? _6661 : _6658;
    assign _6663 = _2923 ? _6658 : _6662;
    assign _6654 = g_left_0 - _5367;
    assign _6655 = g_data_left_0 ? g_left_0 : _6654;
    assign _6656 = _2256 ? g_left_0 : _6655;
    assign _6657 = _2331 ? _6656 : g_left_0;
    assign _6658 = _2323 ? _6657 : g_left_0;
    assign _6664 = _2248 ? _6663 : _6658;
    assign _6665 = _6652 ? _454 : _6664;
    assign _6667 = _2294 ? _1758 : _6665;
    assign _478 = _6667;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_left_0 <= _1758;
        else
            g_left_0 <= _478;
    end
    assign _2329 = g_left_0 == _1758;
    assign _2330 = ~ _2329;
    assign _2324 = _2256 | g_data_left_0;
    assign _2331 = _2324 | _2330;
    assign _6672 = _2331 ? _6671 : g_cnt_0;
    assign _6673 = _2323 ? _6672 : g_cnt_0;
    assign _6679 = _2248 ? _6678 : _6673;
    assign _6681 = _2294 ? _1732 : _6679;
    assign _479 = _6681;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_cnt_0 <= _1732;
        else
            g_cnt_0 <= _479;
    end
    assign g_data_left_0 = g_cnt_0 < _2275;
    assign _3536 = ~ _2256;
    assign _3537 = _3536 & g_data_left_0;
    assign _3540 = _3537 & _3539;
    assign _3567 = _2323 & _3540;
    assign _3569 = _3567 & _3568;
    assign _6682 = ~ _499;
    assign _6683 = _483 & _6682;
    assign _6684 = _6683 & _3569;
    assign _6688 = _6684 ? _1610 : _6686;
    assign _6470 = f_lane_cmd == _2924;
    assign _6690 = _6470 ? _1610 : _6688;
    assign _6483 = f_lane_cmd == _2894;
    assign _6481 = f_lane_cmd == _2893;
    assign _6484 = _6481 | _6483;
    assign _6485 = _6484 | _542;
    assign _6692 = _6485 ? _1610 : _6690;
    assign _480 = _6692;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1867 <= _1610;
        else
            _1867 <= _480;
    end
    assign _6694 = _1867 | _6693;
    assign _481 = _6694;
    assign _2306 = ~ _499;
    assign _483 = host_pkt0_en;
    assign _2307 = _483 & _2306;
    assign _1860 = g_mode_0 == _1778;
    assign _2308 = _1860 & _2307;
    assign _2309 = _2308 & _481;
    assign _2310 = _1862 | _2309;
    assign _2312 = _2310 & _2311;
    assign _2323 = _2312 & _2322;
    assign _6712 = _2323 ? _6711 : g_run_0;
    assign _6730 = _2248 ? _6729 : _6712;
    assign _6732 = _2294 ? _1618 : _6730;
    assign _484 = _6732;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_run_0 <= _1618;
        else
            g_run_0 <= _484;
    end
    assign _2255 = g_run_0 == _252;
    assign _486 = host_lane0_stuff;
    assign _2250 = _486 == _4269;
    assign _2251 = ~ _2250;
    assign _2256 = _2251 & _2255;
    assign _2923 = _2256 & _2922;
    assign _6745 = _2923 ? _6734 : _6744;
    assign _6734 = _2077 ? _1610 : g_slip_0;
    assign _6746 = _2248 ? _6745 : _6734;
    assign _6748 = _2294 ? _1610 : _6746;
    assign _487 = _6748;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_slip_0 <= _1610;
        else
            g_slip_0 <= _487;
    end
    assign _2071 = _493 == _1779;
    assign _2068 = ~ _2050;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2065 <= _1610;
        else
            _2065 <= _2062;
    end
    assign _2058 = _574[7:7];
    assign _2057 = _574[6:6];
    assign _2056 = _574[5:5];
    assign _2055 = _574[4:4];
    assign _2054 = _574[3:3];
    assign _2053 = _574[2:2];
    assign _2052 = _574[1:1];
    assign _2051 = _574[0:0];
    assign _489 = host_lane0_data_pin;
    always @* begin
        case (_489)
        0:
            _2059 = _2051;
        1:
            _2059 = _2052;
        2:
            _2059 = _2053;
        3:
            _2059 = _2054;
        4:
            _2059 = _2055;
        5:
            _2059 = _2056;
        6:
            _2059 = _2057;
        default:
            _2059 = _2058;
        endcase
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _2062 <= _1610;
        else
            _2062 <= _2059;
    end
    assign _2066 = _2062 ^ _2065;
    assign _2067 = _499 & _2066;
    assign _2069 = _2067 & _2068;
    assign _2072 = _2069 & _2071;
    assign _2073 = _2072 & _1862;
    assign _2077 = _2073 & g_slip_0;
    assign _2078 = ~ _2077;
    assign _2213 = _2078 & _2212;
    assign _491 = host_lane0_samp_lane;
    assign _2049 = _499 & _491;
    assign _2050 = _495 | _2049;
    assign _2247 = _2050 ? _2246 : _2213;
    assign _493 = host_lane0_code;
    assign _2881 = _493 == _1779;
    assign _2882 = ~ _2881;
    assign _495 = host_lane0_clk_pin_en;
    assign _2878 = ~ _495;
    assign _497 = host_lane0_readback;
    assign _499 = host_lane0_dir;
    assign _2875 = ~ _499;
    assign _2876 = _1862 & _2875;
    assign _2877 = _2876 & _497;
    assign _2879 = _2877 & _2878;
    assign _2883 = _2879 & _2882;
    assign _2884 = _2883 & _2247;
    assign _2889 = _2884 & _2888;
    assign _6762 = _2889 ? _4269 : _6760;
    assign _6816 = _2248 ? _6815 : _6762;
    assign _2302 = f_lane_cmd == _2893;
    assign _6818 = _2302 ? _4269 : _6816;
    assign _6652 = f_lane_cmd == _3634;
    assign _6825 = _6652 ? _6824 : _6818;
    assign _2294 = f_lane_cmd == _2924;
    assign _6832 = _2294 ? _6831 : _6825;
    assign _4541 = _1213[90:88];
    assign _4540 = _1207[90:88];
    assign _4539 = _1201[90:88];
    assign _4538 = _622[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4538;
        1:
            f_w_tx_pin = _4539;
        2:
            f_w_tx_pin = _4540;
        default:
            f_w_tx_pin = _4541;
        endcase
    end
    assign _6749 = ~ _2802;
    assign _6750 = _1749 & _6749;
    assign _6752 = _6750 ? f_w_tx_pin : _1618;
    assign f_lane_cmd = _6752;
    assign _2873 = f_lane_cmd == _2894;
    assign _2874 = _2873 | _542;
    assign _6834 = _2874 ? _4269 : _6832;
    assign _501 = _6834;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_mode_0 <= _4269;
        else
            g_mode_0 <= _501;
    end
    assign _1862 = g_mode_0 == _1779;
    assign _2048 = _1862 & _499;
    assign _2248 = _2048 & _2247;
    assign _2258 = _2248 & _2257;
    assign _2263 = _2258 & _2262;
    assign _2277 = _2263 & g_data_left_0;
    assign _2286 = _2277 & _2285;
    assign g_rx_push_0 = _2286 & _2291;
    assign _2297 = g_rx_push_0 & _2296;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            g_push_r_0 <= _1610;
        else
            g_push_r_0 <= _2297;
    end
    assign _2349 = g_push_r_0 | _2348;
    assign _2995 = _2349 & _2994;
    assign _5588 = _2995 | _3034;
    assign _503 = host_rx_to_tx;
    assign _5589 = _503 & _5588;
    assign _504 = _5589;
    assign _4893 = _504 | _4892;
    assign _4895 = _4893 & _4894;
    assign _6835 = _4895 ^ _6003;
    assign _6841 = _6835 ? _6840 : _505;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6844 <= _1758;
        else
            _6844 <= _6841;
    end
    assign _505 = _6844;
    assign f_tx_empty = _505 == _1758;
    assign _6852 = ~ f_tx_empty;
    assign _2817 = _2813 == _1779;
    assign _2815 = _2813 == _1778;
    assign _2818 = _2815 | _2817;
    assign _2674 = _1213[102:100];
    assign _2673 = _1207[102:100];
    assign _2672 = _1201[102:100];
    assign _2671 = _622[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2671;
        1:
            f_w_rx_pin = _2672;
        2:
            f_w_rx_pin = _2673;
        default:
            f_w_rx_pin = _2674;
        endcase
    end
    assign _2805 = f_w_rx_pin[1:0];
    assign _2807 = _2805 == _3270;
    assign _2801 = _1213[87:87];
    assign _2800 = _1207[87:87];
    assign _2799 = _1201[87:87];
    assign _2798 = _622[87:87];
    always @* begin
        case (f_winner)
        0:
            _2802 = _2798;
        1:
            _2802 = _2799;
        2:
            _2802 = _2800;
        default:
            _2802 = _2801;
        endcase
    end
    assign _2803 = ~ _2802;
    assign _2681 = _1213[97:96];
    assign _2680 = _1207[97:96];
    assign _2679 = _1201[97:96];
    assign _2678 = _622[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2678;
        1:
            f_w_rx_op = _2679;
        2:
            f_w_rx_op = _2680;
        default:
            f_w_rx_op = _2681;
        endcase
    end
    assign _2796 = f_w_rx_op == _4269;
    assign _507 = host_tbl_en;
    assign _2794 = _507 & _1749;
    assign _2797 = _2794 & _2796;
    assign _2804 = _2797 & _2803;
    assign _2808 = _2804 & _2807;
    assign f_tb_load = _2808 & _2818;
    assign _6851 = ~ f_tb_load;
    assign _6853 = _6851 & _6852;
    assign _6855 = _6853 & f_tx_head_mark;
    assign _6848 = f_a_tx_op == _1779;
    assign _3525 = _692[28:27];
    assign _2812 = _1213[95:94];
    assign _2811 = _1207[95:94];
    assign _2810 = _1201[95:94];
    assign _2809 = _622[95:94];
    always @* begin
        case (f_winner)
        0:
            _2813 = _2809;
        1:
            _2813 = _2810;
        2:
            _2813 = _2811;
        default:
            _2813 = _2812;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3525 : _2813;
    assign _6846 = f_a_tx_op == _1778;
    assign _6849 = _6846 | _6848;
    assign _6850 = f_act_en & _6849;
    assign _6856 = _6850 ? _6855 : f_tx_last;
    assign _508 = _6856;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tx_last <= _1610;
        else
            f_tx_last <= _508;
    end
    assign _1335 = _1201[62:62];
    assign _1334 = _1332 == _2783;
    assign _1336 = _1334 & _1335;
    assign _1337 = _1336 & f_tx_last;
    assign _1338 = ~ _1337;
    assign _1332 = _1201[61:58];
    always @* begin
        case (_1332)
        0:
            _1339 = _1338;
        1:
            _1339 = _1027;
        2:
            _1339 = _1031;
        3:
            _1339 = _1035;
        4:
            _1339 = f_tx_empty;
        5:
            _1339 = _1039;
        6:
            _1339 = f_flag6;
        7:
            _1339 = f_match_a;
        8:
            _1339 = _1091;
        9:
            _1339 = _1094;
        10:
            _1339 = _1097;
        11:
            _1339 = _1100;
        12:
            _1339 = _1105;
        13:
            _1339 = f_flag13;
        14:
            _1339 = _1128;
        default:
            _1339 = f_flag15;
        endcase
    end
    assign _1340 = _1339 ^ _1335;
    assign _1327 = _1201[57:42];
    assign _1329 = _1327 == _1607;
    assign _1317 = _521[105:90];
    assign _1316 = _617[105:90];
    assign _1314 = f_beat == _2893;
    assign _1315 = f_in_fetch & _1314;
    assign _1318 = _1315 ? _1317 : _1316;
    assign _1319 = { gnd,
                     _1318 };
    assign _1320 = _1319 + _1302;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1323 <= _1687;
        else
            _1323 <= _1320;
    end
    assign _1324 = _1323 < _1249;
    assign _1325 = ~ _1324;
    assign _1309 = _1201[41:26];
    assign _1311 = _1309 == _1732;
    assign _1302 = { _1666,
                     _1301 };
    assign _1254 = _521[89:74];
    assign _1253 = _617[89:74];
    assign _1251 = f_beat == _2893;
    assign _1252 = f_in_fetch & _1251;
    assign _1255 = _1252 ? _1254 : _1253;
    assign _1256 = { gnd,
                     _1255 };
    assign _1303 = _1256 + _1302;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _1306 <= _1687;
        else
            _1306 <= _1303;
    end
    assign gnd = 1'b0;
    assign _1249 = { gnd,
                     _1246 };
    assign _1307 = _1249 < _1306;
    assign _1308 = ~ _1307;
    assign _1312 = _1308 | _1311;
    assign _1326 = _1312 & _1325;
    assign _6886 = { _1625,
                     _6885 };
    assign _6879 = f_pre_fix & f_tick;
    assign _6880 = { _7005,
                     _6879 };
    assign _6876 = _658 + _7002;
    assign _6872 = _658 == _1607;
    assign _6873 = ~ _6872;
    assign _6874 = f_tick & _6873;
    assign _6877 = _6874 ? _6876 : _658;
    assign _6869 = f_ent_rst[2:2];
    assign _6870 = f_pre_fix & _6869;
    assign _6881 = _6870 ? _6880 : _6877;
    assign _6864 = f_a_rst[2:2];
    assign _6865 = f_act_en & _6864;
    assign _6887 = _6865 ? _6886 : _6881;
    assign _6889 = f_start_ok ? _1732 : _6887;
    assign _509 = _6889;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _658 <= _1732;
        else
            _658 <= _509;
    end
    assign _1586 = _1556[0:0];
    assign _1588 = _1586 ? _975 : _1618;
    assign _1583 = _1556[1:1];
    assign _1585 = _1583 ? _942 : _1618;
    assign _1589 = _1585 < _1588;
    assign _1590 = _1589 ? _1588 : _1585;
    assign _1578 = _1556[2:2];
    assign _1580 = _1578 ? _907 : _1618;
    assign _1575 = _1556[3:3];
    assign _1577 = _1575 ? _874 : _1618;
    assign _1581 = _1577 < _1580;
    assign _1582 = _1581 ? _1580 : _1577;
    assign _1591 = _1582 < _1590;
    assign _1592 = _1591 ? _1590 : _1582;
    assign _1568 = _1556[4:4];
    assign _1570 = _1568 ? _837 : _1618;
    assign _1565 = _1556[5:5];
    assign _1567 = _1565 ? _804 : _1618;
    assign _1571 = _1567 < _1570;
    assign _1572 = _1571 ? _1570 : _1567;
    assign _1560 = _1556[6:6];
    assign _1562 = _1560 ? _769 : _1618;
    assign _1555 = _521[39:32];
    assign _1554 = _611[39:32];
    assign _1552 = f_beat == _2894;
    assign _1553 = f_in_fetch & _1552;
    assign _1556 = _1553 ? _1555 : _1554;
    assign _1557 = _1556[7:7];
    assign _1559 = _1557 ? _736 : _1618;
    assign _1563 = _1559 < _1562;
    assign _1564 = _1563 ? _1562 : _1559;
    assign _1573 = _1564 < _1572;
    assign _1574 = _1573 ? _1572 : _1564;
    assign _1593 = _1574 < _1592;
    assign _1594 = _1593 ? _1592 : _1574;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_adjage3 <= _1618;
        else
            f_adjage3 <= _1594;
    end
    assign _1450 = _1420[0:0];
    assign _1452 = _1450 ? _975 : _1618;
    assign _1447 = _1420[1:1];
    assign _1449 = _1447 ? _942 : _1618;
    assign _1453 = _1449 < _1452;
    assign _1454 = _1453 ? _1452 : _1449;
    assign _1442 = _1420[2:2];
    assign _1444 = _1442 ? _907 : _1618;
    assign _1439 = _1420[3:3];
    assign _1441 = _1439 ? _874 : _1618;
    assign _1445 = _1441 < _1444;
    assign _1446 = _1445 ? _1444 : _1441;
    assign _1455 = _1446 < _1454;
    assign _1456 = _1455 ? _1454 : _1446;
    assign _1432 = _1420[4:4];
    assign _1434 = _1432 ? _837 : _1618;
    assign _1429 = _1420[5:5];
    assign _1431 = _1429 ? _804 : _1618;
    assign _1435 = _1431 < _1434;
    assign _1436 = _1435 ? _1434 : _1431;
    assign _1424 = _1420[6:6];
    assign _1426 = _1424 ? _769 : _1618;
    assign _1419 = _521[55:48];
    assign _6892 = f_beat == _3634;
    assign _6893 = _6892 ? _521 : _614;
    assign _6890 = _562 == _1778;
    assign _6894 = _6890 ? _6893 : _614;
    assign _510 = _6894;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _614 <= _610;
        else
            _614 <= _510;
    end
    assign _1418 = _614[55:48];
    assign _1416 = f_beat == _3634;
    assign _1417 = f_in_fetch & _1416;
    assign _1420 = _1417 ? _1419 : _1418;
    assign _1421 = _1420[7:7];
    assign _1423 = _1421 ? _736 : _1618;
    assign _1427 = _1423 < _1426;
    assign _1428 = _1427 ? _1426 : _1423;
    assign _1437 = _1428 < _1436;
    assign _1438 = _1437 ? _1436 : _1428;
    assign _1457 = _1438 < _1456;
    assign _1458 = _1457 ? _1456 : _1438;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_adjage2 <= _1618;
        else
            f_adjage2 <= _1458;
    end
    assign _1293 = _1263[0:0];
    assign _1295 = _1293 ? _975 : _1618;
    assign _1290 = _1263[1:1];
    assign _1292 = _1290 ? _942 : _1618;
    assign _1296 = _1292 < _1295;
    assign _1297 = _1296 ? _1295 : _1292;
    assign _1285 = _1263[2:2];
    assign _1287 = _1285 ? _907 : _1618;
    assign _1282 = _1263[3:3];
    assign _1284 = _1282 ? _874 : _1618;
    assign _1288 = _1284 < _1287;
    assign _1289 = _1288 ? _1287 : _1284;
    assign _1298 = _1289 < _1297;
    assign _1299 = _1298 ? _1297 : _1289;
    assign _1275 = _1263[4:4];
    assign _1277 = _1275 ? _837 : _1618;
    assign _1272 = _1263[5:5];
    assign _1274 = _1272 ? _804 : _1618;
    assign _1278 = _1274 < _1277;
    assign _1279 = _1278 ? _1277 : _1274;
    assign _1267 = _1263[6:6];
    assign _1269 = _1267 ? _769 : _1618;
    assign _1262 = _521[71:64];
    assign _6897 = f_beat == _2893;
    assign _6898 = _6897 ? _521 : _617;
    assign _6895 = _562 == _1778;
    assign _6899 = _6895 ? _6898 : _617;
    assign _511 = _6899;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _617 <= _610;
        else
            _617 <= _511;
    end
    assign _1261 = _617[71:64];
    assign _1259 = f_beat == _2893;
    assign _1260 = f_in_fetch & _1259;
    assign _1263 = _1260 ? _1262 : _1261;
    assign _1264 = _1263[7:7];
    assign _1266 = _1264 ? _736 : _1618;
    assign _1270 = _1266 < _1269;
    assign _1271 = _1270 ? _1269 : _1266;
    assign _1280 = _1271 < _1279;
    assign _1281 = _1280 ? _1279 : _1271;
    assign _1300 = _1281 < _1299;
    assign _1301 = _1300 ? _1299 : _1281;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_adjage1 <= _1618;
        else
            f_adjage1 <= _1301;
    end
    assign _973 = { _4269,
                    f_tick };
    assign _970 = { _4269,
                    f_tick };
    assign _967 = f_tage0 + _2924;
    assign _6901 = _562 == _1779;
    assign _6903 = _6901 ? _1618 : f_tage0;
    assign _6900 = _562 == _1778;
    assign _6904 = _6900 ? _974 : _6903;
    assign _512 = _6904;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage0 <= _1618;
        else
            f_tage0 <= _512;
    end
    assign _962 = f_tage0 == _3628;
    assign _963 = ~ _962;
    assign _957 = f_changed[0:0];
    assign _964 = _957 & _963;
    assign _965 = _964 & f_tick;
    assign _968 = _965 ? _967 : f_tage0;
    assign _954 = f_changed[0:0];
    assign _955 = ~ _954;
    assign _953 = f_chg_now[0:0];
    assign _956 = _953 & _955;
    assign _971 = _956 ? _970 : _968;
    assign _950 = f_changed[0:0];
    assign _949 = f_chg_now[0:0];
    assign _951 = _949 | _950;
    assign _952 = f_pre_fix & _951;
    assign _974 = _952 ? _973 : _971;
    assign _946 = f_changed_all[0:0];
    assign _947 = f_in_fetch & _946;
    assign _975 = _947 ? _974 : _1618;
    assign _944 = _682[0:0];
    assign _976 = _944 ? _975 : _1618;
    assign _940 = { _4269,
                    f_tick };
    assign _937 = { _4269,
                    f_tick };
    assign _934 = f_tage1 + _2924;
    assign _6906 = _562 == _1779;
    assign _6908 = _6906 ? _1618 : f_tage1;
    assign _6905 = _562 == _1778;
    assign _6909 = _6905 ? _941 : _6908;
    assign _513 = _6909;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage1 <= _1618;
        else
            f_tage1 <= _513;
    end
    assign _929 = f_tage1 == _3628;
    assign _930 = ~ _929;
    assign _924 = f_changed[1:1];
    assign _931 = _924 & _930;
    assign _932 = _931 & f_tick;
    assign _935 = _932 ? _934 : f_tage1;
    assign _921 = f_changed[1:1];
    assign _922 = ~ _921;
    assign _920 = f_chg_now[1:1];
    assign _923 = _920 & _922;
    assign _938 = _923 ? _937 : _935;
    assign _917 = f_changed[1:1];
    assign _916 = f_chg_now[1:1];
    assign _918 = _916 | _917;
    assign _919 = f_pre_fix & _918;
    assign _941 = _919 ? _940 : _938;
    assign _913 = f_changed_all[1:1];
    assign _914 = f_in_fetch & _913;
    assign _942 = _914 ? _941 : _1618;
    assign _911 = _682[1:1];
    assign _943 = _911 ? _942 : _1618;
    assign _977 = _943 < _976;
    assign _978 = _977 ? _976 : _943;
    assign _905 = { _4269,
                    f_tick };
    assign _902 = { _4269,
                    f_tick };
    assign _899 = f_tage2 + _2924;
    assign _6911 = _562 == _1779;
    assign _6913 = _6911 ? _1618 : f_tage2;
    assign _6910 = _562 == _1778;
    assign _6914 = _6910 ? _906 : _6913;
    assign _514 = _6914;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage2 <= _1618;
        else
            f_tage2 <= _514;
    end
    assign _894 = f_tage2 == _3628;
    assign _895 = ~ _894;
    assign _889 = f_changed[2:2];
    assign _896 = _889 & _895;
    assign _897 = _896 & f_tick;
    assign _900 = _897 ? _899 : f_tage2;
    assign _886 = f_changed[2:2];
    assign _887 = ~ _886;
    assign _885 = f_chg_now[2:2];
    assign _888 = _885 & _887;
    assign _903 = _888 ? _902 : _900;
    assign _882 = f_changed[2:2];
    assign _881 = f_chg_now[2:2];
    assign _883 = _881 | _882;
    assign _884 = f_pre_fix & _883;
    assign _906 = _884 ? _905 : _903;
    assign _878 = f_changed_all[2:2];
    assign _879 = f_in_fetch & _878;
    assign _907 = _879 ? _906 : _1618;
    assign _876 = _682[2:2];
    assign _908 = _876 ? _907 : _1618;
    assign _872 = { _4269,
                    f_tick };
    assign _869 = { _4269,
                    f_tick };
    assign _866 = f_tage3 + _2924;
    assign _6916 = _562 == _1779;
    assign _6918 = _6916 ? _1618 : f_tage3;
    assign _6915 = _562 == _1778;
    assign _6919 = _6915 ? _873 : _6918;
    assign _515 = _6919;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage3 <= _1618;
        else
            f_tage3 <= _515;
    end
    assign _861 = f_tage3 == _3628;
    assign _862 = ~ _861;
    assign _856 = f_changed[3:3];
    assign _863 = _856 & _862;
    assign _864 = _863 & f_tick;
    assign _867 = _864 ? _866 : f_tage3;
    assign _853 = f_changed[3:3];
    assign _854 = ~ _853;
    assign _852 = f_chg_now[3:3];
    assign _855 = _852 & _854;
    assign _870 = _855 ? _869 : _867;
    assign _849 = f_changed[3:3];
    assign _848 = f_chg_now[3:3];
    assign _850 = _848 | _849;
    assign _851 = f_pre_fix & _850;
    assign _873 = _851 ? _872 : _870;
    assign _845 = f_changed_all[3:3];
    assign _846 = f_in_fetch & _845;
    assign _874 = _846 ? _873 : _1618;
    assign _843 = _682[3:3];
    assign _875 = _843 ? _874 : _1618;
    assign _909 = _875 < _908;
    assign _910 = _909 ? _908 : _875;
    assign _979 = _910 < _978;
    assign _980 = _979 ? _978 : _910;
    assign _835 = { _4269,
                    f_tick };
    assign _832 = { _4269,
                    f_tick };
    assign _829 = f_tage4 + _2924;
    assign _6921 = _562 == _1779;
    assign _6923 = _6921 ? _1618 : f_tage4;
    assign _6920 = _562 == _1778;
    assign _6924 = _6920 ? _836 : _6923;
    assign _516 = _6924;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage4 <= _1618;
        else
            f_tage4 <= _516;
    end
    assign _824 = f_tage4 == _3628;
    assign _825 = ~ _824;
    assign _819 = f_changed[4:4];
    assign _826 = _819 & _825;
    assign _827 = _826 & f_tick;
    assign _830 = _827 ? _829 : f_tage4;
    assign _816 = f_changed[4:4];
    assign _817 = ~ _816;
    assign _815 = f_chg_now[4:4];
    assign _818 = _815 & _817;
    assign _833 = _818 ? _832 : _830;
    assign _812 = f_changed[4:4];
    assign _811 = f_chg_now[4:4];
    assign _813 = _811 | _812;
    assign _814 = f_pre_fix & _813;
    assign _836 = _814 ? _835 : _833;
    assign _808 = f_changed_all[4:4];
    assign _809 = f_in_fetch & _808;
    assign _837 = _809 ? _836 : _1618;
    assign _806 = _682[4:4];
    assign _838 = _806 ? _837 : _1618;
    assign _802 = { _4269,
                    f_tick };
    assign _799 = { _4269,
                    f_tick };
    assign _796 = f_tage5 + _2924;
    assign _6926 = _562 == _1779;
    assign _6928 = _6926 ? _1618 : f_tage5;
    assign _6925 = _562 == _1778;
    assign _6929 = _6925 ? _803 : _6928;
    assign _517 = _6929;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage5 <= _1618;
        else
            f_tage5 <= _517;
    end
    assign _791 = f_tage5 == _3628;
    assign _792 = ~ _791;
    assign _786 = f_changed[5:5];
    assign _793 = _786 & _792;
    assign _794 = _793 & f_tick;
    assign _797 = _794 ? _796 : f_tage5;
    assign _783 = f_changed[5:5];
    assign _784 = ~ _783;
    assign _782 = f_chg_now[5:5];
    assign _785 = _782 & _784;
    assign _800 = _785 ? _799 : _797;
    assign _779 = f_changed[5:5];
    assign _778 = f_chg_now[5:5];
    assign _780 = _778 | _779;
    assign _781 = f_pre_fix & _780;
    assign _803 = _781 ? _802 : _800;
    assign _775 = f_changed_all[5:5];
    assign _776 = f_in_fetch & _775;
    assign _804 = _776 ? _803 : _1618;
    assign _773 = _682[5:5];
    assign _805 = _773 ? _804 : _1618;
    assign _839 = _805 < _838;
    assign _840 = _839 ? _838 : _805;
    assign _767 = { _4269,
                    f_tick };
    assign _764 = { _4269,
                    f_tick };
    assign _761 = f_tage6 + _2924;
    assign _6931 = _562 == _1779;
    assign _6933 = _6931 ? _1618 : f_tage6;
    assign _6930 = _562 == _1778;
    assign _6934 = _6930 ? _768 : _6933;
    assign _518 = _6934;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage6 <= _1618;
        else
            f_tage6 <= _518;
    end
    assign _756 = f_tage6 == _3628;
    assign _757 = ~ _756;
    assign _751 = f_changed[6:6];
    assign _758 = _751 & _757;
    assign _759 = _758 & f_tick;
    assign _762 = _759 ? _761 : f_tage6;
    assign _748 = f_changed[6:6];
    assign _749 = ~ _748;
    assign _747 = f_chg_now[6:6];
    assign _750 = _747 & _749;
    assign _765 = _750 ? _764 : _762;
    assign _744 = f_changed[6:6];
    assign _743 = f_chg_now[6:6];
    assign _745 = _743 | _744;
    assign _746 = f_pre_fix & _745;
    assign _768 = _746 ? _767 : _765;
    assign _740 = f_changed_all[6:6];
    assign _741 = f_in_fetch & _740;
    assign _769 = _741 ? _768 : _1618;
    assign _738 = _682[6:6];
    assign _770 = _738 ? _769 : _1618;
    assign _734 = { _4269,
                    f_tick };
    assign _731 = { _4269,
                    f_tick };
    assign _728 = f_tage7 + _2924;
    assign _6936 = _562 == _1779;
    assign _6938 = _6936 ? _1618 : f_tage7;
    assign _6935 = _562 == _1778;
    assign _6939 = _6935 ? _735 : _6938;
    assign _519 = _6939;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_tage7 <= _1618;
        else
            f_tage7 <= _519;
    end
    assign _711 = f_tage7 == _3628;
    assign _712 = ~ _711;
    assign _706 = f_changed[7:7];
    assign _713 = _706 & _712;
    assign _726 = _713 & f_tick;
    assign _729 = _726 ? _728 : f_tage7;
    assign _703 = f_changed[7:7];
    assign _704 = ~ _703;
    assign _702 = f_chg_now[7:7];
    assign _705 = _702 & _704;
    assign _732 = _705 ? _731 : _729;
    assign _699 = f_changed[7:7];
    assign _698 = f_chg_now[7:7];
    assign _700 = _698 | _699;
    assign _701 = f_pre_fix & _700;
    assign _735 = _701 ? _734 : _732;
    assign _685 = f_changed_all[7:7];
    assign _686 = f_in_fetch & _685;
    assign _736 = _686 ? _735 : _1618;
    assign _681 = _521[87:80];
    assign _521 = ram_rec_rdata;
    assign _6942 = f_beat == _2924;
    assign _6943 = _6942 ? _521 : _620;
    assign _6940 = _562 == _1778;
    assign _6944 = _6940 ? _6943 : _620;
    assign _522 = _6944;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _620 <= _610;
        else
            _620 <= _522;
    end
    assign _680 = _620[87:80];
    assign _678 = f_beat == _2924;
    assign _679 = f_in_fetch & _678;
    assign _682 = _679 ? _681 : _680;
    assign _683 = _682[7:7];
    assign _737 = _683 ? _736 : _1618;
    assign _771 = _737 < _770;
    assign _772 = _771 ? _770 : _737;
    assign _841 = _772 < _840;
    assign _842 = _841 ? _840 : _772;
    assign _981 = _842 < _980;
    assign _982 = _981 ? _980 : _842;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_adjage0 <= _1618;
        else
            f_adjage0 <= _982;
    end
    always @* begin
        case (f_winner)
        0:
            _6883 = f_adjage0;
        1:
            _6883 = f_adjage1;
        2:
            _6883 = f_adjage2;
        default:
            _6883 = f_adjage3;
        endcase
    end
    assign _6885 = f_entry_now ? _1618 : _6883;
    assign _6970 = { _1625,
                     _6885 };
    assign _6966 = f_pre_fix & f_tick;
    assign _6967 = { _7005,
                     _6966 };
    assign _6963 = _655 + _7002;
    assign _6959 = _655 == _1607;
    assign _6960 = ~ _6959;
    assign _723 = 9'b111111111;
    assign _724 = _716 == _723;
    assign _721 = 6'b111111;
    assign _720 = _716[5:0];
    assign _722 = _720 == _721;
    assign _6945 = 9'b000000001;
    assign _6946 = _716 + _6945;
    assign _6948 = f_start_ok ? _5084 : _6946;
    assign _523 = _6948;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _716 <= _5084;
        else
            _716 <= _523;
    end
    assign _717 = _716[2:0];
    assign _719 = _717 == _3628;
    always @* begin
        case (_693)
        0:
            f_tick = vdd;
        1:
            f_tick = _719;
        2:
            f_tick = _722;
        default:
            f_tick = _724;
        endcase
    end
    assign _6961 = f_tick & _6960;
    assign _6964 = _6961 ? _6963 : _655;
    assign _6950 = _1749 ? _6861 : _1618;
    assign _6951 = f_in_eval ? _6950 : f_ent_rst;
    assign _6953 = f_start_ok ? _3628 : _6951;
    assign _524 = _6953;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_ent_rst <= _1618;
        else
            f_ent_rst <= _524;
    end
    assign _6956 = f_ent_rst[1:1];
    assign _693 = _692[63:62];
    assign _695 = _693 == _4269;
    assign _696 = ~ _695;
    assign _690 = f_beat == _2893;
    assign _526 = host_pre_entry;
    assign _688 = _526 & f_in_fetch;
    assign _691 = _688 & _690;
    assign f_pre_fix = _691 & _696;
    assign _6957 = f_pre_fix & _6956;
    assign _6968 = _6957 ? _6967 : _6964;
    assign _6954 = f_a_rst[1:1];
    assign _6955 = f_act_en & _6954;
    assign _6971 = _6955 ? _6970 : _6968;
    assign _6973 = f_start_ok ? _1732 : _6971;
    assign _527 = _6973;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _655 <= _1732;
        else
            _655 <= _527;
    end
    assign _1245 = _1201[25:24];
    always @* begin
        case (_1245)
        0:
            _1246 = f_clk0;
        1:
            _1246 = _655;
        2:
            _1246 = _658;
        default:
            _1246 = _658;
        endcase
    end
    assign _1248 = _1246 == _1607;
    assign _1330 = _1248 ? _1329 : _1326;
    assign _638 = { f_in_eval,
                    f_in_eval };
    assign _639 = { _638,
                    _638 };
    assign _640 = { _639,
                    _639 };
    assign _1213 = f_rec[511:400];
    assign f_chgmask3 = _1213[23:16];
    assign _1207 = f_rec[399:288];
    assign f_chgmask2 = _1207[23:16];
    assign f_chgmask0 = _622[23:16];
    always @* begin
        case (f_winner)
        0:
            _6979 = f_chgmask0;
        1:
            _6979 = f_chgmask1;
        2:
            _6979 = f_chgmask2;
        default:
            _6979 = f_chgmask3;
        endcase
    end
    assign _6980 = _1749 ? _6979 : _1787;
    assign _6981 = ~ _6980;
    assign f_watch = _692[57:50];
    assign _6976 = ~ f_watch;
    assign _6977 = f_changed_all & _6976;
    assign _6982 = _6977 & _6981;
    assign _529 = host_keep_chg;
    assign _6974 = f_in_eval & _529;
    assign _6983 = _6974 ? _6982 : _1787;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _6986 <= _1787;
        else
            _6986 <= _6983;
    end
    assign f_kept = _6986;
    assign _641 = f_kept & _640;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _580 <= _1787;
        else
            _580 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _580;
    assign _6988 = _562 == _1779;
    assign _6990 = _6988 ? _1787 : f_changed;
    assign _6987 = _562 == _1778;
    assign _6991 = _6987 ? f_changed_all : _6990;
    assign _6993 = f_start_ok ? _1787 : _6991;
    assign _531 = _6993;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_changed <= _1787;
        else
            f_changed <= _531;
    end
    assign _637 = f_changed | f_chg_now;
    assign f_changed_all = _637 | _641;
    assign _1239 = f_changed_all & f_chgmask1;
    assign _1241 = _1239 == _1787;
    assign _1242 = ~ _1241;
    assign f_chgmask1 = _1201[23:16];
    assign _1238 = f_chgmask1 == _1787;
    assign _1243 = _1238 | _1242;
    assign _1232 = _1201[7:0];
    assign _1230 = _1201[15:8];
    assign vdd = 1'b1;
    assign _533 = clear;
    assign _535 = clock;
    assign _537 = pins_in;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _574 <= _1787;
        else
            _574 <= _537;
    end
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pins_s <= _1787;
        else
            f_pins_s <= _574;
    end
    assign _1231 = f_pins_s ^ _1230;
    assign _1233 = _1231 & _1232;
    assign _1235 = _1233 == _1787;
    assign _1201 = f_rec[287:176];
    assign f_valid1 = _1201[111:111];
    assign _1236 = f_valid1 & _1235;
    assign _1244 = _1236 & _1243;
    assign _1331 = _1244 & _1330;
    assign _1341 = _1331 & _1340;
    assign _1380 = _1341 & _1379;
    assign _1381 = f_in_eval & _1380;
    assign _1385 = _1381 & _1384;
    assign f_fire1 = _1385 & _1228;
    assign _1548 = f_fire1 ? _1778 : _1546;
    assign f_winner = f_fire0 ? _4269 : _1548;
    always @* begin
        case (f_winner)
        0:
            _6861 = _6857;
        1:
            _6861 = _6858;
        2:
            _6861 = _6859;
        default:
            _6861 = _6860;
        endcase
    end
    assign f_a_rst = f_entry_now ? _6862 : _6861;
    assign _6994 = f_a_rst[0:0];
    assign _3068 = f_beat == _2894;
    assign f_in_fetch = _562 == _1778;
    assign f_entry_now = f_in_fetch & _3068;
    assign f_act_en = f_entry_now | _1749;
    assign _6995 = f_act_en & _6994;
    assign _7011 = _6995 ? _7010 : _7008;
    assign _7013 = f_start_ok ? _1732 : _7011;
    assign _538 = _7013;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_clk0 <= _1732;
        else
            f_clk0 <= _538;
    end
    assign _3320 = _692[33:32];
    always @* begin
        case (_3320)
        0:
            _3321 = f_clk0;
        1:
            _3321 = _655;
        2:
            _3321 = _658;
        default:
            _3321 = _658;
        endcase
    end
    assign _3319 = _692[49:34];
    assign _3322 = _3319 < _3321;
    assign _692 = f_rec[63:0];
    assign _3317 = _692[31:31];
    assign _3315 = ~ _1749;
    assign _3316 = f_in_eval & _3315;
    assign _3318 = _3316 & _3317;
    assign _3323 = _3318 & _3322;
    assign _3328 = _3323 & _3327;
    assign _3336 = _3328 | f_unexp_now;
    assign f_viol_now = _3336 | f_amb_now;
    assign _7019 = f_viol_now ? _7018 : f_beat;
    assign _7022 = _1749 ? _7021 : _7019;
    assign _7015 = _562 == _1779;
    assign _7023 = _7015 ? _7022 : f_beat;
    assign _7014 = _562 == _1778;
    assign _7026 = _7014 ? _7025 : _7023;
    assign _7028 = f_start_ok ? _1618 : _7026;
    assign _539 = _7028;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_beat <= _1618;
        else
            f_beat <= _539;
    end
    assign _7031 = f_beat == _2894;
    assign _7032 = _7031 ? _521 : _611;
    assign _7029 = _562 == _1778;
    assign _7033 = _7029 ? _7032 : _611;
    assign _540 = _7033;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _611 <= _610;
        else
            _611 <= _540;
    end
    assign f_rec = { _611,
                     _614,
                     _617,
                     _620 };
    assign _622 = f_rec[175:64];
    assign f_valid0 = _622[111:111];
    assign _630 = f_valid0 & _629;
    assign _648 = _630 & _647;
    assign _1012 = _648 & _1011;
    assign _1139 = _1012 & _1138;
    assign _1186 = _1139 & _1185;
    assign f_in_eval = _562 == _1779;
    assign _1187 = f_in_eval & _1186;
    assign _1196 = _1187 & _1195;
    assign f_fire0 = _1196 & _1228;
    assign _1638 = f_fire0 | f_fire1;
    assign _1639 = _1638 | f_fire2;
    assign _1749 = _1639 | f_fire3;
    assign _7052 = _1749 ? _7051 : _7049;
    assign _7037 = _562 == _3270;
    assign _7039 = _7037 ? _4269 : _562;
    assign _7035 = _562 == _1779;
    assign _7053 = _7035 ? _7052 : _7039;
    assign _7034 = _562 == _1778;
    assign _7056 = _7034 ? _7055 : _7053;
    assign _542 = host_stop;
    assign _7058 = _542 ? _4269 : _7056;
    assign _7060 = f_start_ok ? _1778 : _7058;
    assign _543 = _7060;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            _562 <= _4269;
        else
            _562 <= _543;
    end
    assign _564 = _562 == _4269;
    assign _545 = host_verify;
    assign _4622 = _545 & _564;
    assign _4624 = _4622 & _4623;
    assign _7062 = _4624 ? _2829 : f_sweeping;
    assign _7072 = f_sweeping ? _7071 : _7062;
    assign _546 = _7072;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_sweeping <= _1610;
        else
            f_sweeping <= _546;
    end
    assign _7085 = f_sweeping ? _7084 : _7078;
    assign _547 = _7085;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_image_valid <= _1610;
        else
            f_image_valid <= _547;
    end
    assign _549 = host_start;
    assign _2770 = _549 & f_image_valid;
    assign _2776 = _2770 & _2775;
    assign f_start_ok = _2776 & _2778;
    assign _7118 = f_start_ok ? _1787 : _7116;
    assign _550 = _7118;
    always @(posedge _535 or posedge _533) begin
        if (_533)
            f_pout <= _1787;
        else
            f_pout <= _550;
    end
    assign _3157 = f_pout[7:7];
    assign _552 = host_pin_src;
    assign _3153 = _552[23:21];
    always @* begin
        case (_3153)
        0:
            _3164 = _3157;
        1:
            _3164 = f_lane0_out;
        2:
            _3164 = _3158;
        3:
            _3164 = _3159;
        4:
            _3164 = _3161;
        5:
            _3164 = f_lane1_out;
        6:
            _3164 = _3162;
        default:
            _3164 = _3163;
        endcase
    end
    assign _554 = host_pin_src_hi;
    assign _3152 = _554[7:7];
    assign _3174 = _3152 ? _3173 : _3164;
    assign _3259 = { _3174,
                     _3186,
                     _3198,
                     _3210,
                     _3222,
                     _3234,
                     _3246,
                     _3258 };
    assign _7120 = _3259 & _7119;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7120;
    assign pins_oe = _4577;
    assign st_running = _4512;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1759;
    assign st_accepting = _4511;
    assign st_taken = _3314;
    assign st_taken_edge = _3353;
    assign st_viol = _3340;
    assign st_viol_kind = _3350;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2997;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4507;
    assign st_rx_empty = _4293;
    assign st_vlog_data = _4291;
    assign st_vlog_empty = _3759;
    assign st_cov_rdata = _3767;
    assign st_irq = _3763;
    assign st_halted_viol = _3719;
    assign st_rx_overflow = _3712;
    assign st_vlog_overflow = _3694;
    assign st_cov_overrun = _3687;
    assign st_host_err = _3647;
    assign st_host_err_cause = _3652;
    assign st_lane_active = _3590;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3585;
    assign st_tx_underrun = _3562;
    assign st_digest = _3344;
    assign st_trip = trip_r;
    assign st_drops = _3151;
    assign st_lane_status = _2992;
    assign st_pkt_busy = _284;
    assign st_pkt_rdata = _2850;
    assign st_pkt_cnt = _2844;
    assign st_cnt = _1025;
    assign st_crc = _2843;
    assign st_spec_locs = _1887;
    assign st_trace_ptr = _1834;
    assign st_trace_full = tr_full;
    assign st_trace_wrapped = _2835;
    assign st_tbl_late = _2828;
    assign st_tbl_drops = _2784;
    assign ram_rec_addr = _2766;
    assign ram_rec_re = _2755;
    assign ram_rec_we = _2745;
    assign ram_rec_wdata = _2727;
    assign ram_rec_bm = _2044;
    assign ram_cov_addr = _1843;
    assign ram_cov_re = _1831;
    assign ram_cov_we = _1826;
    assign ram_cov_wdata = _1812;

endmodule
