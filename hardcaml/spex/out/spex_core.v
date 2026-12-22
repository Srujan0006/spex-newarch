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
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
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
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [6:0] host_match_addr;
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

    wire [23:0] _578;
    wire [23:0] _581;
    wire [23:0] _582;
    wire [23:0] _1;
    reg [23:0] _579;
    wire [31:0] _1851;
    wire [11:0] _1845;
    wire _1842;
    wire _1843;
    wire [11:0] _1844;
    wire _1846;
    wire [11:0] _1847;
    wire [11:0] _1848;
    wire [11:0] _1834;
    wire [11:0] _1670;
    wire [11:0] _1667;
    wire [12:0] _1664;
    wire [9:0] _1661;
    wire [12:0] _1662;
    wire [12:0] _1663;
    wire [2:0] _1657;
    reg [2:0] _1637;
    wire [2:0] _2;
    reg [2:0] _1658;
    wire [12:0] _1659;
    wire [12:0] _1644;
    wire [12:0] _1643;
    wire [15:0] _1638;
    wire _1642;
    wire [12:0] _1645;
    wire [12:0] _3;
    reg [12:0] _1654;
    wire _1660;
    wire [12:0] _1665;
    wire [12:0] _1651;
    wire _1666;
    wire [11:0] _1669;
    wire _1649;
    wire [15:0] _1646;
    wire _1647;
    wire _4;
    reg _1650;
    wire [11:0] _1671;
    wire [11:0] _5;
    reg [11:0] _1835;
    wire [11:0] _1674;
    reg [1:0] _1640;
    reg [15:0] _1641;
    wire [15:0] _1672;
    wire _1673;
    wire [11:0] _1676;
    wire [11:0] _6;
    reg [11:0] _1832;
    wire _1836;
    wire _1837;
    wire [11:0] _1838;
    wire [11:0] _1829;
    wire _1839;
    wire [11:0] _1840;
    wire [7:0] _1827;
    wire _1828;
    wire [11:0] _1841;
    wire [7:0] _1825;
    wire [7:0] _1824;
    wire [1:0] _1819;
    wire [1:0] _1818;
    wire _1804;
    wire _1799;
    wire _1805;
    wire _7;
    reg _1817;
    wire [1:0] _1820;
    wire [6:0] _1814;
    wire [8:0] _1821;
    wire [7:0] _1812;
    wire [8:0] _1813;
    wire [8:0] _1822;
    wire _1823;
    wire [7:0] _1826;
    wire [31:0] _1849;
    wire [31:0] _9;
    wire [31:0] _1850;
    wire [31:0] _1852;
    wire _1865;
    wire _1866;
    wire _1870;
    wire _1863;
    wire _1858;
    wire _1856;
    wire _1854;
    wire _1853;
    wire _1855;
    wire _1857;
    wire _1859;
    wire f_host_cov_we;
    wire _1868;
    wire _1867;
    wire _1869;
    wire _1871;
    wire [7:0] _13;
    reg [7:0] _1882;
    wire [7:0] _14;
    reg [7:0] _1878;
    wire [7:0] _16;
    wire [7:0] _1875;
    wire [7:0] _1879;
    wire [7:0] _1883;
    wire [127:0] _19;
    wire [7:0] _2635;
    wire [3:0] _2633;
    wire [3:0] _2632;
    wire _2634;
    wire [7:0] _2636;
    wire [7:0] _2630;
    wire [3:0] _2628;
    wire [3:0] _2627;
    wire _2629;
    wire [7:0] _2631;
    wire [7:0] _2625;
    wire [3:0] _2623;
    wire [3:0] _2622;
    wire _2624;
    wire [7:0] _2626;
    wire [7:0] _2620;
    wire [3:0] _2618;
    wire [3:0] _2617;
    wire _2619;
    wire [7:0] _2621;
    wire [7:0] _2615;
    wire [3:0] _2613;
    wire [3:0] _2612;
    wire _2614;
    wire [7:0] _2616;
    wire [7:0] _2610;
    wire [3:0] _2608;
    wire [3:0] _2607;
    wire _2609;
    wire [7:0] _2611;
    wire [7:0] _2605;
    wire [3:0] _2603;
    wire [3:0] _2602;
    wire _2604;
    wire [7:0] _2606;
    wire [7:0] _2600;
    wire [3:0] _2598;
    wire [3:0] _2597;
    wire _2599;
    wire [7:0] _2601;
    wire [7:0] _2595;
    wire [3:0] _2593;
    wire [3:0] _2592;
    wire _2594;
    wire [7:0] _2596;
    wire [7:0] _2590;
    wire [3:0] _2588;
    wire [3:0] _2587;
    wire _2589;
    wire [7:0] _2591;
    wire [7:0] _2585;
    wire [3:0] _2583;
    wire [3:0] _2582;
    wire _2584;
    wire [7:0] _2586;
    wire [7:0] _2580;
    wire [3:0] _2578;
    wire [3:0] _2577;
    wire _2579;
    wire [7:0] _2581;
    wire [7:0] _2575;
    wire [3:0] _2573;
    wire [3:0] _2572;
    wire _2574;
    wire [7:0] _2576;
    wire [7:0] _2570;
    wire [3:0] _2568;
    wire [3:0] _2567;
    wire _2569;
    wire [7:0] _2571;
    wire [7:0] _2565;
    wire [3:0] _2563;
    wire [3:0] _2562;
    wire _2564;
    wire [7:0] _2566;
    wire [7:0] _21;
    wire [7:0] _1901;
    wire [7:0] _22;
    reg [7:0] _1900;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2237;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2545;
    wire [7:0] _26;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2560;
    wire [7:0] _2559;
    wire [3:0] _2557;
    wire [3:0] _2556;
    wire _2558;
    wire [7:0] _2561;
    wire [127:0] _2637;
    wire [127:0] _2638;
    wire _2639;
    wire _2693;
    wire _2704;
    wire _2640;
    wire _2705;
    wire _2720;
    wire [1:0] _2739;
    wire [1:0] _2738;
    wire [1:0] _2740;
    wire [2:0] f_beat;
    wire [1:0] _2742;
    wire [7:0] _2743;
    wire [7:0] _2736;
    wire [7:0] _31;
    wire [1:0] _2729;
    wire [7:0] _2730;
    wire [7:0] _2728;
    wire [7:0] _2731;
    wire [7:0] _2732;
    wire [7:0] _2737;
    wire [7:0] _2744;
    wire _2761;
    wire _2762;
    wire _2763;
    wire _2765;
    wire _33;
    reg _2760;
    wire [23:0] _2769;
    wire [7:0] _2796;
    wire [7:0] _41;
    reg [7:0] _2775;
    wire [2:0] _2851;
    wire [2:0] _2852;
    wire [2:0] _2821;
    wire [2:0] _2820;
    wire [2:0] _2822;
    wire [2:0] _2823;
    wire [2:0] _2853;
    wire [2:0] _2855;
    wire [2:0] _2857;
    wire [2:0] _44;
    reg [2:0] _2819;
    wire [7:0] _2920;
    wire [2:0] _2913;
    wire [2:0] _2883;
    wire [2:0] _2884;
    wire [2:0] _2914;
    wire [2:0] _2916;
    wire [2:0] _2918;
    wire [2:0] _45;
    reg [2:0] _2880;
    wire [7:0] _2919;
    wire [15:0] _2921;
    wire [7:0] _2949;
    wire [7:0] _2950;
    wire _2946;
    wire _2947;
    wire _2938;
    wire _2935;
    wire _2936;
    wire _2932;
    wire _2929;
    wire _2930;
    wire _2931;
    wire _2933;
    wire _2937;
    wire _2939;
    wire _2928;
    wire _2940;
    wire _2941;
    wire _2948;
    wire [7:0] _2951;
    wire [7:0] _2953;
    wire [7:0] _47;
    reg [7:0] _2944;
    wire [7:0] _2989;
    wire _2985;
    wire _2986;
    wire _2977;
    wire _2974;
    wire _2975;
    wire _2971;
    wire _2968;
    wire _2969;
    wire _2970;
    wire _2972;
    wire _2976;
    wire _2978;
    wire _2927;
    wire _2966;
    wire _2967;
    wire _2979;
    wire _2980;
    wire _2987;
    wire [7:0] _2990;
    wire [7:0] _2992;
    wire [7:0] _48;
    reg [7:0] _2983;
    wire [7:0] _3050;
    wire _3046;
    wire _3047;
    wire _3040;
    wire _3041;
    wire _3048;
    wire [7:0] _3051;
    wire [7:0] _3053;
    wire [7:0] _49;
    reg [7:0] _3044;
    wire [7:0] _3065;
    wire _3061;
    wire _3062;
    wire _3063;
    wire [7:0] _3066;
    wire [7:0] _3068;
    wire [7:0] _50;
    reg [7:0] _3059;
    wire [7:0] _3085;
    wire _3081;
    wire _3082;
    wire _3076;
    wire _3083;
    wire [7:0] _3086;
    wire _52;
    wire [7:0] _3088;
    wire [7:0] _53;
    reg [7:0] _3079;
    wire [39:0] _3089;
    wire _3239;
    wire _3240;
    wire _3237;
    wire _3241;
    reg [7:0] _3231;
    wire [7:0] _3222;
    wire [7:0] _3223;
    wire [7:0] _3224;
    reg [7:0] _3227;
    wire [7:0] _3214;
    wire [7:0] _55;
    wire [7:0] _3215;
    reg [7:0] _3218;
    wire [7:0] _3228;
    wire [7:0] _3232;
    wire _3234;
    wire _3235;
    wire _3211;
    wire _3212;
    wire [1:0] _3208;
    wire _3209;
    wire _3213;
    wire _3205;
    wire [5:0] _3203;
    wire _3204;
    wire _3206;
    wire _3202;
    wire _3207;
    wire [3:0] f_trip_now;
    wire [3:0] _3243;
    wire [3:0] _3245;
    wire [3:0] _56;
    reg [3:0] _3200;
    wire [31:0] _3281;
    wire [31:0] _3457;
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
    wire _3375;
    wire [31:0] _3378;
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
    wire [7:0] _3295;
    wire [5:0] _3294;
    wire [1:0] _3292;
    wire [1:0] _3293;
    wire [19:0] _3296;
    wire [31:0] _3298;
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
    wire [30:0] _3372;
    wire [31:0] _3374;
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
    wire _3279;
    wire [31:0] _3460;
    reg _3248;
    wire _3249;
    wire [31:0] _3462;
    wire [31:0] _58;
    reg [31:0] _3282;
    wire _3495;
    wire _3500;
    wire _3484;
    wire _3489;
    wire _3501;
    wire _3477;
    wire _3478;
    wire _3502;
    wire _3507;
    wire _3509;
    wire _60;
    reg _3505;
    wire _3510;
    wire _3526;
    wire _3531;
    wire _3533;
    wire _62;
    reg _3529;
    wire [1:0] _3534;
    wire [2:0] _3596;
    wire [2:0] _3598;
    wire [2:0] _67;
    reg [2:0] _3595;
    wire _3591;
    wire [2:0] _3581;
    wire [2:0] _3577;
    wire [2:0] _3578;
    wire [2:0] _3582;
    wire [2:0] _3573;
    wire [2:0] _3572;
    wire [2:0] _3574;
    wire [2:0] _3571;
    wire [2:0] _3575;
    wire [2:0] _3583;
    wire _3566;
    wire _3562;
    wire _3563;
    wire _3564;
    wire _3565;
    wire _3567;
    wire _3568;
    wire _3555;
    wire _3556;
    wire _3554;
    wire _3557;
    wire _3558;
    wire _3559;
    wire _3551;
    wire _3552;
    wire [1:0] _70;
    wire _3549;
    wire _3550;
    wire _3553;
    wire _3560;
    wire _71;
    reg f_tw_v;
    wire _3545;
    wire _3546;
    wire _72;
    reg _1811;
    wire _3542;
    wire _3541;
    wire _3543;
    wire _3539;
    wire _74;
    wire _76;
    wire _3538;
    wire _3540;
    wire _3544;
    wire _3547;
    wire _3536;
    wire _3535;
    wire _3537;
    wire _3548;
    wire _3561;
    wire _3569;
    wire [2:0] _3584;
    wire _3586;
    wire _3587;
    wire _3592;
    wire _3600;
    wire _78;
    wire _3602;
    wire _79;
    reg _3590;
    wire _3074;
    wire [7:0] _3604;
    wire [7:0] _3605;
    wire [7:0] _3607;
    wire [7:0] _81;
    reg [7:0] _1874;
    wire _3614;
    wire _3616;
    wire _83;
    wire _574;
    wire _575;
    wire [23:0] _567;
    wire [23:0] _3610;
    wire [23:0] _3609;
    wire [23:0] _3611;
    wire [23:0] _3612;
    wire [23:0] _84;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _568;
    wire _563;
    wire _569;
    wire _570;
    wire _576;
    wire _3617;
    wire _3619;
    wire _85;
    reg _573;
    wire [7:0] _87;
    wire [7:0] _558;
    wire _560;
    wire _561;
    wire _3621;
    wire _3623;
    wire _88;
    reg f_tr_first;
    wire _546;
    wire _541;
    wire _542;
    wire _547;
    wire _562;
    wire _3073;
    wire _3075;
    wire [7:0] _89;
    reg [7:0] _1803;
    wire [7:0] _1800;
    wire _3070;
    wire _3071;
    wire _3624;
    wire _3625;
    wire _90;
    reg _1798;
    wire _3626;
    wire _91;
    reg f_tr_on;
    wire _1794;
    wire _1793;
    wire _1795;
    wire _3069;
    wire _3072;
    wire _3627;
    wire _3632;
    wire _3634;
    wire _92;
    reg _3630;
    wire _3056;
    wire _3639;
    wire _3641;
    wire _94;
    reg _3637;
    wire _3642;
    wire f_pkt_drop1;
    wire _96;
    wire _3644;
    wire f_pkt_drop0;
    wire _97;
    wire _3651;
    wire _3649;
    wire _3038;
    wire _3031;
    wire _3039;
    wire _2964;
    wire _2960;
    wire _2965;
    wire _3646;
    wire _98;
    wire _3647;
    wire _3648;
    wire _3650;
    wire _3652;
    wire _3657;
    wire _3659;
    wire _99;
    reg _3655;
    wire _3664;
    wire _3663;
    wire _3665;
    wire _3666;
    wire _3671;
    wire _103;
    wire _3673;
    wire _3675;
    wire _104;
    reg _3669;
    wire _3681;
    wire _3683;
    wire _3679;
    wire _3685;
    wire _3686;
    wire _3687;
    wire _3677;
    wire _3688;
    wire _3690;
    wire _105;
    reg _3662;
    wire _3705;
    wire [4:0] _107;
    wire [5:0] _3698;
    wire _3699;
    wire _3700;
    wire _109;
    wire _3701;
    wire [4:0] _3693;
    wire [4:0] _3691;
    wire [4:0] _111;
    wire _3692;
    wire [4:0] _3694;
    wire [5:0] _3695;
    wire _3696;
    wire _3697;
    wire _3702;
    wire _3706;
    wire _3707;
    wire _3708;
    wire [31:0] _114;
    wire _3709;
    wire _3710;
    wire [31:0] _3712;
    wire _4257;
    wire _4258;
    wire [47:0] _4255;
    reg [47:0] _4259;
    wire _4251;
    wire _4252;
    reg [47:0] _4253;
    wire _4245;
    wire _4246;
    reg [47:0] _4247;
    wire _4239;
    wire _4240;
    reg [47:0] _4241;
    wire _4233;
    wire _4234;
    reg [47:0] _4235;
    wire _4227;
    wire _4228;
    reg [47:0] _4229;
    wire _4221;
    wire _4222;
    reg [47:0] _4223;
    wire [2:0] _3719;
    wire [2:0] _3720;
    wire [2:0] _117;
    reg [2:0] _3717;
    wire _4215;
    wire _4216;
    wire [2:0] _4188;
    wire [28:0] _3728;
    wire [28:0] _3730;
    wire [28:0] _3731;
    wire [2:0] _3724;
    wire _3726;
    wire [28:0] _3732;
    wire [28:0] _118;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4185;
    wire [2:0] _3750;
    wire _3746;
    wire _3747;
    wire _3744;
    wire _3748;
    wire [2:0] _3751;
    wire _3741;
    wire _3742;
    wire _3739;
    wire _3738;
    wire _3740;
    wire _3743;
    wire [2:0] _3753;
    wire _3734;
    wire [2:0] _3754;
    wire [2:0] _119;
    reg [2:0] _3737;
    wire _4176;
    wire [2:0] _4178;
    wire [2:0] _3771;
    wire _3767;
    wire _3768;
    wire _3765;
    wire _3769;
    wire [2:0] _3772;
    wire _3762;
    wire _3763;
    wire _3760;
    wire _3759;
    wire _3761;
    wire _3764;
    wire [2:0] _3774;
    wire _3755;
    wire [2:0] _3775;
    wire [2:0] _120;
    reg [2:0] _3758;
    wire _4173;
    wire [2:0] _4175;
    wire [2:0] _4179;
    wire [2:0] _3792;
    wire _3788;
    wire _3789;
    wire _3786;
    wire _3790;
    wire [2:0] _3793;
    wire _3783;
    wire _3784;
    wire _3781;
    wire _3780;
    wire _3782;
    wire _3785;
    wire [2:0] _3795;
    wire _3776;
    wire [2:0] _3796;
    wire [2:0] _121;
    reg [2:0] _3779;
    wire _4169;
    wire [2:0] _4171;
    wire [2:0] _3813;
    wire _3809;
    wire _3810;
    wire _3807;
    wire _3811;
    wire [2:0] _3814;
    wire _3804;
    wire _3805;
    wire _3802;
    wire _3801;
    wire _3803;
    wire _3806;
    wire [2:0] _3816;
    wire _3797;
    wire [2:0] _3817;
    wire [2:0] _122;
    reg [2:0] _3800;
    wire _4166;
    wire [2:0] _4168;
    wire [2:0] _4172;
    wire [2:0] _4180;
    wire [2:0] _3834;
    wire _3830;
    wire _3831;
    wire _3828;
    wire _3832;
    wire [2:0] _3835;
    wire _3825;
    wire _3826;
    wire _3823;
    wire _3822;
    wire _3824;
    wire _3827;
    wire [2:0] _3837;
    wire _3818;
    wire [2:0] _3838;
    wire [2:0] _123;
    reg [2:0] _3821;
    wire _4161;
    wire [2:0] _4163;
    wire [2:0] _3855;
    wire _3851;
    wire _3852;
    wire _3849;
    wire _3853;
    wire [2:0] _3856;
    wire _3846;
    wire _3847;
    wire _3844;
    wire _3843;
    wire _3845;
    wire _3848;
    wire [2:0] _3858;
    wire _3839;
    wire [2:0] _3859;
    wire [2:0] _124;
    reg [2:0] _3842;
    wire _4158;
    wire [2:0] _4160;
    wire [2:0] _4164;
    wire [2:0] _3876;
    wire _3872;
    wire _3873;
    wire _3870;
    wire _3874;
    wire [2:0] _3877;
    wire _3867;
    wire _3868;
    wire _3865;
    wire _3864;
    wire _3866;
    wire _3869;
    wire [2:0] _3879;
    wire _3860;
    wire [2:0] _3880;
    wire [2:0] _125;
    reg [2:0] _3863;
    wire _4154;
    wire [2:0] _4156;
    wire [2:0] _3897;
    wire _3893;
    wire _3894;
    wire _3891;
    wire _3895;
    wire [2:0] _3898;
    wire _3888;
    wire _3889;
    wire _3886;
    wire _3885;
    wire _3887;
    wire _3890;
    wire [2:0] _3900;
    wire _3881;
    wire [2:0] _3901;
    wire [2:0] _126;
    reg [2:0] _3884;
    wire _4151;
    wire [2:0] _4153;
    wire [2:0] _4157;
    wire [2:0] _4165;
    wire [2:0] _4181;
    wire _4146;
    wire _4145;
    wire _4147;
    wire _4143;
    wire _4142;
    wire _4144;
    wire _4148;
    wire _4139;
    wire _4138;
    wire _4140;
    wire _4136;
    wire _4135;
    wire _4137;
    wire _4141;
    wire _4149;
    wire [2:0] _4182;
    wire [2:0] _3919;
    wire _3915;
    wire _3916;
    wire _3913;
    wire _3917;
    wire [2:0] _3920;
    wire _3910;
    wire _3911;
    wire _3909;
    wire _3912;
    wire [2:0] _3922;
    wire _3903;
    wire [2:0] _3908;
    wire _3902;
    wire [2:0] _3923;
    wire [2:0] _127;
    reg [2:0] _3906;
    wire _4124;
    wire _4123;
    wire _4125;
    wire [2:0] _4127;
    wire [2:0] _3941;
    wire _3937;
    wire _3938;
    wire _3935;
    wire _3939;
    wire [2:0] _3942;
    wire _3932;
    wire _3933;
    wire _3931;
    wire _3934;
    wire [2:0] _3944;
    wire _3925;
    wire [2:0] _3930;
    wire _3924;
    wire [2:0] _3945;
    wire [2:0] _128;
    reg [2:0] _3928;
    wire _4119;
    wire _4118;
    wire _4120;
    wire [2:0] _4122;
    wire _4128;
    wire [2:0] _4129;
    wire [2:0] _3963;
    wire _3959;
    wire _3960;
    wire _3957;
    wire _3961;
    wire [2:0] _3964;
    wire _3954;
    wire _3955;
    wire _3953;
    wire _3956;
    wire [2:0] _3966;
    wire _3947;
    wire [2:0] _3952;
    wire _3946;
    wire [2:0] _3967;
    wire [2:0] _129;
    reg [2:0] _3950;
    wire _4112;
    wire _4111;
    wire _4113;
    wire [2:0] _4115;
    wire [2:0] _3985;
    wire _3981;
    wire _3982;
    wire _3979;
    wire _3983;
    wire [2:0] _3986;
    wire _3976;
    wire _3977;
    wire _3975;
    wire _3978;
    wire [2:0] _3988;
    wire _3969;
    wire [2:0] _3974;
    wire _3968;
    wire [2:0] _3989;
    wire [2:0] _130;
    reg [2:0] _3972;
    wire _4107;
    wire _4106;
    wire _4108;
    wire [2:0] _4110;
    wire _4116;
    wire [2:0] _4117;
    wire _4130;
    wire [2:0] _4131;
    wire [2:0] _4007;
    wire _4003;
    wire _4004;
    wire _4001;
    wire _4005;
    wire [2:0] _4008;
    wire _3998;
    wire _3999;
    wire _3997;
    wire _4000;
    wire [2:0] _4010;
    wire _3991;
    wire [2:0] _3996;
    wire _3990;
    wire [2:0] _4011;
    wire [2:0] _131;
    reg [2:0] _3994;
    wire _4098;
    wire _4097;
    wire _4099;
    wire [2:0] _4101;
    wire [2:0] _4029;
    wire _4025;
    wire _4026;
    wire _4023;
    wire _4027;
    wire [2:0] _4030;
    wire _4020;
    wire _4021;
    wire _4019;
    wire _4022;
    wire [2:0] _4032;
    wire _4013;
    wire [2:0] _4018;
    wire _4012;
    wire [2:0] _4033;
    wire [2:0] _132;
    reg [2:0] _4016;
    wire _4093;
    wire _4092;
    wire _4094;
    wire [2:0] _4096;
    wire _4102;
    wire [2:0] _4103;
    wire [2:0] _4051;
    wire _4047;
    wire _4048;
    wire _4045;
    wire _4049;
    wire [2:0] _4052;
    wire _4042;
    wire _4043;
    wire _4041;
    wire _4044;
    wire [2:0] _4054;
    wire _4035;
    wire [2:0] _4040;
    wire _4034;
    wire [2:0] _4055;
    wire [2:0] _133;
    reg [2:0] _4038;
    wire _4086;
    wire _4085;
    wire _4087;
    wire [2:0] _4089;
    wire [2:0] _4073;
    wire _4069;
    wire _4070;
    wire _4067;
    wire _4071;
    wire [2:0] _4074;
    wire _4064;
    wire _4065;
    wire _4063;
    wire _4066;
    wire [2:0] _4076;
    wire _4057;
    wire [2:0] _4062;
    wire _4056;
    wire [2:0] _4077;
    wire [2:0] _134;
    reg [2:0] _4060;
    wire _4081;
    wire _4080;
    wire _4082;
    wire [2:0] _4084;
    wire _4090;
    wire [2:0] _4091;
    wire _4104;
    wire [2:0] _4105;
    wire _4132;
    wire [2:0] _4133;
    wire [2:0] _4134;
    wire [2:0] _4183;
    wire [2:0] _4078;
    wire _4184;
    wire [28:0] _4187;
    wire [31:0] _4189;
    wire [47:0] _4190;
    reg [47:0] _4193;
    wire [47:0] _135;
    reg [47:0] _4217;
    wire [2:0] _4210;
    wire [3:0] _4200;
    wire [3:0] _4198;
    wire [3:0] _4201;
    wire _3055;
    wire _3713;
    wire _3714;
    wire _4196;
    wire [3:0] _4202;
    reg [3:0] _4205;
    wire [3:0] _136;
    wire _3704;
    wire _4194;
    wire _138;
    wire _4195;
    wire [2:0] _4211;
    wire [2:0] _139;
    reg [2:0] _4208;
    reg [47:0] _4260;
    wire [4:0] _4472;
    wire _4473;
    wire _4474;
    reg [7:0] _4475;
    wire [4:0] _4466;
    wire _4467;
    wire _4468;
    reg [7:0] _4469;
    wire [4:0] _4460;
    wire _4461;
    wire _4462;
    reg [7:0] _4463;
    wire [4:0] _4454;
    wire _4455;
    wire _4456;
    reg [7:0] _4457;
    wire [4:0] _4448;
    wire _4449;
    wire _4450;
    reg [7:0] _4451;
    wire [4:0] _4442;
    wire _4443;
    wire _4444;
    reg [7:0] _4445;
    wire [4:0] _4436;
    wire _4437;
    wire _4438;
    reg [7:0] _4439;
    wire [4:0] _4430;
    wire _4431;
    wire _4432;
    reg [7:0] _4433;
    wire [4:0] _4424;
    wire _4425;
    wire _4426;
    reg [7:0] _4427;
    wire [4:0] _4418;
    wire _4419;
    wire _4420;
    reg [7:0] _4421;
    wire [4:0] _4412;
    wire _4413;
    wire _4414;
    reg [7:0] _4415;
    wire [4:0] _4406;
    wire _4407;
    wire _4408;
    reg [7:0] _4409;
    wire [4:0] _4400;
    wire _4401;
    wire _4402;
    reg [7:0] _4403;
    wire [4:0] _4394;
    wire _4395;
    wire _4396;
    reg [7:0] _4397;
    wire [4:0] _4388;
    wire _4389;
    wire _4390;
    reg [7:0] _4391;
    wire [4:0] _4382;
    wire _4383;
    wire _4384;
    reg [7:0] _4385;
    wire [4:0] _4376;
    wire _4377;
    wire _4378;
    reg [7:0] _4379;
    wire [4:0] _4370;
    wire _4371;
    wire _4372;
    reg [7:0] _4373;
    wire [4:0] _4364;
    wire _4365;
    wire _4366;
    reg [7:0] _4367;
    wire [4:0] _4358;
    wire _4359;
    wire _4360;
    reg [7:0] _4361;
    wire [4:0] _4352;
    wire _4353;
    wire _4354;
    reg [7:0] _4355;
    wire [4:0] _4346;
    wire _4347;
    wire _4348;
    reg [7:0] _4349;
    wire [4:0] _4340;
    wire _4341;
    wire _4342;
    reg [7:0] _4343;
    wire [4:0] _4334;
    wire _4335;
    wire _4336;
    reg [7:0] _4337;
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
    wire _4293;
    wire _4294;
    reg [7:0] _4295;
    wire [4:0] _4273;
    wire [4:0] _4274;
    wire [4:0] _4268;
    wire [4:0] _4269;
    wire [4:0] _4275;
    reg [4:0] _4278;
    wire [4:0] _142;
    wire _4287;
    wire _4288;
    reg [7:0] _4289;
    wire [4:0] _4282;
    wire [4:0] _4283;
    wire [4:0] _143;
    reg [4:0] _4272;
    reg [7:0] _4476;
    wire [31:0] _4477;
    wire [31:0] _4478;
    wire [31:0] _147;
    reg [31:0] ts_reg;
    wire [1:0] _3287;
    wire [1:0] _3283;
    wire [1:0] _3285;
    reg [1:0] _3288;
    reg _3278;
    reg [1:0] _3291;
    reg _3252;
    wire _4479;
    wire _4480;
    wire _4481;
    wire [7:0] _4553;
    wire [7:0] _4554;
    wire [7:0] _4503;
    wire [7:0] _4502;
    wire [7:0] _4504;
    wire [7:0] _4500;
    wire [7:0] _4499;
    wire [7:0] _4498;
    wire [7:0] _4497;
    reg [7:0] _4501;
    wire [7:0] _4505;
    wire [7:0] _4506;
    wire [7:0] _4495;
    wire [7:0] _4496;
    wire [7:0] _4507;
    wire [7:0] _4547;
    wire [7:0] _4548;
    wire [7:0] _4550;
    wire [7:0] _4552;
    wire [7:0] _157;
    reg [7:0] f_poe;
    wire [7:0] _4555;
    wire [7:0] _160;
    wire [7:0] _7078;
    reg _3195;
    wire _3193;
    wire _3192;
    wire _3190;
    wire _3191;
    wire _3189;
    wire _3188;
    wire _3187;
    wire [2:0] _3186;
    reg _3194;
    wire _3185;
    wire _3196;
    reg _3183;
    wire _3181;
    wire _3180;
    wire _3178;
    wire _3179;
    wire _3177;
    wire _3176;
    wire _3175;
    wire [2:0] _3174;
    reg _3182;
    wire _3173;
    wire _3184;
    reg _3171;
    wire _3169;
    wire _3168;
    wire _3166;
    wire _3167;
    wire _3165;
    wire _3164;
    wire _3163;
    wire [2:0] _3162;
    reg _3170;
    wire _3161;
    wire _3172;
    reg _3159;
    wire _3157;
    wire _3156;
    wire _3154;
    wire _3155;
    wire _3153;
    wire _3152;
    wire _3151;
    wire [2:0] _3150;
    reg _3158;
    wire _3149;
    wire _3160;
    reg _3147;
    wire _3145;
    wire _3144;
    wire _3142;
    wire _3143;
    wire _3141;
    wire _3140;
    wire _3139;
    wire [2:0] _3138;
    reg _3146;
    wire _3137;
    wire _3148;
    reg _3135;
    wire _3133;
    wire _3132;
    wire _3130;
    wire _3131;
    wire _3129;
    wire _3128;
    wire _3127;
    wire [2:0] _3126;
    reg _3134;
    wire _3125;
    wire _3136;
    reg _3123;
    wire _3121;
    wire _3120;
    wire _3118;
    wire _3119;
    wire _3117;
    wire _3116;
    wire _3115;
    wire [2:0] _3114;
    reg _3122;
    wire _3113;
    wire _3124;
    wire _4574;
    wire _162;
    wire _4572;
    wire _4573;
    wire _4575;
    wire _4577;
    wire _163;
    reg _3109;
    wire _165;
    wire f_lane1_ck;
    wire _4596;
    wire _167;
    wire _4594;
    wire _4595;
    wire _4597;
    wire _4599;
    wire _168;
    reg _3105;
    wire _170;
    wire f_lane0_ck;
    reg _3111;
    wire _3101;
    wire _3100;
    wire _3098;
    wire _3099;
    wire _3097;
    wire _3096;
    wire [3:0] _7069;
    wire [7:0] _7071;
    wire [5:0] _7065;
    wire [7:0] _7067;
    wire [6:0] _7061;
    wire [7:0] _7063;
    wire _7060;
    wire [7:0] _7064;
    wire _7059;
    wire [7:0] _7068;
    wire _7058;
    wire [7:0] _7072;
    wire [7:0] _7073;
    wire [3:0] _4542;
    wire [7:0] _4544;
    wire [5:0] _4538;
    wire [7:0] _4540;
    wire [6:0] _4534;
    wire [7:0] _4536;
    wire [7:0] _4531;
    wire [7:0] _4530;
    reg [7:0] _4533;
    wire _4523;
    wire [7:0] _4537;
    wire _4522;
    wire [7:0] _4541;
    wire _4521;
    wire [7:0] _4545;
    wire _4508;
    wire f_a_tx_en;
    wire [7:0] _4546;
    wire [7:0] _7056;
    wire [7:0] _7051;
    wire [7:0] _7050;
    wire [7:0] _7052;
    wire [7:0] _7048;
    wire [7:0] _7047;
    wire [7:0] _7046;
    wire [7:0] _7045;
    reg [7:0] _7049;
    wire [7:0] _7053;
    wire [7:0] _7054;
    wire [7:0] _4492;
    wire [7:0] _4491;
    wire [7:0] _4493;
    wire [7:0] _4489;
    wire [7:0] _4488;
    wire [7:0] _4487;
    wire [7:0] _4486;
    reg [7:0] _4490;
    wire [7:0] f_a_mask;
    wire [7:0] _7043;
    wire [7:0] _7044;
    wire [7:0] _7055;
    wire [7:0] _7057;
    wire [7:0] _7074;
    wire _4483;
    wire f_drive;
    wire _4485;
    wire [7:0] _7075;
    wire _172;
    wire _174;
    wire _2755;
    wire _2756;
    wire [6:0] _2751;
    wire _2752;
    wire [6:0] _2749;
    wire _2750;
    wire _2753;
    wire [31:0] _176;
    wire [31:0] _7036;
    wire [31:0] _4711;
    wire [30:0] _4709;
    wire [31:0] _4710;
    wire [31:0] _4712;
    wire [30:0] _4706;
    wire [31:0] _4707;
    wire [30:0] _4699;
    wire [31:0] _4700;
    wire [31:0] _4702;
    wire [30:0] _4696;
    wire [31:0] _4697;
    wire [30:0] _4689;
    wire [31:0] _4690;
    wire [31:0] _4692;
    wire [30:0] _4686;
    wire [31:0] _4687;
    wire [30:0] _4679;
    wire [31:0] _4680;
    wire [31:0] _4682;
    wire [30:0] _4676;
    wire [31:0] _4677;
    wire [30:0] _4669;
    wire [31:0] _4670;
    wire [31:0] _4672;
    wire [30:0] _4666;
    wire [31:0] _4667;
    wire [30:0] _4659;
    wire [31:0] _4660;
    wire [31:0] _4662;
    wire [30:0] _4656;
    wire [31:0] _4657;
    wire [30:0] _4649;
    wire [31:0] _4650;
    wire [31:0] _4652;
    wire [30:0] _4646;
    wire [31:0] _4647;
    wire [30:0] _4639;
    wire [31:0] _4640;
    wire [31:0] _4642;
    wire [30:0] _4636;
    wire [31:0] _4637;
    wire [7:0] _4630;
    wire [7:0] _4629;
    wire [7:0] _4628;
    wire [7:0] _4627;
    wire [7:0] _4626;
    wire [7:0] _4625;
    wire [7:0] _4624;
    wire [7:0] _4623;
    wire [7:0] _4622;
    wire [7:0] _4621;
    wire [7:0] _4620;
    wire [7:0] _4619;
    wire [7:0] _4618;
    wire [7:0] _4617;
    wire [7:0] _4616;
    wire [7:0] _4615;
    wire [3:0] _4612;
    wire [3:0] _4614;
    reg [7:0] _4631;
    wire [31:0] _4632;
    wire _4609;
    wire _4610;
    wire [31:0] _4714;
    wire [31:0] _4607;
    wire [31:0] _4715;
    wire [31:0] _177;
    reg [31:0] _4605;
    wire [31:0] _4633;
    wire _4634;
    wire [31:0] _4643;
    wire _4644;
    wire [31:0] _4653;
    wire _4654;
    wire [31:0] _4663;
    wire _4664;
    wire [31:0] _4673;
    wire _4674;
    wire [31:0] _4683;
    wire _4684;
    wire [31:0] _4693;
    wire _4694;
    wire [31:0] _4703;
    wire _4704;
    wire [31:0] _4713;
    wire [31:0] _7037;
    wire f_sw_match;
    wire _7039;
    wire _7041;
    wire _7030;
    wire _7031;
    wire _7033;
    wire _7035;
    wire [12:0] _4718;
    wire [12:0] _4719;
    wire [12:0] _4717;
    wire [12:0] _4720;
    wire [12:0] _178;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _7026;
    wire _180;
    wire _7020;
    wire _7021;
    wire _7022;
    wire _7023;
    wire _7028;
    wire _4601;
    wire [1:0] _7012;
    wire [1:0] _7008;
    wire _6999;
    wire [1:0] _7001;
    wire _6998;
    wire [1:0] _7003;
    wire _6997;
    wire [1:0] _7005;
    wire [1:0] _7006;
    wire [7:0] _1787;
    wire _1789;
    wire _1780;
    wire [15:0] _1775;
    wire _1776;
    wire _1777;
    wire _1774;
    wire _1778;
    wire _1781;
    wire [3:0] _1771;
    wire _1773;
    wire _1782;
    wire _1769;
    wire _1765;
    wire _1766;
    wire _1763;
    wire _1767;
    wire _1770;
    wire _1761;
    wire [15:0] _1756;
    wire _1757;
    wire _1754;
    wire _1758;
    wire _1752;
    wire _1759;
    wire _1762;
    wire [1:0] _1751;
    reg _1783;
    wire _1750;
    wire _1784;
    wire [15:0] _1735;
    wire _1737;
    wire [16:0] _1730;
    wire [15:0] _1725;
    wire [15:0] _1723;
    wire [15:0] _1722;
    wire _1720;
    wire _1721;
    wire [15:0] _1724;
    wire [15:0] _1726;
    wire [16:0] _1727;
    wire [16:0] _1728;
    reg [16:0] _1731;
    wire _1732;
    wire _1733;
    wire [15:0] _1715;
    wire _1717;
    wire [13:0] _1707;
    wire [16:0] _1708;
    wire [15:0] _1704;
    wire [15:0] _1702;
    wire [15:0] _1701;
    wire _1699;
    wire _1700;
    wire [15:0] _1703;
    wire [15:0] _1705;
    wire [16:0] _1706;
    wire [16:0] _1709;
    reg [16:0] _1712;
    wire [16:0] _1697;
    wire _1713;
    wire _1714;
    wire _1718;
    wire _1734;
    wire [1:0] _1639;
    reg [15:0] _1694;
    wire _1696;
    wire _1738;
    wire [7:0] _1688;
    wire _1690;
    wire _1691;
    wire _1687;
    wire _1692;
    wire [7:0] _1681;
    wire [7:0] _1679;
    wire [7:0] _1680;
    wire [7:0] _1682;
    wire _1684;
    wire _1685;
    wire _1693;
    wire _1739;
    wire _1749;
    wire _1785;
    wire _1786;
    wire _1790;
    wire f_fire3;
    wire [7:0] _1208;
    wire _1210;
    wire _1196;
    wire _1192;
    wire _1193;
    wire _1190;
    wire _1194;
    wire _1197;
    wire [3:0] _1187;
    wire _1189;
    wire _1198;
    wire _1182;
    wire _1178;
    wire _1179;
    wire _1176;
    wire _1180;
    wire _1183;
    wire _1174;
    wire [15:0] _1169;
    wire _1170;
    wire _1164;
    wire _1171;
    wire _1162;
    wire _1172;
    wire _1175;
    wire [1:0] _1161;
    reg _1199;
    wire _1160;
    wire _1200;
    wire [15:0] _1044;
    wire _1046;
    wire [15:0] _1034;
    wire [15:0] _1032;
    wire [15:0] _1031;
    wire _1029;
    wire _1030;
    wire [15:0] _1033;
    wire [15:0] _1035;
    wire [16:0] _1036;
    wire [16:0] _1037;
    reg [16:0] _1040;
    wire _1041;
    wire _1042;
    wire [15:0] _1024;
    wire _1026;
    wire [16:0] _1017;
    wire [15:0] _657;
    wire [15:0] _652;
    wire [15:0] _651;
    wire _649;
    wire _650;
    wire [15:0] _653;
    wire [15:0] _658;
    wire [16:0] _659;
    wire [16:0] _1018;
    reg [16:0] _1021;
    wire [16:0] _639;
    wire _1022;
    wire _1023;
    wire _1027;
    wire _1043;
    wire [1:0] _625;
    reg [15:0] _635;
    wire _637;
    wire _1047;
    wire [7:0] _619;
    wire _621;
    wire _622;
    wire _609;
    wire _623;
    wire [7:0] _602;
    wire [7:0] _600;
    wire [7:0] _601;
    wire [7:0] _603;
    wire _605;
    wire [127:0] _586;
    wire _6987;
    wire [127:0] _6988;
    wire [2:0] _6979;
    wire [2:0] _6981;
    wire [2:0] _6975;
    wire _6970;
    wire [2:0] _6972;
    wire [7:0] _3269;
    wire _3271;
    wire _3272;
    wire _3267;
    wire _3268;
    wire f_unexp_now;
    wire _4724;
    wire _4725;
    wire _4727;
    wire _4728;
    wire _4723;
    wire _4721;
    wire _4729;
    wire _181;
    reg _3264;
    wire _3265;
    wire [15:0] _6964;
    wire _6960;
    wire [14:0] _6959;
    wire [15:0] _6961;
    wire [15:0] _6956;
    wire [15:0] _6957;
    wire _6953;
    wire _6954;
    wire _6955;
    wire [15:0] _6958;
    wire _6950;
    wire _6951;
    wire [15:0] _6962;
    wire _6948;
    wire _709;
    wire _713;
    wire _707;
    wire _714;
    wire _702;
    wire [5:0] _697;
    wire [5:0] _4778;
    wire [5:0] _182;
    reg [5:0] f_pf_loc;
    wire [5:0] _4770;
    wire [5:0] _4769;
    wire [5:0] _4771;
    wire _4767;
    wire _4766;
    wire _4768;
    wire [5:0] _4772;
    wire [5:0] _4763;
    wire [5:0] _4762;
    wire [5:0] _4764;
    wire _4760;
    wire _4759;
    wire _4761;
    wire [5:0] _4765;
    wire _1743;
    wire _1742;
    wire _1744;
    wire _1745;
    wire _1746;
    wire [3:0] _1740;
    reg _1747;
    wire _1748;
    wire _4757;
    wire _4755;
    wire _4753;
    wire _1052;
    wire _1051;
    wire _1053;
    wire _1057;
    wire _1058;
    wire [3:0] _1049;
    reg _1152;
    wire _1153;
    wire _4752;
    wire _4754;
    wire _4756;
    wire _4758;
    wire [5:0] _4773;
    wire _4774;
    wire _4775;
    wire _4751;
    wire _4776;
    wire _4746;
    wire _4747;
    wire _4748;
    wire _4741;
    wire _4742;
    wire _4743;
    wire _4736;
    wire _4737;
    wire _4738;
    wire [5:0] _184;
    wire [5:0] _4745;
    wire [5:0] _4740;
    wire [5:0] _4735;
    wire [7:0] _1572;
    wire _1574;
    wire _1565;
    wire _1561;
    wire _1562;
    wire _1559;
    wire _1563;
    wire _1566;
    wire [3:0] _1556;
    wire _1558;
    wire _1567;
    wire _1554;
    wire _1550;
    wire _1551;
    wire _1548;
    wire _1552;
    wire _1555;
    wire _1546;
    wire [15:0] _1541;
    wire _1542;
    wire _1536;
    wire _1543;
    wire _1534;
    wire _1544;
    wire _1547;
    wire [1:0] _1533;
    reg _1568;
    wire _1532;
    wire _1569;
    wire _1525;
    wire _1524;
    wire _1526;
    wire _1527;
    wire _1528;
    wire [3:0] _1522;
    reg _1529;
    wire _1530;
    wire [15:0] _1517;
    wire _1519;
    wire [15:0] _1507;
    wire [15:0] _1505;
    wire [15:0] _1504;
    wire _1502;
    wire _1503;
    wire [15:0] _1506;
    wire [15:0] _1508;
    wire [16:0] _1509;
    wire [16:0] _1510;
    reg [16:0] _1513;
    wire _1514;
    wire _1515;
    wire [15:0] _1497;
    wire _1499;
    wire [16:0] _1490;
    wire [15:0] _1440;
    wire [15:0] _1435;
    wire [15:0] _1434;
    wire _1432;
    wire _1433;
    wire [15:0] _1436;
    wire [15:0] _1441;
    wire [16:0] _1442;
    wire [16:0] _1491;
    reg [16:0] _1494;
    wire [16:0] _1430;
    wire _1495;
    wire _1496;
    wire _1500;
    wire _1516;
    wire [1:0] _1426;
    reg [15:0] _1427;
    wire _1429;
    wire _1520;
    wire [7:0] _1420;
    wire _1422;
    wire _1423;
    wire _1419;
    wire _1424;
    wire [7:0] _1413;
    wire [7:0] _1411;
    wire [7:0] _1412;
    wire [7:0] _1414;
    wire _1416;
    wire _1417;
    wire _1425;
    wire _1521;
    wire _1531;
    wire _1570;
    wire _1571;
    wire _1575;
    wire f_fire2;
    wire [1:0] _1579;
    wire _1242;
    wire f_valid3;
    wire [7:0] _1232;
    wire f_valid2;
    wire [7:0] _1226;
    wire [7:0] _1220;
    wire [7:0] _1214;
    wire [7:0] _1215;
    wire [7:0] _1221;
    wire [7:0] _1227;
    wire [7:0] f_relevant;
    wire [7:0] _1234;
    wire _1236;
    wire _1237;
    wire f_amb_now;
    wire _1239;
    wire _1243;
    wire [7:0] _1206;
    wire [7:0] _4783;
    wire [7:0] _4784;
    wire _4780;
    wire [7:0] _4782;
    wire _4779;
    wire [7:0] _4785;
    wire [7:0] _4787;
    wire [7:0] _185;
    reg [7:0] _1205;
    wire [7:0] f_multi_eff;
    wire [7:0] _1406;
    wire _1408;
    wire _1399;
    wire _1395;
    wire _1396;
    wire _1393;
    wire _1397;
    wire _1400;
    wire [15:0] _1184;
    wire _4792;
    wire _4791;
    wire _4793;
    wire _4790;
    wire _4794;
    wire _4789;
    wire _4795;
    wire [14:0] _4788;
    wire [15:0] _4796;
    wire [15:0] _186;
    reg [15:0] _1186;
    wire [3:0] _1390;
    wire _1392;
    wire _1401;
    wire _1388;
    wire _1384;
    wire _1385;
    wire _1382;
    wire _1386;
    wire _1389;
    wire _1380;
    wire [15:0] _1375;
    wire _1376;
    wire _1370;
    wire _1377;
    wire _1368;
    wire _1378;
    wire _1381;
    wire [1:0] _1367;
    reg _1402;
    wire [1:0] _188;
    wire [1:0] _4797;
    wire [1:0] _189;
    reg [1:0] _1157;
    wire _1159;
    wire _1366;
    wire _1403;
    wire _4801;
    wire _4799;
    wire _4802;
    wire _4804;
    wire _4806;
    wire _190;
    reg _1151;
    wire [7:0] _5304;
    wire _5305;
    wire [7:0] _5270;
    wire [7:0] _5271;
    wire [15:0] _5272;
    wire [15:0] _5266;
    wire [14:0] _5264;
    wire [15:0] _5265;
    wire [15:0] _5267;
    wire [14:0] _5261;
    wire [15:0] _5262;
    wire [14:0] _5254;
    wire [15:0] _5255;
    wire [15:0] _5257;
    wire [14:0] _5251;
    wire [15:0] _5252;
    wire [14:0] _5244;
    wire [15:0] _5245;
    wire [15:0] _5247;
    wire [14:0] _5241;
    wire [15:0] _5242;
    wire [14:0] _5234;
    wire [15:0] _5235;
    wire [15:0] _5237;
    wire [14:0] _5231;
    wire [15:0] _5232;
    wire [14:0] _5224;
    wire [15:0] _5225;
    wire [15:0] _5227;
    wire [14:0] _5221;
    wire [15:0] _5222;
    wire [14:0] _5214;
    wire [15:0] _5215;
    wire [15:0] _5217;
    wire [14:0] _5211;
    wire [15:0] _5212;
    wire [14:0] _5204;
    wire [15:0] _5205;
    wire [15:0] _5207;
    wire [14:0] _5201;
    wire [15:0] _5202;
    wire [14:0] _5194;
    wire [15:0] _5195;
    wire [15:0] _5197;
    wire [14:0] _5191;
    wire [15:0] _5192;
    wire [15:0] _5187;
    wire [15:0] _5188;
    wire _5189;
    wire [15:0] _5198;
    wire _5199;
    wire [15:0] _5208;
    wire _5209;
    wire [15:0] _5218;
    wire _5219;
    wire [15:0] _5228;
    wire _5229;
    wire [15:0] _5238;
    wire _5239;
    wire [15:0] _5248;
    wire _5249;
    wire [15:0] _5258;
    wire _5259;
    wire [15:0] _5268;
    wire [7:0] _5182;
    wire [6:0] _5179;
    wire [7:0] _5181;
    wire [7:0] _5183;
    wire [6:0] _5176;
    wire [7:0] _5178;
    wire [6:0] _5169;
    wire [7:0] _5171;
    wire [7:0] _5173;
    wire [6:0] _5166;
    wire [7:0] _5168;
    wire [6:0] _5159;
    wire [7:0] _5161;
    wire [7:0] _5163;
    wire [6:0] _5156;
    wire [7:0] _5158;
    wire [6:0] _5149;
    wire [7:0] _5151;
    wire [7:0] _5153;
    wire [6:0] _5146;
    wire [7:0] _5148;
    wire [6:0] _5139;
    wire [7:0] _5141;
    wire [7:0] _5143;
    wire [6:0] _5136;
    wire [7:0] _5138;
    wire [6:0] _5129;
    wire [7:0] _5131;
    wire [7:0] _5133;
    wire [6:0] _5126;
    wire [7:0] _5128;
    wire [6:0] _5119;
    wire [7:0] _5121;
    wire [7:0] _5123;
    wire [6:0] _5116;
    wire [7:0] _5118;
    wire [6:0] _5109;
    wire [7:0] _5111;
    wire [7:0] _5113;
    wire [6:0] _5106;
    wire [7:0] _5108;
    reg [7:0] _5102;
    wire _4828;
    wire [7:0] _5103;
    wire [7:0] _4827;
    wire [7:0] _5104;
    wire _5105;
    wire [7:0] _5114;
    wire _5115;
    wire [7:0] _5124;
    wire _5125;
    wire [7:0] _5134;
    wire _5135;
    wire [7:0] _5144;
    wire _5145;
    wire [7:0] _5154;
    wire _5155;
    wire [7:0] _5164;
    wire _5165;
    wire [7:0] _5174;
    wire _5175;
    wire [7:0] _5184;
    wire [15:0] _5185;
    wire _4821;
    wire [15:0] _4824;
    wire _5276;
    wire [15:0] _5278;
    wire [15:0] _5274;
    wire [15:0] _5279;
    wire [15:0] _191;
    reg [15:0] _2768;
    wire _5295;
    wire _5291;
    wire _5289;
    wire _5290;
    wire _5292;
    wire _5287;
    wire _5293;
    wire _5297;
    wire _5299;
    wire _192;
    reg _4819;
    wire [15:0] _4825;
    reg [15:0] _5273;
    wire _5303;
    wire _5301;
    wire _5306;
    wire _4812;
    reg _4815;
    wire _4811;
    wire _4816;
    wire _5307;
    wire [1:0] _4807;
    wire _4809;
    wire _4810;
    wire _5309;
    wire _193;
    reg _1147;
    wire [15:0] _5316;
    wire [15:0] _5317;
    wire _5319;
    wire _5310;
    wire _5320;
    wire _5322;
    wire _5323;
    wire _5324;
    wire _5325;
    wire _5327;
    wire _5329;
    wire _194;
    reg _1144;
    wire [2:0] _196;
    wire [1:0] _1138;
    wire _1140;
    wire _1141;
    wire _1148;
    wire [15:0] _198;
    wire [15:0] _200;
    wire [15:0] _5367;
    wire [15:0] _5368;
    wire [15:0] _5369;
    wire _5371;
    wire _5342;
    wire _5343;
    wire _5345;
    wire _5346;
    wire _5347;
    wire _5348;
    wire _5350;
    wire _201;
    reg g_crc_bad;
    wire _5344;
    wire _5361;
    wire [5:0] _5359;
    wire _5360;
    wire _5362;
    wire _5363;
    wire _5364;
    wire _5365;
    wire _5366;
    wire _5354;
    wire _5352;
    wire _5351;
    wire _5353;
    wire _5355;
    wire _202;
    reg g_resid_chk;
    wire _5372;
    wire _5374;
    wire _5376;
    wire _203;
    reg _1137;
    wire _5380;
    wire _5378;
    wire _5381;
    wire _5383;
    wire _5385;
    wire _204;
    reg _1129;
    wire [15:0] _5392;
    wire [15:0] _5393;
    wire _5395;
    wire _5386;
    wire _5396;
    wire _5398;
    wire _5399;
    wire _5400;
    wire _5401;
    wire _5403;
    wire _5405;
    wire _205;
    reg _1126;
    wire [15:0] _207;
    wire [15:0] _209;
    wire [15:0] _5443;
    wire [15:0] _5444;
    wire [15:0] _5445;
    wire _5447;
    wire _5418;
    wire _5419;
    wire _5421;
    wire _5422;
    wire _5423;
    wire _5424;
    wire _5426;
    wire _210;
    reg g_crc_bad_0;
    wire _5420;
    wire _5437;
    wire _5436;
    wire _5438;
    wire _5439;
    wire _5440;
    wire _5441;
    wire _5442;
    wire _5430;
    wire _5428;
    wire _5427;
    wire _5429;
    wire _5431;
    wire _211;
    reg g_resid_chk_0;
    wire _5448;
    wire _5450;
    wire _5452;
    wire _212;
    reg _1123;
    wire [6:0] _214;
    wire [6:0] _1114;
    wire _1115;
    wire _1110;
    wire _1108;
    wire _1106;
    wire _1104;
    wire _1102;
    wire _1100;
    wire _1098;
    wire _5467;
    wire _5465;
    wire _5468;
    wire _5469;
    wire [7:0] _5516;
    wire [7:0] _5518;
    wire [7:0] _215;
    reg [7:0] _1096;
    wire _1097;
    wire _1099;
    wire _1101;
    wire _1103;
    wire _1105;
    wire _1107;
    wire _1109;
    wire _1111;
    wire _5459;
    wire _5458;
    wire _5460;
    wire _5455;
    wire _5454;
    wire _5456;
    wire _5461;
    wire _5462;
    wire _5463;
    wire _5520;
    wire _216;
    reg _1093;
    wire _1112;
    wire _1089;
    wire _1087;
    wire _1085;
    wire _1083;
    wire _1081;
    wire _1079;
    wire _1077;
    wire _1076;
    wire _1078;
    wire _1080;
    wire _1082;
    wire _1084;
    wire _1086;
    wire _1088;
    wire _1090;
    wire _218;
    wire f_flag6;
    wire [5:0] _5558;
    wire [5:0] _5556;
    wire [5:0] _5559;
    wire [5:0] _5552;
    wire [5:0] _5553;
    wire _5548;
    wire _5542;
    wire _5543;
    wire _5531;
    wire _5530;
    wire _5532;
    wire _5525;
    wire _5526;
    wire _5533;
    wire _5522;
    wire _5521;
    wire _5523;
    wire _5524;
    wire _5535;
    wire _219;
    reg _5529;
    wire _5544;
    wire _5541;
    wire _5545;
    wire _5538;
    wire _5539;
    wire _5282;
    wire _5280;
    wire _5281;
    wire _5283;
    reg _5286;
    wire _5536;
    wire _5537;
    wire _5540;
    wire _5546;
    wire _220;
    wire _5549;
    wire _5547;
    wire _5550;
    wire [5:0] _5561;
    reg [5:0] _5564;
    wire [5:0] f_rx_rc;
    wire _4262;
    wire _4279;
    wire _223;
    wire _4280;
    wire _4265;
    wire _4263;
    wire _5571;
    wire _5567;
    wire _5565;
    wire _5566;
    wire _5568;
    wire _5572;
    wire f_rx_push;
    wire _4264;
    wire _4266;
    wire _5554;
    wire [5:0] _5560;
    wire [5:0] _5573;
    reg [5:0] _5576;
    wire [5:0] f_rx_used;
    wire _1075;
    wire _1071;
    wire [6:0] _5596;
    wire [7:0] _5597;
    wire [3:0] _5592;
    wire [7:0] _5593;
    wire [5:0] _5589;
    wire [7:0] _5590;
    wire [6:0] _5586;
    wire [7:0] _5587;
    wire [1:0] _4527;
    wire _4525;
    wire [1:0] _4528;
    reg [7:0] _5595;
    wire [7:0] _5598;
    wire _5584;
    wire _5583;
    wire _5582;
    wire _5581;
    wire _5580;
    wire _5579;
    wire _5578;
    wire _5577;
    wire [7:0] _5585;
    wire [7:0] _5099;
    reg [7:0] _5599;
    wire [7:0] _5600;
    wire [7:0] _226;
    reg [7:0] f_tx_sr;
    wire _1067;
    wire [7:0] _228;
    wire [7:0] _5613;
    wire [7:0] _230;
    wire _232;
    wire [7:0] _5614;
    wire [7:0] _5611;
    wire [1:0] _5607;
    wire [1:0] _5606;
    wire [1:0] _5608;
    wire [1:0] _5604;
    wire [1:0] _5603;
    wire [1:0] _5602;
    wire [1:0] _5601;
    reg [1:0] _5605;
    wire [1:0] _5609;
    reg [7:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _233;
    reg [7:0] _1061;
    wire _1063;
    wire f_tx_head_mark;
    wire _5623;
    wire _5625;
    wire _5620;
    wire _5618;
    wire _5621;
    wire _5622;
    wire _5626;
    wire _234;
    reg f_tx_last;
    wire _1359;
    wire _1358;
    wire _1360;
    wire _1361;
    wire _1362;
    wire [3:0] _1356;
    reg _1363;
    wire _1364;
    wire [15:0] _1351;
    wire _1353;
    wire [15:0] _1341;
    wire [15:0] _1339;
    wire [15:0] _1338;
    wire _1336;
    wire _1337;
    wire [15:0] _1340;
    wire [15:0] _1342;
    wire [16:0] _1343;
    wire [16:0] _1344;
    reg [16:0] _1347;
    wire _1348;
    wire _1349;
    wire [15:0] _1331;
    wire _1333;
    wire [16:0] _1324;
    wire [15:0] _1274;
    wire [15:0] _1269;
    wire [15:0] _1268;
    wire _1266;
    wire _1267;
    wire [15:0] _1270;
    wire [15:0] _1275;
    wire [16:0] _1276;
    wire [16:0] _1325;
    reg [16:0] _1328;
    wire [16:0] _1264;
    wire _1329;
    wire _1330;
    wire _1334;
    wire _1350;
    wire [15:0] _5658;
    wire _5651;
    wire [15:0] _5652;
    wire [15:0] _5648;
    wire _5644;
    wire _5645;
    wire _5646;
    wire [15:0] _5649;
    wire _5641;
    wire _5642;
    wire [15:0] _5653;
    wire _5636;
    wire _5637;
    wire [15:0] _5659;
    wire [15:0] _5661;
    wire [15:0] _235;
    reg [15:0] _634;
    wire _1625;
    wire [2:0] _1627;
    wire _1622;
    wire [2:0] _1624;
    wire _1628;
    wire [2:0] _1629;
    wire _1617;
    wire [2:0] _1619;
    wire _1614;
    wire [2:0] _1616;
    wire _1620;
    wire [2:0] _1621;
    wire _1630;
    wire [2:0] _1631;
    wire _1607;
    wire [2:0] _1609;
    wire _1604;
    wire [2:0] _1606;
    wire _1610;
    wire [2:0] _1611;
    wire _1599;
    wire [2:0] _1601;
    wire [1:0] _5662;
    wire _5664;
    wire _5665;
    wire [127:0] _5666;
    wire [127:0] _236;
    reg [127:0] f_shadow3;
    wire [127:0] _1593;
    wire [7:0] _1594;
    wire [7:0] _1588;
    wire [7:0] _1587;
    wire _1585;
    wire _1586;
    wire [7:0] _1589;
    wire [7:0] _1595;
    wire _1596;
    wire [2:0] _1598;
    wire _1602;
    wire [2:0] _1603;
    wire _1612;
    wire [2:0] _1613;
    wire _1632;
    wire [2:0] _1633;
    reg [2:0] f_adjage3;
    wire _1481;
    wire [2:0] _1483;
    wire _1478;
    wire [2:0] _1480;
    wire _1484;
    wire [2:0] _1485;
    wire _1473;
    wire [2:0] _1475;
    wire _1470;
    wire [2:0] _1472;
    wire _1476;
    wire [2:0] _1477;
    wire _1486;
    wire [2:0] _1487;
    wire _1463;
    wire [2:0] _1465;
    wire _1460;
    wire [2:0] _1462;
    wire _1466;
    wire [2:0] _1467;
    wire _1455;
    wire [2:0] _1457;
    wire [7:0] _1450;
    wire [7:0] _1448;
    wire [1:0] _5667;
    wire _5669;
    wire _5670;
    wire [127:0] _5671;
    wire [127:0] _237;
    reg [127:0] f_shadow2;
    wire _5674;
    wire [127:0] _5675;
    wire [127:0] _5676;
    wire _5672;
    wire [127:0] _5677;
    wire [127:0] _238;
    reg [127:0] _590;
    wire [7:0] _1447;
    wire _1445;
    wire _1446;
    wire [7:0] _1449;
    wire [7:0] _1451;
    wire _1452;
    wire [2:0] _1454;
    wire _1458;
    wire [2:0] _1459;
    wire _1468;
    wire [2:0] _1469;
    wire _1488;
    wire [2:0] _1489;
    reg [2:0] f_adjage2;
    wire _1315;
    wire [2:0] _1317;
    wire _1312;
    wire [2:0] _1314;
    wire _1318;
    wire [2:0] _1319;
    wire _1307;
    wire [2:0] _1309;
    wire _1304;
    wire [2:0] _1306;
    wire _1310;
    wire [2:0] _1311;
    wire _1320;
    wire [2:0] _1321;
    wire _1297;
    wire [2:0] _1299;
    wire _1294;
    wire [2:0] _1296;
    wire _1300;
    wire [2:0] _1301;
    wire _1289;
    wire [2:0] _1291;
    wire [7:0] _1284;
    wire [7:0] _1282;
    wire [1:0] _5678;
    wire _5680;
    wire _5681;
    wire [127:0] _5682;
    wire [127:0] _239;
    reg [127:0] f_shadow1;
    wire _5685;
    wire [127:0] _5686;
    wire [127:0] _5687;
    wire _5683;
    wire [127:0] _5688;
    wire [127:0] _240;
    reg [127:0] _593;
    wire [7:0] _1281;
    wire _1279;
    wire _1280;
    wire [7:0] _1283;
    wire [7:0] _1285;
    wire _1286;
    wire [2:0] _1288;
    wire _1292;
    wire [2:0] _1293;
    wire _1302;
    wire [2:0] _1303;
    wire _1322;
    wire [2:0] _1323;
    reg [2:0] f_adjage1;
    wire _1006;
    wire [2:0] _1007;
    wire [2:0] _1003;
    wire [2:0] _1000;
    wire _5690;
    wire [2:0] _5692;
    wire _5689;
    wire [2:0] _5693;
    wire [2:0] _241;
    reg [2:0] f_tage0;
    wire _995;
    wire _996;
    wire _990;
    wire _997;
    wire _998;
    wire [2:0] _1001;
    wire _987;
    wire _988;
    wire _986;
    wire _989;
    wire [2:0] _1004;
    wire _983;
    wire _982;
    wire _984;
    wire _985;
    wire [2:0] _1008;
    wire _979;
    wire _980;
    wire [2:0] _1009;
    wire _977;
    wire [2:0] _1010;
    wire _972;
    wire [2:0] _973;
    wire [2:0] _969;
    wire [2:0] _966;
    wire _5695;
    wire [2:0] _5697;
    wire _5694;
    wire [2:0] _5698;
    wire [2:0] _242;
    reg [2:0] f_tage1;
    wire _961;
    wire _962;
    wire _956;
    wire _963;
    wire _964;
    wire [2:0] _967;
    wire _953;
    wire _954;
    wire _952;
    wire _955;
    wire [2:0] _970;
    wire _949;
    wire _948;
    wire _950;
    wire _951;
    wire [2:0] _974;
    wire _945;
    wire _946;
    wire [2:0] _975;
    wire _943;
    wire [2:0] _976;
    wire _1011;
    wire [2:0] _1012;
    wire _936;
    wire [2:0] _937;
    wire [2:0] _933;
    wire [2:0] _930;
    wire _5700;
    wire [2:0] _5702;
    wire _5699;
    wire [2:0] _5703;
    wire [2:0] _243;
    reg [2:0] f_tage2;
    wire _925;
    wire _926;
    wire _920;
    wire _927;
    wire _928;
    wire [2:0] _931;
    wire _917;
    wire _918;
    wire _916;
    wire _919;
    wire [2:0] _934;
    wire _913;
    wire _912;
    wire _914;
    wire _915;
    wire [2:0] _938;
    wire _909;
    wire _910;
    wire [2:0] _939;
    wire _907;
    wire [2:0] _940;
    wire _902;
    wire [2:0] _903;
    wire [2:0] _899;
    wire [2:0] _896;
    wire _5705;
    wire [2:0] _5707;
    wire _5704;
    wire [2:0] _5708;
    wire [2:0] _244;
    reg [2:0] f_tage3;
    wire _891;
    wire _892;
    wire _886;
    wire _893;
    wire _894;
    wire [2:0] _897;
    wire _883;
    wire _884;
    wire _882;
    wire _885;
    wire [2:0] _900;
    wire _879;
    wire _878;
    wire _880;
    wire _881;
    wire [2:0] _904;
    wire _875;
    wire _876;
    wire [2:0] _905;
    wire _873;
    wire [2:0] _906;
    wire _941;
    wire [2:0] _942;
    wire _1013;
    wire [2:0] _1014;
    wire _864;
    wire [2:0] _865;
    wire [2:0] _861;
    wire [2:0] _858;
    wire _5710;
    wire [2:0] _5712;
    wire _5709;
    wire [2:0] _5713;
    wire [2:0] _245;
    reg [2:0] f_tage4;
    wire _853;
    wire _854;
    wire _848;
    wire _855;
    wire _856;
    wire [2:0] _859;
    wire _845;
    wire _846;
    wire _844;
    wire _847;
    wire [2:0] _862;
    wire _841;
    wire _840;
    wire _842;
    wire _843;
    wire [2:0] _866;
    wire _837;
    wire _838;
    wire [2:0] _867;
    wire _835;
    wire [2:0] _868;
    wire _830;
    wire [2:0] _831;
    wire [2:0] _827;
    wire [2:0] _824;
    wire _5715;
    wire [2:0] _5717;
    wire _5714;
    wire [2:0] _5718;
    wire [2:0] _246;
    reg [2:0] f_tage5;
    wire _819;
    wire _820;
    wire _814;
    wire _821;
    wire _822;
    wire [2:0] _825;
    wire _811;
    wire _812;
    wire _810;
    wire _813;
    wire [2:0] _828;
    wire _807;
    wire _806;
    wire _808;
    wire _809;
    wire [2:0] _832;
    wire _803;
    wire _804;
    wire [2:0] _833;
    wire _801;
    wire [2:0] _834;
    wire _869;
    wire [2:0] _870;
    wire _794;
    wire [2:0] _795;
    wire [2:0] _791;
    wire [2:0] _788;
    wire _5720;
    wire [2:0] _5722;
    wire _5719;
    wire [2:0] _5723;
    wire [2:0] _247;
    reg [2:0] f_tage6;
    wire _783;
    wire _784;
    wire _778;
    wire _785;
    wire _786;
    wire [2:0] _789;
    wire _775;
    wire _776;
    wire _774;
    wire _777;
    wire [2:0] _792;
    wire _771;
    wire _770;
    wire _772;
    wire _773;
    wire [2:0] _796;
    wire _767;
    wire _768;
    wire [2:0] _797;
    wire _765;
    wire [2:0] _798;
    wire _760;
    wire [2:0] _761;
    wire [2:0] _757;
    wire [2:0] _754;
    wire _5725;
    wire [2:0] _5727;
    wire _5724;
    wire [2:0] _5728;
    wire [2:0] _248;
    reg [2:0] f_tage7;
    wire _737;
    wire _738;
    wire _732;
    wire _739;
    wire _752;
    wire [2:0] _755;
    wire _729;
    wire _730;
    wire _728;
    wire _731;
    wire [2:0] _758;
    wire _725;
    wire _724;
    wire _726;
    wire _727;
    wire [2:0] _762;
    wire _671;
    wire _672;
    wire [2:0] _763;
    wire [7:0] _667;
    wire [7:0] _665;
    wire [63:0] _5735;
    wire [63:0] _5734;
    wire [63:0] _5736;
    wire [63:0] _5733;
    wire [127:0] _5737;
    wire _5731;
    wire [127:0] _5732;
    wire [127:0] _5738;
    wire _5729;
    wire [127:0] _5739;
    wire [127:0] _249;
    reg [127:0] _596;
    wire [7:0] _664;
    wire _662;
    wire _663;
    wire [7:0] _666;
    wire [7:0] _668;
    wire _669;
    wire [2:0] _764;
    wire _799;
    wire [2:0] _800;
    wire _871;
    wire [2:0] _872;
    wire _1015;
    wire [2:0] _1016;
    reg [2:0] f_adjage0;
    reg [2:0] _5655;
    wire [2:0] _5657;
    wire [15:0] _6902;
    wire _6898;
    wire [15:0] _6899;
    wire [15:0] _6895;
    wire _6891;
    wire _6892;
    wire [8:0] _749;
    wire _750;
    wire [5:0] _747;
    wire [5:0] _746;
    wire _748;
    wire [8:0] _741;
    wire [8:0] _5740;
    wire [8:0] _5741;
    wire [8:0] _5743;
    wire [8:0] _250;
    reg [8:0] _742;
    wire [2:0] _743;
    wire _745;
    reg f_tick;
    wire _6893;
    wire [15:0] _6896;
    wire [2:0] _5745;
    wire [2:0] _5746;
    wire [2:0] _5748;
    wire [2:0] _251;
    reg [2:0] f_ent_rst;
    wire _6888;
    wire [1:0] _718;
    wire _720;
    wire _721;
    wire _716;
    wire _722;
    wire [1:0] _679;
    wire _681;
    wire _682;
    wire _676;
    wire _253;
    wire _674;
    wire _677;
    wire _683;
    wire f_pre_fix;
    wire _6889;
    wire [15:0] _6900;
    wire [2:0] _5754;
    wire [2:0] _5755;
    wire [2:0] _5757;
    wire [2:0] _5758;
    wire [2:0] _254;
    reg [2:0] f_pf_got;
    wire [1:0] _6881;
    wire _6883;
    wire _6870;
    wire _2717;
    wire _2718;
    wire _2712;
    wire _2709;
    wire _2710;
    wire _2706;
    wire _2707;
    wire _6866;
    wire _6864;
    wire _2660;
    wire _2655;
    wire _6846;
    wire _6847;
    wire _6848;
    wire [1:0] _6851;
    wire _6839;
    wire _6840;
    wire _6841;
    wire _6842;
    wire [1:0] _6844;
    wire [2:0] _6825;
    wire [2:0] _6822;
    wire _6818;
    wire _6816;
    wire _6817;
    wire _6819;
    wire [2:0] _6823;
    wire _6814;
    wire [2:0] _6826;
    wire _6827;
    wire [2:0] _6808;
    wire _6804;
    wire _6802;
    wire _6803;
    wire _6805;
    wire [2:0] _6809;
    wire _6800;
    wire [2:0] _6811;
    wire _6812;
    wire _6828;
    wire _6829;
    wire _6830;
    wire _6796;
    wire _6794;
    wire _6797;
    wire [15:0] _6789;
    wire _6790;
    wire _6787;
    wire _6791;
    wire _6785;
    wire _6786;
    wire _6792;
    wire _6798;
    wire _6831;
    wire [1:0] _6833;
    wire [1:0] _6835;
    wire [1:0] _6781;
    wire _6775;
    wire [1:0] _6777;
    wire [1:0] _6779;
    wire [1:0] _6782;
    wire [1:0] _6784;
    wire _2396;
    wire _2393;
    wire [13:0] _2384;
    wire [15:0] _2385;
    wire [14:0] _2381;
    wire [15:0] _2382;
    wire [15:0] _2386;
    wire [14:0] _2378;
    wire [15:0] _2379;
    wire _2376;
    wire [15:0] _2387;
    reg [15:0] _2390;
    wire _2391;
    wire _2375;
    wire _2392;
    wire _2367;
    wire [17:0] _2344;
    wire [18:0] _2340;
    wire [18:0] _2338;
    reg [18:0] _2341;
    wire _2342;
    wire _2343;
    wire [18:0] _2345;
    wire [17:0] _2336;
    wire _2334;
    wire _2335;
    wire [18:0] _2337;
    wire _2346;
    wire [17:0] _2331;
    wire _2326;
    wire _2325;
    wire _2327;
    wire [16:0] _2321;
    wire _2314;
    wire [1:0] _2315;
    wire [3:0] _2316;
    wire [7:0] _2317;
    wire [15:0] _2318;
    wire [16:0] _2319;
    wire [16:0] _2312;
    wire [16:0] _2320;
    wire _2305;
    wire _6771;
    wire _6768;
    wire _6769;
    wire _6770;
    wire _2370;
    wire _2371;
    wire [15:0] _2311;
    wire [15:0] _6754;
    wire [15:0] _6755;
    wire [15:0] _6756;
    wire [15:0] _6758;
    wire [15:0] _6760;
    wire _5790;
    wire [16:0] _5782;
    reg [16:0] _5785;
    wire [16:0] _5777;
    wire [16:0] _5776;
    wire [16:0] _5778;
    reg [16:0] _5781;
    wire [7:0] _256;
    wire [8:0] _5794;
    wire [7:0] _5796;
    wire [7:0] _5797;
    wire [7:0] _5798;
    wire [7:0] _5800;
    wire [7:0] _257;
    reg [7:0] _5767;
    wire [8:0] _5793;
    wire [8:0] _5795;
    wire _5801;
    wire _5802;
    wire _5803;
    wire _5805;
    wire _258;
    reg g_extra;
    wire [16:0] _5786;
    wire [16:0] _5772;
    wire _5787;
    wire _5770;
    wire _5769;
    wire _5771;
    wire _5788;
    wire _5791;
    wire _5768;
    wire _5792;
    wire [15:0] _6762;
    wire _5763;
    wire _6751;
    wire _6744;
    wire _3512;
    wire _2425;
    wire _2424;
    wire _2423;
    wire _2422;
    wire _2421;
    wire _2420;
    wire _2419;
    wire _4570;
    wire _4563;
    wire _5806;
    wire _4556;
    wire _4557;
    wire _4558;
    wire _5808;
    wire _259;
    reg g_ck_slot;
    wire _4561;
    wire _261;
    wire _4559;
    wire _4560;
    wire _4562;
    wire _4564;
    wire _4568;
    wire _4569;
    wire f_strobe1;
    wire _4592;
    wire _4585;
    wire _6719;
    wire _5839;
    wire _5840;
    wire _262;
    reg _5811;
    wire _6706;
    wire _6704;
    wire _6705;
    reg _6707;
    wire [2:0] _264;
    wire [2:0] _6688;
    wire [2:0] _6689;
    wire [2:0] _6684;
    wire _6680;
    wire _6678;
    wire _6679;
    wire _6681;
    wire [2:0] _6685;
    wire _6676;
    wire [2:0] _6690;
    wire [2:0] _6691;
    wire [2:0] _6670;
    wire [2:0] _6671;
    wire [2:0] _6666;
    wire _5835;
    wire _5834;
    wire _5833;
    wire _5832;
    wire _5831;
    wire _5830;
    wire _5829;
    wire _5825;
    wire _5824;
    wire _5823;
    wire _5822;
    wire _5821;
    wire _5820;
    wire _5819;
    wire _5849;
    wire _5851;
    wire _5853;
    wire _265;
    reg _2659;
    wire [7:0] _5857;
    wire [7:0] _266;
    reg [7:0] _5856;
    wire [7:0] _267;
    wire _5812;
    wire _5813;
    wire [7:0] _5814;
    wire _268;
    wire _3487;
    wire [5:0] _6480;
    wire [5:0] _6478;
    wire [5:0] _6481;
    wire _2926;
    wire _4901;
    wire _4898;
    wire _270;
    wire _4899;
    wire _6474;
    wire _2957;
    wire _2958;
    wire _2181;
    wire [2:0] _2175;
    wire _2170;
    wire g_tx_bit;
    wire _2171;
    wire _2172;
    wire _2173;
    wire [2:0] _2176;
    wire _2178;
    wire _2179;
    wire _2144;
    wire _2180;
    wire _2182;
    reg _2185;
    wire _2137;
    wire [5:0] _2128;
    wire _2129;
    wire _2130;
    wire [9:0] _2124;
    wire _2126;
    wire _2127;
    wire _2131;
    wire _6462;
    wire _6463;
    wire _6464;
    wire [1:0] _6467;
    wire _6455;
    wire _6456;
    wire _6457;
    wire _6458;
    wire [1:0] _6460;
    wire [2:0] _6441;
    wire [2:0] _6438;
    wire _6434;
    wire _6432;
    wire _6433;
    wire _6435;
    wire [2:0] _6439;
    wire _6430;
    wire [2:0] _6442;
    wire _6443;
    wire [2:0] _6424;
    wire _6420;
    wire _6418;
    wire _6419;
    wire _6421;
    wire [2:0] _6425;
    wire _6416;
    wire [2:0] _6427;
    wire _6428;
    wire _6444;
    wire _6445;
    wire _6446;
    wire _6412;
    wire _6410;
    wire _6413;
    wire [15:0] _6405;
    wire _6406;
    wire _6403;
    wire _6407;
    wire _6401;
    wire _6402;
    wire _6408;
    wire _6414;
    wire _6447;
    wire [1:0] _6449;
    wire [1:0] _6451;
    wire [1:0] _6397;
    wire _6391;
    wire [1:0] _6393;
    wire [1:0] _6395;
    wire [1:0] _6398;
    wire _5888;
    wire _5889;
    wire _271;
    reg _5860;
    wire _5901;
    wire _5899;
    wire _5900;
    reg _5902;
    wire _5903;
    wire _5904;
    wire _5896;
    wire _5893;
    wire _5890;
    wire _5891;
    wire _5894;
    wire _5895;
    wire _5897;
    wire _5905;
    wire _5907;
    wire _5909;
    wire _5911;
    wire _5913;
    wire _272;
    reg f_lane1_out;
    wire _2875;
    wire _2876;
    wire _2063;
    wire _2060;
    wire [13:0] _2051;
    wire [15:0] _2052;
    wire [14:0] _2048;
    wire [15:0] _2049;
    wire [15:0] _2053;
    wire [14:0] _2045;
    wire [15:0] _2046;
    wire _2043;
    wire [15:0] _2054;
    reg [15:0] _2057;
    wire _2058;
    wire _2042;
    wire _2059;
    wire _2034;
    wire [17:0] _2011;
    wire [18:0] _2005;
    reg [18:0] _2008;
    wire _2009;
    wire _2010;
    wire [18:0] _2012;
    wire [17:0] _2003;
    wire _2001;
    wire _2002;
    wire [18:0] _2004;
    wire _2013;
    wire [17:0] _1998;
    wire _1993;
    wire _1992;
    wire _1994;
    wire [16:0] _1988;
    wire _1981;
    wire [1:0] _1982;
    wire [3:0] _1983;
    wire [7:0] _1984;
    wire [15:0] _1985;
    wire [16:0] _1986;
    wire [16:0] _1979;
    wire [16:0] _1987;
    wire _1972;
    wire _6387;
    wire _6384;
    wire _6385;
    wire _6386;
    wire _2037;
    wire _2038;
    wire [15:0] _1978;
    wire [15:0] _6370;
    wire [15:0] _6371;
    wire [15:0] _6372;
    wire [15:0] _6374;
    wire [15:0] _6376;
    wire _5945;
    wire [16:0] _5937;
    reg [16:0] _5940;
    wire [16:0] _5931;
    wire [16:0] _5933;
    reg [16:0] _5936;
    wire [7:0] _274;
    wire [8:0] _5949;
    wire [7:0] _5951;
    wire [7:0] _5952;
    wire [7:0] _5953;
    wire [7:0] _5955;
    wire [7:0] _275;
    reg [7:0] _5922;
    wire [8:0] _5948;
    wire [8:0] _5950;
    wire _5956;
    wire _5957;
    wire _5958;
    wire _5960;
    wire _276;
    reg g_extra_0;
    wire [16:0] _5941;
    wire [16:0] _5927;
    wire _5942;
    wire _5925;
    wire _5924;
    wire _5926;
    wire _5943;
    wire _5946;
    wire _5923;
    wire _5947;
    wire [15:0] _6378;
    wire _5918;
    wire _6367;
    wire _6360;
    wire _3519;
    wire _3493;
    wire [2:0] _278;
    wire [2:0] _6349;
    wire [2:0] _6350;
    wire [2:0] _6345;
    wire _6341;
    wire _6339;
    wire _6340;
    wire _6342;
    wire [2:0] _6346;
    wire _6337;
    wire [2:0] _6351;
    wire [2:0] _6352;
    wire [2:0] _6331;
    wire [2:0] _6332;
    wire [2:0] _6327;
    wire _6323;
    wire _6321;
    wire _6322;
    wire _6324;
    wire [2:0] _6328;
    wire _6319;
    wire [2:0] _6333;
    wire [7:0] _5976;
    wire [7:0] _5977;
    wire [7:0] _279;
    reg [7:0] g_lim;
    wire [15:0] _2120;
    wire [15:0] _281;
    wire [14:0] _5314;
    wire [15:0] _5315;
    wire [15:0] _5978;
    wire [15:0] _5979;
    wire [15:0] _5980;
    wire [15:0] _5982;
    wire [15:0] _282;
    reg [15:0] g_sr;
    wire [3:0] _5968;
    wire [3:0] _284;
    wire _5969;
    wire [3:0] _5970;
    wire [7:0] _5972;
    wire [5:0] _286;
    wire [7:0] _5966;
    wire [7:0] _5973;
    wire [15:0] _5974;
    wire _5975;
    wire _6003;
    wire [5:0] _5989;
    wire _5990;
    wire [9:0] _5985;
    wire _5987;
    wire _5983;
    wire _288;
    wire _5984;
    wire _5988;
    wire _5991;
    wire _5993;
    wire _5994;
    wire _5995;
    wire _5996;
    wire _5997;
    wire _5999;
    wire _6001;
    wire _289;
    reg g_len_cap;
    wire _6004;
    wire _6006;
    wire _290;
    reg g_len_known;
    wire [15:0] _2121;
    wire [15:0] _6311;
    wire [15:0] _6312;
    wire [15:0] _6313;
    wire _6286;
    wire _5884;
    wire _5883;
    wire _5882;
    wire _5881;
    wire _5880;
    wire _5879;
    wire _5878;
    wire _5874;
    wire _5873;
    wire _5872;
    wire _5871;
    wire _5870;
    wire _5869;
    wire _5868;
    wire [7:0] _2794;
    wire [7:0] _2793;
    wire [7:0] _2792;
    wire [7:0] _2791;
    wire [7:0] _2790;
    wire [7:0] _2789;
    wire [7:0] _2788;
    wire [7:0] _2787;
    wire [7:0] _2786;
    wire [7:0] _2785;
    wire [7:0] _2784;
    wire [7:0] _2783;
    wire [7:0] _2782;
    wire [7:0] _2781;
    wire [7:0] _2780;
    wire [127:0] _292;
    wire [7:0] _2779;
    reg [11:0] _2555;
    wire [11:0] _2724;
    wire [11:0] _6007;
    wire [11:0] _6008;
    wire [11:0] _293;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2725;
    wire [11:0] _2721;
    wire [11:0] _6009;
    wire [11:0] _6010;
    wire [11:0] _294;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2722;
    wire _1896;
    wire [11:0] _296;
    wire [12:0] _1884;
    wire _1890;
    wire _1891;
    wire _6014;
    wire _6015;
    wire _297;
    reg _2772;
    wire _6021;
    wire _6022;
    wire _299;
    wire _6016;
    wire _300;
    reg _6013;
    wire _6018;
    wire _2697;
    wire _2698;
    wire _2694;
    wire _2695;
    wire _2696;
    wire _2699;
    wire f_pkt_gh;
    wire _6019;
    wire _6023;
    wire _6025;
    wire _6027;
    wire _6029;
    wire _301;
    reg _2702;
    wire _6030;
    wire _302;
    wire _1892;
    wire _1893;
    wire _1894;
    wire _304;
    wire _1895;
    wire _1897;
    wire [11:0] _6031;
    wire [11:0] _305;
    reg [11:0] _2554;
    wire [11:0] _2723;
    wire [11:0] _2726;
    wire [11:0] _2727;
    wire [3:0] _6032;
    wire [3:0] _306;
    reg [3:0] _2778;
    reg [7:0] _2795;
    wire _2689;
    wire _2690;
    wire _2230;
    wire _2231;
    wire [12:0] _2225;
    wire [11:0] _308;
    wire [12:0] _2224;
    wire [12:0] f_pkt_addr1;
    wire _2227;
    wire _2228;
    wire [11:0] _310;
    wire [11:0] _6045;
    wire [11:0] _6046;
    wire [11:0] _6043;
    wire _6041;
    wire [11:0] _6044;
    wire _2216;
    wire f_pkt_wr1;
    wire _6034;
    wire _6036;
    wire _6038;
    wire _311;
    reg f_pkt_wv1;
    wire _2192;
    wire _2218;
    wire _2187;
    wire f_pkt_push1;
    wire _2219;
    wire f_pkt_acc1;
    wire [11:0] _6047;
    wire [11:0] _6049;
    wire [11:0] _312;
    reg [11:0] _2222;
    wire _2223;
    wire _2229;
    wire _2232;
    wire _2686;
    wire _2681;
    wire _2676;
    wire _6057;
    wire _6059;
    wire _313;
    reg _2674;
    wire _2670;
    wire _2671;
    wire _2675;
    wire _2677;
    wire _2682;
    wire _2687;
    wire f_pkt_tx_req1;
    wire _2691;
    wire _6083;
    wire [6:0] _1885;
    wire _6063;
    wire [6:0] _315;
    wire _6061;
    wire _6064;
    wire [6:0] _6066;
    wire [6:0] _6067;
    wire [6:0] _316;
    reg [6:0] _1887;
    wire [12:0] _1889;
    wire _2538;
    wire _2539;
    wire [12:0] _2533;
    wire [11:0] _318;
    wire [12:0] _2532;
    wire [12:0] f_pkt_addr0;
    wire _2535;
    wire _2536;
    wire [11:0] _320;
    wire [11:0] _6073;
    wire [11:0] _6070;
    wire _6068;
    wire [11:0] _6071;
    wire [11:0] _6074;
    wire [11:0] _6076;
    wire [11:0] _321;
    reg [11:0] _2530;
    wire _2531;
    wire _2537;
    wire _2540;
    wire [1:0] _6079;
    wire [1:0] _6081;
    wire [1:0] _322;
    reg [1:0] _2214;
    wire _2524;
    wire _2210;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2522;
    wire _2526;
    wire _2517;
    wire f_pkt_push0;
    wire _2527;
    wire f_pkt_acc0;
    wire _6085;
    wire _6087;
    wire _323;
    reg f_pkt_wv0;
    wire _2663;
    wire _2664;
    wire _2667;
    wire _2668;
    wire _2669;
    wire f_pkt_g1;
    wire _6088;
    wire _6090;
    wire _6092;
    wire _324;
    reg _2685;
    wire [7:0] _6096;
    wire [7:0] _325;
    reg [7:0] _6095;
    wire [7:0] _326;
    wire _5093;
    wire _5094;
    reg [8:0] _5095;
    wire _5087;
    wire _5088;
    reg [8:0] _5089;
    wire _5081;
    wire _5082;
    reg [8:0] _5083;
    wire _5075;
    wire _5076;
    reg [8:0] _5077;
    wire _5069;
    wire _5070;
    reg [8:0] _5071;
    wire _5063;
    wire _5064;
    reg [8:0] _5065;
    wire _5057;
    wire _5058;
    reg [8:0] _5059;
    wire _5051;
    wire _5052;
    reg [8:0] _5053;
    wire _5045;
    wire _5046;
    reg [8:0] _5047;
    wire _5039;
    wire _5040;
    reg [8:0] _5041;
    wire _5033;
    wire _5034;
    reg [8:0] _5035;
    wire _5027;
    wire _5028;
    reg [8:0] _5029;
    wire _5021;
    wire _5022;
    reg [8:0] _5023;
    wire _5015;
    wire _5016;
    reg [8:0] _5017;
    wire _5009;
    wire _5010;
    reg [8:0] _5011;
    wire _5003;
    wire _5004;
    reg [8:0] _5005;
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
    wire [4:0] _6098;
    wire [4:0] _6099;
    wire [4:0] _327;
    reg [4:0] _4905;
    wire _4907;
    wire _4908;
    wire _6106;
    wire [7:0] _6107;
    wire [7:0] _6105;
    wire [7:0] _6108;
    wire [7:0] _328;
    reg [7:0] _6104;
    wire [7:0] _6183;
    wire [7:0] _6116;
    wire [7:0] _6114;
    wire [7:0] _6117;
    wire [7:0] _6118;
    wire [7:0] _329;
    reg [7:0] _6113;
    wire _4881;
    wire [7:0] _4883;
    wire _4879;
    wire [7:0] _4880;
    wire [7:0] _4884;
    wire [1:0] _4874;
    wire [7:0] _4876;
    wire [1:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _4877;
    wire [2:0] _4867;
    wire [7:0] _4869;
    wire [2:0] _4865;
    wire [7:0] _4866;
    wire [7:0] _4870;
    wire [3:0] _4860;
    wire [7:0] _4862;
    wire [3:0] _4858;
    wire [7:0] _4859;
    wire [7:0] _4863;
    wire [4:0] _4853;
    wire [7:0] _4855;
    wire [4:0] _4851;
    wire [7:0] _4852;
    wire [7:0] _4856;
    wire [5:0] _4846;
    wire [7:0] _4848;
    wire [5:0] _4844;
    wire [7:0] _4845;
    wire [7:0] _4849;
    wire [6:0] _4839;
    wire [7:0] _4841;
    wire [6:0] _4837;
    wire [7:0] _4838;
    wire [7:0] _4842;
    wire _6122;
    wire _6124;
    wire _6120;
    wire _6126;
    wire _6127;
    wire _330;
    reg f_rx_msb;
    wire [7:0] _4835;
    wire [2:0] _4830;
    wire [2:0] _4831;
    reg [7:0] _4885;
    wire [3:0] _6145;
    wire [3:0] _6144;
    wire [7:0] _6146;
    wire [1:0] _6142;
    wire [5:0] _6141;
    wire [7:0] _6143;
    wire _6139;
    wire [6:0] _6138;
    wire [7:0] _6140;
    reg [7:0] _6147;
    wire [3:0] _6135;
    wire [3:0] _6134;
    wire [7:0] _6136;
    wire [5:0] _6132;
    wire [1:0] _6131;
    wire [7:0] _6133;
    wire [6:0] _6129;
    reg [7:0] _5514;
    wire [3:0] _5497;
    wire [7:0] _5498;
    wire [5:0] _5493;
    wire [7:0] _5494;
    wire [6:0] _5489;
    wire [7:0] _5490;
    wire _332;
    wire [1:0] _5484;
    wire [3:0] _5485;
    wire [7:0] _5486;
    wire [7:0] _5487;
    wire _5483;
    wire [7:0] _5491;
    wire _5482;
    wire [7:0] _5495;
    wire _5481;
    wire [7:0] _5499;
    wire [7:0] _5515;
    wire _6128;
    wire [7:0] _6130;
    reg [7:0] _6137;
    reg [7:0] _6148;
    wire [7:0] _6149;
    wire [7:0] _333;
    reg [7:0] f_rx_sr;
    wire [7:0] _4886;
    reg [7:0] f_eng_d;
    wire _6115;
    wire _6178;
    wire _6109;
    wire _6110;
    wire _6176;
    wire [3:0] _6165;
    wire [1:0] _5507;
    wire [4:0] _335;
    wire [2:0] _5504;
    wire [2:0] _5480;
    wire _5505;
    wire [1:0] _5508;
    wire [4:0] _5478;
    wire [4:0] _5477;
    wire [4:0] _5476;
    wire [4:0] _5475;
    wire [4:0] _5474;
    wire [4:0] _5473;
    wire [4:0] _5472;
    wire [39:0] _337;
    wire [4:0] _5471;
    reg [4:0] _5479;
    wire [1:0] _5500;
    wire _5502;
    wire _5503;
    wire [1:0] _5509;
    reg [4:0] _6162;
    wire [4:0] _6157;
    wire [4:0] _6163;
    wire _6164;
    wire [3:0] _6167;
    wire _6153;
    wire [3:0] _6155;
    wire _6151;
    wire [3:0] _6168;
    wire _6150;
    wire [3:0] _6169;
    wire [3:0] _6170;
    wire [3:0] _338;
    reg [3:0] f_rx_n;
    wire _3024;
    wire _3025;
    wire [2:0] _3015;
    wire [2:0] _3014;
    wire [2:0] _3013;
    wire [2:0] _3012;
    reg [2:0] f_w_rx_pin;
    wire _3017;
    wire _3011;
    wire f_partial;
    wire _3019;
    wire _3026;
    wire [1:0] _3004;
    wire [1:0] _3003;
    wire [1:0] _3002;
    wire [1:0] _3001;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _3009;
    wire _3010;
    wire _3027;
    reg f_eng_push;
    wire _3036;
    wire _3033;
    wire _3034;
    wire _3032;
    wire _3035;
    wire _3037;
    wire _6179;
    wire _340;
    reg _6173;
    wire _341;
    wire _6174;
    wire _342;
    wire _6181;
    wire _343;
    reg f_eng_wait;
    wire [7:0] _6182;
    wire [7:0] _6184;
    wire [7:0] _6185;
    wire [7:0] _344;
    wire [7:0] _345;
    wire [8:0] _4894;
    wire [7:0] _347;
    wire _349;
    wire [8:0] _4893;
    wire [8:0] _4895;
    reg [8:0] _4909;
    wire [4:0] _6191;
    wire _6188;
    wire _3521;
    wire _3522;
    wire _3523;
    wire _3524;
    wire _3514;
    wire _3515;
    wire _3516;
    wire _3517;
    wire _3525;
    wire _3475;
    wire [1:0] _3469;
    wire [1:0] _3468;
    wire [1:0] _3470;
    wire [1:0] _3466;
    wire [1:0] _3465;
    wire [1:0] _3464;
    wire [1:0] _3463;
    reg [1:0] _3467;
    wire [1:0] f_a_tx_op;
    wire _3473;
    wire _3476;
    wire _6186;
    wire _6187;
    wire _350;
    wire _6189;
    wire [4:0] _6192;
    wire [4:0] _351;
    reg [4:0] _4892;
    reg [8:0] _5096;
    wire [7:0] _5097;
    wire _5861;
    wire _5862;
    wire [7:0] _5863;
    wire _352;
    wire _3498;
    wire _3496;
    wire _3497;
    wire _3499;
    wire [7:0] _5865;
    wire [6:0] _6199;
    wire [7:0] _6200;
    wire [6:0] _6197;
    wire [7:0] _6198;
    wire [7:0] _6201;
    wire [7:0] _6202;
    wire [7:0] _6203;
    wire [7:0] _6204;
    wire [7:0] _6205;
    wire [7:0] _6193;
    wire [7:0] _6194;
    wire [7:0] _6195;
    wire [7:0] _6196;
    wire [7:0] _6206;
    wire [7:0] _353;
    reg [7:0] g_byte;
    wire [7:0] _5866;
    wire _5867;
    wire [7:0] _5875;
    wire _355;
    wire [7:0] _5876;
    wire _5877;
    wire [2:0] _6214;
    wire [2:0] _6215;
    wire [2:0] _6216;
    wire [2:0] _6217;
    wire [2:0] _6218;
    wire [2:0] _6208;
    wire [2:0] _6209;
    wire [2:0] _6210;
    wire [2:0] _6211;
    wire [2:0] _6212;
    wire [2:0] _6219;
    wire [2:0] _6221;
    wire [2:0] _356;
    reg [2:0] g_bitpos;
    reg _5885;
    wire _358;
    wire [31:0] _360;
    wire [30:0] _6274;
    wire [31:0] _6276;
    wire _6267;
    wire _6268;
    wire [31:0] _6270;
    wire [30:0] _6264;
    wire [31:0] _6266;
    wire [31:0] _6271;
    wire [5:0] _362;
    wire [5:0] _6260;
    wire _6261;
    wire _6262;
    wire [9:0] _6255;
    wire _6257;
    wire _6258;
    wire _364;
    wire _6254;
    wire _6259;
    wire _6263;
    wire [31:0] _6272;
    wire [31:0] _6273;
    wire [5:0] _366;
    wire [5:0] _6231;
    wire [5:0] _6232;
    wire [5:0] _6233;
    wire [5:0] _6234;
    wire [5:0] _6225;
    wire [5:0] _6226;
    wire [5:0] _6227;
    wire [5:0] _6228;
    wire [5:0] _6229;
    wire [5:0] _6235;
    wire [5:0] _6236;
    wire [5:0] _6238;
    wire [5:0] _367;
    reg [5:0] g_left;
    wire _2166;
    wire _2167;
    wire _5334;
    wire _5333;
    wire _5335;
    wire _5336;
    wire [31:0] _6277;
    wire _2108;
    wire [31:0] _6278;
    wire [31:0] _6279;
    wire [31:0] _369;
    wire _6245;
    wire _6246;
    wire [31:0] _6248;
    wire [30:0] _6242;
    wire [31:0] _6244;
    wire [31:0] _6249;
    wire [30:0] _6239;
    wire [31:0] _6241;
    wire [31:0] _6250;
    wire [31:0] _6251;
    wire [31:0] _6252;
    wire [31:0] _6253;
    wire [31:0] _6280;
    wire [31:0] _6281;
    wire [31:0] _6283;
    wire [31:0] _370;
    reg [31:0] g_crc;
    wire _5340;
    wire _5341;
    wire _5886;
    wire _5887;
    wire _6284;
    wire _6285;
    wire _6287;
    wire _6289;
    wire _371;
    reg g_last;
    wire _2907;
    wire _2904;
    wire _2908;
    wire _6291;
    wire _6292;
    wire _6293;
    wire _6295;
    wire _372;
    reg g_prev;
    wire _2901;
    wire _6296;
    wire _6297;
    wire _373;
    reg _2897;
    wire _2893;
    wire _6299;
    wire _6301;
    wire _6303;
    wire _374;
    reg _2891;
    wire _2887;
    wire _2888;
    wire _2892;
    wire _2894;
    wire _2898;
    wire _2886;
    wire _2902;
    wire _2909;
    wire _2910;
    wire _2911;
    wire [15:0] _6314;
    wire [15:0] _6305;
    wire [15:0] _6306;
    wire [15:0] _6307;
    wire [15:0] _6308;
    wire [15:0] _6309;
    wire [15:0] _6315;
    wire [15:0] _6317;
    wire [15:0] _375;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2161;
    wire _2168;
    wire [2:0] _6334;
    wire [2:0] _6335;
    wire [2:0] _6353;
    wire [2:0] _6355;
    wire [2:0] _376;
    reg [2:0] g_run;
    wire _2106;
    wire [1:0] _378;
    wire _2101;
    wire _2102;
    wire _2107;
    wire _3490;
    wire _3491;
    wire _3494;
    wire _2095;
    wire _2094;
    wire _2093;
    wire _2092;
    wire _2091;
    wire _2090;
    wire _2089;
    wire _2088;
    wire [2:0] _380;
    reg f_samp1;
    wire _2082;
    wire _2083;
    reg _2079;
    wire _2080;
    wire _2072;
    wire _2071;
    wire _2070;
    wire _2069;
    wire _2068;
    wire _2067;
    wire _2066;
    wire _2065;
    wire [2:0] _382;
    reg _2073;
    reg _2076;
    wire _2081;
    wire _384;
    wire _2084;
    wire _2097;
    wire _2156;
    wire _2040;
    wire _2041;
    wire _2153;
    wire _2152;
    wire _2154;
    wire _2157;
    wire _2158;
    wire _2159;
    wire _2150;
    wire _2149;
    wire _2151;
    wire _2160;
    wire _3518;
    wire _3520;
    wire _6356;
    wire _6357;
    wire _6358;
    wire _6362;
    wire _6040;
    wire _6364;
    wire _6053;
    wire _6051;
    wire _6054;
    wire _6055;
    wire _6366;
    wire _385;
    reg _2680;
    wire _6368;
    wire _386;
    wire _2145;
    wire _388;
    wire _2146;
    wire _2147;
    wire _2148;
    wire _5915;
    wire _5914;
    wire _5916;
    wire _5917;
    wire _5919;
    wire [15:0] _6379;
    wire [15:0] _6381;
    wire [15:0] _389;
    reg [15:0] g_ph;
    wire _2036;
    wire _1966;
    wire _1965;
    wire _1964;
    wire _1963;
    wire _1962;
    wire _1961;
    wire _1960;
    wire _1959;
    reg _1967;
    reg _1970;
    wire _1971;
    wire _1990;
    wire _1991;
    wire _2039;
    wire [17:0] _2030;
    wire _2028;
    wire _2029;
    wire [18:0] _2031;
    wire [17:0] _2026;
    wire [14:0] _2017;
    wire [15:0] _2018;
    reg [15:0] _2021;
    wire [18:0] _2023;
    wire _2024;
    wire _2025;
    wire [18:0] _2027;
    wire _2032;
    wire _6382;
    wire _6383;
    wire _6388;
    wire _6390;
    wire _390;
    reg g_hoff;
    wire _1973;
    wire [16:0] _1989;
    wire [18:0] _1995;
    wire _1996;
    wire _1997;
    wire [18:0] _1999;
    wire [17:0] _1951;
    wire [18:0] _1944;
    wire [15:0] _392;
    wire [14:0] _1940;
    wire [18:0] _1942;
    wire [18:0] _1945;
    reg [18:0] _1948;
    wire _1949;
    wire _1950;
    wire [18:0] _1952;
    wire _2000;
    wire _2014;
    wire _1134;
    wire _1937;
    wire _1936;
    wire _1938;
    wire _2015;
    wire _2033;
    wire _2035;
    wire _2061;
    wire _1932;
    wire _1933;
    wire _1930;
    wire _1934;
    wire _1927;
    reg _1924;
    wire _1917;
    wire _1916;
    wire _1915;
    wire _1914;
    wire _1913;
    wire _1912;
    wire _1911;
    wire _1910;
    wire [2:0] _394;
    reg _1918;
    reg _1921;
    wire _1925;
    wire _1926;
    wire _1928;
    wire _1935;
    wire _2064;
    wire _1908;
    wire _1909;
    wire _2098;
    wire [1:0] _396;
    wire _2869;
    wire _2870;
    wire _398;
    wire _2866;
    wire _400;
    wire _2863;
    wire _2864;
    wire _2865;
    wire _2867;
    wire _2871;
    wire _2872;
    wire _2877;
    wire [1:0] _6400;
    wire [1:0] _6452;
    wire _2143;
    wire [1:0] _6454;
    wire _6223;
    wire [1:0] _6461;
    wire _2862;
    wire [1:0] _6468;
    wire _2859;
    wire _2860;
    wire [1:0] _6470;
    wire [1:0] _401;
    reg [1:0] g_mode;
    wire _1906;
    wire _1907;
    wire _2099;
    wire _2109;
    wire _2123;
    wire _2132;
    wire g_rx_push;
    reg g_push_r;
    wire _2186;
    wire _2959;
    wire _6100;
    wire _6101;
    wire _6472;
    wire _6475;
    wire _402;
    reg _2956;
    wire _2962;
    wire _2961;
    wire _2963;
    wire _2922;
    wire _2923;
    wire _2511;
    wire [2:0] _2505;
    wire _2500;
    wire g_tx_bit_0;
    wire _2501;
    wire _2502;
    wire _2503;
    wire [2:0] _2506;
    wire _2508;
    wire _2509;
    wire _2474;
    wire _2510;
    wire _2512;
    reg _2515;
    wire _2467;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2516;
    wire _2924;
    wire _5569;
    wire _404;
    wire _5570;
    wire _405;
    wire _4900;
    wire _4902;
    wire _6476;
    wire [5:0] _6482;
    reg [5:0] _6485;
    wire [5:0] _406;
    wire f_tx_empty;
    wire _3485;
    wire _3486;
    wire _3488;
    wire [7:0] _5816;
    wire [6:0] _6492;
    wire [7:0] _6493;
    wire [6:0] _6490;
    wire [7:0] _6491;
    wire [7:0] _6494;
    wire [7:0] _6495;
    wire [7:0] _6496;
    wire [7:0] _6497;
    wire [7:0] _6498;
    wire [7:0] _6486;
    wire [7:0] _6487;
    wire [7:0] _6488;
    wire [7:0] _6489;
    wire [7:0] _6499;
    wire [7:0] _407;
    reg [7:0] g_byte_0;
    wire _3482;
    wire _3479;
    wire _3480;
    wire _3483;
    wire [7:0] _5817;
    wire _5818;
    wire [7:0] _5826;
    wire _409;
    wire [7:0] _5827;
    wire _5828;
    wire [2:0] _6507;
    wire [5:0] _2458;
    wire _2459;
    wire _2460;
    wire [9:0] _2454;
    wire _2456;
    wire _2457;
    wire _2461;
    wire _2462;
    wire [2:0] _6508;
    wire [2:0] _6509;
    wire [2:0] _6510;
    wire [2:0] _6511;
    wire [2:0] _6501;
    wire [2:0] _6502;
    wire [2:0] _6503;
    wire [2:0] _6504;
    wire [2:0] _6505;
    wire [2:0] _6512;
    wire [2:0] _6514;
    wire [2:0] _410;
    reg [2:0] g_bitpos_0;
    reg _5836;
    wire _412;
    wire [31:0] _414;
    wire [30:0] _6567;
    wire [31:0] _6569;
    wire _6560;
    wire _6561;
    wire [31:0] _6563;
    wire [30:0] _6557;
    wire [31:0] _6559;
    wire [31:0] _6564;
    wire [5:0] _6553;
    wire _6554;
    wire _6555;
    wire [9:0] _6548;
    wire _6550;
    wire _6551;
    wire _6547;
    wire _6552;
    wire _6556;
    wire [31:0] _6565;
    wire [31:0] _6566;
    wire [5:0] _416;
    wire [5:0] _6524;
    wire [5:0] _6525;
    wire [5:0] _6526;
    wire [5:0] _6527;
    wire [5:0] _6518;
    wire [5:0] _6519;
    wire [5:0] _6520;
    wire [5:0] _6521;
    wire [5:0] _6522;
    wire [5:0] _6528;
    wire [5:0] _6529;
    wire [5:0] _6531;
    wire [5:0] _417;
    reg [5:0] g_left_0;
    wire _2496;
    wire _2497;
    wire _5410;
    wire _5409;
    wire _5411;
    wire _5412;
    wire [31:0] _6570;
    wire [31:0] _6571;
    wire [31:0] _6572;
    wire [31:0] _419;
    wire _6538;
    wire _6539;
    wire [31:0] _6541;
    wire [30:0] _6535;
    wire [31:0] _6537;
    wire [31:0] _6542;
    wire [30:0] _6532;
    wire [31:0] _6534;
    wire [31:0] _6543;
    wire [31:0] _6544;
    wire [31:0] _6545;
    wire [31:0] _6546;
    wire [31:0] _6573;
    wire [31:0] _6574;
    wire [31:0] _6576;
    wire [31:0] _420;
    reg [31:0] g_crc_0;
    wire _5416;
    wire _5417;
    wire [7:0] _6592;
    wire [7:0] _6593;
    wire [7:0] _421;
    reg [7:0] g_lim_0;
    wire [15:0] _2450;
    wire [15:0] _423;
    wire [14:0] _5390;
    wire [15:0] _5391;
    wire [15:0] _6594;
    wire [15:0] _6595;
    wire [15:0] _6596;
    wire [15:0] _6598;
    wire [15:0] _424;
    reg [15:0] g_sr_0;
    wire [3:0] _6584;
    wire [3:0] _426;
    wire _6585;
    wire [3:0] _6586;
    wire [7:0] _6588;
    wire [5:0] _428;
    wire [7:0] _6582;
    wire [7:0] _6589;
    wire [15:0] _6590;
    wire _6591;
    wire _6619;
    wire [5:0] _430;
    wire [5:0] _6605;
    wire _6606;
    wire [9:0] _6601;
    wire _6603;
    wire _432;
    wire _6599;
    wire _434;
    wire _6600;
    wire _6604;
    wire _6607;
    wire _6609;
    wire _6610;
    wire _6611;
    wire _6612;
    wire _6613;
    wire _6615;
    wire _6617;
    wire _435;
    reg g_len_cap_0;
    wire _6620;
    wire _6622;
    wire _436;
    reg g_len_known_0;
    wire [15:0] _2451;
    wire [15:0] _6650;
    wire _2439;
    wire _2453;
    wire [15:0] _6651;
    wire _2438;
    wire [15:0] _6652;
    wire _6625;
    wire _6623;
    wire _6624;
    wire _6626;
    wire _6628;
    wire _437;
    reg g_last_0;
    wire _2846;
    wire _2843;
    wire _2847;
    wire _6630;
    wire _6631;
    wire _6632;
    wire _6634;
    wire _438;
    reg g_prev_0;
    wire _2840;
    wire _6635;
    wire _6636;
    wire _439;
    reg _2836;
    wire _2832;
    wire _6638;
    wire _6640;
    wire _6642;
    wire _440;
    reg _2830;
    wire _2826;
    wire _2827;
    wire _2831;
    wire _2833;
    wire _2837;
    wire _2825;
    wire _2841;
    wire _2848;
    wire _2849;
    wire _2850;
    wire [15:0] _6653;
    wire [15:0] _6644;
    wire [15:0] _6645;
    wire [15:0] _6646;
    wire [15:0] _6647;
    wire [15:0] _6648;
    wire [15:0] _6654;
    wire [15:0] _6656;
    wire [15:0] _441;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _5837;
    wire _5838;
    wire _6662;
    wire _6660;
    wire _6661;
    wire _6663;
    wire [2:0] _6667;
    wire _6658;
    wire [2:0] _6672;
    wire [2:0] _6673;
    wire [2:0] _6674;
    wire [2:0] _6692;
    wire [2:0] _6694;
    wire [2:0] _442;
    reg [2:0] g_run_0;
    wire _2436;
    wire [1:0] _444;
    wire _2431;
    wire _2432;
    wire _2437;
    wire _2491;
    wire _2498;
    wire _6708;
    wire _6709;
    wire _6701;
    wire _6698;
    wire _6695;
    wire _6696;
    wire _6699;
    wire _6700;
    wire _6702;
    wire _6710;
    wire _6712;
    wire _6714;
    wire _6716;
    wire _6718;
    wire _445;
    reg f_lane0_out;
    wire _2814;
    wire _2815;
    wire _2808;
    wire _2809;
    wire _2805;
    wire _447;
    wire _2802;
    wire _2803;
    wire _2804;
    wire _2806;
    wire _2810;
    wire _2811;
    wire _2816;
    wire _4578;
    wire _4579;
    wire _4580;
    wire _6721;
    wire _448;
    reg g_ck_slot_0;
    wire _4583;
    wire _450;
    wire _4581;
    wire _4582;
    wire _4584;
    wire _4586;
    wire _4590;
    wire _4591;
    wire f_strobe0;
    wire _6722;
    wire _451;
    wire [6:0] _6736;
    wire [7:0] _6737;
    wire _453;
    wire _455;
    wire _6731;
    wire _6732;
    wire _6733;
    wire _6727;
    wire _6728;
    wire _6729;
    wire _6734;
    wire _6724;
    wire _6725;
    wire _6735;
    wire _456;
    wire [7:0] _6739;
    wire [7:0] _457;
    reg [7:0] f_strobes;
    wire _2418;
    wire [2:0] _459;
    reg f_samp0;
    wire _2415;
    wire _2416;
    reg _2412;
    wire _2413;
    wire _2405;
    wire _2404;
    wire _2403;
    wire _2402;
    wire _2401;
    wire _2400;
    wire _2399;
    wire _2398;
    wire [2:0] _461;
    reg _2406;
    reg _2409;
    wire _2414;
    wire _463;
    wire _2417;
    wire _2427;
    wire _2486;
    wire _2373;
    wire _2374;
    wire _2483;
    wire _2482;
    wire _2484;
    wire _2487;
    wire _2488;
    wire _2489;
    wire _2480;
    wire _2479;
    wire _2481;
    wire _2490;
    wire _3511;
    wire _3513;
    wire _6740;
    wire _6741;
    wire _6742;
    wire _6746;
    wire _6748;
    wire _6750;
    wire _464;
    reg _2654;
    wire _6752;
    wire _465;
    wire _2475;
    wire _2476;
    wire _2477;
    wire _2478;
    wire _5760;
    wire _5759;
    wire _5761;
    wire _5762;
    wire _5764;
    wire [15:0] _6763;
    wire [15:0] _6765;
    wire [15:0] _466;
    reg [15:0] g_ph_0;
    wire _2369;
    wire _2299;
    wire _2298;
    wire _2297;
    wire _2296;
    wire _2295;
    wire _2294;
    wire _2293;
    wire [7:0] _468;
    reg [7:0] _1958;
    wire _2292;
    reg _2300;
    reg _2303;
    wire _2304;
    wire _2323;
    wire _2324;
    wire _2372;
    wire [17:0] _2363;
    wire _2361;
    wire _2362;
    wire [18:0] _2364;
    wire [17:0] _2359;
    wire [14:0] _2350;
    wire [15:0] _2351;
    reg [15:0] _2354;
    wire gnd;
    wire [18:0] _2356;
    wire _2357;
    wire _2358;
    wire [18:0] _2360;
    wire _2365;
    wire _6766;
    wire _6767;
    wire _6772;
    wire _6774;
    wire _469;
    reg g_hoff_0;
    wire _2306;
    wire [16:0] _2322;
    wire [18:0] _2328;
    wire _2329;
    wire _2330;
    wire [18:0] _2332;
    wire [17:0] _2287;
    wire [18:0] _2280;
    wire [15:0] _471;
    wire [14:0] _2276;
    wire [18:0] _2278;
    wire [18:0] _2281;
    reg [18:0] _2284;
    wire _2285;
    wire _2286;
    wire [18:0] _2288;
    wire _2333;
    wire _2347;
    wire _1120;
    wire _2273;
    wire _2272;
    wire _2274;
    wire _2348;
    wire _2366;
    wire _2368;
    wire _2394;
    wire [1:0] _473;
    wire _2268;
    wire _2269;
    wire _2270;
    wire _2263;
    reg _2260;
    wire _2253;
    wire _2252;
    wire _2251;
    wire _2250;
    wire _2249;
    wire _2248;
    wire _2247;
    wire _2246;
    wire [2:0] _475;
    reg _2254;
    reg _2257;
    wire _2261;
    wire _2262;
    wire _2264;
    wire _2271;
    wire _2397;
    wire _477;
    wire _2244;
    wire _479;
    wire _2245;
    wire _2428;
    wire _2242;
    wire _2243;
    wire _2429;
    wire [1:0] _6836;
    wire _2473;
    wire [1:0] _6838;
    wire _6516;
    wire [1:0] _6845;
    wire _2801;
    wire [1:0] _6852;
    wire _2798;
    wire _2799;
    wire [1:0] _6854;
    wire [1:0] _480;
    reg [1:0] g_mode_0;
    wire _2266;
    wire _2650;
    wire _5848;
    wire _6860;
    wire _5844;
    wire [2:0] _4519;
    wire [2:0] _4518;
    wire [2:0] _4517;
    wire [2:0] _4516;
    reg [2:0] f_w_tx_pin;
    wire _4512;
    wire _4511;
    wire _4510;
    wire _4509;
    reg _4513;
    wire _6855;
    wire _6856;
    wire [2:0] _6858;
    wire [2:0] f_lane_cmd;
    wire _5842;
    wire _5845;
    wire _5846;
    wire _6862;
    wire _482;
    reg _2648;
    wire _484;
    wire _2644;
    wire _486;
    wire _2645;
    wire _2649;
    wire _2651;
    wire _2656;
    wire _2661;
    wire f_pkt_tx_req0;
    wire _2665;
    wire f_pkt_g0;
    wire _6863;
    wire _6865;
    wire _6867;
    wire _488;
    wire f_spec_we;
    wire _6869;
    wire _489;
    reg _2195;
    wire _2642;
    wire _2207;
    wire _491;
    wire _2206;
    wire f_store_we;
    wire [2:0] _6873;
    wire [2:0] _6874;
    wire [2:0] _6876;
    wire [2:0] _6877;
    wire [2:0] _492;
    reg [2:0] f_pf_n;
    wire _2201;
    wire _2202;
    wire _2197;
    wire _2203;
    wire f_fetch_rd;
    wire _2205;
    wire _2209;
    wire _2641;
    wire _2643;
    wire _2708;
    wire _2711;
    wire _2713;
    wire _2714;
    wire _2715;
    wire _2716;
    wire _2719;
    wire _6871;
    wire _6879;
    wire _6880;
    wire _493;
    reg f_pf_infl;
    wire _6884;
    wire [127:0] _6885;
    wire [127:0] _494;
    reg [127:0] f_shadow0;
    wire [63:0] _717;
    wire [2:0] _5633;
    wire [2:0] _5632;
    wire [2:0] _5634;
    wire [2:0] _5630;
    wire [2:0] _5629;
    wire [2:0] _5628;
    wire [2:0] _5627;
    reg [2:0] _5631;
    wire [2:0] f_a_rst;
    wire _6886;
    wire _6887;
    wire [15:0] _6903;
    wire [15:0] _6905;
    wire [15:0] _495;
    reg [15:0] _631;
    wire [1:0] _1260;
    reg [15:0] _1261;
    wire _1263;
    wire _1354;
    wire [1:0] _614;
    wire [3:0] _615;
    wire [7:0] _616;
    wire [111:0] _1228;
    wire [7:0] f_chgmask3;
    wire [111:0] _1222;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6911;
    wire [7:0] _6912;
    wire [7:0] _6913;
    wire [7:0] f_watch;
    wire [7:0] _6908;
    wire [7:0] _6909;
    wire [7:0] _6914;
    wire _497;
    wire _6906;
    wire [7:0] _6915;
    reg [7:0] _6918;
    wire [7:0] f_kept;
    wire [7:0] _617;
    reg [7:0] _556;
    wire [7:0] f_chg_now;
    wire _6920;
    wire [7:0] _6922;
    wire _6919;
    wire [7:0] _6923;
    wire [7:0] _6925;
    wire [7:0] _499;
    reg [7:0] f_changed;
    wire [7:0] _613;
    wire [7:0] f_changed_all;
    wire [7:0] _1254;
    wire _1256;
    wire _1257;
    wire [7:0] f_chgmask1;
    wire _1253;
    wire _1258;
    wire [7:0] _1247;
    wire [7:0] _1245;
    wire [7:0] _501;
    reg [7:0] _550;
    reg [7:0] f_pins_s;
    wire [7:0] _1246;
    wire [7:0] _1248;
    wire _1250;
    wire [111:0] _1216;
    wire f_valid1;
    wire _1251;
    wire _1259;
    wire _1355;
    wire _1365;
    wire _1404;
    wire _1405;
    wire _1409;
    wire f_fire1;
    wire [1:0] _1581;
    wire [1:0] f_winner;
    reg [5:0] _6935;
    wire _6936;
    wire _6937;
    wire [5:0] _6938;
    wire [5:0] _503;
    wire [5:0] _6929;
    wire [5:0] _504;
    reg [5:0] _6928;
    wire [1:0] f_policy;
    wire _6932;
    wire [5:0] _6933;
    wire [5:0] _6934;
    wire [5:0] _6939;
    wire _6930;
    wire [5:0] _6940;
    wire [5:0] _6941;
    wire [5:0] _505;
    reg [5:0] _701;
    wire [5:0] _4731;
    wire _4732;
    wire _4733;
    wire _4734;
    wire _4739;
    wire _4744;
    wire _4749;
    wire _4730;
    wire _4750;
    wire _4777;
    wire _6943;
    wire _5750;
    wire _5751;
    wire _5749;
    wire _5752;
    wire _6945;
    wire _506;
    reg f_pf_on;
    wire vdd;
    wire _508;
    wire _510;
    wire _6946;
    wire _6947;
    wire _511;
    reg _689;
    wire _513;
    wire _690;
    wire _685;
    wire _686;
    wire _691;
    wire _695;
    wire _703;
    wire _715;
    wire _2997;
    wire _2998;
    wire f_entry_now;
    wire f_act_en;
    wire _6949;
    wire [15:0] _6965;
    wire [15:0] _6967;
    wire [15:0] _514;
    reg [15:0] f_clk0;
    wire [1:0] _3258;
    reg [15:0] _3259;
    wire [15:0] _3257;
    wire _3260;
    wire [63:0] _678;
    wire _3255;
    wire _3253;
    wire _3254;
    wire _3256;
    wire _3261;
    wire _3266;
    wire _3274;
    wire f_viol_now;
    wire [2:0] _6973;
    wire [2:0] _6976;
    wire _6969;
    wire [2:0] _6977;
    wire _6968;
    wire [2:0] _6982;
    wire [2:0] _6984;
    wire [2:0] _515;
    reg [2:0] f_beat_r;
    wire _646;
    wire f_in_fetch;
    wire _647;
    wire [127:0] _6989;
    wire _6985;
    wire [127:0] _6990;
    wire [127:0] _516;
    reg [127:0] _587;
    wire [511:0] f_rec;
    wire [111:0] _598;
    wire f_valid0;
    wire _606;
    wire _624;
    wire _1048;
    wire _1154;
    wire _1201;
    wire f_in_eval;
    wire _1202;
    wire _1211;
    wire f_fire0;
    wire _1677;
    wire _1678;
    wire _1792;
    wire [1:0] _7009;
    wire _6994;
    wire [1:0] _6996;
    wire _6992;
    wire [1:0] _7010;
    wire _6991;
    wire [1:0] _7013;
    wire _518;
    wire [1:0] _7015;
    wire [1:0] _7017;
    wire [1:0] _519;
    reg [1:0] _538;
    wire _540;
    wire _521;
    wire _4600;
    wire _4602;
    wire _7019;
    wire _7029;
    wire _522;
    reg f_sweeping;
    wire _7042;
    wire _523;
    reg f_image_valid;
    wire _525;
    wire _2748;
    wire _2754;
    wire _2757;
    wire [7:0] _7077;
    wire [7:0] _526;
    reg [7:0] f_pout;
    wire _3095;
    wire [23:0] _528;
    wire [2:0] _3091;
    reg _3102;
    wire [7:0] _530;
    wire _3090;
    wire _3112;
    wire [7:0] _3197;
    wire [7:0] _7079;
    assign _578 = 24'b000000000000000000000000;
    assign _581 = f_tr_first ? _578 : f_tr_gap;
    assign _582 = _576 ? _581 : _579;
    assign _1 = _582;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _579 <= _578;
        else
            _579 <= _1;
    end
    assign _1851 = { _579,
                     _556 };
    assign _1845 = _114[11:0];
    assign _1842 = _1835 < _1832;
    assign _1843 = _1817 & _1842;
    assign _1844 = _1843 ? _1832 : _1835;
    assign _1846 = _1844 < _1845;
    assign _1847 = _1846 ? _1845 : _1844;
    assign _1848 = _1828 ? _1844 : _1847;
    assign _1834 = 12'b000000000000;
    assign _1670 = 12'b111111111111;
    assign _1667 = _1665[11:0];
    assign _1664 = 13'b0000000000000;
    assign _1661 = 10'b0000000000;
    assign _1662 = { _1661,
                     _1658 };
    assign _1663 = _1654 - _1662;
    assign _1657 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1637 = f_adjage0;
        1:
            _1637 = f_adjage1;
        2:
            _1637 = f_adjage2;
        default:
            _1637 = f_adjage3;
        endcase
    end
    assign _2 = _1637;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1658 <= _1657;
        else
            _1658 <= _2;
    end
    assign _1659 = { _1661,
                     _1658 };
    assign _1644 = 13'b1111111111111;
    assign _1643 = _1641[12:0];
    assign _1638 = 16'b0001111111111111;
    assign _1642 = _1638 < _1641;
    assign _1645 = _1642 ? _1644 : _1643;
    assign _3 = _1645;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1654 <= _1664;
        else
            _1654 <= _3;
    end
    assign _1660 = _1654 < _1659;
    assign _1665 = _1660 ? _1664 : _1663;
    assign _1651 = 13'b0111111111111;
    assign _1666 = _1651 < _1665;
    assign _1669 = _1666 ? _1670 : _1667;
    assign _1649 = 1'b0;
    assign _1646 = 16'b1111111111111111;
    assign _1647 = _1641 == _1646;
    assign _4 = _1647;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1650 <= _1649;
        else
            _1650 <= _4;
    end
    assign _1671 = _1650 ? _1670 : _1669;
    assign _5 = _1671;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1835 <= _1834;
        else
            _1835 <= _5;
    end
    assign _1674 = _1641[11:0];
    always @* begin
        case (f_winner)
        0:
            _1640 = _625;
        1:
            _1640 = _1260;
        2:
            _1640 = _1426;
        default:
            _1640 = _1639;
        endcase
    end
    always @* begin
        case (_1640)
        0:
            _1641 = f_clk0;
        1:
            _1641 = _631;
        2:
            _1641 = _634;
        default:
            _1641 = _634;
        endcase
    end
    assign _1672 = 16'b0000111111111111;
    assign _1673 = _1672 < _1641;
    assign _1676 = _1673 ? _1670 : _1674;
    assign _6 = _1676;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1832 <= _1834;
        else
            _1832 <= _6;
    end
    assign _1836 = _1832 < _1835;
    assign _1837 = _1817 & _1836;
    assign _1838 = _1837 ? _1832 : _1835;
    assign _1829 = _114[23:12];
    assign _1839 = _1829 < _1838;
    assign _1840 = _1839 ? _1829 : _1838;
    assign _1827 = 8'b00000000;
    assign _1828 = _1812 == _1827;
    assign _1841 = _1828 ? _1838 : _1840;
    assign _1825 = 8'b11111111;
    assign _1824 = _1822[7:0];
    assign _1819 = 2'b10;
    assign _1818 = 2'b01;
    assign _1804 = _1800 == _1803;
    assign _1799 = _1795 & _1798;
    assign _1805 = _1799 & _1804;
    assign _7 = _1805;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1817 <= _1649;
        else
            _1817 <= _7;
    end
    assign _1820 = _1817 ? _1819 : _1818;
    assign _1814 = 7'b0000000;
    assign _1821 = { _1814,
                     _1820 };
    assign _1812 = _114[31:24];
    assign _1813 = { gnd,
                     _1812 };
    assign _1822 = _1813 + _1821;
    assign _1823 = _1822[8:8];
    assign _1826 = _1823 ? _1825 : _1824;
    assign _1849 = { _1826,
                     _1841,
                     _1848 };
    assign _9 = host_cov_wdata;
    assign _1850 = _1811 ? _1849 : _9;
    assign _1852 = f_tw_v ? _1851 : _1850;
    assign _1865 = _1811 | f_host_cov_we;
    assign _1866 = _1865 | f_tw_v;
    assign _1870 = ~ f_tw_v;
    assign _1863 = ~ f_sweeping;
    assign _1858 = ~ f_tw_v;
    assign _1856 = ~ _1798;
    assign _1854 = ~ _1811;
    assign _1853 = _76 & _540;
    assign _1855 = _1853 & _1854;
    assign _1857 = _1855 & _1856;
    assign _1859 = _1857 & _1858;
    assign f_host_cov_we = _1859 & _1863;
    assign _1868 = ~ f_host_cov_we;
    assign _1867 = ~ _1811;
    assign _1869 = _1867 & _1868;
    assign _1871 = _1869 & _1870;
    assign _13 = _1874;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1882 <= _1827;
        else
            _1882 <= _13;
    end
    assign _14 = _1803;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1878 <= _1827;
        else
            _1878 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1875 = _1798 ? _1803 : _16;
    assign _1879 = _1811 ? _1878 : _1875;
    assign _1883 = f_tw_v ? _1882 : _1879;
    assign _19 = host_rec_wdata;
    assign _2635 = _292[7:0];
    assign _2633 = 4'b0000;
    assign _2632 = _2555[3:0];
    assign _2634 = _2632 == _2633;
    assign _2636 = _2634 ? _2560 : _2635;
    assign _2630 = _292[15:8];
    assign _2628 = 4'b0001;
    assign _2627 = _2555[3:0];
    assign _2629 = _2627 == _2628;
    assign _2631 = _2629 ? _2560 : _2630;
    assign _2625 = _292[23:16];
    assign _2623 = 4'b0010;
    assign _2622 = _2555[3:0];
    assign _2624 = _2622 == _2623;
    assign _2626 = _2624 ? _2560 : _2625;
    assign _2620 = _292[31:24];
    assign _2618 = 4'b0011;
    assign _2617 = _2555[3:0];
    assign _2619 = _2617 == _2618;
    assign _2621 = _2619 ? _2560 : _2620;
    assign _2615 = _292[39:32];
    assign _2613 = 4'b0100;
    assign _2612 = _2555[3:0];
    assign _2614 = _2612 == _2613;
    assign _2616 = _2614 ? _2560 : _2615;
    assign _2610 = _292[47:40];
    assign _2608 = 4'b0101;
    assign _2607 = _2555[3:0];
    assign _2609 = _2607 == _2608;
    assign _2611 = _2609 ? _2560 : _2610;
    assign _2605 = _292[55:48];
    assign _2603 = 4'b0110;
    assign _2602 = _2555[3:0];
    assign _2604 = _2602 == _2603;
    assign _2606 = _2604 ? _2560 : _2605;
    assign _2600 = _292[63:56];
    assign _2598 = 4'b0111;
    assign _2597 = _2555[3:0];
    assign _2599 = _2597 == _2598;
    assign _2601 = _2599 ? _2560 : _2600;
    assign _2595 = _292[71:64];
    assign _2593 = 4'b1000;
    assign _2592 = _2555[3:0];
    assign _2594 = _2592 == _2593;
    assign _2596 = _2594 ? _2560 : _2595;
    assign _2590 = _292[79:72];
    assign _2588 = 4'b1001;
    assign _2587 = _2555[3:0];
    assign _2589 = _2587 == _2588;
    assign _2591 = _2589 ? _2560 : _2590;
    assign _2585 = _292[87:80];
    assign _2583 = 4'b1010;
    assign _2582 = _2555[3:0];
    assign _2584 = _2582 == _2583;
    assign _2586 = _2584 ? _2560 : _2585;
    assign _2580 = _292[95:88];
    assign _2578 = 4'b1011;
    assign _2577 = _2555[3:0];
    assign _2579 = _2577 == _2578;
    assign _2581 = _2579 ? _2560 : _2580;
    assign _2575 = _292[103:96];
    assign _2573 = 4'b1100;
    assign _2572 = _2555[3:0];
    assign _2574 = _2572 == _2573;
    assign _2576 = _2574 ? _2560 : _2575;
    assign _2570 = _292[111:104];
    assign _2568 = 4'b1101;
    assign _2567 = _2555[3:0];
    assign _2569 = _2567 == _2568;
    assign _2571 = _2569 ? _2560 : _2570;
    assign _2565 = _292[119:112];
    assign _2563 = 4'b1110;
    assign _2562 = _2555[3:0];
    assign _2564 = _2562 == _2563;
    assign _2566 = _2564 ? _2560 : _2565;
    assign _21 = host_pkt_wdata;
    assign _1901 = _1897 ? _21 : _1900;
    assign _22 = _1901;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1900 <= _1827;
        else
            _1900 <= _22;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2237 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2237;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pkt_wd1 <= _1827;
        else
            f_pkt_wd1 <= _24;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2545 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _26 = _2545;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pkt_wd0 <= _1827;
        else
            f_pkt_wd0 <= _26;
    end
    always @* begin
        case (_2214)
        0:
            _2560 = f_pkt_wd0;
        1:
            _2560 = f_pkt_wd1;
        2:
            _2560 = _1900;
        default:
            _2560 = _1900;
        endcase
    end
    assign _2559 = _292[127:120];
    assign _2557 = 4'b1111;
    assign _2556 = _2555[3:0];
    assign _2558 = _2556 == _2557;
    assign _2561 = _2558 ? _2560 : _2559;
    assign _2637 = { _2561,
                     _2566,
                     _2571,
                     _2576,
                     _2581,
                     _2586,
                     _2591,
                     _2596,
                     _2601,
                     _2606,
                     _2611,
                     _2616,
                     _2621,
                     _2626,
                     _2631,
                     _2636 };
    assign _2638 = f_store_we ? _19 : _2637;
    assign _2639 = f_store_we | f_rmw_go;
    assign _2693 = f_pkt_g0 | f_pkt_g1;
    assign _2704 = _2693 | f_pkt_gh;
    assign _2640 = f_fetch_rd | f_sweeping;
    assign _2705 = _2640 | _2704;
    assign _2720 = _2705 | _2719;
    assign _2739 = f_pf_n[1:0];
    assign _2738 = f_beat_r[1:0];
    assign _2740 = _703 ? _2739 : _2738;
    assign f_beat = { gnd,
                      _2740 };
    assign _2742 = f_beat[1:0];
    assign _2743 = { _701,
                     _2742 };
    assign _2736 = f_sw_cnt[11:4];
    assign _31 = host_rec_waddr;
    assign _2729 = f_pf_n[1:0];
    assign _2730 = { f_pf_loc,
                     _2729 };
    assign _2728 = _2727[11:4];
    assign _2731 = _2719 ? _2730 : _2728;
    assign _2732 = f_store_we ? _31 : _2731;
    assign _2737 = f_sweeping ? _2736 : _2732;
    assign _2744 = f_fetch_rd ? _2743 : _2737;
    assign _2761 = 1'b1;
    assign _2762 = _573 ? _2761 : _2760;
    assign _2763 = _576 ? _2762 : _2760;
    assign _2765 = _2757 ? _1649 : _2763;
    assign _33 = _2765;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2760 <= _1649;
        else
            _2760 <= _33;
    end
    assign _2769 = { _2222,
                     _2530 };
    assign _2796 = _2772 ? _2795 : _2775;
    assign _41 = _2796;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2775 <= _1827;
        else
            _2775 <= _41;
    end
    assign _2851 = 3'b001;
    assign _2852 = _2850 ? _2851 : _2823;
    assign _2821 = 3'b100;
    assign _2820 = 3'b010;
    assign _2822 = f_lane0_out ? _2821 : _2820;
    assign _2823 = _2816 ? _2822 : _2819;
    assign _2853 = _2429 ? _2852 : _2823;
    assign _2855 = _2801 ? _1657 : _2853;
    assign _2857 = _2799 ? _1657 : _2855;
    assign _44 = _2857;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2819 <= _1657;
        else
            _2819 <= _44;
    end
    assign _2920 = { _1120,
                     _1123,
                     _1126,
                     _1129,
                     gnd,
                     _2819 };
    assign _2913 = _2911 ? _2851 : _2884;
    assign _2883 = f_lane1_out ? _2821 : _2820;
    assign _2884 = _2877 ? _2883 : _2880;
    assign _2914 = _2099 ? _2913 : _2884;
    assign _2916 = _2862 ? _1657 : _2914;
    assign _2918 = _2860 ? _1657 : _2916;
    assign _45 = _2918;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2880 <= _1657;
        else
            _2880 <= _45;
    end
    assign _2919 = { _1134,
                     _1137,
                     _1144,
                     _1151,
                     gnd,
                     _2880 };
    assign _2921 = { _2919,
                     _2920 };
    assign _2949 = 8'b00000001;
    assign _2950 = _2944 + _2949;
    assign _2946 = _2944 == _1825;
    assign _2947 = ~ _2946;
    assign _2938 = ~ g_rx_push_0;
    assign _2935 = _2506 == _1657;
    assign _2936 = ~ _2935;
    assign _2932 = _2242 | _1120;
    assign _2929 = ~ _2473;
    assign _2930 = _2799 & _2929;
    assign _2931 = _2930 & _484;
    assign _2933 = _2931 & _2932;
    assign _2937 = _2933 & _2936;
    assign _2939 = _2937 & _2938;
    assign _2928 = _2924 & _2927;
    assign _2940 = _2928 | _2939;
    assign _2941 = _2940 | _97;
    assign _2948 = _2941 & _2947;
    assign _2951 = _2948 ? _2950 : _2944;
    assign _2953 = _52 ? _1827 : _2951;
    assign _47 = _2953;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2944 <= _1827;
        else
            _2944 <= _47;
    end
    assign _2989 = _2983 + _2949;
    assign _2985 = _2983 == _1825;
    assign _2986 = ~ _2985;
    assign _2977 = ~ g_rx_push;
    assign _2974 = _2176 == _1657;
    assign _2975 = ~ _2974;
    assign _2971 = _1906 | _1134;
    assign _2968 = ~ _2143;
    assign _2969 = _2860 & _2968;
    assign _2970 = _2969 & _455;
    assign _2972 = _2970 & _2971;
    assign _2976 = _2972 & _2975;
    assign _2978 = _2976 & _2977;
    assign _2927 = _404 ? _2926 : _1075;
    assign _2966 = _2963 & _2927;
    assign _2967 = _2965 | _2966;
    assign _2979 = _2967 | _2978;
    assign _2980 = _2979 | _96;
    assign _2987 = _2980 & _2986;
    assign _2990 = _2987 ? _2989 : _2983;
    assign _2992 = _52 ? _1827 : _2990;
    assign _48 = _2992;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2983 <= _1827;
        else
            _2983 <= _48;
    end
    assign _3050 = _3044 + _2949;
    assign _3046 = _3044 == _1825;
    assign _3047 = ~ _3046;
    assign _3040 = _3037 & _1075;
    assign _3041 = _3039 | _3040;
    assign _3048 = _3041 & _3047;
    assign _3051 = _3048 ? _3050 : _3044;
    assign _3053 = _52 ? _1827 : _3051;
    assign _49 = _3053;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3044 <= _1827;
        else
            _3044 <= _49;
    end
    assign _3065 = _3059 + _2949;
    assign _3061 = _3059 == _1825;
    assign _3062 = ~ _3061;
    assign _3063 = _3056 & _3062;
    assign _3066 = _3063 ? _3065 : _3059;
    assign _3068 = _52 ? _1827 : _3066;
    assign _50 = _3068;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3059 <= _1827;
        else
            _3059 <= _50;
    end
    assign _3085 = _3079 + _2949;
    assign _3081 = _3079 == _1825;
    assign _3082 = ~ _3081;
    assign _3076 = _3072 | _3075;
    assign _3083 = _3076 & _3082;
    assign _3086 = _3083 ? _3085 : _3079;
    assign _52 = host_drop_clear;
    assign _3088 = _52 ? _1827 : _3086;
    assign _53 = _3088;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3079 <= _1827;
        else
            _3079 <= _53;
    end
    assign _3089 = { _3079,
                     _3059,
                     _3044,
                     _2983,
                     _2944 };
    assign _3239 = f_poe == _1827;
    assign _3240 = ~ _3239;
    assign _3237 = _1157 == _1818;
    assign _3241 = _3237 & _3240;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3231 <= _1827;
        else
            _3231 <= _160;
    end
    assign _3222 = _160 & _55;
    assign _3223 = ~ _3222;
    assign _3224 = f_poe & _3223;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3227 <= _1827;
        else
            _3227 <= _3224;
    end
    assign _3214 = ~ _160;
    assign _55 = _3197;
    assign _3215 = _55 & _3214;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3218 <= _1827;
        else
            _3218 <= _3215;
    end
    assign _3228 = _3218 & _3227;
    assign _3232 = _3228 & _3231;
    assign _3234 = _3232 == _1827;
    assign _3235 = ~ _3234;
    assign _3211 = _2821 < f_beat_r;
    assign _3212 = f_in_fetch & _3211;
    assign _3208 = 2'b11;
    assign _3209 = _538 == _3208;
    assign _3213 = _3209 | _3212;
    assign _3205 = f_rx_used < f_rx_rc;
    assign _3203 = 6'b100000;
    assign _3204 = _3203 < f_rx_used;
    assign _3206 = _3204 | _3205;
    assign _3202 = _3203 < _406;
    assign _3207 = _3202 | _3206;
    assign f_trip_now = { _3207,
                          _3213,
                          _3235,
                          _3241 };
    assign _3243 = _3200 | f_trip_now;
    assign _3245 = _78 ? _2633 : _3243;
    assign _56 = _3245;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3200 <= _2633;
        else
            _3200 <= _56;
    end
    assign _3281 = 32'b00000000000000000000000000000000;
    assign _3457 = 32'b00000000010000000000000000000111;
    assign _3455 = _3451[31:31];
    assign _3458 = _3455 ? _3457 : _3281;
    assign _3447 = _3443[31:31];
    assign _3450 = _3447 ? _3457 : _3281;
    assign _3439 = _3435[31:31];
    assign _3442 = _3439 ? _3457 : _3281;
    assign _3431 = _3427[31:31];
    assign _3434 = _3431 ? _3457 : _3281;
    assign _3423 = _3419[31:31];
    assign _3426 = _3423 ? _3457 : _3281;
    assign _3415 = _3411[31:31];
    assign _3418 = _3415 ? _3457 : _3281;
    assign _3407 = _3403[31:31];
    assign _3410 = _3407 ? _3457 : _3281;
    assign _3399 = _3395[31:31];
    assign _3402 = _3399 ? _3457 : _3281;
    assign _3391 = _3387[31:31];
    assign _3394 = _3391 ? _3457 : _3281;
    assign _3383 = _3379[31:31];
    assign _3386 = _3383 ? _3457 : _3281;
    assign _3375 = _3371[31:31];
    assign _3378 = _3375 ? _3457 : _3281;
    assign _3367 = _3363[31:31];
    assign _3370 = _3367 ? _3457 : _3281;
    assign _3359 = _3355[31:31];
    assign _3362 = _3359 ? _3457 : _3281;
    assign _3351 = _3347[31:31];
    assign _3354 = _3351 ? _3457 : _3281;
    assign _3343 = _3339[31:31];
    assign _3346 = _3343 ? _3457 : _3281;
    assign _3335 = _3331[31:31];
    assign _3338 = _3335 ? _3457 : _3281;
    assign _3327 = _3323[31:31];
    assign _3330 = _3327 ? _3457 : _3281;
    assign _3319 = _3315[31:31];
    assign _3322 = _3319 ? _3457 : _3281;
    assign _3311 = _3307[31:31];
    assign _3314 = _3311 ? _3457 : _3281;
    assign _3303 = _3299[31:31];
    assign _3306 = _3303 ? _3457 : _3281;
    assign _3295 = _135[7:0];
    assign _3294 = _135[15:10];
    assign _3292 = { _3252,
                     _3252 };
    assign _3293 = _3291 & _3292;
    assign _3296 = { _3252,
                     _3278,
                     _3288,
                     _3293,
                     _3294,
                     _3295 };
    assign _3298 = { _3296,
                     _1834 };
    assign _3299 = _3282 ^ _3298;
    assign _3300 = _3299[30:0];
    assign _3302 = { _3300,
                     _1649 };
    assign _3307 = _3302 ^ _3306;
    assign _3308 = _3307[30:0];
    assign _3310 = { _3308,
                     _1649 };
    assign _3315 = _3310 ^ _3314;
    assign _3316 = _3315[30:0];
    assign _3318 = { _3316,
                     _1649 };
    assign _3323 = _3318 ^ _3322;
    assign _3324 = _3323[30:0];
    assign _3326 = { _3324,
                     _1649 };
    assign _3331 = _3326 ^ _3330;
    assign _3332 = _3331[30:0];
    assign _3334 = { _3332,
                     _1649 };
    assign _3339 = _3334 ^ _3338;
    assign _3340 = _3339[30:0];
    assign _3342 = { _3340,
                     _1649 };
    assign _3347 = _3342 ^ _3346;
    assign _3348 = _3347[30:0];
    assign _3350 = { _3348,
                     _1649 };
    assign _3355 = _3350 ^ _3354;
    assign _3356 = _3355[30:0];
    assign _3358 = { _3356,
                     _1649 };
    assign _3363 = _3358 ^ _3362;
    assign _3364 = _3363[30:0];
    assign _3366 = { _3364,
                     _1649 };
    assign _3371 = _3366 ^ _3370;
    assign _3372 = _3371[30:0];
    assign _3374 = { _3372,
                     _1649 };
    assign _3379 = _3374 ^ _3378;
    assign _3380 = _3379[30:0];
    assign _3382 = { _3380,
                     _1649 };
    assign _3387 = _3382 ^ _3386;
    assign _3388 = _3387[30:0];
    assign _3390 = { _3388,
                     _1649 };
    assign _3395 = _3390 ^ _3394;
    assign _3396 = _3395[30:0];
    assign _3398 = { _3396,
                     _1649 };
    assign _3403 = _3398 ^ _3402;
    assign _3404 = _3403[30:0];
    assign _3406 = { _3404,
                     _1649 };
    assign _3411 = _3406 ^ _3410;
    assign _3412 = _3411[30:0];
    assign _3414 = { _3412,
                     _1649 };
    assign _3419 = _3414 ^ _3418;
    assign _3420 = _3419[30:0];
    assign _3422 = { _3420,
                     _1649 };
    assign _3427 = _3422 ^ _3426;
    assign _3428 = _3427[30:0];
    assign _3430 = { _3428,
                     _1649 };
    assign _3435 = _3430 ^ _3434;
    assign _3436 = _3435[30:0];
    assign _3438 = { _3436,
                     _1649 };
    assign _3443 = _3438 ^ _3442;
    assign _3444 = _3443[30:0];
    assign _3446 = { _3444,
                     _1649 };
    assign _3451 = _3446 ^ _3450;
    assign _3452 = _3451[30:0];
    assign _3454 = { _3452,
                     _1649 };
    assign _3459 = _3454 ^ _3458;
    assign _3279 = _3252 | _3278;
    assign _3460 = _3279 ? _3459 : _3282;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3248 <= _1649;
        else
            _3248 <= _2757;
    end
    assign _3249 = _2757 | _3248;
    assign _3462 = _3249 ? _3281 : _3460;
    assign _58 = _3462;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3282 <= _3281;
        else
            _3282 <= _58;
    end
    assign _3495 = _2160 & _3494;
    assign _3500 = _3495 & _3499;
    assign _3484 = _2490 & _3483;
    assign _3489 = _3484 & _3488;
    assign _3501 = _3489 | _3500;
    assign _3477 = f_act_en & _3476;
    assign _3478 = _3477 & f_tx_empty;
    assign _3502 = _3478 | _3501;
    assign _3507 = _3502 ? _2761 : _3505;
    assign _3509 = _78 ? _1649 : _3507;
    assign _60 = _3509;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3505 <= _1649;
        else
            _3505 <= _60;
    end
    assign _3510 = f_act_en & _3476;
    assign _3526 = _3510 & _3525;
    assign _3531 = _3526 ? _2761 : _3529;
    assign _3533 = _78 ? _1649 : _3531;
    assign _62 = _3533;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3529 <= _1649;
        else
            _3529 <= _62;
    end
    assign _3534 = { _2676,
                     _2650 };
    assign _3596 = _3592 ? _3584 : _3595;
    assign _3598 = _78 ? _1657 : _3596;
    assign _67 = _3598;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3595 <= _1657;
        else
            _3595 <= _67;
    end
    assign _3591 = ~ _3590;
    assign _3581 = _3537 ? _2851 : _2820;
    assign _3577 = 3'b011;
    assign _3578 = _3553 ? _3577 : _2821;
    assign _3582 = _3548 ? _3581 : _3578;
    assign _3573 = 3'b101;
    assign _3572 = 3'b110;
    assign _3574 = _3565 ? _3573 : _3572;
    assign _3571 = 3'b111;
    assign _3575 = _3567 ? _3574 : _3571;
    assign _3583 = _3561 ? _3582 : _3575;
    assign _3566 = _270 & _404;
    assign _3562 = _491 | _76;
    assign _3563 = _3562 | _74;
    assign _3564 = _3563 | _304;
    assign _3565 = f_sweeping & _3564;
    assign _3567 = _3565 | _3566;
    assign _3568 = _3567 | _1893;
    assign _3555 = _174 & _172;
    assign _3556 = ~ _3555;
    assign _3554 = f_image_valid & _2753;
    assign _3557 = _3554 & _3556;
    assign _3558 = ~ _3557;
    assign _3559 = _525 & _3558;
    assign _3551 = _70[1:1];
    assign _3552 = _3551 & _2676;
    assign _70 = host_lane_we;
    assign _3549 = _70[0:0];
    assign _3550 = _3549 & _2650;
    assign _3553 = _3550 | _3552;
    assign _3560 = _3553 | _3559;
    assign _71 = _576;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tw_v <= _1649;
        else
            f_tw_v <= _71;
    end
    assign _3545 = _76 | _74;
    assign _3546 = _3545 & f_tw_v;
    assign _72 = _1798;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1811 <= _1649;
        else
            _1811 <= _72;
    end
    assign _3542 = _1798 | _1811;
    assign _3541 = _76 & _540;
    assign _3543 = _3541 & _3542;
    assign _3539 = ~ _540;
    assign _74 = host_cov_re;
    assign _76 = host_cov_we;
    assign _3538 = _76 | _74;
    assign _3540 = _3538 & _3539;
    assign _3544 = _3540 | _3543;
    assign _3547 = _3544 | _3546;
    assign _3536 = ~ _540;
    assign _3535 = _491 | _488;
    assign _3537 = _3535 & _3536;
    assign _3548 = _3537 | _3547;
    assign _3561 = _3548 | _3560;
    assign _3569 = _3561 | _3568;
    assign _3584 = _3569 ? _3583 : _1657;
    assign _3586 = _3584 == _1657;
    assign _3587 = ~ _3586;
    assign _3592 = _3587 & _3591;
    assign _3600 = _3592 ? _2761 : _3590;
    assign _78 = host_err_clear;
    assign _3602 = _78 ? _1649 : _3600;
    assign _79 = _3602;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3590 <= _1649;
        else
            _3590 <= _79;
    end
    assign _3074 = ~ _83;
    assign _3604 = _1874 + _2949;
    assign _3605 = _576 ? _3604 : _1874;
    assign _3607 = _2757 ? _1827 : _3605;
    assign _81 = _3607;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1874 <= _1827;
        else
            _1874 <= _81;
    end
    assign _3614 = _1874 == _1825;
    assign _3616 = _3614 ? _2761 : _573;
    assign _83 = host_trace_wrap;
    assign _574 = ~ _573;
    assign _575 = _574 | _83;
    assign _567 = 24'b111111111111111111111111;
    assign _3610 = 24'b000000000000000000000001;
    assign _3609 = f_tr_gap + _3610;
    assign _3611 = _570 ? _3610 : _3609;
    assign _3612 = _542 ? _3611 : f_tr_gap;
    assign _84 = _3612;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tr_gap <= _578;
        else
            f_tr_gap <= _84;
    end
    assign _568 = f_tr_gap == _567;
    assign _563 = f_tr_first | _562;
    assign _569 = _563 | _568;
    assign _570 = _542 & _569;
    assign _576 = _570 & _575;
    assign _3617 = _576 ? _3616 : _573;
    assign _3619 = _2757 ? _1649 : _3617;
    assign _85 = _3619;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _573 <= _1649;
        else
            _573 <= _85;
    end
    assign _87 = host_trace_mask;
    assign _558 = f_chg_now & _87;
    assign _560 = _558 == _1827;
    assign _561 = ~ _560;
    assign _3621 = _542 ? _1649 : f_tr_first;
    assign _3623 = _2757 ? _2761 : _3621;
    assign _88 = _3623;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tr_first <= _1649;
        else
            f_tr_first <= _88;
    end
    assign _546 = ~ f_tr_first;
    assign _541 = ~ _540;
    assign _542 = f_tr_on & _541;
    assign _547 = _542 & _546;
    assign _562 = _547 & _561;
    assign _3073 = _562 & _573;
    assign _3075 = _3073 & _3074;
    assign _89 = _1800;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1803 <= _1827;
        else
            _1803 <= _89;
    end
    assign _1800 = { _701,
                     f_winner };
    assign _3070 = _1800 == _1803;
    assign _3071 = ~ _3070;
    assign _3624 = ~ _1798;
    assign _3625 = _1795 & _3624;
    assign _90 = _3625;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1798 <= _1649;
        else
            _1798 <= _90;
    end
    assign _3626 = _2757 ? _174 : f_tr_on;
    assign _91 = _3626;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tr_on <= _1649;
        else
            f_tr_on <= _91;
    end
    assign _1794 = ~ f_tr_on;
    assign _1793 = _1792 & _172;
    assign _1795 = _1793 & _1794;
    assign _3069 = _1795 & _1798;
    assign _3072 = _3069 & _3071;
    assign _3627 = _3072 | _3075;
    assign _3632 = _3627 ? _2761 : _3630;
    assign _3634 = _2757 ? _1649 : _3632;
    assign _92 = _3634;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3630 <= _1649;
        else
            _3630 <= _92;
    end
    assign _3056 = _341 & _3055;
    assign _3639 = _3056 ? _2761 : _3637;
    assign _3641 = _2757 ? _1649 : _3639;
    assign _94 = _3641;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3637 <= _1649;
        else
            _3637 <= _94;
    end
    assign _3642 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3642;
    assign _96 = f_pkt_drop1;
    assign _3644 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3644;
    assign _97 = f_pkt_drop0;
    assign _3651 = _97 | _96;
    assign _3649 = _405 & _2926;
    assign _3038 = ~ _3037;
    assign _3031 = f_eng_wait & f_eng_push;
    assign _3039 = _3031 & _3038;
    assign _2964 = ~ _2963;
    assign _2960 = _2956 & _2959;
    assign _2965 = _2960 & _2964;
    assign _3646 = _2965 | _3039;
    assign _98 = _3646;
    assign _3647 = f_rx_push & _1075;
    assign _3648 = _3647 | _98;
    assign _3650 = _3648 | _3649;
    assign _3652 = _3650 | _3651;
    assign _3657 = _3652 ? _2761 : _3655;
    assign _3659 = _2757 ? _1649 : _3657;
    assign _99 = _3659;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3655 <= _1649;
        else
            _3655 <= _99;
    end
    assign _3664 = _717[61:61];
    assign _3663 = _678[61:61];
    assign _3665 = _703 ? _3664 : _3663;
    assign _3666 = f_entry_now & _3665;
    assign _3671 = _3666 ? _2761 : _3669;
    assign _103 = host_irq_ack;
    assign _3673 = _103 ? _1649 : _3671;
    assign _3675 = _2757 ? _1649 : _3673;
    assign _104 = _3675;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3669 <= _1649;
        else
            _3669 <= _104;
    end
    assign _3681 = f_policy == _3208;
    assign _3683 = _3681 ? _2761 : _3662;
    assign _3679 = f_policy == _3287;
    assign _3685 = _3679 ? _2761 : _3683;
    assign _3686 = f_viol_now ? _3685 : _3662;
    assign _3687 = _1792 ? _3662 : _3686;
    assign _3677 = _538 == _1819;
    assign _3688 = _3677 ? _3687 : _3662;
    assign _3690 = _2757 ? _1649 : _3688;
    assign _105 = _3690;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3662 <= _1649;
        else
            _3662 <= _105;
    end
    assign _3705 = ~ _3704;
    assign _107 = host_tx_wm;
    assign _3698 = { gnd,
                     _107 };
    assign _3699 = _3698 < _406;
    assign _3700 = ~ _3699;
    assign _109 = host_tx_wm_en;
    assign _3701 = _109 & _3700;
    assign _3693 = 5'b00001;
    assign _3691 = 5'b00000;
    assign _111 = host_rx_wm;
    assign _3692 = _111 == _3691;
    assign _3694 = _3692 ? _3693 : _111;
    assign _3695 = { gnd,
                     _3694 };
    assign _3696 = f_rx_rc < _3695;
    assign _3697 = ~ _3696;
    assign _3702 = _3697 | _3701;
    assign _3706 = _3702 | _3705;
    assign _3707 = _3706 | _3662;
    assign _3708 = _3707 | _3669;
    assign _114 = ram_cov_rdata;
    assign _3709 = ~ f_sweeping;
    assign _3710 = _540 & _3709;
    assign _3712 = _3710 ? _114 : _3281;
    assign _4257 = _3717 == _3571;
    assign _4258 = _3714 & _4257;
    assign _4255 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4259 <= _4255;
        else
            if (_4258)
                _4259 <= _135;
    end
    assign _4251 = _3717 == _3572;
    assign _4252 = _3714 & _4251;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4253 <= _4255;
        else
            if (_4252)
                _4253 <= _135;
    end
    assign _4245 = _3717 == _3573;
    assign _4246 = _3714 & _4245;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4247 <= _4255;
        else
            if (_4246)
                _4247 <= _135;
    end
    assign _4239 = _3717 == _2821;
    assign _4240 = _3714 & _4239;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4241 <= _4255;
        else
            if (_4240)
                _4241 <= _135;
    end
    assign _4233 = _3717 == _3577;
    assign _4234 = _3714 & _4233;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4235 <= _4255;
        else
            if (_4234)
                _4235 <= _135;
    end
    assign _4227 = _3717 == _2820;
    assign _4228 = _3714 & _4227;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4229 <= _4255;
        else
            if (_4228)
                _4229 <= _135;
    end
    assign _4221 = _3717 == _2851;
    assign _4222 = _3714 & _4221;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4223 <= _4255;
        else
            if (_4222)
                _4223 <= _135;
    end
    assign _3719 = _3717 + _2851;
    assign _3720 = _3714 ? _3719 : _3717;
    assign _117 = _3720;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3717 <= _1657;
        else
            _3717 <= _117;
    end
    assign _4215 = _3717 == _1657;
    assign _4216 = _3714 & _4215;
    assign _4188 = _4078 - _4183;
    assign _3728 = 29'b00000000000000000000000000000;
    assign _3730 = 29'b00000000000000000000000000001;
    assign _3731 = ts_hi_m1_n - _3730;
    assign _3724 = ts_reg[2:0];
    assign _3726 = _3724 == _3571;
    assign _3732 = _3726 ? _3731 : ts_hi_m1_n;
    assign _118 = _3732;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            ts_hi_m1_n <= _3728;
        else
            ts_hi_m1_n <= _118;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4185 = ts_reg[31:3];
    assign _3750 = _3737 + _2851;
    assign _3746 = _3737 == _3571;
    assign _3747 = ~ _3746;
    assign _3744 = _1205[0:0];
    assign _3748 = _3744 & _3747;
    assign _3751 = _3748 ? _3750 : _3737;
    assign _3741 = _1205[0:0];
    assign _3742 = ~ _3741;
    assign _3739 = f_changed[0:0];
    assign _3738 = f_chg_now[0:0];
    assign _3740 = _3738 & _3739;
    assign _3743 = _3740 & _3742;
    assign _3753 = _3743 ? _2851 : _3751;
    assign _3734 = _538 == _1818;
    assign _3754 = _3734 ? _3753 : _3737;
    assign _119 = _3754;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3737 <= _1657;
        else
            _3737 <= _119;
    end
    assign _4176 = _1205[0:0];
    assign _4178 = _4176 ? _3737 : _1657;
    assign _3771 = _3758 + _2851;
    assign _3767 = _3758 == _3571;
    assign _3768 = ~ _3767;
    assign _3765 = _1205[1:1];
    assign _3769 = _3765 & _3768;
    assign _3772 = _3769 ? _3771 : _3758;
    assign _3762 = _1205[1:1];
    assign _3763 = ~ _3762;
    assign _3760 = f_changed[1:1];
    assign _3759 = f_chg_now[1:1];
    assign _3761 = _3759 & _3760;
    assign _3764 = _3761 & _3763;
    assign _3774 = _3764 ? _2851 : _3772;
    assign _3755 = _538 == _1818;
    assign _3775 = _3755 ? _3774 : _3758;
    assign _120 = _3775;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3758 <= _1657;
        else
            _3758 <= _120;
    end
    assign _4173 = _1205[1:1];
    assign _4175 = _4173 ? _3758 : _1657;
    assign _4179 = _4135 ? _4178 : _4175;
    assign _3792 = _3779 + _2851;
    assign _3788 = _3779 == _3571;
    assign _3789 = ~ _3788;
    assign _3786 = _1205[2:2];
    assign _3790 = _3786 & _3789;
    assign _3793 = _3790 ? _3792 : _3779;
    assign _3783 = _1205[2:2];
    assign _3784 = ~ _3783;
    assign _3781 = f_changed[2:2];
    assign _3780 = f_chg_now[2:2];
    assign _3782 = _3780 & _3781;
    assign _3785 = _3782 & _3784;
    assign _3795 = _3785 ? _2851 : _3793;
    assign _3776 = _538 == _1818;
    assign _3796 = _3776 ? _3795 : _3779;
    assign _121 = _3796;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3779 <= _1657;
        else
            _3779 <= _121;
    end
    assign _4169 = _1205[2:2];
    assign _4171 = _4169 ? _3779 : _1657;
    assign _3813 = _3800 + _2851;
    assign _3809 = _3800 == _3571;
    assign _3810 = ~ _3809;
    assign _3807 = _1205[3:3];
    assign _3811 = _3807 & _3810;
    assign _3814 = _3811 ? _3813 : _3800;
    assign _3804 = _1205[3:3];
    assign _3805 = ~ _3804;
    assign _3802 = f_changed[3:3];
    assign _3801 = f_chg_now[3:3];
    assign _3803 = _3801 & _3802;
    assign _3806 = _3803 & _3805;
    assign _3816 = _3806 ? _2851 : _3814;
    assign _3797 = _538 == _1818;
    assign _3817 = _3797 ? _3816 : _3800;
    assign _122 = _3817;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3800 <= _1657;
        else
            _3800 <= _122;
    end
    assign _4166 = _1205[3:3];
    assign _4168 = _4166 ? _3800 : _1657;
    assign _4172 = _4138 ? _4171 : _4168;
    assign _4180 = _4137 ? _4179 : _4172;
    assign _3834 = _3821 + _2851;
    assign _3830 = _3821 == _3571;
    assign _3831 = ~ _3830;
    assign _3828 = _1205[4:4];
    assign _3832 = _3828 & _3831;
    assign _3835 = _3832 ? _3834 : _3821;
    assign _3825 = _1205[4:4];
    assign _3826 = ~ _3825;
    assign _3823 = f_changed[4:4];
    assign _3822 = f_chg_now[4:4];
    assign _3824 = _3822 & _3823;
    assign _3827 = _3824 & _3826;
    assign _3837 = _3827 ? _2851 : _3835;
    assign _3818 = _538 == _1818;
    assign _3838 = _3818 ? _3837 : _3821;
    assign _123 = _3838;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3821 <= _1657;
        else
            _3821 <= _123;
    end
    assign _4161 = _1205[4:4];
    assign _4163 = _4161 ? _3821 : _1657;
    assign _3855 = _3842 + _2851;
    assign _3851 = _3842 == _3571;
    assign _3852 = ~ _3851;
    assign _3849 = _1205[5:5];
    assign _3853 = _3849 & _3852;
    assign _3856 = _3853 ? _3855 : _3842;
    assign _3846 = _1205[5:5];
    assign _3847 = ~ _3846;
    assign _3844 = f_changed[5:5];
    assign _3843 = f_chg_now[5:5];
    assign _3845 = _3843 & _3844;
    assign _3848 = _3845 & _3847;
    assign _3858 = _3848 ? _2851 : _3856;
    assign _3839 = _538 == _1818;
    assign _3859 = _3839 ? _3858 : _3842;
    assign _124 = _3859;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3842 <= _1657;
        else
            _3842 <= _124;
    end
    assign _4158 = _1205[5:5];
    assign _4160 = _4158 ? _3842 : _1657;
    assign _4164 = _4142 ? _4163 : _4160;
    assign _3876 = _3863 + _2851;
    assign _3872 = _3863 == _3571;
    assign _3873 = ~ _3872;
    assign _3870 = _1205[6:6];
    assign _3874 = _3870 & _3873;
    assign _3877 = _3874 ? _3876 : _3863;
    assign _3867 = _1205[6:6];
    assign _3868 = ~ _3867;
    assign _3865 = f_changed[6:6];
    assign _3864 = f_chg_now[6:6];
    assign _3866 = _3864 & _3865;
    assign _3869 = _3866 & _3868;
    assign _3879 = _3869 ? _2851 : _3877;
    assign _3860 = _538 == _1818;
    assign _3880 = _3860 ? _3879 : _3863;
    assign _125 = _3880;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3863 <= _1657;
        else
            _3863 <= _125;
    end
    assign _4154 = _1205[6:6];
    assign _4156 = _4154 ? _3863 : _1657;
    assign _3897 = _3884 + _2851;
    assign _3893 = _3884 == _3571;
    assign _3894 = ~ _3893;
    assign _3891 = _1205[7:7];
    assign _3895 = _3891 & _3894;
    assign _3898 = _3895 ? _3897 : _3884;
    assign _3888 = _1205[7:7];
    assign _3889 = ~ _3888;
    assign _3886 = f_changed[7:7];
    assign _3885 = f_chg_now[7:7];
    assign _3887 = _3885 & _3886;
    assign _3890 = _3887 & _3889;
    assign _3900 = _3890 ? _2851 : _3898;
    assign _3881 = _538 == _1818;
    assign _3901 = _3881 ? _3900 : _3884;
    assign _126 = _3901;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3884 <= _1657;
        else
            _3884 <= _126;
    end
    assign _4151 = _1205[7:7];
    assign _4153 = _4151 ? _3884 : _1657;
    assign _4157 = _4145 ? _4156 : _4153;
    assign _4165 = _4144 ? _4164 : _4157;
    assign _4181 = _4141 ? _4180 : _4165;
    assign _4146 = _1234[7:7];
    assign _4145 = _1234[6:6];
    assign _4147 = _4145 | _4146;
    assign _4143 = _1234[5:5];
    assign _4142 = _1234[4:4];
    assign _4144 = _4142 | _4143;
    assign _4148 = _4144 | _4147;
    assign _4139 = _1234[3:3];
    assign _4138 = _1234[2:2];
    assign _4140 = _4138 | _4139;
    assign _4136 = _1234[1:1];
    assign _4135 = _1234[0:0];
    assign _4137 = _4135 | _4136;
    assign _4141 = _4137 | _4140;
    assign _4149 = _4141 | _4148;
    assign _4182 = _4149 ? _4181 : _1657;
    assign _3919 = _3906 + _2851;
    assign _3915 = _3906 == _3571;
    assign _3916 = ~ _3915;
    assign _3913 = f_changed[0:0];
    assign _3917 = _3913 & _3916;
    assign _3920 = _3917 ? _3919 : _3906;
    assign _3910 = f_changed[0:0];
    assign _3911 = ~ _3910;
    assign _3909 = f_chg_now[0:0];
    assign _3912 = _3909 & _3911;
    assign _3922 = _3912 ? _2851 : _3920;
    assign _3903 = _538 == _1819;
    assign _3908 = _3903 ? _1657 : _3906;
    assign _3902 = _538 == _1818;
    assign _3923 = _3902 ? _3922 : _3908;
    assign _127 = _3923;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3906 <= _1657;
        else
            _3906 <= _127;
    end
    assign _4124 = f_watch[0:0];
    assign _4123 = f_changed[0:0];
    assign _4125 = _4123 & _4124;
    assign _4127 = _4125 ? _3906 : _1657;
    assign _3941 = _3928 + _2851;
    assign _3937 = _3928 == _3571;
    assign _3938 = ~ _3937;
    assign _3935 = f_changed[1:1];
    assign _3939 = _3935 & _3938;
    assign _3942 = _3939 ? _3941 : _3928;
    assign _3932 = f_changed[1:1];
    assign _3933 = ~ _3932;
    assign _3931 = f_chg_now[1:1];
    assign _3934 = _3931 & _3933;
    assign _3944 = _3934 ? _2851 : _3942;
    assign _3925 = _538 == _1819;
    assign _3930 = _3925 ? _1657 : _3928;
    assign _3924 = _538 == _1818;
    assign _3945 = _3924 ? _3944 : _3930;
    assign _128 = _3945;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3928 <= _1657;
        else
            _3928 <= _128;
    end
    assign _4119 = f_watch[1:1];
    assign _4118 = f_changed[1:1];
    assign _4120 = _4118 & _4119;
    assign _4122 = _4120 ? _3928 : _1657;
    assign _4128 = _4122 < _4127;
    assign _4129 = _4128 ? _4127 : _4122;
    assign _3963 = _3950 + _2851;
    assign _3959 = _3950 == _3571;
    assign _3960 = ~ _3959;
    assign _3957 = f_changed[2:2];
    assign _3961 = _3957 & _3960;
    assign _3964 = _3961 ? _3963 : _3950;
    assign _3954 = f_changed[2:2];
    assign _3955 = ~ _3954;
    assign _3953 = f_chg_now[2:2];
    assign _3956 = _3953 & _3955;
    assign _3966 = _3956 ? _2851 : _3964;
    assign _3947 = _538 == _1819;
    assign _3952 = _3947 ? _1657 : _3950;
    assign _3946 = _538 == _1818;
    assign _3967 = _3946 ? _3966 : _3952;
    assign _129 = _3967;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3950 <= _1657;
        else
            _3950 <= _129;
    end
    assign _4112 = f_watch[2:2];
    assign _4111 = f_changed[2:2];
    assign _4113 = _4111 & _4112;
    assign _4115 = _4113 ? _3950 : _1657;
    assign _3985 = _3972 + _2851;
    assign _3981 = _3972 == _3571;
    assign _3982 = ~ _3981;
    assign _3979 = f_changed[3:3];
    assign _3983 = _3979 & _3982;
    assign _3986 = _3983 ? _3985 : _3972;
    assign _3976 = f_changed[3:3];
    assign _3977 = ~ _3976;
    assign _3975 = f_chg_now[3:3];
    assign _3978 = _3975 & _3977;
    assign _3988 = _3978 ? _2851 : _3986;
    assign _3969 = _538 == _1819;
    assign _3974 = _3969 ? _1657 : _3972;
    assign _3968 = _538 == _1818;
    assign _3989 = _3968 ? _3988 : _3974;
    assign _130 = _3989;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3972 <= _1657;
        else
            _3972 <= _130;
    end
    assign _4107 = f_watch[3:3];
    assign _4106 = f_changed[3:3];
    assign _4108 = _4106 & _4107;
    assign _4110 = _4108 ? _3972 : _1657;
    assign _4116 = _4110 < _4115;
    assign _4117 = _4116 ? _4115 : _4110;
    assign _4130 = _4117 < _4129;
    assign _4131 = _4130 ? _4129 : _4117;
    assign _4007 = _3994 + _2851;
    assign _4003 = _3994 == _3571;
    assign _4004 = ~ _4003;
    assign _4001 = f_changed[4:4];
    assign _4005 = _4001 & _4004;
    assign _4008 = _4005 ? _4007 : _3994;
    assign _3998 = f_changed[4:4];
    assign _3999 = ~ _3998;
    assign _3997 = f_chg_now[4:4];
    assign _4000 = _3997 & _3999;
    assign _4010 = _4000 ? _2851 : _4008;
    assign _3991 = _538 == _1819;
    assign _3996 = _3991 ? _1657 : _3994;
    assign _3990 = _538 == _1818;
    assign _4011 = _3990 ? _4010 : _3996;
    assign _131 = _4011;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3994 <= _1657;
        else
            _3994 <= _131;
    end
    assign _4098 = f_watch[4:4];
    assign _4097 = f_changed[4:4];
    assign _4099 = _4097 & _4098;
    assign _4101 = _4099 ? _3994 : _1657;
    assign _4029 = _4016 + _2851;
    assign _4025 = _4016 == _3571;
    assign _4026 = ~ _4025;
    assign _4023 = f_changed[5:5];
    assign _4027 = _4023 & _4026;
    assign _4030 = _4027 ? _4029 : _4016;
    assign _4020 = f_changed[5:5];
    assign _4021 = ~ _4020;
    assign _4019 = f_chg_now[5:5];
    assign _4022 = _4019 & _4021;
    assign _4032 = _4022 ? _2851 : _4030;
    assign _4013 = _538 == _1819;
    assign _4018 = _4013 ? _1657 : _4016;
    assign _4012 = _538 == _1818;
    assign _4033 = _4012 ? _4032 : _4018;
    assign _132 = _4033;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4016 <= _1657;
        else
            _4016 <= _132;
    end
    assign _4093 = f_watch[5:5];
    assign _4092 = f_changed[5:5];
    assign _4094 = _4092 & _4093;
    assign _4096 = _4094 ? _4016 : _1657;
    assign _4102 = _4096 < _4101;
    assign _4103 = _4102 ? _4101 : _4096;
    assign _4051 = _4038 + _2851;
    assign _4047 = _4038 == _3571;
    assign _4048 = ~ _4047;
    assign _4045 = f_changed[6:6];
    assign _4049 = _4045 & _4048;
    assign _4052 = _4049 ? _4051 : _4038;
    assign _4042 = f_changed[6:6];
    assign _4043 = ~ _4042;
    assign _4041 = f_chg_now[6:6];
    assign _4044 = _4041 & _4043;
    assign _4054 = _4044 ? _2851 : _4052;
    assign _4035 = _538 == _1819;
    assign _4040 = _4035 ? _1657 : _4038;
    assign _4034 = _538 == _1818;
    assign _4055 = _4034 ? _4054 : _4040;
    assign _133 = _4055;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4038 <= _1657;
        else
            _4038 <= _133;
    end
    assign _4086 = f_watch[6:6];
    assign _4085 = f_changed[6:6];
    assign _4087 = _4085 & _4086;
    assign _4089 = _4087 ? _4038 : _1657;
    assign _4073 = _4060 + _2851;
    assign _4069 = _4060 == _3571;
    assign _4070 = ~ _4069;
    assign _4067 = f_changed[7:7];
    assign _4071 = _4067 & _4070;
    assign _4074 = _4071 ? _4073 : _4060;
    assign _4064 = f_changed[7:7];
    assign _4065 = ~ _4064;
    assign _4063 = f_chg_now[7:7];
    assign _4066 = _4063 & _4065;
    assign _4076 = _4066 ? _2851 : _4074;
    assign _4057 = _538 == _1819;
    assign _4062 = _4057 ? _1657 : _4060;
    assign _4056 = _538 == _1818;
    assign _4077 = _4056 ? _4076 : _4062;
    assign _134 = _4077;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4060 <= _1657;
        else
            _4060 <= _134;
    end
    assign _4081 = f_watch[7:7];
    assign _4080 = f_changed[7:7];
    assign _4082 = _4080 & _4081;
    assign _4084 = _4082 ? _4060 : _1657;
    assign _4090 = _4084 < _4089;
    assign _4091 = _4090 ? _4089 : _4084;
    assign _4104 = _4091 < _4103;
    assign _4105 = _4104 ? _4103 : _4091;
    assign _4132 = _4105 < _4131;
    assign _4133 = _4132 ? _4131 : _4105;
    assign _4134 = f_unexp_now ? _4133 : _1657;
    assign _4183 = f_amb_now ? _4182 : _4134;
    assign _4078 = ts_reg[2:0];
    assign _4184 = _4078 < _4183;
    assign _4187 = _4184 ? ts_hi_m1 : _4185;
    assign _4189 = { _4187,
                     _4188 };
    assign _4190 = { _4189,
                     _701,
                     _3285,
                     f_pins_s };
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4193 <= _4255;
        else
            _4193 <= _4190;
    end
    assign _135 = _4193;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4217 <= _4255;
        else
            if (_4216)
                _4217 <= _135;
    end
    assign _4210 = _4208 + _2851;
    assign _4200 = _136 + _2628;
    assign _4198 = _136 - _2628;
    assign _4201 = _3714 ? _4200 : _4198;
    assign _3055 = _136 == _2593;
    assign _3713 = ~ _3055;
    assign _3714 = _341 & _3713;
    assign _4196 = _3714 ^ _4195;
    assign _4202 = _4196 ? _4201 : _136;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4205 <= _2633;
        else
            _4205 <= _4202;
    end
    assign _136 = _4205;
    assign _3704 = _136 == _2633;
    assign _4194 = ~ _3704;
    assign _138 = host_vlog_pop;
    assign _4195 = _138 & _4194;
    assign _4211 = _4195 ? _4210 : _4208;
    assign _139 = _4211;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4208 <= _1657;
        else
            _4208 <= _139;
    end
    always @* begin
        case (_4208)
        0:
            _4260 = _4217;
        1:
            _4260 = _4223;
        2:
            _4260 = _4229;
        3:
            _4260 = _4235;
        4:
            _4260 = _4241;
        5:
            _4260 = _4247;
        6:
            _4260 = _4253;
        default:
            _4260 = _4259;
        endcase
    end
    assign _4472 = 5'b11111;
    assign _4473 = _142 == _4472;
    assign _4474 = _4266 & _4473;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4475 <= _1827;
        else
            if (_4474)
                _4475 <= _344;
    end
    assign _4466 = 5'b11110;
    assign _4467 = _142 == _4466;
    assign _4468 = _4266 & _4467;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4469 <= _1827;
        else
            if (_4468)
                _4469 <= _344;
    end
    assign _4460 = 5'b11101;
    assign _4461 = _142 == _4460;
    assign _4462 = _4266 & _4461;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4463 <= _1827;
        else
            if (_4462)
                _4463 <= _344;
    end
    assign _4454 = 5'b11100;
    assign _4455 = _142 == _4454;
    assign _4456 = _4266 & _4455;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4457 <= _1827;
        else
            if (_4456)
                _4457 <= _344;
    end
    assign _4448 = 5'b11011;
    assign _4449 = _142 == _4448;
    assign _4450 = _4266 & _4449;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4451 <= _1827;
        else
            if (_4450)
                _4451 <= _344;
    end
    assign _4442 = 5'b11010;
    assign _4443 = _142 == _4442;
    assign _4444 = _4266 & _4443;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4445 <= _1827;
        else
            if (_4444)
                _4445 <= _344;
    end
    assign _4436 = 5'b11001;
    assign _4437 = _142 == _4436;
    assign _4438 = _4266 & _4437;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4439 <= _1827;
        else
            if (_4438)
                _4439 <= _344;
    end
    assign _4430 = 5'b11000;
    assign _4431 = _142 == _4430;
    assign _4432 = _4266 & _4431;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4433 <= _1827;
        else
            if (_4432)
                _4433 <= _344;
    end
    assign _4424 = 5'b10111;
    assign _4425 = _142 == _4424;
    assign _4426 = _4266 & _4425;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4427 <= _1827;
        else
            if (_4426)
                _4427 <= _344;
    end
    assign _4418 = 5'b10110;
    assign _4419 = _142 == _4418;
    assign _4420 = _4266 & _4419;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4421 <= _1827;
        else
            if (_4420)
                _4421 <= _344;
    end
    assign _4412 = 5'b10101;
    assign _4413 = _142 == _4412;
    assign _4414 = _4266 & _4413;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4415 <= _1827;
        else
            if (_4414)
                _4415 <= _344;
    end
    assign _4406 = 5'b10100;
    assign _4407 = _142 == _4406;
    assign _4408 = _4266 & _4407;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4409 <= _1827;
        else
            if (_4408)
                _4409 <= _344;
    end
    assign _4400 = 5'b10011;
    assign _4401 = _142 == _4400;
    assign _4402 = _4266 & _4401;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4403 <= _1827;
        else
            if (_4402)
                _4403 <= _344;
    end
    assign _4394 = 5'b10010;
    assign _4395 = _142 == _4394;
    assign _4396 = _4266 & _4395;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4397 <= _1827;
        else
            if (_4396)
                _4397 <= _344;
    end
    assign _4388 = 5'b10001;
    assign _4389 = _142 == _4388;
    assign _4390 = _4266 & _4389;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4391 <= _1827;
        else
            if (_4390)
                _4391 <= _344;
    end
    assign _4382 = 5'b10000;
    assign _4383 = _142 == _4382;
    assign _4384 = _4266 & _4383;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4385 <= _1827;
        else
            if (_4384)
                _4385 <= _344;
    end
    assign _4376 = 5'b01111;
    assign _4377 = _142 == _4376;
    assign _4378 = _4266 & _4377;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4379 <= _1827;
        else
            if (_4378)
                _4379 <= _344;
    end
    assign _4370 = 5'b01110;
    assign _4371 = _142 == _4370;
    assign _4372 = _4266 & _4371;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4373 <= _1827;
        else
            if (_4372)
                _4373 <= _344;
    end
    assign _4364 = 5'b01101;
    assign _4365 = _142 == _4364;
    assign _4366 = _4266 & _4365;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4367 <= _1827;
        else
            if (_4366)
                _4367 <= _344;
    end
    assign _4358 = 5'b01100;
    assign _4359 = _142 == _4358;
    assign _4360 = _4266 & _4359;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4361 <= _1827;
        else
            if (_4360)
                _4361 <= _344;
    end
    assign _4352 = 5'b01011;
    assign _4353 = _142 == _4352;
    assign _4354 = _4266 & _4353;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4355 <= _1827;
        else
            if (_4354)
                _4355 <= _344;
    end
    assign _4346 = 5'b01010;
    assign _4347 = _142 == _4346;
    assign _4348 = _4266 & _4347;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4349 <= _1827;
        else
            if (_4348)
                _4349 <= _344;
    end
    assign _4340 = 5'b01001;
    assign _4341 = _142 == _4340;
    assign _4342 = _4266 & _4341;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4343 <= _1827;
        else
            if (_4342)
                _4343 <= _344;
    end
    assign _4334 = 5'b01000;
    assign _4335 = _142 == _4334;
    assign _4336 = _4266 & _4335;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4337 <= _1827;
        else
            if (_4336)
                _4337 <= _344;
    end
    assign _4328 = 5'b00111;
    assign _4329 = _142 == _4328;
    assign _4330 = _4266 & _4329;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4331 <= _1827;
        else
            if (_4330)
                _4331 <= _344;
    end
    assign _4322 = 5'b00110;
    assign _4323 = _142 == _4322;
    assign _4324 = _4266 & _4323;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4325 <= _1827;
        else
            if (_4324)
                _4325 <= _344;
    end
    assign _4316 = 5'b00101;
    assign _4317 = _142 == _4316;
    assign _4318 = _4266 & _4317;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4319 <= _1827;
        else
            if (_4318)
                _4319 <= _344;
    end
    assign _4310 = 5'b00100;
    assign _4311 = _142 == _4310;
    assign _4312 = _4266 & _4311;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4313 <= _1827;
        else
            if (_4312)
                _4313 <= _344;
    end
    assign _4304 = 5'b00011;
    assign _4305 = _142 == _4304;
    assign _4306 = _4266 & _4305;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4307 <= _1827;
        else
            if (_4306)
                _4307 <= _344;
    end
    assign _4298 = 5'b00010;
    assign _4299 = _142 == _4298;
    assign _4300 = _4266 & _4299;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4301 <= _1827;
        else
            if (_4300)
                _4301 <= _344;
    end
    assign _4293 = _142 == _3693;
    assign _4294 = _4266 & _4293;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4295 <= _1827;
        else
            if (_4294)
                _4295 <= _344;
    end
    assign _4273 = f_rx_rc[4:0];
    assign _4274 = _4272 + _4273;
    assign _4268 = _142 + _3693;
    assign _4269 = _4266 ? _4268 : _142;
    assign _4275 = _342 ? _4274 : _4269;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4278 <= _3691;
        else
            _4278 <= _4275;
    end
    assign _142 = _4278;
    assign _4287 = _142 == _3691;
    assign _4288 = _4266 & _4287;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4289 <= _1827;
        else
            if (_4288)
                _4289 <= _344;
    end
    assign _4282 = _4272 + _3693;
    assign _4283 = _4280 ? _4282 : _4272;
    assign _143 = _4283;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4272 <= _3691;
        else
            _4272 <= _143;
    end
    always @* begin
        case (_4272)
        0:
            _4476 = _4289;
        1:
            _4476 = _4295;
        2:
            _4476 = _4301;
        3:
            _4476 = _4307;
        4:
            _4476 = _4313;
        5:
            _4476 = _4319;
        6:
            _4476 = _4325;
        7:
            _4476 = _4331;
        8:
            _4476 = _4337;
        9:
            _4476 = _4343;
        10:
            _4476 = _4349;
        11:
            _4476 = _4355;
        12:
            _4476 = _4361;
        13:
            _4476 = _4367;
        14:
            _4476 = _4373;
        15:
            _4476 = _4379;
        16:
            _4476 = _4385;
        17:
            _4476 = _4391;
        18:
            _4476 = _4397;
        19:
            _4476 = _4403;
        20:
            _4476 = _4409;
        21:
            _4476 = _4415;
        22:
            _4476 = _4421;
        23:
            _4476 = _4427;
        24:
            _4476 = _4433;
        25:
            _4476 = _4439;
        26:
            _4476 = _4445;
        27:
            _4476 = _4451;
        28:
            _4476 = _4457;
        29:
            _4476 = _4463;
        30:
            _4476 = _4469;
        default:
            _4476 = _4475;
        endcase
    end
    assign _4477 = 32'b00000000000000000000000000000001;
    assign _4478 = ts_reg + _4477;
    assign _147 = _4478;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            ts_reg <= _3281;
        else
            ts_reg <= _147;
    end
    assign _3287 = 2'b00;
    assign _3283 = { _3266,
                     f_unexp_now };
    assign _3285 = f_amb_now ? _3287 : _3283;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3288 <= _3287;
        else
            _3288 <= _3285;
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3278 <= _1649;
        else
            _3278 <= f_viol_now;
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3291 <= _3287;
        else
            _3291 <= f_winner;
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3252 <= _1649;
        else
            _3252 <= _1792;
    end
    assign _4479 = _678[60:60];
    assign _4480 = f_in_eval & _4479;
    assign _4481 = ~ _540;
    assign _4553 = _160 & _3197;
    assign _4554 = ~ _4553;
    assign _4503 = _717[23:16];
    assign _4502 = _678[23:16];
    assign _4504 = _703 ? _4503 : _4502;
    assign _4500 = _1228[86:79];
    assign _4499 = _1222[86:79];
    assign _4498 = _1216[86:79];
    assign _4497 = _598[86:79];
    always @* begin
        case (f_winner)
        0:
            _4501 = _4497;
        1:
            _4501 = _4498;
        2:
            _4501 = _4499;
        default:
            _4501 = _4500;
        endcase
    end
    assign _4505 = f_entry_now ? _4504 : _4501;
    assign _4506 = _4505 & f_a_mask;
    assign _4495 = ~ f_a_mask;
    assign _4496 = f_poe & _4495;
    assign _4507 = _4496 | _4506;
    assign _4547 = _4507 | _4546;
    assign _4548 = _4485 ? _4547 : f_poe;
    assign _4550 = _518 ? _1827 : _4548;
    assign _4552 = _2757 ? _1827 : _4550;
    assign _157 = _4552;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_poe <= _1827;
        else
            f_poe <= _157;
    end
    assign _4555 = f_poe & _4554;
    assign _160 = host_open_drain;
    assign _7078 = ~ _160;
    always @* begin
        case (_3186)
        0:
            _3195 = f_lane0_ck;
        1:
            _3195 = f_lane1_ck;
        default:
            _3195 = _3187;
        endcase
    end
    assign _3193 = f_lane1_out & _3187;
    assign _3192 = ~ f_lane1_out;
    assign _3190 = ~ f_lane0_out;
    assign _3191 = _3190 & _3187;
    assign _3189 = f_lane0_out & _3187;
    assign _3188 = ~ f_lane0_out;
    assign _3187 = f_pout[0:0];
    assign _3186 = _528[2:0];
    always @* begin
        case (_3186)
        0:
            _3194 = _3187;
        1:
            _3194 = f_lane0_out;
        2:
            _3194 = _3188;
        3:
            _3194 = _3189;
        4:
            _3194 = _3191;
        5:
            _3194 = f_lane1_out;
        6:
            _3194 = _3192;
        default:
            _3194 = _3193;
        endcase
    end
    assign _3185 = _530[0:0];
    assign _3196 = _3185 ? _3195 : _3194;
    always @* begin
        case (_3174)
        0:
            _3183 = f_lane0_ck;
        1:
            _3183 = f_lane1_ck;
        default:
            _3183 = _3175;
        endcase
    end
    assign _3181 = f_lane1_out & _3175;
    assign _3180 = ~ f_lane1_out;
    assign _3178 = ~ f_lane0_out;
    assign _3179 = _3178 & _3175;
    assign _3177 = f_lane0_out & _3175;
    assign _3176 = ~ f_lane0_out;
    assign _3175 = f_pout[1:1];
    assign _3174 = _528[5:3];
    always @* begin
        case (_3174)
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
    assign _3173 = _530[1:1];
    assign _3184 = _3173 ? _3183 : _3182;
    always @* begin
        case (_3162)
        0:
            _3171 = f_lane0_ck;
        1:
            _3171 = f_lane1_ck;
        default:
            _3171 = _3163;
        endcase
    end
    assign _3169 = f_lane1_out & _3163;
    assign _3168 = ~ f_lane1_out;
    assign _3166 = ~ f_lane0_out;
    assign _3167 = _3166 & _3163;
    assign _3165 = f_lane0_out & _3163;
    assign _3164 = ~ f_lane0_out;
    assign _3163 = f_pout[2:2];
    assign _3162 = _528[8:6];
    always @* begin
        case (_3162)
        0:
            _3170 = _3163;
        1:
            _3170 = f_lane0_out;
        2:
            _3170 = _3164;
        3:
            _3170 = _3165;
        4:
            _3170 = _3167;
        5:
            _3170 = f_lane1_out;
        6:
            _3170 = _3168;
        default:
            _3170 = _3169;
        endcase
    end
    assign _3161 = _530[2:2];
    assign _3172 = _3161 ? _3171 : _3170;
    always @* begin
        case (_3150)
        0:
            _3159 = f_lane0_ck;
        1:
            _3159 = f_lane1_ck;
        default:
            _3159 = _3151;
        endcase
    end
    assign _3157 = f_lane1_out & _3151;
    assign _3156 = ~ f_lane1_out;
    assign _3154 = ~ f_lane0_out;
    assign _3155 = _3154 & _3151;
    assign _3153 = f_lane0_out & _3151;
    assign _3152 = ~ f_lane0_out;
    assign _3151 = f_pout[3:3];
    assign _3150 = _528[11:9];
    always @* begin
        case (_3150)
        0:
            _3158 = _3151;
        1:
            _3158 = f_lane0_out;
        2:
            _3158 = _3152;
        3:
            _3158 = _3153;
        4:
            _3158 = _3155;
        5:
            _3158 = f_lane1_out;
        6:
            _3158 = _3156;
        default:
            _3158 = _3157;
        endcase
    end
    assign _3149 = _530[3:3];
    assign _3160 = _3149 ? _3159 : _3158;
    always @* begin
        case (_3138)
        0:
            _3147 = f_lane0_ck;
        1:
            _3147 = f_lane1_ck;
        default:
            _3147 = _3139;
        endcase
    end
    assign _3145 = f_lane1_out & _3139;
    assign _3144 = ~ f_lane1_out;
    assign _3142 = ~ f_lane0_out;
    assign _3143 = _3142 & _3139;
    assign _3141 = f_lane0_out & _3139;
    assign _3140 = ~ f_lane0_out;
    assign _3139 = f_pout[4:4];
    assign _3138 = _528[14:12];
    always @* begin
        case (_3138)
        0:
            _3146 = _3139;
        1:
            _3146 = f_lane0_out;
        2:
            _3146 = _3140;
        3:
            _3146 = _3141;
        4:
            _3146 = _3143;
        5:
            _3146 = f_lane1_out;
        6:
            _3146 = _3144;
        default:
            _3146 = _3145;
        endcase
    end
    assign _3137 = _530[4:4];
    assign _3148 = _3137 ? _3147 : _3146;
    always @* begin
        case (_3126)
        0:
            _3135 = f_lane0_ck;
        1:
            _3135 = f_lane1_ck;
        default:
            _3135 = _3127;
        endcase
    end
    assign _3133 = f_lane1_out & _3127;
    assign _3132 = ~ f_lane1_out;
    assign _3130 = ~ f_lane0_out;
    assign _3131 = _3130 & _3127;
    assign _3129 = f_lane0_out & _3127;
    assign _3128 = ~ f_lane0_out;
    assign _3127 = f_pout[5:5];
    assign _3126 = _528[17:15];
    always @* begin
        case (_3126)
        0:
            _3134 = _3127;
        1:
            _3134 = f_lane0_out;
        2:
            _3134 = _3128;
        3:
            _3134 = _3129;
        4:
            _3134 = _3131;
        5:
            _3134 = f_lane1_out;
        6:
            _3134 = _3132;
        default:
            _3134 = _3133;
        endcase
    end
    assign _3125 = _530[5:5];
    assign _3136 = _3125 ? _3135 : _3134;
    always @* begin
        case (_3114)
        0:
            _3123 = f_lane0_ck;
        1:
            _3123 = f_lane1_ck;
        default:
            _3123 = _3115;
        endcase
    end
    assign _3121 = f_lane1_out & _3115;
    assign _3120 = ~ f_lane1_out;
    assign _3118 = ~ f_lane0_out;
    assign _3119 = _3118 & _3115;
    assign _3117 = f_lane0_out & _3115;
    assign _3116 = ~ f_lane0_out;
    assign _3115 = f_pout[6:6];
    assign _3114 = _528[20:18];
    always @* begin
        case (_3114)
        0:
            _3122 = _3115;
        1:
            _3122 = f_lane0_out;
        2:
            _3122 = _3116;
        3:
            _3122 = _3117;
        4:
            _3122 = _3119;
        5:
            _3122 = f_lane1_out;
        6:
            _3122 = _3120;
        default:
            _3122 = _3121;
        endcase
    end
    assign _3113 = _530[6:6];
    assign _3124 = _3113 ? _3123 : _3122;
    assign _4574 = _2168 & _162;
    assign _162 = host_lane1_cpha;
    assign _4572 = ~ _162;
    assign _4573 = f_strobe1 ? _4572 : _3109;
    assign _4575 = _4563 ? _4574 : _4573;
    assign _4577 = _4558 ? _1649 : _4575;
    assign _163 = _4577;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3109 <= _1649;
        else
            _3109 <= _163;
    end
    assign _165 = host_lane1_cpol;
    assign f_lane1_ck = _165 ^ _3109;
    assign _4596 = _2498 & _167;
    assign _167 = host_lane0_cpha;
    assign _4594 = ~ _167;
    assign _4595 = f_strobe0 ? _4594 : _3105;
    assign _4597 = _4585 ? _4596 : _4595;
    assign _4599 = _4580 ? _1649 : _4597;
    assign _168 = _4599;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3105 <= _1649;
        else
            _3105 <= _168;
    end
    assign _170 = host_lane0_cpol;
    assign f_lane0_ck = _170 ^ _3105;
    always @* begin
        case (_3091)
        0:
            _3111 = f_lane0_ck;
        1:
            _3111 = f_lane1_ck;
        default:
            _3111 = _3095;
        endcase
    end
    assign _3101 = f_lane1_out & _3095;
    assign _3100 = ~ f_lane1_out;
    assign _3098 = ~ f_lane0_out;
    assign _3099 = _3098 & _3095;
    assign _3097 = f_lane0_out & _3095;
    assign _3096 = ~ f_lane0_out;
    assign _7069 = _7068[3:0];
    assign _7071 = { _7069,
                     _2633 };
    assign _7065 = _7064[5:0];
    assign _7067 = { _7065,
                     _3287 };
    assign _7061 = f_tx_sr[6:0];
    assign _7063 = { _7061,
                     _1649 };
    assign _7060 = f_w_tx_pin[0:0];
    assign _7064 = _7060 ? _7063 : f_tx_sr;
    assign _7059 = f_w_tx_pin[1:1];
    assign _7068 = _7059 ? _7067 : _7064;
    assign _7058 = f_w_tx_pin[2:2];
    assign _7072 = _7058 ? _7071 : _7068;
    assign _7073 = _7072 & _4546;
    assign _4542 = _4541[3:0];
    assign _4544 = { _4542,
                     _2633 };
    assign _4538 = _4537[5:0];
    assign _4540 = { _4538,
                     _3287 };
    assign _4534 = _4533[6:0];
    assign _4536 = { _4534,
                     _1649 };
    assign _4531 = 8'b00001111;
    assign _4530 = 8'b00000011;
    always @* begin
        case (_4528)
        0:
            _4533 = _2949;
        1:
            _4533 = _4530;
        2:
            _4533 = _4531;
        default:
            _4533 = _1825;
        endcase
    end
    assign _4523 = f_w_tx_pin[0:0];
    assign _4537 = _4523 ? _4536 : _4533;
    assign _4522 = f_w_tx_pin[1:1];
    assign _4541 = _4522 ? _4540 : _4537;
    assign _4521 = f_w_tx_pin[2:2];
    assign _4545 = _4521 ? _4544 : _4541;
    assign _4508 = ~ f_entry_now;
    assign f_a_tx_en = _4508 & _4513;
    assign _4546 = f_a_tx_en ? _4545 : _1827;
    assign _7056 = ~ _4546;
    assign _7051 = _717[15:8];
    assign _7050 = _678[15:8];
    assign _7052 = _703 ? _7051 : _7050;
    assign _7048 = _1228[78:71];
    assign _7047 = _1222[78:71];
    assign _7046 = _1216[78:71];
    assign _7045 = _598[78:71];
    always @* begin
        case (f_winner)
        0:
            _7049 = _7045;
        1:
            _7049 = _7046;
        2:
            _7049 = _7047;
        default:
            _7049 = _7048;
        endcase
    end
    assign _7053 = f_entry_now ? _7052 : _7049;
    assign _7054 = _7053 & f_a_mask;
    assign _4492 = _717[7:0];
    assign _4491 = _678[7:0];
    assign _4493 = _703 ? _4492 : _4491;
    assign _4489 = _1228[70:63];
    assign _4488 = _1222[70:63];
    assign _4487 = _1216[70:63];
    assign _4486 = _598[70:63];
    always @* begin
        case (f_winner)
        0:
            _4490 = _4486;
        1:
            _4490 = _4487;
        2:
            _4490 = _4488;
        default:
            _4490 = _4489;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4493 : _4490;
    assign _7043 = ~ f_a_mask;
    assign _7044 = f_pout & _7043;
    assign _7055 = _7044 | _7054;
    assign _7057 = _7055 & _7056;
    assign _7074 = _7057 | _7073;
    assign _4483 = _1157 == _3287;
    assign f_drive = _4483 | _1159;
    assign _4485 = f_act_en & f_drive;
    assign _7075 = _4485 ? _7074 : f_pout;
    assign _172 = host_cover_en;
    assign _174 = host_trace_en;
    assign _2755 = _174 & _172;
    assign _2756 = ~ _2755;
    assign _2751 = { gnd,
                     _503 };
    assign _2752 = _2751 < _1887;
    assign _2749 = { gnd,
                     _184 };
    assign _2750 = _2749 < _1887;
    assign _2753 = _2750 & _2752;
    assign _176 = host_crc_expect;
    assign _7036 = 32'b11111111111111111111111111111111;
    assign _4711 = 32'b11101101101110001000001100100000;
    assign _4709 = _4703[31:1];
    assign _4710 = { _1649,
                     _4709 };
    assign _4712 = _4710 ^ _4711;
    assign _4706 = _4703[31:1];
    assign _4707 = { _1649,
                     _4706 };
    assign _4699 = _4693[31:1];
    assign _4700 = { _1649,
                     _4699 };
    assign _4702 = _4700 ^ _4711;
    assign _4696 = _4693[31:1];
    assign _4697 = { _1649,
                     _4696 };
    assign _4689 = _4683[31:1];
    assign _4690 = { _1649,
                     _4689 };
    assign _4692 = _4690 ^ _4711;
    assign _4686 = _4683[31:1];
    assign _4687 = { _1649,
                     _4686 };
    assign _4679 = _4673[31:1];
    assign _4680 = { _1649,
                     _4679 };
    assign _4682 = _4680 ^ _4711;
    assign _4676 = _4673[31:1];
    assign _4677 = { _1649,
                     _4676 };
    assign _4669 = _4663[31:1];
    assign _4670 = { _1649,
                     _4669 };
    assign _4672 = _4670 ^ _4711;
    assign _4666 = _4663[31:1];
    assign _4667 = { _1649,
                     _4666 };
    assign _4659 = _4653[31:1];
    assign _4660 = { _1649,
                     _4659 };
    assign _4662 = _4660 ^ _4711;
    assign _4656 = _4653[31:1];
    assign _4657 = { _1649,
                     _4656 };
    assign _4649 = _4643[31:1];
    assign _4650 = { _1649,
                     _4649 };
    assign _4652 = _4650 ^ _4711;
    assign _4646 = _4643[31:1];
    assign _4647 = { _1649,
                     _4646 };
    assign _4639 = _4633[31:1];
    assign _4640 = { _1649,
                     _4639 };
    assign _4642 = _4640 ^ _4711;
    assign _4636 = _4633[31:1];
    assign _4637 = { _1649,
                     _4636 };
    assign _4630 = _292[127:120];
    assign _4629 = _292[119:112];
    assign _4628 = _292[111:104];
    assign _4627 = _292[103:96];
    assign _4626 = _292[95:88];
    assign _4625 = _292[87:80];
    assign _4624 = _292[79:72];
    assign _4623 = _292[71:64];
    assign _4622 = _292[63:56];
    assign _4621 = _292[55:48];
    assign _4620 = _292[47:40];
    assign _4619 = _292[39:32];
    assign _4618 = _292[31:24];
    assign _4617 = _292[23:16];
    assign _4616 = _292[15:8];
    assign _4615 = _292[7:0];
    assign _4612 = f_sw_cnt[3:0];
    assign _4614 = _4612 - _2628;
    always @* begin
        case (_4614)
        0:
            _4631 = _4615;
        1:
            _4631 = _4616;
        2:
            _4631 = _4617;
        3:
            _4631 = _4618;
        4:
            _4631 = _4619;
        5:
            _4631 = _4620;
        6:
            _4631 = _4621;
        7:
            _4631 = _4622;
        8:
            _4631 = _4623;
        9:
            _4631 = _4624;
        10:
            _4631 = _4625;
        11:
            _4631 = _4626;
        12:
            _4631 = _4627;
        13:
            _4631 = _4628;
        14:
            _4631 = _4629;
        default:
            _4631 = _4630;
        endcase
    end
    assign _4632 = { _578,
                     _4631 };
    assign _4609 = f_sw_cnt == _1664;
    assign _4610 = ~ _4609;
    assign _4714 = _4610 ? _4713 : _4607;
    assign _4607 = _4602 ? _7036 : _4605;
    assign _4715 = f_sweeping ? _4714 : _4607;
    assign _177 = _4715;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4605 <= _7036;
        else
            _4605 <= _177;
    end
    assign _4633 = _4605 ^ _4632;
    assign _4634 = _4633[0:0];
    assign _4643 = _4634 ? _4642 : _4637;
    assign _4644 = _4643[0:0];
    assign _4653 = _4644 ? _4652 : _4647;
    assign _4654 = _4653[0:0];
    assign _4663 = _4654 ? _4662 : _4657;
    assign _4664 = _4663[0:0];
    assign _4673 = _4664 ? _4672 : _4667;
    assign _4674 = _4673[0:0];
    assign _4683 = _4674 ? _4682 : _4677;
    assign _4684 = _4683[0:0];
    assign _4693 = _4684 ? _4692 : _4687;
    assign _4694 = _4693[0:0];
    assign _4703 = _4694 ? _4702 : _4697;
    assign _4704 = _4703[0:0];
    assign _4713 = _4704 ? _4712 : _4707;
    assign _7037 = _4713 ^ _7036;
    assign f_sw_match = _7037 == _176;
    assign _7039 = f_sw_last ? f_sw_match : _7035;
    assign _7041 = _7023 ? _1649 : _7039;
    assign _7030 = f_store_we | _180;
    assign _7031 = _7030 | f_spec_we;
    assign _7033 = _7031 ? _1649 : f_image_valid;
    assign _7035 = _4602 ? _1649 : _7033;
    assign _4718 = 13'b0000000000001;
    assign _4719 = f_sw_cnt + _4718;
    assign _4717 = _4602 ? _1664 : f_sw_cnt;
    assign _4720 = f_sweeping ? _4719 : _4717;
    assign _178 = _4720;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_sw_cnt <= _1664;
        else
            f_sw_cnt <= _178;
    end
    assign f_sw_last = f_sw_cnt == _1889;
    assign _7026 = f_sw_last ? _1649 : _7019;
    assign _180 = host_crc_expect_we;
    assign _7020 = _525 | _491;
    assign _7021 = _7020 | _180;
    assign _7022 = _7021 | f_spec_we;
    assign _7023 = f_sweeping & _7022;
    assign _7028 = _7023 ? _1649 : _7026;
    assign _4601 = ~ f_sweeping;
    assign _7012 = f_entry_now ? _1819 : _538;
    assign _7008 = _6937 ? _1818 : _538;
    assign _6999 = f_policy == _3208;
    assign _7001 = _6999 ? _3287 : _538;
    assign _6998 = f_policy == _1819;
    assign _7003 = _6998 ? _1818 : _7001;
    assign _6997 = f_policy == _3287;
    assign _7005 = _6997 ? _3287 : _7003;
    assign _7006 = f_viol_now ? _7005 : _538;
    assign _1787 = f_chgmask3 & f_multi_eff;
    assign _1789 = _1787 == _1827;
    assign _1780 = _1735 == _1646;
    assign _1775 = 16'b0000000000000000;
    assign _1776 = _1735 == _1775;
    assign _1777 = _1776 & _1757;
    assign _1774 = _1697 == _1731;
    assign _1778 = _1774 | _1777;
    assign _1781 = _1696 ? _1780 : _1778;
    assign _1771 = _1186[3:0];
    assign _1773 = _1771 == _2633;
    assign _1782 = _1773 | _1781;
    assign _1769 = _1735 == _1646;
    assign _1765 = _1735 == _1775;
    assign _1766 = _1765 & _1757;
    assign _1763 = _1697 == _1731;
    assign _1767 = _1763 | _1766;
    assign _1770 = _1696 ? _1769 : _1767;
    assign _1761 = _1715 == _1646;
    assign _1756 = { _1664,
                     f_adjage3 };
    assign _1757 = _1694 < _1756;
    assign _1754 = _1715 == _1775;
    assign _1758 = _1754 & _1757;
    assign _1752 = _1697 == _1712;
    assign _1759 = _1752 | _1758;
    assign _1762 = _1696 ? _1761 : _1759;
    assign _1751 = _1228[104:103];
    always @* begin
        case (_1751)
        0:
            _1783 = vdd;
        1:
            _1783 = _1762;
        2:
            _1783 = _1770;
        default:
            _1783 = _1782;
        endcase
    end
    assign _1750 = ~ _1159;
    assign _1784 = _1750 | _1783;
    assign _1735 = _1228[57:42];
    assign _1737 = _1735 == _1646;
    assign _1730 = 17'b00000000000000000;
    assign _1725 = _1593[73:58];
    assign _1723 = _292[73:58];
    assign _1722 = _587[73:58];
    assign _1720 = f_beat_r == _2821;
    assign _1721 = f_in_fetch & _1720;
    assign _1724 = _1721 ? _1723 : _1722;
    assign _1726 = _647 ? _1725 : _1724;
    assign _1727 = { gnd,
                     _1726 };
    assign _1728 = _1727 + _1708;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1731 <= _1730;
        else
            _1731 <= _1728;
    end
    assign _1732 = _1731 < _1697;
    assign _1733 = ~ _1732;
    assign _1715 = _1228[41:26];
    assign _1717 = _1715 == _1775;
    assign _1707 = 14'b00000000000000;
    assign _1708 = { _1707,
                     _1633 };
    assign _1704 = _1593[57:42];
    assign _1702 = _292[57:42];
    assign _1701 = _587[57:42];
    assign _1699 = f_beat_r == _2821;
    assign _1700 = f_in_fetch & _1699;
    assign _1703 = _1700 ? _1702 : _1701;
    assign _1705 = _647 ? _1704 : _1703;
    assign _1706 = { gnd,
                     _1705 };
    assign _1709 = _1706 + _1708;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1712 <= _1730;
        else
            _1712 <= _1709;
    end
    assign _1697 = { gnd,
                     _1694 };
    assign _1713 = _1697 < _1712;
    assign _1714 = ~ _1713;
    assign _1718 = _1714 | _1717;
    assign _1734 = _1718 & _1733;
    assign _1639 = _1228[25:24];
    always @* begin
        case (_1639)
        0:
            _1694 = f_clk0;
        1:
            _1694 = _631;
        2:
            _1694 = _634;
        default:
            _1694 = _634;
        endcase
    end
    assign _1696 = _1694 == _1646;
    assign _1738 = _1696 ? _1737 : _1734;
    assign _1688 = f_changed_all & f_chgmask3;
    assign _1690 = _1688 == _1827;
    assign _1691 = ~ _1690;
    assign _1687 = f_chgmask3 == _1827;
    assign _1692 = _1687 | _1691;
    assign _1681 = _1228[7:0];
    assign _1679 = _1228[15:8];
    assign _1680 = f_pins_s ^ _1679;
    assign _1682 = _1680 & _1681;
    assign _1684 = _1682 == _1827;
    assign _1685 = f_valid3 & _1684;
    assign _1693 = _1685 & _1692;
    assign _1739 = _1693 & _1738;
    assign _1749 = _1739 & _1748;
    assign _1785 = _1749 & _1784;
    assign _1786 = f_in_eval & _1785;
    assign _1790 = _1786 & _1789;
    assign f_fire3 = _1790 & _1243;
    assign _1208 = f_chgmask0 & f_multi_eff;
    assign _1210 = _1208 == _1827;
    assign _1196 = _1044 == _1646;
    assign _1192 = _1044 == _1775;
    assign _1193 = _1192 & _1170;
    assign _1190 = _639 == _1040;
    assign _1194 = _1190 | _1193;
    assign _1197 = _637 ? _1196 : _1194;
    assign _1187 = _1186[3:0];
    assign _1189 = _1187 == _2633;
    assign _1198 = _1189 | _1197;
    assign _1182 = _1044 == _1646;
    assign _1178 = _1044 == _1775;
    assign _1179 = _1178 & _1170;
    assign _1176 = _639 == _1040;
    assign _1180 = _1176 | _1179;
    assign _1183 = _637 ? _1182 : _1180;
    assign _1174 = _1024 == _1646;
    assign _1169 = { _1664,
                     f_adjage0 };
    assign _1170 = _635 < _1169;
    assign _1164 = _1024 == _1775;
    assign _1171 = _1164 & _1170;
    assign _1162 = _639 == _1021;
    assign _1172 = _1162 | _1171;
    assign _1175 = _637 ? _1174 : _1172;
    assign _1161 = _598[104:103];
    always @* begin
        case (_1161)
        0:
            _1199 = vdd;
        1:
            _1199 = _1175;
        2:
            _1199 = _1183;
        default:
            _1199 = _1198;
        endcase
    end
    assign _1160 = ~ _1159;
    assign _1200 = _1160 | _1199;
    assign _1044 = _598[57:42];
    assign _1046 = _1044 == _1646;
    assign _1034 = f_shadow0[121:106];
    assign _1032 = _292[121:106];
    assign _1031 = _596[121:106];
    assign _1029 = f_beat_r == _2851;
    assign _1030 = f_in_fetch & _1029;
    assign _1033 = _1030 ? _1032 : _1031;
    assign _1035 = _647 ? _1034 : _1033;
    assign _1036 = { gnd,
                     _1035 };
    assign _1037 = _1036 + _1017;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1040 <= _1730;
        else
            _1040 <= _1037;
    end
    assign _1041 = _1040 < _639;
    assign _1042 = ~ _1041;
    assign _1024 = _598[41:26];
    assign _1026 = _1024 == _1775;
    assign _1017 = { _1707,
                     _1016 };
    assign _657 = f_shadow0[105:90];
    assign _652 = _292[105:90];
    assign _651 = _596[105:90];
    assign _649 = f_beat_r == _2851;
    assign _650 = f_in_fetch & _649;
    assign _653 = _650 ? _652 : _651;
    assign _658 = _647 ? _657 : _653;
    assign _659 = { gnd,
                    _658 };
    assign _1018 = _659 + _1017;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1021 <= _1730;
        else
            _1021 <= _1018;
    end
    assign _639 = { gnd,
                    _635 };
    assign _1022 = _639 < _1021;
    assign _1023 = ~ _1022;
    assign _1027 = _1023 | _1026;
    assign _1043 = _1027 & _1042;
    assign _625 = _598[25:24];
    always @* begin
        case (_625)
        0:
            _635 = f_clk0;
        1:
            _635 = _631;
        2:
            _635 = _634;
        default:
            _635 = _634;
        endcase
    end
    assign _637 = _635 == _1646;
    assign _1047 = _637 ? _1046 : _1043;
    assign _619 = f_changed_all & f_chgmask0;
    assign _621 = _619 == _1827;
    assign _622 = ~ _621;
    assign _609 = f_chgmask0 == _1827;
    assign _623 = _609 | _622;
    assign _602 = _598[7:0];
    assign _600 = _598[15:8];
    assign _601 = f_pins_s ^ _600;
    assign _603 = _601 & _602;
    assign _605 = _603 == _1827;
    assign _586 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6987 = f_beat_r == _2821;
    assign _6988 = _6987 ? _292 : _587;
    assign _6979 = f_beat_r + _2851;
    assign _6981 = _703 ? _1657 : _6979;
    assign _6975 = _6937 ? _1657 : f_beat_r;
    assign _6970 = f_policy == _1819;
    assign _6972 = _6970 ? _1657 : f_beat_r;
    assign _3269 = f_changed_all & f_watch;
    assign _3271 = _3269 == _1827;
    assign _3272 = ~ _3271;
    assign _3267 = ~ _1792;
    assign _3268 = f_in_eval & _3267;
    assign f_unexp_now = _3268 & _3272;
    assign _4724 = ~ f_amb_now;
    assign _4725 = _3266 & _4724;
    assign _4727 = _4725 ? _2761 : _4723;
    assign _4728 = _1792 ? _4723 : _4727;
    assign _4723 = f_act_en ? _1649 : _3264;
    assign _4721 = _538 == _1819;
    assign _4729 = _4721 ? _4728 : _4723;
    assign _181 = _4729;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _3264 <= _1649;
        else
            _3264 <= _181;
    end
    assign _3265 = ~ _3264;
    assign _6964 = { _1664,
                     _5657 };
    assign _6960 = _683 & f_tick;
    assign _6959 = 15'b000000000000000;
    assign _6961 = { _6959,
                     _6960 };
    assign _6956 = 16'b0000000000000001;
    assign _6957 = f_clk0 + _6956;
    assign _6953 = f_clk0 == _1646;
    assign _6954 = ~ _6953;
    assign _6955 = f_tick & _6954;
    assign _6958 = _6955 ? _6957 : f_clk0;
    assign _6950 = f_ent_rst[0:0];
    assign _6951 = f_pre_fix & _6950;
    assign _6962 = _6951 ? _6961 : _6958;
    assign _6948 = f_a_rst[0:0];
    assign _709 = f_pf_got == _3577;
    assign _713 = _709 & f_pf_infl;
    assign _707 = f_pf_got[2:2];
    assign _714 = _707 | _713;
    assign _702 = f_pf_loc == _701;
    assign _697 = 6'b000000;
    assign _4778 = _4777 ? _4773 : f_pf_loc;
    assign _182 = _4778;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pf_loc <= _697;
        else
            f_pf_loc <= _182;
    end
    assign _4770 = _4752 ? _4731 : _4735;
    assign _4769 = _4755 ? _4740 : _4745;
    assign _4771 = _4766 ? _4770 : _4769;
    assign _4767 = _4755 | _4757;
    assign _4766 = _4752 | _4753;
    assign _4768 = _4766 | _4767;
    assign _4772 = _4768 ? _4771 : _4745;
    assign _4763 = _4734 ? _4731 : _4735;
    assign _4762 = _4743 ? _4740 : _4745;
    assign _4764 = _4759 ? _4763 : _4762;
    assign _4760 = _4743 | _4748;
    assign _4759 = _4734 | _4738;
    assign _4761 = _4759 | _4760;
    assign _4765 = _4761 ? _4764 : _4745;
    assign _1743 = _1228[62:62];
    assign _1742 = _1740 == _2633;
    assign _1744 = _1742 & _1743;
    assign _1745 = _1744 & f_tx_last;
    assign _1746 = ~ _1745;
    assign _1740 = _1228[61:58];
    always @* begin
        case (_1740)
        0:
            _1747 = _1746;
        1:
            _1747 = _1063;
        2:
            _1747 = _1067;
        3:
            _1747 = _1071;
        4:
            _1747 = f_tx_empty;
        5:
            _1747 = _1075;
        6:
            _1747 = f_flag6;
        7:
            _1747 = _1115;
        8:
            _1747 = _1120;
        9:
            _1747 = _1123;
        10:
            _1747 = _1126;
        11:
            _1747 = _1129;
        12:
            _1747 = _1134;
        13:
            _1747 = _1137;
        14:
            _1747 = _1148;
        default:
            _1747 = _1151;
        endcase
    end
    assign _1748 = _1747 ^ _1743;
    assign _4757 = _4748 & _1748;
    assign _4755 = _4743 & _1530;
    assign _4753 = _4738 & _1364;
    assign _1052 = _598[62:62];
    assign _1051 = _1049 == _2633;
    assign _1053 = _1051 & _1052;
    assign _1057 = _1053 & f_tx_last;
    assign _1058 = ~ _1057;
    assign _1049 = _598[61:58];
    always @* begin
        case (_1049)
        0:
            _1152 = _1058;
        1:
            _1152 = _1063;
        2:
            _1152 = _1067;
        3:
            _1152 = _1071;
        4:
            _1152 = f_tx_empty;
        5:
            _1152 = _1075;
        6:
            _1152 = f_flag6;
        7:
            _1152 = _1115;
        8:
            _1152 = _1120;
        9:
            _1152 = _1123;
        10:
            _1152 = _1126;
        11:
            _1152 = _1129;
        12:
            _1152 = _1134;
        13:
            _1152 = _1137;
        14:
            _1152 = _1148;
        default:
            _1152 = _1151;
        endcase
    end
    assign _1153 = _1152 ^ _1052;
    assign _4752 = _4734 & _1153;
    assign _4754 = _4752 | _4753;
    assign _4756 = _4754 | _4755;
    assign _4758 = _4756 | _4757;
    assign _4773 = _4758 ? _4772 : _4765;
    assign _4774 = _4773 == f_pf_loc;
    assign _4775 = ~ _4774;
    assign _4751 = ~ f_pf_on;
    assign _4776 = _4751 | _4775;
    assign _4746 = _4745 == _701;
    assign _4747 = ~ _4746;
    assign _4748 = f_valid3 & _4747;
    assign _4741 = _4740 == _701;
    assign _4742 = ~ _4741;
    assign _4743 = f_valid2 & _4742;
    assign _4736 = _4735 == _701;
    assign _4737 = ~ _4736;
    assign _4738 = f_valid1 & _4737;
    assign _184 = host_start_loc;
    assign _4745 = _1228[110:105];
    assign _4740 = _1222[110:105];
    assign _4735 = _1216[110:105];
    assign _1572 = f_chgmask2 & f_multi_eff;
    assign _1574 = _1572 == _1827;
    assign _1565 = _1517 == _1646;
    assign _1561 = _1517 == _1775;
    assign _1562 = _1561 & _1542;
    assign _1559 = _1430 == _1513;
    assign _1563 = _1559 | _1562;
    assign _1566 = _1429 ? _1565 : _1563;
    assign _1556 = _1186[3:0];
    assign _1558 = _1556 == _2633;
    assign _1567 = _1558 | _1566;
    assign _1554 = _1517 == _1646;
    assign _1550 = _1517 == _1775;
    assign _1551 = _1550 & _1542;
    assign _1548 = _1430 == _1513;
    assign _1552 = _1548 | _1551;
    assign _1555 = _1429 ? _1554 : _1552;
    assign _1546 = _1497 == _1646;
    assign _1541 = { _1664,
                     f_adjage2 };
    assign _1542 = _1427 < _1541;
    assign _1536 = _1497 == _1775;
    assign _1543 = _1536 & _1542;
    assign _1534 = _1430 == _1494;
    assign _1544 = _1534 | _1543;
    assign _1547 = _1429 ? _1546 : _1544;
    assign _1533 = _1222[104:103];
    always @* begin
        case (_1533)
        0:
            _1568 = vdd;
        1:
            _1568 = _1547;
        2:
            _1568 = _1555;
        default:
            _1568 = _1567;
        endcase
    end
    assign _1532 = ~ _1159;
    assign _1569 = _1532 | _1568;
    assign _1525 = _1222[62:62];
    assign _1524 = _1522 == _2633;
    assign _1526 = _1524 & _1525;
    assign _1527 = _1526 & f_tx_last;
    assign _1528 = ~ _1527;
    assign _1522 = _1222[61:58];
    always @* begin
        case (_1522)
        0:
            _1529 = _1528;
        1:
            _1529 = _1063;
        2:
            _1529 = _1067;
        3:
            _1529 = _1071;
        4:
            _1529 = f_tx_empty;
        5:
            _1529 = _1075;
        6:
            _1529 = f_flag6;
        7:
            _1529 = _1115;
        8:
            _1529 = _1120;
        9:
            _1529 = _1123;
        10:
            _1529 = _1126;
        11:
            _1529 = _1129;
        12:
            _1529 = _1134;
        13:
            _1529 = _1137;
        14:
            _1529 = _1148;
        default:
            _1529 = _1151;
        endcase
    end
    assign _1530 = _1529 ^ _1525;
    assign _1517 = _1222[57:42];
    assign _1519 = _1517 == _1646;
    assign _1507 = f_shadow2[89:74];
    assign _1505 = _292[89:74];
    assign _1504 = _590[89:74];
    assign _1502 = f_beat_r == _3577;
    assign _1503 = f_in_fetch & _1502;
    assign _1506 = _1503 ? _1505 : _1504;
    assign _1508 = _647 ? _1507 : _1506;
    assign _1509 = { gnd,
                     _1508 };
    assign _1510 = _1509 + _1490;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1513 <= _1730;
        else
            _1513 <= _1510;
    end
    assign _1514 = _1513 < _1430;
    assign _1515 = ~ _1514;
    assign _1497 = _1222[41:26];
    assign _1499 = _1497 == _1775;
    assign _1490 = { _1707,
                     _1489 };
    assign _1440 = f_shadow2[73:58];
    assign _1435 = _292[73:58];
    assign _1434 = _590[73:58];
    assign _1432 = f_beat_r == _3577;
    assign _1433 = f_in_fetch & _1432;
    assign _1436 = _1433 ? _1435 : _1434;
    assign _1441 = _647 ? _1440 : _1436;
    assign _1442 = { gnd,
                     _1441 };
    assign _1491 = _1442 + _1490;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1494 <= _1730;
        else
            _1494 <= _1491;
    end
    assign _1430 = { gnd,
                     _1427 };
    assign _1495 = _1430 < _1494;
    assign _1496 = ~ _1495;
    assign _1500 = _1496 | _1499;
    assign _1516 = _1500 & _1515;
    assign _1426 = _1222[25:24];
    always @* begin
        case (_1426)
        0:
            _1427 = f_clk0;
        1:
            _1427 = _631;
        2:
            _1427 = _634;
        default:
            _1427 = _634;
        endcase
    end
    assign _1429 = _1427 == _1646;
    assign _1520 = _1429 ? _1519 : _1516;
    assign _1420 = f_changed_all & f_chgmask2;
    assign _1422 = _1420 == _1827;
    assign _1423 = ~ _1422;
    assign _1419 = f_chgmask2 == _1827;
    assign _1424 = _1419 | _1423;
    assign _1413 = _1222[7:0];
    assign _1411 = _1222[15:8];
    assign _1412 = f_pins_s ^ _1411;
    assign _1414 = _1412 & _1413;
    assign _1416 = _1414 == _1827;
    assign _1417 = f_valid2 & _1416;
    assign _1425 = _1417 & _1424;
    assign _1521 = _1425 & _1520;
    assign _1531 = _1521 & _1530;
    assign _1570 = _1531 & _1569;
    assign _1571 = f_in_eval & _1570;
    assign _1575 = _1571 & _1574;
    assign f_fire2 = _1575 & _1243;
    assign _1579 = f_fire2 ? _1819 : _3208;
    assign _1242 = f_policy == _1818;
    assign f_valid3 = _1228[111:111];
    assign _1232 = f_valid3 ? f_chgmask3 : _1827;
    assign f_valid2 = _1222[111:111];
    assign _1226 = f_valid2 ? f_chgmask2 : _1827;
    assign _1220 = f_valid1 ? f_chgmask1 : _1827;
    assign _1214 = f_valid0 ? f_chgmask0 : _1827;
    assign _1215 = f_watch | _1214;
    assign _1221 = _1215 | _1220;
    assign _1227 = _1221 | _1226;
    assign f_relevant = _1227 | _1232;
    assign _1234 = f_multi_eff & f_relevant;
    assign _1236 = _1234 == _1827;
    assign _1237 = ~ _1236;
    assign f_amb_now = f_in_eval & _1237;
    assign _1239 = ~ f_amb_now;
    assign _1243 = _1239 | _1242;
    assign _1206 = f_changed & f_chg_now;
    assign _4783 = f_changed & f_chg_now;
    assign _4784 = _1205 | _4783;
    assign _4780 = _538 == _1819;
    assign _4782 = _4780 ? _1827 : _1205;
    assign _4779 = _538 == _1818;
    assign _4785 = _4779 ? _4784 : _4782;
    assign _4787 = _2757 ? _1827 : _4785;
    assign _185 = _4787;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1205 <= _1827;
        else
            _1205 <= _185;
    end
    assign f_multi_eff = _1205 | _1206;
    assign _1406 = f_chgmask1 & f_multi_eff;
    assign _1408 = _1406 == _1827;
    assign _1399 = _1351 == _1646;
    assign _1395 = _1351 == _1775;
    assign _1396 = _1395 & _1376;
    assign _1393 = _1264 == _1347;
    assign _1397 = _1393 | _1396;
    assign _1400 = _1263 ? _1399 : _1397;
    assign _1184 = 16'b1010110011100001;
    assign _4792 = _1186[10:10];
    assign _4791 = _1186[12:12];
    assign _4793 = _4791 ^ _4792;
    assign _4790 = _1186[13:13];
    assign _4794 = _4790 ^ _4793;
    assign _4789 = _1186[15:15];
    assign _4795 = _4789 ^ _4794;
    assign _4788 = _1186[14:0];
    assign _4796 = { _4788,
                     _4795 };
    assign _186 = _4796;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1186 <= _1184;
        else
            _1186 <= _186;
    end
    assign _1390 = _1186[3:0];
    assign _1392 = _1390 == _2633;
    assign _1401 = _1392 | _1400;
    assign _1388 = _1351 == _1646;
    assign _1384 = _1351 == _1775;
    assign _1385 = _1384 & _1376;
    assign _1382 = _1264 == _1347;
    assign _1386 = _1382 | _1385;
    assign _1389 = _1263 ? _1388 : _1386;
    assign _1380 = _1331 == _1646;
    assign _1375 = { _1664,
                     f_adjage1 };
    assign _1376 = _1261 < _1375;
    assign _1370 = _1331 == _1775;
    assign _1377 = _1370 & _1376;
    assign _1368 = _1264 == _1328;
    assign _1378 = _1368 | _1377;
    assign _1381 = _1263 ? _1380 : _1378;
    assign _1367 = _1216[104:103];
    always @* begin
        case (_1367)
        0:
            _1402 = vdd;
        1:
            _1402 = _1381;
        2:
            _1402 = _1389;
        default:
            _1402 = _1401;
        endcase
    end
    assign _188 = host_role;
    assign _4797 = _2757 ? _188 : _1157;
    assign _189 = _4797;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1157 <= _3287;
        else
            _1157 <= _189;
    end
    assign _1159 = _1157 == _1819;
    assign _1366 = ~ _1159;
    assign _1403 = _1366 | _1402;
    assign _4801 = _2911 ? _2761 : _4799;
    assign _4799 = _2877 ? _2761 : _1151;
    assign _4802 = _2099 ? _4801 : _4799;
    assign _4804 = _2862 ? _1649 : _4802;
    assign _4806 = _2860 ? _1649 : _4804;
    assign _190 = _4806;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1151 <= _1649;
        else
            _1151 <= _190;
    end
    assign _5304 = _4825[7:0];
    assign _5305 = _5304 == _5103;
    assign _5270 = _4825[7:0];
    assign _5271 = _5270 + _5103;
    assign _5272 = { _1827,
                     _5271 };
    assign _5266 = 16'b1010000000000001;
    assign _5264 = _5258[15:1];
    assign _5265 = { _1649,
                     _5264 };
    assign _5267 = _5265 ^ _5266;
    assign _5261 = _5258[15:1];
    assign _5262 = { _1649,
                     _5261 };
    assign _5254 = _5248[15:1];
    assign _5255 = { _1649,
                     _5254 };
    assign _5257 = _5255 ^ _5266;
    assign _5251 = _5248[15:1];
    assign _5252 = { _1649,
                     _5251 };
    assign _5244 = _5238[15:1];
    assign _5245 = { _1649,
                     _5244 };
    assign _5247 = _5245 ^ _5266;
    assign _5241 = _5238[15:1];
    assign _5242 = { _1649,
                     _5241 };
    assign _5234 = _5228[15:1];
    assign _5235 = { _1649,
                     _5234 };
    assign _5237 = _5235 ^ _5266;
    assign _5231 = _5228[15:1];
    assign _5232 = { _1649,
                     _5231 };
    assign _5224 = _5218[15:1];
    assign _5225 = { _1649,
                     _5224 };
    assign _5227 = _5225 ^ _5266;
    assign _5221 = _5218[15:1];
    assign _5222 = { _1649,
                     _5221 };
    assign _5214 = _5208[15:1];
    assign _5215 = { _1649,
                     _5214 };
    assign _5217 = _5215 ^ _5266;
    assign _5211 = _5208[15:1];
    assign _5212 = { _1649,
                     _5211 };
    assign _5204 = _5198[15:1];
    assign _5205 = { _1649,
                     _5204 };
    assign _5207 = _5205 ^ _5266;
    assign _5201 = _5198[15:1];
    assign _5202 = { _1649,
                     _5201 };
    assign _5194 = _5188[15:1];
    assign _5195 = { _1649,
                     _5194 };
    assign _5197 = _5195 ^ _5266;
    assign _5191 = _5188[15:1];
    assign _5192 = { _1649,
                     _5191 };
    assign _5187 = { _1827,
                     _5103 };
    assign _5188 = _4825 ^ _5187;
    assign _5189 = _5188[0:0];
    assign _5198 = _5189 ? _5197 : _5192;
    assign _5199 = _5198[0:0];
    assign _5208 = _5199 ? _5207 : _5202;
    assign _5209 = _5208[0:0];
    assign _5218 = _5209 ? _5217 : _5212;
    assign _5219 = _5218[0:0];
    assign _5228 = _5219 ? _5227 : _5222;
    assign _5229 = _5228[0:0];
    assign _5238 = _5229 ? _5237 : _5232;
    assign _5239 = _5238[0:0];
    assign _5248 = _5239 ? _5247 : _5242;
    assign _5249 = _5248[0:0];
    assign _5258 = _5249 ? _5257 : _5252;
    assign _5259 = _5258[0:0];
    assign _5268 = _5259 ? _5267 : _5262;
    assign _5182 = 8'b00000111;
    assign _5179 = _5174[6:0];
    assign _5181 = { _5179,
                     _1649 };
    assign _5183 = _5181 ^ _5182;
    assign _5176 = _5174[6:0];
    assign _5178 = { _5176,
                     _1649 };
    assign _5169 = _5164[6:0];
    assign _5171 = { _5169,
                     _1649 };
    assign _5173 = _5171 ^ _5182;
    assign _5166 = _5164[6:0];
    assign _5168 = { _5166,
                     _1649 };
    assign _5159 = _5154[6:0];
    assign _5161 = { _5159,
                     _1649 };
    assign _5163 = _5161 ^ _5182;
    assign _5156 = _5154[6:0];
    assign _5158 = { _5156,
                     _1649 };
    assign _5149 = _5144[6:0];
    assign _5151 = { _5149,
                     _1649 };
    assign _5153 = _5151 ^ _5182;
    assign _5146 = _5144[6:0];
    assign _5148 = { _5146,
                     _1649 };
    assign _5139 = _5134[6:0];
    assign _5141 = { _5139,
                     _1649 };
    assign _5143 = _5141 ^ _5182;
    assign _5136 = _5134[6:0];
    assign _5138 = { _5136,
                     _1649 };
    assign _5129 = _5124[6:0];
    assign _5131 = { _5129,
                     _1649 };
    assign _5133 = _5131 ^ _5182;
    assign _5126 = _5124[6:0];
    assign _5128 = { _5126,
                     _1649 };
    assign _5119 = _5114[6:0];
    assign _5121 = { _5119,
                     _1649 };
    assign _5123 = _5121 ^ _5182;
    assign _5116 = _5114[6:0];
    assign _5118 = { _5116,
                     _1649 };
    assign _5109 = _5104[6:0];
    assign _5111 = { _5109,
                     _1649 };
    assign _5113 = _5111 ^ _5182;
    assign _5106 = _5104[6:0];
    assign _5108 = { _5106,
                     _1649 };
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5102 <= _1827;
        else
            _5102 <= _5099;
    end
    assign _4828 = _196[2:2];
    assign _5103 = _4828 ? _5102 : f_eng_d;
    assign _4827 = _4825[7:0];
    assign _5104 = _4827 ^ _5103;
    assign _5105 = _5104[7:7];
    assign _5114 = _5105 ? _5113 : _5108;
    assign _5115 = _5114[7:7];
    assign _5124 = _5115 ? _5123 : _5118;
    assign _5125 = _5124[7:7];
    assign _5134 = _5125 ? _5133 : _5128;
    assign _5135 = _5134[7:7];
    assign _5144 = _5135 ? _5143 : _5138;
    assign _5145 = _5144[7:7];
    assign _5154 = _5145 ? _5153 : _5148;
    assign _5155 = _5154[7:7];
    assign _5164 = _5155 ? _5163 : _5158;
    assign _5165 = _5164[7:7];
    assign _5174 = _5165 ? _5173 : _5168;
    assign _5175 = _5174[7:7];
    assign _5184 = _5175 ? _5183 : _5178;
    assign _5185 = { _1827,
                     _5184 };
    assign _4821 = _4807 == _1819;
    assign _4824 = _4821 ? _1646 : _1775;
    assign _5276 = _4807 == _3287;
    assign _5278 = _5276 ? _1775 : _4824;
    assign _5274 = _4816 ? _5273 : _2768;
    assign _5279 = _4810 ? _5278 : _5274;
    assign _191 = _5279;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2768 <= _1775;
        else
            _2768 <= _191;
    end
    assign _5295 = _4816 ? _1649 : _4819;
    assign _5291 = f_w_rx_pin[2:2];
    assign _5289 = f_w_rx_op == _3287;
    assign _5290 = _1792 & _5289;
    assign _5292 = _5290 & _5291;
    assign _5287 = _5286 | _342;
    assign _5293 = _5287 | _5292;
    assign _5297 = _5293 ? _2761 : _5295;
    assign _5299 = _4810 ? _1649 : _5297;
    assign _192 = _5299;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4819 <= _1649;
        else
            _4819 <= _192;
    end
    assign _4825 = _4819 ? _4824 : _2768;
    always @* begin
        case (_4807)
        0:
            _5273 = _4825;
        1:
            _5273 = _5185;
        2:
            _5273 = _5268;
        default:
            _5273 = _5272;
        endcase
    end
    assign _5303 = _5273 == _1775;
    assign _5301 = _4807 == _3208;
    assign _5306 = _5301 ? _5305 : _5303;
    assign _4812 = f_act_en & _3476;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4815 <= _1649;
        else
            _4815 <= _4812;
    end
    assign _4811 = _196[2:2];
    assign _4816 = _4811 ? _4815 : f_eng_push;
    assign _5307 = _4816 ? _5306 : _1147;
    assign _4807 = _196[1:0];
    assign _4809 = _4807 == _3287;
    assign _4810 = _2757 | _4809;
    assign _5309 = _4810 ? _1649 : _5307;
    assign _193 = _5309;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1147 <= _1649;
        else
            _1147 <= _193;
    end
    assign _5316 = _5315 ^ _200;
    assign _5317 = _5316 & _198;
    assign _5319 = _5317 == _1775;
    assign _5310 = ~ _364;
    assign _5320 = _5310 & _5319;
    assign _5322 = _5320 ? _2761 : _1144;
    assign _5323 = _2108 ? _5322 : _1144;
    assign _5324 = _2911 ? _1144 : _5323;
    assign _5325 = _2099 ? _5324 : _1144;
    assign _5327 = _2862 ? _1649 : _5325;
    assign _5329 = _2860 ? _1649 : _5327;
    assign _194 = _5329;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1144 <= _1649;
        else
            _1144 <= _194;
    end
    assign _196 = host_crc_cfg;
    assign _1138 = _196[1:0];
    assign _1140 = _1138 == _3287;
    assign _1141 = ~ _1140;
    assign _1148 = _1141 ? _1147 : _1144;
    assign _198 = host_lane1_sync_mask;
    assign _200 = host_lane1_sync;
    assign _5367 = g_crc[31:16];
    assign _5368 = _5367 ^ _200;
    assign _5369 = _5368 & _198;
    assign _5371 = _5369 == _1775;
    assign _5342 = _2902 == _5341;
    assign _5343 = ~ _5342;
    assign _5345 = _5336 ? _5344 : g_crc_bad;
    assign _5346 = _2108 ? _5345 : g_crc_bad;
    assign _5347 = _2911 ? g_crc_bad : _5346;
    assign _5348 = _2099 ? _5347 : g_crc_bad;
    assign _5350 = _2862 ? _1649 : _5348;
    assign _201 = _5350;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_crc_bad <= _1649;
        else
            g_crc_bad <= _201;
    end
    assign _5344 = g_crc_bad | _5343;
    assign _5361 = ~ _5344;
    assign _5359 = 6'b000001;
    assign _5360 = g_left == _5359;
    assign _5362 = _5360 ? _5361 : _1137;
    assign _5363 = _5336 ? _5362 : _1137;
    assign _5364 = _2108 ? _5363 : _1137;
    assign _5365 = _2911 ? _1137 : _5364;
    assign _5366 = _2099 ? _5365 : _1137;
    assign _5354 = ~ _2860;
    assign _5352 = ~ _2862;
    assign _5351 = g_rx_push & _364;
    assign _5353 = _5351 & _5352;
    assign _5355 = _5353 & _5354;
    assign _202 = _5355;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_resid_chk <= _1649;
        else
            g_resid_chk <= _202;
    end
    assign _5372 = g_resid_chk ? _5371 : _5366;
    assign _5374 = _2862 ? _1649 : _5372;
    assign _5376 = _2860 ? _1649 : _5374;
    assign _203 = _5376;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1137 <= _1649;
        else
            _1137 <= _203;
    end
    assign _5380 = _2850 ? _2761 : _5378;
    assign _5378 = _2816 ? _2761 : _1129;
    assign _5381 = _2429 ? _5380 : _5378;
    assign _5383 = _2801 ? _1649 : _5381;
    assign _5385 = _2799 ? _1649 : _5383;
    assign _204 = _5385;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1129 <= _1649;
        else
            _1129 <= _204;
    end
    assign _5392 = _5391 ^ _209;
    assign _5393 = _5392 & _207;
    assign _5395 = _5393 == _1775;
    assign _5386 = ~ _432;
    assign _5396 = _5386 & _5395;
    assign _5398 = _5396 ? _2761 : _1126;
    assign _5399 = _2438 ? _5398 : _1126;
    assign _5400 = _2850 ? _1126 : _5399;
    assign _5401 = _2429 ? _5400 : _1126;
    assign _5403 = _2801 ? _1649 : _5401;
    assign _5405 = _2799 ? _1649 : _5403;
    assign _205 = _5405;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1126 <= _1649;
        else
            _1126 <= _205;
    end
    assign _207 = host_lane0_sync_mask;
    assign _209 = host_lane0_sync;
    assign _5443 = g_crc_0[31:16];
    assign _5444 = _5443 ^ _209;
    assign _5445 = _5444 & _207;
    assign _5447 = _5445 == _1775;
    assign _5418 = _2841 == _5417;
    assign _5419 = ~ _5418;
    assign _5421 = _5412 ? _5420 : g_crc_bad_0;
    assign _5422 = _2438 ? _5421 : g_crc_bad_0;
    assign _5423 = _2850 ? g_crc_bad_0 : _5422;
    assign _5424 = _2429 ? _5423 : g_crc_bad_0;
    assign _5426 = _2801 ? _1649 : _5424;
    assign _210 = _5426;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_crc_bad_0 <= _1649;
        else
            g_crc_bad_0 <= _210;
    end
    assign _5420 = g_crc_bad_0 | _5419;
    assign _5437 = ~ _5420;
    assign _5436 = g_left_0 == _5359;
    assign _5438 = _5436 ? _5437 : _1123;
    assign _5439 = _5412 ? _5438 : _1123;
    assign _5440 = _2438 ? _5439 : _1123;
    assign _5441 = _2850 ? _1123 : _5440;
    assign _5442 = _2429 ? _5441 : _1123;
    assign _5430 = ~ _2799;
    assign _5428 = ~ _2801;
    assign _5427 = g_rx_push_0 & _432;
    assign _5429 = _5427 & _5428;
    assign _5431 = _5429 & _5430;
    assign _211 = _5431;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_resid_chk_0 <= _1649;
        else
            g_resid_chk_0 <= _211;
    end
    assign _5448 = g_resid_chk_0 ? _5447 : _5442;
    assign _5450 = _2801 ? _1649 : _5448;
    assign _5452 = _2799 ? _1649 : _5450;
    assign _212 = _5452;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1123 <= _1649;
        else
            _1123 <= _212;
    end
    assign _214 = host_match_addr;
    assign _1114 = f_rx_sr[7:1];
    assign _1115 = _1114 == _214;
    assign _1110 = _1096[7:7];
    assign _1108 = _1096[6:6];
    assign _1106 = _1096[5:5];
    assign _1104 = _1096[4:4];
    assign _1102 = _1096[3:3];
    assign _1100 = _1096[2:2];
    assign _1098 = _1096[1:1];
    assign _5467 = f_w_rx_op == _1819;
    assign _5465 = f_w_rx_op == _1818;
    assign _5468 = _5465 | _5467;
    assign _5469 = _1792 & _5468;
    assign _5516 = _5469 ? _5515 : _1827;
    assign _5518 = _5463 ? _1827 : _5516;
    assign _215 = _5518;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1096 <= _1827;
        else
            _1096 <= _215;
    end
    assign _1097 = _1096[0:0];
    assign _1099 = _1097 ^ _1098;
    assign _1101 = _1099 ^ _1100;
    assign _1103 = _1101 ^ _1102;
    assign _1105 = _1103 ^ _1104;
    assign _1107 = _1105 ^ _1106;
    assign _1109 = _1107 ^ _1108;
    assign _1111 = _1109 ^ _1110;
    assign _5459 = f_w_rx_pin[1:1];
    assign _5458 = f_w_rx_op == _3208;
    assign _5460 = _5458 & _5459;
    assign _5455 = f_w_rx_pin[2:2];
    assign _5454 = f_w_rx_op == _3287;
    assign _5456 = _5454 & _5455;
    assign _5461 = _5456 | _5460;
    assign _5462 = _1792 & _5461;
    assign _5463 = _2757 | _5462;
    assign _5520 = _5463 ? _1649 : _1112;
    assign _216 = _5520;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1093 <= _1649;
        else
            _1093 <= _216;
    end
    assign _1112 = _1093 ^ _1111;
    assign _1089 = f_rx_sr[7:7];
    assign _1087 = f_rx_sr[6:6];
    assign _1085 = f_rx_sr[5:5];
    assign _1083 = f_rx_sr[4:4];
    assign _1081 = f_rx_sr[3:3];
    assign _1079 = f_rx_sr[2:2];
    assign _1077 = f_rx_sr[1:1];
    assign _1076 = f_rx_sr[0:0];
    assign _1078 = _1076 ^ _1077;
    assign _1080 = _1078 ^ _1079;
    assign _1082 = _1080 ^ _1081;
    assign _1084 = _1082 ^ _1083;
    assign _1086 = _1084 ^ _1085;
    assign _1088 = _1086 ^ _1087;
    assign _1090 = _1088 ^ _1089;
    assign _218 = host_par_run;
    assign f_flag6 = _218 ? _1112 : _1090;
    assign _5558 = f_rx_used + _5359;
    assign _5556 = f_rx_used - _5359;
    assign _5559 = _4266 ? _5558 : _5556;
    assign _5552 = f_rx_rc - _5359;
    assign _5553 = _4280 ? _5552 : f_rx_rc;
    assign _5548 = ~ _342;
    assign _5542 = ~ f_eng_push;
    assign _5543 = _5286 & _5542;
    assign _5531 = _5286 & f_eng_push;
    assign _5530 = _5529 | _5286;
    assign _5532 = _3037 ? _5531 : _5530;
    assign _5525 = ~ _3037;
    assign _5526 = _5525 & _5286;
    assign _5533 = f_eng_wait ? _5532 : _5526;
    assign _5522 = ~ f_eng_push;
    assign _5521 = ~ f_eng_wait;
    assign _5523 = _5521 & _5522;
    assign _5524 = _342 | _5523;
    assign _5535 = _5524 ? _1649 : _5533;
    assign _219 = _5535;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5529 <= _1649;
        else
            _5529 <= _219;
    end
    assign _5544 = _5529 | _5543;
    assign _5541 = f_eng_wait & _3037;
    assign _5545 = _5541 & _5544;
    assign _5538 = ~ f_eng_push;
    assign _5539 = _5538 | _3037;
    assign _5282 = f_w_rx_pin[1:1];
    assign _5280 = ~ f_entry_now;
    assign _5281 = _3010 & _5280;
    assign _5283 = _5281 & _5282;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5286 <= _1649;
        else
            _5286 <= _5283;
    end
    assign _5536 = ~ f_eng_wait;
    assign _5537 = _5536 & _5286;
    assign _5540 = _5537 & _5539;
    assign _5546 = _5540 | _5545;
    assign _220 = _5546;
    assign _5549 = _220 & _5548;
    assign _5547 = ~ _340;
    assign _5550 = _5547 | _5549;
    assign _5561 = _5550 ? _5560 : _5553;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5564 <= _697;
        else
            _5564 <= _5561;
    end
    assign f_rx_rc = _5564;
    assign _4262 = f_rx_rc == _697;
    assign _4279 = ~ _4262;
    assign _223 = host_rx_pop;
    assign _4280 = _223 & _4279;
    assign _4265 = ~ _342;
    assign _4263 = ~ _1075;
    assign _5571 = ~ _5570;
    assign _5567 = f_eng_wait | f_eng_push;
    assign _5565 = _2956 | _2959;
    assign _5566 = _2924 | _5565;
    assign _5568 = _5566 | _5567;
    assign _5572 = _5568 & _5571;
    assign f_rx_push = _5572;
    assign _4264 = f_rx_push & _4263;
    assign _4266 = _4264 & _4265;
    assign _5554 = _4266 ^ _4280;
    assign _5560 = _5554 ? _5559 : f_rx_used;
    assign _5573 = _342 ? _5553 : _5560;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5576 <= _697;
        else
            _5576 <= _5573;
    end
    assign f_rx_used = _5576;
    assign _1075 = f_rx_used == _3203;
    assign _1071 = f_rx_sr[0:0];
    assign _5596 = f_tx_sr[7:1];
    assign _5597 = { vdd,
                     _5596 };
    assign _5592 = f_tx_sr[7:4];
    assign _5593 = { _2557,
                     _5592 };
    assign _5589 = f_tx_sr[7:2];
    assign _5590 = { _3208,
                     _5589 };
    assign _5586 = f_tx_sr[7:1];
    assign _5587 = { vdd,
                     _5586 };
    assign _4527 = f_w_rx_pin[1:0];
    assign _4525 = f_w_rx_op == _3287;
    assign _4528 = _4525 ? _4527 : _3287;
    always @* begin
        case (_4528)
        0:
            _5595 = _5587;
        1:
            _5595 = _5590;
        2:
            _5595 = _5593;
        default:
            _5595 = _1825;
        endcase
    end
    assign _5598 = f_entry_now ? _5597 : _5595;
    assign _5584 = _5099[7:7];
    assign _5583 = _5099[6:6];
    assign _5582 = _5099[5:5];
    assign _5581 = _5099[4:4];
    assign _5580 = _5099[3:3];
    assign _5579 = _5099[2:2];
    assign _5578 = _5099[1:1];
    assign _5577 = _5099[0:0];
    assign _5585 = { _5577,
                     _5578,
                     _5579,
                     _5580,
                     _5581,
                     _5582,
                     _5583,
                     _5584 };
    assign _5099 = f_tx_empty ? _1825 : _5097;
    always @* begin
        case (f_a_tx_op)
        0:
            _5599 = f_tx_sr;
        1:
            _5599 = _5099;
        2:
            _5599 = _5585;
        default:
            _5599 = _5598;
        endcase
    end
    assign _5600 = f_act_en ? _5599 : f_tx_sr;
    assign _226 = _5600;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tx_sr <= _1827;
        else
            f_tx_sr <= _226;
    end
    assign _1067 = f_tx_sr[0:0];
    assign _228 = host_cnt_b;
    assign _5613 = _1061 + _2949;
    assign _230 = host_cnt_a;
    assign _232 = host_cnt_updown;
    assign _5614 = _232 ? _5613 : _230;
    assign _5611 = _1061 - _2949;
    assign _5607 = _717[30:29];
    assign _5606 = _678[30:29];
    assign _5608 = _703 ? _5607 : _5606;
    assign _5604 = _1228[99:98];
    assign _5603 = _1222[99:98];
    assign _5602 = _1216[99:98];
    assign _5601 = _598[99:98];
    always @* begin
        case (f_winner)
        0:
            _5605 = _5601;
        1:
            _5605 = _5602;
        2:
            _5605 = _5603;
        default:
            _5605 = _5604;
        endcase
    end
    assign _5609 = f_entry_now ? _5608 : _5605;
    always @* begin
        case (_5609)
        0:
            _5615 = _1061;
        1:
            _5615 = _5611;
        2:
            _5615 = _5614;
        default:
            _5615 = _228;
        endcase
    end
    assign _5616 = f_act_en ? _5615 : _1061;
    assign _233 = _5616;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1061 <= _1827;
        else
            _1061 <= _233;
    end
    assign _1063 = _1061 == _1827;
    assign f_tx_head_mark = _5096[8:8];
    assign _5623 = ~ f_tx_empty;
    assign _5625 = _5623 & f_tx_head_mark;
    assign _5620 = f_a_tx_op == _1819;
    assign _5618 = f_a_tx_op == _1818;
    assign _5621 = _5618 | _5620;
    assign _5622 = f_act_en & _5621;
    assign _5626 = _5622 ? _5625 : f_tx_last;
    assign _234 = _5626;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tx_last <= _1649;
        else
            f_tx_last <= _234;
    end
    assign _1359 = _1216[62:62];
    assign _1358 = _1356 == _2633;
    assign _1360 = _1358 & _1359;
    assign _1361 = _1360 & f_tx_last;
    assign _1362 = ~ _1361;
    assign _1356 = _1216[61:58];
    always @* begin
        case (_1356)
        0:
            _1363 = _1362;
        1:
            _1363 = _1063;
        2:
            _1363 = _1067;
        3:
            _1363 = _1071;
        4:
            _1363 = f_tx_empty;
        5:
            _1363 = _1075;
        6:
            _1363 = f_flag6;
        7:
            _1363 = _1115;
        8:
            _1363 = _1120;
        9:
            _1363 = _1123;
        10:
            _1363 = _1126;
        11:
            _1363 = _1129;
        12:
            _1363 = _1134;
        13:
            _1363 = _1137;
        14:
            _1363 = _1148;
        default:
            _1363 = _1151;
        endcase
    end
    assign _1364 = _1363 ^ _1359;
    assign _1351 = _1216[57:42];
    assign _1353 = _1351 == _1646;
    assign _1341 = f_shadow1[105:90];
    assign _1339 = _292[105:90];
    assign _1338 = _593[105:90];
    assign _1336 = f_beat_r == _2820;
    assign _1337 = f_in_fetch & _1336;
    assign _1340 = _1337 ? _1339 : _1338;
    assign _1342 = _647 ? _1341 : _1340;
    assign _1343 = { gnd,
                     _1342 };
    assign _1344 = _1343 + _1324;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1347 <= _1730;
        else
            _1347 <= _1344;
    end
    assign _1348 = _1347 < _1264;
    assign _1349 = ~ _1348;
    assign _1331 = _1216[41:26];
    assign _1333 = _1331 == _1775;
    assign _1324 = { _1707,
                     _1323 };
    assign _1274 = f_shadow1[89:74];
    assign _1269 = _292[89:74];
    assign _1268 = _593[89:74];
    assign _1266 = f_beat_r == _2820;
    assign _1267 = f_in_fetch & _1266;
    assign _1270 = _1267 ? _1269 : _1268;
    assign _1275 = _647 ? _1274 : _1270;
    assign _1276 = { gnd,
                     _1275 };
    assign _1325 = _1276 + _1324;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1328 <= _1730;
        else
            _1328 <= _1325;
    end
    assign _1264 = { gnd,
                     _1261 };
    assign _1329 = _1264 < _1328;
    assign _1330 = ~ _1329;
    assign _1334 = _1330 | _1333;
    assign _1350 = _1334 & _1349;
    assign _5658 = { _1664,
                     _5657 };
    assign _5651 = _683 & f_tick;
    assign _5652 = { _6959,
                     _5651 };
    assign _5648 = _634 + _6956;
    assign _5644 = _634 == _1646;
    assign _5645 = ~ _5644;
    assign _5646 = f_tick & _5645;
    assign _5649 = _5646 ? _5648 : _634;
    assign _5641 = f_ent_rst[2:2];
    assign _5642 = f_pre_fix & _5641;
    assign _5653 = _5642 ? _5652 : _5649;
    assign _5636 = f_a_rst[2:2];
    assign _5637 = f_act_en & _5636;
    assign _5659 = _5637 ? _5658 : _5653;
    assign _5661 = _2757 ? _1775 : _5659;
    assign _235 = _5661;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _634 <= _1775;
        else
            _634 <= _235;
    end
    assign _1625 = _1595[0:0];
    assign _1627 = _1625 ? _1009 : _1657;
    assign _1622 = _1595[1:1];
    assign _1624 = _1622 ? _975 : _1657;
    assign _1628 = _1624 < _1627;
    assign _1629 = _1628 ? _1627 : _1624;
    assign _1617 = _1595[2:2];
    assign _1619 = _1617 ? _939 : _1657;
    assign _1614 = _1595[3:3];
    assign _1616 = _1614 ? _905 : _1657;
    assign _1620 = _1616 < _1619;
    assign _1621 = _1620 ? _1619 : _1616;
    assign _1630 = _1621 < _1629;
    assign _1631 = _1630 ? _1629 : _1621;
    assign _1607 = _1595[4:4];
    assign _1609 = _1607 ? _867 : _1657;
    assign _1604 = _1595[5:5];
    assign _1606 = _1604 ? _833 : _1657;
    assign _1610 = _1606 < _1609;
    assign _1611 = _1610 ? _1609 : _1606;
    assign _1599 = _1595[6:6];
    assign _1601 = _1599 ? _797 : _1657;
    assign _5662 = f_pf_got[1:0];
    assign _5664 = _5662 == _3208;
    assign _5665 = f_pf_infl & _5664;
    assign _5666 = _5665 ? _292 : f_shadow3;
    assign _236 = _5666;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_shadow3 <= _586;
        else
            f_shadow3 <= _236;
    end
    assign _1593 = f_pf_infl ? _292 : f_shadow3;
    assign _1594 = _1593[39:32];
    assign _1588 = _292[39:32];
    assign _1587 = _587[39:32];
    assign _1585 = f_beat_r == _2821;
    assign _1586 = f_in_fetch & _1585;
    assign _1589 = _1586 ? _1588 : _1587;
    assign _1595 = _647 ? _1594 : _1589;
    assign _1596 = _1595[7:7];
    assign _1598 = _1596 ? _763 : _1657;
    assign _1602 = _1598 < _1601;
    assign _1603 = _1602 ? _1601 : _1598;
    assign _1612 = _1603 < _1611;
    assign _1613 = _1612 ? _1611 : _1603;
    assign _1632 = _1613 < _1631;
    assign _1633 = _1632 ? _1631 : _1613;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_adjage3 <= _1657;
        else
            f_adjage3 <= _1633;
    end
    assign _1481 = _1451[0:0];
    assign _1483 = _1481 ? _1009 : _1657;
    assign _1478 = _1451[1:1];
    assign _1480 = _1478 ? _975 : _1657;
    assign _1484 = _1480 < _1483;
    assign _1485 = _1484 ? _1483 : _1480;
    assign _1473 = _1451[2:2];
    assign _1475 = _1473 ? _939 : _1657;
    assign _1470 = _1451[3:3];
    assign _1472 = _1470 ? _905 : _1657;
    assign _1476 = _1472 < _1475;
    assign _1477 = _1476 ? _1475 : _1472;
    assign _1486 = _1477 < _1485;
    assign _1487 = _1486 ? _1485 : _1477;
    assign _1463 = _1451[4:4];
    assign _1465 = _1463 ? _867 : _1657;
    assign _1460 = _1451[5:5];
    assign _1462 = _1460 ? _833 : _1657;
    assign _1466 = _1462 < _1465;
    assign _1467 = _1466 ? _1465 : _1462;
    assign _1455 = _1451[6:6];
    assign _1457 = _1455 ? _797 : _1657;
    assign _1450 = f_shadow2[55:48];
    assign _1448 = _292[55:48];
    assign _5667 = f_pf_got[1:0];
    assign _5669 = _5667 == _1819;
    assign _5670 = f_pf_infl & _5669;
    assign _5671 = _5670 ? _292 : f_shadow2;
    assign _237 = _5671;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_shadow2 <= _586;
        else
            f_shadow2 <= _237;
    end
    assign _5674 = f_beat_r == _3577;
    assign _5675 = _5674 ? _292 : _590;
    assign _5676 = _647 ? f_shadow2 : _5675;
    assign _5672 = _538 == _1818;
    assign _5677 = _5672 ? _5676 : _590;
    assign _238 = _5677;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _590 <= _586;
        else
            _590 <= _238;
    end
    assign _1447 = _590[55:48];
    assign _1445 = f_beat_r == _3577;
    assign _1446 = f_in_fetch & _1445;
    assign _1449 = _1446 ? _1448 : _1447;
    assign _1451 = _647 ? _1450 : _1449;
    assign _1452 = _1451[7:7];
    assign _1454 = _1452 ? _763 : _1657;
    assign _1458 = _1454 < _1457;
    assign _1459 = _1458 ? _1457 : _1454;
    assign _1468 = _1459 < _1467;
    assign _1469 = _1468 ? _1467 : _1459;
    assign _1488 = _1469 < _1487;
    assign _1489 = _1488 ? _1487 : _1469;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_adjage2 <= _1657;
        else
            f_adjage2 <= _1489;
    end
    assign _1315 = _1285[0:0];
    assign _1317 = _1315 ? _1009 : _1657;
    assign _1312 = _1285[1:1];
    assign _1314 = _1312 ? _975 : _1657;
    assign _1318 = _1314 < _1317;
    assign _1319 = _1318 ? _1317 : _1314;
    assign _1307 = _1285[2:2];
    assign _1309 = _1307 ? _939 : _1657;
    assign _1304 = _1285[3:3];
    assign _1306 = _1304 ? _905 : _1657;
    assign _1310 = _1306 < _1309;
    assign _1311 = _1310 ? _1309 : _1306;
    assign _1320 = _1311 < _1319;
    assign _1321 = _1320 ? _1319 : _1311;
    assign _1297 = _1285[4:4];
    assign _1299 = _1297 ? _867 : _1657;
    assign _1294 = _1285[5:5];
    assign _1296 = _1294 ? _833 : _1657;
    assign _1300 = _1296 < _1299;
    assign _1301 = _1300 ? _1299 : _1296;
    assign _1289 = _1285[6:6];
    assign _1291 = _1289 ? _797 : _1657;
    assign _1284 = f_shadow1[71:64];
    assign _1282 = _292[71:64];
    assign _5678 = f_pf_got[1:0];
    assign _5680 = _5678 == _1818;
    assign _5681 = f_pf_infl & _5680;
    assign _5682 = _5681 ? _292 : f_shadow1;
    assign _239 = _5682;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_shadow1 <= _586;
        else
            f_shadow1 <= _239;
    end
    assign _5685 = f_beat_r == _2820;
    assign _5686 = _5685 ? _292 : _593;
    assign _5687 = _647 ? f_shadow1 : _5686;
    assign _5683 = _538 == _1818;
    assign _5688 = _5683 ? _5687 : _593;
    assign _240 = _5688;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _593 <= _586;
        else
            _593 <= _240;
    end
    assign _1281 = _593[71:64];
    assign _1279 = f_beat_r == _2820;
    assign _1280 = f_in_fetch & _1279;
    assign _1283 = _1280 ? _1282 : _1281;
    assign _1285 = _647 ? _1284 : _1283;
    assign _1286 = _1285[7:7];
    assign _1288 = _1286 ? _763 : _1657;
    assign _1292 = _1288 < _1291;
    assign _1293 = _1292 ? _1291 : _1288;
    assign _1302 = _1293 < _1301;
    assign _1303 = _1302 ? _1301 : _1293;
    assign _1322 = _1303 < _1321;
    assign _1323 = _1322 ? _1321 : _1303;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_adjage1 <= _1657;
        else
            f_adjage1 <= _1323;
    end
    assign _1006 = _683 & f_tick;
    assign _1007 = { _3287,
                     _1006 };
    assign _1003 = { _3287,
                     f_tick };
    assign _1000 = f_tage0 + _2851;
    assign _5690 = _538 == _1819;
    assign _5692 = _5690 ? _1657 : f_tage0;
    assign _5689 = _538 == _1818;
    assign _5693 = _5689 ? _1008 : _5692;
    assign _241 = _5693;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage0 <= _1657;
        else
            f_tage0 <= _241;
    end
    assign _995 = f_tage0 == _3571;
    assign _996 = ~ _995;
    assign _990 = f_changed[0:0];
    assign _997 = _990 & _996;
    assign _998 = _997 & f_tick;
    assign _1001 = _998 ? _1000 : f_tage0;
    assign _987 = f_changed[0:0];
    assign _988 = ~ _987;
    assign _986 = f_chg_now[0:0];
    assign _989 = _986 & _988;
    assign _1004 = _989 ? _1003 : _1001;
    assign _983 = f_changed[0:0];
    assign _982 = f_chg_now[0:0];
    assign _984 = _982 | _983;
    assign _985 = f_pre_fix & _984;
    assign _1008 = _985 ? _1007 : _1004;
    assign _979 = f_changed_all[0:0];
    assign _980 = f_in_fetch & _979;
    assign _1009 = _980 ? _1008 : _1657;
    assign _977 = _668[0:0];
    assign _1010 = _977 ? _1009 : _1657;
    assign _972 = _683 & f_tick;
    assign _973 = { _3287,
                    _972 };
    assign _969 = { _3287,
                    f_tick };
    assign _966 = f_tage1 + _2851;
    assign _5695 = _538 == _1819;
    assign _5697 = _5695 ? _1657 : f_tage1;
    assign _5694 = _538 == _1818;
    assign _5698 = _5694 ? _974 : _5697;
    assign _242 = _5698;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage1 <= _1657;
        else
            f_tage1 <= _242;
    end
    assign _961 = f_tage1 == _3571;
    assign _962 = ~ _961;
    assign _956 = f_changed[1:1];
    assign _963 = _956 & _962;
    assign _964 = _963 & f_tick;
    assign _967 = _964 ? _966 : f_tage1;
    assign _953 = f_changed[1:1];
    assign _954 = ~ _953;
    assign _952 = f_chg_now[1:1];
    assign _955 = _952 & _954;
    assign _970 = _955 ? _969 : _967;
    assign _949 = f_changed[1:1];
    assign _948 = f_chg_now[1:1];
    assign _950 = _948 | _949;
    assign _951 = f_pre_fix & _950;
    assign _974 = _951 ? _973 : _970;
    assign _945 = f_changed_all[1:1];
    assign _946 = f_in_fetch & _945;
    assign _975 = _946 ? _974 : _1657;
    assign _943 = _668[1:1];
    assign _976 = _943 ? _975 : _1657;
    assign _1011 = _976 < _1010;
    assign _1012 = _1011 ? _1010 : _976;
    assign _936 = _683 & f_tick;
    assign _937 = { _3287,
                    _936 };
    assign _933 = { _3287,
                    f_tick };
    assign _930 = f_tage2 + _2851;
    assign _5700 = _538 == _1819;
    assign _5702 = _5700 ? _1657 : f_tage2;
    assign _5699 = _538 == _1818;
    assign _5703 = _5699 ? _938 : _5702;
    assign _243 = _5703;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage2 <= _1657;
        else
            f_tage2 <= _243;
    end
    assign _925 = f_tage2 == _3571;
    assign _926 = ~ _925;
    assign _920 = f_changed[2:2];
    assign _927 = _920 & _926;
    assign _928 = _927 & f_tick;
    assign _931 = _928 ? _930 : f_tage2;
    assign _917 = f_changed[2:2];
    assign _918 = ~ _917;
    assign _916 = f_chg_now[2:2];
    assign _919 = _916 & _918;
    assign _934 = _919 ? _933 : _931;
    assign _913 = f_changed[2:2];
    assign _912 = f_chg_now[2:2];
    assign _914 = _912 | _913;
    assign _915 = f_pre_fix & _914;
    assign _938 = _915 ? _937 : _934;
    assign _909 = f_changed_all[2:2];
    assign _910 = f_in_fetch & _909;
    assign _939 = _910 ? _938 : _1657;
    assign _907 = _668[2:2];
    assign _940 = _907 ? _939 : _1657;
    assign _902 = _683 & f_tick;
    assign _903 = { _3287,
                    _902 };
    assign _899 = { _3287,
                    f_tick };
    assign _896 = f_tage3 + _2851;
    assign _5705 = _538 == _1819;
    assign _5707 = _5705 ? _1657 : f_tage3;
    assign _5704 = _538 == _1818;
    assign _5708 = _5704 ? _904 : _5707;
    assign _244 = _5708;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage3 <= _1657;
        else
            f_tage3 <= _244;
    end
    assign _891 = f_tage3 == _3571;
    assign _892 = ~ _891;
    assign _886 = f_changed[3:3];
    assign _893 = _886 & _892;
    assign _894 = _893 & f_tick;
    assign _897 = _894 ? _896 : f_tage3;
    assign _883 = f_changed[3:3];
    assign _884 = ~ _883;
    assign _882 = f_chg_now[3:3];
    assign _885 = _882 & _884;
    assign _900 = _885 ? _899 : _897;
    assign _879 = f_changed[3:3];
    assign _878 = f_chg_now[3:3];
    assign _880 = _878 | _879;
    assign _881 = f_pre_fix & _880;
    assign _904 = _881 ? _903 : _900;
    assign _875 = f_changed_all[3:3];
    assign _876 = f_in_fetch & _875;
    assign _905 = _876 ? _904 : _1657;
    assign _873 = _668[3:3];
    assign _906 = _873 ? _905 : _1657;
    assign _941 = _906 < _940;
    assign _942 = _941 ? _940 : _906;
    assign _1013 = _942 < _1012;
    assign _1014 = _1013 ? _1012 : _942;
    assign _864 = _683 & f_tick;
    assign _865 = { _3287,
                    _864 };
    assign _861 = { _3287,
                    f_tick };
    assign _858 = f_tage4 + _2851;
    assign _5710 = _538 == _1819;
    assign _5712 = _5710 ? _1657 : f_tage4;
    assign _5709 = _538 == _1818;
    assign _5713 = _5709 ? _866 : _5712;
    assign _245 = _5713;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage4 <= _1657;
        else
            f_tage4 <= _245;
    end
    assign _853 = f_tage4 == _3571;
    assign _854 = ~ _853;
    assign _848 = f_changed[4:4];
    assign _855 = _848 & _854;
    assign _856 = _855 & f_tick;
    assign _859 = _856 ? _858 : f_tage4;
    assign _845 = f_changed[4:4];
    assign _846 = ~ _845;
    assign _844 = f_chg_now[4:4];
    assign _847 = _844 & _846;
    assign _862 = _847 ? _861 : _859;
    assign _841 = f_changed[4:4];
    assign _840 = f_chg_now[4:4];
    assign _842 = _840 | _841;
    assign _843 = f_pre_fix & _842;
    assign _866 = _843 ? _865 : _862;
    assign _837 = f_changed_all[4:4];
    assign _838 = f_in_fetch & _837;
    assign _867 = _838 ? _866 : _1657;
    assign _835 = _668[4:4];
    assign _868 = _835 ? _867 : _1657;
    assign _830 = _683 & f_tick;
    assign _831 = { _3287,
                    _830 };
    assign _827 = { _3287,
                    f_tick };
    assign _824 = f_tage5 + _2851;
    assign _5715 = _538 == _1819;
    assign _5717 = _5715 ? _1657 : f_tage5;
    assign _5714 = _538 == _1818;
    assign _5718 = _5714 ? _832 : _5717;
    assign _246 = _5718;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage5 <= _1657;
        else
            f_tage5 <= _246;
    end
    assign _819 = f_tage5 == _3571;
    assign _820 = ~ _819;
    assign _814 = f_changed[5:5];
    assign _821 = _814 & _820;
    assign _822 = _821 & f_tick;
    assign _825 = _822 ? _824 : f_tage5;
    assign _811 = f_changed[5:5];
    assign _812 = ~ _811;
    assign _810 = f_chg_now[5:5];
    assign _813 = _810 & _812;
    assign _828 = _813 ? _827 : _825;
    assign _807 = f_changed[5:5];
    assign _806 = f_chg_now[5:5];
    assign _808 = _806 | _807;
    assign _809 = f_pre_fix & _808;
    assign _832 = _809 ? _831 : _828;
    assign _803 = f_changed_all[5:5];
    assign _804 = f_in_fetch & _803;
    assign _833 = _804 ? _832 : _1657;
    assign _801 = _668[5:5];
    assign _834 = _801 ? _833 : _1657;
    assign _869 = _834 < _868;
    assign _870 = _869 ? _868 : _834;
    assign _794 = _683 & f_tick;
    assign _795 = { _3287,
                    _794 };
    assign _791 = { _3287,
                    f_tick };
    assign _788 = f_tage6 + _2851;
    assign _5720 = _538 == _1819;
    assign _5722 = _5720 ? _1657 : f_tage6;
    assign _5719 = _538 == _1818;
    assign _5723 = _5719 ? _796 : _5722;
    assign _247 = _5723;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage6 <= _1657;
        else
            f_tage6 <= _247;
    end
    assign _783 = f_tage6 == _3571;
    assign _784 = ~ _783;
    assign _778 = f_changed[6:6];
    assign _785 = _778 & _784;
    assign _786 = _785 & f_tick;
    assign _789 = _786 ? _788 : f_tage6;
    assign _775 = f_changed[6:6];
    assign _776 = ~ _775;
    assign _774 = f_chg_now[6:6];
    assign _777 = _774 & _776;
    assign _792 = _777 ? _791 : _789;
    assign _771 = f_changed[6:6];
    assign _770 = f_chg_now[6:6];
    assign _772 = _770 | _771;
    assign _773 = f_pre_fix & _772;
    assign _796 = _773 ? _795 : _792;
    assign _767 = f_changed_all[6:6];
    assign _768 = f_in_fetch & _767;
    assign _797 = _768 ? _796 : _1657;
    assign _765 = _668[6:6];
    assign _798 = _765 ? _797 : _1657;
    assign _760 = _683 & f_tick;
    assign _761 = { _3287,
                    _760 };
    assign _757 = { _3287,
                    f_tick };
    assign _754 = f_tage7 + _2851;
    assign _5725 = _538 == _1819;
    assign _5727 = _5725 ? _1657 : f_tage7;
    assign _5724 = _538 == _1818;
    assign _5728 = _5724 ? _762 : _5727;
    assign _248 = _5728;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_tage7 <= _1657;
        else
            f_tage7 <= _248;
    end
    assign _737 = f_tage7 == _3571;
    assign _738 = ~ _737;
    assign _732 = f_changed[7:7];
    assign _739 = _732 & _738;
    assign _752 = _739 & f_tick;
    assign _755 = _752 ? _754 : f_tage7;
    assign _729 = f_changed[7:7];
    assign _730 = ~ _729;
    assign _728 = f_chg_now[7:7];
    assign _731 = _728 & _730;
    assign _758 = _731 ? _757 : _755;
    assign _725 = f_changed[7:7];
    assign _724 = f_chg_now[7:7];
    assign _726 = _724 | _725;
    assign _727 = f_pre_fix & _726;
    assign _762 = _727 ? _761 : _758;
    assign _671 = f_changed_all[7:7];
    assign _672 = f_in_fetch & _671;
    assign _763 = _672 ? _762 : _1657;
    assign _667 = f_shadow0[87:80];
    assign _665 = _292[87:80];
    assign _5735 = f_shadow0[63:0];
    assign _5734 = _596[63:0];
    assign _5736 = _715 ? _5735 : _5734;
    assign _5733 = f_shadow0[127:64];
    assign _5737 = { _5733,
                     _5736 };
    assign _5731 = f_beat_r == _2851;
    assign _5732 = _5731 ? _292 : _596;
    assign _5738 = _647 ? _5737 : _5732;
    assign _5729 = _538 == _1818;
    assign _5739 = _5729 ? _5738 : _596;
    assign _249 = _5739;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _596 <= _586;
        else
            _596 <= _249;
    end
    assign _664 = _596[87:80];
    assign _662 = f_beat_r == _2851;
    assign _663 = f_in_fetch & _662;
    assign _666 = _663 ? _665 : _664;
    assign _668 = _647 ? _667 : _666;
    assign _669 = _668[7:7];
    assign _764 = _669 ? _763 : _1657;
    assign _799 = _764 < _798;
    assign _800 = _799 ? _798 : _764;
    assign _871 = _800 < _870;
    assign _872 = _871 ? _870 : _800;
    assign _1015 = _872 < _1014;
    assign _1016 = _1015 ? _1014 : _872;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_adjage0 <= _1657;
        else
            f_adjage0 <= _1016;
    end
    always @* begin
        case (f_winner)
        0:
            _5655 = f_adjage0;
        1:
            _5655 = f_adjage1;
        2:
            _5655 = f_adjage2;
        default:
            _5655 = f_adjage3;
        endcase
    end
    assign _5657 = f_entry_now ? _1657 : _5655;
    assign _6902 = { _1664,
                     _5657 };
    assign _6898 = _683 & f_tick;
    assign _6899 = { _6959,
                     _6898 };
    assign _6895 = _631 + _6956;
    assign _6891 = _631 == _1646;
    assign _6892 = ~ _6891;
    assign _749 = 9'b111111111;
    assign _750 = _742 == _749;
    assign _747 = 6'b111111;
    assign _746 = _742[5:0];
    assign _748 = _746 == _747;
    assign _741 = 9'b000000000;
    assign _5740 = 9'b000000001;
    assign _5741 = _742 + _5740;
    assign _5743 = _2757 ? _741 : _5741;
    assign _250 = _5743;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _742 <= _741;
        else
            _742 <= _250;
    end
    assign _743 = _742[2:0];
    assign _745 = _743 == _3571;
    always @* begin
        case (_679)
        0:
            f_tick = vdd;
        1:
            f_tick = _745;
        2:
            f_tick = _748;
        default:
            f_tick = _750;
        endcase
    end
    assign _6893 = f_tick & _6892;
    assign _6896 = _6893 ? _6895 : _631;
    assign _5745 = _1792 ? _5631 : _1657;
    assign _5746 = f_in_eval ? _5745 : f_ent_rst;
    assign _5748 = _2757 ? _3571 : _5746;
    assign _251 = _5748;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_ent_rst <= _1657;
        else
            f_ent_rst <= _251;
    end
    assign _6888 = f_ent_rst[1:1];
    assign _718 = _717[63:62];
    assign _720 = _718 == _3287;
    assign _721 = ~ _720;
    assign _716 = _253 & _715;
    assign _722 = _716 & _721;
    assign _679 = _678[63:62];
    assign _681 = _679 == _3287;
    assign _682 = ~ _681;
    assign _676 = f_beat_r == _2820;
    assign _253 = host_pre_entry;
    assign _674 = _253 & f_in_fetch;
    assign _677 = _674 & _676;
    assign _683 = _677 & _682;
    assign f_pre_fix = _683 | _722;
    assign _6889 = f_pre_fix & _6888;
    assign _6900 = _6889 ? _6899 : _6896;
    assign _5754 = f_pf_got + _2851;
    assign _5755 = f_pf_infl ? _5754 : f_pf_got;
    assign _5757 = _4777 ? _1657 : _5755;
    assign _5758 = _5752 ? _1657 : _5757;
    assign _254 = _5758;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pf_got <= _1657;
        else
            f_pf_got <= _254;
    end
    assign _6881 = f_pf_got[1:0];
    assign _6883 = _6881 == _3287;
    assign _6870 = _703 & f_fetch_rd;
    assign _2717 = f_pf_n[2:2];
    assign _2718 = ~ _2717;
    assign _2712 = ~ _2702;
    assign _2709 = f_pkt_tx_req1 | _2690;
    assign _2710 = ~ _2709;
    assign _2706 = f_pkt_tx_req0 | _2664;
    assign _2707 = ~ _2706;
    assign _6866 = f_pkt_gh & _6013;
    assign _6864 = f_pkt_g1 & _2690;
    assign _2660 = ~ _2659;
    assign _2655 = ~ _2654;
    assign _6846 = ~ _2245;
    assign _6847 = _484 & _6846;
    assign _6848 = _6847 | _2476;
    assign _6851 = _6848 ? _1818 : _1819;
    assign _6839 = ~ _2498;
    assign _6840 = _2490 & _6839;
    assign _6841 = _1120 | _6840;
    assign _6842 = _6841 | _6831;
    assign _6844 = _6842 ? _1819 : _6838;
    assign _6825 = g_run_0 + _2851;
    assign _6822 = g_run_0 + _2851;
    assign _6818 = vdd == g_last_0;
    assign _6816 = g_run_0 == _1657;
    assign _6817 = ~ _6816;
    assign _6819 = _6817 & _6818;
    assign _6823 = _6819 ? _6822 : _2851;
    assign _6814 = _444 == _1819;
    assign _6826 = _6814 ? _6825 : _6823;
    assign _6827 = _6826 == _264;
    assign _6808 = g_run_0 + _2851;
    assign _6804 = gnd == g_last_0;
    assign _6802 = g_run_0 == _1657;
    assign _6803 = ~ _6802;
    assign _6805 = _6803 & _6804;
    assign _6809 = _6805 ? _6808 : _2851;
    assign _6800 = _444 == _1819;
    assign _6811 = _6800 ? _1657 : _6809;
    assign _6812 = _6811 == _264;
    assign _6828 = _2841 ? _6827 : _6812;
    assign _6829 = _2432 & _6828;
    assign _6830 = ~ _6829;
    assign _6796 = g_left_0 == _5359;
    assign _6794 = g_left_0 == _697;
    assign _6797 = _5412 ? _6796 : _6794;
    assign _6789 = g_cnt_0 + _6956;
    assign _6790 = _6789 == _2451;
    assign _6787 = g_cnt_0 == _2451;
    assign _6791 = _2453 ? _6790 : _6787;
    assign _6785 = ~ _2850;
    assign _6786 = _2429 & _6785;
    assign _6792 = _6786 & _6791;
    assign _6798 = _6792 & _6797;
    assign _6831 = _6798 & _6830;
    assign _6833 = _6831 ? _3208 : _6784;
    assign _6835 = _2850 ? _3287 : _6833;
    assign _6781 = _2498 ? _6779 : _3208;
    assign _6775 = _2266 & _2264;
    assign _6777 = _6775 ? _1819 : g_mode_0;
    assign _6779 = _2478 ? _1819 : _6777;
    assign _6782 = _2490 ? _6781 : _6779;
    assign _6784 = _2816 ? _3287 : _6782;
    assign _2396 = _2390 == _1775;
    assign _2393 = _2311 == _2390;
    assign _2384 = _471[15:2];
    assign _2385 = { _3287,
                     _2384 };
    assign _2381 = _471[15:1];
    assign _2382 = { _1649,
                     _2381 };
    assign _2386 = _2382 + _2385;
    assign _2378 = _471[15:1];
    assign _2379 = { _1649,
                     _2378 };
    assign _2376 = _484 & _2268;
    assign _2387 = _2376 ? _2386 : _2379;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2390 <= _1775;
        else
            _2390 <= _2387;
    end
    assign _2391 = g_ph_0 == _2390;
    assign _2375 = ~ _2374;
    assign _2392 = _2375 & _2391;
    assign _2367 = ~ g_hoff_0;
    assign _2344 = _2341[17:0];
    assign _2340 = 19'b0000000000000000000;
    assign _2338 = _2278 + _2280;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2341 <= _2340;
        else
            _2341 <= _2338;
    end
    assign _2342 = _2341[18:18];
    assign _2343 = ~ _2342;
    assign _2345 = { _2343,
                     _2344 };
    assign _2336 = _2328[17:0];
    assign _2334 = _2328[18:18];
    assign _2335 = ~ _2334;
    assign _2337 = { _2335,
                     _2336 };
    assign _2346 = _2337 < _2345;
    assign _2331 = _2328[17:0];
    assign _2326 = ~ _2306;
    assign _2325 = ~ _2324;
    assign _2327 = _2325 & _2326;
    assign _2321 = { gnd,
                     g_ph_0 };
    assign _2314 = g_ph_0 == _1775;
    assign _2315 = { _2314,
                     _2314 };
    assign _2316 = { _2315,
                     _2315 };
    assign _2317 = { _2316,
                     _2316 };
    assign _2318 = { _2317,
                     _2317 };
    assign _2319 = { _2318,
                     _2314 };
    assign _2312 = { gnd,
                     _2311 };
    assign _2320 = _2312 | _2319;
    assign _2305 = ~ _2304;
    assign _6771 = ~ g_hoff_0;
    assign _6768 = _2266 & _2264;
    assign _6769 = _6768 & _2268;
    assign _6770 = _6769 ? _2304 : g_hoff_0;
    assign _2370 = _2354 < g_ph_0;
    assign _2371 = ~ _2370;
    assign _2311 = g_ph_0 - _6956;
    assign _6754 = g_ph_0 + _6956;
    assign _6755 = _2374 ? _6754 : g_ph_0;
    assign _6756 = _2368 ? _2311 : _6755;
    assign _6758 = _2271 ? _1775 : _6756;
    assign _6760 = _6758 + _6956;
    assign _5790 = _5786 == _1730;
    assign _5782 = { gnd,
                     _471 };
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5785 <= _1730;
        else
            _5785 <= _5782;
    end
    assign _5777 = 17'b00000000000000001;
    assign _5776 = { gnd,
                     _471 };
    assign _5778 = _5776 - _5777;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5781 <= _1730;
        else
            _5781 <= _5778;
    end
    assign _256 = host_lane0_div_frac;
    assign _5794 = { gnd,
                     _256 };
    assign _5796 = _5795[7:0];
    assign _5797 = _5792 ? _5796 : _5767;
    assign _5798 = _5764 ? _5797 : _5767;
    assign _5800 = _2801 ? _1827 : _5798;
    assign _257 = _5800;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5767 <= _1827;
        else
            _5767 <= _257;
    end
    assign _5793 = { gnd,
                     _5767 };
    assign _5795 = _5793 + _5794;
    assign _5801 = _5795[8:8];
    assign _5802 = _5792 ? _5801 : g_extra;
    assign _5803 = _5764 ? _5802 : g_extra;
    assign _5805 = _2801 ? _1649 : _5803;
    assign _258 = _5805;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_extra <= _1649;
        else
            g_extra <= _258;
    end
    assign _5786 = g_extra ? _5785 : _5781;
    assign _5772 = { gnd,
                     g_ph_0 };
    assign _5787 = _5772 == _5786;
    assign _5770 = ~ _2374;
    assign _5769 = ~ _2368;
    assign _5771 = _5769 & _5770;
    assign _5788 = _5771 & _5787;
    assign _5791 = _2271 ? _5790 : _5788;
    assign _5768 = ~ _2245;
    assign _5792 = _5768 & _5791;
    assign _6762 = _5792 ? _1775 : _6760;
    assign _5763 = ~ _2245;
    assign _6751 = ~ _2540;
    assign _6744 = _2659 ? _2761 : _2654;
    assign _3512 = ~ _3488;
    assign _2425 = f_strobes[7:7];
    assign _2424 = f_strobes[6:6];
    assign _2423 = f_strobes[5:5];
    assign _2422 = f_strobes[4:4];
    assign _2421 = f_strobes[3:3];
    assign _2420 = f_strobes[2:2];
    assign _2419 = f_strobes[1:1];
    assign _4570 = ~ _2159;
    assign _4563 = _2160 & _4562;
    assign _5806 = _4563 ? _2168 : g_ck_slot;
    assign _4556 = _2877 | _2143;
    assign _4557 = _4556 | _2862;
    assign _4558 = _4557 | _2860;
    assign _5808 = _4558 ? _1649 : _5806;
    assign _259 = _5808;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_ck_slot <= _1649;
        else
            g_ck_slot <= _259;
    end
    assign _4561 = ~ _398;
    assign _261 = host_lane1_ck_en;
    assign _4559 = ~ _455;
    assign _4560 = _4559 & _261;
    assign _4562 = _4560 & _4561;
    assign _4564 = _4562 & _1906;
    assign _4568 = _4564 & g_ck_slot;
    assign _4569 = _4568 & _2098;
    assign f_strobe1 = _4569 & _4570;
    assign _4592 = ~ _2489;
    assign _4585 = _2490 & _4584;
    assign _6719 = _4585 ? _2498 : g_ck_slot_0;
    assign _5839 = _2498 ? _5838 : _5811;
    assign _5840 = _2490 ? _5839 : _5811;
    assign _262 = _5840;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5811 <= _1649;
        else
            _5811 <= _262;
    end
    assign _6706 = ~ _5838;
    assign _6704 = ~ f_lane0_out;
    assign _6705 = _5838 ? f_lane0_out : _6704;
    always @* begin
        case (_473)
        0:
            _6707 = _5838;
        1:
            _6707 = _6705;
        2:
            _6707 = _6706;
        default:
            _6707 = _5838;
        endcase
    end
    assign _264 = host_lane0_stuff_len;
    assign _6688 = g_run_0 + _2851;
    assign _6689 = _2841 ? _6688 : _1657;
    assign _6684 = g_run_0 + _2851;
    assign _6680 = _2841 == g_last_0;
    assign _6678 = g_run_0 == _1657;
    assign _6679 = ~ _6678;
    assign _6681 = _6679 & _6680;
    assign _6685 = _6681 ? _6684 : _2851;
    assign _6676 = _444 == _1819;
    assign _6690 = _6676 ? _6689 : _6685;
    assign _6691 = _2850 ? _6674 : _6690;
    assign _6670 = g_run_0 + _2851;
    assign _6671 = _5838 ? _6670 : _1657;
    assign _6666 = g_run_0 + _2851;
    assign _5835 = _5827[7:7];
    assign _5834 = _5827[6:6];
    assign _5833 = _5827[5:5];
    assign _5832 = _5827[4:4];
    assign _5831 = _5827[3:3];
    assign _5830 = _5827[2:2];
    assign _5829 = _5827[1:1];
    assign _5825 = _5817[7:7];
    assign _5824 = _5817[6:6];
    assign _5823 = _5817[5:5];
    assign _5822 = _5817[4:4];
    assign _5821 = _5817[3:3];
    assign _5820 = _5817[2:2];
    assign _5819 = _5817[1:1];
    assign _5849 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5851 = _5848 ? _1649 : _5849;
    assign _5853 = _5846 ? _1649 : _5851;
    assign _265 = _5853;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2659 <= _1649;
        else
            _2659 <= _265;
    end
    assign _5857 = _2659 ? _2795 : _5856;
    assign _266 = _5857;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5856 <= _1827;
        else
            _5856 <= _266;
    end
    assign _267 = _5856;
    assign _5812 = ~ _484;
    assign _5813 = _486 & _5812;
    assign _5814 = _5813 ? _267 : _5097;
    assign _268 = _2654;
    assign _3487 = ~ _268;
    assign _6480 = _406 + _5359;
    assign _6478 = _406 - _5359;
    assign _6481 = _4902 ? _6480 : _6478;
    assign _2926 = _406 == _3203;
    assign _4901 = ~ _2926;
    assign _4898 = ~ _404;
    assign _270 = host_tx_push;
    assign _4899 = _270 & _4898;
    assign _6474 = _6106 ? _2956 : _1649;
    assign _2957 = _388 & _455;
    assign _2958 = ~ _2957;
    assign _2181 = ~ g_rx_push;
    assign _2175 = g_bitpos + _2851;
    assign _2170 = ~ _2107;
    assign g_tx_bit = _2160 & _2168;
    assign _2171 = g_tx_bit & _2170;
    assign _2172 = _2171 & g_data_left;
    assign _2173 = _2132 | _2172;
    assign _2176 = _2173 ? _2175 : g_bitpos;
    assign _2178 = _2176 == _1657;
    assign _2179 = ~ _2178;
    assign _2144 = _2143 & _455;
    assign _2180 = _2144 & _2179;
    assign _2182 = _2180 & _2181;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2185 <= _1649;
        else
            _2185 <= _2182;
    end
    assign _2137 = g_bitpos == _3571;
    assign _2128 = g_cnt[5:0];
    assign _2129 = _2128 < _286;
    assign _2130 = ~ _2129;
    assign _2124 = g_cnt[15:6];
    assign _2126 = _2124 == _1661;
    assign _2127 = ~ _2126;
    assign _2131 = _2127 | _2130;
    assign _6462 = ~ _1909;
    assign _6463 = _455 & _6462;
    assign _6464 = _6463 | _2146;
    assign _6467 = _6464 ? _1818 : _1819;
    assign _6455 = ~ _2168;
    assign _6456 = _2160 & _6455;
    assign _6457 = _1134 | _6456;
    assign _6458 = _6457 | _6447;
    assign _6460 = _6458 ? _1819 : _6454;
    assign _6441 = g_run + _2851;
    assign _6438 = g_run + _2851;
    assign _6434 = vdd == g_last;
    assign _6432 = g_run == _1657;
    assign _6433 = ~ _6432;
    assign _6435 = _6433 & _6434;
    assign _6439 = _6435 ? _6438 : _2851;
    assign _6430 = _378 == _1819;
    assign _6442 = _6430 ? _6441 : _6439;
    assign _6443 = _6442 == _278;
    assign _6424 = g_run + _2851;
    assign _6420 = gnd == g_last;
    assign _6418 = g_run == _1657;
    assign _6419 = ~ _6418;
    assign _6421 = _6419 & _6420;
    assign _6425 = _6421 ? _6424 : _2851;
    assign _6416 = _378 == _1819;
    assign _6427 = _6416 ? _1657 : _6425;
    assign _6428 = _6427 == _278;
    assign _6444 = _2902 ? _6443 : _6428;
    assign _6445 = _2102 & _6444;
    assign _6446 = ~ _6445;
    assign _6412 = g_left == _5359;
    assign _6410 = g_left == _697;
    assign _6413 = _5336 ? _6412 : _6410;
    assign _6405 = g_cnt + _6956;
    assign _6406 = _6405 == _2121;
    assign _6403 = g_cnt == _2121;
    assign _6407 = _2123 ? _6406 : _6403;
    assign _6401 = ~ _2911;
    assign _6402 = _2099 & _6401;
    assign _6408 = _6402 & _6407;
    assign _6414 = _6408 & _6413;
    assign _6447 = _6414 & _6446;
    assign _6449 = _6447 ? _3208 : _6400;
    assign _6451 = _2911 ? _3287 : _6449;
    assign _6397 = _2168 ? _6395 : _3208;
    assign _6391 = _1930 & _1928;
    assign _6393 = _6391 ? _1819 : g_mode;
    assign _6395 = _2148 ? _1819 : _6393;
    assign _6398 = _2160 ? _6397 : _6395;
    assign _5888 = _2168 ? _5887 : _5860;
    assign _5889 = _2160 ? _5888 : _5860;
    assign _271 = _5889;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5860 <= _1649;
        else
            _5860 <= _271;
    end
    assign _5901 = ~ _5887;
    assign _5899 = ~ f_lane1_out;
    assign _5900 = _5887 ? f_lane1_out : _5899;
    always @* begin
        case (_396)
        0:
            _5902 = _5887;
        1:
            _5902 = _5900;
        2:
            _5902 = _5901;
        default:
            _5902 = _5887;
        endcase
    end
    assign _5903 = _2168 ? _5902 : _2761;
    assign _5904 = _2160 ? _5903 : f_lane1_out;
    assign _5896 = ~ _2159;
    assign _5893 = _396 == _1819;
    assign _5890 = ~ _455;
    assign _5891 = _1906 & _5890;
    assign _5894 = _5891 & _5893;
    assign _5895 = _5894 & _2098;
    assign _5897 = _5895 & _5896;
    assign _5905 = _5897 ? _5860 : _5904;
    assign _5907 = _2877 ? _2761 : _5905;
    assign _5909 = _2143 ? _2761 : _5907;
    assign _5911 = _2862 ? _2761 : _5909;
    assign _5913 = _2860 ? _2761 : _5911;
    assign _272 = _5913;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _272;
    end
    assign _2875 = _1921 == f_lane1_out;
    assign _2876 = ~ _2875;
    assign _2063 = _2057 == _1775;
    assign _2060 = _1978 == _2057;
    assign _2051 = _392[15:2];
    assign _2052 = { _3287,
                     _2051 };
    assign _2048 = _392[15:1];
    assign _2049 = { _1649,
                     _2048 };
    assign _2053 = _2049 + _2052;
    assign _2045 = _392[15:1];
    assign _2046 = { _1649,
                     _2045 };
    assign _2043 = _455 & _1932;
    assign _2054 = _2043 ? _2053 : _2046;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2057 <= _1775;
        else
            _2057 <= _2054;
    end
    assign _2058 = g_ph == _2057;
    assign _2042 = ~ _2041;
    assign _2059 = _2042 & _2058;
    assign _2034 = ~ g_hoff;
    assign _2011 = _2008[17:0];
    assign _2005 = _1942 + _1944;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2008 <= _2340;
        else
            _2008 <= _2005;
    end
    assign _2009 = _2008[18:18];
    assign _2010 = ~ _2009;
    assign _2012 = { _2010,
                     _2011 };
    assign _2003 = _1995[17:0];
    assign _2001 = _1995[18:18];
    assign _2002 = ~ _2001;
    assign _2004 = { _2002,
                     _2003 };
    assign _2013 = _2004 < _2012;
    assign _1998 = _1995[17:0];
    assign _1993 = ~ _1973;
    assign _1992 = ~ _1991;
    assign _1994 = _1992 & _1993;
    assign _1988 = { gnd,
                     g_ph };
    assign _1981 = g_ph == _1775;
    assign _1982 = { _1981,
                     _1981 };
    assign _1983 = { _1982,
                     _1982 };
    assign _1984 = { _1983,
                     _1983 };
    assign _1985 = { _1984,
                     _1984 };
    assign _1986 = { _1985,
                     _1981 };
    assign _1979 = { gnd,
                     _1978 };
    assign _1987 = _1979 | _1986;
    assign _1972 = ~ _1971;
    assign _6387 = ~ g_hoff;
    assign _6384 = _1930 & _1928;
    assign _6385 = _6384 & _1932;
    assign _6386 = _6385 ? _1971 : g_hoff;
    assign _2037 = _2021 < g_ph;
    assign _2038 = ~ _2037;
    assign _1978 = g_ph - _6956;
    assign _6370 = g_ph + _6956;
    assign _6371 = _2041 ? _6370 : g_ph;
    assign _6372 = _2035 ? _1978 : _6371;
    assign _6374 = _1935 ? _1775 : _6372;
    assign _6376 = _6374 + _6956;
    assign _5945 = _5941 == _1730;
    assign _5937 = { gnd,
                     _392 };
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5940 <= _1730;
        else
            _5940 <= _5937;
    end
    assign _5931 = { gnd,
                     _392 };
    assign _5933 = _5931 - _5777;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5936 <= _1730;
        else
            _5936 <= _5933;
    end
    assign _274 = host_lane1_div_frac;
    assign _5949 = { gnd,
                     _274 };
    assign _5951 = _5950[7:0];
    assign _5952 = _5947 ? _5951 : _5922;
    assign _5953 = _5919 ? _5952 : _5922;
    assign _5955 = _2862 ? _1827 : _5953;
    assign _275 = _5955;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5922 <= _1827;
        else
            _5922 <= _275;
    end
    assign _5948 = { gnd,
                     _5922 };
    assign _5950 = _5948 + _5949;
    assign _5956 = _5950[8:8];
    assign _5957 = _5947 ? _5956 : g_extra_0;
    assign _5958 = _5919 ? _5957 : g_extra_0;
    assign _5960 = _2862 ? _1649 : _5958;
    assign _276 = _5960;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_extra_0 <= _1649;
        else
            g_extra_0 <= _276;
    end
    assign _5941 = g_extra_0 ? _5940 : _5936;
    assign _5927 = { gnd,
                     g_ph };
    assign _5942 = _5927 == _5941;
    assign _5925 = ~ _2041;
    assign _5924 = ~ _2035;
    assign _5926 = _5924 & _5925;
    assign _5943 = _5926 & _5942;
    assign _5946 = _1935 ? _5945 : _5943;
    assign _5923 = ~ _1909;
    assign _5947 = _5923 & _5946;
    assign _6378 = _5947 ? _1775 : _6376;
    assign _5918 = ~ _1909;
    assign _6367 = ~ _2232;
    assign _6360 = _2685 ? _2761 : _2680;
    assign _3519 = ~ _3499;
    assign _3493 = g_bitpos == _1657;
    assign _278 = host_lane1_stuff_len;
    assign _6349 = g_run + _2851;
    assign _6350 = _2902 ? _6349 : _1657;
    assign _6345 = g_run + _2851;
    assign _6341 = _2902 == g_last;
    assign _6339 = g_run == _1657;
    assign _6340 = ~ _6339;
    assign _6342 = _6340 & _6341;
    assign _6346 = _6342 ? _6345 : _2851;
    assign _6337 = _378 == _1819;
    assign _6351 = _6337 ? _6350 : _6346;
    assign _6352 = _2911 ? _6335 : _6351;
    assign _6331 = g_run + _2851;
    assign _6332 = _5887 ? _6331 : _1657;
    assign _6327 = g_run + _2851;
    assign _6323 = _5887 == g_last;
    assign _6321 = g_run == _1657;
    assign _6322 = ~ _6321;
    assign _6324 = _6322 & _6323;
    assign _6328 = _6324 ? _6327 : _2851;
    assign _6319 = _378 == _1819;
    assign _6333 = _6319 ? _6332 : _6328;
    assign _5976 = _5975 ? _5973 : g_lim;
    assign _5977 = g_len_cap ? _5976 : g_lim;
    assign _279 = _5977;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_lim <= _1827;
        else
            g_lim <= _279;
    end
    assign _2120 = { _1827,
                     g_lim };
    assign _281 = host_lane1_frame_bits;
    assign _5314 = g_sr[14:0];
    assign _5315 = { _5314,
                     _2902 };
    assign _5978 = _2108 ? _5315 : g_sr;
    assign _5979 = _2911 ? g_sr : _5978;
    assign _5980 = _2099 ? _5979 : g_sr;
    assign _5982 = _2862 ? _1775 : _5980;
    assign _282 = _5982;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_sr <= _1775;
        else
            g_sr <= _282;
    end
    assign _5968 = g_sr[3:0];
    assign _284 = host_lane1_len_max;
    assign _5969 = _284 < _5968;
    assign _5970 = _5969 ? _284 : _5968;
    assign _5972 = { _1649,
                     _5970,
                     _1657 };
    assign _286 = host_lane1_skip;
    assign _5966 = { _3287,
                     _286 };
    assign _5973 = _5966 + _5972;
    assign _5974 = { _1827,
                     _5973 };
    assign _5975 = _5974 < _281;
    assign _6003 = _5975 ? _2761 : g_len_known;
    assign _5989 = g_cnt[5:0];
    assign _5990 = _5989 == _362;
    assign _5985 = g_cnt[15:6];
    assign _5987 = _5985 == _1661;
    assign _5983 = ~ _364;
    assign _288 = host_lane1_len_en;
    assign _5984 = _288 & _5983;
    assign _5988 = _5984 & _5987;
    assign _5991 = _5988 & _5990;
    assign _5993 = _5991 ? _2761 : g_len_cap;
    assign _5994 = _2123 ? _5993 : g_len_cap;
    assign _5995 = _2108 ? _5994 : g_len_cap;
    assign _5996 = _2911 ? g_len_cap : _5995;
    assign _5997 = _2099 ? _5996 : g_len_cap;
    assign _5999 = g_len_cap ? _1649 : _5997;
    assign _6001 = _2862 ? _1649 : _5999;
    assign _289 = _6001;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_len_cap <= _1649;
        else
            g_len_cap <= _289;
    end
    assign _6004 = g_len_cap ? _6003 : g_len_known;
    assign _6006 = _2862 ? _1649 : _6004;
    assign _290 = _6006;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_len_known <= _1649;
        else
            g_len_known <= _290;
    end
    assign _2121 = g_len_known ? _2120 : _281;
    assign _6311 = g_cnt + _6956;
    assign _6312 = _2123 ? _6311 : _6309;
    assign _6313 = _2108 ? _6312 : _6309;
    assign _6286 = _2911 ? _6285 : _2902;
    assign _5884 = _5876[7:7];
    assign _5883 = _5876[6:6];
    assign _5882 = _5876[5:5];
    assign _5881 = _5876[4:4];
    assign _5880 = _5876[3:3];
    assign _5879 = _5876[2:2];
    assign _5878 = _5876[1:1];
    assign _5874 = _5866[7:7];
    assign _5873 = _5866[6:6];
    assign _5872 = _5866[5:5];
    assign _5871 = _5866[4:4];
    assign _5870 = _5866[3:3];
    assign _5869 = _5866[2:2];
    assign _5868 = _5866[1:1];
    assign _2794 = _292[127:120];
    assign _2793 = _292[119:112];
    assign _2792 = _292[111:104];
    assign _2791 = _292[103:96];
    assign _2790 = _292[95:88];
    assign _2789 = _292[87:80];
    assign _2788 = _292[79:72];
    assign _2787 = _292[71:64];
    assign _2786 = _292[63:56];
    assign _2785 = _292[55:48];
    assign _2784 = _292[47:40];
    assign _2783 = _292[39:32];
    assign _2782 = _292[31:24];
    assign _2781 = _292[23:16];
    assign _2780 = _292[15:8];
    assign _292 = ram_rec_rdata;
    assign _2779 = _292[7:0];
    always @* begin
        case (_2214)
        0:
            _2555 = f_pkt_wa0;
        1:
            _2555 = f_pkt_wa1;
        2:
            _2555 = _2554;
        default:
            _2555 = _2554;
        endcase
    end
    assign _2724 = f_pkt_addr0[11:0];
    assign _6007 = f_pkt_addr0[11:0];
    assign _6008 = f_pkt_acc0 ? _6007 : f_pkt_wa0;
    assign _293 = _6008;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pkt_wa0 <= _1834;
        else
            f_pkt_wa0 <= _293;
    end
    assign _2725 = f_pkt_tx_req0 ? _2724 : f_pkt_wa0;
    assign _2721 = f_pkt_addr1[11:0];
    assign _6009 = f_pkt_addr1[11:0];
    assign _6010 = f_pkt_acc1 ? _6009 : f_pkt_wa1;
    assign _294 = _6010;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pkt_wa1 <= _1834;
        else
            f_pkt_wa1 <= _294;
    end
    assign _2722 = f_pkt_tx_req1 ? _2721 : f_pkt_wa1;
    assign _1896 = ~ f_sweeping;
    assign _296 = host_pkt_addr;
    assign _1884 = { gnd,
                     _296 };
    assign _1890 = _1884 < _1889;
    assign _1891 = _299 & _1890;
    assign _6014 = ~ _6013;
    assign _6015 = f_pkt_gh & _6014;
    assign _297 = _6015;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2772 <= _1649;
        else
            _2772 <= _297;
    end
    assign _6021 = _2214 == _1819;
    assign _6022 = f_rmw_go & _6021;
    assign _299 = host_pkt_we;
    assign _6016 = _1897 ? _299 : _6013;
    assign _300 = _6016;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6013 <= _1649;
        else
            _6013 <= _300;
    end
    assign _6018 = ~ _6013;
    assign _2697 = f_pkt_tx_req1 | _2690;
    assign _2698 = ~ _2697;
    assign _2694 = f_pkt_tx_req0 | _2664;
    assign _2695 = ~ _2694;
    assign _2696 = _2643 & _2695;
    assign _2699 = _2696 & _2698;
    assign f_pkt_gh = _2699 & _2702;
    assign _6019 = f_pkt_gh & _6018;
    assign _6023 = _6019 | _6022;
    assign _6025 = _6023 ? _1649 : _2702;
    assign _6027 = _1897 ? _2761 : _6025;
    assign _6029 = f_spec_we ? _1649 : _6027;
    assign _301 = _6029;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2702 <= _1649;
        else
            _2702 <= _301;
    end
    assign _6030 = _2702 | _2772;
    assign _302 = _6030;
    assign _1892 = _302 | _1891;
    assign _1893 = _304 & _1892;
    assign _1894 = ~ _1893;
    assign _304 = host_pkt_req;
    assign _1895 = _304 & _1894;
    assign _1897 = _1895 & _1896;
    assign _6031 = _1897 ? _296 : _2554;
    assign _305 = _6031;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2554 <= _1834;
        else
            _2554 <= _305;
    end
    assign _2723 = f_pkt_g1 ? _2722 : _2554;
    assign _2726 = f_pkt_g0 ? _2725 : _2723;
    assign _2727 = f_rmw_go ? _2555 : _2726;
    assign _6032 = _2727[3:0];
    assign _306 = _6032;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2778 <= _2633;
        else
            _2778 <= _306;
    end
    always @* begin
        case (_2778)
        0:
            _2795 = _2779;
        1:
            _2795 = _2780;
        2:
            _2795 = _2781;
        3:
            _2795 = _2782;
        4:
            _2795 = _2783;
        5:
            _2795 = _2784;
        6:
            _2795 = _2785;
        7:
            _2795 = _2786;
        8:
            _2795 = _2787;
        9:
            _2795 = _2788;
        10:
            _2795 = _2789;
        11:
            _2795 = _2790;
        12:
            _2795 = _2791;
        13:
            _2795 = _2792;
        14:
            _2795 = _2793;
        default:
            _2795 = _2794;
        endcase
    end
    assign _2689 = _388 & _455;
    assign _2690 = _2689 & f_pkt_wv1;
    assign _2230 = f_pkt_addr1 < _1889;
    assign _2231 = ~ _2230;
    assign _2225 = { gnd,
                     _2222 };
    assign _308 = host_pkt1_start;
    assign _2224 = { gnd,
                     _308 };
    assign f_pkt_addr1 = _2224 + _2225;
    assign _2227 = f_pkt_addr1[12:12];
    assign _2228 = ~ _2227;
    assign _310 = host_pkt1_len;
    assign _6045 = 12'b000000000001;
    assign _6046 = _2222 + _6045;
    assign _6043 = _2222 + _6045;
    assign _6041 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6044 = _6041 ? _6043 : _2222;
    assign _2216 = _2214 == _1818;
    assign f_pkt_wr1 = f_rmw_go & _2216;
    assign _6034 = f_pkt_wr1 ? _1649 : f_pkt_wv1;
    assign _6036 = f_pkt_acc1 ? _2761 : _6034;
    assign _6038 = f_spec_we ? _1649 : _6036;
    assign _311 = _6038;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pkt_wv1 <= _1649;
        else
            f_pkt_wv1 <= _311;
    end
    assign _2192 = ~ f_pkt_wv1;
    assign _2218 = _2192 | f_pkt_wr1;
    assign _2187 = _388 & _455;
    assign f_pkt_push1 = _2186 & _2187;
    assign _2219 = f_pkt_push1 & _2218;
    assign f_pkt_acc1 = _2219 & _2232;
    assign _6047 = f_pkt_acc1 ? _6046 : _6044;
    assign _6049 = _6040 ? _1834 : _6047;
    assign _312 = _6049;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2222 <= _1834;
        else
            _2222 <= _312;
    end
    assign _2223 = _2222 < _310;
    assign _2229 = _2223 & _2228;
    assign _2232 = _2229 & _2231;
    assign _2686 = ~ _2685;
    assign _2681 = ~ _2680;
    assign _2676 = _1930 | _1906;
    assign _6057 = _6040 ? _2761 : _2674;
    assign _6059 = _6055 ? _1649 : _6057;
    assign _313 = _6059;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2674 <= _1649;
        else
            _2674 <= _313;
    end
    assign _2670 = ~ _455;
    assign _2671 = _388 & _2670;
    assign _2675 = _2671 & _2674;
    assign _2677 = _2675 & _2676;
    assign _2682 = _2677 & _2681;
    assign _2687 = _2682 & _2686;
    assign f_pkt_tx_req1 = _2687 & _2232;
    assign _2691 = f_pkt_tx_req1 | _2690;
    assign _6083 = f_pkt_wr0 ? _1649 : f_pkt_wv0;
    assign _1885 = 7'b1000000;
    assign _6063 = _1885 < _315;
    assign _315 = host_spec_locs;
    assign _6061 = _315 == _1814;
    assign _6064 = _6061 | _6063;
    assign _6066 = _6064 ? _1885 : _315;
    assign _6067 = f_spec_we ? _6066 : _1887;
    assign _316 = _6067;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1887 <= _1885;
        else
            _1887 <= _316;
    end
    assign _1889 = { _1887,
                     _697 };
    assign _2538 = f_pkt_addr0 < _1889;
    assign _2539 = ~ _2538;
    assign _2533 = { gnd,
                     _2530 };
    assign _318 = host_pkt0_start;
    assign _2532 = { gnd,
                     _318 };
    assign f_pkt_addr0 = _2532 + _2533;
    assign _2535 = f_pkt_addr0[12:12];
    assign _2536 = ~ _2535;
    assign _320 = host_pkt0_len;
    assign _6073 = _2530 + _6045;
    assign _6070 = _2530 + _6045;
    assign _6068 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6071 = _6068 ? _6070 : _2530;
    assign _6074 = f_pkt_acc0 ? _6073 : _6071;
    assign _6076 = _5848 ? _1834 : _6074;
    assign _321 = _6076;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2530 <= _1834;
        else
            _2530 <= _321;
    end
    assign _2531 = _2530 < _320;
    assign _2537 = _2531 & _2536;
    assign _2540 = _2537 & _2539;
    assign _6079 = f_pkt_g1 ? _1818 : _1819;
    assign _6081 = f_pkt_g0 ? _3287 : _6079;
    assign _322 = _6081;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2214 <= _3287;
        else
            _2214 <= _322;
    end
    assign _2524 = _2214 == _3287;
    assign _2210 = ~ _2209;
    assign f_rmw_go = _2195 & _2210;
    assign f_pkt_wr0 = f_rmw_go & _2524;
    assign _2522 = ~ f_pkt_wv0;
    assign _2526 = _2522 | f_pkt_wr0;
    assign _2517 = _486 & _484;
    assign f_pkt_push0 = _2516 & _2517;
    assign _2527 = f_pkt_push0 & _2526;
    assign f_pkt_acc0 = _2527 & _2540;
    assign _6085 = f_pkt_acc0 ? _2761 : _6083;
    assign _6087 = f_spec_we ? _1649 : _6085;
    assign _323 = _6087;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pkt_wv0 <= _1649;
        else
            f_pkt_wv0 <= _323;
    end
    assign _2663 = _486 & _484;
    assign _2664 = _2663 & f_pkt_wv0;
    assign _2667 = f_pkt_tx_req0 | _2664;
    assign _2668 = ~ _2667;
    assign _2669 = _2643 & _2668;
    assign f_pkt_g1 = _2669 & _2691;
    assign _6088 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6090 = _6040 ? _1649 : _6088;
    assign _6092 = _6055 ? _1649 : _6090;
    assign _324 = _6092;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2685 <= _1649;
        else
            _2685 <= _324;
    end
    assign _6096 = _2685 ? _2795 : _6095;
    assign _325 = _6096;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6095 <= _1827;
        else
            _6095 <= _325;
    end
    assign _326 = _6095;
    assign _5093 = _4905 == _4472;
    assign _5094 = _4902 & _5093;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5095 <= _741;
        else
            if (_5094)
                _5095 <= _4895;
    end
    assign _5087 = _4905 == _4466;
    assign _5088 = _4902 & _5087;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5089 <= _741;
        else
            if (_5088)
                _5089 <= _4895;
    end
    assign _5081 = _4905 == _4460;
    assign _5082 = _4902 & _5081;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5083 <= _741;
        else
            if (_5082)
                _5083 <= _4895;
    end
    assign _5075 = _4905 == _4454;
    assign _5076 = _4902 & _5075;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5077 <= _741;
        else
            if (_5076)
                _5077 <= _4895;
    end
    assign _5069 = _4905 == _4448;
    assign _5070 = _4902 & _5069;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5071 <= _741;
        else
            if (_5070)
                _5071 <= _4895;
    end
    assign _5063 = _4905 == _4442;
    assign _5064 = _4902 & _5063;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5065 <= _741;
        else
            if (_5064)
                _5065 <= _4895;
    end
    assign _5057 = _4905 == _4436;
    assign _5058 = _4902 & _5057;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5059 <= _741;
        else
            if (_5058)
                _5059 <= _4895;
    end
    assign _5051 = _4905 == _4430;
    assign _5052 = _4902 & _5051;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5053 <= _741;
        else
            if (_5052)
                _5053 <= _4895;
    end
    assign _5045 = _4905 == _4424;
    assign _5046 = _4902 & _5045;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5047 <= _741;
        else
            if (_5046)
                _5047 <= _4895;
    end
    assign _5039 = _4905 == _4418;
    assign _5040 = _4902 & _5039;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5041 <= _741;
        else
            if (_5040)
                _5041 <= _4895;
    end
    assign _5033 = _4905 == _4412;
    assign _5034 = _4902 & _5033;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5035 <= _741;
        else
            if (_5034)
                _5035 <= _4895;
    end
    assign _5027 = _4905 == _4406;
    assign _5028 = _4902 & _5027;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5029 <= _741;
        else
            if (_5028)
                _5029 <= _4895;
    end
    assign _5021 = _4905 == _4400;
    assign _5022 = _4902 & _5021;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5023 <= _741;
        else
            if (_5022)
                _5023 <= _4895;
    end
    assign _5015 = _4905 == _4394;
    assign _5016 = _4902 & _5015;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5017 <= _741;
        else
            if (_5016)
                _5017 <= _4895;
    end
    assign _5009 = _4905 == _4388;
    assign _5010 = _4902 & _5009;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5011 <= _741;
        else
            if (_5010)
                _5011 <= _4895;
    end
    assign _5003 = _4905 == _4382;
    assign _5004 = _4902 & _5003;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _5005 <= _741;
        else
            if (_5004)
                _5005 <= _4895;
    end
    assign _4997 = _4905 == _4376;
    assign _4998 = _4902 & _4997;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4999 <= _741;
        else
            if (_4998)
                _4999 <= _4895;
    end
    assign _4991 = _4905 == _4370;
    assign _4992 = _4902 & _4991;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4993 <= _741;
        else
            if (_4992)
                _4993 <= _4895;
    end
    assign _4985 = _4905 == _4364;
    assign _4986 = _4902 & _4985;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4987 <= _741;
        else
            if (_4986)
                _4987 <= _4895;
    end
    assign _4979 = _4905 == _4358;
    assign _4980 = _4902 & _4979;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4981 <= _741;
        else
            if (_4980)
                _4981 <= _4895;
    end
    assign _4973 = _4905 == _4352;
    assign _4974 = _4902 & _4973;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4975 <= _741;
        else
            if (_4974)
                _4975 <= _4895;
    end
    assign _4967 = _4905 == _4346;
    assign _4968 = _4902 & _4967;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4969 <= _741;
        else
            if (_4968)
                _4969 <= _4895;
    end
    assign _4961 = _4905 == _4340;
    assign _4962 = _4902 & _4961;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4963 <= _741;
        else
            if (_4962)
                _4963 <= _4895;
    end
    assign _4955 = _4905 == _4334;
    assign _4956 = _4902 & _4955;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4957 <= _741;
        else
            if (_4956)
                _4957 <= _4895;
    end
    assign _4949 = _4905 == _4328;
    assign _4950 = _4902 & _4949;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4951 <= _741;
        else
            if (_4950)
                _4951 <= _4895;
    end
    assign _4943 = _4905 == _4322;
    assign _4944 = _4902 & _4943;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4945 <= _741;
        else
            if (_4944)
                _4945 <= _4895;
    end
    assign _4937 = _4905 == _4316;
    assign _4938 = _4902 & _4937;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4939 <= _741;
        else
            if (_4938)
                _4939 <= _4895;
    end
    assign _4931 = _4905 == _4310;
    assign _4932 = _4902 & _4931;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4933 <= _741;
        else
            if (_4932)
                _4933 <= _4895;
    end
    assign _4925 = _4905 == _4304;
    assign _4926 = _4902 & _4925;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4927 <= _741;
        else
            if (_4926)
                _4927 <= _4895;
    end
    assign _4919 = _4905 == _4298;
    assign _4920 = _4902 & _4919;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4921 <= _741;
        else
            if (_4920)
                _4921 <= _4895;
    end
    assign _4913 = _4905 == _3693;
    assign _4914 = _4902 & _4913;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4915 <= _741;
        else
            if (_4914)
                _4915 <= _4895;
    end
    assign _6098 = _4905 + _3693;
    assign _6099 = _4902 ? _6098 : _4905;
    assign _327 = _6099;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4905 <= _3691;
        else
            _4905 <= _327;
    end
    assign _4907 = _4905 == _3691;
    assign _4908 = _4902 & _4907;
    assign _6106 = _2956 & _2959;
    assign _6107 = _6106 ? g_byte : _6104;
    assign _6105 = _6101 ? g_byte : _6104;
    assign _6108 = _2963 ? _6107 : _6105;
    assign _328 = _6108;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6104 <= _1827;
        else
            _6104 <= _328;
    end
    assign _6183 = _2956 ? _6104 : g_byte;
    assign _6116 = _6115 ? f_eng_d : _6113;
    assign _6114 = _6110 ? f_eng_d : _6113;
    assign _6117 = _3037 ? _6116 : _6114;
    assign _6118 = _342 ? _6113 : _6117;
    assign _329 = _6118;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6113 <= _1827;
        else
            _6113 <= _329;
    end
    assign _4881 = f_rx_sr[0:0];
    assign _4883 = { _4881,
                     _1814 };
    assign _4879 = f_rx_sr[7:7];
    assign _4880 = { _1814,
                     _4879 };
    assign _4884 = f_rx_msb ? _4883 : _4880;
    assign _4874 = f_rx_sr[1:0];
    assign _4876 = { _4874,
                     _697 };
    assign _4872 = f_rx_sr[7:6];
    assign _4873 = { _697,
                     _4872 };
    assign _4877 = f_rx_msb ? _4876 : _4873;
    assign _4867 = f_rx_sr[2:0];
    assign _4869 = { _4867,
                     _3691 };
    assign _4865 = f_rx_sr[7:5];
    assign _4866 = { _3691,
                     _4865 };
    assign _4870 = f_rx_msb ? _4869 : _4866;
    assign _4860 = f_rx_sr[3:0];
    assign _4862 = { _4860,
                     _2633 };
    assign _4858 = f_rx_sr[7:4];
    assign _4859 = { _2633,
                     _4858 };
    assign _4863 = f_rx_msb ? _4862 : _4859;
    assign _4853 = f_rx_sr[4:0];
    assign _4855 = { _4853,
                     _1657 };
    assign _4851 = f_rx_sr[7:3];
    assign _4852 = { _1657,
                     _4851 };
    assign _4856 = f_rx_msb ? _4855 : _4852;
    assign _4846 = f_rx_sr[5:0];
    assign _4848 = { _4846,
                     _3287 };
    assign _4844 = f_rx_sr[7:2];
    assign _4845 = { _3287,
                     _4844 };
    assign _4849 = f_rx_msb ? _4848 : _4845;
    assign _4839 = f_rx_sr[6:0];
    assign _4841 = { _4839,
                     _1649 };
    assign _4837 = f_rx_sr[7:1];
    assign _4838 = { _1649,
                     _4837 };
    assign _4842 = f_rx_msb ? _4841 : _4838;
    assign _6122 = f_a_rx_op == _1819;
    assign _6124 = _6122 ? _2761 : f_rx_msb;
    assign _6120 = f_a_rx_op == _1818;
    assign _6126 = _6120 ? _1649 : _6124;
    assign _6127 = f_act_en ? _6126 : f_rx_msb;
    assign _330 = _6127;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_rx_msb <= _1649;
        else
            f_rx_msb <= _330;
    end
    assign _4835 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4830 = f_rx_n[2:0];
    assign _4831 = _1657 - _4830;
    always @* begin
        case (_4831)
        0:
            _4885 = _4835;
        1:
            _4885 = _4842;
        2:
            _4885 = _4849;
        3:
            _4885 = _4856;
        4:
            _4885 = _4863;
        5:
            _4885 = _4870;
        6:
            _4885 = _4877;
        default:
            _4885 = _4884;
        endcase
    end
    assign _6145 = _5515[3:0];
    assign _6144 = f_rx_sr[3:0];
    assign _6146 = { _6144,
                     _6145 };
    assign _6142 = _5515[1:0];
    assign _6141 = f_rx_sr[5:0];
    assign _6143 = { _6141,
                     _6142 };
    assign _6139 = _5515[0:0];
    assign _6138 = f_rx_sr[6:0];
    assign _6140 = { _6138,
                     _6139 };
    always @* begin
        case (_5509)
        0:
            _6147 = _6140;
        1:
            _6147 = _6143;
        2:
            _6147 = _6146;
        default:
            _6147 = _5515;
        endcase
    end
    assign _6135 = f_rx_sr[7:4];
    assign _6134 = _5515[3:0];
    assign _6136 = { _6134,
                     _6135 };
    assign _6132 = f_rx_sr[7:2];
    assign _6131 = _5515[1:0];
    assign _6133 = { _6131,
                     _6132 };
    assign _6129 = f_rx_sr[7:1];
    always @* begin
        case (_5509)
        0:
            _5514 = _2949;
        1:
            _5514 = _4530;
        2:
            _5514 = _4531;
        default:
            _5514 = _1825;
        endcase
    end
    assign _5497 = _5495[7:4];
    assign _5498 = { _2633,
                     _5497 };
    assign _5493 = _5491[7:2];
    assign _5494 = { _3287,
                     _5493 };
    assign _5489 = _5487[7:1];
    assign _5490 = { _1649,
                     _5489 };
    assign _332 = host_rx_inv;
    assign _5484 = { _332,
                     _332 };
    assign _5485 = { _5484,
                     _5484 };
    assign _5486 = { _5485,
                     _5485 };
    assign _5487 = f_pins_s ^ _5486;
    assign _5483 = _5480[0:0];
    assign _5491 = _5483 ? _5490 : _5487;
    assign _5482 = _5480[1:1];
    assign _5495 = _5482 ? _5494 : _5491;
    assign _5481 = _5480[2:2];
    assign _5499 = _5481 ? _5498 : _5495;
    assign _5515 = _5499 & _5514;
    assign _6128 = _5515[0:0];
    assign _6130 = { _6128,
                     _6129 };
    always @* begin
        case (_5509)
        0:
            _6137 = _6130;
        1:
            _6137 = _6133;
        2:
            _6137 = _6136;
        default:
            _6137 = _5515;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _6148 = f_rx_sr;
        1:
            _6148 = _6137;
        2:
            _6148 = _6147;
        default:
            _6148 = f_rx_sr;
        endcase
    end
    assign _6149 = f_act_en ? _6148 : f_rx_sr;
    assign _333 = _6149;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_rx_sr <= _1827;
        else
            f_rx_sr <= _333;
    end
    assign _4886 = f_partial ? _4885 : f_rx_sr;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_eng_d <= _1827;
        else
            f_eng_d <= _4886;
    end
    assign _6115 = f_eng_wait & f_eng_push;
    assign _6178 = _6115 ? f_eng_wait : _1649;
    assign _6109 = ~ f_eng_wait;
    assign _6110 = _6109 & f_eng_push;
    assign _6176 = _6110 ? _2761 : f_eng_wait;
    assign _6165 = _6163[3:0];
    assign _5507 = _335[4:3];
    assign _335 = host_rx_group;
    assign _5504 = _335[2:0];
    assign _5480 = _5479[2:0];
    assign _5505 = _5480 == _5504;
    assign _5508 = _5505 ? _5507 : _3287;
    assign _5478 = _337[39:35];
    assign _5477 = _337[34:30];
    assign _5476 = _337[29:25];
    assign _5475 = _337[24:20];
    assign _5474 = _337[19:15];
    assign _5473 = _337[14:10];
    assign _5472 = _337[9:5];
    assign _337 = host_rx_map;
    assign _5471 = _337[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5479 = _5471;
        1:
            _5479 = _5472;
        2:
            _5479 = _5473;
        3:
            _5479 = _5474;
        4:
            _5479 = _5475;
        5:
            _5479 = _5476;
        6:
            _5479 = _5477;
        default:
            _5479 = _5478;
        endcase
    end
    assign _5500 = _5479[4:3];
    assign _5502 = _5500 == _3287;
    assign _5503 = ~ _5502;
    assign _5509 = _5503 ? _5500 : _5508;
    always @* begin
        case (_5509)
        0:
            _6162 = _3693;
        1:
            _6162 = _4298;
        2:
            _6162 = _4310;
        default:
            _6162 = _4334;
        endcase
    end
    assign _6157 = { gnd,
                     f_rx_n };
    assign _6163 = _6157 + _6162;
    assign _6164 = _4334 < _6163;
    assign _6167 = _6164 ? _2593 : _6165;
    assign _6153 = f_a_rx_op == _3208;
    assign _6155 = _6153 ? _2633 : f_rx_n;
    assign _6151 = f_a_rx_op == _1819;
    assign _6168 = _6151 ? _6167 : _6155;
    assign _6150 = f_a_rx_op == _1818;
    assign _6169 = _6150 ? _6167 : _6168;
    assign _6170 = f_act_en ? _6169 : f_rx_n;
    assign _338 = _6170;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_rx_n <= _2633;
        else
            f_rx_n <= _338;
    end
    assign _3024 = f_rx_n == _2633;
    assign _3025 = ~ _3024;
    assign _3015 = _1228[102:100];
    assign _3014 = _1222[102:100];
    assign _3013 = _1216[102:100];
    assign _3012 = _598[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _3012;
        1:
            f_w_rx_pin = _3013;
        2:
            f_w_rx_pin = _3014;
        default:
            f_w_rx_pin = _3015;
        endcase
    end
    assign _3017 = f_w_rx_pin[0:0];
    assign _3011 = ~ f_entry_now;
    assign f_partial = _3011 & _3017;
    assign _3019 = ~ f_partial;
    assign _3026 = _3019 | _3025;
    assign _3004 = _1228[97:96];
    assign _3003 = _1222[97:96];
    assign _3002 = _1216[97:96];
    assign _3001 = _598[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _3001;
        1:
            f_w_rx_op = _3002;
        2:
            f_w_rx_op = _3003;
        default:
            f_w_rx_op = _3004;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3287 : f_w_rx_op;
    assign _3009 = f_a_rx_op == _3208;
    assign _3010 = f_act_en & _3009;
    assign _3027 = _3010 & _3026;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_eng_push <= _1649;
        else
            f_eng_push <= _3027;
    end
    assign _3036 = f_eng_wait | f_eng_push;
    assign _3033 = _2956 | _2959;
    assign _3034 = ~ _3033;
    assign _3032 = ~ _2924;
    assign _3035 = _3032 & _3034;
    assign _3037 = _3035 & _3036;
    assign _6179 = _3037 ? _6178 : _6176;
    assign _340 = host_rx_commit;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6173 <= _1649;
        else
            _6173 <= f_viol_now;
    end
    assign _341 = _6173;
    assign _6174 = _341 & _340;
    assign _342 = _6174;
    assign _6181 = _342 ? _1649 : _6179;
    assign _343 = _6181;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_eng_wait <= _1649;
        else
            f_eng_wait <= _343;
    end
    assign _6182 = f_eng_wait ? _6113 : f_eng_d;
    assign _6184 = _2963 ? _6183 : _6182;
    assign _6185 = _2924 ? g_byte_0 : _6184;
    assign _344 = _6185;
    assign _345 = _344;
    assign _4894 = { gnd,
                     _345 };
    assign _347 = host_tx_data;
    assign _349 = host_tx_mark;
    assign _4893 = { _349,
                     _347 };
    assign _4895 = _405 ? _4894 : _4893;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4909 <= _741;
        else
            if (_4908)
                _4909 <= _4895;
    end
    assign _6191 = _4892 + _3693;
    assign _6188 = ~ f_tx_empty;
    assign _3521 = ~ _455;
    assign _3522 = _388 & _3521;
    assign _3523 = ~ _3522;
    assign _3524 = _3520 & _3523;
    assign _3514 = ~ _484;
    assign _3515 = _486 & _3514;
    assign _3516 = ~ _3515;
    assign _3517 = _3513 & _3516;
    assign _3525 = _3517 | _3524;
    assign _3475 = f_a_tx_op == _1819;
    assign _3469 = _717[28:27];
    assign _3468 = _678[28:27];
    assign _3470 = _703 ? _3469 : _3468;
    assign _3466 = _1228[95:94];
    assign _3465 = _1222[95:94];
    assign _3464 = _1216[95:94];
    assign _3463 = _598[95:94];
    always @* begin
        case (f_winner)
        0:
            _3467 = _3463;
        1:
            _3467 = _3464;
        2:
            _3467 = _3465;
        default:
            _3467 = _3466;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3470 : _3467;
    assign _3473 = f_a_tx_op == _1818;
    assign _3476 = _3473 | _3475;
    assign _6186 = f_act_en & _3476;
    assign _6187 = _6186 | _3525;
    assign _350 = _6187;
    assign _6189 = _350 & _6188;
    assign _6192 = _6189 ? _6191 : _4892;
    assign _351 = _6192;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _4892 <= _3691;
        else
            _4892 <= _351;
    end
    always @* begin
        case (_4892)
        0:
            _5096 = _4909;
        1:
            _5096 = _4915;
        2:
            _5096 = _4921;
        3:
            _5096 = _4927;
        4:
            _5096 = _4933;
        5:
            _5096 = _4939;
        6:
            _5096 = _4945;
        7:
            _5096 = _4951;
        8:
            _5096 = _4957;
        9:
            _5096 = _4963;
        10:
            _5096 = _4969;
        11:
            _5096 = _4975;
        12:
            _5096 = _4981;
        13:
            _5096 = _4987;
        14:
            _5096 = _4993;
        15:
            _5096 = _4999;
        16:
            _5096 = _5005;
        17:
            _5096 = _5011;
        18:
            _5096 = _5017;
        19:
            _5096 = _5023;
        20:
            _5096 = _5029;
        21:
            _5096 = _5035;
        22:
            _5096 = _5041;
        23:
            _5096 = _5047;
        24:
            _5096 = _5053;
        25:
            _5096 = _5059;
        26:
            _5096 = _5065;
        27:
            _5096 = _5071;
        28:
            _5096 = _5077;
        29:
            _5096 = _5083;
        30:
            _5096 = _5089;
        default:
            _5096 = _5095;
        endcase
    end
    assign _5097 = _5096[7:0];
    assign _5861 = ~ _455;
    assign _5862 = _388 & _5861;
    assign _5863 = _5862 ? _326 : _5097;
    assign _352 = _2680;
    assign _3498 = ~ _352;
    assign _3496 = ~ _455;
    assign _3497 = _388 & _3496;
    assign _3499 = _3497 ? _3498 : f_tx_empty;
    assign _5865 = _3499 ? _1825 : _5863;
    assign _6199 = g_byte[7:1];
    assign _6200 = { _2902,
                     _6199 };
    assign _6197 = g_byte[6:0];
    assign _6198 = { _6197,
                     _2902 };
    assign _6201 = _355 ? _6200 : _6198;
    assign _6202 = _2132 ? _6201 : _6196;
    assign _6203 = _2123 ? _6202 : _6196;
    assign _6204 = _2108 ? _6203 : _6196;
    assign _6205 = _2911 ? _6196 : _6204;
    assign _6193 = g_data_left ? _5866 : g_byte;
    assign _6194 = _2107 ? g_byte : _6193;
    assign _6195 = _2168 ? _6194 : g_byte;
    assign _6196 = _2160 ? _6195 : g_byte;
    assign _6206 = _2099 ? _6205 : _6196;
    assign _353 = _6206;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_byte <= _1827;
        else
            g_byte <= _353;
    end
    assign _5866 = _3494 ? _5865 : g_byte;
    assign _5867 = _5866[0:0];
    assign _5875 = { _5867,
                     _5868,
                     _5869,
                     _5870,
                     _5871,
                     _5872,
                     _5873,
                     _5874 };
    assign _355 = host_lane1_lsb_first;
    assign _5876 = _355 ? _5866 : _5875;
    assign _5877 = _5876[0:0];
    assign _6214 = g_bitpos + _2851;
    assign _6215 = _2132 ? _6214 : _6212;
    assign _6216 = _2123 ? _6215 : _6212;
    assign _6217 = _2108 ? _6216 : _6212;
    assign _6218 = _2911 ? _6212 : _6217;
    assign _6208 = g_bitpos + _2851;
    assign _6209 = g_data_left ? _6208 : g_bitpos;
    assign _6210 = _2107 ? g_bitpos : _6209;
    assign _6211 = _2168 ? _6210 : g_bitpos;
    assign _6212 = _2160 ? _6211 : g_bitpos;
    assign _6219 = _2099 ? _6218 : _6212;
    assign _6221 = _2862 ? _1657 : _6219;
    assign _356 = _6221;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_bitpos <= _1657;
        else
            g_bitpos <= _356;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5885 = _5877;
        1:
            _5885 = _5878;
        2:
            _5885 = _5879;
        3:
            _5885 = _5880;
        4:
            _5885 = _5881;
        5:
            _5885 = _5882;
        6:
            _5885 = _5883;
        default:
            _5885 = _5884;
        endcase
    end
    assign _358 = host_lane1_crc_inv;
    assign _360 = host_lane1_init;
    assign _6274 = g_crc[30:0];
    assign _6276 = { _6274,
                     _1649 };
    assign _6267 = g_crc[31:31];
    assign _6268 = _2902 ^ _6267;
    assign _6270 = _6268 ? _369 : _3281;
    assign _6264 = g_crc[30:0];
    assign _6266 = { _6264,
                     _1649 };
    assign _6271 = _6266 ^ _6270;
    assign _362 = host_lane1_len_pos;
    assign _6260 = g_cnt[5:0];
    assign _6261 = _6260 < _362;
    assign _6262 = ~ _6261;
    assign _6255 = g_cnt[15:6];
    assign _6257 = _6255 == _1661;
    assign _6258 = ~ _6257;
    assign _364 = host_lane1_crc_resid;
    assign _6254 = ~ _364;
    assign _6259 = _6254 | _6258;
    assign _6263 = _6259 | _6262;
    assign _6272 = _6263 ? _6271 : _6253;
    assign _6273 = _2123 ? _6272 : _6253;
    assign _366 = host_lane1_crc_width;
    assign _6231 = g_left - _5359;
    assign _6232 = _5336 ? _6231 : _6229;
    assign _6233 = _2108 ? _6232 : _6229;
    assign _6234 = _2911 ? _6229 : _6233;
    assign _6225 = g_left - _5359;
    assign _6226 = g_data_left ? g_left : _6225;
    assign _6227 = _2107 ? g_left : _6226;
    assign _6228 = _2168 ? _6227 : g_left;
    assign _6229 = _2160 ? _6228 : g_left;
    assign _6235 = _2099 ? _6234 : _6229;
    assign _6236 = _6223 ? _366 : _6235;
    assign _6238 = _2862 ? _697 : _6236;
    assign _367 = _6238;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_left <= _697;
        else
            g_left <= _367;
    end
    assign _2166 = g_left == _697;
    assign _2167 = ~ _2166;
    assign _5334 = ~ g_data_left;
    assign _5333 = _2099 & _2108;
    assign _5335 = _5333 & _5334;
    assign _5336 = _5335 & _2167;
    assign _6277 = _5336 ? _6276 : _6273;
    assign _2108 = ~ _2107;
    assign _6278 = _2108 ? _6277 : _6253;
    assign _6279 = _2911 ? _6253 : _6278;
    assign _369 = host_lane1_poly;
    assign _6245 = g_crc[31:31];
    assign _6246 = _5887 ^ _6245;
    assign _6248 = _6246 ? _369 : _3281;
    assign _6242 = g_crc[30:0];
    assign _6244 = { _6242,
                     _1649 };
    assign _6249 = _6244 ^ _6248;
    assign _6239 = g_crc[30:0];
    assign _6241 = { _6239,
                     _1649 };
    assign _6250 = g_data_left ? _6249 : _6241;
    assign _6251 = _2107 ? g_crc : _6250;
    assign _6252 = _2168 ? _6251 : g_crc;
    assign _6253 = _2160 ? _6252 : g_crc;
    assign _6280 = _2099 ? _6279 : _6253;
    assign _6281 = _2862 ? _360 : _6280;
    assign _6283 = _2860 ? _3281 : _6281;
    assign _370 = _6283;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_crc <= _3281;
        else
            g_crc <= _370;
    end
    assign _5340 = g_crc[31:31];
    assign _5341 = _5340 ^ _358;
    assign _5886 = g_data_left ? _5885 : _5341;
    assign _5887 = _2107 ? _2908 : _5886;
    assign _6284 = _2168 ? _5887 : g_last;
    assign _6285 = _2160 ? _6284 : g_last;
    assign _6287 = _2099 ? _6286 : _6285;
    assign _6289 = _2862 ? _2761 : _6287;
    assign _371 = _6289;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_last <= vdd;
        else
            g_last <= _371;
    end
    assign _2907 = ~ g_last;
    assign _2904 = _378 == _1818;
    assign _2908 = _2904 ? _2907 : gnd;
    assign _6291 = _396 == _1818;
    assign _6292 = _6291 ? _1921 : g_prev;
    assign _6293 = _2099 ? _6292 : g_prev;
    assign _6295 = _2862 ? _2761 : _6293;
    assign _372 = _6295;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_prev <= vdd;
        else
            g_prev <= _372;
    end
    assign _2901 = _1921 == g_prev;
    assign _6296 = _2015 ? _1921 : _2897;
    assign _6297 = _2099 ? _2897 : _6296;
    assign _373 = _6297;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2897 <= _1649;
        else
            _2897 <= _373;
    end
    assign _2893 = ~ _2015;
    assign _6299 = _2015 ? _2761 : _2891;
    assign _6301 = _2099 ? _1649 : _6299;
    assign _6303 = _2862 ? _1649 : _6301;
    assign _374 = _6303;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2891 <= _1649;
        else
            _2891 <= _374;
    end
    assign _2887 = ~ _1909;
    assign _2888 = _1932 & _2887;
    assign _2892 = _2888 & _2891;
    assign _2894 = _2892 & _2893;
    assign _2898 = _2894 ? _2897 : _1921;
    assign _2886 = _396 == _1818;
    assign _2902 = _2886 ? _2901 : _2898;
    assign _2909 = _2902 == _2908;
    assign _2910 = ~ _2909;
    assign _2911 = _2107 & _2910;
    assign _6314 = _2911 ? _6309 : _6313;
    assign _6305 = g_cnt + _6956;
    assign _6306 = g_data_left ? _6305 : g_cnt;
    assign _6307 = _2107 ? g_cnt : _6306;
    assign _6308 = _2168 ? _6307 : g_cnt;
    assign _6309 = _2160 ? _6308 : g_cnt;
    assign _6315 = _2099 ? _6314 : _6309;
    assign _6317 = _2862 ? _1775 : _6315;
    assign _375 = _6317;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_cnt <= _1775;
        else
            g_cnt <= _375;
    end
    assign g_data_left = g_cnt < _2121;
    assign _2161 = _2107 | g_data_left;
    assign _2168 = _2161 | _2167;
    assign _6334 = _2168 ? _6333 : g_run;
    assign _6335 = _2160 ? _6334 : g_run;
    assign _6353 = _2099 ? _6352 : _6335;
    assign _6355 = _2862 ? _1657 : _6353;
    assign _376 = _6355;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_run <= _1657;
        else
            g_run <= _376;
    end
    assign _2106 = g_run == _278;
    assign _378 = host_lane1_stuff;
    assign _2101 = _378 == _3287;
    assign _2102 = ~ _2101;
    assign _2107 = _2102 & _2106;
    assign _3490 = ~ _2107;
    assign _3491 = _3490 & g_data_left;
    assign _3494 = _3491 & _3493;
    assign _2095 = f_strobes[7:7];
    assign _2094 = f_strobes[6:6];
    assign _2093 = f_strobes[5:5];
    assign _2092 = f_strobes[4:4];
    assign _2091 = f_strobes[3:3];
    assign _2090 = f_strobes[2:2];
    assign _2089 = f_strobes[1:1];
    assign _2088 = f_strobes[0:0];
    assign _380 = host_lane1_samp_dly;
    always @* begin
        case (_380)
        0:
            f_samp1 = _2088;
        1:
            f_samp1 = _2089;
        2:
            f_samp1 = _2090;
        3:
            f_samp1 = _2091;
        4:
            f_samp1 = _2092;
        5:
            f_samp1 = _2093;
        6:
            f_samp1 = _2094;
        default:
            f_samp1 = _2095;
        endcase
    end
    assign _2082 = ~ _2076;
    assign _2083 = _2079 & _2082;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2079 <= _1649;
        else
            _2079 <= _2076;
    end
    assign _2080 = ~ _2079;
    assign _2072 = _550[7:7];
    assign _2071 = _550[6:6];
    assign _2070 = _550[5:5];
    assign _2069 = _550[4:4];
    assign _2068 = _550[3:3];
    assign _2067 = _550[2:2];
    assign _2066 = _550[1:1];
    assign _2065 = _550[0:0];
    assign _382 = host_lane1_clk_pin;
    always @* begin
        case (_382)
        0:
            _2073 = _2065;
        1:
            _2073 = _2066;
        2:
            _2073 = _2067;
        3:
            _2073 = _2068;
        4:
            _2073 = _2069;
        5:
            _2073 = _2070;
        6:
            _2073 = _2071;
        default:
            _2073 = _2072;
        endcase
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2076 <= _1649;
        else
            _2076 <= _2073;
    end
    assign _2081 = _2076 & _2080;
    assign _384 = host_lane1_clk_edge;
    assign _2084 = _384 ? _2083 : _2081;
    assign _2097 = _1908 ? f_samp1 : _2084;
    assign _2156 = g_ph == _1775;
    assign _2040 = _2015 & _2039;
    assign _2041 = _2040 & g_hoff;
    assign _2153 = ~ _2041;
    assign _2152 = ~ _2035;
    assign _2154 = _2152 & _2153;
    assign _2157 = _2154 & _2156;
    assign _2158 = _1935 ? vdd : _2157;
    assign _2159 = _1909 ? _2097 : _2158;
    assign _2150 = ~ _455;
    assign _2149 = _1906 | _2148;
    assign _2151 = _2149 & _2150;
    assign _2160 = _2151 & _2159;
    assign _3518 = _2160 & _3494;
    assign _3520 = _3518 & _3519;
    assign _6356 = ~ _455;
    assign _6357 = _388 & _6356;
    assign _6358 = _6357 & _3520;
    assign _6362 = _6358 ? _1649 : _6360;
    assign _6040 = f_lane_cmd == _3573;
    assign _6364 = _6040 ? _1649 : _6362;
    assign _6053 = f_lane_cmd == _2821;
    assign _6051 = f_lane_cmd == _3572;
    assign _6054 = _6051 | _6053;
    assign _6055 = _6054 | _518;
    assign _6366 = _6055 ? _1649 : _6364;
    assign _385 = _6366;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2680 <= _1649;
        else
            _2680 <= _385;
    end
    assign _6368 = _2680 | _6367;
    assign _386 = _6368;
    assign _2145 = ~ _455;
    assign _388 = host_pkt1_en;
    assign _2146 = _388 & _2145;
    assign _2147 = _1930 & _2146;
    assign _2148 = _2147 & _386;
    assign _5915 = _1930 & _1928;
    assign _5914 = _1906 | _1134;
    assign _5916 = _5914 | _5915;
    assign _5917 = _5916 | _2148;
    assign _5919 = _5917 & _5918;
    assign _6379 = _5919 ? _6378 : g_ph;
    assign _6381 = _2862 ? _1775 : _6379;
    assign _389 = _6381;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_ph <= _1775;
        else
            g_ph <= _389;
    end
    assign _2036 = g_ph < _2021;
    assign _1966 = _1958[7:7];
    assign _1965 = _1958[6:6];
    assign _1964 = _1958[5:5];
    assign _1963 = _1958[4:4];
    assign _1962 = _1958[3:3];
    assign _1961 = _1958[2:2];
    assign _1960 = _1958[1:1];
    assign _1959 = _1958[0:0];
    always @* begin
        case (_394)
        0:
            _1967 = _1959;
        1:
            _1967 = _1960;
        2:
            _1967 = _1961;
        3:
            _1967 = _1962;
        4:
            _1967 = _1963;
        5:
            _1967 = _1964;
        6:
            _1967 = _1965;
        default:
            _1967 = _1966;
        endcase
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1970 <= _1649;
        else
            _1970 <= _1967;
    end
    assign _1971 = _1970 == _1921;
    assign _1990 = ~ g_hoff;
    assign _1991 = _1990 & _1971;
    assign _2039 = _1991 ? _2038 : _2036;
    assign _2030 = _1995[17:0];
    assign _2028 = _1995[18:18];
    assign _2029 = ~ _2028;
    assign _2031 = { _2029,
                     _2030 };
    assign _2026 = _2023[17:0];
    assign _2017 = _392[15:1];
    assign _2018 = { _1649,
                     _2017 };
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2021 <= _1775;
        else
            _2021 <= _2018;
    end
    assign _2023 = { gnd,
                     _2021,
                     _1818 };
    assign _2024 = _2023[18:18];
    assign _2025 = ~ _2024;
    assign _2027 = { _2025,
                     _2026 };
    assign _2032 = _2027 < _2031;
    assign _6382 = _2032 | _2039;
    assign _6383 = _2015 & _6382;
    assign _6388 = _6383 ? _6387 : _6386;
    assign _6390 = _2862 ? _1649 : _6388;
    assign _390 = _6390;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_hoff <= _1649;
        else
            g_hoff <= _390;
    end
    assign _1973 = g_hoff & _1972;
    assign _1989 = _1973 ? _1988 : _1987;
    assign _1995 = { _1989,
                     _1994,
                     vdd };
    assign _1996 = _1995[18:18];
    assign _1997 = ~ _1996;
    assign _1999 = { _1997,
                     _1998 };
    assign _1951 = _1948[17:0];
    assign _1944 = { _1657,
                     _392 };
    assign _392 = host_lane1_div_int;
    assign _1940 = _392[15:1];
    assign _1942 = { _3287,
                     _1940,
                     _3287 };
    assign _1945 = _1942 - _1944;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1948 <= _2340;
        else
            _1948 <= _1945;
    end
    assign _1949 = _1948[18:18];
    assign _1950 = ~ _1949;
    assign _1952 = { _1950,
                     _1951 };
    assign _2000 = _1952 < _1999;
    assign _2014 = _2000 & _2013;
    assign _1134 = g_mode == _3208;
    assign _1937 = _1906 | _1134;
    assign _1936 = _1928 & _1932;
    assign _1938 = _1936 & _1937;
    assign _2015 = _1938 & _2014;
    assign _2033 = _2015 & _2032;
    assign _2035 = _2033 & _2034;
    assign _2061 = _2035 ? _2060 : _2059;
    assign _1932 = _396 == _1819;
    assign _1933 = ~ _1932;
    assign _1930 = g_mode == _1818;
    assign _1934 = _1930 | _1933;
    assign _1927 = ~ _1909;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1924 <= _1649;
        else
            _1924 <= _1921;
    end
    assign _1917 = _550[7:7];
    assign _1916 = _550[6:6];
    assign _1915 = _550[5:5];
    assign _1914 = _550[4:4];
    assign _1913 = _550[3:3];
    assign _1912 = _550[2:2];
    assign _1911 = _550[1:1];
    assign _1910 = _550[0:0];
    assign _394 = host_lane1_data_pin;
    always @* begin
        case (_394)
        0:
            _1918 = _1910;
        1:
            _1918 = _1911;
        2:
            _1918 = _1912;
        3:
            _1918 = _1913;
        4:
            _1918 = _1914;
        5:
            _1918 = _1915;
        6:
            _1918 = _1916;
        default:
            _1918 = _1917;
        endcase
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1921 <= _1649;
        else
            _1921 <= _1918;
    end
    assign _1925 = _1921 ^ _1924;
    assign _1926 = _455 & _1925;
    assign _1928 = _1926 & _1927;
    assign _1935 = _1928 & _1934;
    assign _2064 = _1935 ? _2063 : _2061;
    assign _1908 = _455 & _453;
    assign _1909 = _398 | _1908;
    assign _2098 = _1909 ? _2097 : _2064;
    assign _396 = host_lane1_code;
    assign _2869 = _396 == _1819;
    assign _2870 = ~ _2869;
    assign _398 = host_lane1_clk_pin_en;
    assign _2866 = ~ _398;
    assign _400 = host_lane1_readback;
    assign _2863 = ~ _455;
    assign _2864 = _1906 & _2863;
    assign _2865 = _2864 & _400;
    assign _2867 = _2865 & _2866;
    assign _2871 = _2867 & _2870;
    assign _2872 = _2871 & _2098;
    assign _2877 = _2872 & _2876;
    assign _6400 = _2877 ? _3287 : _6398;
    assign _6452 = _2099 ? _6451 : _6400;
    assign _2143 = f_lane_cmd == _3572;
    assign _6454 = _2143 ? _3287 : _6452;
    assign _6223 = f_lane_cmd == _3571;
    assign _6461 = _6223 ? _6460 : _6454;
    assign _2862 = f_lane_cmd == _3573;
    assign _6468 = _2862 ? _6467 : _6461;
    assign _2859 = f_lane_cmd == _2821;
    assign _2860 = _2859 | _518;
    assign _6470 = _2860 ? _3287 : _6468;
    assign _401 = _6470;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_mode <= _3287;
        else
            g_mode <= _401;
    end
    assign _1906 = g_mode == _1819;
    assign _1907 = _1906 & _455;
    assign _2099 = _1907 & _2098;
    assign _2109 = _2099 & _2108;
    assign _2123 = _2109 & g_data_left;
    assign _2132 = _2123 & _2131;
    assign g_rx_push = _2132 & _2137;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_push_r <= _1649;
        else
            g_push_r <= g_rx_push;
    end
    assign _2186 = g_push_r | _2185;
    assign _2959 = _2186 & _2958;
    assign _6100 = ~ _2956;
    assign _6101 = _6100 & _2959;
    assign _6472 = _6101 ? _2761 : _2956;
    assign _6475 = _2963 ? _6474 : _6472;
    assign _402 = _6475;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2956 <= _1649;
        else
            _2956 <= _402;
    end
    assign _2962 = _2956 | _2959;
    assign _2961 = ~ _2924;
    assign _2963 = _2961 & _2962;
    assign _2922 = _486 & _484;
    assign _2923 = ~ _2922;
    assign _2511 = ~ g_rx_push_0;
    assign _2505 = g_bitpos_0 + _2851;
    assign _2500 = ~ _2437;
    assign g_tx_bit_0 = _2490 & _2498;
    assign _2501 = g_tx_bit_0 & _2500;
    assign _2502 = _2501 & g_data_left_0;
    assign _2503 = _2462 | _2502;
    assign _2506 = _2503 ? _2505 : g_bitpos_0;
    assign _2508 = _2506 == _1657;
    assign _2509 = ~ _2508;
    assign _2474 = _2473 & _484;
    assign _2510 = _2474 & _2509;
    assign _2512 = _2510 & _2511;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2515 <= _1649;
        else
            _2515 <= _2512;
    end
    assign _2467 = g_bitpos_0 == _3571;
    assign g_rx_push_0 = _2462 & _2467;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_push_r_0 <= _1649;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2516 = g_push_r_0 | _2515;
    assign _2924 = _2516 & _2923;
    assign _5569 = _2924 | _2963;
    assign _404 = host_rx_to_tx;
    assign _5570 = _404 & _5569;
    assign _405 = _5570;
    assign _4900 = _405 | _4899;
    assign _4902 = _4900 & _4901;
    assign _6476 = _4902 ^ _6189;
    assign _6482 = _6476 ? _6481 : _406;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6485 <= _697;
        else
            _6485 <= _6482;
    end
    assign _406 = _6485;
    assign f_tx_empty = _406 == _697;
    assign _3485 = ~ _484;
    assign _3486 = _486 & _3485;
    assign _3488 = _3486 ? _3487 : f_tx_empty;
    assign _5816 = _3488 ? _1825 : _5814;
    assign _6492 = g_byte_0[7:1];
    assign _6493 = { _2841,
                     _6492 };
    assign _6490 = g_byte_0[6:0];
    assign _6491 = { _6490,
                     _2841 };
    assign _6494 = _409 ? _6493 : _6491;
    assign _6495 = _2462 ? _6494 : _6489;
    assign _6496 = _2453 ? _6495 : _6489;
    assign _6497 = _2438 ? _6496 : _6489;
    assign _6498 = _2850 ? _6489 : _6497;
    assign _6486 = g_data_left_0 ? _5817 : g_byte_0;
    assign _6487 = _2437 ? g_byte_0 : _6486;
    assign _6488 = _2498 ? _6487 : g_byte_0;
    assign _6489 = _2490 ? _6488 : g_byte_0;
    assign _6499 = _2429 ? _6498 : _6489;
    assign _407 = _6499;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_byte_0 <= _1827;
        else
            g_byte_0 <= _407;
    end
    assign _3482 = g_bitpos_0 == _1657;
    assign _3479 = ~ _2437;
    assign _3480 = _3479 & g_data_left_0;
    assign _3483 = _3480 & _3482;
    assign _5817 = _3483 ? _5816 : g_byte_0;
    assign _5818 = _5817[0:0];
    assign _5826 = { _5818,
                     _5819,
                     _5820,
                     _5821,
                     _5822,
                     _5823,
                     _5824,
                     _5825 };
    assign _409 = host_lane0_lsb_first;
    assign _5827 = _409 ? _5817 : _5826;
    assign _5828 = _5827[0:0];
    assign _6507 = g_bitpos_0 + _2851;
    assign _2458 = g_cnt_0[5:0];
    assign _2459 = _2458 < _428;
    assign _2460 = ~ _2459;
    assign _2454 = g_cnt_0[15:6];
    assign _2456 = _2454 == _1661;
    assign _2457 = ~ _2456;
    assign _2461 = _2457 | _2460;
    assign _2462 = _2453 & _2461;
    assign _6508 = _2462 ? _6507 : _6505;
    assign _6509 = _2453 ? _6508 : _6505;
    assign _6510 = _2438 ? _6509 : _6505;
    assign _6511 = _2850 ? _6505 : _6510;
    assign _6501 = g_bitpos_0 + _2851;
    assign _6502 = g_data_left_0 ? _6501 : g_bitpos_0;
    assign _6503 = _2437 ? g_bitpos_0 : _6502;
    assign _6504 = _2498 ? _6503 : g_bitpos_0;
    assign _6505 = _2490 ? _6504 : g_bitpos_0;
    assign _6512 = _2429 ? _6511 : _6505;
    assign _6514 = _2801 ? _1657 : _6512;
    assign _410 = _6514;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_bitpos_0 <= _1657;
        else
            g_bitpos_0 <= _410;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5836 = _5828;
        1:
            _5836 = _5829;
        2:
            _5836 = _5830;
        3:
            _5836 = _5831;
        4:
            _5836 = _5832;
        5:
            _5836 = _5833;
        6:
            _5836 = _5834;
        default:
            _5836 = _5835;
        endcase
    end
    assign _412 = host_lane0_crc_inv;
    assign _414 = host_lane0_init;
    assign _6567 = g_crc_0[30:0];
    assign _6569 = { _6567,
                     _1649 };
    assign _6560 = g_crc_0[31:31];
    assign _6561 = _2841 ^ _6560;
    assign _6563 = _6561 ? _419 : _3281;
    assign _6557 = g_crc_0[30:0];
    assign _6559 = { _6557,
                     _1649 };
    assign _6564 = _6559 ^ _6563;
    assign _6553 = g_cnt_0[5:0];
    assign _6554 = _6553 < _430;
    assign _6555 = ~ _6554;
    assign _6548 = g_cnt_0[15:6];
    assign _6550 = _6548 == _1661;
    assign _6551 = ~ _6550;
    assign _6547 = ~ _432;
    assign _6552 = _6547 | _6551;
    assign _6556 = _6552 | _6555;
    assign _6565 = _6556 ? _6564 : _6546;
    assign _6566 = _2453 ? _6565 : _6546;
    assign _416 = host_lane0_crc_width;
    assign _6524 = g_left_0 - _5359;
    assign _6525 = _5412 ? _6524 : _6522;
    assign _6526 = _2438 ? _6525 : _6522;
    assign _6527 = _2850 ? _6522 : _6526;
    assign _6518 = g_left_0 - _5359;
    assign _6519 = g_data_left_0 ? g_left_0 : _6518;
    assign _6520 = _2437 ? g_left_0 : _6519;
    assign _6521 = _2498 ? _6520 : g_left_0;
    assign _6522 = _2490 ? _6521 : g_left_0;
    assign _6528 = _2429 ? _6527 : _6522;
    assign _6529 = _6516 ? _416 : _6528;
    assign _6531 = _2801 ? _697 : _6529;
    assign _417 = _6531;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_left_0 <= _697;
        else
            g_left_0 <= _417;
    end
    assign _2496 = g_left_0 == _697;
    assign _2497 = ~ _2496;
    assign _5410 = ~ g_data_left_0;
    assign _5409 = _2429 & _2438;
    assign _5411 = _5409 & _5410;
    assign _5412 = _5411 & _2497;
    assign _6570 = _5412 ? _6569 : _6566;
    assign _6571 = _2438 ? _6570 : _6546;
    assign _6572 = _2850 ? _6546 : _6571;
    assign _419 = host_lane0_poly;
    assign _6538 = g_crc_0[31:31];
    assign _6539 = _5838 ^ _6538;
    assign _6541 = _6539 ? _419 : _3281;
    assign _6535 = g_crc_0[30:0];
    assign _6537 = { _6535,
                     _1649 };
    assign _6542 = _6537 ^ _6541;
    assign _6532 = g_crc_0[30:0];
    assign _6534 = { _6532,
                     _1649 };
    assign _6543 = g_data_left_0 ? _6542 : _6534;
    assign _6544 = _2437 ? g_crc_0 : _6543;
    assign _6545 = _2498 ? _6544 : g_crc_0;
    assign _6546 = _2490 ? _6545 : g_crc_0;
    assign _6573 = _2429 ? _6572 : _6546;
    assign _6574 = _2801 ? _414 : _6573;
    assign _6576 = _2799 ? _3281 : _6574;
    assign _420 = _6576;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_crc_0 <= _3281;
        else
            g_crc_0 <= _420;
    end
    assign _5416 = g_crc_0[31:31];
    assign _5417 = _5416 ^ _412;
    assign _6592 = _6591 ? _6589 : g_lim_0;
    assign _6593 = g_len_cap_0 ? _6592 : g_lim_0;
    assign _421 = _6593;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_lim_0 <= _1827;
        else
            g_lim_0 <= _421;
    end
    assign _2450 = { _1827,
                     g_lim_0 };
    assign _423 = host_lane0_frame_bits;
    assign _5390 = g_sr_0[14:0];
    assign _5391 = { _5390,
                     _2841 };
    assign _6594 = _2438 ? _5391 : g_sr_0;
    assign _6595 = _2850 ? g_sr_0 : _6594;
    assign _6596 = _2429 ? _6595 : g_sr_0;
    assign _6598 = _2801 ? _1775 : _6596;
    assign _424 = _6598;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_sr_0 <= _1775;
        else
            g_sr_0 <= _424;
    end
    assign _6584 = g_sr_0[3:0];
    assign _426 = host_lane0_len_max;
    assign _6585 = _426 < _6584;
    assign _6586 = _6585 ? _426 : _6584;
    assign _6588 = { _1649,
                     _6586,
                     _1657 };
    assign _428 = host_lane0_skip;
    assign _6582 = { _3287,
                     _428 };
    assign _6589 = _6582 + _6588;
    assign _6590 = { _1827,
                     _6589 };
    assign _6591 = _6590 < _423;
    assign _6619 = _6591 ? _2761 : g_len_known_0;
    assign _430 = host_lane0_len_pos;
    assign _6605 = g_cnt_0[5:0];
    assign _6606 = _6605 == _430;
    assign _6601 = g_cnt_0[15:6];
    assign _6603 = _6601 == _1661;
    assign _432 = host_lane0_crc_resid;
    assign _6599 = ~ _432;
    assign _434 = host_lane0_len_en;
    assign _6600 = _434 & _6599;
    assign _6604 = _6600 & _6603;
    assign _6607 = _6604 & _6606;
    assign _6609 = _6607 ? _2761 : g_len_cap_0;
    assign _6610 = _2453 ? _6609 : g_len_cap_0;
    assign _6611 = _2438 ? _6610 : g_len_cap_0;
    assign _6612 = _2850 ? g_len_cap_0 : _6611;
    assign _6613 = _2429 ? _6612 : g_len_cap_0;
    assign _6615 = g_len_cap_0 ? _1649 : _6613;
    assign _6617 = _2801 ? _1649 : _6615;
    assign _435 = _6617;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_len_cap_0 <= _1649;
        else
            g_len_cap_0 <= _435;
    end
    assign _6620 = g_len_cap_0 ? _6619 : g_len_known_0;
    assign _6622 = _2801 ? _1649 : _6620;
    assign _436 = _6622;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_len_known_0 <= _1649;
        else
            g_len_known_0 <= _436;
    end
    assign _2451 = g_len_known_0 ? _2450 : _423;
    assign _6650 = g_cnt_0 + _6956;
    assign _2439 = _2429 & _2438;
    assign _2453 = _2439 & g_data_left_0;
    assign _6651 = _2453 ? _6650 : _6648;
    assign _2438 = ~ _2437;
    assign _6652 = _2438 ? _6651 : _6648;
    assign _6625 = _2850 ? _6624 : _2841;
    assign _6623 = _2498 ? _5838 : g_last_0;
    assign _6624 = _2490 ? _6623 : g_last_0;
    assign _6626 = _2429 ? _6625 : _6624;
    assign _6628 = _2801 ? _2761 : _6626;
    assign _437 = _6628;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_last_0 <= vdd;
        else
            g_last_0 <= _437;
    end
    assign _2846 = ~ g_last_0;
    assign _2843 = _444 == _1818;
    assign _2847 = _2843 ? _2846 : gnd;
    assign _6630 = _473 == _1818;
    assign _6631 = _6630 ? _2257 : g_prev_0;
    assign _6632 = _2429 ? _6631 : g_prev_0;
    assign _6634 = _2801 ? _2761 : _6632;
    assign _438 = _6634;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _438;
    end
    assign _2840 = _2257 == g_prev_0;
    assign _6635 = _2348 ? _2257 : _2836;
    assign _6636 = _2429 ? _2836 : _6635;
    assign _439 = _6636;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2836 <= _1649;
        else
            _2836 <= _439;
    end
    assign _2832 = ~ _2348;
    assign _6638 = _2348 ? _2761 : _2830;
    assign _6640 = _2429 ? _1649 : _6638;
    assign _6642 = _2801 ? _1649 : _6640;
    assign _440 = _6642;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2830 <= _1649;
        else
            _2830 <= _440;
    end
    assign _2826 = ~ _2245;
    assign _2827 = _2268 & _2826;
    assign _2831 = _2827 & _2830;
    assign _2833 = _2831 & _2832;
    assign _2837 = _2833 ? _2836 : _2257;
    assign _2825 = _473 == _1818;
    assign _2841 = _2825 ? _2840 : _2837;
    assign _2848 = _2841 == _2847;
    assign _2849 = ~ _2848;
    assign _2850 = _2437 & _2849;
    assign _6653 = _2850 ? _6648 : _6652;
    assign _6644 = g_cnt_0 + _6956;
    assign _6645 = g_data_left_0 ? _6644 : g_cnt_0;
    assign _6646 = _2437 ? g_cnt_0 : _6645;
    assign _6647 = _2498 ? _6646 : g_cnt_0;
    assign _6648 = _2490 ? _6647 : g_cnt_0;
    assign _6654 = _2429 ? _6653 : _6648;
    assign _6656 = _2801 ? _1775 : _6654;
    assign _441 = _6656;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_cnt_0 <= _1775;
        else
            g_cnt_0 <= _441;
    end
    assign g_data_left_0 = g_cnt_0 < _2451;
    assign _5837 = g_data_left_0 ? _5836 : _5417;
    assign _5838 = _2437 ? _2847 : _5837;
    assign _6662 = _5838 == g_last_0;
    assign _6660 = g_run_0 == _1657;
    assign _6661 = ~ _6660;
    assign _6663 = _6661 & _6662;
    assign _6667 = _6663 ? _6666 : _2851;
    assign _6658 = _444 == _1819;
    assign _6672 = _6658 ? _6671 : _6667;
    assign _6673 = _2498 ? _6672 : g_run_0;
    assign _6674 = _2490 ? _6673 : g_run_0;
    assign _6692 = _2429 ? _6691 : _6674;
    assign _6694 = _2801 ? _1657 : _6692;
    assign _442 = _6694;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_run_0 <= _1657;
        else
            g_run_0 <= _442;
    end
    assign _2436 = g_run_0 == _264;
    assign _444 = host_lane0_stuff;
    assign _2431 = _444 == _3287;
    assign _2432 = ~ _2431;
    assign _2437 = _2432 & _2436;
    assign _2491 = _2437 | g_data_left_0;
    assign _2498 = _2491 | _2497;
    assign _6708 = _2498 ? _6707 : _2761;
    assign _6709 = _2490 ? _6708 : f_lane0_out;
    assign _6701 = ~ _2489;
    assign _6698 = _473 == _1819;
    assign _6695 = ~ _484;
    assign _6696 = _2242 & _6695;
    assign _6699 = _6696 & _6698;
    assign _6700 = _6699 & _2428;
    assign _6702 = _6700 & _6701;
    assign _6710 = _6702 ? _5811 : _6709;
    assign _6712 = _2816 ? _2761 : _6710;
    assign _6714 = _2473 ? _2761 : _6712;
    assign _6716 = _2801 ? _2761 : _6714;
    assign _6718 = _2799 ? _2761 : _6716;
    assign _445 = _6718;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _445;
    end
    assign _2814 = _2257 == f_lane0_out;
    assign _2815 = ~ _2814;
    assign _2808 = _473 == _1819;
    assign _2809 = ~ _2808;
    assign _2805 = ~ _479;
    assign _447 = host_lane0_readback;
    assign _2802 = ~ _484;
    assign _2803 = _2242 & _2802;
    assign _2804 = _2803 & _447;
    assign _2806 = _2804 & _2805;
    assign _2810 = _2806 & _2809;
    assign _2811 = _2810 & _2428;
    assign _2816 = _2811 & _2815;
    assign _4578 = _2816 | _2473;
    assign _4579 = _4578 | _2801;
    assign _4580 = _4579 | _2799;
    assign _6721 = _4580 ? _1649 : _6719;
    assign _448 = _6721;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_ck_slot_0 <= _1649;
        else
            g_ck_slot_0 <= _448;
    end
    assign _4583 = ~ _479;
    assign _450 = host_lane0_ck_en;
    assign _4581 = ~ _484;
    assign _4582 = _4581 & _450;
    assign _4584 = _4582 & _4583;
    assign _4586 = _4584 & _2242;
    assign _4590 = _4586 & g_ck_slot_0;
    assign _4591 = _4590 & _2428;
    assign f_strobe0 = _4591 & _4592;
    assign _6722 = f_strobe0 | f_strobe1;
    assign _451 = _6722;
    assign _6736 = f_strobes[6:0];
    assign _6737 = { _6736,
                     _451 };
    assign _453 = host_lane1_samp_lane;
    assign _455 = host_lane1_dir;
    assign _6731 = f_lane_cmd == _3573;
    assign _6732 = _6731 & _455;
    assign _6733 = _6732 & _453;
    assign _6727 = f_lane_cmd == _2851;
    assign _6728 = _6727 & _484;
    assign _6729 = _6728 & _477;
    assign _6734 = _6729 | _6733;
    assign _6724 = f_lane_cmd == _2821;
    assign _6725 = _6724 | _518;
    assign _6735 = _6725 | _6734;
    assign _456 = _6735;
    assign _6739 = _456 ? _1827 : _6737;
    assign _457 = _6739;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_strobes <= _1827;
        else
            f_strobes <= _457;
    end
    assign _2418 = f_strobes[0:0];
    assign _459 = host_lane0_samp_dly;
    always @* begin
        case (_459)
        0:
            f_samp0 = _2418;
        1:
            f_samp0 = _2419;
        2:
            f_samp0 = _2420;
        3:
            f_samp0 = _2421;
        4:
            f_samp0 = _2422;
        5:
            f_samp0 = _2423;
        6:
            f_samp0 = _2424;
        default:
            f_samp0 = _2425;
        endcase
    end
    assign _2415 = ~ _2409;
    assign _2416 = _2412 & _2415;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2412 <= _1649;
        else
            _2412 <= _2409;
    end
    assign _2413 = ~ _2412;
    assign _2405 = _550[7:7];
    assign _2404 = _550[6:6];
    assign _2403 = _550[5:5];
    assign _2402 = _550[4:4];
    assign _2401 = _550[3:3];
    assign _2400 = _550[2:2];
    assign _2399 = _550[1:1];
    assign _2398 = _550[0:0];
    assign _461 = host_lane0_clk_pin;
    always @* begin
        case (_461)
        0:
            _2406 = _2398;
        1:
            _2406 = _2399;
        2:
            _2406 = _2400;
        3:
            _2406 = _2401;
        4:
            _2406 = _2402;
        5:
            _2406 = _2403;
        6:
            _2406 = _2404;
        default:
            _2406 = _2405;
        endcase
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2409 <= _1649;
        else
            _2409 <= _2406;
    end
    assign _2414 = _2409 & _2413;
    assign _463 = host_lane0_clk_edge;
    assign _2417 = _463 ? _2416 : _2414;
    assign _2427 = _2244 ? f_samp0 : _2417;
    assign _2486 = g_ph_0 == _1775;
    assign _2373 = _2348 & _2372;
    assign _2374 = _2373 & g_hoff_0;
    assign _2483 = ~ _2374;
    assign _2482 = ~ _2368;
    assign _2484 = _2482 & _2483;
    assign _2487 = _2484 & _2486;
    assign _2488 = _2271 ? vdd : _2487;
    assign _2489 = _2245 ? _2427 : _2488;
    assign _2480 = ~ _484;
    assign _2479 = _2242 | _2478;
    assign _2481 = _2479 & _2480;
    assign _2490 = _2481 & _2489;
    assign _3511 = _2490 & _3483;
    assign _3513 = _3511 & _3512;
    assign _6740 = ~ _484;
    assign _6741 = _486 & _6740;
    assign _6742 = _6741 & _3513;
    assign _6746 = _6742 ? _1649 : _6744;
    assign _6748 = _5848 ? _1649 : _6746;
    assign _6750 = _5846 ? _1649 : _6748;
    assign _464 = _6750;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2654 <= _1649;
        else
            _2654 <= _464;
    end
    assign _6752 = _2654 | _6751;
    assign _465 = _6752;
    assign _2475 = ~ _484;
    assign _2476 = _486 & _2475;
    assign _2477 = _2266 & _2476;
    assign _2478 = _2477 & _465;
    assign _5760 = _2266 & _2264;
    assign _5759 = _2242 | _1120;
    assign _5761 = _5759 | _5760;
    assign _5762 = _5761 | _2478;
    assign _5764 = _5762 & _5763;
    assign _6763 = _5764 ? _6762 : g_ph_0;
    assign _6765 = _2801 ? _1775 : _6763;
    assign _466 = _6765;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_ph_0 <= _1775;
        else
            g_ph_0 <= _466;
    end
    assign _2369 = g_ph_0 < _2354;
    assign _2299 = _1958[7:7];
    assign _2298 = _1958[6:6];
    assign _2297 = _1958[5:5];
    assign _2296 = _1958[4:4];
    assign _2295 = _1958[3:3];
    assign _2294 = _1958[2:2];
    assign _2293 = _1958[1:1];
    assign _468 = pins_hn;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _1958 <= _1827;
        else
            _1958 <= _468;
    end
    assign _2292 = _1958[0:0];
    always @* begin
        case (_475)
        0:
            _2300 = _2292;
        1:
            _2300 = _2293;
        2:
            _2300 = _2294;
        3:
            _2300 = _2295;
        4:
            _2300 = _2296;
        5:
            _2300 = _2297;
        6:
            _2300 = _2298;
        default:
            _2300 = _2299;
        endcase
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2303 <= _1649;
        else
            _2303 <= _2300;
    end
    assign _2304 = _2303 == _2257;
    assign _2323 = ~ g_hoff_0;
    assign _2324 = _2323 & _2304;
    assign _2372 = _2324 ? _2371 : _2369;
    assign _2363 = _2328[17:0];
    assign _2361 = _2328[18:18];
    assign _2362 = ~ _2361;
    assign _2364 = { _2362,
                     _2363 };
    assign _2359 = _2356[17:0];
    assign _2350 = _471[15:1];
    assign _2351 = { _1649,
                     _2350 };
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2354 <= _1775;
        else
            _2354 <= _2351;
    end
    assign gnd = 1'b0;
    assign _2356 = { gnd,
                     _2354,
                     _1818 };
    assign _2357 = _2356[18:18];
    assign _2358 = ~ _2357;
    assign _2360 = { _2358,
                     _2359 };
    assign _2365 = _2360 < _2364;
    assign _6766 = _2365 | _2372;
    assign _6767 = _2348 & _6766;
    assign _6772 = _6767 ? _6771 : _6770;
    assign _6774 = _2801 ? _1649 : _6772;
    assign _469 = _6774;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_hoff_0 <= _1649;
        else
            g_hoff_0 <= _469;
    end
    assign _2306 = g_hoff_0 & _2305;
    assign _2322 = _2306 ? _2321 : _2320;
    assign _2328 = { _2322,
                     _2327,
                     vdd };
    assign _2329 = _2328[18:18];
    assign _2330 = ~ _2329;
    assign _2332 = { _2330,
                     _2331 };
    assign _2287 = _2284[17:0];
    assign _2280 = { _1657,
                     _471 };
    assign _471 = host_lane0_div_int;
    assign _2276 = _471[15:1];
    assign _2278 = { _3287,
                     _2276,
                     _3287 };
    assign _2281 = _2278 - _2280;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2284 <= _2340;
        else
            _2284 <= _2281;
    end
    assign _2285 = _2284[18:18];
    assign _2286 = ~ _2285;
    assign _2288 = { _2286,
                     _2287 };
    assign _2333 = _2288 < _2332;
    assign _2347 = _2333 & _2346;
    assign _1120 = g_mode_0 == _3208;
    assign _2273 = _2242 | _1120;
    assign _2272 = _2264 & _2268;
    assign _2274 = _2272 & _2273;
    assign _2348 = _2274 & _2347;
    assign _2366 = _2348 & _2365;
    assign _2368 = _2366 & _2367;
    assign _2394 = _2368 ? _2393 : _2392;
    assign _473 = host_lane0_code;
    assign _2268 = _473 == _1819;
    assign _2269 = ~ _2268;
    assign _2270 = _2266 | _2269;
    assign _2263 = ~ _2245;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2260 <= _1649;
        else
            _2260 <= _2257;
    end
    assign _2253 = _550[7:7];
    assign _2252 = _550[6:6];
    assign _2251 = _550[5:5];
    assign _2250 = _550[4:4];
    assign _2249 = _550[3:3];
    assign _2248 = _550[2:2];
    assign _2247 = _550[1:1];
    assign _2246 = _550[0:0];
    assign _475 = host_lane0_data_pin;
    always @* begin
        case (_475)
        0:
            _2254 = _2246;
        1:
            _2254 = _2247;
        2:
            _2254 = _2248;
        3:
            _2254 = _2249;
        4:
            _2254 = _2250;
        5:
            _2254 = _2251;
        6:
            _2254 = _2252;
        default:
            _2254 = _2253;
        endcase
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2257 <= _1649;
        else
            _2257 <= _2254;
    end
    assign _2261 = _2257 ^ _2260;
    assign _2262 = _484 & _2261;
    assign _2264 = _2262 & _2263;
    assign _2271 = _2264 & _2270;
    assign _2397 = _2271 ? _2396 : _2394;
    assign _477 = host_lane0_samp_lane;
    assign _2244 = _484 & _477;
    assign _479 = host_lane0_clk_pin_en;
    assign _2245 = _479 | _2244;
    assign _2428 = _2245 ? _2427 : _2397;
    assign _2242 = g_mode_0 == _1819;
    assign _2243 = _2242 & _484;
    assign _2429 = _2243 & _2428;
    assign _6836 = _2429 ? _6835 : _6784;
    assign _2473 = f_lane_cmd == _2820;
    assign _6838 = _2473 ? _3287 : _6836;
    assign _6516 = f_lane_cmd == _3577;
    assign _6845 = _6516 ? _6844 : _6838;
    assign _2801 = f_lane_cmd == _2851;
    assign _6852 = _2801 ? _6851 : _6845;
    assign _2798 = f_lane_cmd == _2821;
    assign _2799 = _2798 | _518;
    assign _6854 = _2799 ? _3287 : _6852;
    assign _480 = _6854;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            g_mode_0 <= _3287;
        else
            g_mode_0 <= _480;
    end
    assign _2266 = g_mode_0 == _1818;
    assign _2650 = _2266 | _2242;
    assign _5848 = f_lane_cmd == _2851;
    assign _6860 = _5848 ? _2761 : _2648;
    assign _5844 = f_lane_cmd == _2821;
    assign _4519 = _1228[90:88];
    assign _4518 = _1222[90:88];
    assign _4517 = _1216[90:88];
    assign _4516 = _598[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4516;
        1:
            f_w_tx_pin = _4517;
        2:
            f_w_tx_pin = _4518;
        default:
            f_w_tx_pin = _4519;
        endcase
    end
    assign _4512 = _1228[87:87];
    assign _4511 = _1222[87:87];
    assign _4510 = _1216[87:87];
    assign _4509 = _598[87:87];
    always @* begin
        case (f_winner)
        0:
            _4513 = _4509;
        1:
            _4513 = _4510;
        2:
            _4513 = _4511;
        default:
            _4513 = _4512;
        endcase
    end
    assign _6855 = ~ _4513;
    assign _6856 = _1792 & _6855;
    assign _6858 = _6856 ? f_w_tx_pin : _1657;
    assign f_lane_cmd = _6858;
    assign _5842 = f_lane_cmd == _2820;
    assign _5845 = _5842 | _5844;
    assign _5846 = _5845 | _518;
    assign _6862 = _5846 ? _1649 : _6860;
    assign _482 = _6862;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2648 <= _1649;
        else
            _2648 <= _482;
    end
    assign _484 = host_lane0_dir;
    assign _2644 = ~ _484;
    assign _486 = host_pkt0_en;
    assign _2645 = _486 & _2644;
    assign _2649 = _2645 & _2648;
    assign _2651 = _2649 & _2650;
    assign _2656 = _2651 & _2655;
    assign _2661 = _2656 & _2660;
    assign f_pkt_tx_req0 = _2661 & _2540;
    assign _2665 = f_pkt_tx_req0 | _2664;
    assign f_pkt_g0 = _2643 & _2665;
    assign _6863 = f_pkt_g0 & _2664;
    assign _6865 = _6863 | _6864;
    assign _6867 = _6865 | _6866;
    assign _488 = host_spec_locs_we;
    assign f_spec_we = _488 & _540;
    assign _6869 = f_spec_we ? _1649 : _6867;
    assign _489 = _6869;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _2195 <= _1649;
        else
            _2195 <= _489;
    end
    assign _2642 = ~ _2195;
    assign _2207 = ~ f_sweeping;
    assign _491 = host_rec_we;
    assign _2206 = _491 & _540;
    assign f_store_we = _2206 & _2207;
    assign _6873 = f_pf_n + _2851;
    assign _6874 = _6871 ? _6873 : f_pf_n;
    assign _6876 = _4777 ? _1657 : _6874;
    assign _6877 = _5752 ? _1657 : _6876;
    assign _492 = _6877;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pf_n <= _1657;
        else
            f_pf_n <= _492;
    end
    assign _2201 = f_pf_n[2:2];
    assign _2202 = ~ _2201;
    assign _2197 = f_beat_r < _2821;
    assign _2203 = _703 ? _2202 : _2197;
    assign f_fetch_rd = f_in_fetch & _2203;
    assign _2205 = f_fetch_rd | f_sweeping;
    assign _2209 = _2205 | f_store_we;
    assign _2641 = ~ _2209;
    assign _2643 = _2641 & _2642;
    assign _2708 = _2643 & _2707;
    assign _2711 = _2708 & _2710;
    assign _2713 = _2711 & _2712;
    assign _2714 = _2713 & f_in_eval;
    assign _2715 = _2714 & _513;
    assign _2716 = _2715 & f_pf_on;
    assign _2719 = _2716 & _2718;
    assign _6871 = _2719 | _6870;
    assign _6879 = _4777 ? _1649 : _6871;
    assign _6880 = _5752 ? _1649 : _6879;
    assign _493 = _6880;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pf_infl <= _1649;
        else
            f_pf_infl <= _493;
    end
    assign _6884 = f_pf_infl & _6883;
    assign _6885 = _6884 ? _292 : f_shadow0;
    assign _494 = _6885;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_shadow0 <= _586;
        else
            f_shadow0 <= _494;
    end
    assign _717 = f_shadow0[63:0];
    assign _5633 = _717[26:24];
    assign _5632 = _678[26:24];
    assign _5634 = _703 ? _5633 : _5632;
    assign _5630 = _1228[93:91];
    assign _5629 = _1222[93:91];
    assign _5628 = _1216[93:91];
    assign _5627 = _598[93:91];
    always @* begin
        case (f_winner)
        0:
            _5631 = _5627;
        1:
            _5631 = _5628;
        2:
            _5631 = _5629;
        default:
            _5631 = _5630;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5634 : _5631;
    assign _6886 = f_a_rst[1:1];
    assign _6887 = f_act_en & _6886;
    assign _6903 = _6887 ? _6902 : _6900;
    assign _6905 = _2757 ? _1775 : _6903;
    assign _495 = _6905;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _631 <= _1775;
        else
            _631 <= _495;
    end
    assign _1260 = _1216[25:24];
    always @* begin
        case (_1260)
        0:
            _1261 = f_clk0;
        1:
            _1261 = _631;
        2:
            _1261 = _634;
        default:
            _1261 = _634;
        endcase
    end
    assign _1263 = _1261 == _1646;
    assign _1354 = _1263 ? _1353 : _1350;
    assign _614 = { f_in_eval,
                    f_in_eval };
    assign _615 = { _614,
                    _614 };
    assign _616 = { _615,
                    _615 };
    assign _1228 = f_rec[511:400];
    assign f_chgmask3 = _1228[23:16];
    assign _1222 = f_rec[399:288];
    assign f_chgmask2 = _1222[23:16];
    assign f_chgmask0 = _598[23:16];
    always @* begin
        case (f_winner)
        0:
            _6911 = f_chgmask0;
        1:
            _6911 = f_chgmask1;
        2:
            _6911 = f_chgmask2;
        default:
            _6911 = f_chgmask3;
        endcase
    end
    assign _6912 = _1792 ? _6911 : _1827;
    assign _6913 = ~ _6912;
    assign f_watch = _678[57:50];
    assign _6908 = ~ f_watch;
    assign _6909 = f_changed_all & _6908;
    assign _6914 = _6909 & _6913;
    assign _497 = host_keep_chg;
    assign _6906 = f_in_eval & _497;
    assign _6915 = _6906 ? _6914 : _1827;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6918 <= _1827;
        else
            _6918 <= _6915;
    end
    assign f_kept = _6918;
    assign _617 = f_kept & _616;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _556 <= _1827;
        else
            _556 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _556;
    assign _6920 = _538 == _1819;
    assign _6922 = _6920 ? _1827 : f_changed;
    assign _6919 = _538 == _1818;
    assign _6923 = _6919 ? f_changed_all : _6922;
    assign _6925 = _2757 ? _1827 : _6923;
    assign _499 = _6925;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_changed <= _1827;
        else
            f_changed <= _499;
    end
    assign _613 = f_changed | f_chg_now;
    assign f_changed_all = _613 | _617;
    assign _1254 = f_changed_all & f_chgmask1;
    assign _1256 = _1254 == _1827;
    assign _1257 = ~ _1256;
    assign f_chgmask1 = _1216[23:16];
    assign _1253 = f_chgmask1 == _1827;
    assign _1258 = _1253 | _1257;
    assign _1247 = _1216[7:0];
    assign _1245 = _1216[15:8];
    assign _501 = pins_in;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _550 <= _1827;
        else
            _550 <= _501;
    end
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pins_s <= _1827;
        else
            f_pins_s <= _550;
    end
    assign _1246 = f_pins_s ^ _1245;
    assign _1248 = _1246 & _1247;
    assign _1250 = _1248 == _1827;
    assign _1216 = f_rec[287:176];
    assign f_valid1 = _1216[111:111];
    assign _1251 = f_valid1 & _1250;
    assign _1259 = _1251 & _1258;
    assign _1355 = _1259 & _1354;
    assign _1365 = _1355 & _1364;
    assign _1404 = _1365 & _1403;
    assign _1405 = f_in_eval & _1404;
    assign _1409 = _1405 & _1408;
    assign f_fire1 = _1409 & _1243;
    assign _1581 = f_fire1 ? _1818 : _1579;
    assign f_winner = f_fire0 ? _3287 : _1581;
    always @* begin
        case (f_winner)
        0:
            _6935 = _4731;
        1:
            _6935 = _4735;
        2:
            _6935 = _4740;
        default:
            _6935 = _4745;
        endcase
    end
    assign _6936 = _6935 == _701;
    assign _6937 = ~ _6936;
    assign _6938 = _6937 ? _6935 : _701;
    assign _503 = host_recover_loc;
    assign _6929 = _2757 ? _503 : _6928;
    assign _504 = _6929;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _6928 <= _697;
        else
            _6928 <= _504;
    end
    assign f_policy = _678[59:58];
    assign _6932 = f_policy == _1819;
    assign _6933 = _6932 ? _6928 : _701;
    assign _6934 = f_viol_now ? _6933 : _701;
    assign _6939 = _1792 ? _6938 : _6934;
    assign _6930 = _538 == _1819;
    assign _6940 = _6930 ? _6939 : _701;
    assign _6941 = _2757 ? _184 : _6940;
    assign _505 = _6941;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _701 <= _697;
        else
            _701 <= _505;
    end
    assign _4731 = _598[110:105];
    assign _4732 = _4731 == _701;
    assign _4733 = ~ _4732;
    assign _4734 = f_valid0 & _4733;
    assign _4739 = _4734 | _4738;
    assign _4744 = _4739 | _4743;
    assign _4749 = _4744 | _4748;
    assign _4730 = f_in_eval & _513;
    assign _4750 = _4730 & _4749;
    assign _4777 = _4750 & _4776;
    assign _6943 = _4777 ? _2761 : f_pf_on;
    assign _5750 = ~ _703;
    assign _5751 = f_in_fetch & _5750;
    assign _5749 = _2757 | _715;
    assign _5752 = _5749 | _5751;
    assign _6945 = _5752 ? _1649 : _6943;
    assign _506 = _6945;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pf_on <= _1649;
        else
            f_pf_on <= _506;
    end
    assign vdd = 1'b1;
    assign _508 = clear;
    assign _510 = clock;
    assign _6946 = ~ _715;
    assign _6947 = _703 & _6946;
    assign _511 = _6947;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _689 <= _1649;
        else
            _689 <= _511;
    end
    assign _513 = host_fetch_ahead;
    assign _690 = _513 | _689;
    assign _685 = f_beat_r == _1657;
    assign _686 = f_in_fetch & _685;
    assign _691 = _686 & _690;
    assign _695 = _691 & f_pf_on;
    assign _703 = _695 & _702;
    assign _715 = _703 & _714;
    assign _2997 = f_beat_r == _2821;
    assign _2998 = f_in_fetch & _2997;
    assign f_entry_now = _2998 | _715;
    assign f_act_en = f_entry_now | _1792;
    assign _6949 = f_act_en & _6948;
    assign _6965 = _6949 ? _6964 : _6962;
    assign _6967 = _2757 ? _1775 : _6965;
    assign _514 = _6967;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_clk0 <= _1775;
        else
            f_clk0 <= _514;
    end
    assign _3258 = _678[33:32];
    always @* begin
        case (_3258)
        0:
            _3259 = f_clk0;
        1:
            _3259 = _631;
        2:
            _3259 = _634;
        default:
            _3259 = _634;
        endcase
    end
    assign _3257 = _678[49:34];
    assign _3260 = _3257 < _3259;
    assign _678 = f_rec[63:0];
    assign _3255 = _678[31:31];
    assign _3253 = ~ _1792;
    assign _3254 = f_in_eval & _3253;
    assign _3256 = _3254 & _3255;
    assign _3261 = _3256 & _3260;
    assign _3266 = _3261 & _3265;
    assign _3274 = _3266 | f_unexp_now;
    assign f_viol_now = _3274 | f_amb_now;
    assign _6973 = f_viol_now ? _6972 : f_beat_r;
    assign _6976 = _1792 ? _6975 : _6973;
    assign _6969 = _538 == _1819;
    assign _6977 = _6969 ? _6976 : f_beat_r;
    assign _6968 = _538 == _1818;
    assign _6982 = _6968 ? _6981 : _6977;
    assign _6984 = _2757 ? _1657 : _6982;
    assign _515 = _6984;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_beat_r <= _1657;
        else
            f_beat_r <= _515;
    end
    assign _646 = f_beat_r == _1657;
    assign f_in_fetch = _538 == _1818;
    assign _647 = f_in_fetch & _646;
    assign _6989 = _647 ? _1593 : _6988;
    assign _6985 = _538 == _1818;
    assign _6990 = _6985 ? _6989 : _587;
    assign _516 = _6990;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _587 <= _586;
        else
            _587 <= _516;
    end
    assign f_rec = { _587,
                     _590,
                     _593,
                     _596 };
    assign _598 = f_rec[175:64];
    assign f_valid0 = _598[111:111];
    assign _606 = f_valid0 & _605;
    assign _624 = _606 & _623;
    assign _1048 = _624 & _1047;
    assign _1154 = _1048 & _1153;
    assign _1201 = _1154 & _1200;
    assign f_in_eval = _538 == _1819;
    assign _1202 = f_in_eval & _1201;
    assign _1211 = _1202 & _1210;
    assign f_fire0 = _1211 & _1243;
    assign _1677 = f_fire0 | f_fire1;
    assign _1678 = _1677 | f_fire2;
    assign _1792 = _1678 | f_fire3;
    assign _7009 = _1792 ? _7008 : _7006;
    assign _6994 = _538 == _3208;
    assign _6996 = _6994 ? _3287 : _538;
    assign _6992 = _538 == _1819;
    assign _7010 = _6992 ? _7009 : _6996;
    assign _6991 = _538 == _1818;
    assign _7013 = _6991 ? _7012 : _7010;
    assign _518 = host_stop;
    assign _7015 = _518 ? _3287 : _7013;
    assign _7017 = _2757 ? _1818 : _7015;
    assign _519 = _7017;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            _538 <= _3287;
        else
            _538 <= _519;
    end
    assign _540 = _538 == _3287;
    assign _521 = host_verify;
    assign _4600 = _521 & _540;
    assign _4602 = _4600 & _4601;
    assign _7019 = _4602 ? _2761 : f_sweeping;
    assign _7029 = f_sweeping ? _7028 : _7019;
    assign _522 = _7029;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_sweeping <= _1649;
        else
            f_sweeping <= _522;
    end
    assign _7042 = f_sweeping ? _7041 : _7035;
    assign _523 = _7042;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_image_valid <= _1649;
        else
            f_image_valid <= _523;
    end
    assign _525 = host_start;
    assign _2748 = _525 & f_image_valid;
    assign _2754 = _2748 & _2753;
    assign _2757 = _2754 & _2756;
    assign _7077 = _2757 ? _1827 : _7075;
    assign _526 = _7077;
    always @(posedge _510 or posedge _508) begin
        if (_508)
            f_pout <= _1827;
        else
            f_pout <= _526;
    end
    assign _3095 = f_pout[7:7];
    assign _528 = host_pin_src;
    assign _3091 = _528[23:21];
    always @* begin
        case (_3091)
        0:
            _3102 = _3095;
        1:
            _3102 = f_lane0_out;
        2:
            _3102 = _3096;
        3:
            _3102 = _3097;
        4:
            _3102 = _3099;
        5:
            _3102 = f_lane1_out;
        6:
            _3102 = _3100;
        default:
            _3102 = _3101;
        endcase
    end
    assign _530 = host_pin_src_hi;
    assign _3090 = _530[7:7];
    assign _3112 = _3090 ? _3111 : _3102;
    assign _3197 = { _3112,
                     _3124,
                     _3136,
                     _3148,
                     _3160,
                     _3172,
                     _3184,
                     _3196 };
    assign _7079 = _3197 & _7078;
    assign tr_gap = f_tr_gap;
    assign pins_out = _7079;
    assign pins_oe = _4555;
    assign st_running = _4481;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _701;
    assign st_accepting = _4480;
    assign st_taken = _3252;
    assign st_taken_edge = _3291;
    assign st_viol = _3278;
    assign st_viol_kind = _3288;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2926;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4476;
    assign st_rx_empty = _4262;
    assign st_vlog_data = _4260;
    assign st_vlog_empty = _3704;
    assign st_cov_rdata = _3712;
    assign st_irq = _3708;
    assign st_halted_viol = _3662;
    assign st_rx_overflow = _3655;
    assign st_vlog_overflow = _3637;
    assign st_cov_overrun = _3630;
    assign st_host_err = _3590;
    assign st_host_err_cause = _3595;
    assign st_lane_active = _3534;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3529;
    assign st_tx_underrun = _3505;
    assign st_digest = _3282;
    assign st_trip = _3200;
    assign st_drops = _3089;
    assign st_lane_status = _2921;
    assign st_pkt_busy = _302;
    assign st_pkt_rdata = _2775;
    assign st_pkt_cnt = _2769;
    assign st_cnt = _1061;
    assign st_crc = _2768;
    assign st_spec_locs = _1887;
    assign st_trace_ptr = _1874;
    assign st_trace_full = _573;
    assign st_trace_wrapped = _2760;
    assign ram_rec_addr = _2744;
    assign ram_rec_re = _2720;
    assign ram_rec_we = _2639;
    assign ram_rec_wdata = _2638;
    assign ram_cov_addr = _1883;
    assign ram_cov_re = _1871;
    assign ram_cov_we = _1866;
    assign ram_cov_wdata = _1852;

endmodule
