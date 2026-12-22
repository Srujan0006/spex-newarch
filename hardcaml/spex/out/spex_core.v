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
    host_lane0_readback,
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
    input host_lane0_readback;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [23:0] _549;
    wire [23:0] _552;
    wire [23:0] _553;
    wire [23:0] _1;
    reg [23:0] _550;
    wire [31:0] _1822;
    wire [11:0] _1816;
    wire _1813;
    wire _1814;
    wire [11:0] _1815;
    wire _1817;
    wire [11:0] _1818;
    wire [11:0] _1819;
    wire [11:0] _1805;
    wire [11:0] _1641;
    wire [11:0] _1638;
    wire [12:0] _1635;
    wire [9:0] _1632;
    wire [12:0] _1633;
    wire [12:0] _1634;
    wire [2:0] _1628;
    reg [2:0] _1608;
    wire [2:0] _2;
    reg [2:0] _1629;
    wire [12:0] _1630;
    wire [12:0] _1615;
    wire [12:0] _1614;
    wire [15:0] _1609;
    wire _1613;
    wire [12:0] _1616;
    wire [12:0] _3;
    reg [12:0] _1625;
    wire _1631;
    wire [12:0] _1636;
    wire [12:0] _1622;
    wire _1637;
    wire [11:0] _1640;
    wire _1620;
    wire [15:0] _1617;
    wire _1618;
    wire _4;
    reg _1621;
    wire [11:0] _1642;
    wire [11:0] _5;
    reg [11:0] _1806;
    wire [11:0] _1645;
    reg [1:0] _1611;
    reg [15:0] _1612;
    wire [15:0] _1643;
    wire _1644;
    wire [11:0] _1647;
    wire [11:0] _6;
    reg [11:0] _1803;
    wire _1807;
    wire _1808;
    wire [11:0] _1809;
    wire [11:0] _1800;
    wire _1810;
    wire [11:0] _1811;
    wire [7:0] _1798;
    wire _1799;
    wire [11:0] _1812;
    wire [7:0] _1796;
    wire [7:0] _1795;
    wire [1:0] _1790;
    wire [1:0] _1789;
    wire _1775;
    wire _1770;
    wire _1776;
    wire _7;
    reg _1788;
    wire [1:0] _1791;
    wire [6:0] _1785;
    wire [8:0] _1792;
    wire [7:0] _1783;
    wire [8:0] _1784;
    wire [8:0] _1793;
    wire _1794;
    wire [7:0] _1797;
    wire [31:0] _1820;
    wire [31:0] _9;
    wire [31:0] _1821;
    wire [31:0] _1823;
    wire _1836;
    wire _1837;
    wire _1841;
    wire _1834;
    wire _1829;
    wire _1827;
    wire _1825;
    wire _1824;
    wire _1826;
    wire _1828;
    wire _1830;
    wire f_host_cov_we;
    wire _1839;
    wire _1838;
    wire _1840;
    wire _1842;
    wire [7:0] _13;
    reg [7:0] _1853;
    wire [7:0] _14;
    reg [7:0] _1849;
    wire [7:0] _16;
    wire [7:0] _1846;
    wire [7:0] _1850;
    wire [7:0] _1854;
    wire [127:0] _19;
    wire [7:0] _2579;
    wire [3:0] _2577;
    wire [3:0] _2576;
    wire _2578;
    wire [7:0] _2580;
    wire [7:0] _2574;
    wire [3:0] _2572;
    wire [3:0] _2571;
    wire _2573;
    wire [7:0] _2575;
    wire [7:0] _2569;
    wire [3:0] _2567;
    wire [3:0] _2566;
    wire _2568;
    wire [7:0] _2570;
    wire [7:0] _2564;
    wire [3:0] _2562;
    wire [3:0] _2561;
    wire _2563;
    wire [7:0] _2565;
    wire [7:0] _2559;
    wire [3:0] _2557;
    wire [3:0] _2556;
    wire _2558;
    wire [7:0] _2560;
    wire [7:0] _2554;
    wire [3:0] _2552;
    wire [3:0] _2551;
    wire _2553;
    wire [7:0] _2555;
    wire [7:0] _2549;
    wire [3:0] _2547;
    wire [3:0] _2546;
    wire _2548;
    wire [7:0] _2550;
    wire [7:0] _2544;
    wire [3:0] _2542;
    wire [3:0] _2541;
    wire _2543;
    wire [7:0] _2545;
    wire [7:0] _2539;
    wire [3:0] _2537;
    wire [3:0] _2536;
    wire _2538;
    wire [7:0] _2540;
    wire [7:0] _2534;
    wire [3:0] _2532;
    wire [3:0] _2531;
    wire _2533;
    wire [7:0] _2535;
    wire [7:0] _2529;
    wire [3:0] _2527;
    wire [3:0] _2526;
    wire _2528;
    wire [7:0] _2530;
    wire [7:0] _2524;
    wire [3:0] _2522;
    wire [3:0] _2521;
    wire _2523;
    wire [7:0] _2525;
    wire [7:0] _2519;
    wire [3:0] _2517;
    wire [3:0] _2516;
    wire _2518;
    wire [7:0] _2520;
    wire [7:0] _2514;
    wire [3:0] _2512;
    wire [3:0] _2511;
    wire _2513;
    wire [7:0] _2515;
    wire [7:0] _2509;
    wire [3:0] _2507;
    wire [3:0] _2506;
    wire _2508;
    wire [7:0] _2510;
    wire [7:0] _21;
    wire [7:0] _1872;
    wire [7:0] _22;
    reg [7:0] _1871;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2193;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2489;
    wire [7:0] _26;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2504;
    wire [7:0] _2503;
    wire [3:0] _2501;
    wire [3:0] _2500;
    wire _2502;
    wire [7:0] _2505;
    wire [127:0] _2581;
    wire [127:0] _2582;
    wire _2583;
    wire _2637;
    wire _2648;
    wire _2584;
    wire _2649;
    wire _2664;
    wire [1:0] _2683;
    wire [1:0] _2682;
    wire [1:0] _2684;
    wire [2:0] f_beat;
    wire [1:0] _2686;
    wire [7:0] _2687;
    wire [7:0] _2680;
    wire [7:0] _31;
    wire [1:0] _2673;
    wire [7:0] _2674;
    wire [7:0] _2672;
    wire [7:0] _2675;
    wire [7:0] _2676;
    wire [7:0] _2681;
    wire [7:0] _2688;
    wire _2705;
    wire _2706;
    wire _2707;
    wire _2709;
    wire _33;
    reg _2704;
    wire [23:0] _2713;
    wire [7:0] _2740;
    wire [7:0] _41;
    reg [7:0] _2719;
    wire [2:0] _2795;
    wire [2:0] _2796;
    wire [2:0] _2765;
    wire [2:0] _2764;
    wire [2:0] _2766;
    wire [2:0] _2767;
    wire [2:0] _2797;
    wire [2:0] _2799;
    wire [2:0] _2801;
    wire [2:0] _44;
    reg [2:0] _2763;
    wire [7:0] _2864;
    wire [2:0] _2857;
    wire [2:0] _2827;
    wire [2:0] _2828;
    wire [2:0] _2858;
    wire [2:0] _2860;
    wire [2:0] _2862;
    wire [2:0] _45;
    reg [2:0] _2824;
    wire [7:0] _2863;
    wire [15:0] _2865;
    wire [7:0] _2893;
    wire [7:0] _2894;
    wire _2890;
    wire _2891;
    wire _2882;
    wire _2879;
    wire _2880;
    wire _2876;
    wire _2873;
    wire _2874;
    wire _2875;
    wire _2877;
    wire _2881;
    wire _2883;
    wire _2872;
    wire _2884;
    wire _2885;
    wire _2892;
    wire [7:0] _2895;
    wire [7:0] _2897;
    wire [7:0] _47;
    reg [7:0] _2888;
    wire [7:0] _2933;
    wire _2929;
    wire _2930;
    wire _2921;
    wire _2918;
    wire _2919;
    wire _2915;
    wire _2912;
    wire _2913;
    wire _2914;
    wire _2916;
    wire _2920;
    wire _2922;
    wire _2871;
    wire _2910;
    wire _2911;
    wire _2923;
    wire _2924;
    wire _2931;
    wire [7:0] _2934;
    wire [7:0] _2936;
    wire [7:0] _48;
    reg [7:0] _2927;
    wire [7:0] _2994;
    wire _2990;
    wire _2991;
    wire _2984;
    wire _2985;
    wire _2992;
    wire [7:0] _2995;
    wire [7:0] _2997;
    wire [7:0] _49;
    reg [7:0] _2988;
    wire [7:0] _3009;
    wire _3005;
    wire _3006;
    wire _3007;
    wire [7:0] _3010;
    wire [7:0] _3012;
    wire [7:0] _50;
    reg [7:0] _3003;
    wire [7:0] _3029;
    wire _3025;
    wire _3026;
    wire _3020;
    wire _3027;
    wire [7:0] _3030;
    wire _52;
    wire [7:0] _3032;
    wire [7:0] _53;
    reg [7:0] _3023;
    wire [39:0] _3033;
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
    wire [7:0] _55;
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
    wire [3:0] _56;
    reg [3:0] _3112;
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
    wire [31:0] _58;
    reg [31:0] _3194;
    wire _3407;
    wire _3412;
    wire _3396;
    wire _3401;
    wire _3413;
    wire _3389;
    wire _3390;
    wire _3414;
    wire _3419;
    wire _3421;
    wire _60;
    reg _3417;
    wire _3422;
    wire _3438;
    wire _3443;
    wire _3445;
    wire _62;
    reg _3441;
    wire [1:0] _3446;
    wire [2:0] _3508;
    wire [2:0] _3510;
    wire [2:0] _67;
    reg [2:0] _3507;
    wire _3503;
    wire [2:0] _3493;
    wire [2:0] _3489;
    wire [2:0] _3490;
    wire [2:0] _3494;
    wire [2:0] _3485;
    wire [2:0] _3484;
    wire [2:0] _3486;
    wire [2:0] _3483;
    wire [2:0] _3487;
    wire [2:0] _3495;
    wire _3478;
    wire _3474;
    wire _3475;
    wire _3476;
    wire _3477;
    wire _3479;
    wire _3480;
    wire _3467;
    wire _3468;
    wire _3466;
    wire _3469;
    wire _3470;
    wire _3471;
    wire _3463;
    wire _3464;
    wire [1:0] _70;
    wire _3461;
    wire _3462;
    wire _3465;
    wire _3472;
    wire _71;
    reg f_tw_v;
    wire _3457;
    wire _3458;
    wire _72;
    reg _1782;
    wire _3454;
    wire _3453;
    wire _3455;
    wire _3451;
    wire _74;
    wire _76;
    wire _3450;
    wire _3452;
    wire _3456;
    wire _3459;
    wire _3448;
    wire _3447;
    wire _3449;
    wire _3460;
    wire _3473;
    wire _3481;
    wire [2:0] _3496;
    wire _3498;
    wire _3499;
    wire _3504;
    wire _3512;
    wire _78;
    wire _3514;
    wire _79;
    reg _3502;
    wire _3018;
    wire [7:0] _3516;
    wire [7:0] _3517;
    wire [7:0] _3519;
    wire [7:0] _81;
    reg [7:0] _1845;
    wire _3526;
    wire _3528;
    wire _83;
    wire _545;
    wire _546;
    wire [23:0] _538;
    wire [23:0] _3522;
    wire [23:0] _3521;
    wire [23:0] _3523;
    wire [23:0] _3524;
    wire [23:0] _84;
    reg [23:0] f_tr_gap;
    wire [23:0] tr_gap;
    wire _539;
    wire _534;
    wire _540;
    wire _541;
    wire _547;
    wire _3529;
    wire _3531;
    wire _85;
    reg _544;
    wire [7:0] _87;
    wire [7:0] _529;
    wire _531;
    wire _532;
    wire _3533;
    wire _3535;
    wire _88;
    reg f_tr_first;
    wire _517;
    wire _512;
    wire _513;
    wire _518;
    wire _533;
    wire _3017;
    wire _3019;
    wire [7:0] _89;
    reg [7:0] _1774;
    wire [7:0] _1771;
    wire _3014;
    wire _3015;
    wire _3536;
    wire _3537;
    wire _90;
    reg _1769;
    wire _3538;
    wire _91;
    reg f_tr_on;
    wire _1765;
    wire _1764;
    wire _1766;
    wire _3013;
    wire _3016;
    wire _3539;
    wire _3544;
    wire _3546;
    wire _92;
    reg _3542;
    wire _3000;
    wire _3551;
    wire _3553;
    wire _94;
    reg _3549;
    wire _3554;
    wire f_pkt_drop1;
    wire _96;
    wire _3556;
    wire f_pkt_drop0;
    wire _97;
    wire _3563;
    wire _3561;
    wire _2982;
    wire _2975;
    wire _2983;
    wire _2908;
    wire _2904;
    wire _2909;
    wire _3558;
    wire _98;
    wire _3559;
    wire _3560;
    wire _3562;
    wire _3564;
    wire _3569;
    wire _3571;
    wire _99;
    reg _3567;
    wire _3576;
    wire _3575;
    wire _3577;
    wire _3578;
    wire _3583;
    wire _103;
    wire _3585;
    wire _3587;
    wire _104;
    reg _3581;
    wire _3593;
    wire _3595;
    wire _3591;
    wire _3597;
    wire _3598;
    wire _3599;
    wire _3589;
    wire _3600;
    wire _3602;
    wire _105;
    reg _3574;
    wire _3617;
    wire [4:0] _107;
    wire [5:0] _3610;
    wire _3611;
    wire _3612;
    wire _109;
    wire _3613;
    wire [4:0] _3605;
    wire [4:0] _3603;
    wire [4:0] _111;
    wire _3604;
    wire [4:0] _3606;
    wire [5:0] _3607;
    wire _3608;
    wire _3609;
    wire _3614;
    wire _3618;
    wire _3619;
    wire _3620;
    wire [31:0] _114;
    wire _3621;
    wire _3622;
    wire [31:0] _3624;
    wire _4169;
    wire _4170;
    wire [47:0] _4167;
    reg [47:0] _4171;
    wire _4163;
    wire _4164;
    reg [47:0] _4165;
    wire _4157;
    wire _4158;
    reg [47:0] _4159;
    wire _4151;
    wire _4152;
    reg [47:0] _4153;
    wire _4145;
    wire _4146;
    reg [47:0] _4147;
    wire _4139;
    wire _4140;
    reg [47:0] _4141;
    wire _4133;
    wire _4134;
    reg [47:0] _4135;
    wire [2:0] _3631;
    wire [2:0] _3632;
    wire [2:0] _117;
    reg [2:0] _3629;
    wire _4127;
    wire _4128;
    wire [2:0] _4100;
    wire [28:0] _3640;
    wire [28:0] _3642;
    wire [28:0] _3643;
    wire [2:0] _3636;
    wire _3638;
    wire [28:0] _3644;
    wire [28:0] _118;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _4097;
    wire [2:0] _3662;
    wire _3658;
    wire _3659;
    wire _3656;
    wire _3660;
    wire [2:0] _3663;
    wire _3653;
    wire _3654;
    wire _3651;
    wire _3650;
    wire _3652;
    wire _3655;
    wire [2:0] _3665;
    wire _3646;
    wire [2:0] _3666;
    wire [2:0] _119;
    reg [2:0] _3649;
    wire _4088;
    wire [2:0] _4090;
    wire [2:0] _3683;
    wire _3679;
    wire _3680;
    wire _3677;
    wire _3681;
    wire [2:0] _3684;
    wire _3674;
    wire _3675;
    wire _3672;
    wire _3671;
    wire _3673;
    wire _3676;
    wire [2:0] _3686;
    wire _3667;
    wire [2:0] _3687;
    wire [2:0] _120;
    reg [2:0] _3670;
    wire _4085;
    wire [2:0] _4087;
    wire [2:0] _4091;
    wire [2:0] _3704;
    wire _3700;
    wire _3701;
    wire _3698;
    wire _3702;
    wire [2:0] _3705;
    wire _3695;
    wire _3696;
    wire _3693;
    wire _3692;
    wire _3694;
    wire _3697;
    wire [2:0] _3707;
    wire _3688;
    wire [2:0] _3708;
    wire [2:0] _121;
    reg [2:0] _3691;
    wire _4081;
    wire [2:0] _4083;
    wire [2:0] _3725;
    wire _3721;
    wire _3722;
    wire _3719;
    wire _3723;
    wire [2:0] _3726;
    wire _3716;
    wire _3717;
    wire _3714;
    wire _3713;
    wire _3715;
    wire _3718;
    wire [2:0] _3728;
    wire _3709;
    wire [2:0] _3729;
    wire [2:0] _122;
    reg [2:0] _3712;
    wire _4078;
    wire [2:0] _4080;
    wire [2:0] _4084;
    wire [2:0] _4092;
    wire [2:0] _3746;
    wire _3742;
    wire _3743;
    wire _3740;
    wire _3744;
    wire [2:0] _3747;
    wire _3737;
    wire _3738;
    wire _3735;
    wire _3734;
    wire _3736;
    wire _3739;
    wire [2:0] _3749;
    wire _3730;
    wire [2:0] _3750;
    wire [2:0] _123;
    reg [2:0] _3733;
    wire _4073;
    wire [2:0] _4075;
    wire [2:0] _3767;
    wire _3763;
    wire _3764;
    wire _3761;
    wire _3765;
    wire [2:0] _3768;
    wire _3758;
    wire _3759;
    wire _3756;
    wire _3755;
    wire _3757;
    wire _3760;
    wire [2:0] _3770;
    wire _3751;
    wire [2:0] _3771;
    wire [2:0] _124;
    reg [2:0] _3754;
    wire _4070;
    wire [2:0] _4072;
    wire [2:0] _4076;
    wire [2:0] _3788;
    wire _3784;
    wire _3785;
    wire _3782;
    wire _3786;
    wire [2:0] _3789;
    wire _3779;
    wire _3780;
    wire _3777;
    wire _3776;
    wire _3778;
    wire _3781;
    wire [2:0] _3791;
    wire _3772;
    wire [2:0] _3792;
    wire [2:0] _125;
    reg [2:0] _3775;
    wire _4066;
    wire [2:0] _4068;
    wire [2:0] _3809;
    wire _3805;
    wire _3806;
    wire _3803;
    wire _3807;
    wire [2:0] _3810;
    wire _3800;
    wire _3801;
    wire _3798;
    wire _3797;
    wire _3799;
    wire _3802;
    wire [2:0] _3812;
    wire _3793;
    wire [2:0] _3813;
    wire [2:0] _126;
    reg [2:0] _3796;
    wire _4063;
    wire [2:0] _4065;
    wire [2:0] _4069;
    wire [2:0] _4077;
    wire [2:0] _4093;
    wire _4058;
    wire _4057;
    wire _4059;
    wire _4055;
    wire _4054;
    wire _4056;
    wire _4060;
    wire _4051;
    wire _4050;
    wire _4052;
    wire _4048;
    wire _4047;
    wire _4049;
    wire _4053;
    wire _4061;
    wire [2:0] _4094;
    wire [2:0] _3831;
    wire _3827;
    wire _3828;
    wire _3825;
    wire _3829;
    wire [2:0] _3832;
    wire _3822;
    wire _3823;
    wire _3821;
    wire _3824;
    wire [2:0] _3834;
    wire _3815;
    wire [2:0] _3820;
    wire _3814;
    wire [2:0] _3835;
    wire [2:0] _127;
    reg [2:0] _3818;
    wire _4036;
    wire _4035;
    wire _4037;
    wire [2:0] _4039;
    wire [2:0] _3853;
    wire _3849;
    wire _3850;
    wire _3847;
    wire _3851;
    wire [2:0] _3854;
    wire _3844;
    wire _3845;
    wire _3843;
    wire _3846;
    wire [2:0] _3856;
    wire _3837;
    wire [2:0] _3842;
    wire _3836;
    wire [2:0] _3857;
    wire [2:0] _128;
    reg [2:0] _3840;
    wire _4031;
    wire _4030;
    wire _4032;
    wire [2:0] _4034;
    wire _4040;
    wire [2:0] _4041;
    wire [2:0] _3875;
    wire _3871;
    wire _3872;
    wire _3869;
    wire _3873;
    wire [2:0] _3876;
    wire _3866;
    wire _3867;
    wire _3865;
    wire _3868;
    wire [2:0] _3878;
    wire _3859;
    wire [2:0] _3864;
    wire _3858;
    wire [2:0] _3879;
    wire [2:0] _129;
    reg [2:0] _3862;
    wire _4024;
    wire _4023;
    wire _4025;
    wire [2:0] _4027;
    wire [2:0] _3897;
    wire _3893;
    wire _3894;
    wire _3891;
    wire _3895;
    wire [2:0] _3898;
    wire _3888;
    wire _3889;
    wire _3887;
    wire _3890;
    wire [2:0] _3900;
    wire _3881;
    wire [2:0] _3886;
    wire _3880;
    wire [2:0] _3901;
    wire [2:0] _130;
    reg [2:0] _3884;
    wire _4019;
    wire _4018;
    wire _4020;
    wire [2:0] _4022;
    wire _4028;
    wire [2:0] _4029;
    wire _4042;
    wire [2:0] _4043;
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
    wire [2:0] _131;
    reg [2:0] _3906;
    wire _4010;
    wire _4009;
    wire _4011;
    wire [2:0] _4013;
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
    wire [2:0] _132;
    reg [2:0] _3928;
    wire _4005;
    wire _4004;
    wire _4006;
    wire [2:0] _4008;
    wire _4014;
    wire [2:0] _4015;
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
    wire [2:0] _133;
    reg [2:0] _3950;
    wire _3998;
    wire _3997;
    wire _3999;
    wire [2:0] _4001;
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
    wire [2:0] _134;
    reg [2:0] _3972;
    wire _3993;
    wire _3992;
    wire _3994;
    wire [2:0] _3996;
    wire _4002;
    wire [2:0] _4003;
    wire _4016;
    wire [2:0] _4017;
    wire _4044;
    wire [2:0] _4045;
    wire [2:0] _4046;
    wire [2:0] _4095;
    wire [2:0] _3990;
    wire _4096;
    wire [28:0] _4099;
    wire [31:0] _4101;
    wire [47:0] _4102;
    reg [47:0] _4105;
    wire [47:0] _135;
    reg [47:0] _4129;
    wire [2:0] _4122;
    wire [3:0] _4112;
    wire [3:0] _4110;
    wire [3:0] _4113;
    wire _2999;
    wire _3625;
    wire _3626;
    wire _4108;
    wire [3:0] _4114;
    reg [3:0] _4117;
    wire [3:0] _136;
    wire _3616;
    wire _4106;
    wire _138;
    wire _4107;
    wire [2:0] _4123;
    wire [2:0] _139;
    reg [2:0] _4120;
    reg [47:0] _4172;
    wire [4:0] _4384;
    wire _4385;
    wire _4386;
    reg [7:0] _4387;
    wire [4:0] _4378;
    wire _4379;
    wire _4380;
    reg [7:0] _4381;
    wire [4:0] _4372;
    wire _4373;
    wire _4374;
    reg [7:0] _4375;
    wire [4:0] _4366;
    wire _4367;
    wire _4368;
    reg [7:0] _4369;
    wire [4:0] _4360;
    wire _4361;
    wire _4362;
    reg [7:0] _4363;
    wire [4:0] _4354;
    wire _4355;
    wire _4356;
    reg [7:0] _4357;
    wire [4:0] _4348;
    wire _4349;
    wire _4350;
    reg [7:0] _4351;
    wire [4:0] _4342;
    wire _4343;
    wire _4344;
    reg [7:0] _4345;
    wire [4:0] _4336;
    wire _4337;
    wire _4338;
    reg [7:0] _4339;
    wire [4:0] _4330;
    wire _4331;
    wire _4332;
    reg [7:0] _4333;
    wire [4:0] _4324;
    wire _4325;
    wire _4326;
    reg [7:0] _4327;
    wire [4:0] _4318;
    wire _4319;
    wire _4320;
    reg [7:0] _4321;
    wire [4:0] _4312;
    wire _4313;
    wire _4314;
    reg [7:0] _4315;
    wire [4:0] _4306;
    wire _4307;
    wire _4308;
    reg [7:0] _4309;
    wire [4:0] _4300;
    wire _4301;
    wire _4302;
    reg [7:0] _4303;
    wire [4:0] _4294;
    wire _4295;
    wire _4296;
    reg [7:0] _4297;
    wire [4:0] _4288;
    wire _4289;
    wire _4290;
    reg [7:0] _4291;
    wire [4:0] _4282;
    wire _4283;
    wire _4284;
    reg [7:0] _4285;
    wire [4:0] _4276;
    wire _4277;
    wire _4278;
    reg [7:0] _4279;
    wire [4:0] _4270;
    wire _4271;
    wire _4272;
    reg [7:0] _4273;
    wire [4:0] _4264;
    wire _4265;
    wire _4266;
    reg [7:0] _4267;
    wire [4:0] _4258;
    wire _4259;
    wire _4260;
    reg [7:0] _4261;
    wire [4:0] _4252;
    wire _4253;
    wire _4254;
    reg [7:0] _4255;
    wire [4:0] _4246;
    wire _4247;
    wire _4248;
    reg [7:0] _4249;
    wire [4:0] _4240;
    wire _4241;
    wire _4242;
    reg [7:0] _4243;
    wire [4:0] _4234;
    wire _4235;
    wire _4236;
    reg [7:0] _4237;
    wire [4:0] _4228;
    wire _4229;
    wire _4230;
    reg [7:0] _4231;
    wire [4:0] _4222;
    wire _4223;
    wire _4224;
    reg [7:0] _4225;
    wire [4:0] _4216;
    wire _4217;
    wire _4218;
    reg [7:0] _4219;
    wire [4:0] _4210;
    wire _4211;
    wire _4212;
    reg [7:0] _4213;
    wire _4205;
    wire _4206;
    reg [7:0] _4207;
    wire [4:0] _4185;
    wire [4:0] _4186;
    wire [4:0] _4180;
    wire [4:0] _4181;
    wire [4:0] _4187;
    reg [4:0] _4190;
    wire [4:0] _142;
    wire _4199;
    wire _4200;
    reg [7:0] _4201;
    wire [4:0] _4194;
    wire [4:0] _4195;
    wire [4:0] _143;
    reg [4:0] _4184;
    reg [7:0] _4388;
    wire [31:0] _4389;
    wire [31:0] _4390;
    wire [31:0] _147;
    reg [31:0] ts_reg;
    wire [1:0] _3199;
    wire [1:0] _3195;
    wire [1:0] _3197;
    reg [1:0] _3200;
    reg _3190;
    reg [1:0] _3203;
    reg _3164;
    wire _4391;
    wire _4392;
    wire _4393;
    wire [7:0] _4465;
    wire [7:0] _4466;
    wire [7:0] _4415;
    wire [7:0] _4414;
    wire [7:0] _4416;
    wire [7:0] _4412;
    wire [7:0] _4411;
    wire [7:0] _4410;
    wire [7:0] _4409;
    reg [7:0] _4413;
    wire [7:0] _4417;
    wire [7:0] _4418;
    wire [7:0] _4407;
    wire [7:0] _4408;
    wire [7:0] _4419;
    wire [7:0] _4459;
    wire [7:0] _4460;
    wire [7:0] _4462;
    wire [7:0] _4464;
    wire [7:0] _157;
    reg [7:0] f_poe;
    wire [7:0] _4467;
    wire [7:0] _160;
    wire [7:0] _6922;
    wire _3107;
    wire _3106;
    wire _3104;
    wire _3105;
    wire _3103;
    wire _3102;
    wire _3101;
    wire [2:0] _3100;
    reg _3108;
    wire _3098;
    wire _3097;
    wire _3095;
    wire _3096;
    wire _3094;
    wire _3093;
    wire _3092;
    wire [2:0] _3091;
    reg _3099;
    wire _3089;
    wire _3088;
    wire _3086;
    wire _3087;
    wire _3085;
    wire _3084;
    wire _3083;
    wire [2:0] _3082;
    reg _3090;
    wire _3080;
    wire _3079;
    wire _3077;
    wire _3078;
    wire _3076;
    wire _3075;
    wire _3074;
    wire [2:0] _3073;
    reg _3081;
    wire _3071;
    wire _3070;
    wire _3068;
    wire _3069;
    wire _3067;
    wire _3066;
    wire _3065;
    wire [2:0] _3064;
    reg _3072;
    wire _3062;
    wire _3061;
    wire _3059;
    wire _3060;
    wire _3058;
    wire _3057;
    wire _3056;
    wire [2:0] _3055;
    reg _3063;
    wire _3053;
    wire _3052;
    wire _3050;
    wire _3051;
    wire _3049;
    wire _3048;
    wire _3047;
    wire [2:0] _3046;
    reg _3054;
    wire _3044;
    wire _3043;
    wire _3041;
    wire _3042;
    wire _3040;
    wire _3039;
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
    wire [3:0] _4454;
    wire [7:0] _4456;
    wire [5:0] _4450;
    wire [7:0] _4452;
    wire [6:0] _4446;
    wire [7:0] _4448;
    wire [7:0] _4443;
    wire [7:0] _4442;
    reg [7:0] _4445;
    wire _4435;
    wire [7:0] _4449;
    wire _4434;
    wire [7:0] _4453;
    wire _4433;
    wire [7:0] _4457;
    wire _4420;
    wire f_a_tx_en;
    wire [7:0] _4458;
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
    wire [7:0] _4404;
    wire [7:0] _4403;
    wire [7:0] _4405;
    wire [7:0] _4401;
    wire [7:0] _4400;
    wire [7:0] _4399;
    wire [7:0] _4398;
    reg [7:0] _4402;
    wire [7:0] f_a_mask;
    wire [7:0] _6887;
    wire [7:0] _6888;
    wire [7:0] _6899;
    wire [7:0] _6901;
    wire [7:0] _6918;
    wire _4395;
    wire f_drive;
    wire _4397;
    wire [7:0] _6919;
    wire _162;
    wire _164;
    wire _2699;
    wire _2700;
    wire [6:0] _2695;
    wire _2696;
    wire [6:0] _2693;
    wire _2694;
    wire _2697;
    wire [31:0] _166;
    wire [31:0] _6880;
    wire [31:0] _4579;
    wire [30:0] _4577;
    wire [31:0] _4578;
    wire [31:0] _4580;
    wire [30:0] _4574;
    wire [31:0] _4575;
    wire [30:0] _4567;
    wire [31:0] _4568;
    wire [31:0] _4570;
    wire [30:0] _4564;
    wire [31:0] _4565;
    wire [30:0] _4557;
    wire [31:0] _4558;
    wire [31:0] _4560;
    wire [30:0] _4554;
    wire [31:0] _4555;
    wire [30:0] _4547;
    wire [31:0] _4548;
    wire [31:0] _4550;
    wire [30:0] _4544;
    wire [31:0] _4545;
    wire [30:0] _4537;
    wire [31:0] _4538;
    wire [31:0] _4540;
    wire [30:0] _4534;
    wire [31:0] _4535;
    wire [30:0] _4527;
    wire [31:0] _4528;
    wire [31:0] _4530;
    wire [30:0] _4524;
    wire [31:0] _4525;
    wire [30:0] _4517;
    wire [31:0] _4518;
    wire [31:0] _4520;
    wire [30:0] _4514;
    wire [31:0] _4515;
    wire [30:0] _4507;
    wire [31:0] _4508;
    wire [31:0] _4510;
    wire [30:0] _4504;
    wire [31:0] _4505;
    wire [7:0] _4498;
    wire [7:0] _4497;
    wire [7:0] _4496;
    wire [7:0] _4495;
    wire [7:0] _4494;
    wire [7:0] _4493;
    wire [7:0] _4492;
    wire [7:0] _4491;
    wire [7:0] _4490;
    wire [7:0] _4489;
    wire [7:0] _4488;
    wire [7:0] _4487;
    wire [7:0] _4486;
    wire [7:0] _4485;
    wire [7:0] _4484;
    wire [7:0] _4483;
    wire [3:0] _4480;
    wire [3:0] _4482;
    reg [7:0] _4499;
    wire [31:0] _4500;
    wire _4477;
    wire _4478;
    wire [31:0] _4582;
    wire [31:0] _4475;
    wire [31:0] _4583;
    wire [31:0] _167;
    reg [31:0] _4473;
    wire [31:0] _4501;
    wire _4502;
    wire [31:0] _4511;
    wire _4512;
    wire [31:0] _4521;
    wire _4522;
    wire [31:0] _4531;
    wire _4532;
    wire [31:0] _4541;
    wire _4542;
    wire [31:0] _4551;
    wire _4552;
    wire [31:0] _4561;
    wire _4562;
    wire [31:0] _4571;
    wire _4572;
    wire [31:0] _4581;
    wire [31:0] _6881;
    wire f_sw_match;
    wire _6883;
    wire _6885;
    wire _6874;
    wire _6875;
    wire _6877;
    wire _6879;
    wire [12:0] _4586;
    wire [12:0] _4587;
    wire [12:0] _4585;
    wire [12:0] _4588;
    wire [12:0] _168;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6870;
    wire _170;
    wire _6864;
    wire _6865;
    wire _6866;
    wire _6867;
    wire _6872;
    wire _4469;
    wire [1:0] _6856;
    wire [1:0] _6852;
    wire _6843;
    wire [1:0] _6845;
    wire _6842;
    wire [1:0] _6847;
    wire _6841;
    wire [1:0] _6849;
    wire [1:0] _6850;
    wire [7:0] _1758;
    wire _1760;
    wire _1751;
    wire [15:0] _1746;
    wire _1747;
    wire _1748;
    wire _1745;
    wire _1749;
    wire _1752;
    wire [3:0] _1742;
    wire _1744;
    wire _1753;
    wire _1740;
    wire _1736;
    wire _1737;
    wire _1734;
    wire _1738;
    wire _1741;
    wire _1732;
    wire [15:0] _1727;
    wire _1728;
    wire _1725;
    wire _1729;
    wire _1723;
    wire _1730;
    wire _1733;
    wire [1:0] _1722;
    reg _1754;
    wire _1721;
    wire _1755;
    wire [15:0] _1706;
    wire _1708;
    wire [16:0] _1701;
    wire [15:0] _1696;
    wire [15:0] _1694;
    wire [15:0] _1693;
    wire _1691;
    wire _1692;
    wire [15:0] _1695;
    wire [15:0] _1697;
    wire [16:0] _1698;
    wire [16:0] _1699;
    reg [16:0] _1702;
    wire _1703;
    wire _1704;
    wire [15:0] _1686;
    wire _1688;
    wire [13:0] _1678;
    wire [16:0] _1679;
    wire [15:0] _1675;
    wire [15:0] _1673;
    wire [15:0] _1672;
    wire _1670;
    wire _1671;
    wire [15:0] _1674;
    wire [15:0] _1676;
    wire [16:0] _1677;
    wire [16:0] _1680;
    reg [16:0] _1683;
    wire [16:0] _1668;
    wire _1684;
    wire _1685;
    wire _1689;
    wire _1705;
    wire [1:0] _1610;
    reg [15:0] _1665;
    wire _1667;
    wire _1709;
    wire [7:0] _1659;
    wire _1661;
    wire _1662;
    wire _1658;
    wire _1663;
    wire [7:0] _1652;
    wire [7:0] _1650;
    wire [7:0] _1651;
    wire [7:0] _1653;
    wire _1655;
    wire _1656;
    wire _1664;
    wire _1710;
    wire _1720;
    wire _1756;
    wire _1757;
    wire _1761;
    wire f_fire3;
    wire [7:0] _1179;
    wire _1181;
    wire _1167;
    wire _1163;
    wire _1164;
    wire _1161;
    wire _1165;
    wire _1168;
    wire [3:0] _1158;
    wire _1160;
    wire _1169;
    wire _1153;
    wire _1149;
    wire _1150;
    wire _1147;
    wire _1151;
    wire _1154;
    wire _1145;
    wire [15:0] _1140;
    wire _1141;
    wire _1135;
    wire _1142;
    wire _1133;
    wire _1143;
    wire _1146;
    wire [1:0] _1132;
    reg _1170;
    wire _1131;
    wire _1171;
    wire [15:0] _1015;
    wire _1017;
    wire [15:0] _1005;
    wire [15:0] _1003;
    wire [15:0] _1002;
    wire _1000;
    wire _1001;
    wire [15:0] _1004;
    wire [15:0] _1006;
    wire [16:0] _1007;
    wire [16:0] _1008;
    reg [16:0] _1011;
    wire _1012;
    wire _1013;
    wire [15:0] _995;
    wire _997;
    wire [16:0] _988;
    wire [15:0] _628;
    wire [15:0] _623;
    wire [15:0] _622;
    wire _620;
    wire _621;
    wire [15:0] _624;
    wire [15:0] _629;
    wire [16:0] _630;
    wire [16:0] _989;
    reg [16:0] _992;
    wire [16:0] _610;
    wire _993;
    wire _994;
    wire _998;
    wire _1014;
    wire [1:0] _596;
    reg [15:0] _606;
    wire _608;
    wire _1018;
    wire [7:0] _590;
    wire _592;
    wire _593;
    wire _580;
    wire _594;
    wire [7:0] _573;
    wire [7:0] _571;
    wire [7:0] _572;
    wire [7:0] _574;
    wire _576;
    wire [127:0] _557;
    wire _6831;
    wire [127:0] _6832;
    wire [2:0] _6823;
    wire [2:0] _6825;
    wire [2:0] _6819;
    wire _6814;
    wire [2:0] _6816;
    wire [7:0] _3181;
    wire _3183;
    wire _3184;
    wire _3179;
    wire _3180;
    wire f_unexp_now;
    wire _4592;
    wire _4593;
    wire _4595;
    wire _4596;
    wire _4591;
    wire _4589;
    wire _4597;
    wire _171;
    reg _3176;
    wire _3177;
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
    wire _680;
    wire _684;
    wire _678;
    wire _685;
    wire _673;
    wire [5:0] _668;
    wire [5:0] _4646;
    wire [5:0] _172;
    reg [5:0] f_pf_loc;
    wire [5:0] _4638;
    wire [5:0] _4637;
    wire [5:0] _4639;
    wire _4635;
    wire _4634;
    wire _4636;
    wire [5:0] _4640;
    wire [5:0] _4631;
    wire [5:0] _4630;
    wire [5:0] _4632;
    wire _4628;
    wire _4627;
    wire _4629;
    wire [5:0] _4633;
    wire _1714;
    wire _1713;
    wire _1715;
    wire _1716;
    wire _1717;
    wire [3:0] _1711;
    reg _1718;
    wire _1719;
    wire _4625;
    wire _4623;
    wire _4621;
    wire _1023;
    wire _1022;
    wire _1024;
    wire _1028;
    wire _1029;
    wire [3:0] _1020;
    reg _1123;
    wire _1124;
    wire _4620;
    wire _4622;
    wire _4624;
    wire _4626;
    wire [5:0] _4641;
    wire _4642;
    wire _4643;
    wire _4619;
    wire _4644;
    wire _4614;
    wire _4615;
    wire _4616;
    wire _4609;
    wire _4610;
    wire _4611;
    wire _4604;
    wire _4605;
    wire _4606;
    wire [5:0] _174;
    wire [5:0] _4613;
    wire [5:0] _4608;
    wire [5:0] _4603;
    wire [7:0] _1543;
    wire _1545;
    wire _1536;
    wire _1532;
    wire _1533;
    wire _1530;
    wire _1534;
    wire _1537;
    wire [3:0] _1527;
    wire _1529;
    wire _1538;
    wire _1525;
    wire _1521;
    wire _1522;
    wire _1519;
    wire _1523;
    wire _1526;
    wire _1517;
    wire [15:0] _1512;
    wire _1513;
    wire _1507;
    wire _1514;
    wire _1505;
    wire _1515;
    wire _1518;
    wire [1:0] _1504;
    reg _1539;
    wire _1503;
    wire _1540;
    wire _1496;
    wire _1495;
    wire _1497;
    wire _1498;
    wire _1499;
    wire [3:0] _1493;
    reg _1500;
    wire _1501;
    wire [15:0] _1488;
    wire _1490;
    wire [15:0] _1478;
    wire [15:0] _1476;
    wire [15:0] _1475;
    wire _1473;
    wire _1474;
    wire [15:0] _1477;
    wire [15:0] _1479;
    wire [16:0] _1480;
    wire [16:0] _1481;
    reg [16:0] _1484;
    wire _1485;
    wire _1486;
    wire [15:0] _1468;
    wire _1470;
    wire [16:0] _1461;
    wire [15:0] _1411;
    wire [15:0] _1406;
    wire [15:0] _1405;
    wire _1403;
    wire _1404;
    wire [15:0] _1407;
    wire [15:0] _1412;
    wire [16:0] _1413;
    wire [16:0] _1462;
    reg [16:0] _1465;
    wire [16:0] _1401;
    wire _1466;
    wire _1467;
    wire _1471;
    wire _1487;
    wire [1:0] _1397;
    reg [15:0] _1398;
    wire _1400;
    wire _1491;
    wire [7:0] _1391;
    wire _1393;
    wire _1394;
    wire _1390;
    wire _1395;
    wire [7:0] _1384;
    wire [7:0] _1382;
    wire [7:0] _1383;
    wire [7:0] _1385;
    wire _1387;
    wire _1388;
    wire _1396;
    wire _1492;
    wire _1502;
    wire _1541;
    wire _1542;
    wire _1546;
    wire f_fire2;
    wire [1:0] _1550;
    wire _1213;
    wire f_valid3;
    wire [7:0] _1203;
    wire f_valid2;
    wire [7:0] _1197;
    wire [7:0] _1191;
    wire [7:0] _1185;
    wire [7:0] _1186;
    wire [7:0] _1192;
    wire [7:0] _1198;
    wire [7:0] f_relevant;
    wire [7:0] _1205;
    wire _1207;
    wire _1208;
    wire f_amb_now;
    wire _1210;
    wire _1214;
    wire [7:0] _1177;
    wire [7:0] _4651;
    wire [7:0] _4652;
    wire _4648;
    wire [7:0] _4650;
    wire _4647;
    wire [7:0] _4653;
    wire [7:0] _4655;
    wire [7:0] _175;
    reg [7:0] _1176;
    wire [7:0] f_multi_eff;
    wire [7:0] _1377;
    wire _1379;
    wire _1370;
    wire _1366;
    wire _1367;
    wire _1364;
    wire _1368;
    wire _1371;
    wire [15:0] _1155;
    wire _4660;
    wire _4659;
    wire _4661;
    wire _4658;
    wire _4662;
    wire _4657;
    wire _4663;
    wire [14:0] _4656;
    wire [15:0] _4664;
    wire [15:0] _176;
    reg [15:0] _1157;
    wire [3:0] _1361;
    wire _1363;
    wire _1372;
    wire _1359;
    wire _1355;
    wire _1356;
    wire _1353;
    wire _1357;
    wire _1360;
    wire _1351;
    wire [15:0] _1346;
    wire _1347;
    wire _1341;
    wire _1348;
    wire _1339;
    wire _1349;
    wire _1352;
    wire [1:0] _1338;
    reg _1373;
    wire [1:0] _178;
    wire [1:0] _4665;
    wire [1:0] _179;
    reg [1:0] _1128;
    wire _1130;
    wire _1337;
    wire _1374;
    wire _4669;
    wire _4667;
    wire _4670;
    wire _4672;
    wire _4674;
    wire _180;
    reg _1122;
    wire [7:0] _5172;
    wire _5173;
    wire [7:0] _5138;
    wire [7:0] _5139;
    wire [15:0] _5140;
    wire [15:0] _5134;
    wire [14:0] _5132;
    wire [15:0] _5133;
    wire [15:0] _5135;
    wire [14:0] _5129;
    wire [15:0] _5130;
    wire [14:0] _5122;
    wire [15:0] _5123;
    wire [15:0] _5125;
    wire [14:0] _5119;
    wire [15:0] _5120;
    wire [14:0] _5112;
    wire [15:0] _5113;
    wire [15:0] _5115;
    wire [14:0] _5109;
    wire [15:0] _5110;
    wire [14:0] _5102;
    wire [15:0] _5103;
    wire [15:0] _5105;
    wire [14:0] _5099;
    wire [15:0] _5100;
    wire [14:0] _5092;
    wire [15:0] _5093;
    wire [15:0] _5095;
    wire [14:0] _5089;
    wire [15:0] _5090;
    wire [14:0] _5082;
    wire [15:0] _5083;
    wire [15:0] _5085;
    wire [14:0] _5079;
    wire [15:0] _5080;
    wire [14:0] _5072;
    wire [15:0] _5073;
    wire [15:0] _5075;
    wire [14:0] _5069;
    wire [15:0] _5070;
    wire [14:0] _5062;
    wire [15:0] _5063;
    wire [15:0] _5065;
    wire [14:0] _5059;
    wire [15:0] _5060;
    wire [15:0] _5055;
    wire [15:0] _5056;
    wire _5057;
    wire [15:0] _5066;
    wire _5067;
    wire [15:0] _5076;
    wire _5077;
    wire [15:0] _5086;
    wire _5087;
    wire [15:0] _5096;
    wire _5097;
    wire [15:0] _5106;
    wire _5107;
    wire [15:0] _5116;
    wire _5117;
    wire [15:0] _5126;
    wire _5127;
    wire [15:0] _5136;
    wire [7:0] _5050;
    wire [6:0] _5047;
    wire [7:0] _5049;
    wire [7:0] _5051;
    wire [6:0] _5044;
    wire [7:0] _5046;
    wire [6:0] _5037;
    wire [7:0] _5039;
    wire [7:0] _5041;
    wire [6:0] _5034;
    wire [7:0] _5036;
    wire [6:0] _5027;
    wire [7:0] _5029;
    wire [7:0] _5031;
    wire [6:0] _5024;
    wire [7:0] _5026;
    wire [6:0] _5017;
    wire [7:0] _5019;
    wire [7:0] _5021;
    wire [6:0] _5014;
    wire [7:0] _5016;
    wire [6:0] _5007;
    wire [7:0] _5009;
    wire [7:0] _5011;
    wire [6:0] _5004;
    wire [7:0] _5006;
    wire [6:0] _4997;
    wire [7:0] _4999;
    wire [7:0] _5001;
    wire [6:0] _4994;
    wire [7:0] _4996;
    wire [6:0] _4987;
    wire [7:0] _4989;
    wire [7:0] _4991;
    wire [6:0] _4984;
    wire [7:0] _4986;
    wire [6:0] _4977;
    wire [7:0] _4979;
    wire [7:0] _4981;
    wire [6:0] _4974;
    wire [7:0] _4976;
    reg [7:0] _4970;
    wire _4696;
    wire [7:0] _4971;
    wire [7:0] _4695;
    wire [7:0] _4972;
    wire _4973;
    wire [7:0] _4982;
    wire _4983;
    wire [7:0] _4992;
    wire _4993;
    wire [7:0] _5002;
    wire _5003;
    wire [7:0] _5012;
    wire _5013;
    wire [7:0] _5022;
    wire _5023;
    wire [7:0] _5032;
    wire _5033;
    wire [7:0] _5042;
    wire _5043;
    wire [7:0] _5052;
    wire [15:0] _5053;
    wire _4689;
    wire [15:0] _4692;
    wire _5144;
    wire [15:0] _5146;
    wire [15:0] _5142;
    wire [15:0] _5147;
    wire [15:0] _181;
    reg [15:0] _2712;
    wire _5163;
    wire _5159;
    wire _5157;
    wire _5158;
    wire _5160;
    wire _5155;
    wire _5161;
    wire _5165;
    wire _5167;
    wire _182;
    reg _4687;
    wire [15:0] _4693;
    reg [15:0] _5141;
    wire _5171;
    wire _5169;
    wire _5174;
    wire _4680;
    reg _4683;
    wire _4679;
    wire _4684;
    wire _5175;
    wire [1:0] _4675;
    wire _4677;
    wire _4678;
    wire _5177;
    wire _183;
    reg _1118;
    wire [15:0] _5184;
    wire [15:0] _5185;
    wire _5187;
    wire _5178;
    wire _5188;
    wire _5190;
    wire _5191;
    wire _5192;
    wire _5193;
    wire _5195;
    wire _5197;
    wire _184;
    reg _1115;
    wire [2:0] _186;
    wire [1:0] _1109;
    wire _1111;
    wire _1112;
    wire _1119;
    wire [15:0] _188;
    wire [15:0] _190;
    wire [15:0] _5235;
    wire [15:0] _5236;
    wire [15:0] _5237;
    wire _5239;
    wire _5210;
    wire _5211;
    wire _5213;
    wire _5214;
    wire _5215;
    wire _5216;
    wire _5218;
    wire _191;
    reg g_crc_bad;
    wire _5212;
    wire _5229;
    wire [5:0] _5227;
    wire _5228;
    wire _5230;
    wire _5231;
    wire _5232;
    wire _5233;
    wire _5234;
    wire _5222;
    wire _5220;
    wire _5219;
    wire _5221;
    wire _5223;
    wire _192;
    reg g_resid_chk;
    wire _5240;
    wire _5242;
    wire _5244;
    wire _193;
    reg _1108;
    wire _5248;
    wire _5246;
    wire _5249;
    wire _5251;
    wire _5253;
    wire _194;
    reg _1100;
    wire [15:0] _5260;
    wire [15:0] _5261;
    wire _5263;
    wire _5254;
    wire _5264;
    wire _5266;
    wire _5267;
    wire _5268;
    wire _5269;
    wire _5271;
    wire _5273;
    wire _195;
    reg _1097;
    wire [15:0] _197;
    wire [15:0] _199;
    wire [15:0] _5311;
    wire [15:0] _5312;
    wire [15:0] _5313;
    wire _5315;
    wire _5286;
    wire _5287;
    wire _5289;
    wire _5290;
    wire _5291;
    wire _5292;
    wire _5294;
    wire _200;
    reg g_crc_bad_0;
    wire _5288;
    wire _5305;
    wire _5304;
    wire _5306;
    wire _5307;
    wire _5308;
    wire _5309;
    wire _5310;
    wire _5298;
    wire _5296;
    wire _5295;
    wire _5297;
    wire _5299;
    wire _201;
    reg g_resid_chk_0;
    wire _5316;
    wire _5318;
    wire _5320;
    wire _202;
    reg _1094;
    wire [6:0] _204;
    wire [6:0] _1085;
    wire _1086;
    wire _1081;
    wire _1079;
    wire _1077;
    wire _1075;
    wire _1073;
    wire _1071;
    wire _1069;
    wire _5335;
    wire _5333;
    wire _5336;
    wire _5337;
    wire [7:0] _5384;
    wire [7:0] _5386;
    wire [7:0] _205;
    reg [7:0] _1067;
    wire _1068;
    wire _1070;
    wire _1072;
    wire _1074;
    wire _1076;
    wire _1078;
    wire _1080;
    wire _1082;
    wire _5327;
    wire _5326;
    wire _5328;
    wire _5323;
    wire _5322;
    wire _5324;
    wire _5329;
    wire _5330;
    wire _5331;
    wire _5388;
    wire _206;
    reg _1064;
    wire _1083;
    wire _1060;
    wire _1058;
    wire _1056;
    wire _1054;
    wire _1052;
    wire _1050;
    wire _1048;
    wire _1047;
    wire _1049;
    wire _1051;
    wire _1053;
    wire _1055;
    wire _1057;
    wire _1059;
    wire _1061;
    wire _208;
    wire f_flag6;
    wire [5:0] _5426;
    wire [5:0] _5424;
    wire [5:0] _5427;
    wire [5:0] _5420;
    wire [5:0] _5421;
    wire _5416;
    wire _5410;
    wire _5411;
    wire _5399;
    wire _5398;
    wire _5400;
    wire _5393;
    wire _5394;
    wire _5401;
    wire _5390;
    wire _5389;
    wire _5391;
    wire _5392;
    wire _5403;
    wire _209;
    reg _5397;
    wire _5412;
    wire _5409;
    wire _5413;
    wire _5406;
    wire _5407;
    wire _5150;
    wire _5148;
    wire _5149;
    wire _5151;
    reg _5154;
    wire _5404;
    wire _5405;
    wire _5408;
    wire _5414;
    wire _210;
    wire _5417;
    wire _5415;
    wire _5418;
    wire [5:0] _5429;
    reg [5:0] _5432;
    wire [5:0] f_rx_rc;
    wire _4174;
    wire _4191;
    wire _213;
    wire _4192;
    wire _4177;
    wire _4175;
    wire _5439;
    wire _5435;
    wire _5433;
    wire _5434;
    wire _5436;
    wire _5440;
    wire f_rx_push;
    wire _4176;
    wire _4178;
    wire _5422;
    wire [5:0] _5428;
    wire [5:0] _5441;
    reg [5:0] _5444;
    wire [5:0] f_rx_used;
    wire _1046;
    wire _1042;
    wire [6:0] _5464;
    wire [7:0] _5465;
    wire [3:0] _5460;
    wire [7:0] _5461;
    wire [5:0] _5457;
    wire [7:0] _5458;
    wire [6:0] _5454;
    wire [7:0] _5455;
    wire [1:0] _4439;
    wire _4437;
    wire [1:0] _4440;
    reg [7:0] _5463;
    wire [7:0] _5466;
    wire _5452;
    wire _5451;
    wire _5450;
    wire _5449;
    wire _5448;
    wire _5447;
    wire _5446;
    wire _5445;
    wire [7:0] _5453;
    wire [7:0] _4967;
    reg [7:0] _5467;
    wire [7:0] _5468;
    wire [7:0] _216;
    reg [7:0] f_tx_sr;
    wire _1038;
    wire [7:0] _218;
    wire [7:0] _5481;
    wire [7:0] _220;
    wire _222;
    wire [7:0] _5482;
    wire [7:0] _5479;
    wire [1:0] _5475;
    wire [1:0] _5474;
    wire [1:0] _5476;
    wire [1:0] _5472;
    wire [1:0] _5471;
    wire [1:0] _5470;
    wire [1:0] _5469;
    reg [1:0] _5473;
    wire [1:0] _5477;
    reg [7:0] _5483;
    wire [7:0] _5484;
    wire [7:0] _223;
    reg [7:0] _1032;
    wire _1034;
    wire f_tx_head_mark;
    wire _5491;
    wire _5493;
    wire _5488;
    wire _5486;
    wire _5489;
    wire _5490;
    wire _5494;
    wire _224;
    reg f_tx_last;
    wire _1330;
    wire _1329;
    wire _1331;
    wire _1332;
    wire _1333;
    wire [3:0] _1327;
    reg _1334;
    wire _1335;
    wire [15:0] _1322;
    wire _1324;
    wire [15:0] _1312;
    wire [15:0] _1310;
    wire [15:0] _1309;
    wire _1307;
    wire _1308;
    wire [15:0] _1311;
    wire [15:0] _1313;
    wire [16:0] _1314;
    wire [16:0] _1315;
    reg [16:0] _1318;
    wire _1319;
    wire _1320;
    wire [15:0] _1302;
    wire _1304;
    wire [16:0] _1295;
    wire [15:0] _1245;
    wire [15:0] _1240;
    wire [15:0] _1239;
    wire _1237;
    wire _1238;
    wire [15:0] _1241;
    wire [15:0] _1246;
    wire [16:0] _1247;
    wire [16:0] _1296;
    reg [16:0] _1299;
    wire [16:0] _1235;
    wire _1300;
    wire _1301;
    wire _1305;
    wire _1321;
    wire [15:0] _5526;
    wire _5519;
    wire [15:0] _5520;
    wire [15:0] _5516;
    wire _5512;
    wire _5513;
    wire _5514;
    wire [15:0] _5517;
    wire _5509;
    wire _5510;
    wire [15:0] _5521;
    wire _5504;
    wire _5505;
    wire [15:0] _5527;
    wire [15:0] _5529;
    wire [15:0] _225;
    reg [15:0] _605;
    wire _1596;
    wire [2:0] _1598;
    wire _1593;
    wire [2:0] _1595;
    wire _1599;
    wire [2:0] _1600;
    wire _1588;
    wire [2:0] _1590;
    wire _1585;
    wire [2:0] _1587;
    wire _1591;
    wire [2:0] _1592;
    wire _1601;
    wire [2:0] _1602;
    wire _1578;
    wire [2:0] _1580;
    wire _1575;
    wire [2:0] _1577;
    wire _1581;
    wire [2:0] _1582;
    wire _1570;
    wire [2:0] _1572;
    wire [1:0] _5530;
    wire _5532;
    wire _5533;
    wire [127:0] _5534;
    wire [127:0] _226;
    reg [127:0] f_shadow3;
    wire [127:0] _1564;
    wire [7:0] _1565;
    wire [7:0] _1559;
    wire [7:0] _1558;
    wire _1556;
    wire _1557;
    wire [7:0] _1560;
    wire [7:0] _1566;
    wire _1567;
    wire [2:0] _1569;
    wire _1573;
    wire [2:0] _1574;
    wire _1583;
    wire [2:0] _1584;
    wire _1603;
    wire [2:0] _1604;
    reg [2:0] f_adjage3;
    wire _1452;
    wire [2:0] _1454;
    wire _1449;
    wire [2:0] _1451;
    wire _1455;
    wire [2:0] _1456;
    wire _1444;
    wire [2:0] _1446;
    wire _1441;
    wire [2:0] _1443;
    wire _1447;
    wire [2:0] _1448;
    wire _1457;
    wire [2:0] _1458;
    wire _1434;
    wire [2:0] _1436;
    wire _1431;
    wire [2:0] _1433;
    wire _1437;
    wire [2:0] _1438;
    wire _1426;
    wire [2:0] _1428;
    wire [7:0] _1421;
    wire [7:0] _1419;
    wire [1:0] _5535;
    wire _5537;
    wire _5538;
    wire [127:0] _5539;
    wire [127:0] _227;
    reg [127:0] f_shadow2;
    wire _5542;
    wire [127:0] _5543;
    wire [127:0] _5544;
    wire _5540;
    wire [127:0] _5545;
    wire [127:0] _228;
    reg [127:0] _561;
    wire [7:0] _1418;
    wire _1416;
    wire _1417;
    wire [7:0] _1420;
    wire [7:0] _1422;
    wire _1423;
    wire [2:0] _1425;
    wire _1429;
    wire [2:0] _1430;
    wire _1439;
    wire [2:0] _1440;
    wire _1459;
    wire [2:0] _1460;
    reg [2:0] f_adjage2;
    wire _1286;
    wire [2:0] _1288;
    wire _1283;
    wire [2:0] _1285;
    wire _1289;
    wire [2:0] _1290;
    wire _1278;
    wire [2:0] _1280;
    wire _1275;
    wire [2:0] _1277;
    wire _1281;
    wire [2:0] _1282;
    wire _1291;
    wire [2:0] _1292;
    wire _1268;
    wire [2:0] _1270;
    wire _1265;
    wire [2:0] _1267;
    wire _1271;
    wire [2:0] _1272;
    wire _1260;
    wire [2:0] _1262;
    wire [7:0] _1255;
    wire [7:0] _1253;
    wire [1:0] _5546;
    wire _5548;
    wire _5549;
    wire [127:0] _5550;
    wire [127:0] _229;
    reg [127:0] f_shadow1;
    wire _5553;
    wire [127:0] _5554;
    wire [127:0] _5555;
    wire _5551;
    wire [127:0] _5556;
    wire [127:0] _230;
    reg [127:0] _564;
    wire [7:0] _1252;
    wire _1250;
    wire _1251;
    wire [7:0] _1254;
    wire [7:0] _1256;
    wire _1257;
    wire [2:0] _1259;
    wire _1263;
    wire [2:0] _1264;
    wire _1273;
    wire [2:0] _1274;
    wire _1293;
    wire [2:0] _1294;
    reg [2:0] f_adjage1;
    wire _977;
    wire [2:0] _978;
    wire [2:0] _974;
    wire [2:0] _971;
    wire _5558;
    wire [2:0] _5560;
    wire _5557;
    wire [2:0] _5561;
    wire [2:0] _231;
    reg [2:0] f_tage0;
    wire _966;
    wire _967;
    wire _961;
    wire _968;
    wire _969;
    wire [2:0] _972;
    wire _958;
    wire _959;
    wire _957;
    wire _960;
    wire [2:0] _975;
    wire _954;
    wire _953;
    wire _955;
    wire _956;
    wire [2:0] _979;
    wire _950;
    wire _951;
    wire [2:0] _980;
    wire _948;
    wire [2:0] _981;
    wire _943;
    wire [2:0] _944;
    wire [2:0] _940;
    wire [2:0] _937;
    wire _5563;
    wire [2:0] _5565;
    wire _5562;
    wire [2:0] _5566;
    wire [2:0] _232;
    reg [2:0] f_tage1;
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
    wire _982;
    wire [2:0] _983;
    wire _907;
    wire [2:0] _908;
    wire [2:0] _904;
    wire [2:0] _901;
    wire _5568;
    wire [2:0] _5570;
    wire _5567;
    wire [2:0] _5571;
    wire [2:0] _233;
    reg [2:0] f_tage2;
    wire _896;
    wire _897;
    wire _891;
    wire _898;
    wire _899;
    wire [2:0] _902;
    wire _888;
    wire _889;
    wire _887;
    wire _890;
    wire [2:0] _905;
    wire _884;
    wire _883;
    wire _885;
    wire _886;
    wire [2:0] _909;
    wire _880;
    wire _881;
    wire [2:0] _910;
    wire _878;
    wire [2:0] _911;
    wire _873;
    wire [2:0] _874;
    wire [2:0] _870;
    wire [2:0] _867;
    wire _5573;
    wire [2:0] _5575;
    wire _5572;
    wire [2:0] _5576;
    wire [2:0] _234;
    reg [2:0] f_tage3;
    wire _862;
    wire _863;
    wire _857;
    wire _864;
    wire _865;
    wire [2:0] _868;
    wire _854;
    wire _855;
    wire _853;
    wire _856;
    wire [2:0] _871;
    wire _850;
    wire _849;
    wire _851;
    wire _852;
    wire [2:0] _875;
    wire _846;
    wire _847;
    wire [2:0] _876;
    wire _844;
    wire [2:0] _877;
    wire _912;
    wire [2:0] _913;
    wire _984;
    wire [2:0] _985;
    wire _835;
    wire [2:0] _836;
    wire [2:0] _832;
    wire [2:0] _829;
    wire _5578;
    wire [2:0] _5580;
    wire _5577;
    wire [2:0] _5581;
    wire [2:0] _235;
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
    wire [2:0] _837;
    wire _808;
    wire _809;
    wire [2:0] _838;
    wire _806;
    wire [2:0] _839;
    wire _801;
    wire [2:0] _802;
    wire [2:0] _798;
    wire [2:0] _795;
    wire _5583;
    wire [2:0] _5585;
    wire _5582;
    wire [2:0] _5586;
    wire [2:0] _236;
    reg [2:0] f_tage5;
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
    wire _840;
    wire [2:0] _841;
    wire _765;
    wire [2:0] _766;
    wire [2:0] _762;
    wire [2:0] _759;
    wire _5588;
    wire [2:0] _5590;
    wire _5587;
    wire [2:0] _5591;
    wire [2:0] _237;
    reg [2:0] f_tage6;
    wire _754;
    wire _755;
    wire _749;
    wire _756;
    wire _757;
    wire [2:0] _760;
    wire _746;
    wire _747;
    wire _745;
    wire _748;
    wire [2:0] _763;
    wire _742;
    wire _741;
    wire _743;
    wire _744;
    wire [2:0] _767;
    wire _738;
    wire _739;
    wire [2:0] _768;
    wire _736;
    wire [2:0] _769;
    wire _731;
    wire [2:0] _732;
    wire [2:0] _728;
    wire [2:0] _725;
    wire _5593;
    wire [2:0] _5595;
    wire _5592;
    wire [2:0] _5596;
    wire [2:0] _238;
    reg [2:0] f_tage7;
    wire _708;
    wire _709;
    wire _703;
    wire _710;
    wire _723;
    wire [2:0] _726;
    wire _700;
    wire _701;
    wire _699;
    wire _702;
    wire [2:0] _729;
    wire _696;
    wire _695;
    wire _697;
    wire _698;
    wire [2:0] _733;
    wire _642;
    wire _643;
    wire [2:0] _734;
    wire [7:0] _638;
    wire [7:0] _636;
    wire [63:0] _5603;
    wire [63:0] _5602;
    wire [63:0] _5604;
    wire [63:0] _5601;
    wire [127:0] _5605;
    wire _5599;
    wire [127:0] _5600;
    wire [127:0] _5606;
    wire _5597;
    wire [127:0] _5607;
    wire [127:0] _239;
    reg [127:0] _567;
    wire [7:0] _635;
    wire _633;
    wire _634;
    wire [7:0] _637;
    wire [7:0] _639;
    wire _640;
    wire [2:0] _735;
    wire _770;
    wire [2:0] _771;
    wire _842;
    wire [2:0] _843;
    wire _986;
    wire [2:0] _987;
    reg [2:0] f_adjage0;
    reg [2:0] _5523;
    wire [2:0] _5525;
    wire [15:0] _6746;
    wire _6742;
    wire [15:0] _6743;
    wire [15:0] _6739;
    wire _6735;
    wire _6736;
    wire [8:0] _720;
    wire _721;
    wire [5:0] _718;
    wire [5:0] _717;
    wire _719;
    wire [8:0] _712;
    wire [8:0] _5608;
    wire [8:0] _5609;
    wire [8:0] _5611;
    wire [8:0] _240;
    reg [8:0] _713;
    wire [2:0] _714;
    wire _716;
    reg f_tick;
    wire _6737;
    wire [15:0] _6740;
    wire [2:0] _5613;
    wire [2:0] _5614;
    wire [2:0] _5616;
    wire [2:0] _241;
    reg [2:0] f_ent_rst;
    wire _6732;
    wire [1:0] _689;
    wire _691;
    wire _692;
    wire _687;
    wire _693;
    wire [1:0] _650;
    wire _652;
    wire _653;
    wire _647;
    wire _243;
    wire _645;
    wire _648;
    wire _654;
    wire f_pre_fix;
    wire _6733;
    wire [15:0] _6744;
    wire [2:0] _5622;
    wire [2:0] _5623;
    wire [2:0] _5625;
    wire [2:0] _5626;
    wire [2:0] _244;
    reg [2:0] f_pf_got;
    wire [1:0] _6725;
    wire _6727;
    wire _6714;
    wire _2661;
    wire _2662;
    wire _2656;
    wire _2653;
    wire _2654;
    wire _2650;
    wire _2651;
    wire _6710;
    wire _6708;
    wire _2604;
    wire _2599;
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
    wire _5657;
    wire _5658;
    wire _245;
    reg _5629;
    wire _5670;
    wire _5668;
    wire _5669;
    reg _5671;
    wire _5672;
    wire _5673;
    wire _5665;
    wire _5662;
    wire _5659;
    wire _5660;
    wire _5663;
    wire _5664;
    wire _5666;
    wire _5674;
    wire _5676;
    wire _5678;
    wire _5680;
    wire _5682;
    wire _246;
    reg f_lane0_out;
    wire _2758;
    wire _2759;
    wire _2752;
    wire _2753;
    wire _2749;
    wire _248;
    wire _2746;
    wire _2747;
    wire _2748;
    wire _2750;
    wire _2754;
    wire _2755;
    wire _2760;
    wire [1:0] _6628;
    wire _2350;
    wire _2347;
    wire [13:0] _2338;
    wire [15:0] _2339;
    wire [14:0] _2335;
    wire [15:0] _2336;
    wire [15:0] _2340;
    wire [14:0] _2332;
    wire [15:0] _2333;
    wire _2330;
    wire [15:0] _2341;
    reg [15:0] _2344;
    wire _2345;
    wire _2329;
    wire _2346;
    wire _2321;
    wire [17:0] _2298;
    wire [18:0] _2294;
    wire [18:0] _2292;
    reg [18:0] _2295;
    wire _2296;
    wire _2297;
    wire [18:0] _2299;
    wire [17:0] _2290;
    wire _2288;
    wire _2289;
    wire [18:0] _2291;
    wire _2300;
    wire [17:0] _2285;
    wire _2280;
    wire _2279;
    wire _2281;
    wire [16:0] _2275;
    wire _2268;
    wire [1:0] _2269;
    wire [3:0] _2270;
    wire [7:0] _2271;
    wire [15:0] _2272;
    wire [16:0] _2273;
    wire [16:0] _2266;
    wire [16:0] _2274;
    wire _2259;
    wire _6615;
    wire _6612;
    wire _6613;
    wire _6614;
    wire _2324;
    wire _2325;
    wire [15:0] _2265;
    wire [15:0] _6598;
    wire [15:0] _6599;
    wire [15:0] _6600;
    wire [15:0] _6602;
    wire [15:0] _6604;
    wire _5714;
    wire [16:0] _5706;
    reg [16:0] _5709;
    wire [16:0] _5701;
    wire [16:0] _5700;
    wire [16:0] _5702;
    reg [16:0] _5705;
    wire [7:0] _250;
    wire [8:0] _5718;
    wire [7:0] _5720;
    wire [7:0] _5721;
    wire [7:0] _5722;
    wire [7:0] _5724;
    wire [7:0] _251;
    reg [7:0] _5691;
    wire [8:0] _5717;
    wire [8:0] _5719;
    wire _5725;
    wire _5726;
    wire _5727;
    wire _5729;
    wire _252;
    reg g_extra;
    wire [16:0] _5710;
    wire [16:0] _5696;
    wire _5711;
    wire _5694;
    wire _5693;
    wire _5695;
    wire _5712;
    wire _5715;
    wire _5692;
    wire _5716;
    wire [15:0] _6606;
    wire _5687;
    wire _6595;
    wire _6588;
    wire _3424;
    wire _3394;
    wire [2:0] _254;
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
    wire [7:0] _5745;
    wire [7:0] _5746;
    wire [7:0] _255;
    reg [7:0] g_lim;
    wire [15:0] _2394;
    wire [15:0] _257;
    wire [14:0] _5258;
    wire [15:0] _5259;
    wire [15:0] _5747;
    wire [15:0] _5748;
    wire [15:0] _5749;
    wire [15:0] _5751;
    wire [15:0] _258;
    reg [15:0] g_sr;
    wire [3:0] _5737;
    wire [3:0] _260;
    wire _5738;
    wire [3:0] _5739;
    wire [7:0] _5741;
    wire [7:0] _5735;
    wire [7:0] _5742;
    wire [15:0] _5743;
    wire _5744;
    wire _5772;
    wire [5:0] _5758;
    wire _5759;
    wire [9:0] _5754;
    wire _5756;
    wire _5752;
    wire _262;
    wire _5753;
    wire _5757;
    wire _5760;
    wire _5762;
    wire _5763;
    wire _5764;
    wire _5765;
    wire _5766;
    wire _5768;
    wire _5770;
    wire _263;
    reg g_len_cap;
    wire _5773;
    wire _5775;
    wire _264;
    reg g_len_known;
    wire [15:0] _2395;
    wire [15:0] _6539;
    wire [15:0] _6540;
    wire [15:0] _6541;
    wire _6514;
    wire _5653;
    wire _5652;
    wire _5651;
    wire _5650;
    wire _5649;
    wire _5648;
    wire _5647;
    wire _5643;
    wire _5642;
    wire _5641;
    wire _5640;
    wire _5639;
    wire _5638;
    wire _5637;
    wire _5784;
    wire _5786;
    wire _5788;
    wire _265;
    reg _2603;
    wire [7:0] _5792;
    wire [7:0] _266;
    reg [7:0] _5791;
    wire [7:0] _267;
    wire _5630;
    wire _5631;
    wire [7:0] _5632;
    wire _268;
    wire _3399;
    wire [5:0] _6415;
    wire [5:0] _6413;
    wire [5:0] _6416;
    wire _2870;
    wire _4769;
    wire _4766;
    wire _270;
    wire _4767;
    wire _6409;
    wire _2901;
    wire _2902;
    wire _2137;
    wire [2:0] _2131;
    wire _2126;
    wire g_tx_bit;
    wire _2127;
    wire _2128;
    wire _2129;
    wire [2:0] _2132;
    wire _2134;
    wire _2135;
    wire _2100;
    wire _2136;
    wire _2138;
    reg _2141;
    wire _2093;
    wire [5:0] _2084;
    wire _2085;
    wire _2086;
    wire [9:0] _2080;
    wire _2082;
    wire _2083;
    wire _2087;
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
    wire _5823;
    wire _5824;
    wire _271;
    reg _5795;
    wire _5836;
    wire _5834;
    wire _5835;
    reg _5837;
    wire _5838;
    wire _5839;
    wire _5831;
    wire _5828;
    wire _5825;
    wire _5826;
    wire _5829;
    wire _5830;
    wire _5832;
    wire _5840;
    wire _5842;
    wire _5844;
    wire _5846;
    wire _5848;
    wire _272;
    reg f_lane1_out;
    wire _2819;
    wire _2820;
    wire _2032;
    wire _2029;
    wire [13:0] _2020;
    wire [15:0] _2021;
    wire [14:0] _2017;
    wire [15:0] _2018;
    wire [15:0] _2022;
    wire [14:0] _2014;
    wire [15:0] _2015;
    wire _2012;
    wire [15:0] _2023;
    reg [15:0] _2026;
    wire _2027;
    wire _2011;
    wire _2028;
    wire _2003;
    wire [17:0] _1980;
    wire [18:0] _1974;
    reg [18:0] _1977;
    wire _1978;
    wire _1979;
    wire [18:0] _1981;
    wire [17:0] _1972;
    wire _1970;
    wire _1971;
    wire [18:0] _1973;
    wire _1982;
    wire [17:0] _1967;
    wire _1962;
    wire _1961;
    wire _1963;
    wire [16:0] _1957;
    wire _1950;
    wire [1:0] _1951;
    wire [3:0] _1952;
    wire [7:0] _1953;
    wire [15:0] _1954;
    wire [16:0] _1955;
    wire [16:0] _1948;
    wire [16:0] _1956;
    wire _1941;
    wire _6322;
    wire _6319;
    wire _6320;
    wire _6321;
    wire _2006;
    wire _2007;
    wire [15:0] _1947;
    wire [15:0] _6305;
    wire [15:0] _6306;
    wire [15:0] _6307;
    wire [15:0] _6309;
    wire [15:0] _6311;
    wire _5880;
    wire [16:0] _5872;
    reg [16:0] _5875;
    wire [16:0] _5866;
    wire [16:0] _5868;
    reg [16:0] _5871;
    wire [7:0] _274;
    wire [8:0] _5884;
    wire [7:0] _5886;
    wire [7:0] _5887;
    wire [7:0] _5888;
    wire [7:0] _5890;
    wire [7:0] _275;
    reg [7:0] _5857;
    wire [8:0] _5883;
    wire [8:0] _5885;
    wire _5891;
    wire _5892;
    wire _5893;
    wire _5895;
    wire _276;
    reg g_extra_0;
    wire [16:0] _5876;
    wire [16:0] _5862;
    wire _5877;
    wire _5860;
    wire _5859;
    wire _5861;
    wire _5878;
    wire _5881;
    wire _5858;
    wire _5882;
    wire [15:0] _6313;
    wire _5853;
    wire _6302;
    wire _6295;
    wire _3431;
    wire _3405;
    wire [2:0] _278;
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
    wire [7:0] _5911;
    wire [7:0] _5912;
    wire [7:0] _279;
    reg [7:0] g_lim_0;
    wire [15:0] _2076;
    wire [15:0] _281;
    wire [14:0] _5182;
    wire [15:0] _5183;
    wire [15:0] _5913;
    wire [15:0] _5914;
    wire [15:0] _5915;
    wire [15:0] _5917;
    wire [15:0] _282;
    reg [15:0] g_sr_0;
    wire [3:0] _5903;
    wire [3:0] _284;
    wire _5904;
    wire [3:0] _5905;
    wire [7:0] _5907;
    wire [5:0] _286;
    wire [7:0] _5901;
    wire [7:0] _5908;
    wire [15:0] _5909;
    wire _5910;
    wire _5938;
    wire [5:0] _5924;
    wire _5925;
    wire [9:0] _5920;
    wire _5922;
    wire _5918;
    wire _288;
    wire _5919;
    wire _5923;
    wire _5926;
    wire _5928;
    wire _5929;
    wire _5930;
    wire _5931;
    wire _5932;
    wire _5934;
    wire _5936;
    wire _289;
    reg g_len_cap_0;
    wire _5939;
    wire _5941;
    wire _290;
    reg g_len_known_0;
    wire [15:0] _2077;
    wire [15:0] _6246;
    wire [15:0] _6247;
    wire [15:0] _6248;
    wire _6221;
    wire _5819;
    wire _5818;
    wire _5817;
    wire _5816;
    wire _5815;
    wire _5814;
    wire _5813;
    wire _5809;
    wire _5808;
    wire _5807;
    wire _5806;
    wire _5805;
    wire _5804;
    wire _5803;
    wire [7:0] _2738;
    wire [7:0] _2737;
    wire [7:0] _2736;
    wire [7:0] _2735;
    wire [7:0] _2734;
    wire [7:0] _2733;
    wire [7:0] _2732;
    wire [7:0] _2731;
    wire [7:0] _2730;
    wire [7:0] _2729;
    wire [7:0] _2728;
    wire [7:0] _2727;
    wire [7:0] _2726;
    wire [7:0] _2725;
    wire [7:0] _2724;
    wire [127:0] _292;
    wire [7:0] _2723;
    reg [11:0] _2499;
    wire [11:0] _2668;
    wire [11:0] _5942;
    wire [11:0] _5943;
    wire [11:0] _293;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2669;
    wire [11:0] _2665;
    wire [11:0] _5944;
    wire [11:0] _5945;
    wire [11:0] _294;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2666;
    wire _1867;
    wire [11:0] _296;
    wire [12:0] _1855;
    wire _1861;
    wire _1862;
    wire _5949;
    wire _5950;
    wire _297;
    reg _2716;
    wire _5956;
    wire _5957;
    wire _299;
    wire _5951;
    wire _300;
    reg _5948;
    wire _5953;
    wire _2641;
    wire _2642;
    wire _2638;
    wire _2639;
    wire _2640;
    wire _2643;
    wire f_pkt_gh;
    wire _5954;
    wire _5958;
    wire _5960;
    wire _5962;
    wire _5964;
    wire _301;
    reg _2646;
    wire _5965;
    wire _302;
    wire _1863;
    wire _1864;
    wire _1865;
    wire _304;
    wire _1866;
    wire _1868;
    wire [11:0] _5966;
    wire [11:0] _305;
    reg [11:0] _2498;
    wire [11:0] _2667;
    wire [11:0] _2670;
    wire [11:0] _2671;
    wire [3:0] _5967;
    wire [3:0] _306;
    reg [3:0] _2722;
    reg [7:0] _2739;
    wire _2633;
    wire _2634;
    wire _2186;
    wire _2187;
    wire [12:0] _2181;
    wire [11:0] _308;
    wire [12:0] _2180;
    wire [12:0] f_pkt_addr1;
    wire _2183;
    wire _2184;
    wire [11:0] _310;
    wire [11:0] _5980;
    wire [11:0] _5981;
    wire [11:0] _5978;
    wire _5976;
    wire [11:0] _5979;
    wire _2172;
    wire f_pkt_wr1;
    wire _5969;
    wire _5971;
    wire _5973;
    wire _311;
    reg f_pkt_wv1;
    wire _2148;
    wire _2174;
    wire _2143;
    wire f_pkt_push1;
    wire _2175;
    wire f_pkt_acc1;
    wire [11:0] _5982;
    wire [11:0] _5984;
    wire [11:0] _312;
    reg [11:0] _2178;
    wire _2179;
    wire _2185;
    wire _2188;
    wire _2630;
    wire _2625;
    wire _2620;
    wire _5992;
    wire _5994;
    wire _313;
    reg _2618;
    wire _2614;
    wire _2615;
    wire _2619;
    wire _2621;
    wire _2626;
    wire _2631;
    wire f_pkt_tx_req1;
    wire _2635;
    wire _6018;
    wire [6:0] _1856;
    wire _5998;
    wire [6:0] _315;
    wire _5996;
    wire _5999;
    wire [6:0] _6001;
    wire [6:0] _6002;
    wire [6:0] _316;
    reg [6:0] _1858;
    wire [12:0] _1860;
    wire _2482;
    wire _2483;
    wire [12:0] _2477;
    wire [11:0] _318;
    wire [12:0] _2476;
    wire [12:0] f_pkt_addr0;
    wire _2479;
    wire _2480;
    wire [11:0] _320;
    wire [11:0] _6008;
    wire [11:0] _6005;
    wire _6003;
    wire [11:0] _6006;
    wire [11:0] _6009;
    wire [11:0] _6011;
    wire [11:0] _321;
    reg [11:0] _2474;
    wire _2475;
    wire _2481;
    wire _2484;
    wire [1:0] _6014;
    wire [1:0] _6016;
    wire [1:0] _322;
    reg [1:0] _2170;
    wire _2468;
    wire _2166;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2466;
    wire _2470;
    wire _2461;
    wire f_pkt_push0;
    wire _2471;
    wire f_pkt_acc0;
    wire _6020;
    wire _6022;
    wire _323;
    reg f_pkt_wv0;
    wire _2607;
    wire _2608;
    wire _2611;
    wire _2612;
    wire _2613;
    wire f_pkt_g1;
    wire _6023;
    wire _6025;
    wire _6027;
    wire _324;
    reg _2629;
    wire [7:0] _6031;
    wire [7:0] _325;
    reg [7:0] _6030;
    wire [7:0] _326;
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
    wire _4907;
    wire _4908;
    reg [8:0] _4909;
    wire _4901;
    wire _4902;
    reg [8:0] _4903;
    wire _4895;
    wire _4896;
    reg [8:0] _4897;
    wire _4889;
    wire _4890;
    reg [8:0] _4891;
    wire _4883;
    wire _4884;
    reg [8:0] _4885;
    wire _4877;
    wire _4878;
    reg [8:0] _4879;
    wire _4871;
    wire _4872;
    reg [8:0] _4873;
    wire _4865;
    wire _4866;
    reg [8:0] _4867;
    wire _4859;
    wire _4860;
    reg [8:0] _4861;
    wire _4853;
    wire _4854;
    reg [8:0] _4855;
    wire _4847;
    wire _4848;
    reg [8:0] _4849;
    wire _4841;
    wire _4842;
    reg [8:0] _4843;
    wire _4835;
    wire _4836;
    reg [8:0] _4837;
    wire _4829;
    wire _4830;
    reg [8:0] _4831;
    wire _4823;
    wire _4824;
    reg [8:0] _4825;
    wire _4817;
    wire _4818;
    reg [8:0] _4819;
    wire _4811;
    wire _4812;
    reg [8:0] _4813;
    wire _4805;
    wire _4806;
    reg [8:0] _4807;
    wire _4799;
    wire _4800;
    reg [8:0] _4801;
    wire _4793;
    wire _4794;
    reg [8:0] _4795;
    wire _4787;
    wire _4788;
    reg [8:0] _4789;
    wire _4781;
    wire _4782;
    reg [8:0] _4783;
    wire [4:0] _6033;
    wire [4:0] _6034;
    wire [4:0] _327;
    reg [4:0] _4773;
    wire _4775;
    wire _4776;
    wire _6041;
    wire [7:0] _6042;
    wire [7:0] _6040;
    wire [7:0] _6043;
    wire [7:0] _328;
    reg [7:0] _6039;
    wire [7:0] _6118;
    wire [7:0] _6051;
    wire [7:0] _6049;
    wire [7:0] _6052;
    wire [7:0] _6053;
    wire [7:0] _329;
    reg [7:0] _6048;
    wire _4749;
    wire [7:0] _4751;
    wire _4747;
    wire [7:0] _4748;
    wire [7:0] _4752;
    wire [1:0] _4742;
    wire [7:0] _4744;
    wire [1:0] _4740;
    wire [7:0] _4741;
    wire [7:0] _4745;
    wire [2:0] _4735;
    wire [7:0] _4737;
    wire [2:0] _4733;
    wire [7:0] _4734;
    wire [7:0] _4738;
    wire [3:0] _4728;
    wire [7:0] _4730;
    wire [3:0] _4726;
    wire [7:0] _4727;
    wire [7:0] _4731;
    wire [4:0] _4721;
    wire [7:0] _4723;
    wire [4:0] _4719;
    wire [7:0] _4720;
    wire [7:0] _4724;
    wire [5:0] _4714;
    wire [7:0] _4716;
    wire [5:0] _4712;
    wire [7:0] _4713;
    wire [7:0] _4717;
    wire [6:0] _4707;
    wire [7:0] _4709;
    wire [6:0] _4705;
    wire [7:0] _4706;
    wire [7:0] _4710;
    wire _6057;
    wire _6059;
    wire _6055;
    wire _6061;
    wire _6062;
    wire _330;
    reg f_rx_msb;
    wire [7:0] _4703;
    wire [2:0] _4698;
    wire [2:0] _4699;
    reg [7:0] _4753;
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
    reg [7:0] _5382;
    wire [3:0] _5365;
    wire [7:0] _5366;
    wire [5:0] _5361;
    wire [7:0] _5362;
    wire [6:0] _5357;
    wire [7:0] _5358;
    wire _332;
    wire [1:0] _5352;
    wire [3:0] _5353;
    wire [7:0] _5354;
    wire [7:0] _5355;
    wire _5351;
    wire [7:0] _5359;
    wire _5350;
    wire [7:0] _5363;
    wire _5349;
    wire [7:0] _5367;
    wire [7:0] _5383;
    wire _6063;
    wire [7:0] _6065;
    reg [7:0] _6072;
    reg [7:0] _6083;
    wire [7:0] _6084;
    wire [7:0] _333;
    reg [7:0] f_rx_sr;
    wire [7:0] _4754;
    reg [7:0] f_eng_d;
    wire _6050;
    wire _6113;
    wire _6044;
    wire _6045;
    wire _6111;
    wire [3:0] _6100;
    wire [1:0] _5375;
    wire [4:0] _335;
    wire [2:0] _5372;
    wire [2:0] _5348;
    wire _5373;
    wire [1:0] _5376;
    wire [4:0] _5346;
    wire [4:0] _5345;
    wire [4:0] _5344;
    wire [4:0] _5343;
    wire [4:0] _5342;
    wire [4:0] _5341;
    wire [4:0] _5340;
    wire [39:0] _337;
    wire [4:0] _5339;
    reg [4:0] _5347;
    wire [1:0] _5368;
    wire _5370;
    wire _5371;
    wire [1:0] _5377;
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
    wire [3:0] _338;
    reg [3:0] f_rx_n;
    wire _2968;
    wire _2969;
    wire [2:0] _2959;
    wire [2:0] _2958;
    wire [2:0] _2957;
    wire [2:0] _2956;
    reg [2:0] f_w_rx_pin;
    wire _2961;
    wire _2955;
    wire f_partial;
    wire _2963;
    wire _2970;
    wire [1:0] _2948;
    wire [1:0] _2947;
    wire [1:0] _2946;
    wire [1:0] _2945;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2953;
    wire _2954;
    wire _2971;
    reg f_eng_push;
    wire _2980;
    wire _2977;
    wire _2978;
    wire _2976;
    wire _2979;
    wire _2981;
    wire _6114;
    wire _340;
    reg _6108;
    wire _341;
    wire _6109;
    wire _342;
    wire _6116;
    wire _343;
    reg f_eng_wait;
    wire [7:0] _6117;
    wire [7:0] _6119;
    wire [7:0] _6120;
    wire [7:0] _344;
    wire [7:0] _345;
    wire [8:0] _4762;
    wire [7:0] _347;
    wire _349;
    wire [8:0] _4761;
    wire [8:0] _4763;
    reg [8:0] _4777;
    wire [4:0] _6126;
    wire _6123;
    wire _3433;
    wire _3434;
    wire _3435;
    wire _3436;
    wire _3426;
    wire _3427;
    wire _3428;
    wire _3429;
    wire _3437;
    wire _3387;
    wire [1:0] _3381;
    wire [1:0] _3380;
    wire [1:0] _3382;
    wire [1:0] _3378;
    wire [1:0] _3377;
    wire [1:0] _3376;
    wire [1:0] _3375;
    reg [1:0] _3379;
    wire [1:0] f_a_tx_op;
    wire _3385;
    wire _3388;
    wire _6121;
    wire _6122;
    wire _350;
    wire _6124;
    wire [4:0] _6127;
    wire [4:0] _351;
    reg [4:0] _4760;
    reg [8:0] _4964;
    wire [7:0] _4965;
    wire _5796;
    wire _5797;
    wire [7:0] _5798;
    wire _352;
    wire _3410;
    wire _3408;
    wire _3409;
    wire _3411;
    wire [7:0] _5800;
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
    wire [7:0] _353;
    reg [7:0] g_byte;
    wire [7:0] _5801;
    wire _5802;
    wire [7:0] _5810;
    wire _355;
    wire [7:0] _5811;
    wire _5812;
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
    wire [2:0] _356;
    reg [2:0] g_bitpos;
    reg _5820;
    wire _358;
    wire [31:0] _360;
    wire [30:0] _6209;
    wire [31:0] _6211;
    wire _6202;
    wire _6203;
    wire [31:0] _6205;
    wire [30:0] _6199;
    wire [31:0] _6201;
    wire [31:0] _6206;
    wire [5:0] _362;
    wire [5:0] _6195;
    wire _6196;
    wire _6197;
    wire [9:0] _6190;
    wire _6192;
    wire _6193;
    wire _364;
    wire _6189;
    wire _6194;
    wire _6198;
    wire [31:0] _6207;
    wire [31:0] _6208;
    wire [5:0] _366;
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
    wire [5:0] _367;
    reg [5:0] g_left;
    wire _2122;
    wire _2123;
    wire _5202;
    wire _5201;
    wire _5203;
    wire _5204;
    wire [31:0] _6212;
    wire _2064;
    wire [31:0] _6213;
    wire [31:0] _6214;
    wire [31:0] _369;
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
    wire [31:0] _370;
    reg [31:0] g_crc;
    wire _5208;
    wire _5209;
    wire _5821;
    wire _5822;
    wire _6219;
    wire _6220;
    wire _6222;
    wire _6224;
    wire _371;
    reg g_last;
    wire _2851;
    wire _2848;
    wire _2852;
    wire _6226;
    wire _6227;
    wire _6228;
    wire _6230;
    wire _372;
    reg g_prev;
    wire _2845;
    wire _6231;
    wire _6232;
    wire _373;
    reg _2841;
    wire _2837;
    wire _6234;
    wire _6236;
    wire _6238;
    wire _374;
    reg _2835;
    wire _2831;
    wire _2832;
    wire _2836;
    wire _2838;
    wire _2842;
    wire _2830;
    wire _2846;
    wire _2853;
    wire _2854;
    wire _2855;
    wire [15:0] _6249;
    wire [15:0] _6240;
    wire [15:0] _6241;
    wire [15:0] _6242;
    wire [15:0] _6243;
    wire [15:0] _6244;
    wire [15:0] _6250;
    wire [15:0] _6252;
    wire [15:0] _375;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2117;
    wire _2124;
    wire [2:0] _6269;
    wire [2:0] _6270;
    wire [2:0] _6288;
    wire [2:0] _6290;
    wire [2:0] _376;
    reg [2:0] g_run;
    wire _2062;
    wire [1:0] _378;
    wire _2057;
    wire _2058;
    wire _2063;
    wire _3402;
    wire _3403;
    wire _3406;
    wire _2051;
    wire _2052;
    reg _2048;
    wire _2049;
    wire _2041;
    wire _2040;
    wire _2039;
    wire _2038;
    wire _2037;
    wire _2036;
    wire _2035;
    wire _2034;
    wire [2:0] _380;
    reg _2042;
    reg _2045;
    wire _2050;
    wire _382;
    wire _2053;
    wire _2112;
    wire _2009;
    wire _2010;
    wire _2109;
    wire _2108;
    wire _2110;
    wire _2113;
    wire _2114;
    wire _2115;
    wire _2106;
    wire _2105;
    wire _2107;
    wire _2116;
    wire _3430;
    wire _3432;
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
    wire _383;
    reg _2624;
    wire _6303;
    wire _384;
    wire _2101;
    wire _386;
    wire _2102;
    wire _2103;
    wire _2104;
    wire _5850;
    wire _5849;
    wire _5851;
    wire _5852;
    wire _5854;
    wire [15:0] _6314;
    wire [15:0] _6316;
    wire [15:0] _387;
    reg [15:0] g_ph;
    wire _2005;
    wire _1935;
    wire _1934;
    wire _1933;
    wire _1932;
    wire _1931;
    wire _1930;
    wire _1929;
    wire _1928;
    reg _1936;
    reg _1939;
    wire _1940;
    wire _1959;
    wire _1960;
    wire _2008;
    wire [17:0] _1999;
    wire _1997;
    wire _1998;
    wire [18:0] _2000;
    wire [17:0] _1995;
    wire [14:0] _1986;
    wire [15:0] _1987;
    reg [15:0] _1990;
    wire [18:0] _1992;
    wire _1993;
    wire _1994;
    wire [18:0] _1996;
    wire _2001;
    wire _6317;
    wire _6318;
    wire _6323;
    wire _6325;
    wire _388;
    reg g_hoff;
    wire _1942;
    wire [16:0] _1958;
    wire [18:0] _1964;
    wire _1965;
    wire _1966;
    wire [18:0] _1968;
    wire [17:0] _1920;
    wire [18:0] _1913;
    wire [15:0] _390;
    wire [14:0] _1909;
    wire [18:0] _1911;
    wire [18:0] _1914;
    reg [18:0] _1917;
    wire _1918;
    wire _1919;
    wire [18:0] _1921;
    wire _1969;
    wire _1983;
    wire _1105;
    wire _1906;
    wire _1905;
    wire _1907;
    wire _1984;
    wire _2002;
    wire _2004;
    wire _2030;
    wire _1901;
    wire _1902;
    wire _1899;
    wire _1903;
    wire _1896;
    reg _1893;
    wire _1886;
    wire _1885;
    wire _1884;
    wire _1883;
    wire _1882;
    wire _1881;
    wire _1880;
    wire _1879;
    wire [2:0] _392;
    reg _1887;
    reg _1890;
    wire _1894;
    wire _1895;
    wire _1897;
    wire _1904;
    wire _2033;
    wire _2054;
    wire [1:0] _394;
    wire _2813;
    wire _2814;
    wire _396;
    wire _2810;
    wire _398;
    wire _400;
    wire _2807;
    wire _2808;
    wire _2809;
    wire _2811;
    wire _2815;
    wire _2816;
    wire _2821;
    wire [1:0] _6335;
    wire [1:0] _6387;
    wire _2099;
    wire [1:0] _6389;
    wire _6158;
    wire [1:0] _6396;
    wire _2806;
    wire [1:0] _6403;
    wire _2803;
    wire _2804;
    wire [1:0] _6405;
    wire [1:0] _401;
    reg [1:0] g_mode;
    wire _1877;
    wire _1878;
    wire _2055;
    wire _2065;
    wire _2079;
    wire _2088;
    wire g_rx_push;
    reg g_push_r;
    wire _2142;
    wire _2903;
    wire _6035;
    wire _6036;
    wire _6407;
    wire _6410;
    wire _402;
    reg _2900;
    wire _2906;
    wire _2905;
    wire _2907;
    wire _2866;
    wire _2867;
    wire _2455;
    wire [2:0] _2449;
    wire _2444;
    wire g_tx_bit_0;
    wire _2445;
    wire _2446;
    wire _2447;
    wire [2:0] _2450;
    wire _2452;
    wire _2453;
    wire _2418;
    wire _2454;
    wire _2456;
    reg _2459;
    wire _2411;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2460;
    wire _2868;
    wire _5437;
    wire _404;
    wire _5438;
    wire _405;
    wire _4768;
    wire _4770;
    wire _6411;
    wire [5:0] _6417;
    reg [5:0] _6420;
    wire [5:0] _406;
    wire f_tx_empty;
    wire _3397;
    wire _3398;
    wire _3400;
    wire [7:0] _5634;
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
    wire [7:0] _407;
    reg [7:0] g_byte_0;
    wire [7:0] _5635;
    wire _5636;
    wire [7:0] _5644;
    wire _409;
    wire [7:0] _5645;
    wire _5646;
    wire [2:0] _6442;
    wire [5:0] _411;
    wire [5:0] _2402;
    wire _2403;
    wire _2404;
    wire [9:0] _2398;
    wire _2400;
    wire _2401;
    wire _2405;
    wire _2406;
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
    wire [2:0] _412;
    reg [2:0] g_bitpos_0;
    reg _5654;
    wire _414;
    wire [31:0] _416;
    wire [30:0] _6502;
    wire [31:0] _6504;
    wire _6495;
    wire _6496;
    wire [31:0] _6498;
    wire [30:0] _6492;
    wire [31:0] _6494;
    wire [31:0] _6499;
    wire [5:0] _418;
    wire [5:0] _6488;
    wire _6489;
    wire _6490;
    wire [9:0] _6483;
    wire _6485;
    wire _6486;
    wire _420;
    wire _6482;
    wire _6487;
    wire _6491;
    wire [31:0] _6500;
    wire _2383;
    wire _2397;
    wire [31:0] _6501;
    wire [5:0] _422;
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
    wire [5:0] _423;
    reg [5:0] g_left_0;
    wire _2440;
    wire _2441;
    wire _5278;
    wire _5277;
    wire _5279;
    wire _5280;
    wire [31:0] _6505;
    wire _2382;
    wire [31:0] _6506;
    wire [31:0] _6507;
    wire [31:0] _425;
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
    wire [31:0] _426;
    reg [31:0] g_crc_0;
    wire _5284;
    wire _5285;
    wire _5655;
    wire _5656;
    wire _6512;
    wire _6513;
    wire _6515;
    wire _6517;
    wire _427;
    reg g_last_0;
    wire _2790;
    wire _2787;
    wire _2791;
    wire _6519;
    wire _6520;
    wire _6521;
    wire _6523;
    wire _428;
    reg g_prev_0;
    wire _2784;
    wire _6524;
    wire _6525;
    wire _429;
    reg _2780;
    wire _2776;
    wire _6527;
    wire _6529;
    wire _6531;
    wire _430;
    reg _2774;
    wire _2770;
    wire _2771;
    wire _2775;
    wire _2777;
    wire _2781;
    wire _2769;
    wire _2785;
    wire _2792;
    wire _2793;
    wire _2794;
    wire [15:0] _6542;
    wire [15:0] _6533;
    wire [15:0] _6534;
    wire [15:0] _6535;
    wire [15:0] _6536;
    wire [15:0] _6537;
    wire [15:0] _6543;
    wire [15:0] _6545;
    wire [15:0] _431;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2435;
    wire _2442;
    wire [2:0] _6562;
    wire [2:0] _6563;
    wire [2:0] _6581;
    wire [2:0] _6583;
    wire [2:0] _432;
    reg [2:0] g_run_0;
    wire _2380;
    wire [1:0] _434;
    wire _2375;
    wire _2376;
    wire _2381;
    wire _3391;
    wire _3392;
    wire _3395;
    wire _2369;
    wire _2370;
    reg _2366;
    wire _2367;
    wire _2359;
    wire _2358;
    wire _2357;
    wire _2356;
    wire _2355;
    wire _2354;
    wire _2353;
    wire _2352;
    wire [2:0] _436;
    reg _2360;
    reg _2363;
    wire _2368;
    wire _438;
    wire _2371;
    wire _2430;
    wire _2327;
    wire _2328;
    wire _2427;
    wire _2426;
    wire _2428;
    wire _2431;
    wire _2432;
    wire _2433;
    wire _2424;
    wire _2423;
    wire _2425;
    wire _2434;
    wire _3423;
    wire _3425;
    wire _6584;
    wire _6585;
    wire _6586;
    wire _6590;
    wire _6592;
    wire _6594;
    wire _439;
    reg _2598;
    wire _6596;
    wire _440;
    wire _2419;
    wire _2420;
    wire _2421;
    wire _2422;
    wire _5684;
    wire _5683;
    wire _5685;
    wire _5686;
    wire _5688;
    wire [15:0] _6607;
    wire [15:0] _6609;
    wire [15:0] _441;
    reg [15:0] g_ph_0;
    wire _2323;
    wire _2253;
    wire _2252;
    wire _2251;
    wire _2250;
    wire _2249;
    wire _2248;
    wire _2247;
    wire [7:0] _443;
    reg [7:0] _1927;
    wire _2246;
    reg _2254;
    reg _2257;
    wire _2258;
    wire _2277;
    wire _2278;
    wire _2326;
    wire [17:0] _2317;
    wire _2315;
    wire _2316;
    wire [18:0] _2318;
    wire [17:0] _2313;
    wire [14:0] _2304;
    wire [15:0] _2305;
    reg [15:0] _2308;
    wire gnd;
    wire [18:0] _2310;
    wire _2311;
    wire _2312;
    wire [18:0] _2314;
    wire _2319;
    wire _6610;
    wire _6611;
    wire _6616;
    wire _6618;
    wire _444;
    reg g_hoff_0;
    wire _2260;
    wire [16:0] _2276;
    wire [18:0] _2282;
    wire _2283;
    wire _2284;
    wire [18:0] _2286;
    wire [17:0] _2241;
    wire [18:0] _2234;
    wire [15:0] _446;
    wire [14:0] _2230;
    wire [18:0] _2232;
    wire [18:0] _2235;
    reg [18:0] _2238;
    wire _2239;
    wire _2240;
    wire [18:0] _2242;
    wire _2287;
    wire _2301;
    wire _1091;
    wire _2227;
    wire _2226;
    wire _2228;
    wire _2302;
    wire _2320;
    wire _2322;
    wire _2348;
    wire [1:0] _448;
    wire _2222;
    wire _2223;
    wire _2224;
    wire _2217;
    reg _2214;
    wire _2207;
    wire _2206;
    wire _2205;
    wire _2204;
    wire _2203;
    wire _2202;
    wire _2201;
    wire _2200;
    wire [2:0] _450;
    reg _2208;
    reg _2211;
    wire _2215;
    wire _2216;
    wire _2218;
    wire _2225;
    wire _2351;
    wire _452;
    wire _2372;
    wire _2198;
    wire _2199;
    wire _2373;
    wire [1:0] _6680;
    wire _2417;
    wire [1:0] _6682;
    wire _6451;
    wire [1:0] _6689;
    wire _2745;
    wire [1:0] _6696;
    wire _2742;
    wire _2743;
    wire [1:0] _6698;
    wire [1:0] _453;
    reg [1:0] g_mode_0;
    wire _2220;
    wire _2594;
    wire _5783;
    wire _6704;
    wire _5779;
    wire [2:0] _4431;
    wire [2:0] _4430;
    wire [2:0] _4429;
    wire [2:0] _4428;
    reg [2:0] f_w_tx_pin;
    wire _4424;
    wire _4423;
    wire _4422;
    wire _4421;
    reg _4425;
    wire _6699;
    wire _6700;
    wire [2:0] _6702;
    wire [2:0] _454;
    wire _5777;
    wire _5780;
    wire _5781;
    wire _6706;
    wire _455;
    reg _2592;
    wire _457;
    wire _2588;
    wire _459;
    wire _2589;
    wire _2593;
    wire _2595;
    wire _2600;
    wire _2605;
    wire f_pkt_tx_req0;
    wire _2609;
    wire f_pkt_g0;
    wire _6707;
    wire _6709;
    wire _6711;
    wire _461;
    wire f_spec_we;
    wire _6713;
    wire _462;
    reg _2151;
    wire _2586;
    wire _2163;
    wire _464;
    wire _2162;
    wire f_store_we;
    wire [2:0] _6717;
    wire [2:0] _6718;
    wire [2:0] _6720;
    wire [2:0] _6721;
    wire [2:0] _465;
    reg [2:0] f_pf_n;
    wire _2157;
    wire _2158;
    wire _2153;
    wire _2159;
    wire f_fetch_rd;
    wire _2161;
    wire _2165;
    wire _2585;
    wire _2587;
    wire _2652;
    wire _2655;
    wire _2657;
    wire _2658;
    wire _2659;
    wire _2660;
    wire _2663;
    wire _6715;
    wire _6723;
    wire _6724;
    wire _466;
    reg f_pf_infl;
    wire _6728;
    wire [127:0] _6729;
    wire [127:0] _467;
    reg [127:0] f_shadow0;
    wire [63:0] _688;
    wire [2:0] _5501;
    wire [2:0] _5500;
    wire [2:0] _5502;
    wire [2:0] _5498;
    wire [2:0] _5497;
    wire [2:0] _5496;
    wire [2:0] _5495;
    reg [2:0] _5499;
    wire [2:0] f_a_rst;
    wire _6730;
    wire _6731;
    wire [15:0] _6747;
    wire [15:0] _6749;
    wire [15:0] _468;
    reg [15:0] _602;
    wire [1:0] _1231;
    reg [15:0] _1232;
    wire _1234;
    wire _1325;
    wire [1:0] _585;
    wire [3:0] _586;
    wire [7:0] _587;
    wire [111:0] _1199;
    wire [7:0] f_chgmask3;
    wire [111:0] _1193;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6755;
    wire [7:0] _6756;
    wire [7:0] _6757;
    wire [7:0] f_watch;
    wire [7:0] _6752;
    wire [7:0] _6753;
    wire [7:0] _6758;
    wire _470;
    wire _6750;
    wire [7:0] _6759;
    reg [7:0] _6762;
    wire [7:0] f_kept;
    wire [7:0] _588;
    reg [7:0] _527;
    wire [7:0] f_chg_now;
    wire _6764;
    wire [7:0] _6766;
    wire _6763;
    wire [7:0] _6767;
    wire [7:0] _6769;
    wire [7:0] _472;
    reg [7:0] f_changed;
    wire [7:0] _584;
    wire [7:0] f_changed_all;
    wire [7:0] _1225;
    wire _1227;
    wire _1228;
    wire [7:0] f_chgmask1;
    wire _1224;
    wire _1229;
    wire [7:0] _1218;
    wire [7:0] _1216;
    wire [7:0] _474;
    reg [7:0] _521;
    reg [7:0] f_pins_s;
    wire [7:0] _1217;
    wire [7:0] _1219;
    wire _1221;
    wire [111:0] _1187;
    wire f_valid1;
    wire _1222;
    wire _1230;
    wire _1326;
    wire _1336;
    wire _1375;
    wire _1376;
    wire _1380;
    wire f_fire1;
    wire [1:0] _1552;
    wire [1:0] f_winner;
    reg [5:0] _6779;
    wire _6780;
    wire _6781;
    wire [5:0] _6782;
    wire [5:0] _476;
    wire [5:0] _6773;
    wire [5:0] _477;
    reg [5:0] _6772;
    wire [1:0] f_policy;
    wire _6776;
    wire [5:0] _6777;
    wire [5:0] _6778;
    wire [5:0] _6783;
    wire _6774;
    wire [5:0] _6784;
    wire [5:0] _6785;
    wire [5:0] _478;
    reg [5:0] _672;
    wire [5:0] _4599;
    wire _4600;
    wire _4601;
    wire _4602;
    wire _4607;
    wire _4612;
    wire _4617;
    wire _4598;
    wire _4618;
    wire _4645;
    wire _6787;
    wire _5618;
    wire _5619;
    wire _5617;
    wire _5620;
    wire _6789;
    wire _479;
    reg f_pf_on;
    wire vdd;
    wire _481;
    wire _483;
    wire _6790;
    wire _6791;
    wire _484;
    reg _660;
    wire _486;
    wire _661;
    wire _656;
    wire _657;
    wire _662;
    wire _666;
    wire _674;
    wire _686;
    wire _2941;
    wire _2942;
    wire f_entry_now;
    wire f_act_en;
    wire _6793;
    wire [15:0] _6809;
    wire [15:0] _6811;
    wire [15:0] _487;
    reg [15:0] f_clk0;
    wire [1:0] _3170;
    reg [15:0] _3171;
    wire [15:0] _3169;
    wire _3172;
    wire [63:0] _649;
    wire _3167;
    wire _3165;
    wire _3166;
    wire _3168;
    wire _3173;
    wire _3178;
    wire _3186;
    wire f_viol_now;
    wire [2:0] _6817;
    wire [2:0] _6820;
    wire _6813;
    wire [2:0] _6821;
    wire _6812;
    wire [2:0] _6826;
    wire [2:0] _6828;
    wire [2:0] _488;
    reg [2:0] f_beat_r;
    wire _617;
    wire f_in_fetch;
    wire _618;
    wire [127:0] _6833;
    wire _6829;
    wire [127:0] _6834;
    wire [127:0] _489;
    reg [127:0] _558;
    wire [511:0] f_rec;
    wire [111:0] _569;
    wire f_valid0;
    wire _577;
    wire _595;
    wire _1019;
    wire _1125;
    wire _1172;
    wire f_in_eval;
    wire _1173;
    wire _1182;
    wire f_fire0;
    wire _1648;
    wire _1649;
    wire _1763;
    wire [1:0] _6853;
    wire _6838;
    wire [1:0] _6840;
    wire _6836;
    wire [1:0] _6854;
    wire _6835;
    wire [1:0] _6857;
    wire _491;
    wire [1:0] _6859;
    wire [1:0] _6861;
    wire [1:0] _492;
    reg [1:0] _509;
    wire _511;
    wire _494;
    wire _4468;
    wire _4470;
    wire _6863;
    wire _6873;
    wire _495;
    reg f_sweeping;
    wire _6886;
    wire _496;
    reg f_image_valid;
    wire _498;
    wire _2692;
    wire _2698;
    wire _2701;
    wire [7:0] _6921;
    wire [7:0] _499;
    reg [7:0] f_pout;
    wire _3038;
    wire [23:0] _501;
    wire [2:0] _3034;
    reg _3045;
    wire [7:0] _3109;
    wire [7:0] _6923;
    assign _549 = 24'b000000000000000000000000;
    assign _552 = f_tr_first ? _549 : f_tr_gap;
    assign _553 = _547 ? _552 : _550;
    assign _1 = _553;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _550 <= _549;
        else
            _550 <= _1;
    end
    assign _1822 = { _550,
                     _527 };
    assign _1816 = _114[11:0];
    assign _1813 = _1806 < _1803;
    assign _1814 = _1788 & _1813;
    assign _1815 = _1814 ? _1803 : _1806;
    assign _1817 = _1815 < _1816;
    assign _1818 = _1817 ? _1816 : _1815;
    assign _1819 = _1799 ? _1815 : _1818;
    assign _1805 = 12'b000000000000;
    assign _1641 = 12'b111111111111;
    assign _1638 = _1636[11:0];
    assign _1635 = 13'b0000000000000;
    assign _1632 = 10'b0000000000;
    assign _1633 = { _1632,
                     _1629 };
    assign _1634 = _1625 - _1633;
    assign _1628 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1608 = f_adjage0;
        1:
            _1608 = f_adjage1;
        2:
            _1608 = f_adjage2;
        default:
            _1608 = f_adjage3;
        endcase
    end
    assign _2 = _1608;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1629 <= _1628;
        else
            _1629 <= _2;
    end
    assign _1630 = { _1632,
                     _1629 };
    assign _1615 = 13'b1111111111111;
    assign _1614 = _1612[12:0];
    assign _1609 = 16'b0001111111111111;
    assign _1613 = _1609 < _1612;
    assign _1616 = _1613 ? _1615 : _1614;
    assign _3 = _1616;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1625 <= _1635;
        else
            _1625 <= _3;
    end
    assign _1631 = _1625 < _1630;
    assign _1636 = _1631 ? _1635 : _1634;
    assign _1622 = 13'b0111111111111;
    assign _1637 = _1622 < _1636;
    assign _1640 = _1637 ? _1641 : _1638;
    assign _1620 = 1'b0;
    assign _1617 = 16'b1111111111111111;
    assign _1618 = _1612 == _1617;
    assign _4 = _1618;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1621 <= _1620;
        else
            _1621 <= _4;
    end
    assign _1642 = _1621 ? _1641 : _1640;
    assign _5 = _1642;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1806 <= _1805;
        else
            _1806 <= _5;
    end
    assign _1645 = _1612[11:0];
    always @* begin
        case (f_winner)
        0:
            _1611 = _596;
        1:
            _1611 = _1231;
        2:
            _1611 = _1397;
        default:
            _1611 = _1610;
        endcase
    end
    always @* begin
        case (_1611)
        0:
            _1612 = f_clk0;
        1:
            _1612 = _602;
        2:
            _1612 = _605;
        default:
            _1612 = _605;
        endcase
    end
    assign _1643 = 16'b0000111111111111;
    assign _1644 = _1643 < _1612;
    assign _1647 = _1644 ? _1641 : _1645;
    assign _6 = _1647;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1803 <= _1805;
        else
            _1803 <= _6;
    end
    assign _1807 = _1803 < _1806;
    assign _1808 = _1788 & _1807;
    assign _1809 = _1808 ? _1803 : _1806;
    assign _1800 = _114[23:12];
    assign _1810 = _1800 < _1809;
    assign _1811 = _1810 ? _1800 : _1809;
    assign _1798 = 8'b00000000;
    assign _1799 = _1783 == _1798;
    assign _1812 = _1799 ? _1809 : _1811;
    assign _1796 = 8'b11111111;
    assign _1795 = _1793[7:0];
    assign _1790 = 2'b10;
    assign _1789 = 2'b01;
    assign _1775 = _1771 == _1774;
    assign _1770 = _1766 & _1769;
    assign _1776 = _1770 & _1775;
    assign _7 = _1776;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1788 <= _1620;
        else
            _1788 <= _7;
    end
    assign _1791 = _1788 ? _1790 : _1789;
    assign _1785 = 7'b0000000;
    assign _1792 = { _1785,
                     _1791 };
    assign _1783 = _114[31:24];
    assign _1784 = { gnd,
                     _1783 };
    assign _1793 = _1784 + _1792;
    assign _1794 = _1793[8:8];
    assign _1797 = _1794 ? _1796 : _1795;
    assign _1820 = { _1797,
                     _1812,
                     _1819 };
    assign _9 = host_cov_wdata;
    assign _1821 = _1782 ? _1820 : _9;
    assign _1823 = f_tw_v ? _1822 : _1821;
    assign _1836 = _1782 | f_host_cov_we;
    assign _1837 = _1836 | f_tw_v;
    assign _1841 = ~ f_tw_v;
    assign _1834 = ~ f_sweeping;
    assign _1829 = ~ f_tw_v;
    assign _1827 = ~ _1769;
    assign _1825 = ~ _1782;
    assign _1824 = _76 & _511;
    assign _1826 = _1824 & _1825;
    assign _1828 = _1826 & _1827;
    assign _1830 = _1828 & _1829;
    assign f_host_cov_we = _1830 & _1834;
    assign _1839 = ~ f_host_cov_we;
    assign _1838 = ~ _1782;
    assign _1840 = _1838 & _1839;
    assign _1842 = _1840 & _1841;
    assign _13 = _1845;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1853 <= _1798;
        else
            _1853 <= _13;
    end
    assign _14 = _1774;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1849 <= _1798;
        else
            _1849 <= _14;
    end
    assign _16 = host_cov_addr;
    assign _1846 = _1769 ? _1774 : _16;
    assign _1850 = _1782 ? _1849 : _1846;
    assign _1854 = f_tw_v ? _1853 : _1850;
    assign _19 = host_rec_wdata;
    assign _2579 = _292[7:0];
    assign _2577 = 4'b0000;
    assign _2576 = _2499[3:0];
    assign _2578 = _2576 == _2577;
    assign _2580 = _2578 ? _2504 : _2579;
    assign _2574 = _292[15:8];
    assign _2572 = 4'b0001;
    assign _2571 = _2499[3:0];
    assign _2573 = _2571 == _2572;
    assign _2575 = _2573 ? _2504 : _2574;
    assign _2569 = _292[23:16];
    assign _2567 = 4'b0010;
    assign _2566 = _2499[3:0];
    assign _2568 = _2566 == _2567;
    assign _2570 = _2568 ? _2504 : _2569;
    assign _2564 = _292[31:24];
    assign _2562 = 4'b0011;
    assign _2561 = _2499[3:0];
    assign _2563 = _2561 == _2562;
    assign _2565 = _2563 ? _2504 : _2564;
    assign _2559 = _292[39:32];
    assign _2557 = 4'b0100;
    assign _2556 = _2499[3:0];
    assign _2558 = _2556 == _2557;
    assign _2560 = _2558 ? _2504 : _2559;
    assign _2554 = _292[47:40];
    assign _2552 = 4'b0101;
    assign _2551 = _2499[3:0];
    assign _2553 = _2551 == _2552;
    assign _2555 = _2553 ? _2504 : _2554;
    assign _2549 = _292[55:48];
    assign _2547 = 4'b0110;
    assign _2546 = _2499[3:0];
    assign _2548 = _2546 == _2547;
    assign _2550 = _2548 ? _2504 : _2549;
    assign _2544 = _292[63:56];
    assign _2542 = 4'b0111;
    assign _2541 = _2499[3:0];
    assign _2543 = _2541 == _2542;
    assign _2545 = _2543 ? _2504 : _2544;
    assign _2539 = _292[71:64];
    assign _2537 = 4'b1000;
    assign _2536 = _2499[3:0];
    assign _2538 = _2536 == _2537;
    assign _2540 = _2538 ? _2504 : _2539;
    assign _2534 = _292[79:72];
    assign _2532 = 4'b1001;
    assign _2531 = _2499[3:0];
    assign _2533 = _2531 == _2532;
    assign _2535 = _2533 ? _2504 : _2534;
    assign _2529 = _292[87:80];
    assign _2527 = 4'b1010;
    assign _2526 = _2499[3:0];
    assign _2528 = _2526 == _2527;
    assign _2530 = _2528 ? _2504 : _2529;
    assign _2524 = _292[95:88];
    assign _2522 = 4'b1011;
    assign _2521 = _2499[3:0];
    assign _2523 = _2521 == _2522;
    assign _2525 = _2523 ? _2504 : _2524;
    assign _2519 = _292[103:96];
    assign _2517 = 4'b1100;
    assign _2516 = _2499[3:0];
    assign _2518 = _2516 == _2517;
    assign _2520 = _2518 ? _2504 : _2519;
    assign _2514 = _292[111:104];
    assign _2512 = 4'b1101;
    assign _2511 = _2499[3:0];
    assign _2513 = _2511 == _2512;
    assign _2515 = _2513 ? _2504 : _2514;
    assign _2509 = _292[119:112];
    assign _2507 = 4'b1110;
    assign _2506 = _2499[3:0];
    assign _2508 = _2506 == _2507;
    assign _2510 = _2508 ? _2504 : _2509;
    assign _21 = host_pkt_wdata;
    assign _1872 = _1868 ? _21 : _1871;
    assign _22 = _1872;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1871 <= _1798;
        else
            _1871 <= _22;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2193 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _24 = _2193;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pkt_wd1 <= _1798;
        else
            f_pkt_wd1 <= _24;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2489 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _26 = _2489;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pkt_wd0 <= _1798;
        else
            f_pkt_wd0 <= _26;
    end
    always @* begin
        case (_2170)
        0:
            _2504 = f_pkt_wd0;
        1:
            _2504 = f_pkt_wd1;
        2:
            _2504 = _1871;
        default:
            _2504 = _1871;
        endcase
    end
    assign _2503 = _292[127:120];
    assign _2501 = 4'b1111;
    assign _2500 = _2499[3:0];
    assign _2502 = _2500 == _2501;
    assign _2505 = _2502 ? _2504 : _2503;
    assign _2581 = { _2505,
                     _2510,
                     _2515,
                     _2520,
                     _2525,
                     _2530,
                     _2535,
                     _2540,
                     _2545,
                     _2550,
                     _2555,
                     _2560,
                     _2565,
                     _2570,
                     _2575,
                     _2580 };
    assign _2582 = f_store_we ? _19 : _2581;
    assign _2583 = f_store_we | f_rmw_go;
    assign _2637 = f_pkt_g0 | f_pkt_g1;
    assign _2648 = _2637 | f_pkt_gh;
    assign _2584 = f_fetch_rd | f_sweeping;
    assign _2649 = _2584 | _2648;
    assign _2664 = _2649 | _2663;
    assign _2683 = f_pf_n[1:0];
    assign _2682 = f_beat_r[1:0];
    assign _2684 = _674 ? _2683 : _2682;
    assign f_beat = { gnd,
                      _2684 };
    assign _2686 = f_beat[1:0];
    assign _2687 = { _672,
                     _2686 };
    assign _2680 = f_sw_cnt[11:4];
    assign _31 = host_rec_waddr;
    assign _2673 = f_pf_n[1:0];
    assign _2674 = { f_pf_loc,
                     _2673 };
    assign _2672 = _2671[11:4];
    assign _2675 = _2663 ? _2674 : _2672;
    assign _2676 = f_store_we ? _31 : _2675;
    assign _2681 = f_sweeping ? _2680 : _2676;
    assign _2688 = f_fetch_rd ? _2687 : _2681;
    assign _2705 = 1'b1;
    assign _2706 = _544 ? _2705 : _2704;
    assign _2707 = _547 ? _2706 : _2704;
    assign _2709 = _2701 ? _1620 : _2707;
    assign _33 = _2709;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2704 <= _1620;
        else
            _2704 <= _33;
    end
    assign _2713 = { _2178,
                     _2474 };
    assign _2740 = _2716 ? _2739 : _2719;
    assign _41 = _2740;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2719 <= _1798;
        else
            _2719 <= _41;
    end
    assign _2795 = 3'b001;
    assign _2796 = _2794 ? _2795 : _2767;
    assign _2765 = 3'b100;
    assign _2764 = 3'b010;
    assign _2766 = f_lane0_out ? _2765 : _2764;
    assign _2767 = _2760 ? _2766 : _2763;
    assign _2797 = _2373 ? _2796 : _2767;
    assign _2799 = _2745 ? _1628 : _2797;
    assign _2801 = _2743 ? _1628 : _2799;
    assign _44 = _2801;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2763 <= _1628;
        else
            _2763 <= _44;
    end
    assign _2864 = { _1091,
                     _1094,
                     _1097,
                     _1100,
                     gnd,
                     _2763 };
    assign _2857 = _2855 ? _2795 : _2828;
    assign _2827 = f_lane1_out ? _2765 : _2764;
    assign _2828 = _2821 ? _2827 : _2824;
    assign _2858 = _2055 ? _2857 : _2828;
    assign _2860 = _2806 ? _1628 : _2858;
    assign _2862 = _2804 ? _1628 : _2860;
    assign _45 = _2862;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2824 <= _1628;
        else
            _2824 <= _45;
    end
    assign _2863 = { _1105,
                     _1108,
                     _1115,
                     _1122,
                     gnd,
                     _2824 };
    assign _2865 = { _2863,
                     _2864 };
    assign _2893 = 8'b00000001;
    assign _2894 = _2888 + _2893;
    assign _2890 = _2888 == _1796;
    assign _2891 = ~ _2890;
    assign _2882 = ~ g_rx_push_0;
    assign _2879 = _2450 == _1628;
    assign _2880 = ~ _2879;
    assign _2876 = _2198 | _1091;
    assign _2873 = ~ _2417;
    assign _2874 = _2743 & _2873;
    assign _2875 = _2874 & _457;
    assign _2877 = _2875 & _2876;
    assign _2881 = _2877 & _2880;
    assign _2883 = _2881 & _2882;
    assign _2872 = _2868 & _2871;
    assign _2884 = _2872 | _2883;
    assign _2885 = _2884 | _97;
    assign _2892 = _2885 & _2891;
    assign _2895 = _2892 ? _2894 : _2888;
    assign _2897 = _52 ? _1798 : _2895;
    assign _47 = _2897;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2888 <= _1798;
        else
            _2888 <= _47;
    end
    assign _2933 = _2927 + _2893;
    assign _2929 = _2927 == _1796;
    assign _2930 = ~ _2929;
    assign _2921 = ~ g_rx_push;
    assign _2918 = _2132 == _1628;
    assign _2919 = ~ _2918;
    assign _2915 = _1877 | _1105;
    assign _2912 = ~ _2099;
    assign _2913 = _2804 & _2912;
    assign _2914 = _2913 & _400;
    assign _2916 = _2914 & _2915;
    assign _2920 = _2916 & _2919;
    assign _2922 = _2920 & _2921;
    assign _2871 = _404 ? _2870 : _1046;
    assign _2910 = _2907 & _2871;
    assign _2911 = _2909 | _2910;
    assign _2923 = _2911 | _2922;
    assign _2924 = _2923 | _96;
    assign _2931 = _2924 & _2930;
    assign _2934 = _2931 ? _2933 : _2927;
    assign _2936 = _52 ? _1798 : _2934;
    assign _48 = _2936;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2927 <= _1798;
        else
            _2927 <= _48;
    end
    assign _2994 = _2988 + _2893;
    assign _2990 = _2988 == _1796;
    assign _2991 = ~ _2990;
    assign _2984 = _2981 & _1046;
    assign _2985 = _2983 | _2984;
    assign _2992 = _2985 & _2991;
    assign _2995 = _2992 ? _2994 : _2988;
    assign _2997 = _52 ? _1798 : _2995;
    assign _49 = _2997;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2988 <= _1798;
        else
            _2988 <= _49;
    end
    assign _3009 = _3003 + _2893;
    assign _3005 = _3003 == _1796;
    assign _3006 = ~ _3005;
    assign _3007 = _3000 & _3006;
    assign _3010 = _3007 ? _3009 : _3003;
    assign _3012 = _52 ? _1798 : _3010;
    assign _50 = _3012;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3003 <= _1798;
        else
            _3003 <= _50;
    end
    assign _3029 = _3023 + _2893;
    assign _3025 = _3023 == _1796;
    assign _3026 = ~ _3025;
    assign _3020 = _3016 | _3019;
    assign _3027 = _3020 & _3026;
    assign _3030 = _3027 ? _3029 : _3023;
    assign _52 = host_drop_clear;
    assign _3032 = _52 ? _1798 : _3030;
    assign _53 = _3032;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3023 <= _1798;
        else
            _3023 <= _53;
    end
    assign _3033 = { _3023,
                     _3003,
                     _2988,
                     _2927,
                     _2888 };
    assign _3151 = f_poe == _1798;
    assign _3152 = ~ _3151;
    assign _3149 = _1128 == _1789;
    assign _3153 = _3149 & _3152;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3143 <= _1798;
        else
            _3143 <= _160;
    end
    assign _3134 = _160 & _55;
    assign _3135 = ~ _3134;
    assign _3136 = f_poe & _3135;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3139 <= _1798;
        else
            _3139 <= _3136;
    end
    assign _3126 = ~ _160;
    assign _55 = _3109;
    assign _3127 = _55 & _3126;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3130 <= _1798;
        else
            _3130 <= _3127;
    end
    assign _3140 = _3130 & _3139;
    assign _3144 = _3140 & _3143;
    assign _3146 = _3144 == _1798;
    assign _3147 = ~ _3146;
    assign _3123 = _2765 < f_beat_r;
    assign _3124 = f_in_fetch & _3123;
    assign _3120 = 2'b11;
    assign _3121 = _509 == _3120;
    assign _3125 = _3121 | _3124;
    assign _3117 = f_rx_used < f_rx_rc;
    assign _3115 = 6'b100000;
    assign _3116 = _3115 < f_rx_used;
    assign _3118 = _3116 | _3117;
    assign _3114 = _3115 < _406;
    assign _3119 = _3114 | _3118;
    assign f_trip_now = { _3119,
                          _3125,
                          _3147,
                          _3153 };
    assign _3155 = _3112 | f_trip_now;
    assign _3157 = _78 ? _2577 : _3155;
    assign _56 = _3157;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3112 <= _2577;
        else
            _3112 <= _56;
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
    assign _3207 = _135[7:0];
    assign _3206 = _135[15:10];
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
                     _1805 };
    assign _3211 = _3194 ^ _3210;
    assign _3212 = _3211[30:0];
    assign _3214 = { _3212,
                     _1620 };
    assign _3219 = _3214 ^ _3218;
    assign _3220 = _3219[30:0];
    assign _3222 = { _3220,
                     _1620 };
    assign _3227 = _3222 ^ _3226;
    assign _3228 = _3227[30:0];
    assign _3230 = { _3228,
                     _1620 };
    assign _3235 = _3230 ^ _3234;
    assign _3236 = _3235[30:0];
    assign _3238 = { _3236,
                     _1620 };
    assign _3243 = _3238 ^ _3242;
    assign _3244 = _3243[30:0];
    assign _3246 = { _3244,
                     _1620 };
    assign _3251 = _3246 ^ _3250;
    assign _3252 = _3251[30:0];
    assign _3254 = { _3252,
                     _1620 };
    assign _3259 = _3254 ^ _3258;
    assign _3260 = _3259[30:0];
    assign _3262 = { _3260,
                     _1620 };
    assign _3267 = _3262 ^ _3266;
    assign _3268 = _3267[30:0];
    assign _3270 = { _3268,
                     _1620 };
    assign _3275 = _3270 ^ _3274;
    assign _3276 = _3275[30:0];
    assign _3278 = { _3276,
                     _1620 };
    assign _3283 = _3278 ^ _3282;
    assign _3284 = _3283[30:0];
    assign _3286 = { _3284,
                     _1620 };
    assign _3291 = _3286 ^ _3290;
    assign _3292 = _3291[30:0];
    assign _3294 = { _3292,
                     _1620 };
    assign _3299 = _3294 ^ _3298;
    assign _3300 = _3299[30:0];
    assign _3302 = { _3300,
                     _1620 };
    assign _3307 = _3302 ^ _3306;
    assign _3308 = _3307[30:0];
    assign _3310 = { _3308,
                     _1620 };
    assign _3315 = _3310 ^ _3314;
    assign _3316 = _3315[30:0];
    assign _3318 = { _3316,
                     _1620 };
    assign _3323 = _3318 ^ _3322;
    assign _3324 = _3323[30:0];
    assign _3326 = { _3324,
                     _1620 };
    assign _3331 = _3326 ^ _3330;
    assign _3332 = _3331[30:0];
    assign _3334 = { _3332,
                     _1620 };
    assign _3339 = _3334 ^ _3338;
    assign _3340 = _3339[30:0];
    assign _3342 = { _3340,
                     _1620 };
    assign _3347 = _3342 ^ _3346;
    assign _3348 = _3347[30:0];
    assign _3350 = { _3348,
                     _1620 };
    assign _3355 = _3350 ^ _3354;
    assign _3356 = _3355[30:0];
    assign _3358 = { _3356,
                     _1620 };
    assign _3363 = _3358 ^ _3362;
    assign _3364 = _3363[30:0];
    assign _3366 = { _3364,
                     _1620 };
    assign _3371 = _3366 ^ _3370;
    assign _3191 = _3164 | _3190;
    assign _3372 = _3191 ? _3371 : _3194;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3160 <= _1620;
        else
            _3160 <= _2701;
    end
    assign _3161 = _2701 | _3160;
    assign _3374 = _3161 ? _3193 : _3372;
    assign _58 = _3374;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3194 <= _3193;
        else
            _3194 <= _58;
    end
    assign _3407 = _2116 & _3406;
    assign _3412 = _3407 & _3411;
    assign _3396 = _2434 & _3395;
    assign _3401 = _3396 & _3400;
    assign _3413 = _3401 | _3412;
    assign _3389 = f_act_en & _3388;
    assign _3390 = _3389 & f_tx_empty;
    assign _3414 = _3390 | _3413;
    assign _3419 = _3414 ? _2705 : _3417;
    assign _3421 = _78 ? _1620 : _3419;
    assign _60 = _3421;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3417 <= _1620;
        else
            _3417 <= _60;
    end
    assign _3422 = f_act_en & _3388;
    assign _3438 = _3422 & _3437;
    assign _3443 = _3438 ? _2705 : _3441;
    assign _3445 = _78 ? _1620 : _3443;
    assign _62 = _3445;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3441 <= _1620;
        else
            _3441 <= _62;
    end
    assign _3446 = { _2620,
                     _2594 };
    assign _3508 = _3504 ? _3496 : _3507;
    assign _3510 = _78 ? _1628 : _3508;
    assign _67 = _3510;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3507 <= _1628;
        else
            _3507 <= _67;
    end
    assign _3503 = ~ _3502;
    assign _3493 = _3449 ? _2795 : _2764;
    assign _3489 = 3'b011;
    assign _3490 = _3465 ? _3489 : _2765;
    assign _3494 = _3460 ? _3493 : _3490;
    assign _3485 = 3'b101;
    assign _3484 = 3'b110;
    assign _3486 = _3477 ? _3485 : _3484;
    assign _3483 = 3'b111;
    assign _3487 = _3479 ? _3486 : _3483;
    assign _3495 = _3473 ? _3494 : _3487;
    assign _3478 = _270 & _404;
    assign _3474 = _464 | _76;
    assign _3475 = _3474 | _74;
    assign _3476 = _3475 | _304;
    assign _3477 = f_sweeping & _3476;
    assign _3479 = _3477 | _3478;
    assign _3480 = _3479 | _1864;
    assign _3467 = _164 & _162;
    assign _3468 = ~ _3467;
    assign _3466 = f_image_valid & _2697;
    assign _3469 = _3466 & _3468;
    assign _3470 = ~ _3469;
    assign _3471 = _498 & _3470;
    assign _3463 = _70[1:1];
    assign _3464 = _3463 & _2620;
    assign _70 = host_lane_we;
    assign _3461 = _70[0:0];
    assign _3462 = _3461 & _2594;
    assign _3465 = _3462 | _3464;
    assign _3472 = _3465 | _3471;
    assign _71 = _547;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tw_v <= _1620;
        else
            f_tw_v <= _71;
    end
    assign _3457 = _76 | _74;
    assign _3458 = _3457 & f_tw_v;
    assign _72 = _1769;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1782 <= _1620;
        else
            _1782 <= _72;
    end
    assign _3454 = _1769 | _1782;
    assign _3453 = _76 & _511;
    assign _3455 = _3453 & _3454;
    assign _3451 = ~ _511;
    assign _74 = host_cov_re;
    assign _76 = host_cov_we;
    assign _3450 = _76 | _74;
    assign _3452 = _3450 & _3451;
    assign _3456 = _3452 | _3455;
    assign _3459 = _3456 | _3458;
    assign _3448 = ~ _511;
    assign _3447 = _464 | _461;
    assign _3449 = _3447 & _3448;
    assign _3460 = _3449 | _3459;
    assign _3473 = _3460 | _3472;
    assign _3481 = _3473 | _3480;
    assign _3496 = _3481 ? _3495 : _1628;
    assign _3498 = _3496 == _1628;
    assign _3499 = ~ _3498;
    assign _3504 = _3499 & _3503;
    assign _3512 = _3504 ? _2705 : _3502;
    assign _78 = host_err_clear;
    assign _3514 = _78 ? _1620 : _3512;
    assign _79 = _3514;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3502 <= _1620;
        else
            _3502 <= _79;
    end
    assign _3018 = ~ _83;
    assign _3516 = _1845 + _2893;
    assign _3517 = _547 ? _3516 : _1845;
    assign _3519 = _2701 ? _1798 : _3517;
    assign _81 = _3519;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1845 <= _1798;
        else
            _1845 <= _81;
    end
    assign _3526 = _1845 == _1796;
    assign _3528 = _3526 ? _2705 : _544;
    assign _83 = host_trace_wrap;
    assign _545 = ~ _544;
    assign _546 = _545 | _83;
    assign _538 = 24'b111111111111111111111111;
    assign _3522 = 24'b000000000000000000000001;
    assign _3521 = f_tr_gap + _3522;
    assign _3523 = _541 ? _3522 : _3521;
    assign _3524 = _513 ? _3523 : f_tr_gap;
    assign _84 = _3524;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tr_gap <= _549;
        else
            f_tr_gap <= _84;
    end
    assign _539 = f_tr_gap == _538;
    assign _534 = f_tr_first | _533;
    assign _540 = _534 | _539;
    assign _541 = _513 & _540;
    assign _547 = _541 & _546;
    assign _3529 = _547 ? _3528 : _544;
    assign _3531 = _2701 ? _1620 : _3529;
    assign _85 = _3531;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _544 <= _1620;
        else
            _544 <= _85;
    end
    assign _87 = host_trace_mask;
    assign _529 = f_chg_now & _87;
    assign _531 = _529 == _1798;
    assign _532 = ~ _531;
    assign _3533 = _513 ? _1620 : f_tr_first;
    assign _3535 = _2701 ? _2705 : _3533;
    assign _88 = _3535;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tr_first <= _1620;
        else
            f_tr_first <= _88;
    end
    assign _517 = ~ f_tr_first;
    assign _512 = ~ _511;
    assign _513 = f_tr_on & _512;
    assign _518 = _513 & _517;
    assign _533 = _518 & _532;
    assign _3017 = _533 & _544;
    assign _3019 = _3017 & _3018;
    assign _89 = _1771;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1774 <= _1798;
        else
            _1774 <= _89;
    end
    assign _1771 = { _672,
                     f_winner };
    assign _3014 = _1771 == _1774;
    assign _3015 = ~ _3014;
    assign _3536 = ~ _1769;
    assign _3537 = _1766 & _3536;
    assign _90 = _3537;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1769 <= _1620;
        else
            _1769 <= _90;
    end
    assign _3538 = _2701 ? _164 : f_tr_on;
    assign _91 = _3538;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tr_on <= _1620;
        else
            f_tr_on <= _91;
    end
    assign _1765 = ~ f_tr_on;
    assign _1764 = _1763 & _162;
    assign _1766 = _1764 & _1765;
    assign _3013 = _1766 & _1769;
    assign _3016 = _3013 & _3015;
    assign _3539 = _3016 | _3019;
    assign _3544 = _3539 ? _2705 : _3542;
    assign _3546 = _2701 ? _1620 : _3544;
    assign _92 = _3546;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3542 <= _1620;
        else
            _3542 <= _92;
    end
    assign _3000 = _341 & _2999;
    assign _3551 = _3000 ? _2705 : _3549;
    assign _3553 = _2701 ? _1620 : _3551;
    assign _94 = _3553;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3549 <= _1620;
        else
            _3549 <= _94;
    end
    assign _3554 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3554;
    assign _96 = f_pkt_drop1;
    assign _3556 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3556;
    assign _97 = f_pkt_drop0;
    assign _3563 = _97 | _96;
    assign _3561 = _405 & _2870;
    assign _2982 = ~ _2981;
    assign _2975 = f_eng_wait & f_eng_push;
    assign _2983 = _2975 & _2982;
    assign _2908 = ~ _2907;
    assign _2904 = _2900 & _2903;
    assign _2909 = _2904 & _2908;
    assign _3558 = _2909 | _2983;
    assign _98 = _3558;
    assign _3559 = f_rx_push & _1046;
    assign _3560 = _3559 | _98;
    assign _3562 = _3560 | _3561;
    assign _3564 = _3562 | _3563;
    assign _3569 = _3564 ? _2705 : _3567;
    assign _3571 = _2701 ? _1620 : _3569;
    assign _99 = _3571;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3567 <= _1620;
        else
            _3567 <= _99;
    end
    assign _3576 = _688[61:61];
    assign _3575 = _649[61:61];
    assign _3577 = _674 ? _3576 : _3575;
    assign _3578 = f_entry_now & _3577;
    assign _3583 = _3578 ? _2705 : _3581;
    assign _103 = host_irq_ack;
    assign _3585 = _103 ? _1620 : _3583;
    assign _3587 = _2701 ? _1620 : _3585;
    assign _104 = _3587;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3581 <= _1620;
        else
            _3581 <= _104;
    end
    assign _3593 = f_policy == _3120;
    assign _3595 = _3593 ? _2705 : _3574;
    assign _3591 = f_policy == _3199;
    assign _3597 = _3591 ? _2705 : _3595;
    assign _3598 = f_viol_now ? _3597 : _3574;
    assign _3599 = _1763 ? _3574 : _3598;
    assign _3589 = _509 == _1790;
    assign _3600 = _3589 ? _3599 : _3574;
    assign _3602 = _2701 ? _1620 : _3600;
    assign _105 = _3602;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3574 <= _1620;
        else
            _3574 <= _105;
    end
    assign _3617 = ~ _3616;
    assign _107 = host_tx_wm;
    assign _3610 = { gnd,
                     _107 };
    assign _3611 = _3610 < _406;
    assign _3612 = ~ _3611;
    assign _109 = host_tx_wm_en;
    assign _3613 = _109 & _3612;
    assign _3605 = 5'b00001;
    assign _3603 = 5'b00000;
    assign _111 = host_rx_wm;
    assign _3604 = _111 == _3603;
    assign _3606 = _3604 ? _3605 : _111;
    assign _3607 = { gnd,
                     _3606 };
    assign _3608 = f_rx_rc < _3607;
    assign _3609 = ~ _3608;
    assign _3614 = _3609 | _3613;
    assign _3618 = _3614 | _3617;
    assign _3619 = _3618 | _3574;
    assign _3620 = _3619 | _3581;
    assign _114 = ram_cov_rdata;
    assign _3621 = ~ f_sweeping;
    assign _3622 = _511 & _3621;
    assign _3624 = _3622 ? _114 : _3193;
    assign _4169 = _3629 == _3483;
    assign _4170 = _3626 & _4169;
    assign _4167 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4171 <= _4167;
        else
            if (_4170)
                _4171 <= _135;
    end
    assign _4163 = _3629 == _3484;
    assign _4164 = _3626 & _4163;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4165 <= _4167;
        else
            if (_4164)
                _4165 <= _135;
    end
    assign _4157 = _3629 == _3485;
    assign _4158 = _3626 & _4157;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4159 <= _4167;
        else
            if (_4158)
                _4159 <= _135;
    end
    assign _4151 = _3629 == _2765;
    assign _4152 = _3626 & _4151;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4153 <= _4167;
        else
            if (_4152)
                _4153 <= _135;
    end
    assign _4145 = _3629 == _3489;
    assign _4146 = _3626 & _4145;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4147 <= _4167;
        else
            if (_4146)
                _4147 <= _135;
    end
    assign _4139 = _3629 == _2764;
    assign _4140 = _3626 & _4139;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4141 <= _4167;
        else
            if (_4140)
                _4141 <= _135;
    end
    assign _4133 = _3629 == _2795;
    assign _4134 = _3626 & _4133;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4135 <= _4167;
        else
            if (_4134)
                _4135 <= _135;
    end
    assign _3631 = _3629 + _2795;
    assign _3632 = _3626 ? _3631 : _3629;
    assign _117 = _3632;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3629 <= _1628;
        else
            _3629 <= _117;
    end
    assign _4127 = _3629 == _1628;
    assign _4128 = _3626 & _4127;
    assign _4100 = _3990 - _4095;
    assign _3640 = 29'b00000000000000000000000000000;
    assign _3642 = 29'b00000000000000000000000000001;
    assign _3643 = ts_hi_m1_n - _3642;
    assign _3636 = ts_reg[2:0];
    assign _3638 = _3636 == _3483;
    assign _3644 = _3638 ? _3643 : ts_hi_m1_n;
    assign _118 = _3644;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            ts_hi_m1_n <= _3640;
        else
            ts_hi_m1_n <= _118;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _4097 = ts_reg[31:3];
    assign _3662 = _3649 + _2795;
    assign _3658 = _3649 == _3483;
    assign _3659 = ~ _3658;
    assign _3656 = _1176[0:0];
    assign _3660 = _3656 & _3659;
    assign _3663 = _3660 ? _3662 : _3649;
    assign _3653 = _1176[0:0];
    assign _3654 = ~ _3653;
    assign _3651 = f_changed[0:0];
    assign _3650 = f_chg_now[0:0];
    assign _3652 = _3650 & _3651;
    assign _3655 = _3652 & _3654;
    assign _3665 = _3655 ? _2795 : _3663;
    assign _3646 = _509 == _1789;
    assign _3666 = _3646 ? _3665 : _3649;
    assign _119 = _3666;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3649 <= _1628;
        else
            _3649 <= _119;
    end
    assign _4088 = _1176[0:0];
    assign _4090 = _4088 ? _3649 : _1628;
    assign _3683 = _3670 + _2795;
    assign _3679 = _3670 == _3483;
    assign _3680 = ~ _3679;
    assign _3677 = _1176[1:1];
    assign _3681 = _3677 & _3680;
    assign _3684 = _3681 ? _3683 : _3670;
    assign _3674 = _1176[1:1];
    assign _3675 = ~ _3674;
    assign _3672 = f_changed[1:1];
    assign _3671 = f_chg_now[1:1];
    assign _3673 = _3671 & _3672;
    assign _3676 = _3673 & _3675;
    assign _3686 = _3676 ? _2795 : _3684;
    assign _3667 = _509 == _1789;
    assign _3687 = _3667 ? _3686 : _3670;
    assign _120 = _3687;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3670 <= _1628;
        else
            _3670 <= _120;
    end
    assign _4085 = _1176[1:1];
    assign _4087 = _4085 ? _3670 : _1628;
    assign _4091 = _4047 ? _4090 : _4087;
    assign _3704 = _3691 + _2795;
    assign _3700 = _3691 == _3483;
    assign _3701 = ~ _3700;
    assign _3698 = _1176[2:2];
    assign _3702 = _3698 & _3701;
    assign _3705 = _3702 ? _3704 : _3691;
    assign _3695 = _1176[2:2];
    assign _3696 = ~ _3695;
    assign _3693 = f_changed[2:2];
    assign _3692 = f_chg_now[2:2];
    assign _3694 = _3692 & _3693;
    assign _3697 = _3694 & _3696;
    assign _3707 = _3697 ? _2795 : _3705;
    assign _3688 = _509 == _1789;
    assign _3708 = _3688 ? _3707 : _3691;
    assign _121 = _3708;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3691 <= _1628;
        else
            _3691 <= _121;
    end
    assign _4081 = _1176[2:2];
    assign _4083 = _4081 ? _3691 : _1628;
    assign _3725 = _3712 + _2795;
    assign _3721 = _3712 == _3483;
    assign _3722 = ~ _3721;
    assign _3719 = _1176[3:3];
    assign _3723 = _3719 & _3722;
    assign _3726 = _3723 ? _3725 : _3712;
    assign _3716 = _1176[3:3];
    assign _3717 = ~ _3716;
    assign _3714 = f_changed[3:3];
    assign _3713 = f_chg_now[3:3];
    assign _3715 = _3713 & _3714;
    assign _3718 = _3715 & _3717;
    assign _3728 = _3718 ? _2795 : _3726;
    assign _3709 = _509 == _1789;
    assign _3729 = _3709 ? _3728 : _3712;
    assign _122 = _3729;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3712 <= _1628;
        else
            _3712 <= _122;
    end
    assign _4078 = _1176[3:3];
    assign _4080 = _4078 ? _3712 : _1628;
    assign _4084 = _4050 ? _4083 : _4080;
    assign _4092 = _4049 ? _4091 : _4084;
    assign _3746 = _3733 + _2795;
    assign _3742 = _3733 == _3483;
    assign _3743 = ~ _3742;
    assign _3740 = _1176[4:4];
    assign _3744 = _3740 & _3743;
    assign _3747 = _3744 ? _3746 : _3733;
    assign _3737 = _1176[4:4];
    assign _3738 = ~ _3737;
    assign _3735 = f_changed[4:4];
    assign _3734 = f_chg_now[4:4];
    assign _3736 = _3734 & _3735;
    assign _3739 = _3736 & _3738;
    assign _3749 = _3739 ? _2795 : _3747;
    assign _3730 = _509 == _1789;
    assign _3750 = _3730 ? _3749 : _3733;
    assign _123 = _3750;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3733 <= _1628;
        else
            _3733 <= _123;
    end
    assign _4073 = _1176[4:4];
    assign _4075 = _4073 ? _3733 : _1628;
    assign _3767 = _3754 + _2795;
    assign _3763 = _3754 == _3483;
    assign _3764 = ~ _3763;
    assign _3761 = _1176[5:5];
    assign _3765 = _3761 & _3764;
    assign _3768 = _3765 ? _3767 : _3754;
    assign _3758 = _1176[5:5];
    assign _3759 = ~ _3758;
    assign _3756 = f_changed[5:5];
    assign _3755 = f_chg_now[5:5];
    assign _3757 = _3755 & _3756;
    assign _3760 = _3757 & _3759;
    assign _3770 = _3760 ? _2795 : _3768;
    assign _3751 = _509 == _1789;
    assign _3771 = _3751 ? _3770 : _3754;
    assign _124 = _3771;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3754 <= _1628;
        else
            _3754 <= _124;
    end
    assign _4070 = _1176[5:5];
    assign _4072 = _4070 ? _3754 : _1628;
    assign _4076 = _4054 ? _4075 : _4072;
    assign _3788 = _3775 + _2795;
    assign _3784 = _3775 == _3483;
    assign _3785 = ~ _3784;
    assign _3782 = _1176[6:6];
    assign _3786 = _3782 & _3785;
    assign _3789 = _3786 ? _3788 : _3775;
    assign _3779 = _1176[6:6];
    assign _3780 = ~ _3779;
    assign _3777 = f_changed[6:6];
    assign _3776 = f_chg_now[6:6];
    assign _3778 = _3776 & _3777;
    assign _3781 = _3778 & _3780;
    assign _3791 = _3781 ? _2795 : _3789;
    assign _3772 = _509 == _1789;
    assign _3792 = _3772 ? _3791 : _3775;
    assign _125 = _3792;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3775 <= _1628;
        else
            _3775 <= _125;
    end
    assign _4066 = _1176[6:6];
    assign _4068 = _4066 ? _3775 : _1628;
    assign _3809 = _3796 + _2795;
    assign _3805 = _3796 == _3483;
    assign _3806 = ~ _3805;
    assign _3803 = _1176[7:7];
    assign _3807 = _3803 & _3806;
    assign _3810 = _3807 ? _3809 : _3796;
    assign _3800 = _1176[7:7];
    assign _3801 = ~ _3800;
    assign _3798 = f_changed[7:7];
    assign _3797 = f_chg_now[7:7];
    assign _3799 = _3797 & _3798;
    assign _3802 = _3799 & _3801;
    assign _3812 = _3802 ? _2795 : _3810;
    assign _3793 = _509 == _1789;
    assign _3813 = _3793 ? _3812 : _3796;
    assign _126 = _3813;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3796 <= _1628;
        else
            _3796 <= _126;
    end
    assign _4063 = _1176[7:7];
    assign _4065 = _4063 ? _3796 : _1628;
    assign _4069 = _4057 ? _4068 : _4065;
    assign _4077 = _4056 ? _4076 : _4069;
    assign _4093 = _4053 ? _4092 : _4077;
    assign _4058 = _1205[7:7];
    assign _4057 = _1205[6:6];
    assign _4059 = _4057 | _4058;
    assign _4055 = _1205[5:5];
    assign _4054 = _1205[4:4];
    assign _4056 = _4054 | _4055;
    assign _4060 = _4056 | _4059;
    assign _4051 = _1205[3:3];
    assign _4050 = _1205[2:2];
    assign _4052 = _4050 | _4051;
    assign _4048 = _1205[1:1];
    assign _4047 = _1205[0:0];
    assign _4049 = _4047 | _4048;
    assign _4053 = _4049 | _4052;
    assign _4061 = _4053 | _4060;
    assign _4094 = _4061 ? _4093 : _1628;
    assign _3831 = _3818 + _2795;
    assign _3827 = _3818 == _3483;
    assign _3828 = ~ _3827;
    assign _3825 = f_changed[0:0];
    assign _3829 = _3825 & _3828;
    assign _3832 = _3829 ? _3831 : _3818;
    assign _3822 = f_changed[0:0];
    assign _3823 = ~ _3822;
    assign _3821 = f_chg_now[0:0];
    assign _3824 = _3821 & _3823;
    assign _3834 = _3824 ? _2795 : _3832;
    assign _3815 = _509 == _1790;
    assign _3820 = _3815 ? _1628 : _3818;
    assign _3814 = _509 == _1789;
    assign _3835 = _3814 ? _3834 : _3820;
    assign _127 = _3835;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3818 <= _1628;
        else
            _3818 <= _127;
    end
    assign _4036 = f_watch[0:0];
    assign _4035 = f_changed[0:0];
    assign _4037 = _4035 & _4036;
    assign _4039 = _4037 ? _3818 : _1628;
    assign _3853 = _3840 + _2795;
    assign _3849 = _3840 == _3483;
    assign _3850 = ~ _3849;
    assign _3847 = f_changed[1:1];
    assign _3851 = _3847 & _3850;
    assign _3854 = _3851 ? _3853 : _3840;
    assign _3844 = f_changed[1:1];
    assign _3845 = ~ _3844;
    assign _3843 = f_chg_now[1:1];
    assign _3846 = _3843 & _3845;
    assign _3856 = _3846 ? _2795 : _3854;
    assign _3837 = _509 == _1790;
    assign _3842 = _3837 ? _1628 : _3840;
    assign _3836 = _509 == _1789;
    assign _3857 = _3836 ? _3856 : _3842;
    assign _128 = _3857;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3840 <= _1628;
        else
            _3840 <= _128;
    end
    assign _4031 = f_watch[1:1];
    assign _4030 = f_changed[1:1];
    assign _4032 = _4030 & _4031;
    assign _4034 = _4032 ? _3840 : _1628;
    assign _4040 = _4034 < _4039;
    assign _4041 = _4040 ? _4039 : _4034;
    assign _3875 = _3862 + _2795;
    assign _3871 = _3862 == _3483;
    assign _3872 = ~ _3871;
    assign _3869 = f_changed[2:2];
    assign _3873 = _3869 & _3872;
    assign _3876 = _3873 ? _3875 : _3862;
    assign _3866 = f_changed[2:2];
    assign _3867 = ~ _3866;
    assign _3865 = f_chg_now[2:2];
    assign _3868 = _3865 & _3867;
    assign _3878 = _3868 ? _2795 : _3876;
    assign _3859 = _509 == _1790;
    assign _3864 = _3859 ? _1628 : _3862;
    assign _3858 = _509 == _1789;
    assign _3879 = _3858 ? _3878 : _3864;
    assign _129 = _3879;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3862 <= _1628;
        else
            _3862 <= _129;
    end
    assign _4024 = f_watch[2:2];
    assign _4023 = f_changed[2:2];
    assign _4025 = _4023 & _4024;
    assign _4027 = _4025 ? _3862 : _1628;
    assign _3897 = _3884 + _2795;
    assign _3893 = _3884 == _3483;
    assign _3894 = ~ _3893;
    assign _3891 = f_changed[3:3];
    assign _3895 = _3891 & _3894;
    assign _3898 = _3895 ? _3897 : _3884;
    assign _3888 = f_changed[3:3];
    assign _3889 = ~ _3888;
    assign _3887 = f_chg_now[3:3];
    assign _3890 = _3887 & _3889;
    assign _3900 = _3890 ? _2795 : _3898;
    assign _3881 = _509 == _1790;
    assign _3886 = _3881 ? _1628 : _3884;
    assign _3880 = _509 == _1789;
    assign _3901 = _3880 ? _3900 : _3886;
    assign _130 = _3901;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3884 <= _1628;
        else
            _3884 <= _130;
    end
    assign _4019 = f_watch[3:3];
    assign _4018 = f_changed[3:3];
    assign _4020 = _4018 & _4019;
    assign _4022 = _4020 ? _3884 : _1628;
    assign _4028 = _4022 < _4027;
    assign _4029 = _4028 ? _4027 : _4022;
    assign _4042 = _4029 < _4041;
    assign _4043 = _4042 ? _4041 : _4029;
    assign _3919 = _3906 + _2795;
    assign _3915 = _3906 == _3483;
    assign _3916 = ~ _3915;
    assign _3913 = f_changed[4:4];
    assign _3917 = _3913 & _3916;
    assign _3920 = _3917 ? _3919 : _3906;
    assign _3910 = f_changed[4:4];
    assign _3911 = ~ _3910;
    assign _3909 = f_chg_now[4:4];
    assign _3912 = _3909 & _3911;
    assign _3922 = _3912 ? _2795 : _3920;
    assign _3903 = _509 == _1790;
    assign _3908 = _3903 ? _1628 : _3906;
    assign _3902 = _509 == _1789;
    assign _3923 = _3902 ? _3922 : _3908;
    assign _131 = _3923;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3906 <= _1628;
        else
            _3906 <= _131;
    end
    assign _4010 = f_watch[4:4];
    assign _4009 = f_changed[4:4];
    assign _4011 = _4009 & _4010;
    assign _4013 = _4011 ? _3906 : _1628;
    assign _3941 = _3928 + _2795;
    assign _3937 = _3928 == _3483;
    assign _3938 = ~ _3937;
    assign _3935 = f_changed[5:5];
    assign _3939 = _3935 & _3938;
    assign _3942 = _3939 ? _3941 : _3928;
    assign _3932 = f_changed[5:5];
    assign _3933 = ~ _3932;
    assign _3931 = f_chg_now[5:5];
    assign _3934 = _3931 & _3933;
    assign _3944 = _3934 ? _2795 : _3942;
    assign _3925 = _509 == _1790;
    assign _3930 = _3925 ? _1628 : _3928;
    assign _3924 = _509 == _1789;
    assign _3945 = _3924 ? _3944 : _3930;
    assign _132 = _3945;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3928 <= _1628;
        else
            _3928 <= _132;
    end
    assign _4005 = f_watch[5:5];
    assign _4004 = f_changed[5:5];
    assign _4006 = _4004 & _4005;
    assign _4008 = _4006 ? _3928 : _1628;
    assign _4014 = _4008 < _4013;
    assign _4015 = _4014 ? _4013 : _4008;
    assign _3963 = _3950 + _2795;
    assign _3959 = _3950 == _3483;
    assign _3960 = ~ _3959;
    assign _3957 = f_changed[6:6];
    assign _3961 = _3957 & _3960;
    assign _3964 = _3961 ? _3963 : _3950;
    assign _3954 = f_changed[6:6];
    assign _3955 = ~ _3954;
    assign _3953 = f_chg_now[6:6];
    assign _3956 = _3953 & _3955;
    assign _3966 = _3956 ? _2795 : _3964;
    assign _3947 = _509 == _1790;
    assign _3952 = _3947 ? _1628 : _3950;
    assign _3946 = _509 == _1789;
    assign _3967 = _3946 ? _3966 : _3952;
    assign _133 = _3967;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3950 <= _1628;
        else
            _3950 <= _133;
    end
    assign _3998 = f_watch[6:6];
    assign _3997 = f_changed[6:6];
    assign _3999 = _3997 & _3998;
    assign _4001 = _3999 ? _3950 : _1628;
    assign _3985 = _3972 + _2795;
    assign _3981 = _3972 == _3483;
    assign _3982 = ~ _3981;
    assign _3979 = f_changed[7:7];
    assign _3983 = _3979 & _3982;
    assign _3986 = _3983 ? _3985 : _3972;
    assign _3976 = f_changed[7:7];
    assign _3977 = ~ _3976;
    assign _3975 = f_chg_now[7:7];
    assign _3978 = _3975 & _3977;
    assign _3988 = _3978 ? _2795 : _3986;
    assign _3969 = _509 == _1790;
    assign _3974 = _3969 ? _1628 : _3972;
    assign _3968 = _509 == _1789;
    assign _3989 = _3968 ? _3988 : _3974;
    assign _134 = _3989;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3972 <= _1628;
        else
            _3972 <= _134;
    end
    assign _3993 = f_watch[7:7];
    assign _3992 = f_changed[7:7];
    assign _3994 = _3992 & _3993;
    assign _3996 = _3994 ? _3972 : _1628;
    assign _4002 = _3996 < _4001;
    assign _4003 = _4002 ? _4001 : _3996;
    assign _4016 = _4003 < _4015;
    assign _4017 = _4016 ? _4015 : _4003;
    assign _4044 = _4017 < _4043;
    assign _4045 = _4044 ? _4043 : _4017;
    assign _4046 = f_unexp_now ? _4045 : _1628;
    assign _4095 = f_amb_now ? _4094 : _4046;
    assign _3990 = ts_reg[2:0];
    assign _4096 = _3990 < _4095;
    assign _4099 = _4096 ? ts_hi_m1 : _4097;
    assign _4101 = { _4099,
                     _4100 };
    assign _4102 = { _4101,
                     _672,
                     _3197,
                     f_pins_s };
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4105 <= _4167;
        else
            _4105 <= _4102;
    end
    assign _135 = _4105;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4129 <= _4167;
        else
            if (_4128)
                _4129 <= _135;
    end
    assign _4122 = _4120 + _2795;
    assign _4112 = _136 + _2572;
    assign _4110 = _136 - _2572;
    assign _4113 = _3626 ? _4112 : _4110;
    assign _2999 = _136 == _2537;
    assign _3625 = ~ _2999;
    assign _3626 = _341 & _3625;
    assign _4108 = _3626 ^ _4107;
    assign _4114 = _4108 ? _4113 : _136;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4117 <= _2577;
        else
            _4117 <= _4114;
    end
    assign _136 = _4117;
    assign _3616 = _136 == _2577;
    assign _4106 = ~ _3616;
    assign _138 = host_vlog_pop;
    assign _4107 = _138 & _4106;
    assign _4123 = _4107 ? _4122 : _4120;
    assign _139 = _4123;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4120 <= _1628;
        else
            _4120 <= _139;
    end
    always @* begin
        case (_4120)
        0:
            _4172 = _4129;
        1:
            _4172 = _4135;
        2:
            _4172 = _4141;
        3:
            _4172 = _4147;
        4:
            _4172 = _4153;
        5:
            _4172 = _4159;
        6:
            _4172 = _4165;
        default:
            _4172 = _4171;
        endcase
    end
    assign _4384 = 5'b11111;
    assign _4385 = _142 == _4384;
    assign _4386 = _4178 & _4385;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4387 <= _1798;
        else
            if (_4386)
                _4387 <= _344;
    end
    assign _4378 = 5'b11110;
    assign _4379 = _142 == _4378;
    assign _4380 = _4178 & _4379;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4381 <= _1798;
        else
            if (_4380)
                _4381 <= _344;
    end
    assign _4372 = 5'b11101;
    assign _4373 = _142 == _4372;
    assign _4374 = _4178 & _4373;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4375 <= _1798;
        else
            if (_4374)
                _4375 <= _344;
    end
    assign _4366 = 5'b11100;
    assign _4367 = _142 == _4366;
    assign _4368 = _4178 & _4367;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4369 <= _1798;
        else
            if (_4368)
                _4369 <= _344;
    end
    assign _4360 = 5'b11011;
    assign _4361 = _142 == _4360;
    assign _4362 = _4178 & _4361;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4363 <= _1798;
        else
            if (_4362)
                _4363 <= _344;
    end
    assign _4354 = 5'b11010;
    assign _4355 = _142 == _4354;
    assign _4356 = _4178 & _4355;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4357 <= _1798;
        else
            if (_4356)
                _4357 <= _344;
    end
    assign _4348 = 5'b11001;
    assign _4349 = _142 == _4348;
    assign _4350 = _4178 & _4349;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4351 <= _1798;
        else
            if (_4350)
                _4351 <= _344;
    end
    assign _4342 = 5'b11000;
    assign _4343 = _142 == _4342;
    assign _4344 = _4178 & _4343;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4345 <= _1798;
        else
            if (_4344)
                _4345 <= _344;
    end
    assign _4336 = 5'b10111;
    assign _4337 = _142 == _4336;
    assign _4338 = _4178 & _4337;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4339 <= _1798;
        else
            if (_4338)
                _4339 <= _344;
    end
    assign _4330 = 5'b10110;
    assign _4331 = _142 == _4330;
    assign _4332 = _4178 & _4331;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4333 <= _1798;
        else
            if (_4332)
                _4333 <= _344;
    end
    assign _4324 = 5'b10101;
    assign _4325 = _142 == _4324;
    assign _4326 = _4178 & _4325;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4327 <= _1798;
        else
            if (_4326)
                _4327 <= _344;
    end
    assign _4318 = 5'b10100;
    assign _4319 = _142 == _4318;
    assign _4320 = _4178 & _4319;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4321 <= _1798;
        else
            if (_4320)
                _4321 <= _344;
    end
    assign _4312 = 5'b10011;
    assign _4313 = _142 == _4312;
    assign _4314 = _4178 & _4313;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4315 <= _1798;
        else
            if (_4314)
                _4315 <= _344;
    end
    assign _4306 = 5'b10010;
    assign _4307 = _142 == _4306;
    assign _4308 = _4178 & _4307;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4309 <= _1798;
        else
            if (_4308)
                _4309 <= _344;
    end
    assign _4300 = 5'b10001;
    assign _4301 = _142 == _4300;
    assign _4302 = _4178 & _4301;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4303 <= _1798;
        else
            if (_4302)
                _4303 <= _344;
    end
    assign _4294 = 5'b10000;
    assign _4295 = _142 == _4294;
    assign _4296 = _4178 & _4295;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4297 <= _1798;
        else
            if (_4296)
                _4297 <= _344;
    end
    assign _4288 = 5'b01111;
    assign _4289 = _142 == _4288;
    assign _4290 = _4178 & _4289;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4291 <= _1798;
        else
            if (_4290)
                _4291 <= _344;
    end
    assign _4282 = 5'b01110;
    assign _4283 = _142 == _4282;
    assign _4284 = _4178 & _4283;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4285 <= _1798;
        else
            if (_4284)
                _4285 <= _344;
    end
    assign _4276 = 5'b01101;
    assign _4277 = _142 == _4276;
    assign _4278 = _4178 & _4277;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4279 <= _1798;
        else
            if (_4278)
                _4279 <= _344;
    end
    assign _4270 = 5'b01100;
    assign _4271 = _142 == _4270;
    assign _4272 = _4178 & _4271;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4273 <= _1798;
        else
            if (_4272)
                _4273 <= _344;
    end
    assign _4264 = 5'b01011;
    assign _4265 = _142 == _4264;
    assign _4266 = _4178 & _4265;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4267 <= _1798;
        else
            if (_4266)
                _4267 <= _344;
    end
    assign _4258 = 5'b01010;
    assign _4259 = _142 == _4258;
    assign _4260 = _4178 & _4259;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4261 <= _1798;
        else
            if (_4260)
                _4261 <= _344;
    end
    assign _4252 = 5'b01001;
    assign _4253 = _142 == _4252;
    assign _4254 = _4178 & _4253;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4255 <= _1798;
        else
            if (_4254)
                _4255 <= _344;
    end
    assign _4246 = 5'b01000;
    assign _4247 = _142 == _4246;
    assign _4248 = _4178 & _4247;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4249 <= _1798;
        else
            if (_4248)
                _4249 <= _344;
    end
    assign _4240 = 5'b00111;
    assign _4241 = _142 == _4240;
    assign _4242 = _4178 & _4241;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4243 <= _1798;
        else
            if (_4242)
                _4243 <= _344;
    end
    assign _4234 = 5'b00110;
    assign _4235 = _142 == _4234;
    assign _4236 = _4178 & _4235;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4237 <= _1798;
        else
            if (_4236)
                _4237 <= _344;
    end
    assign _4228 = 5'b00101;
    assign _4229 = _142 == _4228;
    assign _4230 = _4178 & _4229;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4231 <= _1798;
        else
            if (_4230)
                _4231 <= _344;
    end
    assign _4222 = 5'b00100;
    assign _4223 = _142 == _4222;
    assign _4224 = _4178 & _4223;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4225 <= _1798;
        else
            if (_4224)
                _4225 <= _344;
    end
    assign _4216 = 5'b00011;
    assign _4217 = _142 == _4216;
    assign _4218 = _4178 & _4217;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4219 <= _1798;
        else
            if (_4218)
                _4219 <= _344;
    end
    assign _4210 = 5'b00010;
    assign _4211 = _142 == _4210;
    assign _4212 = _4178 & _4211;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4213 <= _1798;
        else
            if (_4212)
                _4213 <= _344;
    end
    assign _4205 = _142 == _3605;
    assign _4206 = _4178 & _4205;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4207 <= _1798;
        else
            if (_4206)
                _4207 <= _344;
    end
    assign _4185 = f_rx_rc[4:0];
    assign _4186 = _4184 + _4185;
    assign _4180 = _142 + _3605;
    assign _4181 = _4178 ? _4180 : _142;
    assign _4187 = _342 ? _4186 : _4181;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4190 <= _3603;
        else
            _4190 <= _4187;
    end
    assign _142 = _4190;
    assign _4199 = _142 == _3603;
    assign _4200 = _4178 & _4199;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4201 <= _1798;
        else
            if (_4200)
                _4201 <= _344;
    end
    assign _4194 = _4184 + _3605;
    assign _4195 = _4192 ? _4194 : _4184;
    assign _143 = _4195;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4184 <= _3603;
        else
            _4184 <= _143;
    end
    always @* begin
        case (_4184)
        0:
            _4388 = _4201;
        1:
            _4388 = _4207;
        2:
            _4388 = _4213;
        3:
            _4388 = _4219;
        4:
            _4388 = _4225;
        5:
            _4388 = _4231;
        6:
            _4388 = _4237;
        7:
            _4388 = _4243;
        8:
            _4388 = _4249;
        9:
            _4388 = _4255;
        10:
            _4388 = _4261;
        11:
            _4388 = _4267;
        12:
            _4388 = _4273;
        13:
            _4388 = _4279;
        14:
            _4388 = _4285;
        15:
            _4388 = _4291;
        16:
            _4388 = _4297;
        17:
            _4388 = _4303;
        18:
            _4388 = _4309;
        19:
            _4388 = _4315;
        20:
            _4388 = _4321;
        21:
            _4388 = _4327;
        22:
            _4388 = _4333;
        23:
            _4388 = _4339;
        24:
            _4388 = _4345;
        25:
            _4388 = _4351;
        26:
            _4388 = _4357;
        27:
            _4388 = _4363;
        28:
            _4388 = _4369;
        29:
            _4388 = _4375;
        30:
            _4388 = _4381;
        default:
            _4388 = _4387;
        endcase
    end
    assign _4389 = 32'b00000000000000000000000000000001;
    assign _4390 = ts_reg + _4389;
    assign _147 = _4390;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            ts_reg <= _3193;
        else
            ts_reg <= _147;
    end
    assign _3199 = 2'b00;
    assign _3195 = { _3178,
                     f_unexp_now };
    assign _3197 = f_amb_now ? _3199 : _3195;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3200 <= _3199;
        else
            _3200 <= _3197;
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3190 <= _1620;
        else
            _3190 <= f_viol_now;
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3203 <= _3199;
        else
            _3203 <= f_winner;
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3164 <= _1620;
        else
            _3164 <= _1763;
    end
    assign _4391 = _649[60:60];
    assign _4392 = f_in_eval & _4391;
    assign _4393 = ~ _511;
    assign _4465 = _160 & _3109;
    assign _4466 = ~ _4465;
    assign _4415 = _688[23:16];
    assign _4414 = _649[23:16];
    assign _4416 = _674 ? _4415 : _4414;
    assign _4412 = _1199[86:79];
    assign _4411 = _1193[86:79];
    assign _4410 = _1187[86:79];
    assign _4409 = _569[86:79];
    always @* begin
        case (f_winner)
        0:
            _4413 = _4409;
        1:
            _4413 = _4410;
        2:
            _4413 = _4411;
        default:
            _4413 = _4412;
        endcase
    end
    assign _4417 = f_entry_now ? _4416 : _4413;
    assign _4418 = _4417 & f_a_mask;
    assign _4407 = ~ f_a_mask;
    assign _4408 = f_poe & _4407;
    assign _4419 = _4408 | _4418;
    assign _4459 = _4419 | _4458;
    assign _4460 = _4397 ? _4459 : f_poe;
    assign _4462 = _491 ? _1798 : _4460;
    assign _4464 = _2701 ? _1798 : _4462;
    assign _157 = _4464;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_poe <= _1798;
        else
            f_poe <= _157;
    end
    assign _4467 = f_poe & _4466;
    assign _160 = host_open_drain;
    assign _6922 = ~ _160;
    assign _3107 = f_lane1_out & _3101;
    assign _3106 = ~ f_lane1_out;
    assign _3104 = ~ f_lane0_out;
    assign _3105 = _3104 & _3101;
    assign _3103 = f_lane0_out & _3101;
    assign _3102 = ~ f_lane0_out;
    assign _3101 = f_pout[0:0];
    assign _3100 = _501[2:0];
    always @* begin
        case (_3100)
        0:
            _3108 = _3101;
        1:
            _3108 = f_lane0_out;
        2:
            _3108 = _3102;
        3:
            _3108 = _3103;
        4:
            _3108 = _3105;
        5:
            _3108 = f_lane1_out;
        6:
            _3108 = _3106;
        default:
            _3108 = _3107;
        endcase
    end
    assign _3098 = f_lane1_out & _3092;
    assign _3097 = ~ f_lane1_out;
    assign _3095 = ~ f_lane0_out;
    assign _3096 = _3095 & _3092;
    assign _3094 = f_lane0_out & _3092;
    assign _3093 = ~ f_lane0_out;
    assign _3092 = f_pout[1:1];
    assign _3091 = _501[5:3];
    always @* begin
        case (_3091)
        0:
            _3099 = _3092;
        1:
            _3099 = f_lane0_out;
        2:
            _3099 = _3093;
        3:
            _3099 = _3094;
        4:
            _3099 = _3096;
        5:
            _3099 = f_lane1_out;
        6:
            _3099 = _3097;
        default:
            _3099 = _3098;
        endcase
    end
    assign _3089 = f_lane1_out & _3083;
    assign _3088 = ~ f_lane1_out;
    assign _3086 = ~ f_lane0_out;
    assign _3087 = _3086 & _3083;
    assign _3085 = f_lane0_out & _3083;
    assign _3084 = ~ f_lane0_out;
    assign _3083 = f_pout[2:2];
    assign _3082 = _501[8:6];
    always @* begin
        case (_3082)
        0:
            _3090 = _3083;
        1:
            _3090 = f_lane0_out;
        2:
            _3090 = _3084;
        3:
            _3090 = _3085;
        4:
            _3090 = _3087;
        5:
            _3090 = f_lane1_out;
        6:
            _3090 = _3088;
        default:
            _3090 = _3089;
        endcase
    end
    assign _3080 = f_lane1_out & _3074;
    assign _3079 = ~ f_lane1_out;
    assign _3077 = ~ f_lane0_out;
    assign _3078 = _3077 & _3074;
    assign _3076 = f_lane0_out & _3074;
    assign _3075 = ~ f_lane0_out;
    assign _3074 = f_pout[3:3];
    assign _3073 = _501[11:9];
    always @* begin
        case (_3073)
        0:
            _3081 = _3074;
        1:
            _3081 = f_lane0_out;
        2:
            _3081 = _3075;
        3:
            _3081 = _3076;
        4:
            _3081 = _3078;
        5:
            _3081 = f_lane1_out;
        6:
            _3081 = _3079;
        default:
            _3081 = _3080;
        endcase
    end
    assign _3071 = f_lane1_out & _3065;
    assign _3070 = ~ f_lane1_out;
    assign _3068 = ~ f_lane0_out;
    assign _3069 = _3068 & _3065;
    assign _3067 = f_lane0_out & _3065;
    assign _3066 = ~ f_lane0_out;
    assign _3065 = f_pout[4:4];
    assign _3064 = _501[14:12];
    always @* begin
        case (_3064)
        0:
            _3072 = _3065;
        1:
            _3072 = f_lane0_out;
        2:
            _3072 = _3066;
        3:
            _3072 = _3067;
        4:
            _3072 = _3069;
        5:
            _3072 = f_lane1_out;
        6:
            _3072 = _3070;
        default:
            _3072 = _3071;
        endcase
    end
    assign _3062 = f_lane1_out & _3056;
    assign _3061 = ~ f_lane1_out;
    assign _3059 = ~ f_lane0_out;
    assign _3060 = _3059 & _3056;
    assign _3058 = f_lane0_out & _3056;
    assign _3057 = ~ f_lane0_out;
    assign _3056 = f_pout[5:5];
    assign _3055 = _501[17:15];
    always @* begin
        case (_3055)
        0:
            _3063 = _3056;
        1:
            _3063 = f_lane0_out;
        2:
            _3063 = _3057;
        3:
            _3063 = _3058;
        4:
            _3063 = _3060;
        5:
            _3063 = f_lane1_out;
        6:
            _3063 = _3061;
        default:
            _3063 = _3062;
        endcase
    end
    assign _3053 = f_lane1_out & _3047;
    assign _3052 = ~ f_lane1_out;
    assign _3050 = ~ f_lane0_out;
    assign _3051 = _3050 & _3047;
    assign _3049 = f_lane0_out & _3047;
    assign _3048 = ~ f_lane0_out;
    assign _3047 = f_pout[6:6];
    assign _3046 = _501[20:18];
    always @* begin
        case (_3046)
        0:
            _3054 = _3047;
        1:
            _3054 = f_lane0_out;
        2:
            _3054 = _3048;
        3:
            _3054 = _3049;
        4:
            _3054 = _3051;
        5:
            _3054 = f_lane1_out;
        6:
            _3054 = _3052;
        default:
            _3054 = _3053;
        endcase
    end
    assign _3044 = f_lane1_out & _3038;
    assign _3043 = ~ f_lane1_out;
    assign _3041 = ~ f_lane0_out;
    assign _3042 = _3041 & _3038;
    assign _3040 = f_lane0_out & _3038;
    assign _3039 = ~ f_lane0_out;
    assign _6913 = _6912[3:0];
    assign _6915 = { _6913,
                     _2577 };
    assign _6909 = _6908[5:0];
    assign _6911 = { _6909,
                     _3199 };
    assign _6905 = f_tx_sr[6:0];
    assign _6907 = { _6905,
                     _1620 };
    assign _6904 = f_w_tx_pin[0:0];
    assign _6908 = _6904 ? _6907 : f_tx_sr;
    assign _6903 = f_w_tx_pin[1:1];
    assign _6912 = _6903 ? _6911 : _6908;
    assign _6902 = f_w_tx_pin[2:2];
    assign _6916 = _6902 ? _6915 : _6912;
    assign _6917 = _6916 & _4458;
    assign _4454 = _4453[3:0];
    assign _4456 = { _4454,
                     _2577 };
    assign _4450 = _4449[5:0];
    assign _4452 = { _4450,
                     _3199 };
    assign _4446 = _4445[6:0];
    assign _4448 = { _4446,
                     _1620 };
    assign _4443 = 8'b00001111;
    assign _4442 = 8'b00000011;
    always @* begin
        case (_4440)
        0:
            _4445 = _2893;
        1:
            _4445 = _4442;
        2:
            _4445 = _4443;
        default:
            _4445 = _1796;
        endcase
    end
    assign _4435 = f_w_tx_pin[0:0];
    assign _4449 = _4435 ? _4448 : _4445;
    assign _4434 = f_w_tx_pin[1:1];
    assign _4453 = _4434 ? _4452 : _4449;
    assign _4433 = f_w_tx_pin[2:2];
    assign _4457 = _4433 ? _4456 : _4453;
    assign _4420 = ~ f_entry_now;
    assign f_a_tx_en = _4420 & _4425;
    assign _4458 = f_a_tx_en ? _4457 : _1798;
    assign _6900 = ~ _4458;
    assign _6895 = _688[15:8];
    assign _6894 = _649[15:8];
    assign _6896 = _674 ? _6895 : _6894;
    assign _6892 = _1199[78:71];
    assign _6891 = _1193[78:71];
    assign _6890 = _1187[78:71];
    assign _6889 = _569[78:71];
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
    assign _4404 = _688[7:0];
    assign _4403 = _649[7:0];
    assign _4405 = _674 ? _4404 : _4403;
    assign _4401 = _1199[70:63];
    assign _4400 = _1193[70:63];
    assign _4399 = _1187[70:63];
    assign _4398 = _569[70:63];
    always @* begin
        case (f_winner)
        0:
            _4402 = _4398;
        1:
            _4402 = _4399;
        2:
            _4402 = _4400;
        default:
            _4402 = _4401;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4405 : _4402;
    assign _6887 = ~ f_a_mask;
    assign _6888 = f_pout & _6887;
    assign _6899 = _6888 | _6898;
    assign _6901 = _6899 & _6900;
    assign _6918 = _6901 | _6917;
    assign _4395 = _1128 == _3199;
    assign f_drive = _4395 | _1130;
    assign _4397 = f_act_en & f_drive;
    assign _6919 = _4397 ? _6918 : f_pout;
    assign _162 = host_cover_en;
    assign _164 = host_trace_en;
    assign _2699 = _164 & _162;
    assign _2700 = ~ _2699;
    assign _2695 = { gnd,
                     _476 };
    assign _2696 = _2695 < _1858;
    assign _2693 = { gnd,
                     _174 };
    assign _2694 = _2693 < _1858;
    assign _2697 = _2694 & _2696;
    assign _166 = host_crc_expect;
    assign _6880 = 32'b11111111111111111111111111111111;
    assign _4579 = 32'b11101101101110001000001100100000;
    assign _4577 = _4571[31:1];
    assign _4578 = { _1620,
                     _4577 };
    assign _4580 = _4578 ^ _4579;
    assign _4574 = _4571[31:1];
    assign _4575 = { _1620,
                     _4574 };
    assign _4567 = _4561[31:1];
    assign _4568 = { _1620,
                     _4567 };
    assign _4570 = _4568 ^ _4579;
    assign _4564 = _4561[31:1];
    assign _4565 = { _1620,
                     _4564 };
    assign _4557 = _4551[31:1];
    assign _4558 = { _1620,
                     _4557 };
    assign _4560 = _4558 ^ _4579;
    assign _4554 = _4551[31:1];
    assign _4555 = { _1620,
                     _4554 };
    assign _4547 = _4541[31:1];
    assign _4548 = { _1620,
                     _4547 };
    assign _4550 = _4548 ^ _4579;
    assign _4544 = _4541[31:1];
    assign _4545 = { _1620,
                     _4544 };
    assign _4537 = _4531[31:1];
    assign _4538 = { _1620,
                     _4537 };
    assign _4540 = _4538 ^ _4579;
    assign _4534 = _4531[31:1];
    assign _4535 = { _1620,
                     _4534 };
    assign _4527 = _4521[31:1];
    assign _4528 = { _1620,
                     _4527 };
    assign _4530 = _4528 ^ _4579;
    assign _4524 = _4521[31:1];
    assign _4525 = { _1620,
                     _4524 };
    assign _4517 = _4511[31:1];
    assign _4518 = { _1620,
                     _4517 };
    assign _4520 = _4518 ^ _4579;
    assign _4514 = _4511[31:1];
    assign _4515 = { _1620,
                     _4514 };
    assign _4507 = _4501[31:1];
    assign _4508 = { _1620,
                     _4507 };
    assign _4510 = _4508 ^ _4579;
    assign _4504 = _4501[31:1];
    assign _4505 = { _1620,
                     _4504 };
    assign _4498 = _292[127:120];
    assign _4497 = _292[119:112];
    assign _4496 = _292[111:104];
    assign _4495 = _292[103:96];
    assign _4494 = _292[95:88];
    assign _4493 = _292[87:80];
    assign _4492 = _292[79:72];
    assign _4491 = _292[71:64];
    assign _4490 = _292[63:56];
    assign _4489 = _292[55:48];
    assign _4488 = _292[47:40];
    assign _4487 = _292[39:32];
    assign _4486 = _292[31:24];
    assign _4485 = _292[23:16];
    assign _4484 = _292[15:8];
    assign _4483 = _292[7:0];
    assign _4480 = f_sw_cnt[3:0];
    assign _4482 = _4480 - _2572;
    always @* begin
        case (_4482)
        0:
            _4499 = _4483;
        1:
            _4499 = _4484;
        2:
            _4499 = _4485;
        3:
            _4499 = _4486;
        4:
            _4499 = _4487;
        5:
            _4499 = _4488;
        6:
            _4499 = _4489;
        7:
            _4499 = _4490;
        8:
            _4499 = _4491;
        9:
            _4499 = _4492;
        10:
            _4499 = _4493;
        11:
            _4499 = _4494;
        12:
            _4499 = _4495;
        13:
            _4499 = _4496;
        14:
            _4499 = _4497;
        default:
            _4499 = _4498;
        endcase
    end
    assign _4500 = { _549,
                     _4499 };
    assign _4477 = f_sw_cnt == _1635;
    assign _4478 = ~ _4477;
    assign _4582 = _4478 ? _4581 : _4475;
    assign _4475 = _4470 ? _6880 : _4473;
    assign _4583 = f_sweeping ? _4582 : _4475;
    assign _167 = _4583;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4473 <= _6880;
        else
            _4473 <= _167;
    end
    assign _4501 = _4473 ^ _4500;
    assign _4502 = _4501[0:0];
    assign _4511 = _4502 ? _4510 : _4505;
    assign _4512 = _4511[0:0];
    assign _4521 = _4512 ? _4520 : _4515;
    assign _4522 = _4521[0:0];
    assign _4531 = _4522 ? _4530 : _4525;
    assign _4532 = _4531[0:0];
    assign _4541 = _4532 ? _4540 : _4535;
    assign _4542 = _4541[0:0];
    assign _4551 = _4542 ? _4550 : _4545;
    assign _4552 = _4551[0:0];
    assign _4561 = _4552 ? _4560 : _4555;
    assign _4562 = _4561[0:0];
    assign _4571 = _4562 ? _4570 : _4565;
    assign _4572 = _4571[0:0];
    assign _4581 = _4572 ? _4580 : _4575;
    assign _6881 = _4581 ^ _6880;
    assign f_sw_match = _6881 == _166;
    assign _6883 = f_sw_last ? f_sw_match : _6879;
    assign _6885 = _6867 ? _1620 : _6883;
    assign _6874 = f_store_we | _170;
    assign _6875 = _6874 | f_spec_we;
    assign _6877 = _6875 ? _1620 : f_image_valid;
    assign _6879 = _4470 ? _1620 : _6877;
    assign _4586 = 13'b0000000000001;
    assign _4587 = f_sw_cnt + _4586;
    assign _4585 = _4470 ? _1635 : f_sw_cnt;
    assign _4588 = f_sweeping ? _4587 : _4585;
    assign _168 = _4588;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_sw_cnt <= _1635;
        else
            f_sw_cnt <= _168;
    end
    assign f_sw_last = f_sw_cnt == _1860;
    assign _6870 = f_sw_last ? _1620 : _6863;
    assign _170 = host_crc_expect_we;
    assign _6864 = _498 | _464;
    assign _6865 = _6864 | _170;
    assign _6866 = _6865 | f_spec_we;
    assign _6867 = f_sweeping & _6866;
    assign _6872 = _6867 ? _1620 : _6870;
    assign _4469 = ~ f_sweeping;
    assign _6856 = f_entry_now ? _1790 : _509;
    assign _6852 = _6781 ? _1789 : _509;
    assign _6843 = f_policy == _3120;
    assign _6845 = _6843 ? _3199 : _509;
    assign _6842 = f_policy == _1790;
    assign _6847 = _6842 ? _1789 : _6845;
    assign _6841 = f_policy == _3199;
    assign _6849 = _6841 ? _3199 : _6847;
    assign _6850 = f_viol_now ? _6849 : _509;
    assign _1758 = f_chgmask3 & f_multi_eff;
    assign _1760 = _1758 == _1798;
    assign _1751 = _1706 == _1617;
    assign _1746 = 16'b0000000000000000;
    assign _1747 = _1706 == _1746;
    assign _1748 = _1747 & _1728;
    assign _1745 = _1668 == _1702;
    assign _1749 = _1745 | _1748;
    assign _1752 = _1667 ? _1751 : _1749;
    assign _1742 = _1157[3:0];
    assign _1744 = _1742 == _2577;
    assign _1753 = _1744 | _1752;
    assign _1740 = _1706 == _1617;
    assign _1736 = _1706 == _1746;
    assign _1737 = _1736 & _1728;
    assign _1734 = _1668 == _1702;
    assign _1738 = _1734 | _1737;
    assign _1741 = _1667 ? _1740 : _1738;
    assign _1732 = _1686 == _1617;
    assign _1727 = { _1635,
                     f_adjage3 };
    assign _1728 = _1665 < _1727;
    assign _1725 = _1686 == _1746;
    assign _1729 = _1725 & _1728;
    assign _1723 = _1668 == _1683;
    assign _1730 = _1723 | _1729;
    assign _1733 = _1667 ? _1732 : _1730;
    assign _1722 = _1199[104:103];
    always @* begin
        case (_1722)
        0:
            _1754 = vdd;
        1:
            _1754 = _1733;
        2:
            _1754 = _1741;
        default:
            _1754 = _1753;
        endcase
    end
    assign _1721 = ~ _1130;
    assign _1755 = _1721 | _1754;
    assign _1706 = _1199[57:42];
    assign _1708 = _1706 == _1617;
    assign _1701 = 17'b00000000000000000;
    assign _1696 = _1564[73:58];
    assign _1694 = _292[73:58];
    assign _1693 = _558[73:58];
    assign _1691 = f_beat_r == _2765;
    assign _1692 = f_in_fetch & _1691;
    assign _1695 = _1692 ? _1694 : _1693;
    assign _1697 = _618 ? _1696 : _1695;
    assign _1698 = { gnd,
                     _1697 };
    assign _1699 = _1698 + _1679;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1702 <= _1701;
        else
            _1702 <= _1699;
    end
    assign _1703 = _1702 < _1668;
    assign _1704 = ~ _1703;
    assign _1686 = _1199[41:26];
    assign _1688 = _1686 == _1746;
    assign _1678 = 14'b00000000000000;
    assign _1679 = { _1678,
                     _1604 };
    assign _1675 = _1564[57:42];
    assign _1673 = _292[57:42];
    assign _1672 = _558[57:42];
    assign _1670 = f_beat_r == _2765;
    assign _1671 = f_in_fetch & _1670;
    assign _1674 = _1671 ? _1673 : _1672;
    assign _1676 = _618 ? _1675 : _1674;
    assign _1677 = { gnd,
                     _1676 };
    assign _1680 = _1677 + _1679;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1683 <= _1701;
        else
            _1683 <= _1680;
    end
    assign _1668 = { gnd,
                     _1665 };
    assign _1684 = _1668 < _1683;
    assign _1685 = ~ _1684;
    assign _1689 = _1685 | _1688;
    assign _1705 = _1689 & _1704;
    assign _1610 = _1199[25:24];
    always @* begin
        case (_1610)
        0:
            _1665 = f_clk0;
        1:
            _1665 = _602;
        2:
            _1665 = _605;
        default:
            _1665 = _605;
        endcase
    end
    assign _1667 = _1665 == _1617;
    assign _1709 = _1667 ? _1708 : _1705;
    assign _1659 = f_changed_all & f_chgmask3;
    assign _1661 = _1659 == _1798;
    assign _1662 = ~ _1661;
    assign _1658 = f_chgmask3 == _1798;
    assign _1663 = _1658 | _1662;
    assign _1652 = _1199[7:0];
    assign _1650 = _1199[15:8];
    assign _1651 = f_pins_s ^ _1650;
    assign _1653 = _1651 & _1652;
    assign _1655 = _1653 == _1798;
    assign _1656 = f_valid3 & _1655;
    assign _1664 = _1656 & _1663;
    assign _1710 = _1664 & _1709;
    assign _1720 = _1710 & _1719;
    assign _1756 = _1720 & _1755;
    assign _1757 = f_in_eval & _1756;
    assign _1761 = _1757 & _1760;
    assign f_fire3 = _1761 & _1214;
    assign _1179 = f_chgmask0 & f_multi_eff;
    assign _1181 = _1179 == _1798;
    assign _1167 = _1015 == _1617;
    assign _1163 = _1015 == _1746;
    assign _1164 = _1163 & _1141;
    assign _1161 = _610 == _1011;
    assign _1165 = _1161 | _1164;
    assign _1168 = _608 ? _1167 : _1165;
    assign _1158 = _1157[3:0];
    assign _1160 = _1158 == _2577;
    assign _1169 = _1160 | _1168;
    assign _1153 = _1015 == _1617;
    assign _1149 = _1015 == _1746;
    assign _1150 = _1149 & _1141;
    assign _1147 = _610 == _1011;
    assign _1151 = _1147 | _1150;
    assign _1154 = _608 ? _1153 : _1151;
    assign _1145 = _995 == _1617;
    assign _1140 = { _1635,
                     f_adjage0 };
    assign _1141 = _606 < _1140;
    assign _1135 = _995 == _1746;
    assign _1142 = _1135 & _1141;
    assign _1133 = _610 == _992;
    assign _1143 = _1133 | _1142;
    assign _1146 = _608 ? _1145 : _1143;
    assign _1132 = _569[104:103];
    always @* begin
        case (_1132)
        0:
            _1170 = vdd;
        1:
            _1170 = _1146;
        2:
            _1170 = _1154;
        default:
            _1170 = _1169;
        endcase
    end
    assign _1131 = ~ _1130;
    assign _1171 = _1131 | _1170;
    assign _1015 = _569[57:42];
    assign _1017 = _1015 == _1617;
    assign _1005 = f_shadow0[121:106];
    assign _1003 = _292[121:106];
    assign _1002 = _567[121:106];
    assign _1000 = f_beat_r == _2795;
    assign _1001 = f_in_fetch & _1000;
    assign _1004 = _1001 ? _1003 : _1002;
    assign _1006 = _618 ? _1005 : _1004;
    assign _1007 = { gnd,
                     _1006 };
    assign _1008 = _1007 + _988;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1011 <= _1701;
        else
            _1011 <= _1008;
    end
    assign _1012 = _1011 < _610;
    assign _1013 = ~ _1012;
    assign _995 = _569[41:26];
    assign _997 = _995 == _1746;
    assign _988 = { _1678,
                    _987 };
    assign _628 = f_shadow0[105:90];
    assign _623 = _292[105:90];
    assign _622 = _567[105:90];
    assign _620 = f_beat_r == _2795;
    assign _621 = f_in_fetch & _620;
    assign _624 = _621 ? _623 : _622;
    assign _629 = _618 ? _628 : _624;
    assign _630 = { gnd,
                    _629 };
    assign _989 = _630 + _988;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _992 <= _1701;
        else
            _992 <= _989;
    end
    assign _610 = { gnd,
                    _606 };
    assign _993 = _610 < _992;
    assign _994 = ~ _993;
    assign _998 = _994 | _997;
    assign _1014 = _998 & _1013;
    assign _596 = _569[25:24];
    always @* begin
        case (_596)
        0:
            _606 = f_clk0;
        1:
            _606 = _602;
        2:
            _606 = _605;
        default:
            _606 = _605;
        endcase
    end
    assign _608 = _606 == _1617;
    assign _1018 = _608 ? _1017 : _1014;
    assign _590 = f_changed_all & f_chgmask0;
    assign _592 = _590 == _1798;
    assign _593 = ~ _592;
    assign _580 = f_chgmask0 == _1798;
    assign _594 = _580 | _593;
    assign _573 = _569[7:0];
    assign _571 = _569[15:8];
    assign _572 = f_pins_s ^ _571;
    assign _574 = _572 & _573;
    assign _576 = _574 == _1798;
    assign _557 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6831 = f_beat_r == _2765;
    assign _6832 = _6831 ? _292 : _558;
    assign _6823 = f_beat_r + _2795;
    assign _6825 = _674 ? _1628 : _6823;
    assign _6819 = _6781 ? _1628 : f_beat_r;
    assign _6814 = f_policy == _1790;
    assign _6816 = _6814 ? _1628 : f_beat_r;
    assign _3181 = f_changed_all & f_watch;
    assign _3183 = _3181 == _1798;
    assign _3184 = ~ _3183;
    assign _3179 = ~ _1763;
    assign _3180 = f_in_eval & _3179;
    assign f_unexp_now = _3180 & _3184;
    assign _4592 = ~ f_amb_now;
    assign _4593 = _3178 & _4592;
    assign _4595 = _4593 ? _2705 : _4591;
    assign _4596 = _1763 ? _4591 : _4595;
    assign _4591 = f_act_en ? _1620 : _3176;
    assign _4589 = _509 == _1790;
    assign _4597 = _4589 ? _4596 : _4591;
    assign _171 = _4597;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _3176 <= _1620;
        else
            _3176 <= _171;
    end
    assign _3177 = ~ _3176;
    assign _6808 = { _1635,
                     _5525 };
    assign _6804 = _654 & f_tick;
    assign _6803 = 15'b000000000000000;
    assign _6805 = { _6803,
                     _6804 };
    assign _6800 = 16'b0000000000000001;
    assign _6801 = f_clk0 + _6800;
    assign _6797 = f_clk0 == _1617;
    assign _6798 = ~ _6797;
    assign _6799 = f_tick & _6798;
    assign _6802 = _6799 ? _6801 : f_clk0;
    assign _6794 = f_ent_rst[0:0];
    assign _6795 = f_pre_fix & _6794;
    assign _6806 = _6795 ? _6805 : _6802;
    assign _6792 = f_a_rst[0:0];
    assign _680 = f_pf_got == _3489;
    assign _684 = _680 & f_pf_infl;
    assign _678 = f_pf_got[2:2];
    assign _685 = _678 | _684;
    assign _673 = f_pf_loc == _672;
    assign _668 = 6'b000000;
    assign _4646 = _4645 ? _4641 : f_pf_loc;
    assign _172 = _4646;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pf_loc <= _668;
        else
            f_pf_loc <= _172;
    end
    assign _4638 = _4620 ? _4599 : _4603;
    assign _4637 = _4623 ? _4608 : _4613;
    assign _4639 = _4634 ? _4638 : _4637;
    assign _4635 = _4623 | _4625;
    assign _4634 = _4620 | _4621;
    assign _4636 = _4634 | _4635;
    assign _4640 = _4636 ? _4639 : _4613;
    assign _4631 = _4602 ? _4599 : _4603;
    assign _4630 = _4611 ? _4608 : _4613;
    assign _4632 = _4627 ? _4631 : _4630;
    assign _4628 = _4611 | _4616;
    assign _4627 = _4602 | _4606;
    assign _4629 = _4627 | _4628;
    assign _4633 = _4629 ? _4632 : _4613;
    assign _1714 = _1199[62:62];
    assign _1713 = _1711 == _2577;
    assign _1715 = _1713 & _1714;
    assign _1716 = _1715 & f_tx_last;
    assign _1717 = ~ _1716;
    assign _1711 = _1199[61:58];
    always @* begin
        case (_1711)
        0:
            _1718 = _1717;
        1:
            _1718 = _1034;
        2:
            _1718 = _1038;
        3:
            _1718 = _1042;
        4:
            _1718 = f_tx_empty;
        5:
            _1718 = _1046;
        6:
            _1718 = f_flag6;
        7:
            _1718 = _1086;
        8:
            _1718 = _1091;
        9:
            _1718 = _1094;
        10:
            _1718 = _1097;
        11:
            _1718 = _1100;
        12:
            _1718 = _1105;
        13:
            _1718 = _1108;
        14:
            _1718 = _1119;
        default:
            _1718 = _1122;
        endcase
    end
    assign _1719 = _1718 ^ _1714;
    assign _4625 = _4616 & _1719;
    assign _4623 = _4611 & _1501;
    assign _4621 = _4606 & _1335;
    assign _1023 = _569[62:62];
    assign _1022 = _1020 == _2577;
    assign _1024 = _1022 & _1023;
    assign _1028 = _1024 & f_tx_last;
    assign _1029 = ~ _1028;
    assign _1020 = _569[61:58];
    always @* begin
        case (_1020)
        0:
            _1123 = _1029;
        1:
            _1123 = _1034;
        2:
            _1123 = _1038;
        3:
            _1123 = _1042;
        4:
            _1123 = f_tx_empty;
        5:
            _1123 = _1046;
        6:
            _1123 = f_flag6;
        7:
            _1123 = _1086;
        8:
            _1123 = _1091;
        9:
            _1123 = _1094;
        10:
            _1123 = _1097;
        11:
            _1123 = _1100;
        12:
            _1123 = _1105;
        13:
            _1123 = _1108;
        14:
            _1123 = _1119;
        default:
            _1123 = _1122;
        endcase
    end
    assign _1124 = _1123 ^ _1023;
    assign _4620 = _4602 & _1124;
    assign _4622 = _4620 | _4621;
    assign _4624 = _4622 | _4623;
    assign _4626 = _4624 | _4625;
    assign _4641 = _4626 ? _4640 : _4633;
    assign _4642 = _4641 == f_pf_loc;
    assign _4643 = ~ _4642;
    assign _4619 = ~ f_pf_on;
    assign _4644 = _4619 | _4643;
    assign _4614 = _4613 == _672;
    assign _4615 = ~ _4614;
    assign _4616 = f_valid3 & _4615;
    assign _4609 = _4608 == _672;
    assign _4610 = ~ _4609;
    assign _4611 = f_valid2 & _4610;
    assign _4604 = _4603 == _672;
    assign _4605 = ~ _4604;
    assign _4606 = f_valid1 & _4605;
    assign _174 = host_start_loc;
    assign _4613 = _1199[110:105];
    assign _4608 = _1193[110:105];
    assign _4603 = _1187[110:105];
    assign _1543 = f_chgmask2 & f_multi_eff;
    assign _1545 = _1543 == _1798;
    assign _1536 = _1488 == _1617;
    assign _1532 = _1488 == _1746;
    assign _1533 = _1532 & _1513;
    assign _1530 = _1401 == _1484;
    assign _1534 = _1530 | _1533;
    assign _1537 = _1400 ? _1536 : _1534;
    assign _1527 = _1157[3:0];
    assign _1529 = _1527 == _2577;
    assign _1538 = _1529 | _1537;
    assign _1525 = _1488 == _1617;
    assign _1521 = _1488 == _1746;
    assign _1522 = _1521 & _1513;
    assign _1519 = _1401 == _1484;
    assign _1523 = _1519 | _1522;
    assign _1526 = _1400 ? _1525 : _1523;
    assign _1517 = _1468 == _1617;
    assign _1512 = { _1635,
                     f_adjage2 };
    assign _1513 = _1398 < _1512;
    assign _1507 = _1468 == _1746;
    assign _1514 = _1507 & _1513;
    assign _1505 = _1401 == _1465;
    assign _1515 = _1505 | _1514;
    assign _1518 = _1400 ? _1517 : _1515;
    assign _1504 = _1193[104:103];
    always @* begin
        case (_1504)
        0:
            _1539 = vdd;
        1:
            _1539 = _1518;
        2:
            _1539 = _1526;
        default:
            _1539 = _1538;
        endcase
    end
    assign _1503 = ~ _1130;
    assign _1540 = _1503 | _1539;
    assign _1496 = _1193[62:62];
    assign _1495 = _1493 == _2577;
    assign _1497 = _1495 & _1496;
    assign _1498 = _1497 & f_tx_last;
    assign _1499 = ~ _1498;
    assign _1493 = _1193[61:58];
    always @* begin
        case (_1493)
        0:
            _1500 = _1499;
        1:
            _1500 = _1034;
        2:
            _1500 = _1038;
        3:
            _1500 = _1042;
        4:
            _1500 = f_tx_empty;
        5:
            _1500 = _1046;
        6:
            _1500 = f_flag6;
        7:
            _1500 = _1086;
        8:
            _1500 = _1091;
        9:
            _1500 = _1094;
        10:
            _1500 = _1097;
        11:
            _1500 = _1100;
        12:
            _1500 = _1105;
        13:
            _1500 = _1108;
        14:
            _1500 = _1119;
        default:
            _1500 = _1122;
        endcase
    end
    assign _1501 = _1500 ^ _1496;
    assign _1488 = _1193[57:42];
    assign _1490 = _1488 == _1617;
    assign _1478 = f_shadow2[89:74];
    assign _1476 = _292[89:74];
    assign _1475 = _561[89:74];
    assign _1473 = f_beat_r == _3489;
    assign _1474 = f_in_fetch & _1473;
    assign _1477 = _1474 ? _1476 : _1475;
    assign _1479 = _618 ? _1478 : _1477;
    assign _1480 = { gnd,
                     _1479 };
    assign _1481 = _1480 + _1461;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1484 <= _1701;
        else
            _1484 <= _1481;
    end
    assign _1485 = _1484 < _1401;
    assign _1486 = ~ _1485;
    assign _1468 = _1193[41:26];
    assign _1470 = _1468 == _1746;
    assign _1461 = { _1678,
                     _1460 };
    assign _1411 = f_shadow2[73:58];
    assign _1406 = _292[73:58];
    assign _1405 = _561[73:58];
    assign _1403 = f_beat_r == _3489;
    assign _1404 = f_in_fetch & _1403;
    assign _1407 = _1404 ? _1406 : _1405;
    assign _1412 = _618 ? _1411 : _1407;
    assign _1413 = { gnd,
                     _1412 };
    assign _1462 = _1413 + _1461;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1465 <= _1701;
        else
            _1465 <= _1462;
    end
    assign _1401 = { gnd,
                     _1398 };
    assign _1466 = _1401 < _1465;
    assign _1467 = ~ _1466;
    assign _1471 = _1467 | _1470;
    assign _1487 = _1471 & _1486;
    assign _1397 = _1193[25:24];
    always @* begin
        case (_1397)
        0:
            _1398 = f_clk0;
        1:
            _1398 = _602;
        2:
            _1398 = _605;
        default:
            _1398 = _605;
        endcase
    end
    assign _1400 = _1398 == _1617;
    assign _1491 = _1400 ? _1490 : _1487;
    assign _1391 = f_changed_all & f_chgmask2;
    assign _1393 = _1391 == _1798;
    assign _1394 = ~ _1393;
    assign _1390 = f_chgmask2 == _1798;
    assign _1395 = _1390 | _1394;
    assign _1384 = _1193[7:0];
    assign _1382 = _1193[15:8];
    assign _1383 = f_pins_s ^ _1382;
    assign _1385 = _1383 & _1384;
    assign _1387 = _1385 == _1798;
    assign _1388 = f_valid2 & _1387;
    assign _1396 = _1388 & _1395;
    assign _1492 = _1396 & _1491;
    assign _1502 = _1492 & _1501;
    assign _1541 = _1502 & _1540;
    assign _1542 = f_in_eval & _1541;
    assign _1546 = _1542 & _1545;
    assign f_fire2 = _1546 & _1214;
    assign _1550 = f_fire2 ? _1790 : _3120;
    assign _1213 = f_policy == _1789;
    assign f_valid3 = _1199[111:111];
    assign _1203 = f_valid3 ? f_chgmask3 : _1798;
    assign f_valid2 = _1193[111:111];
    assign _1197 = f_valid2 ? f_chgmask2 : _1798;
    assign _1191 = f_valid1 ? f_chgmask1 : _1798;
    assign _1185 = f_valid0 ? f_chgmask0 : _1798;
    assign _1186 = f_watch | _1185;
    assign _1192 = _1186 | _1191;
    assign _1198 = _1192 | _1197;
    assign f_relevant = _1198 | _1203;
    assign _1205 = f_multi_eff & f_relevant;
    assign _1207 = _1205 == _1798;
    assign _1208 = ~ _1207;
    assign f_amb_now = f_in_eval & _1208;
    assign _1210 = ~ f_amb_now;
    assign _1214 = _1210 | _1213;
    assign _1177 = f_changed & f_chg_now;
    assign _4651 = f_changed & f_chg_now;
    assign _4652 = _1176 | _4651;
    assign _4648 = _509 == _1790;
    assign _4650 = _4648 ? _1798 : _1176;
    assign _4647 = _509 == _1789;
    assign _4653 = _4647 ? _4652 : _4650;
    assign _4655 = _2701 ? _1798 : _4653;
    assign _175 = _4655;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1176 <= _1798;
        else
            _1176 <= _175;
    end
    assign f_multi_eff = _1176 | _1177;
    assign _1377 = f_chgmask1 & f_multi_eff;
    assign _1379 = _1377 == _1798;
    assign _1370 = _1322 == _1617;
    assign _1366 = _1322 == _1746;
    assign _1367 = _1366 & _1347;
    assign _1364 = _1235 == _1318;
    assign _1368 = _1364 | _1367;
    assign _1371 = _1234 ? _1370 : _1368;
    assign _1155 = 16'b1010110011100001;
    assign _4660 = _1157[10:10];
    assign _4659 = _1157[12:12];
    assign _4661 = _4659 ^ _4660;
    assign _4658 = _1157[13:13];
    assign _4662 = _4658 ^ _4661;
    assign _4657 = _1157[15:15];
    assign _4663 = _4657 ^ _4662;
    assign _4656 = _1157[14:0];
    assign _4664 = { _4656,
                     _4663 };
    assign _176 = _4664;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1157 <= _1155;
        else
            _1157 <= _176;
    end
    assign _1361 = _1157[3:0];
    assign _1363 = _1361 == _2577;
    assign _1372 = _1363 | _1371;
    assign _1359 = _1322 == _1617;
    assign _1355 = _1322 == _1746;
    assign _1356 = _1355 & _1347;
    assign _1353 = _1235 == _1318;
    assign _1357 = _1353 | _1356;
    assign _1360 = _1234 ? _1359 : _1357;
    assign _1351 = _1302 == _1617;
    assign _1346 = { _1635,
                     f_adjage1 };
    assign _1347 = _1232 < _1346;
    assign _1341 = _1302 == _1746;
    assign _1348 = _1341 & _1347;
    assign _1339 = _1235 == _1299;
    assign _1349 = _1339 | _1348;
    assign _1352 = _1234 ? _1351 : _1349;
    assign _1338 = _1187[104:103];
    always @* begin
        case (_1338)
        0:
            _1373 = vdd;
        1:
            _1373 = _1352;
        2:
            _1373 = _1360;
        default:
            _1373 = _1372;
        endcase
    end
    assign _178 = host_role;
    assign _4665 = _2701 ? _178 : _1128;
    assign _179 = _4665;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1128 <= _3199;
        else
            _1128 <= _179;
    end
    assign _1130 = _1128 == _1790;
    assign _1337 = ~ _1130;
    assign _1374 = _1337 | _1373;
    assign _4669 = _2855 ? _2705 : _4667;
    assign _4667 = _2821 ? _2705 : _1122;
    assign _4670 = _2055 ? _4669 : _4667;
    assign _4672 = _2806 ? _1620 : _4670;
    assign _4674 = _2804 ? _1620 : _4672;
    assign _180 = _4674;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1122 <= _1620;
        else
            _1122 <= _180;
    end
    assign _5172 = _4693[7:0];
    assign _5173 = _5172 == _4971;
    assign _5138 = _4693[7:0];
    assign _5139 = _5138 + _4971;
    assign _5140 = { _1798,
                     _5139 };
    assign _5134 = 16'b1010000000000001;
    assign _5132 = _5126[15:1];
    assign _5133 = { _1620,
                     _5132 };
    assign _5135 = _5133 ^ _5134;
    assign _5129 = _5126[15:1];
    assign _5130 = { _1620,
                     _5129 };
    assign _5122 = _5116[15:1];
    assign _5123 = { _1620,
                     _5122 };
    assign _5125 = _5123 ^ _5134;
    assign _5119 = _5116[15:1];
    assign _5120 = { _1620,
                     _5119 };
    assign _5112 = _5106[15:1];
    assign _5113 = { _1620,
                     _5112 };
    assign _5115 = _5113 ^ _5134;
    assign _5109 = _5106[15:1];
    assign _5110 = { _1620,
                     _5109 };
    assign _5102 = _5096[15:1];
    assign _5103 = { _1620,
                     _5102 };
    assign _5105 = _5103 ^ _5134;
    assign _5099 = _5096[15:1];
    assign _5100 = { _1620,
                     _5099 };
    assign _5092 = _5086[15:1];
    assign _5093 = { _1620,
                     _5092 };
    assign _5095 = _5093 ^ _5134;
    assign _5089 = _5086[15:1];
    assign _5090 = { _1620,
                     _5089 };
    assign _5082 = _5076[15:1];
    assign _5083 = { _1620,
                     _5082 };
    assign _5085 = _5083 ^ _5134;
    assign _5079 = _5076[15:1];
    assign _5080 = { _1620,
                     _5079 };
    assign _5072 = _5066[15:1];
    assign _5073 = { _1620,
                     _5072 };
    assign _5075 = _5073 ^ _5134;
    assign _5069 = _5066[15:1];
    assign _5070 = { _1620,
                     _5069 };
    assign _5062 = _5056[15:1];
    assign _5063 = { _1620,
                     _5062 };
    assign _5065 = _5063 ^ _5134;
    assign _5059 = _5056[15:1];
    assign _5060 = { _1620,
                     _5059 };
    assign _5055 = { _1798,
                     _4971 };
    assign _5056 = _4693 ^ _5055;
    assign _5057 = _5056[0:0];
    assign _5066 = _5057 ? _5065 : _5060;
    assign _5067 = _5066[0:0];
    assign _5076 = _5067 ? _5075 : _5070;
    assign _5077 = _5076[0:0];
    assign _5086 = _5077 ? _5085 : _5080;
    assign _5087 = _5086[0:0];
    assign _5096 = _5087 ? _5095 : _5090;
    assign _5097 = _5096[0:0];
    assign _5106 = _5097 ? _5105 : _5100;
    assign _5107 = _5106[0:0];
    assign _5116 = _5107 ? _5115 : _5110;
    assign _5117 = _5116[0:0];
    assign _5126 = _5117 ? _5125 : _5120;
    assign _5127 = _5126[0:0];
    assign _5136 = _5127 ? _5135 : _5130;
    assign _5050 = 8'b00000111;
    assign _5047 = _5042[6:0];
    assign _5049 = { _5047,
                     _1620 };
    assign _5051 = _5049 ^ _5050;
    assign _5044 = _5042[6:0];
    assign _5046 = { _5044,
                     _1620 };
    assign _5037 = _5032[6:0];
    assign _5039 = { _5037,
                     _1620 };
    assign _5041 = _5039 ^ _5050;
    assign _5034 = _5032[6:0];
    assign _5036 = { _5034,
                     _1620 };
    assign _5027 = _5022[6:0];
    assign _5029 = { _5027,
                     _1620 };
    assign _5031 = _5029 ^ _5050;
    assign _5024 = _5022[6:0];
    assign _5026 = { _5024,
                     _1620 };
    assign _5017 = _5012[6:0];
    assign _5019 = { _5017,
                     _1620 };
    assign _5021 = _5019 ^ _5050;
    assign _5014 = _5012[6:0];
    assign _5016 = { _5014,
                     _1620 };
    assign _5007 = _5002[6:0];
    assign _5009 = { _5007,
                     _1620 };
    assign _5011 = _5009 ^ _5050;
    assign _5004 = _5002[6:0];
    assign _5006 = { _5004,
                     _1620 };
    assign _4997 = _4992[6:0];
    assign _4999 = { _4997,
                     _1620 };
    assign _5001 = _4999 ^ _5050;
    assign _4994 = _4992[6:0];
    assign _4996 = { _4994,
                     _1620 };
    assign _4987 = _4982[6:0];
    assign _4989 = { _4987,
                     _1620 };
    assign _4991 = _4989 ^ _5050;
    assign _4984 = _4982[6:0];
    assign _4986 = { _4984,
                     _1620 };
    assign _4977 = _4972[6:0];
    assign _4979 = { _4977,
                     _1620 };
    assign _4981 = _4979 ^ _5050;
    assign _4974 = _4972[6:0];
    assign _4976 = { _4974,
                     _1620 };
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4970 <= _1798;
        else
            _4970 <= _4967;
    end
    assign _4696 = _186[2:2];
    assign _4971 = _4696 ? _4970 : f_eng_d;
    assign _4695 = _4693[7:0];
    assign _4972 = _4695 ^ _4971;
    assign _4973 = _4972[7:7];
    assign _4982 = _4973 ? _4981 : _4976;
    assign _4983 = _4982[7:7];
    assign _4992 = _4983 ? _4991 : _4986;
    assign _4993 = _4992[7:7];
    assign _5002 = _4993 ? _5001 : _4996;
    assign _5003 = _5002[7:7];
    assign _5012 = _5003 ? _5011 : _5006;
    assign _5013 = _5012[7:7];
    assign _5022 = _5013 ? _5021 : _5016;
    assign _5023 = _5022[7:7];
    assign _5032 = _5023 ? _5031 : _5026;
    assign _5033 = _5032[7:7];
    assign _5042 = _5033 ? _5041 : _5036;
    assign _5043 = _5042[7:7];
    assign _5052 = _5043 ? _5051 : _5046;
    assign _5053 = { _1798,
                     _5052 };
    assign _4689 = _4675 == _1790;
    assign _4692 = _4689 ? _1617 : _1746;
    assign _5144 = _4675 == _3199;
    assign _5146 = _5144 ? _1746 : _4692;
    assign _5142 = _4684 ? _5141 : _2712;
    assign _5147 = _4678 ? _5146 : _5142;
    assign _181 = _5147;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2712 <= _1746;
        else
            _2712 <= _181;
    end
    assign _5163 = _4684 ? _1620 : _4687;
    assign _5159 = f_w_rx_pin[2:2];
    assign _5157 = f_w_rx_op == _3199;
    assign _5158 = _1763 & _5157;
    assign _5160 = _5158 & _5159;
    assign _5155 = _5154 | _342;
    assign _5161 = _5155 | _5160;
    assign _5165 = _5161 ? _2705 : _5163;
    assign _5167 = _4678 ? _1620 : _5165;
    assign _182 = _5167;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4687 <= _1620;
        else
            _4687 <= _182;
    end
    assign _4693 = _4687 ? _4692 : _2712;
    always @* begin
        case (_4675)
        0:
            _5141 = _4693;
        1:
            _5141 = _5053;
        2:
            _5141 = _5136;
        default:
            _5141 = _5140;
        endcase
    end
    assign _5171 = _5141 == _1746;
    assign _5169 = _4675 == _3120;
    assign _5174 = _5169 ? _5173 : _5171;
    assign _4680 = f_act_en & _3388;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4683 <= _1620;
        else
            _4683 <= _4680;
    end
    assign _4679 = _186[2:2];
    assign _4684 = _4679 ? _4683 : f_eng_push;
    assign _5175 = _4684 ? _5174 : _1118;
    assign _4675 = _186[1:0];
    assign _4677 = _4675 == _3199;
    assign _4678 = _2701 | _4677;
    assign _5177 = _4678 ? _1620 : _5175;
    assign _183 = _5177;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1118 <= _1620;
        else
            _1118 <= _183;
    end
    assign _5184 = _5183 ^ _190;
    assign _5185 = _5184 & _188;
    assign _5187 = _5185 == _1746;
    assign _5178 = ~ _364;
    assign _5188 = _5178 & _5187;
    assign _5190 = _5188 ? _2705 : _1115;
    assign _5191 = _2064 ? _5190 : _1115;
    assign _5192 = _2855 ? _1115 : _5191;
    assign _5193 = _2055 ? _5192 : _1115;
    assign _5195 = _2806 ? _1620 : _5193;
    assign _5197 = _2804 ? _1620 : _5195;
    assign _184 = _5197;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1115 <= _1620;
        else
            _1115 <= _184;
    end
    assign _186 = host_crc_cfg;
    assign _1109 = _186[1:0];
    assign _1111 = _1109 == _3199;
    assign _1112 = ~ _1111;
    assign _1119 = _1112 ? _1118 : _1115;
    assign _188 = host_lane1_sync_mask;
    assign _190 = host_lane1_sync;
    assign _5235 = g_crc[31:16];
    assign _5236 = _5235 ^ _190;
    assign _5237 = _5236 & _188;
    assign _5239 = _5237 == _1746;
    assign _5210 = _2846 == _5209;
    assign _5211 = ~ _5210;
    assign _5213 = _5204 ? _5212 : g_crc_bad;
    assign _5214 = _2064 ? _5213 : g_crc_bad;
    assign _5215 = _2855 ? g_crc_bad : _5214;
    assign _5216 = _2055 ? _5215 : g_crc_bad;
    assign _5218 = _2806 ? _1620 : _5216;
    assign _191 = _5218;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_crc_bad <= _1620;
        else
            g_crc_bad <= _191;
    end
    assign _5212 = g_crc_bad | _5211;
    assign _5229 = ~ _5212;
    assign _5227 = 6'b000001;
    assign _5228 = g_left == _5227;
    assign _5230 = _5228 ? _5229 : _1108;
    assign _5231 = _5204 ? _5230 : _1108;
    assign _5232 = _2064 ? _5231 : _1108;
    assign _5233 = _2855 ? _1108 : _5232;
    assign _5234 = _2055 ? _5233 : _1108;
    assign _5222 = ~ _2804;
    assign _5220 = ~ _2806;
    assign _5219 = g_rx_push & _364;
    assign _5221 = _5219 & _5220;
    assign _5223 = _5221 & _5222;
    assign _192 = _5223;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_resid_chk <= _1620;
        else
            g_resid_chk <= _192;
    end
    assign _5240 = g_resid_chk ? _5239 : _5234;
    assign _5242 = _2806 ? _1620 : _5240;
    assign _5244 = _2804 ? _1620 : _5242;
    assign _193 = _5244;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1108 <= _1620;
        else
            _1108 <= _193;
    end
    assign _5248 = _2794 ? _2705 : _5246;
    assign _5246 = _2760 ? _2705 : _1100;
    assign _5249 = _2373 ? _5248 : _5246;
    assign _5251 = _2745 ? _1620 : _5249;
    assign _5253 = _2743 ? _1620 : _5251;
    assign _194 = _5253;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1100 <= _1620;
        else
            _1100 <= _194;
    end
    assign _5260 = _5259 ^ _199;
    assign _5261 = _5260 & _197;
    assign _5263 = _5261 == _1746;
    assign _5254 = ~ _420;
    assign _5264 = _5254 & _5263;
    assign _5266 = _5264 ? _2705 : _1097;
    assign _5267 = _2382 ? _5266 : _1097;
    assign _5268 = _2794 ? _1097 : _5267;
    assign _5269 = _2373 ? _5268 : _1097;
    assign _5271 = _2745 ? _1620 : _5269;
    assign _5273 = _2743 ? _1620 : _5271;
    assign _195 = _5273;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1097 <= _1620;
        else
            _1097 <= _195;
    end
    assign _197 = host_lane0_sync_mask;
    assign _199 = host_lane0_sync;
    assign _5311 = g_crc_0[31:16];
    assign _5312 = _5311 ^ _199;
    assign _5313 = _5312 & _197;
    assign _5315 = _5313 == _1746;
    assign _5286 = _2785 == _5285;
    assign _5287 = ~ _5286;
    assign _5289 = _5280 ? _5288 : g_crc_bad_0;
    assign _5290 = _2382 ? _5289 : g_crc_bad_0;
    assign _5291 = _2794 ? g_crc_bad_0 : _5290;
    assign _5292 = _2373 ? _5291 : g_crc_bad_0;
    assign _5294 = _2745 ? _1620 : _5292;
    assign _200 = _5294;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_crc_bad_0 <= _1620;
        else
            g_crc_bad_0 <= _200;
    end
    assign _5288 = g_crc_bad_0 | _5287;
    assign _5305 = ~ _5288;
    assign _5304 = g_left_0 == _5227;
    assign _5306 = _5304 ? _5305 : _1094;
    assign _5307 = _5280 ? _5306 : _1094;
    assign _5308 = _2382 ? _5307 : _1094;
    assign _5309 = _2794 ? _1094 : _5308;
    assign _5310 = _2373 ? _5309 : _1094;
    assign _5298 = ~ _2743;
    assign _5296 = ~ _2745;
    assign _5295 = g_rx_push_0 & _420;
    assign _5297 = _5295 & _5296;
    assign _5299 = _5297 & _5298;
    assign _201 = _5299;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_resid_chk_0 <= _1620;
        else
            g_resid_chk_0 <= _201;
    end
    assign _5316 = g_resid_chk_0 ? _5315 : _5310;
    assign _5318 = _2745 ? _1620 : _5316;
    assign _5320 = _2743 ? _1620 : _5318;
    assign _202 = _5320;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1094 <= _1620;
        else
            _1094 <= _202;
    end
    assign _204 = host_match_addr;
    assign _1085 = f_rx_sr[7:1];
    assign _1086 = _1085 == _204;
    assign _1081 = _1067[7:7];
    assign _1079 = _1067[6:6];
    assign _1077 = _1067[5:5];
    assign _1075 = _1067[4:4];
    assign _1073 = _1067[3:3];
    assign _1071 = _1067[2:2];
    assign _1069 = _1067[1:1];
    assign _5335 = f_w_rx_op == _1790;
    assign _5333 = f_w_rx_op == _1789;
    assign _5336 = _5333 | _5335;
    assign _5337 = _1763 & _5336;
    assign _5384 = _5337 ? _5383 : _1798;
    assign _5386 = _5331 ? _1798 : _5384;
    assign _205 = _5386;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1067 <= _1798;
        else
            _1067 <= _205;
    end
    assign _1068 = _1067[0:0];
    assign _1070 = _1068 ^ _1069;
    assign _1072 = _1070 ^ _1071;
    assign _1074 = _1072 ^ _1073;
    assign _1076 = _1074 ^ _1075;
    assign _1078 = _1076 ^ _1077;
    assign _1080 = _1078 ^ _1079;
    assign _1082 = _1080 ^ _1081;
    assign _5327 = f_w_rx_pin[1:1];
    assign _5326 = f_w_rx_op == _3120;
    assign _5328 = _5326 & _5327;
    assign _5323 = f_w_rx_pin[2:2];
    assign _5322 = f_w_rx_op == _3199;
    assign _5324 = _5322 & _5323;
    assign _5329 = _5324 | _5328;
    assign _5330 = _1763 & _5329;
    assign _5331 = _2701 | _5330;
    assign _5388 = _5331 ? _1620 : _1083;
    assign _206 = _5388;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1064 <= _1620;
        else
            _1064 <= _206;
    end
    assign _1083 = _1064 ^ _1082;
    assign _1060 = f_rx_sr[7:7];
    assign _1058 = f_rx_sr[6:6];
    assign _1056 = f_rx_sr[5:5];
    assign _1054 = f_rx_sr[4:4];
    assign _1052 = f_rx_sr[3:3];
    assign _1050 = f_rx_sr[2:2];
    assign _1048 = f_rx_sr[1:1];
    assign _1047 = f_rx_sr[0:0];
    assign _1049 = _1047 ^ _1048;
    assign _1051 = _1049 ^ _1050;
    assign _1053 = _1051 ^ _1052;
    assign _1055 = _1053 ^ _1054;
    assign _1057 = _1055 ^ _1056;
    assign _1059 = _1057 ^ _1058;
    assign _1061 = _1059 ^ _1060;
    assign _208 = host_par_run;
    assign f_flag6 = _208 ? _1083 : _1061;
    assign _5426 = f_rx_used + _5227;
    assign _5424 = f_rx_used - _5227;
    assign _5427 = _4178 ? _5426 : _5424;
    assign _5420 = f_rx_rc - _5227;
    assign _5421 = _4192 ? _5420 : f_rx_rc;
    assign _5416 = ~ _342;
    assign _5410 = ~ f_eng_push;
    assign _5411 = _5154 & _5410;
    assign _5399 = _5154 & f_eng_push;
    assign _5398 = _5397 | _5154;
    assign _5400 = _2981 ? _5399 : _5398;
    assign _5393 = ~ _2981;
    assign _5394 = _5393 & _5154;
    assign _5401 = f_eng_wait ? _5400 : _5394;
    assign _5390 = ~ f_eng_push;
    assign _5389 = ~ f_eng_wait;
    assign _5391 = _5389 & _5390;
    assign _5392 = _342 | _5391;
    assign _5403 = _5392 ? _1620 : _5401;
    assign _209 = _5403;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5397 <= _1620;
        else
            _5397 <= _209;
    end
    assign _5412 = _5397 | _5411;
    assign _5409 = f_eng_wait & _2981;
    assign _5413 = _5409 & _5412;
    assign _5406 = ~ f_eng_push;
    assign _5407 = _5406 | _2981;
    assign _5150 = f_w_rx_pin[1:1];
    assign _5148 = ~ f_entry_now;
    assign _5149 = _2954 & _5148;
    assign _5151 = _5149 & _5150;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5154 <= _1620;
        else
            _5154 <= _5151;
    end
    assign _5404 = ~ f_eng_wait;
    assign _5405 = _5404 & _5154;
    assign _5408 = _5405 & _5407;
    assign _5414 = _5408 | _5413;
    assign _210 = _5414;
    assign _5417 = _210 & _5416;
    assign _5415 = ~ _340;
    assign _5418 = _5415 | _5417;
    assign _5429 = _5418 ? _5428 : _5421;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5432 <= _668;
        else
            _5432 <= _5429;
    end
    assign f_rx_rc = _5432;
    assign _4174 = f_rx_rc == _668;
    assign _4191 = ~ _4174;
    assign _213 = host_rx_pop;
    assign _4192 = _213 & _4191;
    assign _4177 = ~ _342;
    assign _4175 = ~ _1046;
    assign _5439 = ~ _5438;
    assign _5435 = f_eng_wait | f_eng_push;
    assign _5433 = _2900 | _2903;
    assign _5434 = _2868 | _5433;
    assign _5436 = _5434 | _5435;
    assign _5440 = _5436 & _5439;
    assign f_rx_push = _5440;
    assign _4176 = f_rx_push & _4175;
    assign _4178 = _4176 & _4177;
    assign _5422 = _4178 ^ _4192;
    assign _5428 = _5422 ? _5427 : f_rx_used;
    assign _5441 = _342 ? _5421 : _5428;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5444 <= _668;
        else
            _5444 <= _5441;
    end
    assign f_rx_used = _5444;
    assign _1046 = f_rx_used == _3115;
    assign _1042 = f_rx_sr[0:0];
    assign _5464 = f_tx_sr[7:1];
    assign _5465 = { vdd,
                     _5464 };
    assign _5460 = f_tx_sr[7:4];
    assign _5461 = { _2501,
                     _5460 };
    assign _5457 = f_tx_sr[7:2];
    assign _5458 = { _3120,
                     _5457 };
    assign _5454 = f_tx_sr[7:1];
    assign _5455 = { vdd,
                     _5454 };
    assign _4439 = f_w_rx_pin[1:0];
    assign _4437 = f_w_rx_op == _3199;
    assign _4440 = _4437 ? _4439 : _3199;
    always @* begin
        case (_4440)
        0:
            _5463 = _5455;
        1:
            _5463 = _5458;
        2:
            _5463 = _5461;
        default:
            _5463 = _1796;
        endcase
    end
    assign _5466 = f_entry_now ? _5465 : _5463;
    assign _5452 = _4967[7:7];
    assign _5451 = _4967[6:6];
    assign _5450 = _4967[5:5];
    assign _5449 = _4967[4:4];
    assign _5448 = _4967[3:3];
    assign _5447 = _4967[2:2];
    assign _5446 = _4967[1:1];
    assign _5445 = _4967[0:0];
    assign _5453 = { _5445,
                     _5446,
                     _5447,
                     _5448,
                     _5449,
                     _5450,
                     _5451,
                     _5452 };
    assign _4967 = f_tx_empty ? _1796 : _4965;
    always @* begin
        case (f_a_tx_op)
        0:
            _5467 = f_tx_sr;
        1:
            _5467 = _4967;
        2:
            _5467 = _5453;
        default:
            _5467 = _5466;
        endcase
    end
    assign _5468 = f_act_en ? _5467 : f_tx_sr;
    assign _216 = _5468;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tx_sr <= _1798;
        else
            f_tx_sr <= _216;
    end
    assign _1038 = f_tx_sr[0:0];
    assign _218 = host_cnt_b;
    assign _5481 = _1032 + _2893;
    assign _220 = host_cnt_a;
    assign _222 = host_cnt_updown;
    assign _5482 = _222 ? _5481 : _220;
    assign _5479 = _1032 - _2893;
    assign _5475 = _688[30:29];
    assign _5474 = _649[30:29];
    assign _5476 = _674 ? _5475 : _5474;
    assign _5472 = _1199[99:98];
    assign _5471 = _1193[99:98];
    assign _5470 = _1187[99:98];
    assign _5469 = _569[99:98];
    always @* begin
        case (f_winner)
        0:
            _5473 = _5469;
        1:
            _5473 = _5470;
        2:
            _5473 = _5471;
        default:
            _5473 = _5472;
        endcase
    end
    assign _5477 = f_entry_now ? _5476 : _5473;
    always @* begin
        case (_5477)
        0:
            _5483 = _1032;
        1:
            _5483 = _5479;
        2:
            _5483 = _5482;
        default:
            _5483 = _218;
        endcase
    end
    assign _5484 = f_act_en ? _5483 : _1032;
    assign _223 = _5484;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1032 <= _1798;
        else
            _1032 <= _223;
    end
    assign _1034 = _1032 == _1798;
    assign f_tx_head_mark = _4964[8:8];
    assign _5491 = ~ f_tx_empty;
    assign _5493 = _5491 & f_tx_head_mark;
    assign _5488 = f_a_tx_op == _1790;
    assign _5486 = f_a_tx_op == _1789;
    assign _5489 = _5486 | _5488;
    assign _5490 = f_act_en & _5489;
    assign _5494 = _5490 ? _5493 : f_tx_last;
    assign _224 = _5494;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tx_last <= _1620;
        else
            f_tx_last <= _224;
    end
    assign _1330 = _1187[62:62];
    assign _1329 = _1327 == _2577;
    assign _1331 = _1329 & _1330;
    assign _1332 = _1331 & f_tx_last;
    assign _1333 = ~ _1332;
    assign _1327 = _1187[61:58];
    always @* begin
        case (_1327)
        0:
            _1334 = _1333;
        1:
            _1334 = _1034;
        2:
            _1334 = _1038;
        3:
            _1334 = _1042;
        4:
            _1334 = f_tx_empty;
        5:
            _1334 = _1046;
        6:
            _1334 = f_flag6;
        7:
            _1334 = _1086;
        8:
            _1334 = _1091;
        9:
            _1334 = _1094;
        10:
            _1334 = _1097;
        11:
            _1334 = _1100;
        12:
            _1334 = _1105;
        13:
            _1334 = _1108;
        14:
            _1334 = _1119;
        default:
            _1334 = _1122;
        endcase
    end
    assign _1335 = _1334 ^ _1330;
    assign _1322 = _1187[57:42];
    assign _1324 = _1322 == _1617;
    assign _1312 = f_shadow1[105:90];
    assign _1310 = _292[105:90];
    assign _1309 = _564[105:90];
    assign _1307 = f_beat_r == _2764;
    assign _1308 = f_in_fetch & _1307;
    assign _1311 = _1308 ? _1310 : _1309;
    assign _1313 = _618 ? _1312 : _1311;
    assign _1314 = { gnd,
                     _1313 };
    assign _1315 = _1314 + _1295;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1318 <= _1701;
        else
            _1318 <= _1315;
    end
    assign _1319 = _1318 < _1235;
    assign _1320 = ~ _1319;
    assign _1302 = _1187[41:26];
    assign _1304 = _1302 == _1746;
    assign _1295 = { _1678,
                     _1294 };
    assign _1245 = f_shadow1[89:74];
    assign _1240 = _292[89:74];
    assign _1239 = _564[89:74];
    assign _1237 = f_beat_r == _2764;
    assign _1238 = f_in_fetch & _1237;
    assign _1241 = _1238 ? _1240 : _1239;
    assign _1246 = _618 ? _1245 : _1241;
    assign _1247 = { gnd,
                     _1246 };
    assign _1296 = _1247 + _1295;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1299 <= _1701;
        else
            _1299 <= _1296;
    end
    assign _1235 = { gnd,
                     _1232 };
    assign _1300 = _1235 < _1299;
    assign _1301 = ~ _1300;
    assign _1305 = _1301 | _1304;
    assign _1321 = _1305 & _1320;
    assign _5526 = { _1635,
                     _5525 };
    assign _5519 = _654 & f_tick;
    assign _5520 = { _6803,
                     _5519 };
    assign _5516 = _605 + _6800;
    assign _5512 = _605 == _1617;
    assign _5513 = ~ _5512;
    assign _5514 = f_tick & _5513;
    assign _5517 = _5514 ? _5516 : _605;
    assign _5509 = f_ent_rst[2:2];
    assign _5510 = f_pre_fix & _5509;
    assign _5521 = _5510 ? _5520 : _5517;
    assign _5504 = f_a_rst[2:2];
    assign _5505 = f_act_en & _5504;
    assign _5527 = _5505 ? _5526 : _5521;
    assign _5529 = _2701 ? _1746 : _5527;
    assign _225 = _5529;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _605 <= _1746;
        else
            _605 <= _225;
    end
    assign _1596 = _1566[0:0];
    assign _1598 = _1596 ? _980 : _1628;
    assign _1593 = _1566[1:1];
    assign _1595 = _1593 ? _946 : _1628;
    assign _1599 = _1595 < _1598;
    assign _1600 = _1599 ? _1598 : _1595;
    assign _1588 = _1566[2:2];
    assign _1590 = _1588 ? _910 : _1628;
    assign _1585 = _1566[3:3];
    assign _1587 = _1585 ? _876 : _1628;
    assign _1591 = _1587 < _1590;
    assign _1592 = _1591 ? _1590 : _1587;
    assign _1601 = _1592 < _1600;
    assign _1602 = _1601 ? _1600 : _1592;
    assign _1578 = _1566[4:4];
    assign _1580 = _1578 ? _838 : _1628;
    assign _1575 = _1566[5:5];
    assign _1577 = _1575 ? _804 : _1628;
    assign _1581 = _1577 < _1580;
    assign _1582 = _1581 ? _1580 : _1577;
    assign _1570 = _1566[6:6];
    assign _1572 = _1570 ? _768 : _1628;
    assign _5530 = f_pf_got[1:0];
    assign _5532 = _5530 == _3120;
    assign _5533 = f_pf_infl & _5532;
    assign _5534 = _5533 ? _292 : f_shadow3;
    assign _226 = _5534;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_shadow3 <= _557;
        else
            f_shadow3 <= _226;
    end
    assign _1564 = f_pf_infl ? _292 : f_shadow3;
    assign _1565 = _1564[39:32];
    assign _1559 = _292[39:32];
    assign _1558 = _558[39:32];
    assign _1556 = f_beat_r == _2765;
    assign _1557 = f_in_fetch & _1556;
    assign _1560 = _1557 ? _1559 : _1558;
    assign _1566 = _618 ? _1565 : _1560;
    assign _1567 = _1566[7:7];
    assign _1569 = _1567 ? _734 : _1628;
    assign _1573 = _1569 < _1572;
    assign _1574 = _1573 ? _1572 : _1569;
    assign _1583 = _1574 < _1582;
    assign _1584 = _1583 ? _1582 : _1574;
    assign _1603 = _1584 < _1602;
    assign _1604 = _1603 ? _1602 : _1584;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_adjage3 <= _1628;
        else
            f_adjage3 <= _1604;
    end
    assign _1452 = _1422[0:0];
    assign _1454 = _1452 ? _980 : _1628;
    assign _1449 = _1422[1:1];
    assign _1451 = _1449 ? _946 : _1628;
    assign _1455 = _1451 < _1454;
    assign _1456 = _1455 ? _1454 : _1451;
    assign _1444 = _1422[2:2];
    assign _1446 = _1444 ? _910 : _1628;
    assign _1441 = _1422[3:3];
    assign _1443 = _1441 ? _876 : _1628;
    assign _1447 = _1443 < _1446;
    assign _1448 = _1447 ? _1446 : _1443;
    assign _1457 = _1448 < _1456;
    assign _1458 = _1457 ? _1456 : _1448;
    assign _1434 = _1422[4:4];
    assign _1436 = _1434 ? _838 : _1628;
    assign _1431 = _1422[5:5];
    assign _1433 = _1431 ? _804 : _1628;
    assign _1437 = _1433 < _1436;
    assign _1438 = _1437 ? _1436 : _1433;
    assign _1426 = _1422[6:6];
    assign _1428 = _1426 ? _768 : _1628;
    assign _1421 = f_shadow2[55:48];
    assign _1419 = _292[55:48];
    assign _5535 = f_pf_got[1:0];
    assign _5537 = _5535 == _1790;
    assign _5538 = f_pf_infl & _5537;
    assign _5539 = _5538 ? _292 : f_shadow2;
    assign _227 = _5539;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_shadow2 <= _557;
        else
            f_shadow2 <= _227;
    end
    assign _5542 = f_beat_r == _3489;
    assign _5543 = _5542 ? _292 : _561;
    assign _5544 = _618 ? f_shadow2 : _5543;
    assign _5540 = _509 == _1789;
    assign _5545 = _5540 ? _5544 : _561;
    assign _228 = _5545;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _561 <= _557;
        else
            _561 <= _228;
    end
    assign _1418 = _561[55:48];
    assign _1416 = f_beat_r == _3489;
    assign _1417 = f_in_fetch & _1416;
    assign _1420 = _1417 ? _1419 : _1418;
    assign _1422 = _618 ? _1421 : _1420;
    assign _1423 = _1422[7:7];
    assign _1425 = _1423 ? _734 : _1628;
    assign _1429 = _1425 < _1428;
    assign _1430 = _1429 ? _1428 : _1425;
    assign _1439 = _1430 < _1438;
    assign _1440 = _1439 ? _1438 : _1430;
    assign _1459 = _1440 < _1458;
    assign _1460 = _1459 ? _1458 : _1440;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_adjage2 <= _1628;
        else
            f_adjage2 <= _1460;
    end
    assign _1286 = _1256[0:0];
    assign _1288 = _1286 ? _980 : _1628;
    assign _1283 = _1256[1:1];
    assign _1285 = _1283 ? _946 : _1628;
    assign _1289 = _1285 < _1288;
    assign _1290 = _1289 ? _1288 : _1285;
    assign _1278 = _1256[2:2];
    assign _1280 = _1278 ? _910 : _1628;
    assign _1275 = _1256[3:3];
    assign _1277 = _1275 ? _876 : _1628;
    assign _1281 = _1277 < _1280;
    assign _1282 = _1281 ? _1280 : _1277;
    assign _1291 = _1282 < _1290;
    assign _1292 = _1291 ? _1290 : _1282;
    assign _1268 = _1256[4:4];
    assign _1270 = _1268 ? _838 : _1628;
    assign _1265 = _1256[5:5];
    assign _1267 = _1265 ? _804 : _1628;
    assign _1271 = _1267 < _1270;
    assign _1272 = _1271 ? _1270 : _1267;
    assign _1260 = _1256[6:6];
    assign _1262 = _1260 ? _768 : _1628;
    assign _1255 = f_shadow1[71:64];
    assign _1253 = _292[71:64];
    assign _5546 = f_pf_got[1:0];
    assign _5548 = _5546 == _1789;
    assign _5549 = f_pf_infl & _5548;
    assign _5550 = _5549 ? _292 : f_shadow1;
    assign _229 = _5550;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_shadow1 <= _557;
        else
            f_shadow1 <= _229;
    end
    assign _5553 = f_beat_r == _2764;
    assign _5554 = _5553 ? _292 : _564;
    assign _5555 = _618 ? f_shadow1 : _5554;
    assign _5551 = _509 == _1789;
    assign _5556 = _5551 ? _5555 : _564;
    assign _230 = _5556;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _564 <= _557;
        else
            _564 <= _230;
    end
    assign _1252 = _564[71:64];
    assign _1250 = f_beat_r == _2764;
    assign _1251 = f_in_fetch & _1250;
    assign _1254 = _1251 ? _1253 : _1252;
    assign _1256 = _618 ? _1255 : _1254;
    assign _1257 = _1256[7:7];
    assign _1259 = _1257 ? _734 : _1628;
    assign _1263 = _1259 < _1262;
    assign _1264 = _1263 ? _1262 : _1259;
    assign _1273 = _1264 < _1272;
    assign _1274 = _1273 ? _1272 : _1264;
    assign _1293 = _1274 < _1292;
    assign _1294 = _1293 ? _1292 : _1274;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_adjage1 <= _1628;
        else
            f_adjage1 <= _1294;
    end
    assign _977 = _654 & f_tick;
    assign _978 = { _3199,
                    _977 };
    assign _974 = { _3199,
                    f_tick };
    assign _971 = f_tage0 + _2795;
    assign _5558 = _509 == _1790;
    assign _5560 = _5558 ? _1628 : f_tage0;
    assign _5557 = _509 == _1789;
    assign _5561 = _5557 ? _979 : _5560;
    assign _231 = _5561;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage0 <= _1628;
        else
            f_tage0 <= _231;
    end
    assign _966 = f_tage0 == _3483;
    assign _967 = ~ _966;
    assign _961 = f_changed[0:0];
    assign _968 = _961 & _967;
    assign _969 = _968 & f_tick;
    assign _972 = _969 ? _971 : f_tage0;
    assign _958 = f_changed[0:0];
    assign _959 = ~ _958;
    assign _957 = f_chg_now[0:0];
    assign _960 = _957 & _959;
    assign _975 = _960 ? _974 : _972;
    assign _954 = f_changed[0:0];
    assign _953 = f_chg_now[0:0];
    assign _955 = _953 | _954;
    assign _956 = f_pre_fix & _955;
    assign _979 = _956 ? _978 : _975;
    assign _950 = f_changed_all[0:0];
    assign _951 = f_in_fetch & _950;
    assign _980 = _951 ? _979 : _1628;
    assign _948 = _639[0:0];
    assign _981 = _948 ? _980 : _1628;
    assign _943 = _654 & f_tick;
    assign _944 = { _3199,
                    _943 };
    assign _940 = { _3199,
                    f_tick };
    assign _937 = f_tage1 + _2795;
    assign _5563 = _509 == _1790;
    assign _5565 = _5563 ? _1628 : f_tage1;
    assign _5562 = _509 == _1789;
    assign _5566 = _5562 ? _945 : _5565;
    assign _232 = _5566;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage1 <= _1628;
        else
            f_tage1 <= _232;
    end
    assign _932 = f_tage1 == _3483;
    assign _933 = ~ _932;
    assign _927 = f_changed[1:1];
    assign _934 = _927 & _933;
    assign _935 = _934 & f_tick;
    assign _938 = _935 ? _937 : f_tage1;
    assign _924 = f_changed[1:1];
    assign _925 = ~ _924;
    assign _923 = f_chg_now[1:1];
    assign _926 = _923 & _925;
    assign _941 = _926 ? _940 : _938;
    assign _920 = f_changed[1:1];
    assign _919 = f_chg_now[1:1];
    assign _921 = _919 | _920;
    assign _922 = f_pre_fix & _921;
    assign _945 = _922 ? _944 : _941;
    assign _916 = f_changed_all[1:1];
    assign _917 = f_in_fetch & _916;
    assign _946 = _917 ? _945 : _1628;
    assign _914 = _639[1:1];
    assign _947 = _914 ? _946 : _1628;
    assign _982 = _947 < _981;
    assign _983 = _982 ? _981 : _947;
    assign _907 = _654 & f_tick;
    assign _908 = { _3199,
                    _907 };
    assign _904 = { _3199,
                    f_tick };
    assign _901 = f_tage2 + _2795;
    assign _5568 = _509 == _1790;
    assign _5570 = _5568 ? _1628 : f_tage2;
    assign _5567 = _509 == _1789;
    assign _5571 = _5567 ? _909 : _5570;
    assign _233 = _5571;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage2 <= _1628;
        else
            f_tage2 <= _233;
    end
    assign _896 = f_tage2 == _3483;
    assign _897 = ~ _896;
    assign _891 = f_changed[2:2];
    assign _898 = _891 & _897;
    assign _899 = _898 & f_tick;
    assign _902 = _899 ? _901 : f_tage2;
    assign _888 = f_changed[2:2];
    assign _889 = ~ _888;
    assign _887 = f_chg_now[2:2];
    assign _890 = _887 & _889;
    assign _905 = _890 ? _904 : _902;
    assign _884 = f_changed[2:2];
    assign _883 = f_chg_now[2:2];
    assign _885 = _883 | _884;
    assign _886 = f_pre_fix & _885;
    assign _909 = _886 ? _908 : _905;
    assign _880 = f_changed_all[2:2];
    assign _881 = f_in_fetch & _880;
    assign _910 = _881 ? _909 : _1628;
    assign _878 = _639[2:2];
    assign _911 = _878 ? _910 : _1628;
    assign _873 = _654 & f_tick;
    assign _874 = { _3199,
                    _873 };
    assign _870 = { _3199,
                    f_tick };
    assign _867 = f_tage3 + _2795;
    assign _5573 = _509 == _1790;
    assign _5575 = _5573 ? _1628 : f_tage3;
    assign _5572 = _509 == _1789;
    assign _5576 = _5572 ? _875 : _5575;
    assign _234 = _5576;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage3 <= _1628;
        else
            f_tage3 <= _234;
    end
    assign _862 = f_tage3 == _3483;
    assign _863 = ~ _862;
    assign _857 = f_changed[3:3];
    assign _864 = _857 & _863;
    assign _865 = _864 & f_tick;
    assign _868 = _865 ? _867 : f_tage3;
    assign _854 = f_changed[3:3];
    assign _855 = ~ _854;
    assign _853 = f_chg_now[3:3];
    assign _856 = _853 & _855;
    assign _871 = _856 ? _870 : _868;
    assign _850 = f_changed[3:3];
    assign _849 = f_chg_now[3:3];
    assign _851 = _849 | _850;
    assign _852 = f_pre_fix & _851;
    assign _875 = _852 ? _874 : _871;
    assign _846 = f_changed_all[3:3];
    assign _847 = f_in_fetch & _846;
    assign _876 = _847 ? _875 : _1628;
    assign _844 = _639[3:3];
    assign _877 = _844 ? _876 : _1628;
    assign _912 = _877 < _911;
    assign _913 = _912 ? _911 : _877;
    assign _984 = _913 < _983;
    assign _985 = _984 ? _983 : _913;
    assign _835 = _654 & f_tick;
    assign _836 = { _3199,
                    _835 };
    assign _832 = { _3199,
                    f_tick };
    assign _829 = f_tage4 + _2795;
    assign _5578 = _509 == _1790;
    assign _5580 = _5578 ? _1628 : f_tage4;
    assign _5577 = _509 == _1789;
    assign _5581 = _5577 ? _837 : _5580;
    assign _235 = _5581;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage4 <= _1628;
        else
            f_tage4 <= _235;
    end
    assign _824 = f_tage4 == _3483;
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
    assign _837 = _814 ? _836 : _833;
    assign _808 = f_changed_all[4:4];
    assign _809 = f_in_fetch & _808;
    assign _838 = _809 ? _837 : _1628;
    assign _806 = _639[4:4];
    assign _839 = _806 ? _838 : _1628;
    assign _801 = _654 & f_tick;
    assign _802 = { _3199,
                    _801 };
    assign _798 = { _3199,
                    f_tick };
    assign _795 = f_tage5 + _2795;
    assign _5583 = _509 == _1790;
    assign _5585 = _5583 ? _1628 : f_tage5;
    assign _5582 = _509 == _1789;
    assign _5586 = _5582 ? _803 : _5585;
    assign _236 = _5586;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage5 <= _1628;
        else
            f_tage5 <= _236;
    end
    assign _790 = f_tage5 == _3483;
    assign _791 = ~ _790;
    assign _785 = f_changed[5:5];
    assign _792 = _785 & _791;
    assign _793 = _792 & f_tick;
    assign _796 = _793 ? _795 : f_tage5;
    assign _782 = f_changed[5:5];
    assign _783 = ~ _782;
    assign _781 = f_chg_now[5:5];
    assign _784 = _781 & _783;
    assign _799 = _784 ? _798 : _796;
    assign _778 = f_changed[5:5];
    assign _777 = f_chg_now[5:5];
    assign _779 = _777 | _778;
    assign _780 = f_pre_fix & _779;
    assign _803 = _780 ? _802 : _799;
    assign _774 = f_changed_all[5:5];
    assign _775 = f_in_fetch & _774;
    assign _804 = _775 ? _803 : _1628;
    assign _772 = _639[5:5];
    assign _805 = _772 ? _804 : _1628;
    assign _840 = _805 < _839;
    assign _841 = _840 ? _839 : _805;
    assign _765 = _654 & f_tick;
    assign _766 = { _3199,
                    _765 };
    assign _762 = { _3199,
                    f_tick };
    assign _759 = f_tage6 + _2795;
    assign _5588 = _509 == _1790;
    assign _5590 = _5588 ? _1628 : f_tage6;
    assign _5587 = _509 == _1789;
    assign _5591 = _5587 ? _767 : _5590;
    assign _237 = _5591;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage6 <= _1628;
        else
            f_tage6 <= _237;
    end
    assign _754 = f_tage6 == _3483;
    assign _755 = ~ _754;
    assign _749 = f_changed[6:6];
    assign _756 = _749 & _755;
    assign _757 = _756 & f_tick;
    assign _760 = _757 ? _759 : f_tage6;
    assign _746 = f_changed[6:6];
    assign _747 = ~ _746;
    assign _745 = f_chg_now[6:6];
    assign _748 = _745 & _747;
    assign _763 = _748 ? _762 : _760;
    assign _742 = f_changed[6:6];
    assign _741 = f_chg_now[6:6];
    assign _743 = _741 | _742;
    assign _744 = f_pre_fix & _743;
    assign _767 = _744 ? _766 : _763;
    assign _738 = f_changed_all[6:6];
    assign _739 = f_in_fetch & _738;
    assign _768 = _739 ? _767 : _1628;
    assign _736 = _639[6:6];
    assign _769 = _736 ? _768 : _1628;
    assign _731 = _654 & f_tick;
    assign _732 = { _3199,
                    _731 };
    assign _728 = { _3199,
                    f_tick };
    assign _725 = f_tage7 + _2795;
    assign _5593 = _509 == _1790;
    assign _5595 = _5593 ? _1628 : f_tage7;
    assign _5592 = _509 == _1789;
    assign _5596 = _5592 ? _733 : _5595;
    assign _238 = _5596;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_tage7 <= _1628;
        else
            f_tage7 <= _238;
    end
    assign _708 = f_tage7 == _3483;
    assign _709 = ~ _708;
    assign _703 = f_changed[7:7];
    assign _710 = _703 & _709;
    assign _723 = _710 & f_tick;
    assign _726 = _723 ? _725 : f_tage7;
    assign _700 = f_changed[7:7];
    assign _701 = ~ _700;
    assign _699 = f_chg_now[7:7];
    assign _702 = _699 & _701;
    assign _729 = _702 ? _728 : _726;
    assign _696 = f_changed[7:7];
    assign _695 = f_chg_now[7:7];
    assign _697 = _695 | _696;
    assign _698 = f_pre_fix & _697;
    assign _733 = _698 ? _732 : _729;
    assign _642 = f_changed_all[7:7];
    assign _643 = f_in_fetch & _642;
    assign _734 = _643 ? _733 : _1628;
    assign _638 = f_shadow0[87:80];
    assign _636 = _292[87:80];
    assign _5603 = f_shadow0[63:0];
    assign _5602 = _567[63:0];
    assign _5604 = _686 ? _5603 : _5602;
    assign _5601 = f_shadow0[127:64];
    assign _5605 = { _5601,
                     _5604 };
    assign _5599 = f_beat_r == _2795;
    assign _5600 = _5599 ? _292 : _567;
    assign _5606 = _618 ? _5605 : _5600;
    assign _5597 = _509 == _1789;
    assign _5607 = _5597 ? _5606 : _567;
    assign _239 = _5607;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _567 <= _557;
        else
            _567 <= _239;
    end
    assign _635 = _567[87:80];
    assign _633 = f_beat_r == _2795;
    assign _634 = f_in_fetch & _633;
    assign _637 = _634 ? _636 : _635;
    assign _639 = _618 ? _638 : _637;
    assign _640 = _639[7:7];
    assign _735 = _640 ? _734 : _1628;
    assign _770 = _735 < _769;
    assign _771 = _770 ? _769 : _735;
    assign _842 = _771 < _841;
    assign _843 = _842 ? _841 : _771;
    assign _986 = _843 < _985;
    assign _987 = _986 ? _985 : _843;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_adjage0 <= _1628;
        else
            f_adjage0 <= _987;
    end
    always @* begin
        case (f_winner)
        0:
            _5523 = f_adjage0;
        1:
            _5523 = f_adjage1;
        2:
            _5523 = f_adjage2;
        default:
            _5523 = f_adjage3;
        endcase
    end
    assign _5525 = f_entry_now ? _1628 : _5523;
    assign _6746 = { _1635,
                     _5525 };
    assign _6742 = _654 & f_tick;
    assign _6743 = { _6803,
                     _6742 };
    assign _6739 = _602 + _6800;
    assign _6735 = _602 == _1617;
    assign _6736 = ~ _6735;
    assign _720 = 9'b111111111;
    assign _721 = _713 == _720;
    assign _718 = 6'b111111;
    assign _717 = _713[5:0];
    assign _719 = _717 == _718;
    assign _712 = 9'b000000000;
    assign _5608 = 9'b000000001;
    assign _5609 = _713 + _5608;
    assign _5611 = _2701 ? _712 : _5609;
    assign _240 = _5611;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _713 <= _712;
        else
            _713 <= _240;
    end
    assign _714 = _713[2:0];
    assign _716 = _714 == _3483;
    always @* begin
        case (_650)
        0:
            f_tick = vdd;
        1:
            f_tick = _716;
        2:
            f_tick = _719;
        default:
            f_tick = _721;
        endcase
    end
    assign _6737 = f_tick & _6736;
    assign _6740 = _6737 ? _6739 : _602;
    assign _5613 = _1763 ? _5499 : _1628;
    assign _5614 = f_in_eval ? _5613 : f_ent_rst;
    assign _5616 = _2701 ? _3483 : _5614;
    assign _241 = _5616;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_ent_rst <= _1628;
        else
            f_ent_rst <= _241;
    end
    assign _6732 = f_ent_rst[1:1];
    assign _689 = _688[63:62];
    assign _691 = _689 == _3199;
    assign _692 = ~ _691;
    assign _687 = _243 & _686;
    assign _693 = _687 & _692;
    assign _650 = _649[63:62];
    assign _652 = _650 == _3199;
    assign _653 = ~ _652;
    assign _647 = f_beat_r == _2764;
    assign _243 = host_pre_entry;
    assign _645 = _243 & f_in_fetch;
    assign _648 = _645 & _647;
    assign _654 = _648 & _653;
    assign f_pre_fix = _654 | _693;
    assign _6733 = f_pre_fix & _6732;
    assign _6744 = _6733 ? _6743 : _6740;
    assign _5622 = f_pf_got + _2795;
    assign _5623 = f_pf_infl ? _5622 : f_pf_got;
    assign _5625 = _4645 ? _1628 : _5623;
    assign _5626 = _5620 ? _1628 : _5625;
    assign _244 = _5626;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pf_got <= _1628;
        else
            f_pf_got <= _244;
    end
    assign _6725 = f_pf_got[1:0];
    assign _6727 = _6725 == _3199;
    assign _6714 = _674 & f_fetch_rd;
    assign _2661 = f_pf_n[2:2];
    assign _2662 = ~ _2661;
    assign _2656 = ~ _2646;
    assign _2653 = f_pkt_tx_req1 | _2634;
    assign _2654 = ~ _2653;
    assign _2650 = f_pkt_tx_req0 | _2608;
    assign _2651 = ~ _2650;
    assign _6710 = f_pkt_gh & _5948;
    assign _6708 = f_pkt_g1 & _2634;
    assign _2604 = ~ _2603;
    assign _2599 = ~ _2598;
    assign _6690 = ~ _452;
    assign _6691 = _457 & _6690;
    assign _6692 = _6691 | _2420;
    assign _6695 = _6692 ? _1789 : _1790;
    assign _6683 = ~ _2442;
    assign _6684 = _2434 & _6683;
    assign _6685 = _1091 | _6684;
    assign _6686 = _6685 | _6675;
    assign _6688 = _6686 ? _1790 : _6682;
    assign _6669 = g_run_0 + _2795;
    assign _6666 = g_run_0 + _2795;
    assign _6662 = vdd == g_last_0;
    assign _6660 = g_run_0 == _1628;
    assign _6661 = ~ _6660;
    assign _6663 = _6661 & _6662;
    assign _6667 = _6663 ? _6666 : _2795;
    assign _6658 = _434 == _1790;
    assign _6670 = _6658 ? _6669 : _6667;
    assign _6671 = _6670 == _254;
    assign _6652 = g_run_0 + _2795;
    assign _6648 = gnd == g_last_0;
    assign _6646 = g_run_0 == _1628;
    assign _6647 = ~ _6646;
    assign _6649 = _6647 & _6648;
    assign _6653 = _6649 ? _6652 : _2795;
    assign _6644 = _434 == _1790;
    assign _6655 = _6644 ? _1628 : _6653;
    assign _6656 = _6655 == _254;
    assign _6672 = _2785 ? _6671 : _6656;
    assign _6673 = _2376 & _6672;
    assign _6674 = ~ _6673;
    assign _6640 = g_left_0 == _5227;
    assign _6638 = g_left_0 == _668;
    assign _6641 = _5280 ? _6640 : _6638;
    assign _6633 = g_cnt_0 + _6800;
    assign _6634 = _6633 == _2395;
    assign _6631 = g_cnt_0 == _2395;
    assign _6635 = _2397 ? _6634 : _6631;
    assign _6629 = ~ _2794;
    assign _6630 = _2373 & _6629;
    assign _6636 = _6630 & _6635;
    assign _6642 = _6636 & _6641;
    assign _6675 = _6642 & _6674;
    assign _6677 = _6675 ? _3120 : _6628;
    assign _6679 = _2794 ? _3199 : _6677;
    assign _6625 = _2442 ? _6623 : _3120;
    assign _6619 = _2220 & _2218;
    assign _6621 = _6619 ? _1790 : g_mode_0;
    assign _6623 = _2422 ? _1790 : _6621;
    assign _6626 = _2434 ? _6625 : _6623;
    assign _5657 = _2442 ? _5656 : _5629;
    assign _5658 = _2434 ? _5657 : _5629;
    assign _245 = _5658;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5629 <= _1620;
        else
            _5629 <= _245;
    end
    assign _5670 = ~ _5656;
    assign _5668 = ~ f_lane0_out;
    assign _5669 = _5656 ? f_lane0_out : _5668;
    always @* begin
        case (_448)
        0:
            _5671 = _5656;
        1:
            _5671 = _5669;
        2:
            _5671 = _5670;
        default:
            _5671 = _5656;
        endcase
    end
    assign _5672 = _2442 ? _5671 : _2705;
    assign _5673 = _2434 ? _5672 : f_lane0_out;
    assign _5665 = ~ _2433;
    assign _5662 = _448 == _1790;
    assign _5659 = ~ _457;
    assign _5660 = _2198 & _5659;
    assign _5663 = _5660 & _5662;
    assign _5664 = _5663 & _2372;
    assign _5666 = _5664 & _5665;
    assign _5674 = _5666 ? _5629 : _5673;
    assign _5676 = _2760 ? _2705 : _5674;
    assign _5678 = _2417 ? _2705 : _5676;
    assign _5680 = _2745 ? _2705 : _5678;
    assign _5682 = _2743 ? _2705 : _5680;
    assign _246 = _5682;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _246;
    end
    assign _2758 = _2211 == f_lane0_out;
    assign _2759 = ~ _2758;
    assign _2752 = _448 == _1790;
    assign _2753 = ~ _2752;
    assign _2749 = ~ _452;
    assign _248 = host_lane0_readback;
    assign _2746 = ~ _457;
    assign _2747 = _2198 & _2746;
    assign _2748 = _2747 & _248;
    assign _2750 = _2748 & _2749;
    assign _2754 = _2750 & _2753;
    assign _2755 = _2754 & _2372;
    assign _2760 = _2755 & _2759;
    assign _6628 = _2760 ? _3199 : _6626;
    assign _2350 = _2344 == _1746;
    assign _2347 = _2265 == _2344;
    assign _2338 = _446[15:2];
    assign _2339 = { _3199,
                     _2338 };
    assign _2335 = _446[15:1];
    assign _2336 = { _1620,
                     _2335 };
    assign _2340 = _2336 + _2339;
    assign _2332 = _446[15:1];
    assign _2333 = { _1620,
                     _2332 };
    assign _2330 = _457 & _2222;
    assign _2341 = _2330 ? _2340 : _2333;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2344 <= _1746;
        else
            _2344 <= _2341;
    end
    assign _2345 = g_ph_0 == _2344;
    assign _2329 = ~ _2328;
    assign _2346 = _2329 & _2345;
    assign _2321 = ~ g_hoff_0;
    assign _2298 = _2295[17:0];
    assign _2294 = 19'b0000000000000000000;
    assign _2292 = _2232 + _2234;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2295 <= _2294;
        else
            _2295 <= _2292;
    end
    assign _2296 = _2295[18:18];
    assign _2297 = ~ _2296;
    assign _2299 = { _2297,
                     _2298 };
    assign _2290 = _2282[17:0];
    assign _2288 = _2282[18:18];
    assign _2289 = ~ _2288;
    assign _2291 = { _2289,
                     _2290 };
    assign _2300 = _2291 < _2299;
    assign _2285 = _2282[17:0];
    assign _2280 = ~ _2260;
    assign _2279 = ~ _2278;
    assign _2281 = _2279 & _2280;
    assign _2275 = { gnd,
                     g_ph_0 };
    assign _2268 = g_ph_0 == _1746;
    assign _2269 = { _2268,
                     _2268 };
    assign _2270 = { _2269,
                     _2269 };
    assign _2271 = { _2270,
                     _2270 };
    assign _2272 = { _2271,
                     _2271 };
    assign _2273 = { _2272,
                     _2268 };
    assign _2266 = { gnd,
                     _2265 };
    assign _2274 = _2266 | _2273;
    assign _2259 = ~ _2258;
    assign _6615 = ~ g_hoff_0;
    assign _6612 = _2220 & _2218;
    assign _6613 = _6612 & _2222;
    assign _6614 = _6613 ? _2258 : g_hoff_0;
    assign _2324 = _2308 < g_ph_0;
    assign _2325 = ~ _2324;
    assign _2265 = g_ph_0 - _6800;
    assign _6598 = g_ph_0 + _6800;
    assign _6599 = _2328 ? _6598 : g_ph_0;
    assign _6600 = _2322 ? _2265 : _6599;
    assign _6602 = _2225 ? _1746 : _6600;
    assign _6604 = _6602 + _6800;
    assign _5714 = _5710 == _1701;
    assign _5706 = { gnd,
                     _446 };
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5709 <= _1701;
        else
            _5709 <= _5706;
    end
    assign _5701 = 17'b00000000000000001;
    assign _5700 = { gnd,
                     _446 };
    assign _5702 = _5700 - _5701;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5705 <= _1701;
        else
            _5705 <= _5702;
    end
    assign _250 = host_lane0_div_frac;
    assign _5718 = { gnd,
                     _250 };
    assign _5720 = _5719[7:0];
    assign _5721 = _5716 ? _5720 : _5691;
    assign _5722 = _5688 ? _5721 : _5691;
    assign _5724 = _2745 ? _1798 : _5722;
    assign _251 = _5724;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5691 <= _1798;
        else
            _5691 <= _251;
    end
    assign _5717 = { gnd,
                     _5691 };
    assign _5719 = _5717 + _5718;
    assign _5725 = _5719[8:8];
    assign _5726 = _5716 ? _5725 : g_extra;
    assign _5727 = _5688 ? _5726 : g_extra;
    assign _5729 = _2745 ? _1620 : _5727;
    assign _252 = _5729;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_extra <= _1620;
        else
            g_extra <= _252;
    end
    assign _5710 = g_extra ? _5709 : _5705;
    assign _5696 = { gnd,
                     g_ph_0 };
    assign _5711 = _5696 == _5710;
    assign _5694 = ~ _2328;
    assign _5693 = ~ _2322;
    assign _5695 = _5693 & _5694;
    assign _5712 = _5695 & _5711;
    assign _5715 = _2225 ? _5714 : _5712;
    assign _5692 = ~ _452;
    assign _5716 = _5692 & _5715;
    assign _6606 = _5716 ? _1746 : _6604;
    assign _5687 = ~ _452;
    assign _6595 = ~ _2484;
    assign _6588 = _2603 ? _2705 : _2598;
    assign _3424 = ~ _3400;
    assign _3394 = g_bitpos_0 == _1628;
    assign _254 = host_lane0_stuff_len;
    assign _6577 = g_run_0 + _2795;
    assign _6578 = _2785 ? _6577 : _1628;
    assign _6573 = g_run_0 + _2795;
    assign _6569 = _2785 == g_last_0;
    assign _6567 = g_run_0 == _1628;
    assign _6568 = ~ _6567;
    assign _6570 = _6568 & _6569;
    assign _6574 = _6570 ? _6573 : _2795;
    assign _6565 = _434 == _1790;
    assign _6579 = _6565 ? _6578 : _6574;
    assign _6580 = _2794 ? _6563 : _6579;
    assign _6559 = g_run_0 + _2795;
    assign _6560 = _5656 ? _6559 : _1628;
    assign _6555 = g_run_0 + _2795;
    assign _6551 = _5656 == g_last_0;
    assign _6549 = g_run_0 == _1628;
    assign _6550 = ~ _6549;
    assign _6552 = _6550 & _6551;
    assign _6556 = _6552 ? _6555 : _2795;
    assign _6547 = _434 == _1790;
    assign _6561 = _6547 ? _6560 : _6556;
    assign _5745 = _5744 ? _5742 : g_lim;
    assign _5746 = g_len_cap ? _5745 : g_lim;
    assign _255 = _5746;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_lim <= _1798;
        else
            g_lim <= _255;
    end
    assign _2394 = { _1798,
                     g_lim };
    assign _257 = host_lane0_frame_bits;
    assign _5258 = g_sr[14:0];
    assign _5259 = { _5258,
                     _2785 };
    assign _5747 = _2382 ? _5259 : g_sr;
    assign _5748 = _2794 ? g_sr : _5747;
    assign _5749 = _2373 ? _5748 : g_sr;
    assign _5751 = _2745 ? _1746 : _5749;
    assign _258 = _5751;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_sr <= _1746;
        else
            g_sr <= _258;
    end
    assign _5737 = g_sr[3:0];
    assign _260 = host_lane0_len_max;
    assign _5738 = _260 < _5737;
    assign _5739 = _5738 ? _260 : _5737;
    assign _5741 = { _1620,
                     _5739,
                     _1628 };
    assign _5735 = { _3199,
                     _411 };
    assign _5742 = _5735 + _5741;
    assign _5743 = { _1798,
                     _5742 };
    assign _5744 = _5743 < _257;
    assign _5772 = _5744 ? _2705 : g_len_known;
    assign _5758 = g_cnt_0[5:0];
    assign _5759 = _5758 == _418;
    assign _5754 = g_cnt_0[15:6];
    assign _5756 = _5754 == _1632;
    assign _5752 = ~ _420;
    assign _262 = host_lane0_len_en;
    assign _5753 = _262 & _5752;
    assign _5757 = _5753 & _5756;
    assign _5760 = _5757 & _5759;
    assign _5762 = _5760 ? _2705 : g_len_cap;
    assign _5763 = _2397 ? _5762 : g_len_cap;
    assign _5764 = _2382 ? _5763 : g_len_cap;
    assign _5765 = _2794 ? g_len_cap : _5764;
    assign _5766 = _2373 ? _5765 : g_len_cap;
    assign _5768 = g_len_cap ? _1620 : _5766;
    assign _5770 = _2745 ? _1620 : _5768;
    assign _263 = _5770;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_len_cap <= _1620;
        else
            g_len_cap <= _263;
    end
    assign _5773 = g_len_cap ? _5772 : g_len_known;
    assign _5775 = _2745 ? _1620 : _5773;
    assign _264 = _5775;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_len_known <= _1620;
        else
            g_len_known <= _264;
    end
    assign _2395 = g_len_known ? _2394 : _257;
    assign _6539 = g_cnt_0 + _6800;
    assign _6540 = _2397 ? _6539 : _6537;
    assign _6541 = _2382 ? _6540 : _6537;
    assign _6514 = _2794 ? _6513 : _2785;
    assign _5653 = _5645[7:7];
    assign _5652 = _5645[6:6];
    assign _5651 = _5645[5:5];
    assign _5650 = _5645[4:4];
    assign _5649 = _5645[3:3];
    assign _5648 = _5645[2:2];
    assign _5647 = _5645[1:1];
    assign _5643 = _5635[7:7];
    assign _5642 = _5635[6:6];
    assign _5641 = _5635[5:5];
    assign _5640 = _5635[4:4];
    assign _5639 = _5635[3:3];
    assign _5638 = _5635[2:2];
    assign _5637 = _5635[1:1];
    assign _5784 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5786 = _5783 ? _1620 : _5784;
    assign _5788 = _5781 ? _1620 : _5786;
    assign _265 = _5788;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2603 <= _1620;
        else
            _2603 <= _265;
    end
    assign _5792 = _2603 ? _2739 : _5791;
    assign _266 = _5792;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5791 <= _1798;
        else
            _5791 <= _266;
    end
    assign _267 = _5791;
    assign _5630 = ~ _457;
    assign _5631 = _459 & _5630;
    assign _5632 = _5631 ? _267 : _4965;
    assign _268 = _2598;
    assign _3399 = ~ _268;
    assign _6415 = _406 + _5227;
    assign _6413 = _406 - _5227;
    assign _6416 = _4770 ? _6415 : _6413;
    assign _2870 = _406 == _3115;
    assign _4769 = ~ _2870;
    assign _4766 = ~ _404;
    assign _270 = host_tx_push;
    assign _4767 = _270 & _4766;
    assign _6409 = _6041 ? _2900 : _1620;
    assign _2901 = _386 & _400;
    assign _2902 = ~ _2901;
    assign _2137 = ~ g_rx_push;
    assign _2131 = g_bitpos + _2795;
    assign _2126 = ~ _2063;
    assign g_tx_bit = _2116 & _2124;
    assign _2127 = g_tx_bit & _2126;
    assign _2128 = _2127 & g_data_left;
    assign _2129 = _2088 | _2128;
    assign _2132 = _2129 ? _2131 : g_bitpos;
    assign _2134 = _2132 == _1628;
    assign _2135 = ~ _2134;
    assign _2100 = _2099 & _400;
    assign _2136 = _2100 & _2135;
    assign _2138 = _2136 & _2137;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2141 <= _1620;
        else
            _2141 <= _2138;
    end
    assign _2093 = g_bitpos == _3483;
    assign _2084 = g_cnt[5:0];
    assign _2085 = _2084 < _286;
    assign _2086 = ~ _2085;
    assign _2080 = g_cnt[15:6];
    assign _2082 = _2080 == _1632;
    assign _2083 = ~ _2082;
    assign _2087 = _2083 | _2086;
    assign _6397 = ~ _396;
    assign _6398 = _400 & _6397;
    assign _6399 = _6398 | _2102;
    assign _6402 = _6399 ? _1789 : _1790;
    assign _6390 = ~ _2124;
    assign _6391 = _2116 & _6390;
    assign _6392 = _1105 | _6391;
    assign _6393 = _6392 | _6382;
    assign _6395 = _6393 ? _1790 : _6389;
    assign _6376 = g_run + _2795;
    assign _6373 = g_run + _2795;
    assign _6369 = vdd == g_last;
    assign _6367 = g_run == _1628;
    assign _6368 = ~ _6367;
    assign _6370 = _6368 & _6369;
    assign _6374 = _6370 ? _6373 : _2795;
    assign _6365 = _378 == _1790;
    assign _6377 = _6365 ? _6376 : _6374;
    assign _6378 = _6377 == _278;
    assign _6359 = g_run + _2795;
    assign _6355 = gnd == g_last;
    assign _6353 = g_run == _1628;
    assign _6354 = ~ _6353;
    assign _6356 = _6354 & _6355;
    assign _6360 = _6356 ? _6359 : _2795;
    assign _6351 = _378 == _1790;
    assign _6362 = _6351 ? _1628 : _6360;
    assign _6363 = _6362 == _278;
    assign _6379 = _2846 ? _6378 : _6363;
    assign _6380 = _2058 & _6379;
    assign _6381 = ~ _6380;
    assign _6347 = g_left == _5227;
    assign _6345 = g_left == _668;
    assign _6348 = _5204 ? _6347 : _6345;
    assign _6340 = g_cnt + _6800;
    assign _6341 = _6340 == _2077;
    assign _6338 = g_cnt == _2077;
    assign _6342 = _2079 ? _6341 : _6338;
    assign _6336 = ~ _2855;
    assign _6337 = _2055 & _6336;
    assign _6343 = _6337 & _6342;
    assign _6349 = _6343 & _6348;
    assign _6382 = _6349 & _6381;
    assign _6384 = _6382 ? _3120 : _6335;
    assign _6386 = _2855 ? _3199 : _6384;
    assign _6332 = _2124 ? _6330 : _3120;
    assign _6326 = _1899 & _1897;
    assign _6328 = _6326 ? _1790 : g_mode;
    assign _6330 = _2104 ? _1790 : _6328;
    assign _6333 = _2116 ? _6332 : _6330;
    assign _5823 = _2124 ? _5822 : _5795;
    assign _5824 = _2116 ? _5823 : _5795;
    assign _271 = _5824;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5795 <= _1620;
        else
            _5795 <= _271;
    end
    assign _5836 = ~ _5822;
    assign _5834 = ~ f_lane1_out;
    assign _5835 = _5822 ? f_lane1_out : _5834;
    always @* begin
        case (_394)
        0:
            _5837 = _5822;
        1:
            _5837 = _5835;
        2:
            _5837 = _5836;
        default:
            _5837 = _5822;
        endcase
    end
    assign _5838 = _2124 ? _5837 : _2705;
    assign _5839 = _2116 ? _5838 : f_lane1_out;
    assign _5831 = ~ _2115;
    assign _5828 = _394 == _1790;
    assign _5825 = ~ _400;
    assign _5826 = _1877 & _5825;
    assign _5829 = _5826 & _5828;
    assign _5830 = _5829 & _2054;
    assign _5832 = _5830 & _5831;
    assign _5840 = _5832 ? _5795 : _5839;
    assign _5842 = _2821 ? _2705 : _5840;
    assign _5844 = _2099 ? _2705 : _5842;
    assign _5846 = _2806 ? _2705 : _5844;
    assign _5848 = _2804 ? _2705 : _5846;
    assign _272 = _5848;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _272;
    end
    assign _2819 = _1890 == f_lane1_out;
    assign _2820 = ~ _2819;
    assign _2032 = _2026 == _1746;
    assign _2029 = _1947 == _2026;
    assign _2020 = _390[15:2];
    assign _2021 = { _3199,
                     _2020 };
    assign _2017 = _390[15:1];
    assign _2018 = { _1620,
                     _2017 };
    assign _2022 = _2018 + _2021;
    assign _2014 = _390[15:1];
    assign _2015 = { _1620,
                     _2014 };
    assign _2012 = _400 & _1901;
    assign _2023 = _2012 ? _2022 : _2015;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2026 <= _1746;
        else
            _2026 <= _2023;
    end
    assign _2027 = g_ph == _2026;
    assign _2011 = ~ _2010;
    assign _2028 = _2011 & _2027;
    assign _2003 = ~ g_hoff;
    assign _1980 = _1977[17:0];
    assign _1974 = _1911 + _1913;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1977 <= _2294;
        else
            _1977 <= _1974;
    end
    assign _1978 = _1977[18:18];
    assign _1979 = ~ _1978;
    assign _1981 = { _1979,
                     _1980 };
    assign _1972 = _1964[17:0];
    assign _1970 = _1964[18:18];
    assign _1971 = ~ _1970;
    assign _1973 = { _1971,
                     _1972 };
    assign _1982 = _1973 < _1981;
    assign _1967 = _1964[17:0];
    assign _1962 = ~ _1942;
    assign _1961 = ~ _1960;
    assign _1963 = _1961 & _1962;
    assign _1957 = { gnd,
                     g_ph };
    assign _1950 = g_ph == _1746;
    assign _1951 = { _1950,
                     _1950 };
    assign _1952 = { _1951,
                     _1951 };
    assign _1953 = { _1952,
                     _1952 };
    assign _1954 = { _1953,
                     _1953 };
    assign _1955 = { _1954,
                     _1950 };
    assign _1948 = { gnd,
                     _1947 };
    assign _1956 = _1948 | _1955;
    assign _1941 = ~ _1940;
    assign _6322 = ~ g_hoff;
    assign _6319 = _1899 & _1897;
    assign _6320 = _6319 & _1901;
    assign _6321 = _6320 ? _1940 : g_hoff;
    assign _2006 = _1990 < g_ph;
    assign _2007 = ~ _2006;
    assign _1947 = g_ph - _6800;
    assign _6305 = g_ph + _6800;
    assign _6306 = _2010 ? _6305 : g_ph;
    assign _6307 = _2004 ? _1947 : _6306;
    assign _6309 = _1904 ? _1746 : _6307;
    assign _6311 = _6309 + _6800;
    assign _5880 = _5876 == _1701;
    assign _5872 = { gnd,
                     _390 };
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5875 <= _1701;
        else
            _5875 <= _5872;
    end
    assign _5866 = { gnd,
                     _390 };
    assign _5868 = _5866 - _5701;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5871 <= _1701;
        else
            _5871 <= _5868;
    end
    assign _274 = host_lane1_div_frac;
    assign _5884 = { gnd,
                     _274 };
    assign _5886 = _5885[7:0];
    assign _5887 = _5882 ? _5886 : _5857;
    assign _5888 = _5854 ? _5887 : _5857;
    assign _5890 = _2806 ? _1798 : _5888;
    assign _275 = _5890;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5857 <= _1798;
        else
            _5857 <= _275;
    end
    assign _5883 = { gnd,
                     _5857 };
    assign _5885 = _5883 + _5884;
    assign _5891 = _5885[8:8];
    assign _5892 = _5882 ? _5891 : g_extra_0;
    assign _5893 = _5854 ? _5892 : g_extra_0;
    assign _5895 = _2806 ? _1620 : _5893;
    assign _276 = _5895;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_extra_0 <= _1620;
        else
            g_extra_0 <= _276;
    end
    assign _5876 = g_extra_0 ? _5875 : _5871;
    assign _5862 = { gnd,
                     g_ph };
    assign _5877 = _5862 == _5876;
    assign _5860 = ~ _2010;
    assign _5859 = ~ _2004;
    assign _5861 = _5859 & _5860;
    assign _5878 = _5861 & _5877;
    assign _5881 = _1904 ? _5880 : _5878;
    assign _5858 = ~ _396;
    assign _5882 = _5858 & _5881;
    assign _6313 = _5882 ? _1746 : _6311;
    assign _5853 = ~ _396;
    assign _6302 = ~ _2188;
    assign _6295 = _2629 ? _2705 : _2624;
    assign _3431 = ~ _3411;
    assign _3405 = g_bitpos == _1628;
    assign _278 = host_lane1_stuff_len;
    assign _6284 = g_run + _2795;
    assign _6285 = _2846 ? _6284 : _1628;
    assign _6280 = g_run + _2795;
    assign _6276 = _2846 == g_last;
    assign _6274 = g_run == _1628;
    assign _6275 = ~ _6274;
    assign _6277 = _6275 & _6276;
    assign _6281 = _6277 ? _6280 : _2795;
    assign _6272 = _378 == _1790;
    assign _6286 = _6272 ? _6285 : _6281;
    assign _6287 = _2855 ? _6270 : _6286;
    assign _6266 = g_run + _2795;
    assign _6267 = _5822 ? _6266 : _1628;
    assign _6262 = g_run + _2795;
    assign _6258 = _5822 == g_last;
    assign _6256 = g_run == _1628;
    assign _6257 = ~ _6256;
    assign _6259 = _6257 & _6258;
    assign _6263 = _6259 ? _6262 : _2795;
    assign _6254 = _378 == _1790;
    assign _6268 = _6254 ? _6267 : _6263;
    assign _5911 = _5910 ? _5908 : g_lim_0;
    assign _5912 = g_len_cap_0 ? _5911 : g_lim_0;
    assign _279 = _5912;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_lim_0 <= _1798;
        else
            g_lim_0 <= _279;
    end
    assign _2076 = { _1798,
                     g_lim_0 };
    assign _281 = host_lane1_frame_bits;
    assign _5182 = g_sr_0[14:0];
    assign _5183 = { _5182,
                     _2846 };
    assign _5913 = _2064 ? _5183 : g_sr_0;
    assign _5914 = _2855 ? g_sr_0 : _5913;
    assign _5915 = _2055 ? _5914 : g_sr_0;
    assign _5917 = _2806 ? _1746 : _5915;
    assign _282 = _5917;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_sr_0 <= _1746;
        else
            g_sr_0 <= _282;
    end
    assign _5903 = g_sr_0[3:0];
    assign _284 = host_lane1_len_max;
    assign _5904 = _284 < _5903;
    assign _5905 = _5904 ? _284 : _5903;
    assign _5907 = { _1620,
                     _5905,
                     _1628 };
    assign _286 = host_lane1_skip;
    assign _5901 = { _3199,
                     _286 };
    assign _5908 = _5901 + _5907;
    assign _5909 = { _1798,
                     _5908 };
    assign _5910 = _5909 < _281;
    assign _5938 = _5910 ? _2705 : g_len_known_0;
    assign _5924 = g_cnt[5:0];
    assign _5925 = _5924 == _362;
    assign _5920 = g_cnt[15:6];
    assign _5922 = _5920 == _1632;
    assign _5918 = ~ _364;
    assign _288 = host_lane1_len_en;
    assign _5919 = _288 & _5918;
    assign _5923 = _5919 & _5922;
    assign _5926 = _5923 & _5925;
    assign _5928 = _5926 ? _2705 : g_len_cap_0;
    assign _5929 = _2079 ? _5928 : g_len_cap_0;
    assign _5930 = _2064 ? _5929 : g_len_cap_0;
    assign _5931 = _2855 ? g_len_cap_0 : _5930;
    assign _5932 = _2055 ? _5931 : g_len_cap_0;
    assign _5934 = g_len_cap_0 ? _1620 : _5932;
    assign _5936 = _2806 ? _1620 : _5934;
    assign _289 = _5936;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_len_cap_0 <= _1620;
        else
            g_len_cap_0 <= _289;
    end
    assign _5939 = g_len_cap_0 ? _5938 : g_len_known_0;
    assign _5941 = _2806 ? _1620 : _5939;
    assign _290 = _5941;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_len_known_0 <= _1620;
        else
            g_len_known_0 <= _290;
    end
    assign _2077 = g_len_known_0 ? _2076 : _281;
    assign _6246 = g_cnt + _6800;
    assign _6247 = _2079 ? _6246 : _6244;
    assign _6248 = _2064 ? _6247 : _6244;
    assign _6221 = _2855 ? _6220 : _2846;
    assign _5819 = _5811[7:7];
    assign _5818 = _5811[6:6];
    assign _5817 = _5811[5:5];
    assign _5816 = _5811[4:4];
    assign _5815 = _5811[3:3];
    assign _5814 = _5811[2:2];
    assign _5813 = _5811[1:1];
    assign _5809 = _5801[7:7];
    assign _5808 = _5801[6:6];
    assign _5807 = _5801[5:5];
    assign _5806 = _5801[4:4];
    assign _5805 = _5801[3:3];
    assign _5804 = _5801[2:2];
    assign _5803 = _5801[1:1];
    assign _2738 = _292[127:120];
    assign _2737 = _292[119:112];
    assign _2736 = _292[111:104];
    assign _2735 = _292[103:96];
    assign _2734 = _292[95:88];
    assign _2733 = _292[87:80];
    assign _2732 = _292[79:72];
    assign _2731 = _292[71:64];
    assign _2730 = _292[63:56];
    assign _2729 = _292[55:48];
    assign _2728 = _292[47:40];
    assign _2727 = _292[39:32];
    assign _2726 = _292[31:24];
    assign _2725 = _292[23:16];
    assign _2724 = _292[15:8];
    assign _292 = ram_rec_rdata;
    assign _2723 = _292[7:0];
    always @* begin
        case (_2170)
        0:
            _2499 = f_pkt_wa0;
        1:
            _2499 = f_pkt_wa1;
        2:
            _2499 = _2498;
        default:
            _2499 = _2498;
        endcase
    end
    assign _2668 = f_pkt_addr0[11:0];
    assign _5942 = f_pkt_addr0[11:0];
    assign _5943 = f_pkt_acc0 ? _5942 : f_pkt_wa0;
    assign _293 = _5943;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pkt_wa0 <= _1805;
        else
            f_pkt_wa0 <= _293;
    end
    assign _2669 = f_pkt_tx_req0 ? _2668 : f_pkt_wa0;
    assign _2665 = f_pkt_addr1[11:0];
    assign _5944 = f_pkt_addr1[11:0];
    assign _5945 = f_pkt_acc1 ? _5944 : f_pkt_wa1;
    assign _294 = _5945;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pkt_wa1 <= _1805;
        else
            f_pkt_wa1 <= _294;
    end
    assign _2666 = f_pkt_tx_req1 ? _2665 : f_pkt_wa1;
    assign _1867 = ~ f_sweeping;
    assign _296 = host_pkt_addr;
    assign _1855 = { gnd,
                     _296 };
    assign _1861 = _1855 < _1860;
    assign _1862 = _299 & _1861;
    assign _5949 = ~ _5948;
    assign _5950 = f_pkt_gh & _5949;
    assign _297 = _5950;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2716 <= _1620;
        else
            _2716 <= _297;
    end
    assign _5956 = _2170 == _1790;
    assign _5957 = f_rmw_go & _5956;
    assign _299 = host_pkt_we;
    assign _5951 = _1868 ? _299 : _5948;
    assign _300 = _5951;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _5948 <= _1620;
        else
            _5948 <= _300;
    end
    assign _5953 = ~ _5948;
    assign _2641 = f_pkt_tx_req1 | _2634;
    assign _2642 = ~ _2641;
    assign _2638 = f_pkt_tx_req0 | _2608;
    assign _2639 = ~ _2638;
    assign _2640 = _2587 & _2639;
    assign _2643 = _2640 & _2642;
    assign f_pkt_gh = _2643 & _2646;
    assign _5954 = f_pkt_gh & _5953;
    assign _5958 = _5954 | _5957;
    assign _5960 = _5958 ? _1620 : _2646;
    assign _5962 = _1868 ? _2705 : _5960;
    assign _5964 = f_spec_we ? _1620 : _5962;
    assign _301 = _5964;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2646 <= _1620;
        else
            _2646 <= _301;
    end
    assign _5965 = _2646 | _2716;
    assign _302 = _5965;
    assign _1863 = _302 | _1862;
    assign _1864 = _304 & _1863;
    assign _1865 = ~ _1864;
    assign _304 = host_pkt_req;
    assign _1866 = _304 & _1865;
    assign _1868 = _1866 & _1867;
    assign _5966 = _1868 ? _296 : _2498;
    assign _305 = _5966;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2498 <= _1805;
        else
            _2498 <= _305;
    end
    assign _2667 = f_pkt_g1 ? _2666 : _2498;
    assign _2670 = f_pkt_g0 ? _2669 : _2667;
    assign _2671 = f_rmw_go ? _2499 : _2670;
    assign _5967 = _2671[3:0];
    assign _306 = _5967;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2722 <= _2577;
        else
            _2722 <= _306;
    end
    always @* begin
        case (_2722)
        0:
            _2739 = _2723;
        1:
            _2739 = _2724;
        2:
            _2739 = _2725;
        3:
            _2739 = _2726;
        4:
            _2739 = _2727;
        5:
            _2739 = _2728;
        6:
            _2739 = _2729;
        7:
            _2739 = _2730;
        8:
            _2739 = _2731;
        9:
            _2739 = _2732;
        10:
            _2739 = _2733;
        11:
            _2739 = _2734;
        12:
            _2739 = _2735;
        13:
            _2739 = _2736;
        14:
            _2739 = _2737;
        default:
            _2739 = _2738;
        endcase
    end
    assign _2633 = _386 & _400;
    assign _2634 = _2633 & f_pkt_wv1;
    assign _2186 = f_pkt_addr1 < _1860;
    assign _2187 = ~ _2186;
    assign _2181 = { gnd,
                     _2178 };
    assign _308 = host_pkt1_start;
    assign _2180 = { gnd,
                     _308 };
    assign f_pkt_addr1 = _2180 + _2181;
    assign _2183 = f_pkt_addr1[12:12];
    assign _2184 = ~ _2183;
    assign _310 = host_pkt1_len;
    assign _5980 = 12'b000000000001;
    assign _5981 = _2178 + _5980;
    assign _5978 = _2178 + _5980;
    assign _5976 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5979 = _5976 ? _5978 : _2178;
    assign _2172 = _2170 == _1789;
    assign f_pkt_wr1 = f_rmw_go & _2172;
    assign _5969 = f_pkt_wr1 ? _1620 : f_pkt_wv1;
    assign _5971 = f_pkt_acc1 ? _2705 : _5969;
    assign _5973 = f_spec_we ? _1620 : _5971;
    assign _311 = _5973;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pkt_wv1 <= _1620;
        else
            f_pkt_wv1 <= _311;
    end
    assign _2148 = ~ f_pkt_wv1;
    assign _2174 = _2148 | f_pkt_wr1;
    assign _2143 = _386 & _400;
    assign f_pkt_push1 = _2142 & _2143;
    assign _2175 = f_pkt_push1 & _2174;
    assign f_pkt_acc1 = _2175 & _2188;
    assign _5982 = f_pkt_acc1 ? _5981 : _5979;
    assign _5984 = _5975 ? _1805 : _5982;
    assign _312 = _5984;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2178 <= _1805;
        else
            _2178 <= _312;
    end
    assign _2179 = _2178 < _310;
    assign _2185 = _2179 & _2184;
    assign _2188 = _2185 & _2187;
    assign _2630 = ~ _2629;
    assign _2625 = ~ _2624;
    assign _2620 = _1899 | _1877;
    assign _5992 = _5975 ? _2705 : _2618;
    assign _5994 = _5990 ? _1620 : _5992;
    assign _313 = _5994;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2618 <= _1620;
        else
            _2618 <= _313;
    end
    assign _2614 = ~ _400;
    assign _2615 = _386 & _2614;
    assign _2619 = _2615 & _2618;
    assign _2621 = _2619 & _2620;
    assign _2626 = _2621 & _2625;
    assign _2631 = _2626 & _2630;
    assign f_pkt_tx_req1 = _2631 & _2188;
    assign _2635 = f_pkt_tx_req1 | _2634;
    assign _6018 = f_pkt_wr0 ? _1620 : f_pkt_wv0;
    assign _1856 = 7'b1000000;
    assign _5998 = _1856 < _315;
    assign _315 = host_spec_locs;
    assign _5996 = _315 == _1785;
    assign _5999 = _5996 | _5998;
    assign _6001 = _5999 ? _1856 : _315;
    assign _6002 = f_spec_we ? _6001 : _1858;
    assign _316 = _6002;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1858 <= _1856;
        else
            _1858 <= _316;
    end
    assign _1860 = { _1858,
                     _668 };
    assign _2482 = f_pkt_addr0 < _1860;
    assign _2483 = ~ _2482;
    assign _2477 = { gnd,
                     _2474 };
    assign _318 = host_pkt0_start;
    assign _2476 = { gnd,
                     _318 };
    assign f_pkt_addr0 = _2476 + _2477;
    assign _2479 = f_pkt_addr0[12:12];
    assign _2480 = ~ _2479;
    assign _320 = host_pkt0_len;
    assign _6008 = _2474 + _5980;
    assign _6005 = _2474 + _5980;
    assign _6003 = f_pkt_g0 & f_pkt_tx_req0;
    assign _6006 = _6003 ? _6005 : _2474;
    assign _6009 = f_pkt_acc0 ? _6008 : _6006;
    assign _6011 = _5783 ? _1805 : _6009;
    assign _321 = _6011;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2474 <= _1805;
        else
            _2474 <= _321;
    end
    assign _2475 = _2474 < _320;
    assign _2481 = _2475 & _2480;
    assign _2484 = _2481 & _2483;
    assign _6014 = f_pkt_g1 ? _1789 : _1790;
    assign _6016 = f_pkt_g0 ? _3199 : _6014;
    assign _322 = _6016;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2170 <= _3199;
        else
            _2170 <= _322;
    end
    assign _2468 = _2170 == _3199;
    assign _2166 = ~ _2165;
    assign f_rmw_go = _2151 & _2166;
    assign f_pkt_wr0 = f_rmw_go & _2468;
    assign _2466 = ~ f_pkt_wv0;
    assign _2470 = _2466 | f_pkt_wr0;
    assign _2461 = _459 & _457;
    assign f_pkt_push0 = _2460 & _2461;
    assign _2471 = f_pkt_push0 & _2470;
    assign f_pkt_acc0 = _2471 & _2484;
    assign _6020 = f_pkt_acc0 ? _2705 : _6018;
    assign _6022 = f_spec_we ? _1620 : _6020;
    assign _323 = _6022;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pkt_wv0 <= _1620;
        else
            f_pkt_wv0 <= _323;
    end
    assign _2607 = _459 & _457;
    assign _2608 = _2607 & f_pkt_wv0;
    assign _2611 = f_pkt_tx_req0 | _2608;
    assign _2612 = ~ _2611;
    assign _2613 = _2587 & _2612;
    assign f_pkt_g1 = _2613 & _2635;
    assign _6023 = f_pkt_g1 & f_pkt_tx_req1;
    assign _6025 = _5975 ? _1620 : _6023;
    assign _6027 = _5990 ? _1620 : _6025;
    assign _324 = _6027;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2629 <= _1620;
        else
            _2629 <= _324;
    end
    assign _6031 = _2629 ? _2739 : _6030;
    assign _325 = _6031;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6030 <= _1798;
        else
            _6030 <= _325;
    end
    assign _326 = _6030;
    assign _4961 = _4773 == _4384;
    assign _4962 = _4770 & _4961;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4963 <= _712;
        else
            if (_4962)
                _4963 <= _4763;
    end
    assign _4955 = _4773 == _4378;
    assign _4956 = _4770 & _4955;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4957 <= _712;
        else
            if (_4956)
                _4957 <= _4763;
    end
    assign _4949 = _4773 == _4372;
    assign _4950 = _4770 & _4949;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4951 <= _712;
        else
            if (_4950)
                _4951 <= _4763;
    end
    assign _4943 = _4773 == _4366;
    assign _4944 = _4770 & _4943;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4945 <= _712;
        else
            if (_4944)
                _4945 <= _4763;
    end
    assign _4937 = _4773 == _4360;
    assign _4938 = _4770 & _4937;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4939 <= _712;
        else
            if (_4938)
                _4939 <= _4763;
    end
    assign _4931 = _4773 == _4354;
    assign _4932 = _4770 & _4931;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4933 <= _712;
        else
            if (_4932)
                _4933 <= _4763;
    end
    assign _4925 = _4773 == _4348;
    assign _4926 = _4770 & _4925;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4927 <= _712;
        else
            if (_4926)
                _4927 <= _4763;
    end
    assign _4919 = _4773 == _4342;
    assign _4920 = _4770 & _4919;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4921 <= _712;
        else
            if (_4920)
                _4921 <= _4763;
    end
    assign _4913 = _4773 == _4336;
    assign _4914 = _4770 & _4913;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4915 <= _712;
        else
            if (_4914)
                _4915 <= _4763;
    end
    assign _4907 = _4773 == _4330;
    assign _4908 = _4770 & _4907;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4909 <= _712;
        else
            if (_4908)
                _4909 <= _4763;
    end
    assign _4901 = _4773 == _4324;
    assign _4902 = _4770 & _4901;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4903 <= _712;
        else
            if (_4902)
                _4903 <= _4763;
    end
    assign _4895 = _4773 == _4318;
    assign _4896 = _4770 & _4895;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4897 <= _712;
        else
            if (_4896)
                _4897 <= _4763;
    end
    assign _4889 = _4773 == _4312;
    assign _4890 = _4770 & _4889;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4891 <= _712;
        else
            if (_4890)
                _4891 <= _4763;
    end
    assign _4883 = _4773 == _4306;
    assign _4884 = _4770 & _4883;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4885 <= _712;
        else
            if (_4884)
                _4885 <= _4763;
    end
    assign _4877 = _4773 == _4300;
    assign _4878 = _4770 & _4877;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4879 <= _712;
        else
            if (_4878)
                _4879 <= _4763;
    end
    assign _4871 = _4773 == _4294;
    assign _4872 = _4770 & _4871;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4873 <= _712;
        else
            if (_4872)
                _4873 <= _4763;
    end
    assign _4865 = _4773 == _4288;
    assign _4866 = _4770 & _4865;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4867 <= _712;
        else
            if (_4866)
                _4867 <= _4763;
    end
    assign _4859 = _4773 == _4282;
    assign _4860 = _4770 & _4859;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4861 <= _712;
        else
            if (_4860)
                _4861 <= _4763;
    end
    assign _4853 = _4773 == _4276;
    assign _4854 = _4770 & _4853;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4855 <= _712;
        else
            if (_4854)
                _4855 <= _4763;
    end
    assign _4847 = _4773 == _4270;
    assign _4848 = _4770 & _4847;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4849 <= _712;
        else
            if (_4848)
                _4849 <= _4763;
    end
    assign _4841 = _4773 == _4264;
    assign _4842 = _4770 & _4841;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4843 <= _712;
        else
            if (_4842)
                _4843 <= _4763;
    end
    assign _4835 = _4773 == _4258;
    assign _4836 = _4770 & _4835;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4837 <= _712;
        else
            if (_4836)
                _4837 <= _4763;
    end
    assign _4829 = _4773 == _4252;
    assign _4830 = _4770 & _4829;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4831 <= _712;
        else
            if (_4830)
                _4831 <= _4763;
    end
    assign _4823 = _4773 == _4246;
    assign _4824 = _4770 & _4823;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4825 <= _712;
        else
            if (_4824)
                _4825 <= _4763;
    end
    assign _4817 = _4773 == _4240;
    assign _4818 = _4770 & _4817;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4819 <= _712;
        else
            if (_4818)
                _4819 <= _4763;
    end
    assign _4811 = _4773 == _4234;
    assign _4812 = _4770 & _4811;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4813 <= _712;
        else
            if (_4812)
                _4813 <= _4763;
    end
    assign _4805 = _4773 == _4228;
    assign _4806 = _4770 & _4805;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4807 <= _712;
        else
            if (_4806)
                _4807 <= _4763;
    end
    assign _4799 = _4773 == _4222;
    assign _4800 = _4770 & _4799;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4801 <= _712;
        else
            if (_4800)
                _4801 <= _4763;
    end
    assign _4793 = _4773 == _4216;
    assign _4794 = _4770 & _4793;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4795 <= _712;
        else
            if (_4794)
                _4795 <= _4763;
    end
    assign _4787 = _4773 == _4210;
    assign _4788 = _4770 & _4787;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4789 <= _712;
        else
            if (_4788)
                _4789 <= _4763;
    end
    assign _4781 = _4773 == _3605;
    assign _4782 = _4770 & _4781;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4783 <= _712;
        else
            if (_4782)
                _4783 <= _4763;
    end
    assign _6033 = _4773 + _3605;
    assign _6034 = _4770 ? _6033 : _4773;
    assign _327 = _6034;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4773 <= _3603;
        else
            _4773 <= _327;
    end
    assign _4775 = _4773 == _3603;
    assign _4776 = _4770 & _4775;
    assign _6041 = _2900 & _2903;
    assign _6042 = _6041 ? g_byte : _6039;
    assign _6040 = _6036 ? g_byte : _6039;
    assign _6043 = _2907 ? _6042 : _6040;
    assign _328 = _6043;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6039 <= _1798;
        else
            _6039 <= _328;
    end
    assign _6118 = _2900 ? _6039 : g_byte;
    assign _6051 = _6050 ? f_eng_d : _6048;
    assign _6049 = _6045 ? f_eng_d : _6048;
    assign _6052 = _2981 ? _6051 : _6049;
    assign _6053 = _342 ? _6048 : _6052;
    assign _329 = _6053;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6048 <= _1798;
        else
            _6048 <= _329;
    end
    assign _4749 = f_rx_sr[0:0];
    assign _4751 = { _4749,
                     _1785 };
    assign _4747 = f_rx_sr[7:7];
    assign _4748 = { _1785,
                     _4747 };
    assign _4752 = f_rx_msb ? _4751 : _4748;
    assign _4742 = f_rx_sr[1:0];
    assign _4744 = { _4742,
                     _668 };
    assign _4740 = f_rx_sr[7:6];
    assign _4741 = { _668,
                     _4740 };
    assign _4745 = f_rx_msb ? _4744 : _4741;
    assign _4735 = f_rx_sr[2:0];
    assign _4737 = { _4735,
                     _3603 };
    assign _4733 = f_rx_sr[7:5];
    assign _4734 = { _3603,
                     _4733 };
    assign _4738 = f_rx_msb ? _4737 : _4734;
    assign _4728 = f_rx_sr[3:0];
    assign _4730 = { _4728,
                     _2577 };
    assign _4726 = f_rx_sr[7:4];
    assign _4727 = { _2577,
                     _4726 };
    assign _4731 = f_rx_msb ? _4730 : _4727;
    assign _4721 = f_rx_sr[4:0];
    assign _4723 = { _4721,
                     _1628 };
    assign _4719 = f_rx_sr[7:3];
    assign _4720 = { _1628,
                     _4719 };
    assign _4724 = f_rx_msb ? _4723 : _4720;
    assign _4714 = f_rx_sr[5:0];
    assign _4716 = { _4714,
                     _3199 };
    assign _4712 = f_rx_sr[7:2];
    assign _4713 = { _3199,
                     _4712 };
    assign _4717 = f_rx_msb ? _4716 : _4713;
    assign _4707 = f_rx_sr[6:0];
    assign _4709 = { _4707,
                     _1620 };
    assign _4705 = f_rx_sr[7:1];
    assign _4706 = { _1620,
                     _4705 };
    assign _4710 = f_rx_msb ? _4709 : _4706;
    assign _6057 = f_a_rx_op == _1790;
    assign _6059 = _6057 ? _2705 : f_rx_msb;
    assign _6055 = f_a_rx_op == _1789;
    assign _6061 = _6055 ? _1620 : _6059;
    assign _6062 = f_act_en ? _6061 : f_rx_msb;
    assign _330 = _6062;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_rx_msb <= _1620;
        else
            f_rx_msb <= _330;
    end
    assign _4703 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4698 = f_rx_n[2:0];
    assign _4699 = _1628 - _4698;
    always @* begin
        case (_4699)
        0:
            _4753 = _4703;
        1:
            _4753 = _4710;
        2:
            _4753 = _4717;
        3:
            _4753 = _4724;
        4:
            _4753 = _4731;
        5:
            _4753 = _4738;
        6:
            _4753 = _4745;
        default:
            _4753 = _4752;
        endcase
    end
    assign _6080 = _5383[3:0];
    assign _6079 = f_rx_sr[3:0];
    assign _6081 = { _6079,
                     _6080 };
    assign _6077 = _5383[1:0];
    assign _6076 = f_rx_sr[5:0];
    assign _6078 = { _6076,
                     _6077 };
    assign _6074 = _5383[0:0];
    assign _6073 = f_rx_sr[6:0];
    assign _6075 = { _6073,
                     _6074 };
    always @* begin
        case (_5377)
        0:
            _6082 = _6075;
        1:
            _6082 = _6078;
        2:
            _6082 = _6081;
        default:
            _6082 = _5383;
        endcase
    end
    assign _6070 = f_rx_sr[7:4];
    assign _6069 = _5383[3:0];
    assign _6071 = { _6069,
                     _6070 };
    assign _6067 = f_rx_sr[7:2];
    assign _6066 = _5383[1:0];
    assign _6068 = { _6066,
                     _6067 };
    assign _6064 = f_rx_sr[7:1];
    always @* begin
        case (_5377)
        0:
            _5382 = _2893;
        1:
            _5382 = _4442;
        2:
            _5382 = _4443;
        default:
            _5382 = _1796;
        endcase
    end
    assign _5365 = _5363[7:4];
    assign _5366 = { _2577,
                     _5365 };
    assign _5361 = _5359[7:2];
    assign _5362 = { _3199,
                     _5361 };
    assign _5357 = _5355[7:1];
    assign _5358 = { _1620,
                     _5357 };
    assign _332 = host_rx_inv;
    assign _5352 = { _332,
                     _332 };
    assign _5353 = { _5352,
                     _5352 };
    assign _5354 = { _5353,
                     _5353 };
    assign _5355 = f_pins_s ^ _5354;
    assign _5351 = _5348[0:0];
    assign _5359 = _5351 ? _5358 : _5355;
    assign _5350 = _5348[1:1];
    assign _5363 = _5350 ? _5362 : _5359;
    assign _5349 = _5348[2:2];
    assign _5367 = _5349 ? _5366 : _5363;
    assign _5383 = _5367 & _5382;
    assign _6063 = _5383[0:0];
    assign _6065 = { _6063,
                     _6064 };
    always @* begin
        case (_5377)
        0:
            _6072 = _6065;
        1:
            _6072 = _6068;
        2:
            _6072 = _6071;
        default:
            _6072 = _5383;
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
    assign _333 = _6084;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_rx_sr <= _1798;
        else
            f_rx_sr <= _333;
    end
    assign _4754 = f_partial ? _4753 : f_rx_sr;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_eng_d <= _1798;
        else
            f_eng_d <= _4754;
    end
    assign _6050 = f_eng_wait & f_eng_push;
    assign _6113 = _6050 ? f_eng_wait : _1620;
    assign _6044 = ~ f_eng_wait;
    assign _6045 = _6044 & f_eng_push;
    assign _6111 = _6045 ? _2705 : f_eng_wait;
    assign _6100 = _6098[3:0];
    assign _5375 = _335[4:3];
    assign _335 = host_rx_group;
    assign _5372 = _335[2:0];
    assign _5348 = _5347[2:0];
    assign _5373 = _5348 == _5372;
    assign _5376 = _5373 ? _5375 : _3199;
    assign _5346 = _337[39:35];
    assign _5345 = _337[34:30];
    assign _5344 = _337[29:25];
    assign _5343 = _337[24:20];
    assign _5342 = _337[19:15];
    assign _5341 = _337[14:10];
    assign _5340 = _337[9:5];
    assign _337 = host_rx_map;
    assign _5339 = _337[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5347 = _5339;
        1:
            _5347 = _5340;
        2:
            _5347 = _5341;
        3:
            _5347 = _5342;
        4:
            _5347 = _5343;
        5:
            _5347 = _5344;
        6:
            _5347 = _5345;
        default:
            _5347 = _5346;
        endcase
    end
    assign _5368 = _5347[4:3];
    assign _5370 = _5368 == _3199;
    assign _5371 = ~ _5370;
    assign _5377 = _5371 ? _5368 : _5376;
    always @* begin
        case (_5377)
        0:
            _6097 = _3605;
        1:
            _6097 = _4210;
        2:
            _6097 = _4222;
        default:
            _6097 = _4246;
        endcase
    end
    assign _6092 = { gnd,
                     f_rx_n };
    assign _6098 = _6092 + _6097;
    assign _6099 = _4246 < _6098;
    assign _6102 = _6099 ? _2537 : _6100;
    assign _6088 = f_a_rx_op == _3120;
    assign _6090 = _6088 ? _2577 : f_rx_n;
    assign _6086 = f_a_rx_op == _1790;
    assign _6103 = _6086 ? _6102 : _6090;
    assign _6085 = f_a_rx_op == _1789;
    assign _6104 = _6085 ? _6102 : _6103;
    assign _6105 = f_act_en ? _6104 : f_rx_n;
    assign _338 = _6105;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_rx_n <= _2577;
        else
            f_rx_n <= _338;
    end
    assign _2968 = f_rx_n == _2577;
    assign _2969 = ~ _2968;
    assign _2959 = _1199[102:100];
    assign _2958 = _1193[102:100];
    assign _2957 = _1187[102:100];
    assign _2956 = _569[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2956;
        1:
            f_w_rx_pin = _2957;
        2:
            f_w_rx_pin = _2958;
        default:
            f_w_rx_pin = _2959;
        endcase
    end
    assign _2961 = f_w_rx_pin[0:0];
    assign _2955 = ~ f_entry_now;
    assign f_partial = _2955 & _2961;
    assign _2963 = ~ f_partial;
    assign _2970 = _2963 | _2969;
    assign _2948 = _1199[97:96];
    assign _2947 = _1193[97:96];
    assign _2946 = _1187[97:96];
    assign _2945 = _569[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2945;
        1:
            f_w_rx_op = _2946;
        2:
            f_w_rx_op = _2947;
        default:
            f_w_rx_op = _2948;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3199 : f_w_rx_op;
    assign _2953 = f_a_rx_op == _3120;
    assign _2954 = f_act_en & _2953;
    assign _2971 = _2954 & _2970;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_eng_push <= _1620;
        else
            f_eng_push <= _2971;
    end
    assign _2980 = f_eng_wait | f_eng_push;
    assign _2977 = _2900 | _2903;
    assign _2978 = ~ _2977;
    assign _2976 = ~ _2868;
    assign _2979 = _2976 & _2978;
    assign _2981 = _2979 & _2980;
    assign _6114 = _2981 ? _6113 : _6111;
    assign _340 = host_rx_commit;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6108 <= _1620;
        else
            _6108 <= f_viol_now;
    end
    assign _341 = _6108;
    assign _6109 = _341 & _340;
    assign _342 = _6109;
    assign _6116 = _342 ? _1620 : _6114;
    assign _343 = _6116;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_eng_wait <= _1620;
        else
            f_eng_wait <= _343;
    end
    assign _6117 = f_eng_wait ? _6048 : f_eng_d;
    assign _6119 = _2907 ? _6118 : _6117;
    assign _6120 = _2868 ? g_byte_0 : _6119;
    assign _344 = _6120;
    assign _345 = _344;
    assign _4762 = { gnd,
                     _345 };
    assign _347 = host_tx_data;
    assign _349 = host_tx_mark;
    assign _4761 = { _349,
                     _347 };
    assign _4763 = _405 ? _4762 : _4761;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4777 <= _712;
        else
            if (_4776)
                _4777 <= _4763;
    end
    assign _6126 = _4760 + _3605;
    assign _6123 = ~ f_tx_empty;
    assign _3433 = ~ _400;
    assign _3434 = _386 & _3433;
    assign _3435 = ~ _3434;
    assign _3436 = _3432 & _3435;
    assign _3426 = ~ _457;
    assign _3427 = _459 & _3426;
    assign _3428 = ~ _3427;
    assign _3429 = _3425 & _3428;
    assign _3437 = _3429 | _3436;
    assign _3387 = f_a_tx_op == _1790;
    assign _3381 = _688[28:27];
    assign _3380 = _649[28:27];
    assign _3382 = _674 ? _3381 : _3380;
    assign _3378 = _1199[95:94];
    assign _3377 = _1193[95:94];
    assign _3376 = _1187[95:94];
    assign _3375 = _569[95:94];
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
    assign f_a_tx_op = f_entry_now ? _3382 : _3379;
    assign _3385 = f_a_tx_op == _1789;
    assign _3388 = _3385 | _3387;
    assign _6121 = f_act_en & _3388;
    assign _6122 = _6121 | _3437;
    assign _350 = _6122;
    assign _6124 = _350 & _6123;
    assign _6127 = _6124 ? _6126 : _4760;
    assign _351 = _6127;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _4760 <= _3603;
        else
            _4760 <= _351;
    end
    always @* begin
        case (_4760)
        0:
            _4964 = _4777;
        1:
            _4964 = _4783;
        2:
            _4964 = _4789;
        3:
            _4964 = _4795;
        4:
            _4964 = _4801;
        5:
            _4964 = _4807;
        6:
            _4964 = _4813;
        7:
            _4964 = _4819;
        8:
            _4964 = _4825;
        9:
            _4964 = _4831;
        10:
            _4964 = _4837;
        11:
            _4964 = _4843;
        12:
            _4964 = _4849;
        13:
            _4964 = _4855;
        14:
            _4964 = _4861;
        15:
            _4964 = _4867;
        16:
            _4964 = _4873;
        17:
            _4964 = _4879;
        18:
            _4964 = _4885;
        19:
            _4964 = _4891;
        20:
            _4964 = _4897;
        21:
            _4964 = _4903;
        22:
            _4964 = _4909;
        23:
            _4964 = _4915;
        24:
            _4964 = _4921;
        25:
            _4964 = _4927;
        26:
            _4964 = _4933;
        27:
            _4964 = _4939;
        28:
            _4964 = _4945;
        29:
            _4964 = _4951;
        30:
            _4964 = _4957;
        default:
            _4964 = _4963;
        endcase
    end
    assign _4965 = _4964[7:0];
    assign _5796 = ~ _400;
    assign _5797 = _386 & _5796;
    assign _5798 = _5797 ? _326 : _4965;
    assign _352 = _2624;
    assign _3410 = ~ _352;
    assign _3408 = ~ _400;
    assign _3409 = _386 & _3408;
    assign _3411 = _3409 ? _3410 : f_tx_empty;
    assign _5800 = _3411 ? _1796 : _5798;
    assign _6134 = g_byte[7:1];
    assign _6135 = { _2846,
                     _6134 };
    assign _6132 = g_byte[6:0];
    assign _6133 = { _6132,
                     _2846 };
    assign _6136 = _355 ? _6135 : _6133;
    assign _6137 = _2088 ? _6136 : _6131;
    assign _6138 = _2079 ? _6137 : _6131;
    assign _6139 = _2064 ? _6138 : _6131;
    assign _6140 = _2855 ? _6131 : _6139;
    assign _6128 = g_data_left ? _5801 : g_byte;
    assign _6129 = _2063 ? g_byte : _6128;
    assign _6130 = _2124 ? _6129 : g_byte;
    assign _6131 = _2116 ? _6130 : g_byte;
    assign _6141 = _2055 ? _6140 : _6131;
    assign _353 = _6141;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_byte <= _1798;
        else
            g_byte <= _353;
    end
    assign _5801 = _3406 ? _5800 : g_byte;
    assign _5802 = _5801[0:0];
    assign _5810 = { _5802,
                     _5803,
                     _5804,
                     _5805,
                     _5806,
                     _5807,
                     _5808,
                     _5809 };
    assign _355 = host_lane1_lsb_first;
    assign _5811 = _355 ? _5801 : _5810;
    assign _5812 = _5811[0:0];
    assign _6149 = g_bitpos + _2795;
    assign _6150 = _2088 ? _6149 : _6147;
    assign _6151 = _2079 ? _6150 : _6147;
    assign _6152 = _2064 ? _6151 : _6147;
    assign _6153 = _2855 ? _6147 : _6152;
    assign _6143 = g_bitpos + _2795;
    assign _6144 = g_data_left ? _6143 : g_bitpos;
    assign _6145 = _2063 ? g_bitpos : _6144;
    assign _6146 = _2124 ? _6145 : g_bitpos;
    assign _6147 = _2116 ? _6146 : g_bitpos;
    assign _6154 = _2055 ? _6153 : _6147;
    assign _6156 = _2806 ? _1628 : _6154;
    assign _356 = _6156;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_bitpos <= _1628;
        else
            g_bitpos <= _356;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5820 = _5812;
        1:
            _5820 = _5813;
        2:
            _5820 = _5814;
        3:
            _5820 = _5815;
        4:
            _5820 = _5816;
        5:
            _5820 = _5817;
        6:
            _5820 = _5818;
        default:
            _5820 = _5819;
        endcase
    end
    assign _358 = host_lane1_crc_inv;
    assign _360 = host_lane1_init;
    assign _6209 = g_crc[30:0];
    assign _6211 = { _6209,
                     _1620 };
    assign _6202 = g_crc[31:31];
    assign _6203 = _2846 ^ _6202;
    assign _6205 = _6203 ? _369 : _3193;
    assign _6199 = g_crc[30:0];
    assign _6201 = { _6199,
                     _1620 };
    assign _6206 = _6201 ^ _6205;
    assign _362 = host_lane1_len_pos;
    assign _6195 = g_cnt[5:0];
    assign _6196 = _6195 < _362;
    assign _6197 = ~ _6196;
    assign _6190 = g_cnt[15:6];
    assign _6192 = _6190 == _1632;
    assign _6193 = ~ _6192;
    assign _364 = host_lane1_crc_resid;
    assign _6189 = ~ _364;
    assign _6194 = _6189 | _6193;
    assign _6198 = _6194 | _6197;
    assign _6207 = _6198 ? _6206 : _6188;
    assign _6208 = _2079 ? _6207 : _6188;
    assign _366 = host_lane1_crc_width;
    assign _6166 = g_left - _5227;
    assign _6167 = _5204 ? _6166 : _6164;
    assign _6168 = _2064 ? _6167 : _6164;
    assign _6169 = _2855 ? _6164 : _6168;
    assign _6160 = g_left - _5227;
    assign _6161 = g_data_left ? g_left : _6160;
    assign _6162 = _2063 ? g_left : _6161;
    assign _6163 = _2124 ? _6162 : g_left;
    assign _6164 = _2116 ? _6163 : g_left;
    assign _6170 = _2055 ? _6169 : _6164;
    assign _6171 = _6158 ? _366 : _6170;
    assign _6173 = _2806 ? _668 : _6171;
    assign _367 = _6173;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_left <= _668;
        else
            g_left <= _367;
    end
    assign _2122 = g_left == _668;
    assign _2123 = ~ _2122;
    assign _5202 = ~ g_data_left;
    assign _5201 = _2055 & _2064;
    assign _5203 = _5201 & _5202;
    assign _5204 = _5203 & _2123;
    assign _6212 = _5204 ? _6211 : _6208;
    assign _2064 = ~ _2063;
    assign _6213 = _2064 ? _6212 : _6188;
    assign _6214 = _2855 ? _6188 : _6213;
    assign _369 = host_lane1_poly;
    assign _6180 = g_crc[31:31];
    assign _6181 = _5822 ^ _6180;
    assign _6183 = _6181 ? _369 : _3193;
    assign _6177 = g_crc[30:0];
    assign _6179 = { _6177,
                     _1620 };
    assign _6184 = _6179 ^ _6183;
    assign _6174 = g_crc[30:0];
    assign _6176 = { _6174,
                     _1620 };
    assign _6185 = g_data_left ? _6184 : _6176;
    assign _6186 = _2063 ? g_crc : _6185;
    assign _6187 = _2124 ? _6186 : g_crc;
    assign _6188 = _2116 ? _6187 : g_crc;
    assign _6215 = _2055 ? _6214 : _6188;
    assign _6216 = _2806 ? _360 : _6215;
    assign _6218 = _2804 ? _3193 : _6216;
    assign _370 = _6218;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_crc <= _3193;
        else
            g_crc <= _370;
    end
    assign _5208 = g_crc[31:31];
    assign _5209 = _5208 ^ _358;
    assign _5821 = g_data_left ? _5820 : _5209;
    assign _5822 = _2063 ? _2852 : _5821;
    assign _6219 = _2124 ? _5822 : g_last;
    assign _6220 = _2116 ? _6219 : g_last;
    assign _6222 = _2055 ? _6221 : _6220;
    assign _6224 = _2806 ? _2705 : _6222;
    assign _371 = _6224;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_last <= vdd;
        else
            g_last <= _371;
    end
    assign _2851 = ~ g_last;
    assign _2848 = _378 == _1789;
    assign _2852 = _2848 ? _2851 : gnd;
    assign _6226 = _394 == _1789;
    assign _6227 = _6226 ? _1890 : g_prev;
    assign _6228 = _2055 ? _6227 : g_prev;
    assign _6230 = _2806 ? _2705 : _6228;
    assign _372 = _6230;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_prev <= vdd;
        else
            g_prev <= _372;
    end
    assign _2845 = _1890 == g_prev;
    assign _6231 = _1984 ? _1890 : _2841;
    assign _6232 = _2055 ? _2841 : _6231;
    assign _373 = _6232;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2841 <= _1620;
        else
            _2841 <= _373;
    end
    assign _2837 = ~ _1984;
    assign _6234 = _1984 ? _2705 : _2835;
    assign _6236 = _2055 ? _1620 : _6234;
    assign _6238 = _2806 ? _1620 : _6236;
    assign _374 = _6238;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2835 <= _1620;
        else
            _2835 <= _374;
    end
    assign _2831 = ~ _396;
    assign _2832 = _1901 & _2831;
    assign _2836 = _2832 & _2835;
    assign _2838 = _2836 & _2837;
    assign _2842 = _2838 ? _2841 : _1890;
    assign _2830 = _394 == _1789;
    assign _2846 = _2830 ? _2845 : _2842;
    assign _2853 = _2846 == _2852;
    assign _2854 = ~ _2853;
    assign _2855 = _2063 & _2854;
    assign _6249 = _2855 ? _6244 : _6248;
    assign _6240 = g_cnt + _6800;
    assign _6241 = g_data_left ? _6240 : g_cnt;
    assign _6242 = _2063 ? g_cnt : _6241;
    assign _6243 = _2124 ? _6242 : g_cnt;
    assign _6244 = _2116 ? _6243 : g_cnt;
    assign _6250 = _2055 ? _6249 : _6244;
    assign _6252 = _2806 ? _1746 : _6250;
    assign _375 = _6252;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_cnt <= _1746;
        else
            g_cnt <= _375;
    end
    assign g_data_left = g_cnt < _2077;
    assign _2117 = _2063 | g_data_left;
    assign _2124 = _2117 | _2123;
    assign _6269 = _2124 ? _6268 : g_run;
    assign _6270 = _2116 ? _6269 : g_run;
    assign _6288 = _2055 ? _6287 : _6270;
    assign _6290 = _2806 ? _1628 : _6288;
    assign _376 = _6290;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_run <= _1628;
        else
            g_run <= _376;
    end
    assign _2062 = g_run == _278;
    assign _378 = host_lane1_stuff;
    assign _2057 = _378 == _3199;
    assign _2058 = ~ _2057;
    assign _2063 = _2058 & _2062;
    assign _3402 = ~ _2063;
    assign _3403 = _3402 & g_data_left;
    assign _3406 = _3403 & _3405;
    assign _2051 = ~ _2045;
    assign _2052 = _2048 & _2051;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2048 <= _1620;
        else
            _2048 <= _2045;
    end
    assign _2049 = ~ _2048;
    assign _2041 = _521[7:7];
    assign _2040 = _521[6:6];
    assign _2039 = _521[5:5];
    assign _2038 = _521[4:4];
    assign _2037 = _521[3:3];
    assign _2036 = _521[2:2];
    assign _2035 = _521[1:1];
    assign _2034 = _521[0:0];
    assign _380 = host_lane1_clk_pin;
    always @* begin
        case (_380)
        0:
            _2042 = _2034;
        1:
            _2042 = _2035;
        2:
            _2042 = _2036;
        3:
            _2042 = _2037;
        4:
            _2042 = _2038;
        5:
            _2042 = _2039;
        6:
            _2042 = _2040;
        default:
            _2042 = _2041;
        endcase
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2045 <= _1620;
        else
            _2045 <= _2042;
    end
    assign _2050 = _2045 & _2049;
    assign _382 = host_lane1_clk_edge;
    assign _2053 = _382 ? _2052 : _2050;
    assign _2112 = g_ph == _1746;
    assign _2009 = _1984 & _2008;
    assign _2010 = _2009 & g_hoff;
    assign _2109 = ~ _2010;
    assign _2108 = ~ _2004;
    assign _2110 = _2108 & _2109;
    assign _2113 = _2110 & _2112;
    assign _2114 = _1904 ? vdd : _2113;
    assign _2115 = _396 ? _2053 : _2114;
    assign _2106 = ~ _400;
    assign _2105 = _1877 | _2104;
    assign _2107 = _2105 & _2106;
    assign _2116 = _2107 & _2115;
    assign _3430 = _2116 & _3406;
    assign _3432 = _3430 & _3431;
    assign _6291 = ~ _400;
    assign _6292 = _386 & _6291;
    assign _6293 = _6292 & _3432;
    assign _6297 = _6293 ? _1620 : _6295;
    assign _5975 = _454 == _3485;
    assign _6299 = _5975 ? _1620 : _6297;
    assign _5988 = _454 == _2765;
    assign _5986 = _454 == _3484;
    assign _5989 = _5986 | _5988;
    assign _5990 = _5989 | _491;
    assign _6301 = _5990 ? _1620 : _6299;
    assign _383 = _6301;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2624 <= _1620;
        else
            _2624 <= _383;
    end
    assign _6303 = _2624 | _6302;
    assign _384 = _6303;
    assign _2101 = ~ _400;
    assign _386 = host_pkt1_en;
    assign _2102 = _386 & _2101;
    assign _2103 = _1899 & _2102;
    assign _2104 = _2103 & _384;
    assign _5850 = _1899 & _1897;
    assign _5849 = _1877 | _1105;
    assign _5851 = _5849 | _5850;
    assign _5852 = _5851 | _2104;
    assign _5854 = _5852 & _5853;
    assign _6314 = _5854 ? _6313 : g_ph;
    assign _6316 = _2806 ? _1746 : _6314;
    assign _387 = _6316;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_ph <= _1746;
        else
            g_ph <= _387;
    end
    assign _2005 = g_ph < _1990;
    assign _1935 = _1927[7:7];
    assign _1934 = _1927[6:6];
    assign _1933 = _1927[5:5];
    assign _1932 = _1927[4:4];
    assign _1931 = _1927[3:3];
    assign _1930 = _1927[2:2];
    assign _1929 = _1927[1:1];
    assign _1928 = _1927[0:0];
    always @* begin
        case (_392)
        0:
            _1936 = _1928;
        1:
            _1936 = _1929;
        2:
            _1936 = _1930;
        3:
            _1936 = _1931;
        4:
            _1936 = _1932;
        5:
            _1936 = _1933;
        6:
            _1936 = _1934;
        default:
            _1936 = _1935;
        endcase
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1939 <= _1620;
        else
            _1939 <= _1936;
    end
    assign _1940 = _1939 == _1890;
    assign _1959 = ~ g_hoff;
    assign _1960 = _1959 & _1940;
    assign _2008 = _1960 ? _2007 : _2005;
    assign _1999 = _1964[17:0];
    assign _1997 = _1964[18:18];
    assign _1998 = ~ _1997;
    assign _2000 = { _1998,
                     _1999 };
    assign _1995 = _1992[17:0];
    assign _1986 = _390[15:1];
    assign _1987 = { _1620,
                     _1986 };
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1990 <= _1746;
        else
            _1990 <= _1987;
    end
    assign _1992 = { gnd,
                     _1990,
                     _1789 };
    assign _1993 = _1992[18:18];
    assign _1994 = ~ _1993;
    assign _1996 = { _1994,
                     _1995 };
    assign _2001 = _1996 < _2000;
    assign _6317 = _2001 | _2008;
    assign _6318 = _1984 & _6317;
    assign _6323 = _6318 ? _6322 : _6321;
    assign _6325 = _2806 ? _1620 : _6323;
    assign _388 = _6325;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_hoff <= _1620;
        else
            g_hoff <= _388;
    end
    assign _1942 = g_hoff & _1941;
    assign _1958 = _1942 ? _1957 : _1956;
    assign _1964 = { _1958,
                     _1963,
                     vdd };
    assign _1965 = _1964[18:18];
    assign _1966 = ~ _1965;
    assign _1968 = { _1966,
                     _1967 };
    assign _1920 = _1917[17:0];
    assign _1913 = { _1628,
                     _390 };
    assign _390 = host_lane1_div_int;
    assign _1909 = _390[15:1];
    assign _1911 = { _3199,
                     _1909,
                     _3199 };
    assign _1914 = _1911 - _1913;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1917 <= _2294;
        else
            _1917 <= _1914;
    end
    assign _1918 = _1917[18:18];
    assign _1919 = ~ _1918;
    assign _1921 = { _1919,
                     _1920 };
    assign _1969 = _1921 < _1968;
    assign _1983 = _1969 & _1982;
    assign _1105 = g_mode == _3120;
    assign _1906 = _1877 | _1105;
    assign _1905 = _1897 & _1901;
    assign _1907 = _1905 & _1906;
    assign _1984 = _1907 & _1983;
    assign _2002 = _1984 & _2001;
    assign _2004 = _2002 & _2003;
    assign _2030 = _2004 ? _2029 : _2028;
    assign _1901 = _394 == _1790;
    assign _1902 = ~ _1901;
    assign _1899 = g_mode == _1789;
    assign _1903 = _1899 | _1902;
    assign _1896 = ~ _396;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1893 <= _1620;
        else
            _1893 <= _1890;
    end
    assign _1886 = _521[7:7];
    assign _1885 = _521[6:6];
    assign _1884 = _521[5:5];
    assign _1883 = _521[4:4];
    assign _1882 = _521[3:3];
    assign _1881 = _521[2:2];
    assign _1880 = _521[1:1];
    assign _1879 = _521[0:0];
    assign _392 = host_lane1_data_pin;
    always @* begin
        case (_392)
        0:
            _1887 = _1879;
        1:
            _1887 = _1880;
        2:
            _1887 = _1881;
        3:
            _1887 = _1882;
        4:
            _1887 = _1883;
        5:
            _1887 = _1884;
        6:
            _1887 = _1885;
        default:
            _1887 = _1886;
        endcase
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1890 <= _1620;
        else
            _1890 <= _1887;
    end
    assign _1894 = _1890 ^ _1893;
    assign _1895 = _400 & _1894;
    assign _1897 = _1895 & _1896;
    assign _1904 = _1897 & _1903;
    assign _2033 = _1904 ? _2032 : _2030;
    assign _2054 = _396 ? _2053 : _2033;
    assign _394 = host_lane1_code;
    assign _2813 = _394 == _1790;
    assign _2814 = ~ _2813;
    assign _396 = host_lane1_clk_pin_en;
    assign _2810 = ~ _396;
    assign _398 = host_lane1_readback;
    assign _400 = host_lane1_dir;
    assign _2807 = ~ _400;
    assign _2808 = _1877 & _2807;
    assign _2809 = _2808 & _398;
    assign _2811 = _2809 & _2810;
    assign _2815 = _2811 & _2814;
    assign _2816 = _2815 & _2054;
    assign _2821 = _2816 & _2820;
    assign _6335 = _2821 ? _3199 : _6333;
    assign _6387 = _2055 ? _6386 : _6335;
    assign _2099 = _454 == _3484;
    assign _6389 = _2099 ? _3199 : _6387;
    assign _6158 = _454 == _3483;
    assign _6396 = _6158 ? _6395 : _6389;
    assign _2806 = _454 == _3485;
    assign _6403 = _2806 ? _6402 : _6396;
    assign _2803 = _454 == _2765;
    assign _2804 = _2803 | _491;
    assign _6405 = _2804 ? _3199 : _6403;
    assign _401 = _6405;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_mode <= _3199;
        else
            g_mode <= _401;
    end
    assign _1877 = g_mode == _1790;
    assign _1878 = _1877 & _400;
    assign _2055 = _1878 & _2054;
    assign _2065 = _2055 & _2064;
    assign _2079 = _2065 & g_data_left;
    assign _2088 = _2079 & _2087;
    assign g_rx_push = _2088 & _2093;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_push_r <= _1620;
        else
            g_push_r <= g_rx_push;
    end
    assign _2142 = g_push_r | _2141;
    assign _2903 = _2142 & _2902;
    assign _6035 = ~ _2900;
    assign _6036 = _6035 & _2903;
    assign _6407 = _6036 ? _2705 : _2900;
    assign _6410 = _2907 ? _6409 : _6407;
    assign _402 = _6410;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2900 <= _1620;
        else
            _2900 <= _402;
    end
    assign _2906 = _2900 | _2903;
    assign _2905 = ~ _2868;
    assign _2907 = _2905 & _2906;
    assign _2866 = _459 & _457;
    assign _2867 = ~ _2866;
    assign _2455 = ~ g_rx_push_0;
    assign _2449 = g_bitpos_0 + _2795;
    assign _2444 = ~ _2381;
    assign g_tx_bit_0 = _2434 & _2442;
    assign _2445 = g_tx_bit_0 & _2444;
    assign _2446 = _2445 & g_data_left_0;
    assign _2447 = _2406 | _2446;
    assign _2450 = _2447 ? _2449 : g_bitpos_0;
    assign _2452 = _2450 == _1628;
    assign _2453 = ~ _2452;
    assign _2418 = _2417 & _457;
    assign _2454 = _2418 & _2453;
    assign _2456 = _2454 & _2455;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2459 <= _1620;
        else
            _2459 <= _2456;
    end
    assign _2411 = g_bitpos_0 == _3483;
    assign g_rx_push_0 = _2406 & _2411;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_push_r_0 <= _1620;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2460 = g_push_r_0 | _2459;
    assign _2868 = _2460 & _2867;
    assign _5437 = _2868 | _2907;
    assign _404 = host_rx_to_tx;
    assign _5438 = _404 & _5437;
    assign _405 = _5438;
    assign _4768 = _405 | _4767;
    assign _4770 = _4768 & _4769;
    assign _6411 = _4770 ^ _6124;
    assign _6417 = _6411 ? _6416 : _406;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6420 <= _668;
        else
            _6420 <= _6417;
    end
    assign _406 = _6420;
    assign f_tx_empty = _406 == _668;
    assign _3397 = ~ _457;
    assign _3398 = _459 & _3397;
    assign _3400 = _3398 ? _3399 : f_tx_empty;
    assign _5634 = _3400 ? _1796 : _5632;
    assign _6427 = g_byte_0[7:1];
    assign _6428 = { _2785,
                     _6427 };
    assign _6425 = g_byte_0[6:0];
    assign _6426 = { _6425,
                     _2785 };
    assign _6429 = _409 ? _6428 : _6426;
    assign _6430 = _2406 ? _6429 : _6424;
    assign _6431 = _2397 ? _6430 : _6424;
    assign _6432 = _2382 ? _6431 : _6424;
    assign _6433 = _2794 ? _6424 : _6432;
    assign _6421 = g_data_left_0 ? _5635 : g_byte_0;
    assign _6422 = _2381 ? g_byte_0 : _6421;
    assign _6423 = _2442 ? _6422 : g_byte_0;
    assign _6424 = _2434 ? _6423 : g_byte_0;
    assign _6434 = _2373 ? _6433 : _6424;
    assign _407 = _6434;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_byte_0 <= _1798;
        else
            g_byte_0 <= _407;
    end
    assign _5635 = _3395 ? _5634 : g_byte_0;
    assign _5636 = _5635[0:0];
    assign _5644 = { _5636,
                     _5637,
                     _5638,
                     _5639,
                     _5640,
                     _5641,
                     _5642,
                     _5643 };
    assign _409 = host_lane0_lsb_first;
    assign _5645 = _409 ? _5635 : _5644;
    assign _5646 = _5645[0:0];
    assign _6442 = g_bitpos_0 + _2795;
    assign _411 = host_lane0_skip;
    assign _2402 = g_cnt_0[5:0];
    assign _2403 = _2402 < _411;
    assign _2404 = ~ _2403;
    assign _2398 = g_cnt_0[15:6];
    assign _2400 = _2398 == _1632;
    assign _2401 = ~ _2400;
    assign _2405 = _2401 | _2404;
    assign _2406 = _2397 & _2405;
    assign _6443 = _2406 ? _6442 : _6440;
    assign _6444 = _2397 ? _6443 : _6440;
    assign _6445 = _2382 ? _6444 : _6440;
    assign _6446 = _2794 ? _6440 : _6445;
    assign _6436 = g_bitpos_0 + _2795;
    assign _6437 = g_data_left_0 ? _6436 : g_bitpos_0;
    assign _6438 = _2381 ? g_bitpos_0 : _6437;
    assign _6439 = _2442 ? _6438 : g_bitpos_0;
    assign _6440 = _2434 ? _6439 : g_bitpos_0;
    assign _6447 = _2373 ? _6446 : _6440;
    assign _6449 = _2745 ? _1628 : _6447;
    assign _412 = _6449;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_bitpos_0 <= _1628;
        else
            g_bitpos_0 <= _412;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5654 = _5646;
        1:
            _5654 = _5647;
        2:
            _5654 = _5648;
        3:
            _5654 = _5649;
        4:
            _5654 = _5650;
        5:
            _5654 = _5651;
        6:
            _5654 = _5652;
        default:
            _5654 = _5653;
        endcase
    end
    assign _414 = host_lane0_crc_inv;
    assign _416 = host_lane0_init;
    assign _6502 = g_crc_0[30:0];
    assign _6504 = { _6502,
                     _1620 };
    assign _6495 = g_crc_0[31:31];
    assign _6496 = _2785 ^ _6495;
    assign _6498 = _6496 ? _425 : _3193;
    assign _6492 = g_crc_0[30:0];
    assign _6494 = { _6492,
                     _1620 };
    assign _6499 = _6494 ^ _6498;
    assign _418 = host_lane0_len_pos;
    assign _6488 = g_cnt_0[5:0];
    assign _6489 = _6488 < _418;
    assign _6490 = ~ _6489;
    assign _6483 = g_cnt_0[15:6];
    assign _6485 = _6483 == _1632;
    assign _6486 = ~ _6485;
    assign _420 = host_lane0_crc_resid;
    assign _6482 = ~ _420;
    assign _6487 = _6482 | _6486;
    assign _6491 = _6487 | _6490;
    assign _6500 = _6491 ? _6499 : _6481;
    assign _2383 = _2373 & _2382;
    assign _2397 = _2383 & g_data_left_0;
    assign _6501 = _2397 ? _6500 : _6481;
    assign _422 = host_lane0_crc_width;
    assign _6459 = g_left_0 - _5227;
    assign _6460 = _5280 ? _6459 : _6457;
    assign _6461 = _2382 ? _6460 : _6457;
    assign _6462 = _2794 ? _6457 : _6461;
    assign _6453 = g_left_0 - _5227;
    assign _6454 = g_data_left_0 ? g_left_0 : _6453;
    assign _6455 = _2381 ? g_left_0 : _6454;
    assign _6456 = _2442 ? _6455 : g_left_0;
    assign _6457 = _2434 ? _6456 : g_left_0;
    assign _6463 = _2373 ? _6462 : _6457;
    assign _6464 = _6451 ? _422 : _6463;
    assign _6466 = _2745 ? _668 : _6464;
    assign _423 = _6466;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_left_0 <= _668;
        else
            g_left_0 <= _423;
    end
    assign _2440 = g_left_0 == _668;
    assign _2441 = ~ _2440;
    assign _5278 = ~ g_data_left_0;
    assign _5277 = _2373 & _2382;
    assign _5279 = _5277 & _5278;
    assign _5280 = _5279 & _2441;
    assign _6505 = _5280 ? _6504 : _6501;
    assign _2382 = ~ _2381;
    assign _6506 = _2382 ? _6505 : _6481;
    assign _6507 = _2794 ? _6481 : _6506;
    assign _425 = host_lane0_poly;
    assign _6473 = g_crc_0[31:31];
    assign _6474 = _5656 ^ _6473;
    assign _6476 = _6474 ? _425 : _3193;
    assign _6470 = g_crc_0[30:0];
    assign _6472 = { _6470,
                     _1620 };
    assign _6477 = _6472 ^ _6476;
    assign _6467 = g_crc_0[30:0];
    assign _6469 = { _6467,
                     _1620 };
    assign _6478 = g_data_left_0 ? _6477 : _6469;
    assign _6479 = _2381 ? g_crc_0 : _6478;
    assign _6480 = _2442 ? _6479 : g_crc_0;
    assign _6481 = _2434 ? _6480 : g_crc_0;
    assign _6508 = _2373 ? _6507 : _6481;
    assign _6509 = _2745 ? _416 : _6508;
    assign _6511 = _2743 ? _3193 : _6509;
    assign _426 = _6511;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_crc_0 <= _3193;
        else
            g_crc_0 <= _426;
    end
    assign _5284 = g_crc_0[31:31];
    assign _5285 = _5284 ^ _414;
    assign _5655 = g_data_left_0 ? _5654 : _5285;
    assign _5656 = _2381 ? _2791 : _5655;
    assign _6512 = _2442 ? _5656 : g_last_0;
    assign _6513 = _2434 ? _6512 : g_last_0;
    assign _6515 = _2373 ? _6514 : _6513;
    assign _6517 = _2745 ? _2705 : _6515;
    assign _427 = _6517;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_last_0 <= vdd;
        else
            g_last_0 <= _427;
    end
    assign _2790 = ~ g_last_0;
    assign _2787 = _434 == _1789;
    assign _2791 = _2787 ? _2790 : gnd;
    assign _6519 = _448 == _1789;
    assign _6520 = _6519 ? _2211 : g_prev_0;
    assign _6521 = _2373 ? _6520 : g_prev_0;
    assign _6523 = _2745 ? _2705 : _6521;
    assign _428 = _6523;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _428;
    end
    assign _2784 = _2211 == g_prev_0;
    assign _6524 = _2302 ? _2211 : _2780;
    assign _6525 = _2373 ? _2780 : _6524;
    assign _429 = _6525;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2780 <= _1620;
        else
            _2780 <= _429;
    end
    assign _2776 = ~ _2302;
    assign _6527 = _2302 ? _2705 : _2774;
    assign _6529 = _2373 ? _1620 : _6527;
    assign _6531 = _2745 ? _1620 : _6529;
    assign _430 = _6531;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2774 <= _1620;
        else
            _2774 <= _430;
    end
    assign _2770 = ~ _452;
    assign _2771 = _2222 & _2770;
    assign _2775 = _2771 & _2774;
    assign _2777 = _2775 & _2776;
    assign _2781 = _2777 ? _2780 : _2211;
    assign _2769 = _448 == _1789;
    assign _2785 = _2769 ? _2784 : _2781;
    assign _2792 = _2785 == _2791;
    assign _2793 = ~ _2792;
    assign _2794 = _2381 & _2793;
    assign _6542 = _2794 ? _6537 : _6541;
    assign _6533 = g_cnt_0 + _6800;
    assign _6534 = g_data_left_0 ? _6533 : g_cnt_0;
    assign _6535 = _2381 ? g_cnt_0 : _6534;
    assign _6536 = _2442 ? _6535 : g_cnt_0;
    assign _6537 = _2434 ? _6536 : g_cnt_0;
    assign _6543 = _2373 ? _6542 : _6537;
    assign _6545 = _2745 ? _1746 : _6543;
    assign _431 = _6545;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_cnt_0 <= _1746;
        else
            g_cnt_0 <= _431;
    end
    assign g_data_left_0 = g_cnt_0 < _2395;
    assign _2435 = _2381 | g_data_left_0;
    assign _2442 = _2435 | _2441;
    assign _6562 = _2442 ? _6561 : g_run_0;
    assign _6563 = _2434 ? _6562 : g_run_0;
    assign _6581 = _2373 ? _6580 : _6563;
    assign _6583 = _2745 ? _1628 : _6581;
    assign _432 = _6583;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_run_0 <= _1628;
        else
            g_run_0 <= _432;
    end
    assign _2380 = g_run_0 == _254;
    assign _434 = host_lane0_stuff;
    assign _2375 = _434 == _3199;
    assign _2376 = ~ _2375;
    assign _2381 = _2376 & _2380;
    assign _3391 = ~ _2381;
    assign _3392 = _3391 & g_data_left_0;
    assign _3395 = _3392 & _3394;
    assign _2369 = ~ _2363;
    assign _2370 = _2366 & _2369;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2366 <= _1620;
        else
            _2366 <= _2363;
    end
    assign _2367 = ~ _2366;
    assign _2359 = _521[7:7];
    assign _2358 = _521[6:6];
    assign _2357 = _521[5:5];
    assign _2356 = _521[4:4];
    assign _2355 = _521[3:3];
    assign _2354 = _521[2:2];
    assign _2353 = _521[1:1];
    assign _2352 = _521[0:0];
    assign _436 = host_lane0_clk_pin;
    always @* begin
        case (_436)
        0:
            _2360 = _2352;
        1:
            _2360 = _2353;
        2:
            _2360 = _2354;
        3:
            _2360 = _2355;
        4:
            _2360 = _2356;
        5:
            _2360 = _2357;
        6:
            _2360 = _2358;
        default:
            _2360 = _2359;
        endcase
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2363 <= _1620;
        else
            _2363 <= _2360;
    end
    assign _2368 = _2363 & _2367;
    assign _438 = host_lane0_clk_edge;
    assign _2371 = _438 ? _2370 : _2368;
    assign _2430 = g_ph_0 == _1746;
    assign _2327 = _2302 & _2326;
    assign _2328 = _2327 & g_hoff_0;
    assign _2427 = ~ _2328;
    assign _2426 = ~ _2322;
    assign _2428 = _2426 & _2427;
    assign _2431 = _2428 & _2430;
    assign _2432 = _2225 ? vdd : _2431;
    assign _2433 = _452 ? _2371 : _2432;
    assign _2424 = ~ _457;
    assign _2423 = _2198 | _2422;
    assign _2425 = _2423 & _2424;
    assign _2434 = _2425 & _2433;
    assign _3423 = _2434 & _3395;
    assign _3425 = _3423 & _3424;
    assign _6584 = ~ _457;
    assign _6585 = _459 & _6584;
    assign _6586 = _6585 & _3425;
    assign _6590 = _6586 ? _1620 : _6588;
    assign _6592 = _5783 ? _1620 : _6590;
    assign _6594 = _5781 ? _1620 : _6592;
    assign _439 = _6594;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2598 <= _1620;
        else
            _2598 <= _439;
    end
    assign _6596 = _2598 | _6595;
    assign _440 = _6596;
    assign _2419 = ~ _457;
    assign _2420 = _459 & _2419;
    assign _2421 = _2220 & _2420;
    assign _2422 = _2421 & _440;
    assign _5684 = _2220 & _2218;
    assign _5683 = _2198 | _1091;
    assign _5685 = _5683 | _5684;
    assign _5686 = _5685 | _2422;
    assign _5688 = _5686 & _5687;
    assign _6607 = _5688 ? _6606 : g_ph_0;
    assign _6609 = _2745 ? _1746 : _6607;
    assign _441 = _6609;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_ph_0 <= _1746;
        else
            g_ph_0 <= _441;
    end
    assign _2323 = g_ph_0 < _2308;
    assign _2253 = _1927[7:7];
    assign _2252 = _1927[6:6];
    assign _2251 = _1927[5:5];
    assign _2250 = _1927[4:4];
    assign _2249 = _1927[3:3];
    assign _2248 = _1927[2:2];
    assign _2247 = _1927[1:1];
    assign _443 = pins_hn;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _1927 <= _1798;
        else
            _1927 <= _443;
    end
    assign _2246 = _1927[0:0];
    always @* begin
        case (_450)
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
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2257 <= _1620;
        else
            _2257 <= _2254;
    end
    assign _2258 = _2257 == _2211;
    assign _2277 = ~ g_hoff_0;
    assign _2278 = _2277 & _2258;
    assign _2326 = _2278 ? _2325 : _2323;
    assign _2317 = _2282[17:0];
    assign _2315 = _2282[18:18];
    assign _2316 = ~ _2315;
    assign _2318 = { _2316,
                     _2317 };
    assign _2313 = _2310[17:0];
    assign _2304 = _446[15:1];
    assign _2305 = { _1620,
                     _2304 };
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2308 <= _1746;
        else
            _2308 <= _2305;
    end
    assign gnd = 1'b0;
    assign _2310 = { gnd,
                     _2308,
                     _1789 };
    assign _2311 = _2310[18:18];
    assign _2312 = ~ _2311;
    assign _2314 = { _2312,
                     _2313 };
    assign _2319 = _2314 < _2318;
    assign _6610 = _2319 | _2326;
    assign _6611 = _2302 & _6610;
    assign _6616 = _6611 ? _6615 : _6614;
    assign _6618 = _2745 ? _1620 : _6616;
    assign _444 = _6618;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_hoff_0 <= _1620;
        else
            g_hoff_0 <= _444;
    end
    assign _2260 = g_hoff_0 & _2259;
    assign _2276 = _2260 ? _2275 : _2274;
    assign _2282 = { _2276,
                     _2281,
                     vdd };
    assign _2283 = _2282[18:18];
    assign _2284 = ~ _2283;
    assign _2286 = { _2284,
                     _2285 };
    assign _2241 = _2238[17:0];
    assign _2234 = { _1628,
                     _446 };
    assign _446 = host_lane0_div_int;
    assign _2230 = _446[15:1];
    assign _2232 = { _3199,
                     _2230,
                     _3199 };
    assign _2235 = _2232 - _2234;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2238 <= _2294;
        else
            _2238 <= _2235;
    end
    assign _2239 = _2238[18:18];
    assign _2240 = ~ _2239;
    assign _2242 = { _2240,
                     _2241 };
    assign _2287 = _2242 < _2286;
    assign _2301 = _2287 & _2300;
    assign _1091 = g_mode_0 == _3120;
    assign _2227 = _2198 | _1091;
    assign _2226 = _2218 & _2222;
    assign _2228 = _2226 & _2227;
    assign _2302 = _2228 & _2301;
    assign _2320 = _2302 & _2319;
    assign _2322 = _2320 & _2321;
    assign _2348 = _2322 ? _2347 : _2346;
    assign _448 = host_lane0_code;
    assign _2222 = _448 == _1790;
    assign _2223 = ~ _2222;
    assign _2224 = _2220 | _2223;
    assign _2217 = ~ _452;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2214 <= _1620;
        else
            _2214 <= _2211;
    end
    assign _2207 = _521[7:7];
    assign _2206 = _521[6:6];
    assign _2205 = _521[5:5];
    assign _2204 = _521[4:4];
    assign _2203 = _521[3:3];
    assign _2202 = _521[2:2];
    assign _2201 = _521[1:1];
    assign _2200 = _521[0:0];
    assign _450 = host_lane0_data_pin;
    always @* begin
        case (_450)
        0:
            _2208 = _2200;
        1:
            _2208 = _2201;
        2:
            _2208 = _2202;
        3:
            _2208 = _2203;
        4:
            _2208 = _2204;
        5:
            _2208 = _2205;
        6:
            _2208 = _2206;
        default:
            _2208 = _2207;
        endcase
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2211 <= _1620;
        else
            _2211 <= _2208;
    end
    assign _2215 = _2211 ^ _2214;
    assign _2216 = _457 & _2215;
    assign _2218 = _2216 & _2217;
    assign _2225 = _2218 & _2224;
    assign _2351 = _2225 ? _2350 : _2348;
    assign _452 = host_lane0_clk_pin_en;
    assign _2372 = _452 ? _2371 : _2351;
    assign _2198 = g_mode_0 == _1790;
    assign _2199 = _2198 & _457;
    assign _2373 = _2199 & _2372;
    assign _6680 = _2373 ? _6679 : _6628;
    assign _2417 = _454 == _2764;
    assign _6682 = _2417 ? _3199 : _6680;
    assign _6451 = _454 == _3489;
    assign _6689 = _6451 ? _6688 : _6682;
    assign _2745 = _454 == _2795;
    assign _6696 = _2745 ? _6695 : _6689;
    assign _2742 = _454 == _2765;
    assign _2743 = _2742 | _491;
    assign _6698 = _2743 ? _3199 : _6696;
    assign _453 = _6698;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            g_mode_0 <= _3199;
        else
            g_mode_0 <= _453;
    end
    assign _2220 = g_mode_0 == _1789;
    assign _2594 = _2220 | _2198;
    assign _5783 = _454 == _2795;
    assign _6704 = _5783 ? _2705 : _2592;
    assign _5779 = _454 == _2765;
    assign _4431 = _1199[90:88];
    assign _4430 = _1193[90:88];
    assign _4429 = _1187[90:88];
    assign _4428 = _569[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4428;
        1:
            f_w_tx_pin = _4429;
        2:
            f_w_tx_pin = _4430;
        default:
            f_w_tx_pin = _4431;
        endcase
    end
    assign _4424 = _1199[87:87];
    assign _4423 = _1193[87:87];
    assign _4422 = _1187[87:87];
    assign _4421 = _569[87:87];
    always @* begin
        case (f_winner)
        0:
            _4425 = _4421;
        1:
            _4425 = _4422;
        2:
            _4425 = _4423;
        default:
            _4425 = _4424;
        endcase
    end
    assign _6699 = ~ _4425;
    assign _6700 = _1763 & _6699;
    assign _6702 = _6700 ? f_w_tx_pin : _1628;
    assign _454 = _6702;
    assign _5777 = _454 == _2764;
    assign _5780 = _5777 | _5779;
    assign _5781 = _5780 | _491;
    assign _6706 = _5781 ? _1620 : _6704;
    assign _455 = _6706;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2592 <= _1620;
        else
            _2592 <= _455;
    end
    assign _457 = host_lane0_dir;
    assign _2588 = ~ _457;
    assign _459 = host_pkt0_en;
    assign _2589 = _459 & _2588;
    assign _2593 = _2589 & _2592;
    assign _2595 = _2593 & _2594;
    assign _2600 = _2595 & _2599;
    assign _2605 = _2600 & _2604;
    assign f_pkt_tx_req0 = _2605 & _2484;
    assign _2609 = f_pkt_tx_req0 | _2608;
    assign f_pkt_g0 = _2587 & _2609;
    assign _6707 = f_pkt_g0 & _2608;
    assign _6709 = _6707 | _6708;
    assign _6711 = _6709 | _6710;
    assign _461 = host_spec_locs_we;
    assign f_spec_we = _461 & _511;
    assign _6713 = f_spec_we ? _1620 : _6711;
    assign _462 = _6713;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _2151 <= _1620;
        else
            _2151 <= _462;
    end
    assign _2586 = ~ _2151;
    assign _2163 = ~ f_sweeping;
    assign _464 = host_rec_we;
    assign _2162 = _464 & _511;
    assign f_store_we = _2162 & _2163;
    assign _6717 = f_pf_n + _2795;
    assign _6718 = _6715 ? _6717 : f_pf_n;
    assign _6720 = _4645 ? _1628 : _6718;
    assign _6721 = _5620 ? _1628 : _6720;
    assign _465 = _6721;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pf_n <= _1628;
        else
            f_pf_n <= _465;
    end
    assign _2157 = f_pf_n[2:2];
    assign _2158 = ~ _2157;
    assign _2153 = f_beat_r < _2765;
    assign _2159 = _674 ? _2158 : _2153;
    assign f_fetch_rd = f_in_fetch & _2159;
    assign _2161 = f_fetch_rd | f_sweeping;
    assign _2165 = _2161 | f_store_we;
    assign _2585 = ~ _2165;
    assign _2587 = _2585 & _2586;
    assign _2652 = _2587 & _2651;
    assign _2655 = _2652 & _2654;
    assign _2657 = _2655 & _2656;
    assign _2658 = _2657 & f_in_eval;
    assign _2659 = _2658 & _486;
    assign _2660 = _2659 & f_pf_on;
    assign _2663 = _2660 & _2662;
    assign _6715 = _2663 | _6714;
    assign _6723 = _4645 ? _1620 : _6715;
    assign _6724 = _5620 ? _1620 : _6723;
    assign _466 = _6724;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pf_infl <= _1620;
        else
            f_pf_infl <= _466;
    end
    assign _6728 = f_pf_infl & _6727;
    assign _6729 = _6728 ? _292 : f_shadow0;
    assign _467 = _6729;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_shadow0 <= _557;
        else
            f_shadow0 <= _467;
    end
    assign _688 = f_shadow0[63:0];
    assign _5501 = _688[26:24];
    assign _5500 = _649[26:24];
    assign _5502 = _674 ? _5501 : _5500;
    assign _5498 = _1199[93:91];
    assign _5497 = _1193[93:91];
    assign _5496 = _1187[93:91];
    assign _5495 = _569[93:91];
    always @* begin
        case (f_winner)
        0:
            _5499 = _5495;
        1:
            _5499 = _5496;
        2:
            _5499 = _5497;
        default:
            _5499 = _5498;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5502 : _5499;
    assign _6730 = f_a_rst[1:1];
    assign _6731 = f_act_en & _6730;
    assign _6747 = _6731 ? _6746 : _6744;
    assign _6749 = _2701 ? _1746 : _6747;
    assign _468 = _6749;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _602 <= _1746;
        else
            _602 <= _468;
    end
    assign _1231 = _1187[25:24];
    always @* begin
        case (_1231)
        0:
            _1232 = f_clk0;
        1:
            _1232 = _602;
        2:
            _1232 = _605;
        default:
            _1232 = _605;
        endcase
    end
    assign _1234 = _1232 == _1617;
    assign _1325 = _1234 ? _1324 : _1321;
    assign _585 = { f_in_eval,
                    f_in_eval };
    assign _586 = { _585,
                    _585 };
    assign _587 = { _586,
                    _586 };
    assign _1199 = f_rec[511:400];
    assign f_chgmask3 = _1199[23:16];
    assign _1193 = f_rec[399:288];
    assign f_chgmask2 = _1193[23:16];
    assign f_chgmask0 = _569[23:16];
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
    assign _6756 = _1763 ? _6755 : _1798;
    assign _6757 = ~ _6756;
    assign f_watch = _649[57:50];
    assign _6752 = ~ f_watch;
    assign _6753 = f_changed_all & _6752;
    assign _6758 = _6753 & _6757;
    assign _470 = host_keep_chg;
    assign _6750 = f_in_eval & _470;
    assign _6759 = _6750 ? _6758 : _1798;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6762 <= _1798;
        else
            _6762 <= _6759;
    end
    assign f_kept = _6762;
    assign _588 = f_kept & _587;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _527 <= _1798;
        else
            _527 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _527;
    assign _6764 = _509 == _1790;
    assign _6766 = _6764 ? _1798 : f_changed;
    assign _6763 = _509 == _1789;
    assign _6767 = _6763 ? f_changed_all : _6766;
    assign _6769 = _2701 ? _1798 : _6767;
    assign _472 = _6769;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_changed <= _1798;
        else
            f_changed <= _472;
    end
    assign _584 = f_changed | f_chg_now;
    assign f_changed_all = _584 | _588;
    assign _1225 = f_changed_all & f_chgmask1;
    assign _1227 = _1225 == _1798;
    assign _1228 = ~ _1227;
    assign f_chgmask1 = _1187[23:16];
    assign _1224 = f_chgmask1 == _1798;
    assign _1229 = _1224 | _1228;
    assign _1218 = _1187[7:0];
    assign _1216 = _1187[15:8];
    assign _474 = pins_in;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _521 <= _1798;
        else
            _521 <= _474;
    end
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pins_s <= _1798;
        else
            f_pins_s <= _521;
    end
    assign _1217 = f_pins_s ^ _1216;
    assign _1219 = _1217 & _1218;
    assign _1221 = _1219 == _1798;
    assign _1187 = f_rec[287:176];
    assign f_valid1 = _1187[111:111];
    assign _1222 = f_valid1 & _1221;
    assign _1230 = _1222 & _1229;
    assign _1326 = _1230 & _1325;
    assign _1336 = _1326 & _1335;
    assign _1375 = _1336 & _1374;
    assign _1376 = f_in_eval & _1375;
    assign _1380 = _1376 & _1379;
    assign f_fire1 = _1380 & _1214;
    assign _1552 = f_fire1 ? _1789 : _1550;
    assign f_winner = f_fire0 ? _3199 : _1552;
    always @* begin
        case (f_winner)
        0:
            _6779 = _4599;
        1:
            _6779 = _4603;
        2:
            _6779 = _4608;
        default:
            _6779 = _4613;
        endcase
    end
    assign _6780 = _6779 == _672;
    assign _6781 = ~ _6780;
    assign _6782 = _6781 ? _6779 : _672;
    assign _476 = host_recover_loc;
    assign _6773 = _2701 ? _476 : _6772;
    assign _477 = _6773;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _6772 <= _668;
        else
            _6772 <= _477;
    end
    assign f_policy = _649[59:58];
    assign _6776 = f_policy == _1790;
    assign _6777 = _6776 ? _6772 : _672;
    assign _6778 = f_viol_now ? _6777 : _672;
    assign _6783 = _1763 ? _6782 : _6778;
    assign _6774 = _509 == _1790;
    assign _6784 = _6774 ? _6783 : _672;
    assign _6785 = _2701 ? _174 : _6784;
    assign _478 = _6785;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _672 <= _668;
        else
            _672 <= _478;
    end
    assign _4599 = _569[110:105];
    assign _4600 = _4599 == _672;
    assign _4601 = ~ _4600;
    assign _4602 = f_valid0 & _4601;
    assign _4607 = _4602 | _4606;
    assign _4612 = _4607 | _4611;
    assign _4617 = _4612 | _4616;
    assign _4598 = f_in_eval & _486;
    assign _4618 = _4598 & _4617;
    assign _4645 = _4618 & _4644;
    assign _6787 = _4645 ? _2705 : f_pf_on;
    assign _5618 = ~ _674;
    assign _5619 = f_in_fetch & _5618;
    assign _5617 = _2701 | _686;
    assign _5620 = _5617 | _5619;
    assign _6789 = _5620 ? _1620 : _6787;
    assign _479 = _6789;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pf_on <= _1620;
        else
            f_pf_on <= _479;
    end
    assign vdd = 1'b1;
    assign _481 = clear;
    assign _483 = clock;
    assign _6790 = ~ _686;
    assign _6791 = _674 & _6790;
    assign _484 = _6791;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _660 <= _1620;
        else
            _660 <= _484;
    end
    assign _486 = host_fetch_ahead;
    assign _661 = _486 | _660;
    assign _656 = f_beat_r == _1628;
    assign _657 = f_in_fetch & _656;
    assign _662 = _657 & _661;
    assign _666 = _662 & f_pf_on;
    assign _674 = _666 & _673;
    assign _686 = _674 & _685;
    assign _2941 = f_beat_r == _2765;
    assign _2942 = f_in_fetch & _2941;
    assign f_entry_now = _2942 | _686;
    assign f_act_en = f_entry_now | _1763;
    assign _6793 = f_act_en & _6792;
    assign _6809 = _6793 ? _6808 : _6806;
    assign _6811 = _2701 ? _1746 : _6809;
    assign _487 = _6811;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_clk0 <= _1746;
        else
            f_clk0 <= _487;
    end
    assign _3170 = _649[33:32];
    always @* begin
        case (_3170)
        0:
            _3171 = f_clk0;
        1:
            _3171 = _602;
        2:
            _3171 = _605;
        default:
            _3171 = _605;
        endcase
    end
    assign _3169 = _649[49:34];
    assign _3172 = _3169 < _3171;
    assign _649 = f_rec[63:0];
    assign _3167 = _649[31:31];
    assign _3165 = ~ _1763;
    assign _3166 = f_in_eval & _3165;
    assign _3168 = _3166 & _3167;
    assign _3173 = _3168 & _3172;
    assign _3178 = _3173 & _3177;
    assign _3186 = _3178 | f_unexp_now;
    assign f_viol_now = _3186 | f_amb_now;
    assign _6817 = f_viol_now ? _6816 : f_beat_r;
    assign _6820 = _1763 ? _6819 : _6817;
    assign _6813 = _509 == _1790;
    assign _6821 = _6813 ? _6820 : f_beat_r;
    assign _6812 = _509 == _1789;
    assign _6826 = _6812 ? _6825 : _6821;
    assign _6828 = _2701 ? _1628 : _6826;
    assign _488 = _6828;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_beat_r <= _1628;
        else
            f_beat_r <= _488;
    end
    assign _617 = f_beat_r == _1628;
    assign f_in_fetch = _509 == _1789;
    assign _618 = f_in_fetch & _617;
    assign _6833 = _618 ? _1564 : _6832;
    assign _6829 = _509 == _1789;
    assign _6834 = _6829 ? _6833 : _558;
    assign _489 = _6834;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _558 <= _557;
        else
            _558 <= _489;
    end
    assign f_rec = { _558,
                     _561,
                     _564,
                     _567 };
    assign _569 = f_rec[175:64];
    assign f_valid0 = _569[111:111];
    assign _577 = f_valid0 & _576;
    assign _595 = _577 & _594;
    assign _1019 = _595 & _1018;
    assign _1125 = _1019 & _1124;
    assign _1172 = _1125 & _1171;
    assign f_in_eval = _509 == _1790;
    assign _1173 = f_in_eval & _1172;
    assign _1182 = _1173 & _1181;
    assign f_fire0 = _1182 & _1214;
    assign _1648 = f_fire0 | f_fire1;
    assign _1649 = _1648 | f_fire2;
    assign _1763 = _1649 | f_fire3;
    assign _6853 = _1763 ? _6852 : _6850;
    assign _6838 = _509 == _3120;
    assign _6840 = _6838 ? _3199 : _509;
    assign _6836 = _509 == _1790;
    assign _6854 = _6836 ? _6853 : _6840;
    assign _6835 = _509 == _1789;
    assign _6857 = _6835 ? _6856 : _6854;
    assign _491 = host_stop;
    assign _6859 = _491 ? _3199 : _6857;
    assign _6861 = _2701 ? _1789 : _6859;
    assign _492 = _6861;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            _509 <= _3199;
        else
            _509 <= _492;
    end
    assign _511 = _509 == _3199;
    assign _494 = host_verify;
    assign _4468 = _494 & _511;
    assign _4470 = _4468 & _4469;
    assign _6863 = _4470 ? _2705 : f_sweeping;
    assign _6873 = f_sweeping ? _6872 : _6863;
    assign _495 = _6873;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_sweeping <= _1620;
        else
            f_sweeping <= _495;
    end
    assign _6886 = f_sweeping ? _6885 : _6879;
    assign _496 = _6886;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_image_valid <= _1620;
        else
            f_image_valid <= _496;
    end
    assign _498 = host_start;
    assign _2692 = _498 & f_image_valid;
    assign _2698 = _2692 & _2697;
    assign _2701 = _2698 & _2700;
    assign _6921 = _2701 ? _1798 : _6919;
    assign _499 = _6921;
    always @(posedge _483 or posedge _481) begin
        if (_481)
            f_pout <= _1798;
        else
            f_pout <= _499;
    end
    assign _3038 = f_pout[7:7];
    assign _501 = host_pin_src;
    assign _3034 = _501[23:21];
    always @* begin
        case (_3034)
        0:
            _3045 = _3038;
        1:
            _3045 = f_lane0_out;
        2:
            _3045 = _3039;
        3:
            _3045 = _3040;
        4:
            _3045 = _3042;
        5:
            _3045 = f_lane1_out;
        6:
            _3045 = _3043;
        default:
            _3045 = _3044;
        endcase
    end
    assign _3109 = { _3045,
                     _3054,
                     _3063,
                     _3072,
                     _3081,
                     _3090,
                     _3099,
                     _3108 };
    assign _6923 = _3109 & _6922;
    assign tr_gap = f_tr_gap;
    assign pins_out = _6923;
    assign pins_oe = _4467;
    assign st_running = _4393;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _672;
    assign st_accepting = _4392;
    assign st_taken = _3164;
    assign st_taken_edge = _3203;
    assign st_viol = _3190;
    assign st_viol_kind = _3200;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2870;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4388;
    assign st_rx_empty = _4174;
    assign st_vlog_data = _4172;
    assign st_vlog_empty = _3616;
    assign st_cov_rdata = _3624;
    assign st_irq = _3620;
    assign st_halted_viol = _3574;
    assign st_rx_overflow = _3567;
    assign st_vlog_overflow = _3549;
    assign st_cov_overrun = _3542;
    assign st_host_err = _3502;
    assign st_host_err_cause = _3507;
    assign st_lane_active = _3446;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3441;
    assign st_tx_underrun = _3417;
    assign st_digest = _3194;
    assign st_trip = _3112;
    assign st_drops = _3033;
    assign st_lane_status = _2865;
    assign st_pkt_busy = _302;
    assign st_pkt_rdata = _2719;
    assign st_pkt_cnt = _2713;
    assign st_cnt = _1032;
    assign st_crc = _2712;
    assign st_spec_locs = _1858;
    assign st_trace_ptr = _1845;
    assign st_trace_full = _544;
    assign st_trace_wrapped = _2704;
    assign ram_rec_addr = _2688;
    assign ram_rec_re = _2664;
    assign ram_rec_we = _2583;
    assign ram_rec_wdata = _2582;
    assign ram_cov_addr = _1854;
    assign ram_cov_re = _1842;
    assign ram_cov_we = _1837;
    assign ram_cov_wdata = _1823;

endmodule
