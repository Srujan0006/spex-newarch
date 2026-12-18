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
    host_cover_en,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    ram_cov_rdata,
    host_vlog_pop,
    host_open_drain,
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
    input host_cover_en;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input [31:0] ram_cov_rdata;
    input host_vlog_pop;
    input [7:0] host_open_drain;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1756;
    wire _1753;
    wire _1754;
    wire [11:0] _1755;
    wire _1757;
    wire [11:0] _1758;
    wire [11:0] _1759;
    wire [11:0] _1745;
    wire [11:0] _1586;
    wire [11:0] _1583;
    wire [12:0] _1580;
    wire [9:0] _1577;
    wire [12:0] _1578;
    wire [12:0] _1579;
    wire [2:0] _1573;
    reg [2:0] _1553;
    wire [2:0] _1;
    reg [2:0] _1574;
    wire [12:0] _1575;
    wire [12:0] _1560;
    wire [12:0] _1559;
    wire [15:0] _1554;
    wire _1558;
    wire [12:0] _1561;
    wire [12:0] _2;
    reg [12:0] _1570;
    wire _1576;
    wire [12:0] _1581;
    wire [12:0] _1567;
    wire _1582;
    wire [11:0] _1585;
    wire _1565;
    wire [15:0] _1562;
    wire _1563;
    wire _3;
    reg _1566;
    wire [11:0] _1587;
    wire [11:0] _4;
    reg [11:0] _1746;
    wire [11:0] _1590;
    reg [1:0] _1556;
    reg [15:0] _1557;
    wire [15:0] _1588;
    wire _1589;
    wire [11:0] _1592;
    wire [11:0] _5;
    reg [11:0] _1743;
    wire _1747;
    wire _1748;
    wire [11:0] _1749;
    wire [11:0] _1740;
    wire _1750;
    wire [11:0] _1751;
    wire [7:0] _1738;
    wire _1739;
    wire [11:0] _1752;
    wire [7:0] _1736;
    wire [7:0] _1735;
    wire [1:0] _1730;
    wire [1:0] _1729;
    wire _1718;
    wire _1713;
    wire _1719;
    wire _6;
    reg _1728;
    wire [1:0] _1731;
    wire [6:0] _1725;
    wire [8:0] _1732;
    wire [7:0] _1723;
    wire [8:0] _1724;
    wire [8:0] _1733;
    wire _1734;
    wire [7:0] _1737;
    wire [31:0] _1760;
    wire [31:0] _8;
    wire [31:0] _1761;
    wire _1774;
    wire _1772;
    wire _1767;
    wire _1765;
    wire _1764;
    wire _1766;
    wire _1768;
    wire f_host_cov_we;
    wire _1776;
    wire _1775;
    wire _1777;
    wire [7:0] _12;
    reg [7:0] _1781;
    wire [7:0] _14;
    wire [7:0] _1778;
    wire [7:0] _1782;
    wire [127:0] _17;
    wire [7:0] _2507;
    wire [3:0] _2505;
    wire [3:0] _2504;
    wire _2506;
    wire [7:0] _2508;
    wire [7:0] _2502;
    wire [3:0] _2500;
    wire [3:0] _2499;
    wire _2501;
    wire [7:0] _2503;
    wire [7:0] _2497;
    wire [3:0] _2495;
    wire [3:0] _2494;
    wire _2496;
    wire [7:0] _2498;
    wire [7:0] _2492;
    wire [3:0] _2490;
    wire [3:0] _2489;
    wire _2491;
    wire [7:0] _2493;
    wire [7:0] _2487;
    wire [3:0] _2485;
    wire [3:0] _2484;
    wire _2486;
    wire [7:0] _2488;
    wire [7:0] _2482;
    wire [3:0] _2480;
    wire [3:0] _2479;
    wire _2481;
    wire [7:0] _2483;
    wire [7:0] _2477;
    wire [3:0] _2475;
    wire [3:0] _2474;
    wire _2476;
    wire [7:0] _2478;
    wire [7:0] _2472;
    wire [3:0] _2470;
    wire [3:0] _2469;
    wire _2471;
    wire [7:0] _2473;
    wire [7:0] _2467;
    wire [3:0] _2465;
    wire [3:0] _2464;
    wire _2466;
    wire [7:0] _2468;
    wire [7:0] _2462;
    wire [3:0] _2460;
    wire [3:0] _2459;
    wire _2461;
    wire [7:0] _2463;
    wire [7:0] _2457;
    wire [3:0] _2455;
    wire [3:0] _2454;
    wire _2456;
    wire [7:0] _2458;
    wire [7:0] _2452;
    wire [3:0] _2450;
    wire [3:0] _2449;
    wire _2451;
    wire [7:0] _2453;
    wire [7:0] _2447;
    wire [3:0] _2445;
    wire [3:0] _2444;
    wire _2446;
    wire [7:0] _2448;
    wire [7:0] _2442;
    wire [3:0] _2440;
    wire [3:0] _2439;
    wire _2441;
    wire [7:0] _2443;
    wire [7:0] _2437;
    wire [3:0] _2435;
    wire [3:0] _2434;
    wire _2436;
    wire [7:0] _2438;
    wire [7:0] _19;
    wire [7:0] _1800;
    wire [7:0] _20;
    reg [7:0] _1799;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2121;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2417;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2432;
    wire [7:0] _2431;
    wire [3:0] _2429;
    wire [3:0] _2428;
    wire _2430;
    wire [7:0] _2433;
    wire [127:0] _2509;
    wire [127:0] _2510;
    wire _2511;
    wire _2565;
    wire _2576;
    wire _2512;
    wire _2577;
    wire _2592;
    wire [1:0] _2611;
    wire [1:0] _2610;
    wire [1:0] _2612;
    wire [2:0] f_beat;
    wire [1:0] _2614;
    wire [7:0] _2615;
    wire [7:0] _2608;
    wire [7:0] _29;
    wire [1:0] _2601;
    wire [7:0] _2602;
    wire [7:0] _2600;
    wire [7:0] _2603;
    wire [7:0] _2604;
    wire [7:0] _2609;
    wire [7:0] _2616;
    wire [23:0] _2620;
    wire [7:0] _2647;
    wire [7:0] _35;
    reg [7:0] _2626;
    wire [2:0] _2702;
    wire [2:0] _2703;
    wire [2:0] _2672;
    wire [2:0] _2671;
    wire [2:0] _2673;
    wire [2:0] _2674;
    wire [2:0] _2704;
    wire [2:0] _2706;
    wire [2:0] _2708;
    wire [2:0] _38;
    reg [2:0] _2670;
    wire [7:0] _2771;
    wire [2:0] _2764;
    wire [2:0] _2734;
    wire [2:0] _2735;
    wire [2:0] _2765;
    wire [2:0] _2767;
    wire [2:0] _2769;
    wire [2:0] _39;
    reg [2:0] _2731;
    wire [7:0] _2770;
    wire [15:0] _2772;
    wire [7:0] _2800;
    wire [7:0] _2801;
    wire _2797;
    wire _2798;
    wire _2789;
    wire _2786;
    wire _2787;
    wire _2783;
    wire _2780;
    wire _2781;
    wire _2782;
    wire _2784;
    wire _2788;
    wire _2790;
    wire _2779;
    wire _2791;
    wire _2792;
    wire _2799;
    wire [7:0] _2802;
    wire [7:0] _2804;
    wire [7:0] _41;
    reg [7:0] _2795;
    wire [7:0] _2840;
    wire _2836;
    wire _2837;
    wire _2828;
    wire _2825;
    wire _2826;
    wire _2822;
    wire _2819;
    wire _2820;
    wire _2821;
    wire _2823;
    wire _2827;
    wire _2829;
    wire _2778;
    wire _2817;
    wire _2818;
    wire _2830;
    wire _2831;
    wire _2838;
    wire [7:0] _2841;
    wire [7:0] _2843;
    wire [7:0] _42;
    reg [7:0] _2834;
    wire [7:0] _2901;
    wire _2897;
    wire _2898;
    wire _2891;
    wire _2892;
    wire _2899;
    wire [7:0] _2902;
    wire [7:0] _2904;
    wire [7:0] _43;
    reg [7:0] _2895;
    wire [7:0] _2916;
    wire _2912;
    wire _2913;
    wire _2914;
    wire [7:0] _2917;
    wire [7:0] _2919;
    wire [7:0] _44;
    reg [7:0] _2910;
    wire [7:0] _2932;
    wire _2928;
    wire _2929;
    wire _2930;
    wire [7:0] _2933;
    wire _46;
    wire [7:0] _2935;
    wire [7:0] _47;
    reg [7:0] _2926;
    wire [39:0] _2936;
    wire _3054;
    wire _3055;
    wire _3052;
    wire _3056;
    reg [7:0] _3046;
    wire [7:0] _3037;
    wire [7:0] _3038;
    wire [7:0] _3039;
    reg [7:0] _3042;
    wire [7:0] _3029;
    wire [7:0] _49;
    wire [7:0] _3030;
    reg [7:0] _3033;
    wire [7:0] _3043;
    wire [7:0] _3047;
    wire _3049;
    wire _3050;
    wire _3026;
    wire _3027;
    wire [1:0] _3023;
    wire _3024;
    wire _3028;
    wire _3020;
    wire [5:0] _3018;
    wire _3019;
    wire _3021;
    wire _3017;
    wire _3022;
    wire [3:0] f_trip_now;
    wire [3:0] _3058;
    wire [3:0] _3060;
    wire [3:0] _50;
    reg [3:0] _3015;
    wire [31:0] _3106;
    wire [31:0] _3282;
    wire _3280;
    wire [31:0] _3283;
    wire _3272;
    wire [31:0] _3275;
    wire _3264;
    wire [31:0] _3267;
    wire _3256;
    wire [31:0] _3259;
    wire _3248;
    wire [31:0] _3251;
    wire _3240;
    wire [31:0] _3243;
    wire _3232;
    wire [31:0] _3235;
    wire _3224;
    wire [31:0] _3227;
    wire _3216;
    wire [31:0] _3219;
    wire _3208;
    wire [31:0] _3211;
    wire _3200;
    wire [31:0] _3203;
    wire _3192;
    wire [31:0] _3195;
    wire _3184;
    wire [31:0] _3187;
    wire _3176;
    wire [31:0] _3179;
    wire _3168;
    wire [31:0] _3171;
    wire _3160;
    wire [31:0] _3163;
    wire _3152;
    wire [31:0] _3155;
    wire _3144;
    wire [31:0] _3147;
    wire _3136;
    wire [31:0] _3139;
    wire _3128;
    wire [31:0] _3131;
    wire [7:0] _3120;
    wire [5:0] _3119;
    wire [1:0] _3117;
    wire [1:0] _3118;
    wire [19:0] _3121;
    wire [31:0] _3123;
    wire [31:0] _3124;
    wire [30:0] _3125;
    wire [31:0] _3127;
    wire [31:0] _3132;
    wire [30:0] _3133;
    wire [31:0] _3135;
    wire [31:0] _3140;
    wire [30:0] _3141;
    wire [31:0] _3143;
    wire [31:0] _3148;
    wire [30:0] _3149;
    wire [31:0] _3151;
    wire [31:0] _3156;
    wire [30:0] _3157;
    wire [31:0] _3159;
    wire [31:0] _3164;
    wire [30:0] _3165;
    wire [31:0] _3167;
    wire [31:0] _3172;
    wire [30:0] _3173;
    wire [31:0] _3175;
    wire [31:0] _3180;
    wire [30:0] _3181;
    wire [31:0] _3183;
    wire [31:0] _3188;
    wire [30:0] _3189;
    wire [31:0] _3191;
    wire [31:0] _3196;
    wire [30:0] _3197;
    wire [31:0] _3199;
    wire [31:0] _3204;
    wire [30:0] _3205;
    wire [31:0] _3207;
    wire [31:0] _3212;
    wire [30:0] _3213;
    wire [31:0] _3215;
    wire [31:0] _3220;
    wire [30:0] _3221;
    wire [31:0] _3223;
    wire [31:0] _3228;
    wire [30:0] _3229;
    wire [31:0] _3231;
    wire [31:0] _3236;
    wire [30:0] _3237;
    wire [31:0] _3239;
    wire [31:0] _3244;
    wire [30:0] _3245;
    wire [31:0] _3247;
    wire [31:0] _3252;
    wire [30:0] _3253;
    wire [31:0] _3255;
    wire [31:0] _3260;
    wire [30:0] _3261;
    wire [31:0] _3263;
    wire [31:0] _3268;
    wire [30:0] _3269;
    wire [31:0] _3271;
    wire [31:0] _3276;
    wire [30:0] _3277;
    wire [31:0] _3279;
    wire [31:0] _3284;
    wire _3104;
    wire [31:0] _3285;
    reg _3073;
    wire _3074;
    wire [31:0] _3287;
    wire [31:0] _52;
    reg [31:0] _3107;
    wire _3331;
    wire _3320;
    wire _3325;
    wire _3309;
    wire _3314;
    wire _3326;
    wire _3302;
    wire _3303;
    wire _3327;
    wire _3332;
    wire _3334;
    wire _54;
    reg _3330;
    wire _3335;
    wire _3351;
    wire _3356;
    wire _3358;
    wire _56;
    reg _3354;
    wire [1:0] _3359;
    wire [2:0] _3415;
    wire [2:0] _3417;
    wire [2:0] _61;
    reg [2:0] _3414;
    wire _3410;
    wire [2:0] _3400;
    wire [2:0] _3396;
    wire [2:0] _3397;
    wire [2:0] _3401;
    wire [2:0] _3392;
    wire [2:0] _3391;
    wire [2:0] _3393;
    wire [2:0] _3390;
    wire [2:0] _3394;
    wire [2:0] _3402;
    wire _3385;
    wire _3381;
    wire _3382;
    wire _3383;
    wire _3384;
    wire _3386;
    wire _3387;
    wire _3376;
    wire _3377;
    wire _3378;
    wire _3373;
    wire _3374;
    wire [1:0] _64;
    wire _3371;
    wire _3372;
    wire _3375;
    wire _3379;
    wire _65;
    reg _1722;
    wire _3367;
    wire _3366;
    wire _3368;
    wire _3364;
    wire _67;
    wire _69;
    wire _3363;
    wire _3365;
    wire _3369;
    wire _3361;
    wire _3360;
    wire _3362;
    wire _3370;
    wire _3380;
    wire _3388;
    wire [2:0] _3403;
    wire _3405;
    wire _3406;
    wire _3411;
    wire _3419;
    wire _71;
    wire _3421;
    wire _72;
    reg _3409;
    wire [7:0] _74;
    reg [7:0] _1717;
    wire [7:0] _1714;
    wire _2921;
    wire _2922;
    wire _3422;
    wire _3423;
    wire _75;
    reg _1712;
    wire _77;
    wire _1709;
    wire _2920;
    wire _2923;
    wire _3428;
    wire _3430;
    wire _78;
    reg _3426;
    wire _2907;
    wire _3435;
    wire _3437;
    wire _80;
    reg _3433;
    wire _3438;
    wire f_pkt_drop1;
    wire _82;
    wire _3440;
    wire f_pkt_drop0;
    wire _83;
    wire _3447;
    wire _3445;
    wire _2889;
    wire _2882;
    wire _2890;
    wire _2815;
    wire _2811;
    wire _2816;
    wire _3442;
    wire _84;
    wire _3443;
    wire _3444;
    wire _3446;
    wire _3448;
    wire _3453;
    wire _3455;
    wire _85;
    reg _3451;
    wire _3460;
    wire _3459;
    wire _3461;
    wire _3462;
    wire _3467;
    wire _89;
    wire _3469;
    wire _3471;
    wire _90;
    reg _3465;
    wire _3477;
    wire _3479;
    wire _3475;
    wire _3481;
    wire _3482;
    wire _3483;
    wire _3473;
    wire _3484;
    wire _3486;
    wire _91;
    reg _3458;
    wire _3501;
    wire [4:0] _93;
    wire [5:0] _3494;
    wire _3495;
    wire _3496;
    wire _95;
    wire _3497;
    wire [4:0] _3489;
    wire [4:0] _3487;
    wire [4:0] _97;
    wire _3488;
    wire [4:0] _3490;
    wire [5:0] _3491;
    wire _3492;
    wire _3493;
    wire _3498;
    wire _3502;
    wire _3503;
    wire _3504;
    wire [31:0] _100;
    wire _3505;
    wire _3506;
    wire [31:0] _3508;
    wire _4053;
    wire _4054;
    wire [47:0] _4051;
    reg [47:0] _4055;
    wire _4047;
    wire _4048;
    reg [47:0] _4049;
    wire _4041;
    wire _4042;
    reg [47:0] _4043;
    wire _4035;
    wire _4036;
    reg [47:0] _4037;
    wire _4029;
    wire _4030;
    reg [47:0] _4031;
    wire _4023;
    wire _4024;
    reg [47:0] _4025;
    wire _4017;
    wire _4018;
    reg [47:0] _4019;
    wire [2:0] _3515;
    wire [2:0] _3516;
    wire [2:0] _103;
    reg [2:0] _3513;
    wire _4011;
    wire _4012;
    wire [2:0] _3984;
    wire [28:0] _3524;
    wire [28:0] _3526;
    wire [28:0] _3527;
    wire [2:0] _3520;
    wire _3522;
    wire [28:0] _3528;
    wire [28:0] _104;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3981;
    wire [2:0] _3546;
    wire _3542;
    wire _3543;
    wire _3540;
    wire _3544;
    wire [2:0] _3547;
    wire _3537;
    wire _3538;
    wire _3535;
    wire _3534;
    wire _3536;
    wire _3539;
    wire [2:0] _3549;
    wire _3530;
    wire [2:0] _3550;
    wire [2:0] _105;
    reg [2:0] _3533;
    wire _3972;
    wire [2:0] _3974;
    wire [2:0] _3567;
    wire _3563;
    wire _3564;
    wire _3561;
    wire _3565;
    wire [2:0] _3568;
    wire _3558;
    wire _3559;
    wire _3556;
    wire _3555;
    wire _3557;
    wire _3560;
    wire [2:0] _3570;
    wire _3551;
    wire [2:0] _3571;
    wire [2:0] _106;
    reg [2:0] _3554;
    wire _3969;
    wire [2:0] _3971;
    wire [2:0] _3975;
    wire [2:0] _3588;
    wire _3584;
    wire _3585;
    wire _3582;
    wire _3586;
    wire [2:0] _3589;
    wire _3579;
    wire _3580;
    wire _3577;
    wire _3576;
    wire _3578;
    wire _3581;
    wire [2:0] _3591;
    wire _3572;
    wire [2:0] _3592;
    wire [2:0] _107;
    reg [2:0] _3575;
    wire _3965;
    wire [2:0] _3967;
    wire [2:0] _3609;
    wire _3605;
    wire _3606;
    wire _3603;
    wire _3607;
    wire [2:0] _3610;
    wire _3600;
    wire _3601;
    wire _3598;
    wire _3597;
    wire _3599;
    wire _3602;
    wire [2:0] _3612;
    wire _3593;
    wire [2:0] _3613;
    wire [2:0] _108;
    reg [2:0] _3596;
    wire _3962;
    wire [2:0] _3964;
    wire [2:0] _3968;
    wire [2:0] _3976;
    wire [2:0] _3630;
    wire _3626;
    wire _3627;
    wire _3624;
    wire _3628;
    wire [2:0] _3631;
    wire _3621;
    wire _3622;
    wire _3619;
    wire _3618;
    wire _3620;
    wire _3623;
    wire [2:0] _3633;
    wire _3614;
    wire [2:0] _3634;
    wire [2:0] _109;
    reg [2:0] _3617;
    wire _3957;
    wire [2:0] _3959;
    wire [2:0] _3651;
    wire _3647;
    wire _3648;
    wire _3645;
    wire _3649;
    wire [2:0] _3652;
    wire _3642;
    wire _3643;
    wire _3640;
    wire _3639;
    wire _3641;
    wire _3644;
    wire [2:0] _3654;
    wire _3635;
    wire [2:0] _3655;
    wire [2:0] _110;
    reg [2:0] _3638;
    wire _3954;
    wire [2:0] _3956;
    wire [2:0] _3960;
    wire [2:0] _3672;
    wire _3668;
    wire _3669;
    wire _3666;
    wire _3670;
    wire [2:0] _3673;
    wire _3663;
    wire _3664;
    wire _3661;
    wire _3660;
    wire _3662;
    wire _3665;
    wire [2:0] _3675;
    wire _3656;
    wire [2:0] _3676;
    wire [2:0] _111;
    reg [2:0] _3659;
    wire _3950;
    wire [2:0] _3952;
    wire [2:0] _3693;
    wire _3689;
    wire _3690;
    wire _3687;
    wire _3691;
    wire [2:0] _3694;
    wire _3684;
    wire _3685;
    wire _3682;
    wire _3681;
    wire _3683;
    wire _3686;
    wire [2:0] _3696;
    wire _3677;
    wire [2:0] _3697;
    wire [2:0] _112;
    reg [2:0] _3680;
    wire _3947;
    wire [2:0] _3949;
    wire [2:0] _3953;
    wire [2:0] _3961;
    wire [2:0] _3977;
    wire _3942;
    wire _3941;
    wire _3943;
    wire _3939;
    wire _3938;
    wire _3940;
    wire _3944;
    wire _3935;
    wire _3934;
    wire _3936;
    wire _3932;
    wire _3931;
    wire _3933;
    wire _3937;
    wire _3945;
    wire [2:0] _3978;
    wire [2:0] _3715;
    wire _3711;
    wire _3712;
    wire _3709;
    wire _3713;
    wire [2:0] _3716;
    wire _3706;
    wire _3707;
    wire _3705;
    wire _3708;
    wire [2:0] _3718;
    wire _3699;
    wire [2:0] _3704;
    wire _3698;
    wire [2:0] _3719;
    wire [2:0] _113;
    reg [2:0] _3702;
    wire _3920;
    wire _3919;
    wire _3921;
    wire [2:0] _3923;
    wire [2:0] _3737;
    wire _3733;
    wire _3734;
    wire _3731;
    wire _3735;
    wire [2:0] _3738;
    wire _3728;
    wire _3729;
    wire _3727;
    wire _3730;
    wire [2:0] _3740;
    wire _3721;
    wire [2:0] _3726;
    wire _3720;
    wire [2:0] _3741;
    wire [2:0] _114;
    reg [2:0] _3724;
    wire _3915;
    wire _3914;
    wire _3916;
    wire [2:0] _3918;
    wire _3924;
    wire [2:0] _3925;
    wire [2:0] _3759;
    wire _3755;
    wire _3756;
    wire _3753;
    wire _3757;
    wire [2:0] _3760;
    wire _3750;
    wire _3751;
    wire _3749;
    wire _3752;
    wire [2:0] _3762;
    wire _3743;
    wire [2:0] _3748;
    wire _3742;
    wire [2:0] _3763;
    wire [2:0] _115;
    reg [2:0] _3746;
    wire _3908;
    wire _3907;
    wire _3909;
    wire [2:0] _3911;
    wire [2:0] _3781;
    wire _3777;
    wire _3778;
    wire _3775;
    wire _3779;
    wire [2:0] _3782;
    wire _3772;
    wire _3773;
    wire _3771;
    wire _3774;
    wire [2:0] _3784;
    wire _3765;
    wire [2:0] _3770;
    wire _3764;
    wire [2:0] _3785;
    wire [2:0] _116;
    reg [2:0] _3768;
    wire _3903;
    wire _3902;
    wire _3904;
    wire [2:0] _3906;
    wire _3912;
    wire [2:0] _3913;
    wire _3926;
    wire [2:0] _3927;
    wire [2:0] _3803;
    wire _3799;
    wire _3800;
    wire _3797;
    wire _3801;
    wire [2:0] _3804;
    wire _3794;
    wire _3795;
    wire _3793;
    wire _3796;
    wire [2:0] _3806;
    wire _3787;
    wire [2:0] _3792;
    wire _3786;
    wire [2:0] _3807;
    wire [2:0] _117;
    reg [2:0] _3790;
    wire _3894;
    wire _3893;
    wire _3895;
    wire [2:0] _3897;
    wire [2:0] _3825;
    wire _3821;
    wire _3822;
    wire _3819;
    wire _3823;
    wire [2:0] _3826;
    wire _3816;
    wire _3817;
    wire _3815;
    wire _3818;
    wire [2:0] _3828;
    wire _3809;
    wire [2:0] _3814;
    wire _3808;
    wire [2:0] _3829;
    wire [2:0] _118;
    reg [2:0] _3812;
    wire _3889;
    wire _3888;
    wire _3890;
    wire [2:0] _3892;
    wire _3898;
    wire [2:0] _3899;
    wire [2:0] _3847;
    wire _3843;
    wire _3844;
    wire _3841;
    wire _3845;
    wire [2:0] _3848;
    wire _3838;
    wire _3839;
    wire _3837;
    wire _3840;
    wire [2:0] _3850;
    wire _3831;
    wire [2:0] _3836;
    wire _3830;
    wire [2:0] _3851;
    wire [2:0] _119;
    reg [2:0] _3834;
    wire _3882;
    wire _3881;
    wire _3883;
    wire [2:0] _3885;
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
    wire [2:0] _120;
    reg [2:0] _3856;
    wire _3877;
    wire _3876;
    wire _3878;
    wire [2:0] _3880;
    wire _3886;
    wire [2:0] _3887;
    wire _3900;
    wire [2:0] _3901;
    wire _3928;
    wire [2:0] _3929;
    wire [2:0] _3930;
    wire [2:0] _3979;
    wire [2:0] _3874;
    wire _3980;
    wire [28:0] _3983;
    wire [31:0] _3985;
    wire [47:0] _3986;
    reg [47:0] _3989;
    wire [47:0] _121;
    reg [47:0] _4013;
    wire [2:0] _4006;
    wire [3:0] _3996;
    wire [3:0] _3994;
    wire [3:0] _3997;
    wire _2906;
    wire _3509;
    wire _3510;
    wire _3992;
    wire [3:0] _3998;
    reg [3:0] _4001;
    wire [3:0] _122;
    wire _3500;
    wire _3990;
    wire _124;
    wire _3991;
    wire [2:0] _4007;
    wire [2:0] _125;
    reg [2:0] _4004;
    reg [47:0] _4056;
    wire [4:0] _4268;
    wire _4269;
    wire _4270;
    reg [7:0] _4271;
    wire [4:0] _4262;
    wire _4263;
    wire _4264;
    reg [7:0] _4265;
    wire [4:0] _4256;
    wire _4257;
    wire _4258;
    reg [7:0] _4259;
    wire [4:0] _4250;
    wire _4251;
    wire _4252;
    reg [7:0] _4253;
    wire [4:0] _4244;
    wire _4245;
    wire _4246;
    reg [7:0] _4247;
    wire [4:0] _4238;
    wire _4239;
    wire _4240;
    reg [7:0] _4241;
    wire [4:0] _4232;
    wire _4233;
    wire _4234;
    reg [7:0] _4235;
    wire [4:0] _4226;
    wire _4227;
    wire _4228;
    reg [7:0] _4229;
    wire [4:0] _4220;
    wire _4221;
    wire _4222;
    reg [7:0] _4223;
    wire [4:0] _4214;
    wire _4215;
    wire _4216;
    reg [7:0] _4217;
    wire [4:0] _4208;
    wire _4209;
    wire _4210;
    reg [7:0] _4211;
    wire [4:0] _4202;
    wire _4203;
    wire _4204;
    reg [7:0] _4205;
    wire [4:0] _4196;
    wire _4197;
    wire _4198;
    reg [7:0] _4199;
    wire [4:0] _4190;
    wire _4191;
    wire _4192;
    reg [7:0] _4193;
    wire [4:0] _4184;
    wire _4185;
    wire _4186;
    reg [7:0] _4187;
    wire [4:0] _4178;
    wire _4179;
    wire _4180;
    reg [7:0] _4181;
    wire [4:0] _4172;
    wire _4173;
    wire _4174;
    reg [7:0] _4175;
    wire [4:0] _4166;
    wire _4167;
    wire _4168;
    reg [7:0] _4169;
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
    wire _4089;
    wire _4090;
    reg [7:0] _4091;
    wire [4:0] _4069;
    wire [4:0] _4070;
    wire [4:0] _4064;
    wire [4:0] _4065;
    wire [4:0] _4071;
    reg [4:0] _4074;
    wire [4:0] _128;
    wire _4083;
    wire _4084;
    reg [7:0] _4085;
    wire [4:0] _4078;
    wire [4:0] _4079;
    wire [4:0] _129;
    reg [4:0] _4068;
    reg [7:0] _4272;
    wire [31:0] _4273;
    wire [31:0] _4274;
    wire [31:0] _133;
    reg [31:0] ts_reg;
    wire [1:0] _3112;
    wire [1:0] _3108;
    wire [1:0] _3110;
    reg [1:0] _3113;
    reg _3103;
    reg [1:0] _3116;
    reg _3077;
    wire _4275;
    wire _4276;
    wire _4277;
    wire [7:0] _4349;
    wire [7:0] _4350;
    wire [7:0] _4299;
    wire [7:0] _4298;
    wire [7:0] _4300;
    wire [7:0] _4296;
    wire [7:0] _4295;
    wire [7:0] _4294;
    wire [7:0] _4293;
    reg [7:0] _4297;
    wire [7:0] _4301;
    wire [7:0] _4302;
    wire [7:0] _4291;
    wire [7:0] _4292;
    wire [7:0] _4303;
    wire [7:0] _4343;
    wire [7:0] _4344;
    wire [7:0] _4346;
    wire [7:0] _4348;
    wire [7:0] _143;
    reg [7:0] f_poe;
    wire [7:0] _4351;
    wire [7:0] _146;
    wire [7:0] _6806;
    wire _3010;
    wire _3009;
    wire _3007;
    wire _3008;
    wire _3006;
    wire _3005;
    wire _3004;
    wire [2:0] _3003;
    reg _3011;
    wire _3001;
    wire _3000;
    wire _2998;
    wire _2999;
    wire _2997;
    wire _2996;
    wire _2995;
    wire [2:0] _2994;
    reg _3002;
    wire _2992;
    wire _2991;
    wire _2989;
    wire _2990;
    wire _2988;
    wire _2987;
    wire _2986;
    wire [2:0] _2985;
    reg _2993;
    wire _2983;
    wire _2982;
    wire _2980;
    wire _2981;
    wire _2979;
    wire _2978;
    wire _2977;
    wire [2:0] _2976;
    reg _2984;
    wire _2974;
    wire _2973;
    wire _2971;
    wire _2972;
    wire _2970;
    wire _2969;
    wire _2968;
    wire [2:0] _2967;
    reg _2975;
    wire _2965;
    wire _2964;
    wire _2962;
    wire _2963;
    wire _2961;
    wire _2960;
    wire _2959;
    wire [2:0] _2958;
    reg _2966;
    wire _2956;
    wire _2955;
    wire _2953;
    wire _2954;
    wire _2952;
    wire _2951;
    wire _2950;
    wire [2:0] _2949;
    reg _2957;
    wire _2947;
    wire _2946;
    wire _2944;
    wire _2945;
    wire _2943;
    wire _2942;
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
    wire [3:0] _4338;
    wire [7:0] _4340;
    wire [5:0] _4334;
    wire [7:0] _4336;
    wire [6:0] _4330;
    wire [7:0] _4332;
    wire [7:0] _4327;
    wire [7:0] _4326;
    reg [7:0] _4329;
    wire _4319;
    wire [7:0] _4333;
    wire _4318;
    wire [7:0] _4337;
    wire _4317;
    wire [7:0] _4341;
    wire _4304;
    wire f_a_tx_en;
    wire [7:0] _4342;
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
    wire [7:0] _4288;
    wire [7:0] _4287;
    wire [7:0] _4289;
    wire [7:0] _4285;
    wire [7:0] _4284;
    wire [7:0] _4283;
    wire [7:0] _4282;
    reg [7:0] _4286;
    wire [7:0] f_a_mask;
    wire [7:0] _6771;
    wire [7:0] _6772;
    wire [7:0] _6783;
    wire [7:0] _6785;
    wire [7:0] _6802;
    wire _4279;
    wire f_drive;
    wire _4281;
    wire [7:0] _6803;
    wire [6:0] _3067;
    wire _3068;
    wire [6:0] _3065;
    wire _3066;
    wire _3069;
    wire [31:0] _148;
    wire [31:0] _6764;
    wire [31:0] _4463;
    wire [30:0] _4461;
    wire [31:0] _4462;
    wire [31:0] _4464;
    wire [30:0] _4458;
    wire [31:0] _4459;
    wire [30:0] _4451;
    wire [31:0] _4452;
    wire [31:0] _4454;
    wire [30:0] _4448;
    wire [31:0] _4449;
    wire [30:0] _4441;
    wire [31:0] _4442;
    wire [31:0] _4444;
    wire [30:0] _4438;
    wire [31:0] _4439;
    wire [30:0] _4431;
    wire [31:0] _4432;
    wire [31:0] _4434;
    wire [30:0] _4428;
    wire [31:0] _4429;
    wire [30:0] _4421;
    wire [31:0] _4422;
    wire [31:0] _4424;
    wire [30:0] _4418;
    wire [31:0] _4419;
    wire [30:0] _4411;
    wire [31:0] _4412;
    wire [31:0] _4414;
    wire [30:0] _4408;
    wire [31:0] _4409;
    wire [30:0] _4401;
    wire [31:0] _4402;
    wire [31:0] _4404;
    wire [30:0] _4398;
    wire [31:0] _4399;
    wire [30:0] _4391;
    wire [31:0] _4392;
    wire [31:0] _4394;
    wire [30:0] _4388;
    wire [31:0] _4389;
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
    wire [7:0] _4371;
    wire [7:0] _4370;
    wire [7:0] _4369;
    wire [7:0] _4368;
    wire [7:0] _4367;
    wire [3:0] _4364;
    wire [3:0] _4366;
    reg [7:0] _4383;
    wire [23:0] _4363;
    wire [31:0] _4384;
    wire _4361;
    wire _4362;
    wire [31:0] _4466;
    wire [31:0] _4359;
    wire [31:0] _4467;
    wire [31:0] _149;
    reg [31:0] _4357;
    wire [31:0] _4385;
    wire _4386;
    wire [31:0] _4395;
    wire _4396;
    wire [31:0] _4405;
    wire _4406;
    wire [31:0] _4415;
    wire _4416;
    wire [31:0] _4425;
    wire _4426;
    wire [31:0] _4435;
    wire _4436;
    wire [31:0] _4445;
    wire _4446;
    wire [31:0] _4455;
    wire _4456;
    wire [31:0] _4465;
    wire [31:0] _6765;
    wire f_sw_match;
    wire _6767;
    wire _6769;
    wire _6758;
    wire _6759;
    wire _6761;
    wire _6763;
    wire [12:0] _4470;
    wire [12:0] _4471;
    wire [12:0] _4469;
    wire [12:0] _4472;
    wire [12:0] _150;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6754;
    wire _152;
    wire _6748;
    wire _6749;
    wire _6750;
    wire _6751;
    wire _6756;
    wire _4353;
    wire [1:0] _6740;
    wire [1:0] _6736;
    wire _6727;
    wire [1:0] _6729;
    wire _6726;
    wire [1:0] _6731;
    wire _6725;
    wire [1:0] _6733;
    wire [1:0] _6734;
    wire [7:0] _1703;
    wire _1705;
    wire _1696;
    wire [15:0] _1691;
    wire _1692;
    wire _1693;
    wire _1690;
    wire _1694;
    wire _1697;
    wire [3:0] _1687;
    wire _1689;
    wire _1698;
    wire _1685;
    wire _1681;
    wire _1682;
    wire _1679;
    wire _1683;
    wire _1686;
    wire _1677;
    wire [15:0] _1672;
    wire _1673;
    wire _1670;
    wire _1674;
    wire _1668;
    wire _1675;
    wire _1678;
    wire [1:0] _1667;
    reg _1699;
    wire _1666;
    wire _1700;
    wire [15:0] _1651;
    wire _1653;
    wire [16:0] _1646;
    wire [15:0] _1641;
    wire [15:0] _1639;
    wire [15:0] _1638;
    wire _1636;
    wire _1637;
    wire [15:0] _1640;
    wire [15:0] _1642;
    wire [16:0] _1643;
    wire [16:0] _1644;
    reg [16:0] _1647;
    wire _1648;
    wire _1649;
    wire [15:0] _1631;
    wire _1633;
    wire [13:0] _1623;
    wire [16:0] _1624;
    wire [15:0] _1620;
    wire [15:0] _1618;
    wire [15:0] _1617;
    wire _1615;
    wire _1616;
    wire [15:0] _1619;
    wire [15:0] _1621;
    wire [16:0] _1622;
    wire [16:0] _1625;
    reg [16:0] _1628;
    wire [16:0] _1613;
    wire _1629;
    wire _1630;
    wire _1634;
    wire _1650;
    wire [1:0] _1555;
    reg [15:0] _1610;
    wire _1612;
    wire _1654;
    wire [7:0] _1604;
    wire _1606;
    wire _1607;
    wire _1603;
    wire _1608;
    wire [7:0] _1597;
    wire [7:0] _1595;
    wire [7:0] _1596;
    wire [7:0] _1598;
    wire _1600;
    wire _1601;
    wire _1609;
    wire _1655;
    wire _1665;
    wire _1701;
    wire _1702;
    wire _1706;
    wire f_fire3;
    wire [7:0] _1124;
    wire _1126;
    wire _1112;
    wire _1108;
    wire _1109;
    wire _1106;
    wire _1110;
    wire _1113;
    wire [3:0] _1103;
    wire _1105;
    wire _1114;
    wire _1098;
    wire _1094;
    wire _1095;
    wire _1092;
    wire _1096;
    wire _1099;
    wire _1090;
    wire [15:0] _1085;
    wire _1086;
    wire _1080;
    wire _1087;
    wire _1078;
    wire _1088;
    wire _1091;
    wire [1:0] _1077;
    reg _1115;
    wire _1076;
    wire _1116;
    wire [15:0] _960;
    wire _962;
    wire [15:0] _950;
    wire [15:0] _948;
    wire [15:0] _947;
    wire _945;
    wire _946;
    wire [15:0] _949;
    wire [15:0] _951;
    wire [16:0] _952;
    wire [16:0] _953;
    reg [16:0] _956;
    wire _957;
    wire _958;
    wire [15:0] _940;
    wire _942;
    wire [16:0] _933;
    wire [15:0] _573;
    wire [15:0] _568;
    wire [15:0] _567;
    wire _565;
    wire _566;
    wire [15:0] _569;
    wire [15:0] _574;
    wire [16:0] _575;
    wire [16:0] _934;
    reg [16:0] _937;
    wire [16:0] _555;
    wire _938;
    wire _939;
    wire _943;
    wire _959;
    wire [1:0] _541;
    reg [15:0] _551;
    wire _553;
    wire _963;
    wire [7:0] _535;
    wire _537;
    wire _538;
    wire _521;
    wire _539;
    wire [7:0] _514;
    wire [7:0] _512;
    wire [7:0] _513;
    wire [7:0] _515;
    wire _517;
    wire [127:0] _492;
    wire _6715;
    wire [127:0] _6716;
    wire [2:0] _6707;
    wire [2:0] _6709;
    wire [2:0] _6703;
    wire _6698;
    wire [2:0] _6700;
    wire [7:0] _3094;
    wire _3096;
    wire _3097;
    wire _3092;
    wire _3093;
    wire f_unexp_now;
    wire _4476;
    wire _4477;
    wire _4479;
    wire _4480;
    wire _4475;
    wire _4473;
    wire _4481;
    wire _153;
    reg _3089;
    wire _3090;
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
    wire _625;
    wire _629;
    wire _623;
    wire _630;
    wire _618;
    wire [5:0] _613;
    wire [5:0] _4530;
    wire [5:0] _154;
    reg [5:0] f_pf_loc;
    wire [5:0] _4522;
    wire [5:0] _4521;
    wire [5:0] _4523;
    wire _4519;
    wire _4518;
    wire _4520;
    wire [5:0] _4524;
    wire [5:0] _4515;
    wire [5:0] _4514;
    wire [5:0] _4516;
    wire _4512;
    wire _4511;
    wire _4513;
    wire [5:0] _4517;
    wire _1659;
    wire _1658;
    wire _1660;
    wire _1661;
    wire _1662;
    wire [3:0] _1656;
    reg _1663;
    wire _1664;
    wire _4509;
    wire _4507;
    wire _4505;
    wire _968;
    wire _967;
    wire _969;
    wire _973;
    wire _974;
    wire [3:0] _965;
    reg _1068;
    wire _1069;
    wire _4504;
    wire _4506;
    wire _4508;
    wire _4510;
    wire [5:0] _4525;
    wire _4526;
    wire _4527;
    wire _4503;
    wire _4528;
    wire _4498;
    wire _4499;
    wire _4500;
    wire _4493;
    wire _4494;
    wire _4495;
    wire _4488;
    wire _4489;
    wire _4490;
    wire [5:0] _156;
    wire [5:0] _4497;
    wire [5:0] _4492;
    wire [5:0] _4487;
    wire [7:0] _1488;
    wire _1490;
    wire _1481;
    wire _1477;
    wire _1478;
    wire _1475;
    wire _1479;
    wire _1482;
    wire [3:0] _1472;
    wire _1474;
    wire _1483;
    wire _1470;
    wire _1466;
    wire _1467;
    wire _1464;
    wire _1468;
    wire _1471;
    wire _1462;
    wire [15:0] _1457;
    wire _1458;
    wire _1452;
    wire _1459;
    wire _1450;
    wire _1460;
    wire _1463;
    wire [1:0] _1449;
    reg _1484;
    wire _1448;
    wire _1485;
    wire _1441;
    wire _1440;
    wire _1442;
    wire _1443;
    wire _1444;
    wire [3:0] _1438;
    reg _1445;
    wire _1446;
    wire [15:0] _1433;
    wire _1435;
    wire [15:0] _1423;
    wire [15:0] _1421;
    wire [15:0] _1420;
    wire _1418;
    wire _1419;
    wire [15:0] _1422;
    wire [15:0] _1424;
    wire [16:0] _1425;
    wire [16:0] _1426;
    reg [16:0] _1429;
    wire _1430;
    wire _1431;
    wire [15:0] _1413;
    wire _1415;
    wire [16:0] _1406;
    wire [15:0] _1356;
    wire [15:0] _1351;
    wire [15:0] _1350;
    wire _1348;
    wire _1349;
    wire [15:0] _1352;
    wire [15:0] _1357;
    wire [16:0] _1358;
    wire [16:0] _1407;
    reg [16:0] _1410;
    wire [16:0] _1346;
    wire _1411;
    wire _1412;
    wire _1416;
    wire _1432;
    wire [1:0] _1342;
    reg [15:0] _1343;
    wire _1345;
    wire _1436;
    wire [7:0] _1336;
    wire _1338;
    wire _1339;
    wire _1335;
    wire _1340;
    wire [7:0] _1329;
    wire [7:0] _1327;
    wire [7:0] _1328;
    wire [7:0] _1330;
    wire _1332;
    wire _1333;
    wire _1341;
    wire _1437;
    wire _1447;
    wire _1486;
    wire _1487;
    wire _1491;
    wire f_fire2;
    wire [1:0] _1495;
    wire _1158;
    wire f_valid3;
    wire [7:0] _1148;
    wire f_valid2;
    wire [7:0] _1142;
    wire [7:0] _1136;
    wire [7:0] _1130;
    wire [7:0] _1131;
    wire [7:0] _1137;
    wire [7:0] _1143;
    wire [7:0] f_relevant;
    wire [7:0] _1150;
    wire _1152;
    wire _1153;
    wire f_amb_now;
    wire _1155;
    wire _1159;
    wire [7:0] _1122;
    wire [7:0] _4535;
    wire [7:0] _4536;
    wire _4532;
    wire [7:0] _4534;
    wire _4531;
    wire [7:0] _4537;
    wire [7:0] _4539;
    wire [7:0] _157;
    reg [7:0] _1121;
    wire [7:0] f_multi_eff;
    wire [7:0] _1322;
    wire _1324;
    wire _1315;
    wire _1311;
    wire _1312;
    wire _1309;
    wire _1313;
    wire _1316;
    wire [15:0] _1100;
    wire _4544;
    wire _4543;
    wire _4545;
    wire _4542;
    wire _4546;
    wire _4541;
    wire _4547;
    wire [14:0] _4540;
    wire [15:0] _4548;
    wire [15:0] _158;
    reg [15:0] _1102;
    wire [3:0] _1306;
    wire _1308;
    wire _1317;
    wire _1304;
    wire _1300;
    wire _1301;
    wire _1298;
    wire _1302;
    wire _1305;
    wire _1296;
    wire [15:0] _1291;
    wire _1292;
    wire _1286;
    wire _1293;
    wire _1284;
    wire _1294;
    wire _1297;
    wire [1:0] _1283;
    reg _1318;
    wire [1:0] _160;
    wire [1:0] _4549;
    wire [1:0] _161;
    reg [1:0] _1073;
    wire _1075;
    wire _1282;
    wire _1319;
    wire _4553;
    wire _4551;
    wire _4554;
    wire _4556;
    wire _4558;
    wire _162;
    reg _1067;
    wire [7:0] _5056;
    wire _5057;
    wire [7:0] _5022;
    wire [7:0] _5023;
    wire [15:0] _5024;
    wire [15:0] _5018;
    wire [14:0] _5016;
    wire [15:0] _5017;
    wire [15:0] _5019;
    wire [14:0] _5013;
    wire [15:0] _5014;
    wire [14:0] _5006;
    wire [15:0] _5007;
    wire [15:0] _5009;
    wire [14:0] _5003;
    wire [15:0] _5004;
    wire [14:0] _4996;
    wire [15:0] _4997;
    wire [15:0] _4999;
    wire [14:0] _4993;
    wire [15:0] _4994;
    wire [14:0] _4986;
    wire [15:0] _4987;
    wire [15:0] _4989;
    wire [14:0] _4983;
    wire [15:0] _4984;
    wire [14:0] _4976;
    wire [15:0] _4977;
    wire [15:0] _4979;
    wire [14:0] _4973;
    wire [15:0] _4974;
    wire [14:0] _4966;
    wire [15:0] _4967;
    wire [15:0] _4969;
    wire [14:0] _4963;
    wire [15:0] _4964;
    wire [14:0] _4956;
    wire [15:0] _4957;
    wire [15:0] _4959;
    wire [14:0] _4953;
    wire [15:0] _4954;
    wire [14:0] _4946;
    wire [15:0] _4947;
    wire [15:0] _4949;
    wire [14:0] _4943;
    wire [15:0] _4944;
    wire [15:0] _4939;
    wire [15:0] _4940;
    wire _4941;
    wire [15:0] _4950;
    wire _4951;
    wire [15:0] _4960;
    wire _4961;
    wire [15:0] _4970;
    wire _4971;
    wire [15:0] _4980;
    wire _4981;
    wire [15:0] _4990;
    wire _4991;
    wire [15:0] _5000;
    wire _5001;
    wire [15:0] _5010;
    wire _5011;
    wire [15:0] _5020;
    wire [7:0] _4934;
    wire [6:0] _4931;
    wire [7:0] _4933;
    wire [7:0] _4935;
    wire [6:0] _4928;
    wire [7:0] _4930;
    wire [6:0] _4921;
    wire [7:0] _4923;
    wire [7:0] _4925;
    wire [6:0] _4918;
    wire [7:0] _4920;
    wire [6:0] _4911;
    wire [7:0] _4913;
    wire [7:0] _4915;
    wire [6:0] _4908;
    wire [7:0] _4910;
    wire [6:0] _4901;
    wire [7:0] _4903;
    wire [7:0] _4905;
    wire [6:0] _4898;
    wire [7:0] _4900;
    wire [6:0] _4891;
    wire [7:0] _4893;
    wire [7:0] _4895;
    wire [6:0] _4888;
    wire [7:0] _4890;
    wire [6:0] _4881;
    wire [7:0] _4883;
    wire [7:0] _4885;
    wire [6:0] _4878;
    wire [7:0] _4880;
    wire [6:0] _4871;
    wire [7:0] _4873;
    wire [7:0] _4875;
    wire [6:0] _4868;
    wire [7:0] _4870;
    wire [6:0] _4861;
    wire [7:0] _4863;
    wire [7:0] _4865;
    wire [6:0] _4858;
    wire [7:0] _4860;
    reg [7:0] _4854;
    wire _4580;
    wire [7:0] _4855;
    wire [7:0] _4579;
    wire [7:0] _4856;
    wire _4857;
    wire [7:0] _4866;
    wire _4867;
    wire [7:0] _4876;
    wire _4877;
    wire [7:0] _4886;
    wire _4887;
    wire [7:0] _4896;
    wire _4897;
    wire [7:0] _4906;
    wire _4907;
    wire [7:0] _4916;
    wire _4917;
    wire [7:0] _4926;
    wire _4927;
    wire [7:0] _4936;
    wire [15:0] _4937;
    wire _4573;
    wire [15:0] _4576;
    wire _5028;
    wire [15:0] _5030;
    wire [15:0] _5026;
    wire [15:0] _5031;
    wire [15:0] _163;
    reg [15:0] _2619;
    wire _5047;
    wire _5043;
    wire _5041;
    wire _5042;
    wire _5044;
    wire _5039;
    wire _5045;
    wire _5049;
    wire _5051;
    wire _164;
    reg _4571;
    wire [15:0] _4577;
    reg [15:0] _5025;
    wire _5055;
    wire _5053;
    wire _5058;
    wire _4564;
    reg _4567;
    wire _4563;
    wire _4568;
    wire _5059;
    wire [1:0] _4559;
    wire _4561;
    wire _4562;
    wire _5061;
    wire _165;
    reg _1063;
    wire [15:0] _5068;
    wire [15:0] _5069;
    wire _5071;
    wire _5062;
    wire _5072;
    wire _5074;
    wire _5075;
    wire _5076;
    wire _5077;
    wire _5079;
    wire _5081;
    wire _166;
    reg _1060;
    wire [2:0] _168;
    wire [1:0] _1054;
    wire _1056;
    wire _1057;
    wire _1064;
    wire [15:0] _170;
    wire [15:0] _172;
    wire [15:0] _5119;
    wire [15:0] _5120;
    wire [15:0] _5121;
    wire _5123;
    wire _5094;
    wire _5095;
    wire _5097;
    wire _5098;
    wire _5099;
    wire _5100;
    wire _5102;
    wire _173;
    reg g_crc_bad;
    wire _5096;
    wire _5113;
    wire [5:0] _5111;
    wire _5112;
    wire _5114;
    wire _5115;
    wire _5116;
    wire _5117;
    wire _5118;
    wire _5106;
    wire _5104;
    wire _5103;
    wire _5105;
    wire _5107;
    wire _174;
    reg g_resid_chk;
    wire _5124;
    wire _5126;
    wire _5128;
    wire _175;
    reg _1053;
    wire _5132;
    wire _5130;
    wire _5133;
    wire _5135;
    wire _5137;
    wire _176;
    reg _1045;
    wire [15:0] _5144;
    wire [15:0] _5145;
    wire _5147;
    wire _5138;
    wire _5148;
    wire _5150;
    wire _5151;
    wire _5152;
    wire _5153;
    wire _5155;
    wire _5157;
    wire _177;
    reg _1042;
    wire [15:0] _179;
    wire [15:0] _181;
    wire [15:0] _5195;
    wire [15:0] _5196;
    wire [15:0] _5197;
    wire _5199;
    wire _5170;
    wire _5171;
    wire _5173;
    wire _5174;
    wire _5175;
    wire _5176;
    wire _5178;
    wire _182;
    reg g_crc_bad_0;
    wire _5172;
    wire _5189;
    wire _5188;
    wire _5190;
    wire _5191;
    wire _5192;
    wire _5193;
    wire _5194;
    wire _5182;
    wire _5180;
    wire _5179;
    wire _5181;
    wire _5183;
    wire _183;
    reg g_resid_chk_0;
    wire _5200;
    wire _5202;
    wire _5204;
    wire _184;
    reg _1039;
    wire [6:0] _186;
    wire [6:0] _1030;
    wire _1031;
    wire _1026;
    wire _1024;
    wire _1022;
    wire _1020;
    wire _1018;
    wire _1016;
    wire _1014;
    wire _5219;
    wire _5217;
    wire _5220;
    wire _5221;
    wire [7:0] _5268;
    wire [7:0] _5270;
    wire [7:0] _187;
    reg [7:0] _1012;
    wire _1013;
    wire _1015;
    wire _1017;
    wire _1019;
    wire _1021;
    wire _1023;
    wire _1025;
    wire _1027;
    wire _5211;
    wire _5210;
    wire _5212;
    wire _5207;
    wire _5206;
    wire _5208;
    wire _5213;
    wire _5214;
    wire _5215;
    wire _5272;
    wire _188;
    reg _1009;
    wire _1028;
    wire _1005;
    wire _1003;
    wire _1001;
    wire _999;
    wire _997;
    wire _995;
    wire _993;
    wire _992;
    wire _994;
    wire _996;
    wire _998;
    wire _1000;
    wire _1002;
    wire _1004;
    wire _1006;
    wire _190;
    wire f_flag6;
    wire [5:0] _5310;
    wire [5:0] _5308;
    wire [5:0] _5311;
    wire [5:0] _5304;
    wire [5:0] _5305;
    wire _5300;
    wire _5294;
    wire _5295;
    wire _5283;
    wire _5282;
    wire _5284;
    wire _5277;
    wire _5278;
    wire _5285;
    wire _5274;
    wire _5273;
    wire _5275;
    wire _5276;
    wire _5287;
    wire _191;
    reg _5281;
    wire _5296;
    wire _5293;
    wire _5297;
    wire _5290;
    wire _5291;
    wire _5034;
    wire _5032;
    wire _5033;
    wire _5035;
    reg _5038;
    wire _5288;
    wire _5289;
    wire _5292;
    wire _5298;
    wire _192;
    wire _5301;
    wire _5299;
    wire _5302;
    wire [5:0] _5313;
    reg [5:0] _5316;
    wire [5:0] f_rx_rc;
    wire _4058;
    wire _4075;
    wire _195;
    wire _4076;
    wire _4061;
    wire _4059;
    wire _5323;
    wire _5319;
    wire _5317;
    wire _5318;
    wire _5320;
    wire _5324;
    wire f_rx_push;
    wire _4060;
    wire _4062;
    wire _5306;
    wire [5:0] _5312;
    wire [5:0] _5325;
    reg [5:0] _5328;
    wire [5:0] f_rx_used;
    wire _991;
    wire _987;
    wire [6:0] _5348;
    wire [7:0] _5349;
    wire [3:0] _5344;
    wire [7:0] _5345;
    wire [5:0] _5341;
    wire [7:0] _5342;
    wire [6:0] _5338;
    wire [7:0] _5339;
    wire [1:0] _4323;
    wire _4321;
    wire [1:0] _4324;
    reg [7:0] _5347;
    wire [7:0] _5350;
    wire _5336;
    wire _5335;
    wire _5334;
    wire _5333;
    wire _5332;
    wire _5331;
    wire _5330;
    wire _5329;
    wire [7:0] _5337;
    wire [7:0] _4851;
    reg [7:0] _5351;
    wire [7:0] _5352;
    wire [7:0] _198;
    reg [7:0] f_tx_sr;
    wire _983;
    wire [7:0] _200;
    wire [7:0] _5365;
    wire [7:0] _202;
    wire _204;
    wire [7:0] _5366;
    wire [7:0] _5363;
    wire [1:0] _5359;
    wire [1:0] _5358;
    wire [1:0] _5360;
    wire [1:0] _5356;
    wire [1:0] _5355;
    wire [1:0] _5354;
    wire [1:0] _5353;
    reg [1:0] _5357;
    wire [1:0] _5361;
    reg [7:0] _5367;
    wire [7:0] _5368;
    wire [7:0] _205;
    reg [7:0] _977;
    wire _979;
    wire f_tx_head_mark;
    wire _5375;
    wire _5377;
    wire _5372;
    wire _5370;
    wire _5373;
    wire _5374;
    wire _5378;
    wire _206;
    reg f_tx_last;
    wire _1275;
    wire _1274;
    wire _1276;
    wire _1277;
    wire _1278;
    wire [3:0] _1272;
    reg _1279;
    wire _1280;
    wire [15:0] _1267;
    wire _1269;
    wire [15:0] _1257;
    wire [15:0] _1255;
    wire [15:0] _1254;
    wire _1252;
    wire _1253;
    wire [15:0] _1256;
    wire [15:0] _1258;
    wire [16:0] _1259;
    wire [16:0] _1260;
    reg [16:0] _1263;
    wire _1264;
    wire _1265;
    wire [15:0] _1247;
    wire _1249;
    wire [16:0] _1240;
    wire [15:0] _1190;
    wire [15:0] _1185;
    wire [15:0] _1184;
    wire _1182;
    wire _1183;
    wire [15:0] _1186;
    wire [15:0] _1191;
    wire [16:0] _1192;
    wire [16:0] _1241;
    reg [16:0] _1244;
    wire [16:0] _1180;
    wire _1245;
    wire _1246;
    wire _1250;
    wire _1266;
    wire [15:0] _5410;
    wire _5403;
    wire [15:0] _5404;
    wire [15:0] _5400;
    wire _5396;
    wire _5397;
    wire _5398;
    wire [15:0] _5401;
    wire _5393;
    wire _5394;
    wire [15:0] _5405;
    wire _5388;
    wire _5389;
    wire [15:0] _5411;
    wire [15:0] _5413;
    wire [15:0] _207;
    reg [15:0] _550;
    wire _1541;
    wire [2:0] _1543;
    wire _1538;
    wire [2:0] _1540;
    wire _1544;
    wire [2:0] _1545;
    wire _1533;
    wire [2:0] _1535;
    wire _1530;
    wire [2:0] _1532;
    wire _1536;
    wire [2:0] _1537;
    wire _1546;
    wire [2:0] _1547;
    wire _1523;
    wire [2:0] _1525;
    wire _1520;
    wire [2:0] _1522;
    wire _1526;
    wire [2:0] _1527;
    wire _1515;
    wire [2:0] _1517;
    wire [1:0] _5414;
    wire _5416;
    wire _5417;
    wire [127:0] _5418;
    wire [127:0] _208;
    reg [127:0] f_shadow3;
    wire [127:0] _1509;
    wire [7:0] _1510;
    wire [7:0] _1504;
    wire [7:0] _1503;
    wire _1501;
    wire _1502;
    wire [7:0] _1505;
    wire [7:0] _1511;
    wire _1512;
    wire [2:0] _1514;
    wire _1518;
    wire [2:0] _1519;
    wire _1528;
    wire [2:0] _1529;
    wire _1548;
    wire [2:0] _1549;
    reg [2:0] f_adjage3;
    wire _1397;
    wire [2:0] _1399;
    wire _1394;
    wire [2:0] _1396;
    wire _1400;
    wire [2:0] _1401;
    wire _1389;
    wire [2:0] _1391;
    wire _1386;
    wire [2:0] _1388;
    wire _1392;
    wire [2:0] _1393;
    wire _1402;
    wire [2:0] _1403;
    wire _1379;
    wire [2:0] _1381;
    wire _1376;
    wire [2:0] _1378;
    wire _1382;
    wire [2:0] _1383;
    wire _1371;
    wire [2:0] _1373;
    wire [7:0] _1366;
    wire [7:0] _1364;
    wire [1:0] _5419;
    wire _5421;
    wire _5422;
    wire [127:0] _5423;
    wire [127:0] _209;
    reg [127:0] f_shadow2;
    wire _5426;
    wire [127:0] _5427;
    wire [127:0] _5428;
    wire _5424;
    wire [127:0] _5429;
    wire [127:0] _210;
    reg [127:0] _496;
    wire [7:0] _1363;
    wire _1361;
    wire _1362;
    wire [7:0] _1365;
    wire [7:0] _1367;
    wire _1368;
    wire [2:0] _1370;
    wire _1374;
    wire [2:0] _1375;
    wire _1384;
    wire [2:0] _1385;
    wire _1404;
    wire [2:0] _1405;
    reg [2:0] f_adjage2;
    wire _1231;
    wire [2:0] _1233;
    wire _1228;
    wire [2:0] _1230;
    wire _1234;
    wire [2:0] _1235;
    wire _1223;
    wire [2:0] _1225;
    wire _1220;
    wire [2:0] _1222;
    wire _1226;
    wire [2:0] _1227;
    wire _1236;
    wire [2:0] _1237;
    wire _1213;
    wire [2:0] _1215;
    wire _1210;
    wire [2:0] _1212;
    wire _1216;
    wire [2:0] _1217;
    wire _1205;
    wire [2:0] _1207;
    wire [7:0] _1200;
    wire [7:0] _1198;
    wire [1:0] _5430;
    wire _5432;
    wire _5433;
    wire [127:0] _5434;
    wire [127:0] _211;
    reg [127:0] f_shadow1;
    wire _5437;
    wire [127:0] _5438;
    wire [127:0] _5439;
    wire _5435;
    wire [127:0] _5440;
    wire [127:0] _212;
    reg [127:0] _499;
    wire [7:0] _1197;
    wire _1195;
    wire _1196;
    wire [7:0] _1199;
    wire [7:0] _1201;
    wire _1202;
    wire [2:0] _1204;
    wire _1208;
    wire [2:0] _1209;
    wire _1218;
    wire [2:0] _1219;
    wire _1238;
    wire [2:0] _1239;
    reg [2:0] f_adjage1;
    wire _922;
    wire [2:0] _923;
    wire [2:0] _919;
    wire [2:0] _916;
    wire _5442;
    wire [2:0] _5444;
    wire _5441;
    wire [2:0] _5445;
    wire [2:0] _213;
    reg [2:0] f_tage0;
    wire _911;
    wire _912;
    wire _906;
    wire _913;
    wire _914;
    wire [2:0] _917;
    wire _903;
    wire _904;
    wire _902;
    wire _905;
    wire [2:0] _920;
    wire _899;
    wire _898;
    wire _900;
    wire _901;
    wire [2:0] _924;
    wire _895;
    wire _896;
    wire [2:0] _925;
    wire _893;
    wire [2:0] _926;
    wire _888;
    wire [2:0] _889;
    wire [2:0] _885;
    wire [2:0] _882;
    wire _5447;
    wire [2:0] _5449;
    wire _5446;
    wire [2:0] _5450;
    wire [2:0] _214;
    reg [2:0] f_tage1;
    wire _877;
    wire _878;
    wire _872;
    wire _879;
    wire _880;
    wire [2:0] _883;
    wire _869;
    wire _870;
    wire _868;
    wire _871;
    wire [2:0] _886;
    wire _865;
    wire _864;
    wire _866;
    wire _867;
    wire [2:0] _890;
    wire _861;
    wire _862;
    wire [2:0] _891;
    wire _859;
    wire [2:0] _892;
    wire _927;
    wire [2:0] _928;
    wire _852;
    wire [2:0] _853;
    wire [2:0] _849;
    wire [2:0] _846;
    wire _5452;
    wire [2:0] _5454;
    wire _5451;
    wire [2:0] _5455;
    wire [2:0] _215;
    reg [2:0] f_tage2;
    wire _841;
    wire _842;
    wire _836;
    wire _843;
    wire _844;
    wire [2:0] _847;
    wire _833;
    wire _834;
    wire _832;
    wire _835;
    wire [2:0] _850;
    wire _829;
    wire _828;
    wire _830;
    wire _831;
    wire [2:0] _854;
    wire _825;
    wire _826;
    wire [2:0] _855;
    wire _823;
    wire [2:0] _856;
    wire _818;
    wire [2:0] _819;
    wire [2:0] _815;
    wire [2:0] _812;
    wire _5457;
    wire [2:0] _5459;
    wire _5456;
    wire [2:0] _5460;
    wire [2:0] _216;
    reg [2:0] f_tage3;
    wire _807;
    wire _808;
    wire _802;
    wire _809;
    wire _810;
    wire [2:0] _813;
    wire _799;
    wire _800;
    wire _798;
    wire _801;
    wire [2:0] _816;
    wire _795;
    wire _794;
    wire _796;
    wire _797;
    wire [2:0] _820;
    wire _791;
    wire _792;
    wire [2:0] _821;
    wire _789;
    wire [2:0] _822;
    wire _857;
    wire [2:0] _858;
    wire _929;
    wire [2:0] _930;
    wire _780;
    wire [2:0] _781;
    wire [2:0] _777;
    wire [2:0] _774;
    wire _5462;
    wire [2:0] _5464;
    wire _5461;
    wire [2:0] _5465;
    wire [2:0] _217;
    reg [2:0] f_tage4;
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
    wire [2:0] _782;
    wire _753;
    wire _754;
    wire [2:0] _783;
    wire _751;
    wire [2:0] _784;
    wire _746;
    wire [2:0] _747;
    wire [2:0] _743;
    wire [2:0] _740;
    wire _5467;
    wire [2:0] _5469;
    wire _5466;
    wire [2:0] _5470;
    wire [2:0] _218;
    reg [2:0] f_tage5;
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
    wire [2:0] _748;
    wire _719;
    wire _720;
    wire [2:0] _749;
    wire _717;
    wire [2:0] _750;
    wire _785;
    wire [2:0] _786;
    wire _710;
    wire [2:0] _711;
    wire [2:0] _707;
    wire [2:0] _704;
    wire _5472;
    wire [2:0] _5474;
    wire _5471;
    wire [2:0] _5475;
    wire [2:0] _219;
    reg [2:0] f_tage6;
    wire _699;
    wire _700;
    wire _694;
    wire _701;
    wire _702;
    wire [2:0] _705;
    wire _691;
    wire _692;
    wire _690;
    wire _693;
    wire [2:0] _708;
    wire _687;
    wire _686;
    wire _688;
    wire _689;
    wire [2:0] _712;
    wire _683;
    wire _684;
    wire [2:0] _713;
    wire _681;
    wire [2:0] _714;
    wire _676;
    wire [2:0] _677;
    wire [2:0] _673;
    wire [2:0] _670;
    wire _5477;
    wire [2:0] _5479;
    wire _5476;
    wire [2:0] _5480;
    wire [2:0] _220;
    reg [2:0] f_tage7;
    wire _653;
    wire _654;
    wire _648;
    wire _655;
    wire _668;
    wire [2:0] _671;
    wire _645;
    wire _646;
    wire _644;
    wire _647;
    wire [2:0] _674;
    wire _641;
    wire _640;
    wire _642;
    wire _643;
    wire [2:0] _678;
    wire _587;
    wire _588;
    wire [2:0] _679;
    wire [7:0] _583;
    wire [7:0] _581;
    wire [63:0] _5487;
    wire [63:0] _5486;
    wire [63:0] _5488;
    wire [63:0] _5485;
    wire [127:0] _5489;
    wire _5483;
    wire [127:0] _5484;
    wire [127:0] _5490;
    wire _5481;
    wire [127:0] _5491;
    wire [127:0] _221;
    reg [127:0] _502;
    wire [7:0] _580;
    wire _578;
    wire _579;
    wire [7:0] _582;
    wire [7:0] _584;
    wire _585;
    wire [2:0] _680;
    wire _715;
    wire [2:0] _716;
    wire _787;
    wire [2:0] _788;
    wire _931;
    wire [2:0] _932;
    reg [2:0] f_adjage0;
    reg [2:0] _5407;
    wire [2:0] _5409;
    wire [15:0] _6630;
    wire _6626;
    wire [15:0] _6627;
    wire [15:0] _6623;
    wire _6619;
    wire _6620;
    wire [8:0] _665;
    wire _666;
    wire [5:0] _663;
    wire [5:0] _662;
    wire _664;
    wire [8:0] _657;
    wire [8:0] _5492;
    wire [8:0] _5493;
    wire [8:0] _5495;
    wire [8:0] _222;
    reg [8:0] _658;
    wire [2:0] _659;
    wire _661;
    reg f_tick;
    wire _6621;
    wire [15:0] _6624;
    wire [2:0] _5497;
    wire [2:0] _5498;
    wire [2:0] _5500;
    wire [2:0] _223;
    reg [2:0] f_ent_rst;
    wire _6616;
    wire [1:0] _634;
    wire _636;
    wire _637;
    wire _632;
    wire _638;
    wire [1:0] _595;
    wire _597;
    wire _598;
    wire _592;
    wire _225;
    wire _590;
    wire _593;
    wire _599;
    wire f_pre_fix;
    wire _6617;
    wire [15:0] _6628;
    wire [2:0] _5506;
    wire [2:0] _5507;
    wire [2:0] _5509;
    wire [2:0] _5510;
    wire [2:0] _226;
    reg [2:0] f_pf_got;
    wire [1:0] _6609;
    wire _6611;
    wire _6598;
    wire _2589;
    wire _2590;
    wire _2584;
    wire _2581;
    wire _2582;
    wire _2578;
    wire _2579;
    wire _6594;
    wire _6592;
    wire _2532;
    wire _2527;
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
    wire _5541;
    wire _5542;
    wire _227;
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
    wire _228;
    reg f_lane0_out;
    wire _2665;
    wire _2666;
    wire _2659;
    wire _2660;
    wire _2656;
    wire _230;
    wire _2653;
    wire _2654;
    wire _2655;
    wire _2657;
    wire _2661;
    wire _2662;
    wire _2667;
    wire [1:0] _6512;
    wire _2278;
    wire _2275;
    wire [13:0] _2266;
    wire [15:0] _2267;
    wire [14:0] _2263;
    wire [15:0] _2264;
    wire [15:0] _2268;
    wire [14:0] _2260;
    wire [15:0] _2261;
    wire _2258;
    wire [15:0] _2269;
    reg [15:0] _2272;
    wire _2273;
    wire _2257;
    wire _2274;
    wire _2249;
    wire [17:0] _2226;
    wire [18:0] _2222;
    wire [18:0] _2220;
    reg [18:0] _2223;
    wire _2224;
    wire _2225;
    wire [18:0] _2227;
    wire [17:0] _2218;
    wire _2216;
    wire _2217;
    wire [18:0] _2219;
    wire _2228;
    wire [17:0] _2213;
    wire _2208;
    wire _2207;
    wire _2209;
    wire [16:0] _2203;
    wire _2196;
    wire [1:0] _2197;
    wire [3:0] _2198;
    wire [7:0] _2199;
    wire [15:0] _2200;
    wire [16:0] _2201;
    wire [16:0] _2194;
    wire [16:0] _2202;
    wire _2187;
    wire _6499;
    wire _6496;
    wire _6497;
    wire _6498;
    wire _2252;
    wire _2253;
    wire [15:0] _2193;
    wire [15:0] _6482;
    wire [15:0] _6483;
    wire [15:0] _6484;
    wire [15:0] _6486;
    wire [15:0] _6488;
    wire _5598;
    wire [16:0] _5590;
    reg [16:0] _5593;
    wire [16:0] _5585;
    wire [16:0] _5584;
    wire [16:0] _5586;
    reg [16:0] _5589;
    wire [7:0] _232;
    wire [8:0] _5602;
    wire [7:0] _5604;
    wire [7:0] _5605;
    wire [7:0] _5606;
    wire [7:0] _5608;
    wire [7:0] _233;
    reg [7:0] _5575;
    wire [8:0] _5601;
    wire [8:0] _5603;
    wire _5609;
    wire _5610;
    wire _5611;
    wire _5613;
    wire _234;
    reg g_extra;
    wire [16:0] _5594;
    wire [16:0] _5580;
    wire _5595;
    wire _5578;
    wire _5577;
    wire _5579;
    wire _5596;
    wire _5599;
    wire _5576;
    wire _5600;
    wire [15:0] _6490;
    wire _5571;
    wire _6479;
    wire _6472;
    wire _3337;
    wire _3307;
    wire [2:0] _236;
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
    wire [7:0] _5629;
    wire [7:0] _5630;
    wire [7:0] _237;
    reg [7:0] g_lim;
    wire [15:0] _2322;
    wire [15:0] _239;
    wire [14:0] _5142;
    wire [15:0] _5143;
    wire [15:0] _5631;
    wire [15:0] _5632;
    wire [15:0] _5633;
    wire [15:0] _5635;
    wire [15:0] _240;
    reg [15:0] g_sr;
    wire [3:0] _5621;
    wire [3:0] _242;
    wire _5622;
    wire [3:0] _5623;
    wire [7:0] _5625;
    wire [7:0] _5619;
    wire [7:0] _5626;
    wire [15:0] _5627;
    wire _5628;
    wire _5656;
    wire [5:0] _5642;
    wire _5643;
    wire [9:0] _5638;
    wire _5640;
    wire _5636;
    wire _244;
    wire _5637;
    wire _5641;
    wire _5644;
    wire _5646;
    wire _5647;
    wire _5648;
    wire _5649;
    wire _5650;
    wire _5652;
    wire _5654;
    wire _245;
    reg g_len_cap;
    wire _5657;
    wire _5659;
    wire _246;
    reg g_len_known;
    wire [15:0] _2323;
    wire [15:0] _6423;
    wire [15:0] _6424;
    wire [15:0] _6425;
    wire _6398;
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
    wire _5668;
    wire _5670;
    wire _5672;
    wire _247;
    reg _2531;
    wire [7:0] _5676;
    wire [7:0] _248;
    reg [7:0] _5675;
    wire [7:0] _249;
    wire _5514;
    wire _5515;
    wire [7:0] _5516;
    wire _250;
    wire _3312;
    wire [5:0] _6299;
    wire [5:0] _6297;
    wire [5:0] _6300;
    wire _2777;
    wire _4653;
    wire _4650;
    wire _252;
    wire _4651;
    wire _6293;
    wire _2808;
    wire _2809;
    wire _2065;
    wire [2:0] _2059;
    wire _2054;
    wire g_tx_bit;
    wire _2055;
    wire _2056;
    wire _2057;
    wire [2:0] _2060;
    wire _2062;
    wire _2063;
    wire _2028;
    wire _2064;
    wire _2066;
    reg _2069;
    wire _2021;
    wire [5:0] _2012;
    wire _2013;
    wire _2014;
    wire [9:0] _2008;
    wire _2010;
    wire _2011;
    wire _2015;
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
    wire _5707;
    wire _5708;
    wire _253;
    reg _5679;
    wire _5720;
    wire _5718;
    wire _5719;
    reg _5721;
    wire _5722;
    wire _5723;
    wire _5715;
    wire _5712;
    wire _5709;
    wire _5710;
    wire _5713;
    wire _5714;
    wire _5716;
    wire _5724;
    wire _5726;
    wire _5728;
    wire _5730;
    wire _5732;
    wire _254;
    reg f_lane1_out;
    wire _2726;
    wire _2727;
    wire _1960;
    wire _1957;
    wire [13:0] _1948;
    wire [15:0] _1949;
    wire [14:0] _1945;
    wire [15:0] _1946;
    wire [15:0] _1950;
    wire [14:0] _1942;
    wire [15:0] _1943;
    wire _1940;
    wire [15:0] _1951;
    reg [15:0] _1954;
    wire _1955;
    wire _1939;
    wire _1956;
    wire _1931;
    wire [17:0] _1908;
    wire [18:0] _1902;
    reg [18:0] _1905;
    wire _1906;
    wire _1907;
    wire [18:0] _1909;
    wire [17:0] _1900;
    wire _1898;
    wire _1899;
    wire [18:0] _1901;
    wire _1910;
    wire [17:0] _1895;
    wire _1890;
    wire _1889;
    wire _1891;
    wire [16:0] _1885;
    wire _1878;
    wire [1:0] _1879;
    wire [3:0] _1880;
    wire [7:0] _1881;
    wire [15:0] _1882;
    wire [16:0] _1883;
    wire [16:0] _1876;
    wire [16:0] _1884;
    wire _1869;
    wire _6206;
    wire _6203;
    wire _6204;
    wire _6205;
    wire _1934;
    wire _1935;
    wire [15:0] _1875;
    wire [15:0] _6189;
    wire [15:0] _6190;
    wire [15:0] _6191;
    wire [15:0] _6193;
    wire [15:0] _6195;
    wire _5764;
    wire [16:0] _5756;
    reg [16:0] _5759;
    wire [16:0] _5750;
    wire [16:0] _5752;
    reg [16:0] _5755;
    wire [7:0] _256;
    wire [8:0] _5768;
    wire [7:0] _5770;
    wire [7:0] _5771;
    wire [7:0] _5772;
    wire [7:0] _5774;
    wire [7:0] _257;
    reg [7:0] _5741;
    wire [8:0] _5767;
    wire [8:0] _5769;
    wire _5775;
    wire _5776;
    wire _5777;
    wire _5779;
    wire _258;
    reg g_extra_0;
    wire [16:0] _5760;
    wire [16:0] _5746;
    wire _5761;
    wire _5744;
    wire _5743;
    wire _5745;
    wire _5762;
    wire _5765;
    wire _5742;
    wire _5766;
    wire [15:0] _6197;
    wire _5737;
    wire _6186;
    wire _6179;
    wire _3344;
    wire _3318;
    wire [2:0] _260;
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
    wire [7:0] _5795;
    wire [7:0] _5796;
    wire [7:0] _261;
    reg [7:0] g_lim_0;
    wire [15:0] _2004;
    wire [15:0] _263;
    wire [14:0] _5066;
    wire [15:0] _5067;
    wire [15:0] _5797;
    wire [15:0] _5798;
    wire [15:0] _5799;
    wire [15:0] _5801;
    wire [15:0] _264;
    reg [15:0] g_sr_0;
    wire [3:0] _5787;
    wire [3:0] _266;
    wire _5788;
    wire [3:0] _5789;
    wire [7:0] _5791;
    wire [5:0] _268;
    wire [7:0] _5785;
    wire [7:0] _5792;
    wire [15:0] _5793;
    wire _5794;
    wire _5822;
    wire [5:0] _5808;
    wire _5809;
    wire [9:0] _5804;
    wire _5806;
    wire _5802;
    wire _270;
    wire _5803;
    wire _5807;
    wire _5810;
    wire _5812;
    wire _5813;
    wire _5814;
    wire _5815;
    wire _5816;
    wire _5818;
    wire _5820;
    wire _271;
    reg g_len_cap_0;
    wire _5823;
    wire _5825;
    wire _272;
    reg g_len_known_0;
    wire [15:0] _2005;
    wire [15:0] _6130;
    wire [15:0] _6131;
    wire [15:0] _6132;
    wire _6105;
    wire _5703;
    wire _5702;
    wire _5701;
    wire _5700;
    wire _5699;
    wire _5698;
    wire _5697;
    wire _5693;
    wire _5692;
    wire _5691;
    wire _5690;
    wire _5689;
    wire _5688;
    wire _5687;
    wire [7:0] _2645;
    wire [7:0] _2644;
    wire [7:0] _2643;
    wire [7:0] _2642;
    wire [7:0] _2641;
    wire [7:0] _2640;
    wire [7:0] _2639;
    wire [7:0] _2638;
    wire [7:0] _2637;
    wire [7:0] _2636;
    wire [7:0] _2635;
    wire [7:0] _2634;
    wire [7:0] _2633;
    wire [7:0] _2632;
    wire [7:0] _2631;
    wire [127:0] _274;
    wire [7:0] _2630;
    reg [11:0] _2427;
    wire [11:0] _2596;
    wire [11:0] _5826;
    wire [11:0] _5827;
    wire [11:0] _275;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2597;
    wire [11:0] _2593;
    wire [11:0] _5828;
    wire [11:0] _5829;
    wire [11:0] _276;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2594;
    wire _1795;
    wire [11:0] _278;
    wire [12:0] _1783;
    wire _1789;
    wire _1790;
    wire _5833;
    wire _5834;
    wire _279;
    reg _2623;
    wire _5840;
    wire _5841;
    wire _281;
    wire _5835;
    wire _282;
    reg _5832;
    wire _5837;
    wire _2569;
    wire _2570;
    wire _2566;
    wire _2567;
    wire _2568;
    wire _2571;
    wire f_pkt_gh;
    wire _5838;
    wire _5842;
    wire _5844;
    wire _5846;
    wire _5848;
    wire _283;
    reg _2574;
    wire _5849;
    wire _284;
    wire _1791;
    wire _1792;
    wire _1793;
    wire _286;
    wire _1794;
    wire _1796;
    wire [11:0] _5850;
    wire [11:0] _287;
    reg [11:0] _2426;
    wire [11:0] _2595;
    wire [11:0] _2598;
    wire [11:0] _2599;
    wire [3:0] _5851;
    wire [3:0] _288;
    reg [3:0] _2629;
    reg [7:0] _2646;
    wire _2561;
    wire _2562;
    wire _2114;
    wire _2115;
    wire [12:0] _2109;
    wire [11:0] _290;
    wire [12:0] _2108;
    wire [12:0] f_pkt_addr1;
    wire _2111;
    wire _2112;
    wire [11:0] _292;
    wire [11:0] _5864;
    wire [11:0] _5865;
    wire [11:0] _5862;
    wire _5860;
    wire [11:0] _5863;
    wire _2100;
    wire f_pkt_wr1;
    wire _5853;
    wire _5855;
    wire _5857;
    wire _293;
    reg f_pkt_wv1;
    wire _2076;
    wire _2102;
    wire _2071;
    wire f_pkt_push1;
    wire _2103;
    wire f_pkt_acc1;
    wire [11:0] _5866;
    wire [11:0] _5868;
    wire [11:0] _294;
    reg [11:0] _2106;
    wire _2107;
    wire _2113;
    wire _2116;
    wire _2558;
    wire _2553;
    wire _2548;
    wire _5876;
    wire _5878;
    wire _295;
    reg _2546;
    wire _2542;
    wire _2543;
    wire _2547;
    wire _2549;
    wire _2554;
    wire _2559;
    wire f_pkt_tx_req1;
    wire _2563;
    wire _5902;
    wire [6:0] _1784;
    wire _5882;
    wire [6:0] _297;
    wire _5880;
    wire _5883;
    wire [6:0] _5885;
    wire [6:0] _5886;
    wire [6:0] _298;
    reg [6:0] _1786;
    wire [12:0] _1788;
    wire _2410;
    wire _2411;
    wire [12:0] _2405;
    wire [11:0] _300;
    wire [12:0] _2404;
    wire [12:0] f_pkt_addr0;
    wire _2407;
    wire _2408;
    wire [11:0] _302;
    wire [11:0] _5892;
    wire [11:0] _5889;
    wire _5887;
    wire [11:0] _5890;
    wire [11:0] _5893;
    wire [11:0] _5895;
    wire [11:0] _303;
    reg [11:0] _2402;
    wire _2403;
    wire _2409;
    wire _2412;
    wire [1:0] _5898;
    wire [1:0] _5900;
    wire [1:0] _304;
    reg [1:0] _2098;
    wire _2396;
    wire _2094;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2394;
    wire _2398;
    wire _2389;
    wire f_pkt_push0;
    wire _2399;
    wire f_pkt_acc0;
    wire _5904;
    wire _5906;
    wire _305;
    reg f_pkt_wv0;
    wire _2535;
    wire _2536;
    wire _2539;
    wire _2540;
    wire _2541;
    wire f_pkt_g1;
    wire _5907;
    wire _5909;
    wire _5911;
    wire _306;
    reg _2557;
    wire [7:0] _5915;
    wire [7:0] _307;
    reg [7:0] _5914;
    wire [7:0] _308;
    wire _4845;
    wire _4846;
    reg [8:0] _4847;
    wire _4839;
    wire _4840;
    reg [8:0] _4841;
    wire _4833;
    wire _4834;
    reg [8:0] _4835;
    wire _4827;
    wire _4828;
    reg [8:0] _4829;
    wire _4821;
    wire _4822;
    reg [8:0] _4823;
    wire _4815;
    wire _4816;
    reg [8:0] _4817;
    wire _4809;
    wire _4810;
    reg [8:0] _4811;
    wire _4803;
    wire _4804;
    reg [8:0] _4805;
    wire _4797;
    wire _4798;
    reg [8:0] _4799;
    wire _4791;
    wire _4792;
    reg [8:0] _4793;
    wire _4785;
    wire _4786;
    reg [8:0] _4787;
    wire _4779;
    wire _4780;
    reg [8:0] _4781;
    wire _4773;
    wire _4774;
    reg [8:0] _4775;
    wire _4767;
    wire _4768;
    reg [8:0] _4769;
    wire _4761;
    wire _4762;
    reg [8:0] _4763;
    wire _4755;
    wire _4756;
    reg [8:0] _4757;
    wire _4749;
    wire _4750;
    reg [8:0] _4751;
    wire _4743;
    wire _4744;
    reg [8:0] _4745;
    wire _4737;
    wire _4738;
    reg [8:0] _4739;
    wire _4731;
    wire _4732;
    reg [8:0] _4733;
    wire _4725;
    wire _4726;
    reg [8:0] _4727;
    wire _4719;
    wire _4720;
    reg [8:0] _4721;
    wire _4713;
    wire _4714;
    reg [8:0] _4715;
    wire _4707;
    wire _4708;
    reg [8:0] _4709;
    wire _4701;
    wire _4702;
    reg [8:0] _4703;
    wire _4695;
    wire _4696;
    reg [8:0] _4697;
    wire _4689;
    wire _4690;
    reg [8:0] _4691;
    wire _4683;
    wire _4684;
    reg [8:0] _4685;
    wire _4677;
    wire _4678;
    reg [8:0] _4679;
    wire _4671;
    wire _4672;
    reg [8:0] _4673;
    wire _4665;
    wire _4666;
    reg [8:0] _4667;
    wire [4:0] _5917;
    wire [4:0] _5918;
    wire [4:0] _309;
    reg [4:0] _4657;
    wire _4659;
    wire _4660;
    wire _5925;
    wire [7:0] _5926;
    wire [7:0] _5924;
    wire [7:0] _5927;
    wire [7:0] _310;
    reg [7:0] _5923;
    wire [7:0] _6002;
    wire [7:0] _5935;
    wire [7:0] _5933;
    wire [7:0] _5936;
    wire [7:0] _5937;
    wire [7:0] _311;
    reg [7:0] _5932;
    wire _4633;
    wire [7:0] _4635;
    wire _4631;
    wire [7:0] _4632;
    wire [7:0] _4636;
    wire [1:0] _4626;
    wire [7:0] _4628;
    wire [1:0] _4624;
    wire [7:0] _4625;
    wire [7:0] _4629;
    wire [2:0] _4619;
    wire [7:0] _4621;
    wire [2:0] _4617;
    wire [7:0] _4618;
    wire [7:0] _4622;
    wire [3:0] _4612;
    wire [7:0] _4614;
    wire [3:0] _4610;
    wire [7:0] _4611;
    wire [7:0] _4615;
    wire [4:0] _4605;
    wire [7:0] _4607;
    wire [4:0] _4603;
    wire [7:0] _4604;
    wire [7:0] _4608;
    wire [5:0] _4598;
    wire [7:0] _4600;
    wire [5:0] _4596;
    wire [7:0] _4597;
    wire [7:0] _4601;
    wire [6:0] _4591;
    wire [7:0] _4593;
    wire [6:0] _4589;
    wire [7:0] _4590;
    wire [7:0] _4594;
    wire _5941;
    wire _5943;
    wire _5939;
    wire _5945;
    wire _5946;
    wire _312;
    reg f_rx_msb;
    wire [7:0] _4587;
    wire [2:0] _4582;
    wire [2:0] _4583;
    reg [7:0] _4637;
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
    reg [7:0] _5266;
    wire [3:0] _5249;
    wire [7:0] _5250;
    wire [5:0] _5245;
    wire [7:0] _5246;
    wire [6:0] _5241;
    wire [7:0] _5242;
    wire _314;
    wire [1:0] _5236;
    wire [3:0] _5237;
    wire [7:0] _5238;
    wire [7:0] _5239;
    wire _5235;
    wire [7:0] _5243;
    wire _5234;
    wire [7:0] _5247;
    wire _5233;
    wire [7:0] _5251;
    wire [7:0] _5267;
    wire _5947;
    wire [7:0] _5949;
    reg [7:0] _5956;
    reg [7:0] _5967;
    wire [7:0] _5968;
    wire [7:0] _315;
    reg [7:0] f_rx_sr;
    wire [7:0] _4638;
    reg [7:0] f_eng_d;
    wire _5934;
    wire _5997;
    wire _5928;
    wire _5929;
    wire _5995;
    wire [3:0] _5984;
    wire [1:0] _5259;
    wire [4:0] _317;
    wire [2:0] _5256;
    wire [2:0] _5232;
    wire _5257;
    wire [1:0] _5260;
    wire [4:0] _5230;
    wire [4:0] _5229;
    wire [4:0] _5228;
    wire [4:0] _5227;
    wire [4:0] _5226;
    wire [4:0] _5225;
    wire [4:0] _5224;
    wire [39:0] _319;
    wire [4:0] _5223;
    reg [4:0] _5231;
    wire [1:0] _5252;
    wire _5254;
    wire _5255;
    wire [1:0] _5261;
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
    wire [3:0] _320;
    reg [3:0] f_rx_n;
    wire _2875;
    wire _2876;
    wire [2:0] _2866;
    wire [2:0] _2865;
    wire [2:0] _2864;
    wire [2:0] _2863;
    reg [2:0] f_w_rx_pin;
    wire _2868;
    wire _2862;
    wire f_partial;
    wire _2870;
    wire _2877;
    wire [1:0] _2855;
    wire [1:0] _2854;
    wire [1:0] _2853;
    wire [1:0] _2852;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2860;
    wire _2861;
    wire _2878;
    reg f_eng_push;
    wire _2887;
    wire _2884;
    wire _2885;
    wire _2883;
    wire _2886;
    wire _2888;
    wire _5998;
    wire _322;
    reg _5992;
    wire _323;
    wire _5993;
    wire _324;
    wire _6000;
    wire _325;
    reg f_eng_wait;
    wire [7:0] _6001;
    wire [7:0] _6003;
    wire [7:0] _6004;
    wire [7:0] _326;
    wire [7:0] _327;
    wire [8:0] _4646;
    wire [7:0] _329;
    wire _331;
    wire [8:0] _4645;
    wire [8:0] _4647;
    reg [8:0] _4661;
    wire [4:0] _6010;
    wire _6007;
    wire _3346;
    wire _3347;
    wire _3348;
    wire _3349;
    wire _3339;
    wire _3340;
    wire _3341;
    wire _3342;
    wire _3350;
    wire _3300;
    wire [1:0] _3294;
    wire [1:0] _3293;
    wire [1:0] _3295;
    wire [1:0] _3291;
    wire [1:0] _3290;
    wire [1:0] _3289;
    wire [1:0] _3288;
    reg [1:0] _3292;
    wire [1:0] f_a_tx_op;
    wire _3298;
    wire _3301;
    wire _6005;
    wire _6006;
    wire _332;
    wire _6008;
    wire [4:0] _6011;
    wire [4:0] _333;
    reg [4:0] _4644;
    reg [8:0] _4848;
    wire [7:0] _4849;
    wire _5680;
    wire _5681;
    wire [7:0] _5682;
    wire _334;
    wire _3323;
    wire _3321;
    wire _3322;
    wire _3324;
    wire [7:0] _5684;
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
    wire [7:0] _335;
    reg [7:0] g_byte;
    wire [7:0] _5685;
    wire _5686;
    wire [7:0] _5694;
    wire _337;
    wire [7:0] _5695;
    wire _5696;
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
    wire [2:0] _338;
    reg [2:0] g_bitpos;
    reg _5704;
    wire _340;
    wire [31:0] _342;
    wire [30:0] _6093;
    wire [31:0] _6095;
    wire _6086;
    wire _6087;
    wire [31:0] _6089;
    wire [30:0] _6083;
    wire [31:0] _6085;
    wire [31:0] _6090;
    wire [5:0] _344;
    wire [5:0] _6079;
    wire _6080;
    wire _6081;
    wire [9:0] _6074;
    wire _6076;
    wire _6077;
    wire _346;
    wire _6073;
    wire _6078;
    wire _6082;
    wire [31:0] _6091;
    wire [31:0] _6092;
    wire [5:0] _348;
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
    wire [5:0] _349;
    reg [5:0] g_left;
    wire _2050;
    wire _2051;
    wire _5086;
    wire _5085;
    wire _5087;
    wire _5088;
    wire [31:0] _6096;
    wire _1992;
    wire [31:0] _6097;
    wire [31:0] _6098;
    wire [31:0] _351;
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
    wire [31:0] _352;
    reg [31:0] g_crc;
    wire _5092;
    wire _5093;
    wire _5705;
    wire _5706;
    wire _6103;
    wire _6104;
    wire _6106;
    wire _6108;
    wire _353;
    reg g_last;
    wire _2758;
    wire _2755;
    wire _2759;
    wire _6110;
    wire _6111;
    wire _6112;
    wire _6114;
    wire _354;
    reg g_prev;
    wire _2752;
    wire _6115;
    wire _6116;
    wire _355;
    reg _2748;
    wire _2744;
    wire _6118;
    wire _6120;
    wire _6122;
    wire _356;
    reg _2742;
    wire _2738;
    wire _2739;
    wire _2743;
    wire _2745;
    wire _2749;
    wire _2737;
    wire _2753;
    wire _2760;
    wire _2761;
    wire _2762;
    wire [15:0] _6133;
    wire [15:0] _6124;
    wire [15:0] _6125;
    wire [15:0] _6126;
    wire [15:0] _6127;
    wire [15:0] _6128;
    wire [15:0] _6134;
    wire [15:0] _6136;
    wire [15:0] _357;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2045;
    wire _2052;
    wire [2:0] _6153;
    wire [2:0] _6154;
    wire [2:0] _6172;
    wire [2:0] _6174;
    wire [2:0] _358;
    reg [2:0] g_run;
    wire _1990;
    wire [1:0] _360;
    wire _1985;
    wire _1986;
    wire _1991;
    wire _3315;
    wire _3316;
    wire _3319;
    wire _1979;
    wire _1980;
    reg _1976;
    wire _1977;
    wire _1969;
    wire _1968;
    wire _1967;
    wire _1966;
    wire _1965;
    wire _1964;
    wire _1963;
    wire _1962;
    wire [2:0] _362;
    reg _1970;
    reg _1973;
    wire _1978;
    wire _364;
    wire _1981;
    wire _2040;
    wire _1937;
    wire _1938;
    wire _2037;
    wire _2036;
    wire _2038;
    wire _2041;
    wire _2042;
    wire _2043;
    wire _2034;
    wire _2033;
    wire _2035;
    wire _2044;
    wire _3343;
    wire _3345;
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
    wire _365;
    reg _2552;
    wire _6187;
    wire _366;
    wire _2029;
    wire _368;
    wire _2030;
    wire _2031;
    wire _2032;
    wire _5734;
    wire _5733;
    wire _5735;
    wire _5736;
    wire _5738;
    wire [15:0] _6198;
    wire [15:0] _6200;
    wire [15:0] _369;
    reg [15:0] g_ph;
    wire _1933;
    wire _1863;
    wire _1862;
    wire _1861;
    wire _1860;
    wire _1859;
    wire _1858;
    wire _1857;
    wire _1856;
    reg _1864;
    reg _1867;
    wire _1868;
    wire _1887;
    wire _1888;
    wire _1936;
    wire [17:0] _1927;
    wire _1925;
    wire _1926;
    wire [18:0] _1928;
    wire [17:0] _1923;
    wire [14:0] _1914;
    wire [15:0] _1915;
    reg [15:0] _1918;
    wire [18:0] _1920;
    wire _1921;
    wire _1922;
    wire [18:0] _1924;
    wire _1929;
    wire _6201;
    wire _6202;
    wire _6207;
    wire _6209;
    wire _370;
    reg g_hoff;
    wire _1870;
    wire [16:0] _1886;
    wire [18:0] _1892;
    wire _1893;
    wire _1894;
    wire [18:0] _1896;
    wire [17:0] _1848;
    wire [18:0] _1841;
    wire [15:0] _372;
    wire [14:0] _1837;
    wire [18:0] _1839;
    wire [18:0] _1842;
    reg [18:0] _1845;
    wire _1846;
    wire _1847;
    wire [18:0] _1849;
    wire _1897;
    wire _1911;
    wire _1050;
    wire _1834;
    wire _1833;
    wire _1835;
    wire _1912;
    wire _1930;
    wire _1932;
    wire _1958;
    wire _1829;
    wire _1830;
    wire _1827;
    wire _1831;
    wire _1824;
    reg _1821;
    wire _1814;
    wire _1813;
    wire _1812;
    wire _1811;
    wire _1810;
    wire _1809;
    wire _1808;
    wire _1807;
    wire [2:0] _374;
    reg _1815;
    reg _1818;
    wire _1822;
    wire _1823;
    wire _1825;
    wire _1832;
    wire _1961;
    wire _1982;
    wire [1:0] _376;
    wire _2720;
    wire _2721;
    wire _378;
    wire _2717;
    wire _380;
    wire _382;
    wire _2714;
    wire _2715;
    wire _2716;
    wire _2718;
    wire _2722;
    wire _2723;
    wire _2728;
    wire [1:0] _6219;
    wire [1:0] _6271;
    wire _2027;
    wire [1:0] _6273;
    wire _6042;
    wire [1:0] _6280;
    wire _2713;
    wire [1:0] _6287;
    wire _2710;
    wire _2711;
    wire [1:0] _6289;
    wire [1:0] _383;
    reg [1:0] g_mode;
    wire _1805;
    wire _1806;
    wire _1983;
    wire _1993;
    wire _2007;
    wire _2016;
    wire g_rx_push;
    reg g_push_r;
    wire _2070;
    wire _2810;
    wire _5919;
    wire _5920;
    wire _6291;
    wire _6294;
    wire _384;
    reg _2807;
    wire _2813;
    wire _2812;
    wire _2814;
    wire _2773;
    wire _2774;
    wire _2383;
    wire [2:0] _2377;
    wire _2372;
    wire g_tx_bit_0;
    wire _2373;
    wire _2374;
    wire _2375;
    wire [2:0] _2378;
    wire _2380;
    wire _2381;
    wire _2346;
    wire _2382;
    wire _2384;
    reg _2387;
    wire _2339;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2388;
    wire _2775;
    wire _5321;
    wire _386;
    wire _5322;
    wire _387;
    wire _4652;
    wire _4654;
    wire _6295;
    wire [5:0] _6301;
    reg [5:0] _6304;
    wire [5:0] _388;
    wire f_tx_empty;
    wire _3310;
    wire _3311;
    wire _3313;
    wire [7:0] _5518;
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
    wire [7:0] _389;
    reg [7:0] g_byte_0;
    wire [7:0] _5519;
    wire _5520;
    wire [7:0] _5528;
    wire _391;
    wire [7:0] _5529;
    wire _5530;
    wire [2:0] _6326;
    wire [5:0] _393;
    wire [5:0] _2330;
    wire _2331;
    wire _2332;
    wire [9:0] _2326;
    wire _2328;
    wire _2329;
    wire _2333;
    wire _2334;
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
    wire [2:0] _394;
    reg [2:0] g_bitpos_0;
    reg _5538;
    wire _396;
    wire [31:0] _398;
    wire [30:0] _6386;
    wire [31:0] _6388;
    wire _6379;
    wire _6380;
    wire [31:0] _6382;
    wire [30:0] _6376;
    wire [31:0] _6378;
    wire [31:0] _6383;
    wire [5:0] _400;
    wire [5:0] _6372;
    wire _6373;
    wire _6374;
    wire [9:0] _6367;
    wire _6369;
    wire _6370;
    wire _402;
    wire _6366;
    wire _6371;
    wire _6375;
    wire [31:0] _6384;
    wire _2311;
    wire _2325;
    wire [31:0] _6385;
    wire [5:0] _404;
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
    wire [5:0] _405;
    reg [5:0] g_left_0;
    wire _2368;
    wire _2369;
    wire _5162;
    wire _5161;
    wire _5163;
    wire _5164;
    wire [31:0] _6389;
    wire _2310;
    wire [31:0] _6390;
    wire [31:0] _6391;
    wire [31:0] _407;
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
    wire [31:0] _408;
    reg [31:0] g_crc_0;
    wire _5168;
    wire _5169;
    wire _5539;
    wire _5540;
    wire _6396;
    wire _6397;
    wire _6399;
    wire _6401;
    wire _409;
    reg g_last_0;
    wire _2697;
    wire _2694;
    wire _2698;
    wire _6403;
    wire _6404;
    wire _6405;
    wire _6407;
    wire _410;
    reg g_prev_0;
    wire _2691;
    wire _6408;
    wire _6409;
    wire _411;
    reg _2687;
    wire _2683;
    wire _6411;
    wire _6413;
    wire _6415;
    wire _412;
    reg _2681;
    wire _2677;
    wire _2678;
    wire _2682;
    wire _2684;
    wire _2688;
    wire _2676;
    wire _2692;
    wire _2699;
    wire _2700;
    wire _2701;
    wire [15:0] _6426;
    wire [15:0] _6417;
    wire [15:0] _6418;
    wire [15:0] _6419;
    wire [15:0] _6420;
    wire [15:0] _6421;
    wire [15:0] _6427;
    wire [15:0] _6429;
    wire [15:0] _413;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2363;
    wire _2370;
    wire [2:0] _6446;
    wire [2:0] _6447;
    wire [2:0] _6465;
    wire [2:0] _6467;
    wire [2:0] _414;
    reg [2:0] g_run_0;
    wire _2308;
    wire [1:0] _416;
    wire _2303;
    wire _2304;
    wire _2309;
    wire _3304;
    wire _3305;
    wire _3308;
    wire _2297;
    wire _2298;
    reg _2294;
    wire _2295;
    wire _2287;
    wire _2286;
    wire _2285;
    wire _2284;
    wire _2283;
    wire _2282;
    wire _2281;
    wire _2280;
    wire [2:0] _418;
    reg _2288;
    reg _2291;
    wire _2296;
    wire _420;
    wire _2299;
    wire _2358;
    wire _2255;
    wire _2256;
    wire _2355;
    wire _2354;
    wire _2356;
    wire _2359;
    wire _2360;
    wire _2361;
    wire _2352;
    wire _2351;
    wire _2353;
    wire _2362;
    wire _3336;
    wire _3338;
    wire _6468;
    wire _6469;
    wire _6470;
    wire _6474;
    wire _6476;
    wire _6478;
    wire _421;
    reg _2526;
    wire _6480;
    wire _422;
    wire _2347;
    wire _2348;
    wire _2349;
    wire _2350;
    wire _5568;
    wire _5567;
    wire _5569;
    wire _5570;
    wire _5572;
    wire [15:0] _6491;
    wire [15:0] _6493;
    wire [15:0] _423;
    reg [15:0] g_ph_0;
    wire _2251;
    wire _2181;
    wire _2180;
    wire _2179;
    wire _2178;
    wire _2177;
    wire _2176;
    wire _2175;
    wire [7:0] _425;
    reg [7:0] _1855;
    wire _2174;
    reg _2182;
    reg _2185;
    wire _2186;
    wire _2205;
    wire _2206;
    wire _2254;
    wire [17:0] _2245;
    wire _2243;
    wire _2244;
    wire [18:0] _2246;
    wire [17:0] _2241;
    wire [14:0] _2232;
    wire [15:0] _2233;
    reg [15:0] _2236;
    wire gnd;
    wire [18:0] _2238;
    wire _2239;
    wire _2240;
    wire [18:0] _2242;
    wire _2247;
    wire _6494;
    wire _6495;
    wire _6500;
    wire _6502;
    wire _426;
    reg g_hoff_0;
    wire _2188;
    wire [16:0] _2204;
    wire [18:0] _2210;
    wire _2211;
    wire _2212;
    wire [18:0] _2214;
    wire [17:0] _2169;
    wire [18:0] _2162;
    wire [15:0] _428;
    wire [14:0] _2158;
    wire [18:0] _2160;
    wire [18:0] _2163;
    reg [18:0] _2166;
    wire _2167;
    wire _2168;
    wire [18:0] _2170;
    wire _2215;
    wire _2229;
    wire _1036;
    wire _2155;
    wire _2154;
    wire _2156;
    wire _2230;
    wire _2248;
    wire _2250;
    wire _2276;
    wire [1:0] _430;
    wire _2150;
    wire _2151;
    wire _2152;
    wire _2145;
    reg _2142;
    wire _2135;
    wire _2134;
    wire _2133;
    wire _2132;
    wire _2131;
    wire _2130;
    wire _2129;
    wire _2128;
    wire [2:0] _432;
    reg _2136;
    reg _2139;
    wire _2143;
    wire _2144;
    wire _2146;
    wire _2153;
    wire _2279;
    wire _434;
    wire _2300;
    wire _2126;
    wire _2127;
    wire _2301;
    wire [1:0] _6564;
    wire _2345;
    wire [1:0] _6566;
    wire _6335;
    wire [1:0] _6573;
    wire _2652;
    wire [1:0] _6580;
    wire _2649;
    wire _2650;
    wire [1:0] _6582;
    wire [1:0] _435;
    reg [1:0] g_mode_0;
    wire _2148;
    wire _2522;
    wire _5667;
    wire _6588;
    wire _5663;
    wire [2:0] _4315;
    wire [2:0] _4314;
    wire [2:0] _4313;
    wire [2:0] _4312;
    reg [2:0] f_w_tx_pin;
    wire _4308;
    wire _4307;
    wire _4306;
    wire _4305;
    reg _4309;
    wire _6583;
    wire _6584;
    wire [2:0] _6586;
    wire [2:0] _436;
    wire _5661;
    wire _5664;
    wire _5665;
    wire _6590;
    wire _437;
    reg _2520;
    wire _439;
    wire _2516;
    wire _441;
    wire _2517;
    wire _2521;
    wire _2523;
    wire _2528;
    wire _2533;
    wire f_pkt_tx_req0;
    wire _2537;
    wire f_pkt_g0;
    wire _6591;
    wire _6593;
    wire _6595;
    wire _443;
    wire f_spec_we;
    wire _6597;
    wire _444;
    reg _2079;
    wire _2514;
    wire _2091;
    wire _446;
    wire _2090;
    wire f_store_we;
    wire [2:0] _6601;
    wire [2:0] _6602;
    wire [2:0] _6604;
    wire [2:0] _6605;
    wire [2:0] _447;
    reg [2:0] f_pf_n;
    wire _2085;
    wire _2086;
    wire _2081;
    wire _2087;
    wire f_fetch_rd;
    wire _2089;
    wire _2093;
    wire _2513;
    wire _2515;
    wire _2580;
    wire _2583;
    wire _2585;
    wire _2586;
    wire _2587;
    wire _2588;
    wire _2591;
    wire _6599;
    wire _6607;
    wire _6608;
    wire _448;
    reg f_pf_infl;
    wire _6612;
    wire [127:0] _6613;
    wire [127:0] _449;
    reg [127:0] f_shadow0;
    wire [63:0] _633;
    wire [2:0] _5385;
    wire [2:0] _5384;
    wire [2:0] _5386;
    wire [2:0] _5382;
    wire [2:0] _5381;
    wire [2:0] _5380;
    wire [2:0] _5379;
    reg [2:0] _5383;
    wire [2:0] f_a_rst;
    wire _6614;
    wire _6615;
    wire [15:0] _6631;
    wire [15:0] _6633;
    wire [15:0] _450;
    reg [15:0] _547;
    wire [1:0] _1176;
    reg [15:0] _1177;
    wire _1179;
    wire _1270;
    wire [1:0] _530;
    wire [3:0] _531;
    wire [7:0] _532;
    wire [111:0] _1144;
    wire [7:0] f_chgmask3;
    wire [111:0] _1138;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6639;
    wire [7:0] _6640;
    wire [7:0] _6641;
    wire [7:0] f_watch;
    wire [7:0] _6636;
    wire [7:0] _6637;
    wire [7:0] _6642;
    wire _452;
    wire _6634;
    wire [7:0] _6643;
    reg [7:0] _6646;
    wire [7:0] f_kept;
    wire [7:0] _533;
    reg [7:0] _527;
    wire [7:0] f_chg_now;
    wire _6648;
    wire [7:0] _6650;
    wire _6647;
    wire [7:0] _6651;
    wire [7:0] _6653;
    wire [7:0] _454;
    reg [7:0] f_changed;
    wire [7:0] _529;
    wire [7:0] f_changed_all;
    wire [7:0] _1170;
    wire _1172;
    wire _1173;
    wire [7:0] f_chgmask1;
    wire _1169;
    wire _1174;
    wire [7:0] _1163;
    wire [7:0] _1161;
    wire [7:0] _456;
    reg [7:0] _508;
    reg [7:0] f_pins_s;
    wire [7:0] _1162;
    wire [7:0] _1164;
    wire _1166;
    wire [111:0] _1132;
    wire f_valid1;
    wire _1167;
    wire _1175;
    wire _1271;
    wire _1281;
    wire _1320;
    wire _1321;
    wire _1325;
    wire f_fire1;
    wire [1:0] _1497;
    wire [1:0] f_winner;
    reg [5:0] _6663;
    wire _6664;
    wire _6665;
    wire [5:0] _6666;
    wire [5:0] _458;
    wire [5:0] _6657;
    wire [5:0] _459;
    reg [5:0] _6656;
    wire [1:0] f_policy;
    wire _6660;
    wire [5:0] _6661;
    wire [5:0] _6662;
    wire [5:0] _6667;
    wire _6658;
    wire [5:0] _6668;
    wire [5:0] _6669;
    wire [5:0] _460;
    reg [5:0] _617;
    wire [5:0] _4483;
    wire _4484;
    wire _4485;
    wire _4486;
    wire _4491;
    wire _4496;
    wire _4501;
    wire _4482;
    wire _4502;
    wire _4529;
    wire _6671;
    wire _5502;
    wire _5503;
    wire _5501;
    wire _5504;
    wire _6673;
    wire _461;
    reg f_pf_on;
    wire vdd;
    wire _463;
    wire _465;
    wire _6674;
    wire _6675;
    wire _466;
    reg _605;
    wire _468;
    wire _606;
    wire _601;
    wire _602;
    wire _607;
    wire _611;
    wire _619;
    wire _631;
    wire _2848;
    wire _2849;
    wire f_entry_now;
    wire f_act_en;
    wire _6677;
    wire [15:0] _6693;
    wire [15:0] _6695;
    wire [15:0] _469;
    reg [15:0] f_clk0;
    wire [1:0] _3083;
    reg [15:0] _3084;
    wire [15:0] _3082;
    wire _3085;
    wire [63:0] _594;
    wire _3080;
    wire _3078;
    wire _3079;
    wire _3081;
    wire _3086;
    wire _3091;
    wire _3099;
    wire f_viol_now;
    wire [2:0] _6701;
    wire [2:0] _6704;
    wire _6697;
    wire [2:0] _6705;
    wire _6696;
    wire [2:0] _6710;
    wire [2:0] _6712;
    wire [2:0] _470;
    reg [2:0] f_beat_r;
    wire _562;
    wire f_in_fetch;
    wire _563;
    wire [127:0] _6717;
    wire _6713;
    wire [127:0] _6718;
    wire [127:0] _471;
    reg [127:0] _493;
    wire [511:0] f_rec;
    wire [111:0] _504;
    wire f_valid0;
    wire _518;
    wire _540;
    wire _964;
    wire _1070;
    wire _1117;
    wire f_in_eval;
    wire _1118;
    wire _1127;
    wire f_fire0;
    wire _1593;
    wire _1594;
    wire _1708;
    wire [1:0] _6737;
    wire _6722;
    wire [1:0] _6724;
    wire _6720;
    wire [1:0] _6738;
    wire _6719;
    wire [1:0] _6741;
    wire _473;
    wire [1:0] _6743;
    wire [1:0] _6745;
    wire [1:0] _474;
    reg [1:0] _488;
    wire _1763;
    wire _476;
    wire _4352;
    wire _4354;
    wire _6747;
    wire _6757;
    wire _477;
    reg f_sweeping;
    wire _6770;
    wire _478;
    reg f_image_valid;
    wire _480;
    wire _3064;
    wire _3070;
    wire [7:0] _6805;
    wire [7:0] _481;
    reg [7:0] f_pout;
    wire _2941;
    wire [23:0] _483;
    wire [2:0] _2937;
    reg _2948;
    wire [7:0] _3012;
    wire [7:0] _6807;
    assign _1756 = _100[11:0];
    assign _1753 = _1746 < _1743;
    assign _1754 = _1728 & _1753;
    assign _1755 = _1754 ? _1743 : _1746;
    assign _1757 = _1755 < _1756;
    assign _1758 = _1757 ? _1756 : _1755;
    assign _1759 = _1739 ? _1755 : _1758;
    assign _1745 = 12'b000000000000;
    assign _1586 = 12'b111111111111;
    assign _1583 = _1581[11:0];
    assign _1580 = 13'b0000000000000;
    assign _1577 = 10'b0000000000;
    assign _1578 = { _1577,
                     _1574 };
    assign _1579 = _1570 - _1578;
    assign _1573 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1553 = f_adjage0;
        1:
            _1553 = f_adjage1;
        2:
            _1553 = f_adjage2;
        default:
            _1553 = f_adjage3;
        endcase
    end
    assign _1 = _1553;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1574 <= _1573;
        else
            _1574 <= _1;
    end
    assign _1575 = { _1577,
                     _1574 };
    assign _1560 = 13'b1111111111111;
    assign _1559 = _1557[12:0];
    assign _1554 = 16'b0001111111111111;
    assign _1558 = _1554 < _1557;
    assign _1561 = _1558 ? _1560 : _1559;
    assign _2 = _1561;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1570 <= _1580;
        else
            _1570 <= _2;
    end
    assign _1576 = _1570 < _1575;
    assign _1581 = _1576 ? _1580 : _1579;
    assign _1567 = 13'b0111111111111;
    assign _1582 = _1567 < _1581;
    assign _1585 = _1582 ? _1586 : _1583;
    assign _1565 = 1'b0;
    assign _1562 = 16'b1111111111111111;
    assign _1563 = _1557 == _1562;
    assign _3 = _1563;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1566 <= _1565;
        else
            _1566 <= _3;
    end
    assign _1587 = _1566 ? _1586 : _1585;
    assign _4 = _1587;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1746 <= _1745;
        else
            _1746 <= _4;
    end
    assign _1590 = _1557[11:0];
    always @* begin
        case (f_winner)
        0:
            _1556 = _541;
        1:
            _1556 = _1176;
        2:
            _1556 = _1342;
        default:
            _1556 = _1555;
        endcase
    end
    always @* begin
        case (_1556)
        0:
            _1557 = f_clk0;
        1:
            _1557 = _547;
        2:
            _1557 = _550;
        default:
            _1557 = _550;
        endcase
    end
    assign _1588 = 16'b0000111111111111;
    assign _1589 = _1588 < _1557;
    assign _1592 = _1589 ? _1586 : _1590;
    assign _5 = _1592;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1743 <= _1745;
        else
            _1743 <= _5;
    end
    assign _1747 = _1743 < _1746;
    assign _1748 = _1728 & _1747;
    assign _1749 = _1748 ? _1743 : _1746;
    assign _1740 = _100[23:12];
    assign _1750 = _1740 < _1749;
    assign _1751 = _1750 ? _1740 : _1749;
    assign _1738 = 8'b00000000;
    assign _1739 = _1723 == _1738;
    assign _1752 = _1739 ? _1749 : _1751;
    assign _1736 = 8'b11111111;
    assign _1735 = _1733[7:0];
    assign _1730 = 2'b10;
    assign _1729 = 2'b01;
    assign _1718 = _1714 == _1717;
    assign _1713 = _1709 & _1712;
    assign _1719 = _1713 & _1718;
    assign _6 = _1719;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1728 <= _1565;
        else
            _1728 <= _6;
    end
    assign _1731 = _1728 ? _1730 : _1729;
    assign _1725 = 7'b0000000;
    assign _1732 = { _1725,
                     _1731 };
    assign _1723 = _100[31:24];
    assign _1724 = { gnd,
                     _1723 };
    assign _1733 = _1724 + _1732;
    assign _1734 = _1733[8:8];
    assign _1737 = _1734 ? _1736 : _1735;
    assign _1760 = { _1737,
                     _1752,
                     _1759 };
    assign _8 = host_cov_wdata;
    assign _1761 = _1722 ? _1760 : _8;
    assign _1774 = _1722 | f_host_cov_we;
    assign _1772 = ~ f_sweeping;
    assign _1767 = ~ _1712;
    assign _1765 = ~ _1722;
    assign _1764 = _69 & _1763;
    assign _1766 = _1764 & _1765;
    assign _1768 = _1766 & _1767;
    assign f_host_cov_we = _1768 & _1772;
    assign _1776 = ~ f_host_cov_we;
    assign _1775 = ~ _1722;
    assign _1777 = _1775 & _1776;
    assign _12 = _1717;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1781 <= _1738;
        else
            _1781 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1778 = _1712 ? _1717 : _14;
    assign _1782 = _1722 ? _1781 : _1778;
    assign _17 = host_rec_wdata;
    assign _2507 = _274[7:0];
    assign _2505 = 4'b0000;
    assign _2504 = _2427[3:0];
    assign _2506 = _2504 == _2505;
    assign _2508 = _2506 ? _2432 : _2507;
    assign _2502 = _274[15:8];
    assign _2500 = 4'b0001;
    assign _2499 = _2427[3:0];
    assign _2501 = _2499 == _2500;
    assign _2503 = _2501 ? _2432 : _2502;
    assign _2497 = _274[23:16];
    assign _2495 = 4'b0010;
    assign _2494 = _2427[3:0];
    assign _2496 = _2494 == _2495;
    assign _2498 = _2496 ? _2432 : _2497;
    assign _2492 = _274[31:24];
    assign _2490 = 4'b0011;
    assign _2489 = _2427[3:0];
    assign _2491 = _2489 == _2490;
    assign _2493 = _2491 ? _2432 : _2492;
    assign _2487 = _274[39:32];
    assign _2485 = 4'b0100;
    assign _2484 = _2427[3:0];
    assign _2486 = _2484 == _2485;
    assign _2488 = _2486 ? _2432 : _2487;
    assign _2482 = _274[47:40];
    assign _2480 = 4'b0101;
    assign _2479 = _2427[3:0];
    assign _2481 = _2479 == _2480;
    assign _2483 = _2481 ? _2432 : _2482;
    assign _2477 = _274[55:48];
    assign _2475 = 4'b0110;
    assign _2474 = _2427[3:0];
    assign _2476 = _2474 == _2475;
    assign _2478 = _2476 ? _2432 : _2477;
    assign _2472 = _274[63:56];
    assign _2470 = 4'b0111;
    assign _2469 = _2427[3:0];
    assign _2471 = _2469 == _2470;
    assign _2473 = _2471 ? _2432 : _2472;
    assign _2467 = _274[71:64];
    assign _2465 = 4'b1000;
    assign _2464 = _2427[3:0];
    assign _2466 = _2464 == _2465;
    assign _2468 = _2466 ? _2432 : _2467;
    assign _2462 = _274[79:72];
    assign _2460 = 4'b1001;
    assign _2459 = _2427[3:0];
    assign _2461 = _2459 == _2460;
    assign _2463 = _2461 ? _2432 : _2462;
    assign _2457 = _274[87:80];
    assign _2455 = 4'b1010;
    assign _2454 = _2427[3:0];
    assign _2456 = _2454 == _2455;
    assign _2458 = _2456 ? _2432 : _2457;
    assign _2452 = _274[95:88];
    assign _2450 = 4'b1011;
    assign _2449 = _2427[3:0];
    assign _2451 = _2449 == _2450;
    assign _2453 = _2451 ? _2432 : _2452;
    assign _2447 = _274[103:96];
    assign _2445 = 4'b1100;
    assign _2444 = _2427[3:0];
    assign _2446 = _2444 == _2445;
    assign _2448 = _2446 ? _2432 : _2447;
    assign _2442 = _274[111:104];
    assign _2440 = 4'b1101;
    assign _2439 = _2427[3:0];
    assign _2441 = _2439 == _2440;
    assign _2443 = _2441 ? _2432 : _2442;
    assign _2437 = _274[119:112];
    assign _2435 = 4'b1110;
    assign _2434 = _2427[3:0];
    assign _2436 = _2434 == _2435;
    assign _2438 = _2436 ? _2432 : _2437;
    assign _19 = host_pkt_wdata;
    assign _1800 = _1796 ? _19 : _1799;
    assign _20 = _1800;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1799 <= _1738;
        else
            _1799 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2121 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _2121;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pkt_wd1 <= _1738;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2417 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2417;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pkt_wd0 <= _1738;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_2098)
        0:
            _2432 = f_pkt_wd0;
        1:
            _2432 = f_pkt_wd1;
        2:
            _2432 = _1799;
        default:
            _2432 = _1799;
        endcase
    end
    assign _2431 = _274[127:120];
    assign _2429 = 4'b1111;
    assign _2428 = _2427[3:0];
    assign _2430 = _2428 == _2429;
    assign _2433 = _2430 ? _2432 : _2431;
    assign _2509 = { _2433,
                     _2438,
                     _2443,
                     _2448,
                     _2453,
                     _2458,
                     _2463,
                     _2468,
                     _2473,
                     _2478,
                     _2483,
                     _2488,
                     _2493,
                     _2498,
                     _2503,
                     _2508 };
    assign _2510 = f_store_we ? _17 : _2509;
    assign _2511 = f_store_we | f_rmw_go;
    assign _2565 = f_pkt_g0 | f_pkt_g1;
    assign _2576 = _2565 | f_pkt_gh;
    assign _2512 = f_fetch_rd | f_sweeping;
    assign _2577 = _2512 | _2576;
    assign _2592 = _2577 | _2591;
    assign _2611 = f_pf_n[1:0];
    assign _2610 = f_beat_r[1:0];
    assign _2612 = _619 ? _2611 : _2610;
    assign f_beat = { gnd,
                      _2612 };
    assign _2614 = f_beat[1:0];
    assign _2615 = { _617,
                     _2614 };
    assign _2608 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2601 = f_pf_n[1:0];
    assign _2602 = { f_pf_loc,
                     _2601 };
    assign _2600 = _2599[11:4];
    assign _2603 = _2591 ? _2602 : _2600;
    assign _2604 = f_store_we ? _29 : _2603;
    assign _2609 = f_sweeping ? _2608 : _2604;
    assign _2616 = f_fetch_rd ? _2615 : _2609;
    assign _2620 = { _2106,
                     _2402 };
    assign _2647 = _2623 ? _2646 : _2626;
    assign _35 = _2647;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2626 <= _1738;
        else
            _2626 <= _35;
    end
    assign _2702 = 3'b001;
    assign _2703 = _2701 ? _2702 : _2674;
    assign _2672 = 3'b100;
    assign _2671 = 3'b010;
    assign _2673 = f_lane0_out ? _2672 : _2671;
    assign _2674 = _2667 ? _2673 : _2670;
    assign _2704 = _2301 ? _2703 : _2674;
    assign _2706 = _2652 ? _1573 : _2704;
    assign _2708 = _2650 ? _1573 : _2706;
    assign _38 = _2708;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2670 <= _1573;
        else
            _2670 <= _38;
    end
    assign _2771 = { _1036,
                     _1039,
                     _1042,
                     _1045,
                     gnd,
                     _2670 };
    assign _2764 = _2762 ? _2702 : _2735;
    assign _2734 = f_lane1_out ? _2672 : _2671;
    assign _2735 = _2728 ? _2734 : _2731;
    assign _2765 = _1983 ? _2764 : _2735;
    assign _2767 = _2713 ? _1573 : _2765;
    assign _2769 = _2711 ? _1573 : _2767;
    assign _39 = _2769;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2731 <= _1573;
        else
            _2731 <= _39;
    end
    assign _2770 = { _1050,
                     _1053,
                     _1060,
                     _1067,
                     gnd,
                     _2731 };
    assign _2772 = { _2770,
                     _2771 };
    assign _2800 = 8'b00000001;
    assign _2801 = _2795 + _2800;
    assign _2797 = _2795 == _1736;
    assign _2798 = ~ _2797;
    assign _2789 = ~ g_rx_push_0;
    assign _2786 = _2378 == _1573;
    assign _2787 = ~ _2786;
    assign _2783 = _2126 | _1036;
    assign _2780 = ~ _2345;
    assign _2781 = _2650 & _2780;
    assign _2782 = _2781 & _439;
    assign _2784 = _2782 & _2783;
    assign _2788 = _2784 & _2787;
    assign _2790 = _2788 & _2789;
    assign _2779 = _2775 & _2778;
    assign _2791 = _2779 | _2790;
    assign _2792 = _2791 | _83;
    assign _2799 = _2792 & _2798;
    assign _2802 = _2799 ? _2801 : _2795;
    assign _2804 = _46 ? _1738 : _2802;
    assign _41 = _2804;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2795 <= _1738;
        else
            _2795 <= _41;
    end
    assign _2840 = _2834 + _2800;
    assign _2836 = _2834 == _1736;
    assign _2837 = ~ _2836;
    assign _2828 = ~ g_rx_push;
    assign _2825 = _2060 == _1573;
    assign _2826 = ~ _2825;
    assign _2822 = _1805 | _1050;
    assign _2819 = ~ _2027;
    assign _2820 = _2711 & _2819;
    assign _2821 = _2820 & _382;
    assign _2823 = _2821 & _2822;
    assign _2827 = _2823 & _2826;
    assign _2829 = _2827 & _2828;
    assign _2778 = _386 ? _2777 : _991;
    assign _2817 = _2814 & _2778;
    assign _2818 = _2816 | _2817;
    assign _2830 = _2818 | _2829;
    assign _2831 = _2830 | _82;
    assign _2838 = _2831 & _2837;
    assign _2841 = _2838 ? _2840 : _2834;
    assign _2843 = _46 ? _1738 : _2841;
    assign _42 = _2843;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2834 <= _1738;
        else
            _2834 <= _42;
    end
    assign _2901 = _2895 + _2800;
    assign _2897 = _2895 == _1736;
    assign _2898 = ~ _2897;
    assign _2891 = _2888 & _991;
    assign _2892 = _2890 | _2891;
    assign _2899 = _2892 & _2898;
    assign _2902 = _2899 ? _2901 : _2895;
    assign _2904 = _46 ? _1738 : _2902;
    assign _43 = _2904;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2895 <= _1738;
        else
            _2895 <= _43;
    end
    assign _2916 = _2910 + _2800;
    assign _2912 = _2910 == _1736;
    assign _2913 = ~ _2912;
    assign _2914 = _2907 & _2913;
    assign _2917 = _2914 ? _2916 : _2910;
    assign _2919 = _46 ? _1738 : _2917;
    assign _44 = _2919;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2910 <= _1738;
        else
            _2910 <= _44;
    end
    assign _2932 = _2926 + _2800;
    assign _2928 = _2926 == _1736;
    assign _2929 = ~ _2928;
    assign _2930 = _2923 & _2929;
    assign _2933 = _2930 ? _2932 : _2926;
    assign _46 = host_drop_clear;
    assign _2935 = _46 ? _1738 : _2933;
    assign _47 = _2935;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2926 <= _1738;
        else
            _2926 <= _47;
    end
    assign _2936 = { _2926,
                     _2910,
                     _2895,
                     _2834,
                     _2795 };
    assign _3054 = f_poe == _1738;
    assign _3055 = ~ _3054;
    assign _3052 = _1073 == _1729;
    assign _3056 = _3052 & _3055;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3046 <= _1738;
        else
            _3046 <= _146;
    end
    assign _3037 = _146 & _49;
    assign _3038 = ~ _3037;
    assign _3039 = f_poe & _3038;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3042 <= _1738;
        else
            _3042 <= _3039;
    end
    assign _3029 = ~ _146;
    assign _49 = _3012;
    assign _3030 = _49 & _3029;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3033 <= _1738;
        else
            _3033 <= _3030;
    end
    assign _3043 = _3033 & _3042;
    assign _3047 = _3043 & _3046;
    assign _3049 = _3047 == _1738;
    assign _3050 = ~ _3049;
    assign _3026 = _2672 < f_beat_r;
    assign _3027 = f_in_fetch & _3026;
    assign _3023 = 2'b11;
    assign _3024 = _488 == _3023;
    assign _3028 = _3024 | _3027;
    assign _3020 = f_rx_used < f_rx_rc;
    assign _3018 = 6'b100000;
    assign _3019 = _3018 < f_rx_used;
    assign _3021 = _3019 | _3020;
    assign _3017 = _3018 < _388;
    assign _3022 = _3017 | _3021;
    assign f_trip_now = { _3022,
                          _3028,
                          _3050,
                          _3056 };
    assign _3058 = _3015 | f_trip_now;
    assign _3060 = _71 ? _2505 : _3058;
    assign _50 = _3060;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3015 <= _2505;
        else
            _3015 <= _50;
    end
    assign _3106 = 32'b00000000000000000000000000000000;
    assign _3282 = 32'b00000000010000000000000000000111;
    assign _3280 = _3276[31:31];
    assign _3283 = _3280 ? _3282 : _3106;
    assign _3272 = _3268[31:31];
    assign _3275 = _3272 ? _3282 : _3106;
    assign _3264 = _3260[31:31];
    assign _3267 = _3264 ? _3282 : _3106;
    assign _3256 = _3252[31:31];
    assign _3259 = _3256 ? _3282 : _3106;
    assign _3248 = _3244[31:31];
    assign _3251 = _3248 ? _3282 : _3106;
    assign _3240 = _3236[31:31];
    assign _3243 = _3240 ? _3282 : _3106;
    assign _3232 = _3228[31:31];
    assign _3235 = _3232 ? _3282 : _3106;
    assign _3224 = _3220[31:31];
    assign _3227 = _3224 ? _3282 : _3106;
    assign _3216 = _3212[31:31];
    assign _3219 = _3216 ? _3282 : _3106;
    assign _3208 = _3204[31:31];
    assign _3211 = _3208 ? _3282 : _3106;
    assign _3200 = _3196[31:31];
    assign _3203 = _3200 ? _3282 : _3106;
    assign _3192 = _3188[31:31];
    assign _3195 = _3192 ? _3282 : _3106;
    assign _3184 = _3180[31:31];
    assign _3187 = _3184 ? _3282 : _3106;
    assign _3176 = _3172[31:31];
    assign _3179 = _3176 ? _3282 : _3106;
    assign _3168 = _3164[31:31];
    assign _3171 = _3168 ? _3282 : _3106;
    assign _3160 = _3156[31:31];
    assign _3163 = _3160 ? _3282 : _3106;
    assign _3152 = _3148[31:31];
    assign _3155 = _3152 ? _3282 : _3106;
    assign _3144 = _3140[31:31];
    assign _3147 = _3144 ? _3282 : _3106;
    assign _3136 = _3132[31:31];
    assign _3139 = _3136 ? _3282 : _3106;
    assign _3128 = _3124[31:31];
    assign _3131 = _3128 ? _3282 : _3106;
    assign _3120 = _121[7:0];
    assign _3119 = _121[15:10];
    assign _3117 = { _3077,
                     _3077 };
    assign _3118 = _3116 & _3117;
    assign _3121 = { _3077,
                     _3103,
                     _3113,
                     _3118,
                     _3119,
                     _3120 };
    assign _3123 = { _3121,
                     _1745 };
    assign _3124 = _3107 ^ _3123;
    assign _3125 = _3124[30:0];
    assign _3127 = { _3125,
                     _1565 };
    assign _3132 = _3127 ^ _3131;
    assign _3133 = _3132[30:0];
    assign _3135 = { _3133,
                     _1565 };
    assign _3140 = _3135 ^ _3139;
    assign _3141 = _3140[30:0];
    assign _3143 = { _3141,
                     _1565 };
    assign _3148 = _3143 ^ _3147;
    assign _3149 = _3148[30:0];
    assign _3151 = { _3149,
                     _1565 };
    assign _3156 = _3151 ^ _3155;
    assign _3157 = _3156[30:0];
    assign _3159 = { _3157,
                     _1565 };
    assign _3164 = _3159 ^ _3163;
    assign _3165 = _3164[30:0];
    assign _3167 = { _3165,
                     _1565 };
    assign _3172 = _3167 ^ _3171;
    assign _3173 = _3172[30:0];
    assign _3175 = { _3173,
                     _1565 };
    assign _3180 = _3175 ^ _3179;
    assign _3181 = _3180[30:0];
    assign _3183 = { _3181,
                     _1565 };
    assign _3188 = _3183 ^ _3187;
    assign _3189 = _3188[30:0];
    assign _3191 = { _3189,
                     _1565 };
    assign _3196 = _3191 ^ _3195;
    assign _3197 = _3196[30:0];
    assign _3199 = { _3197,
                     _1565 };
    assign _3204 = _3199 ^ _3203;
    assign _3205 = _3204[30:0];
    assign _3207 = { _3205,
                     _1565 };
    assign _3212 = _3207 ^ _3211;
    assign _3213 = _3212[30:0];
    assign _3215 = { _3213,
                     _1565 };
    assign _3220 = _3215 ^ _3219;
    assign _3221 = _3220[30:0];
    assign _3223 = { _3221,
                     _1565 };
    assign _3228 = _3223 ^ _3227;
    assign _3229 = _3228[30:0];
    assign _3231 = { _3229,
                     _1565 };
    assign _3236 = _3231 ^ _3235;
    assign _3237 = _3236[30:0];
    assign _3239 = { _3237,
                     _1565 };
    assign _3244 = _3239 ^ _3243;
    assign _3245 = _3244[30:0];
    assign _3247 = { _3245,
                     _1565 };
    assign _3252 = _3247 ^ _3251;
    assign _3253 = _3252[30:0];
    assign _3255 = { _3253,
                     _1565 };
    assign _3260 = _3255 ^ _3259;
    assign _3261 = _3260[30:0];
    assign _3263 = { _3261,
                     _1565 };
    assign _3268 = _3263 ^ _3267;
    assign _3269 = _3268[30:0];
    assign _3271 = { _3269,
                     _1565 };
    assign _3276 = _3271 ^ _3275;
    assign _3277 = _3276[30:0];
    assign _3279 = { _3277,
                     _1565 };
    assign _3284 = _3279 ^ _3283;
    assign _3104 = _3077 | _3103;
    assign _3285 = _3104 ? _3284 : _3107;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3073 <= _1565;
        else
            _3073 <= _3070;
    end
    assign _3074 = _3070 | _3073;
    assign _3287 = _3074 ? _3106 : _3285;
    assign _52 = _3287;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3107 <= _3106;
        else
            _3107 <= _52;
    end
    assign _3331 = 1'b1;
    assign _3320 = _2044 & _3319;
    assign _3325 = _3320 & _3324;
    assign _3309 = _2362 & _3308;
    assign _3314 = _3309 & _3313;
    assign _3326 = _3314 | _3325;
    assign _3302 = f_act_en & _3301;
    assign _3303 = _3302 & f_tx_empty;
    assign _3327 = _3303 | _3326;
    assign _3332 = _3327 ? _3331 : _3330;
    assign _3334 = _71 ? _1565 : _3332;
    assign _54 = _3334;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3330 <= _1565;
        else
            _3330 <= _54;
    end
    assign _3335 = f_act_en & _3301;
    assign _3351 = _3335 & _3350;
    assign _3356 = _3351 ? _3331 : _3354;
    assign _3358 = _71 ? _1565 : _3356;
    assign _56 = _3358;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3354 <= _1565;
        else
            _3354 <= _56;
    end
    assign _3359 = { _2548,
                     _2522 };
    assign _3415 = _3411 ? _3403 : _3414;
    assign _3417 = _71 ? _1573 : _3415;
    assign _61 = _3417;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3414 <= _1573;
        else
            _3414 <= _61;
    end
    assign _3410 = ~ _3409;
    assign _3400 = _3362 ? _2702 : _2671;
    assign _3396 = 3'b011;
    assign _3397 = _3375 ? _3396 : _2672;
    assign _3401 = _3370 ? _3400 : _3397;
    assign _3392 = 3'b101;
    assign _3391 = 3'b110;
    assign _3393 = _3384 ? _3392 : _3391;
    assign _3390 = 3'b111;
    assign _3394 = _3386 ? _3393 : _3390;
    assign _3402 = _3380 ? _3401 : _3394;
    assign _3385 = _252 & _386;
    assign _3381 = _446 | _69;
    assign _3382 = _3381 | _67;
    assign _3383 = _3382 | _286;
    assign _3384 = f_sweeping & _3383;
    assign _3386 = _3384 | _3385;
    assign _3387 = _3386 | _1792;
    assign _3376 = f_image_valid & _3069;
    assign _3377 = ~ _3376;
    assign _3378 = _480 & _3377;
    assign _3373 = _64[1:1];
    assign _3374 = _3373 & _2548;
    assign _64 = host_lane_we;
    assign _3371 = _64[0:0];
    assign _3372 = _3371 & _2522;
    assign _3375 = _3372 | _3374;
    assign _3379 = _3375 | _3378;
    assign _65 = _1712;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1722 <= _1565;
        else
            _1722 <= _65;
    end
    assign _3367 = _1712 | _1722;
    assign _3366 = _69 & _1763;
    assign _3368 = _3366 & _3367;
    assign _3364 = ~ _1763;
    assign _67 = host_cov_re;
    assign _69 = host_cov_we;
    assign _3363 = _69 | _67;
    assign _3365 = _3363 & _3364;
    assign _3369 = _3365 | _3368;
    assign _3361 = ~ _1763;
    assign _3360 = _446 | _443;
    assign _3362 = _3360 & _3361;
    assign _3370 = _3362 | _3369;
    assign _3380 = _3370 | _3379;
    assign _3388 = _3380 | _3387;
    assign _3403 = _3388 ? _3402 : _1573;
    assign _3405 = _3403 == _1573;
    assign _3406 = ~ _3405;
    assign _3411 = _3406 & _3410;
    assign _3419 = _3411 ? _3331 : _3409;
    assign _71 = host_err_clear;
    assign _3421 = _71 ? _1565 : _3419;
    assign _72 = _3421;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3409 <= _1565;
        else
            _3409 <= _72;
    end
    assign _74 = _1714;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1717 <= _1738;
        else
            _1717 <= _74;
    end
    assign _1714 = { _617,
                     f_winner };
    assign _2921 = _1714 == _1717;
    assign _2922 = ~ _2921;
    assign _3422 = ~ _1712;
    assign _3423 = _1709 & _3422;
    assign _75 = _3423;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1712 <= _1565;
        else
            _1712 <= _75;
    end
    assign _77 = host_cover_en;
    assign _1709 = _1708 & _77;
    assign _2920 = _1709 & _1712;
    assign _2923 = _2920 & _2922;
    assign _3428 = _2923 ? _3331 : _3426;
    assign _3430 = _3070 ? _1565 : _3428;
    assign _78 = _3430;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3426 <= _1565;
        else
            _3426 <= _78;
    end
    assign _2907 = _323 & _2906;
    assign _3435 = _2907 ? _3331 : _3433;
    assign _3437 = _3070 ? _1565 : _3435;
    assign _80 = _3437;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3433 <= _1565;
        else
            _3433 <= _80;
    end
    assign _3438 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3438;
    assign _82 = f_pkt_drop1;
    assign _3440 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3440;
    assign _83 = f_pkt_drop0;
    assign _3447 = _83 | _82;
    assign _3445 = _387 & _2777;
    assign _2889 = ~ _2888;
    assign _2882 = f_eng_wait & f_eng_push;
    assign _2890 = _2882 & _2889;
    assign _2815 = ~ _2814;
    assign _2811 = _2807 & _2810;
    assign _2816 = _2811 & _2815;
    assign _3442 = _2816 | _2890;
    assign _84 = _3442;
    assign _3443 = f_rx_push & _991;
    assign _3444 = _3443 | _84;
    assign _3446 = _3444 | _3445;
    assign _3448 = _3446 | _3447;
    assign _3453 = _3448 ? _3331 : _3451;
    assign _3455 = _3070 ? _1565 : _3453;
    assign _85 = _3455;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3451 <= _1565;
        else
            _3451 <= _85;
    end
    assign _3460 = _633[61:61];
    assign _3459 = _594[61:61];
    assign _3461 = _619 ? _3460 : _3459;
    assign _3462 = f_entry_now & _3461;
    assign _3467 = _3462 ? _3331 : _3465;
    assign _89 = host_irq_ack;
    assign _3469 = _89 ? _1565 : _3467;
    assign _3471 = _3070 ? _1565 : _3469;
    assign _90 = _3471;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3465 <= _1565;
        else
            _3465 <= _90;
    end
    assign _3477 = f_policy == _3023;
    assign _3479 = _3477 ? _3331 : _3458;
    assign _3475 = f_policy == _3112;
    assign _3481 = _3475 ? _3331 : _3479;
    assign _3482 = f_viol_now ? _3481 : _3458;
    assign _3483 = _1708 ? _3458 : _3482;
    assign _3473 = _488 == _1730;
    assign _3484 = _3473 ? _3483 : _3458;
    assign _3486 = _3070 ? _1565 : _3484;
    assign _91 = _3486;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3458 <= _1565;
        else
            _3458 <= _91;
    end
    assign _3501 = ~ _3500;
    assign _93 = host_tx_wm;
    assign _3494 = { gnd,
                     _93 };
    assign _3495 = _3494 < _388;
    assign _3496 = ~ _3495;
    assign _95 = host_tx_wm_en;
    assign _3497 = _95 & _3496;
    assign _3489 = 5'b00001;
    assign _3487 = 5'b00000;
    assign _97 = host_rx_wm;
    assign _3488 = _97 == _3487;
    assign _3490 = _3488 ? _3489 : _97;
    assign _3491 = { gnd,
                     _3490 };
    assign _3492 = f_rx_rc < _3491;
    assign _3493 = ~ _3492;
    assign _3498 = _3493 | _3497;
    assign _3502 = _3498 | _3501;
    assign _3503 = _3502 | _3458;
    assign _3504 = _3503 | _3465;
    assign _100 = ram_cov_rdata;
    assign _3505 = ~ f_sweeping;
    assign _3506 = _1763 & _3505;
    assign _3508 = _3506 ? _100 : _3106;
    assign _4053 = _3513 == _3390;
    assign _4054 = _3510 & _4053;
    assign _4051 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4055 <= _4051;
        else
            if (_4054)
                _4055 <= _121;
    end
    assign _4047 = _3513 == _3391;
    assign _4048 = _3510 & _4047;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4049 <= _4051;
        else
            if (_4048)
                _4049 <= _121;
    end
    assign _4041 = _3513 == _3392;
    assign _4042 = _3510 & _4041;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4043 <= _4051;
        else
            if (_4042)
                _4043 <= _121;
    end
    assign _4035 = _3513 == _2672;
    assign _4036 = _3510 & _4035;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4037 <= _4051;
        else
            if (_4036)
                _4037 <= _121;
    end
    assign _4029 = _3513 == _3396;
    assign _4030 = _3510 & _4029;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4031 <= _4051;
        else
            if (_4030)
                _4031 <= _121;
    end
    assign _4023 = _3513 == _2671;
    assign _4024 = _3510 & _4023;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4025 <= _4051;
        else
            if (_4024)
                _4025 <= _121;
    end
    assign _4017 = _3513 == _2702;
    assign _4018 = _3510 & _4017;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4019 <= _4051;
        else
            if (_4018)
                _4019 <= _121;
    end
    assign _3515 = _3513 + _2702;
    assign _3516 = _3510 ? _3515 : _3513;
    assign _103 = _3516;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3513 <= _1573;
        else
            _3513 <= _103;
    end
    assign _4011 = _3513 == _1573;
    assign _4012 = _3510 & _4011;
    assign _3984 = _3874 - _3979;
    assign _3524 = 29'b00000000000000000000000000000;
    assign _3526 = 29'b00000000000000000000000000001;
    assign _3527 = ts_hi_m1_n - _3526;
    assign _3520 = ts_reg[2:0];
    assign _3522 = _3520 == _3390;
    assign _3528 = _3522 ? _3527 : ts_hi_m1_n;
    assign _104 = _3528;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            ts_hi_m1_n <= _3524;
        else
            ts_hi_m1_n <= _104;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3981 = ts_reg[31:3];
    assign _3546 = _3533 + _2702;
    assign _3542 = _3533 == _3390;
    assign _3543 = ~ _3542;
    assign _3540 = _1121[0:0];
    assign _3544 = _3540 & _3543;
    assign _3547 = _3544 ? _3546 : _3533;
    assign _3537 = _1121[0:0];
    assign _3538 = ~ _3537;
    assign _3535 = f_changed[0:0];
    assign _3534 = f_chg_now[0:0];
    assign _3536 = _3534 & _3535;
    assign _3539 = _3536 & _3538;
    assign _3549 = _3539 ? _2702 : _3547;
    assign _3530 = _488 == _1729;
    assign _3550 = _3530 ? _3549 : _3533;
    assign _105 = _3550;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3533 <= _1573;
        else
            _3533 <= _105;
    end
    assign _3972 = _1121[0:0];
    assign _3974 = _3972 ? _3533 : _1573;
    assign _3567 = _3554 + _2702;
    assign _3563 = _3554 == _3390;
    assign _3564 = ~ _3563;
    assign _3561 = _1121[1:1];
    assign _3565 = _3561 & _3564;
    assign _3568 = _3565 ? _3567 : _3554;
    assign _3558 = _1121[1:1];
    assign _3559 = ~ _3558;
    assign _3556 = f_changed[1:1];
    assign _3555 = f_chg_now[1:1];
    assign _3557 = _3555 & _3556;
    assign _3560 = _3557 & _3559;
    assign _3570 = _3560 ? _2702 : _3568;
    assign _3551 = _488 == _1729;
    assign _3571 = _3551 ? _3570 : _3554;
    assign _106 = _3571;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3554 <= _1573;
        else
            _3554 <= _106;
    end
    assign _3969 = _1121[1:1];
    assign _3971 = _3969 ? _3554 : _1573;
    assign _3975 = _3931 ? _3974 : _3971;
    assign _3588 = _3575 + _2702;
    assign _3584 = _3575 == _3390;
    assign _3585 = ~ _3584;
    assign _3582 = _1121[2:2];
    assign _3586 = _3582 & _3585;
    assign _3589 = _3586 ? _3588 : _3575;
    assign _3579 = _1121[2:2];
    assign _3580 = ~ _3579;
    assign _3577 = f_changed[2:2];
    assign _3576 = f_chg_now[2:2];
    assign _3578 = _3576 & _3577;
    assign _3581 = _3578 & _3580;
    assign _3591 = _3581 ? _2702 : _3589;
    assign _3572 = _488 == _1729;
    assign _3592 = _3572 ? _3591 : _3575;
    assign _107 = _3592;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3575 <= _1573;
        else
            _3575 <= _107;
    end
    assign _3965 = _1121[2:2];
    assign _3967 = _3965 ? _3575 : _1573;
    assign _3609 = _3596 + _2702;
    assign _3605 = _3596 == _3390;
    assign _3606 = ~ _3605;
    assign _3603 = _1121[3:3];
    assign _3607 = _3603 & _3606;
    assign _3610 = _3607 ? _3609 : _3596;
    assign _3600 = _1121[3:3];
    assign _3601 = ~ _3600;
    assign _3598 = f_changed[3:3];
    assign _3597 = f_chg_now[3:3];
    assign _3599 = _3597 & _3598;
    assign _3602 = _3599 & _3601;
    assign _3612 = _3602 ? _2702 : _3610;
    assign _3593 = _488 == _1729;
    assign _3613 = _3593 ? _3612 : _3596;
    assign _108 = _3613;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3596 <= _1573;
        else
            _3596 <= _108;
    end
    assign _3962 = _1121[3:3];
    assign _3964 = _3962 ? _3596 : _1573;
    assign _3968 = _3934 ? _3967 : _3964;
    assign _3976 = _3933 ? _3975 : _3968;
    assign _3630 = _3617 + _2702;
    assign _3626 = _3617 == _3390;
    assign _3627 = ~ _3626;
    assign _3624 = _1121[4:4];
    assign _3628 = _3624 & _3627;
    assign _3631 = _3628 ? _3630 : _3617;
    assign _3621 = _1121[4:4];
    assign _3622 = ~ _3621;
    assign _3619 = f_changed[4:4];
    assign _3618 = f_chg_now[4:4];
    assign _3620 = _3618 & _3619;
    assign _3623 = _3620 & _3622;
    assign _3633 = _3623 ? _2702 : _3631;
    assign _3614 = _488 == _1729;
    assign _3634 = _3614 ? _3633 : _3617;
    assign _109 = _3634;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3617 <= _1573;
        else
            _3617 <= _109;
    end
    assign _3957 = _1121[4:4];
    assign _3959 = _3957 ? _3617 : _1573;
    assign _3651 = _3638 + _2702;
    assign _3647 = _3638 == _3390;
    assign _3648 = ~ _3647;
    assign _3645 = _1121[5:5];
    assign _3649 = _3645 & _3648;
    assign _3652 = _3649 ? _3651 : _3638;
    assign _3642 = _1121[5:5];
    assign _3643 = ~ _3642;
    assign _3640 = f_changed[5:5];
    assign _3639 = f_chg_now[5:5];
    assign _3641 = _3639 & _3640;
    assign _3644 = _3641 & _3643;
    assign _3654 = _3644 ? _2702 : _3652;
    assign _3635 = _488 == _1729;
    assign _3655 = _3635 ? _3654 : _3638;
    assign _110 = _3655;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3638 <= _1573;
        else
            _3638 <= _110;
    end
    assign _3954 = _1121[5:5];
    assign _3956 = _3954 ? _3638 : _1573;
    assign _3960 = _3938 ? _3959 : _3956;
    assign _3672 = _3659 + _2702;
    assign _3668 = _3659 == _3390;
    assign _3669 = ~ _3668;
    assign _3666 = _1121[6:6];
    assign _3670 = _3666 & _3669;
    assign _3673 = _3670 ? _3672 : _3659;
    assign _3663 = _1121[6:6];
    assign _3664 = ~ _3663;
    assign _3661 = f_changed[6:6];
    assign _3660 = f_chg_now[6:6];
    assign _3662 = _3660 & _3661;
    assign _3665 = _3662 & _3664;
    assign _3675 = _3665 ? _2702 : _3673;
    assign _3656 = _488 == _1729;
    assign _3676 = _3656 ? _3675 : _3659;
    assign _111 = _3676;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3659 <= _1573;
        else
            _3659 <= _111;
    end
    assign _3950 = _1121[6:6];
    assign _3952 = _3950 ? _3659 : _1573;
    assign _3693 = _3680 + _2702;
    assign _3689 = _3680 == _3390;
    assign _3690 = ~ _3689;
    assign _3687 = _1121[7:7];
    assign _3691 = _3687 & _3690;
    assign _3694 = _3691 ? _3693 : _3680;
    assign _3684 = _1121[7:7];
    assign _3685 = ~ _3684;
    assign _3682 = f_changed[7:7];
    assign _3681 = f_chg_now[7:7];
    assign _3683 = _3681 & _3682;
    assign _3686 = _3683 & _3685;
    assign _3696 = _3686 ? _2702 : _3694;
    assign _3677 = _488 == _1729;
    assign _3697 = _3677 ? _3696 : _3680;
    assign _112 = _3697;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3680 <= _1573;
        else
            _3680 <= _112;
    end
    assign _3947 = _1121[7:7];
    assign _3949 = _3947 ? _3680 : _1573;
    assign _3953 = _3941 ? _3952 : _3949;
    assign _3961 = _3940 ? _3960 : _3953;
    assign _3977 = _3937 ? _3976 : _3961;
    assign _3942 = _1150[7:7];
    assign _3941 = _1150[6:6];
    assign _3943 = _3941 | _3942;
    assign _3939 = _1150[5:5];
    assign _3938 = _1150[4:4];
    assign _3940 = _3938 | _3939;
    assign _3944 = _3940 | _3943;
    assign _3935 = _1150[3:3];
    assign _3934 = _1150[2:2];
    assign _3936 = _3934 | _3935;
    assign _3932 = _1150[1:1];
    assign _3931 = _1150[0:0];
    assign _3933 = _3931 | _3932;
    assign _3937 = _3933 | _3936;
    assign _3945 = _3937 | _3944;
    assign _3978 = _3945 ? _3977 : _1573;
    assign _3715 = _3702 + _2702;
    assign _3711 = _3702 == _3390;
    assign _3712 = ~ _3711;
    assign _3709 = f_changed[0:0];
    assign _3713 = _3709 & _3712;
    assign _3716 = _3713 ? _3715 : _3702;
    assign _3706 = f_changed[0:0];
    assign _3707 = ~ _3706;
    assign _3705 = f_chg_now[0:0];
    assign _3708 = _3705 & _3707;
    assign _3718 = _3708 ? _2702 : _3716;
    assign _3699 = _488 == _1730;
    assign _3704 = _3699 ? _1573 : _3702;
    assign _3698 = _488 == _1729;
    assign _3719 = _3698 ? _3718 : _3704;
    assign _113 = _3719;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3702 <= _1573;
        else
            _3702 <= _113;
    end
    assign _3920 = f_watch[0:0];
    assign _3919 = f_changed[0:0];
    assign _3921 = _3919 & _3920;
    assign _3923 = _3921 ? _3702 : _1573;
    assign _3737 = _3724 + _2702;
    assign _3733 = _3724 == _3390;
    assign _3734 = ~ _3733;
    assign _3731 = f_changed[1:1];
    assign _3735 = _3731 & _3734;
    assign _3738 = _3735 ? _3737 : _3724;
    assign _3728 = f_changed[1:1];
    assign _3729 = ~ _3728;
    assign _3727 = f_chg_now[1:1];
    assign _3730 = _3727 & _3729;
    assign _3740 = _3730 ? _2702 : _3738;
    assign _3721 = _488 == _1730;
    assign _3726 = _3721 ? _1573 : _3724;
    assign _3720 = _488 == _1729;
    assign _3741 = _3720 ? _3740 : _3726;
    assign _114 = _3741;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3724 <= _1573;
        else
            _3724 <= _114;
    end
    assign _3915 = f_watch[1:1];
    assign _3914 = f_changed[1:1];
    assign _3916 = _3914 & _3915;
    assign _3918 = _3916 ? _3724 : _1573;
    assign _3924 = _3918 < _3923;
    assign _3925 = _3924 ? _3923 : _3918;
    assign _3759 = _3746 + _2702;
    assign _3755 = _3746 == _3390;
    assign _3756 = ~ _3755;
    assign _3753 = f_changed[2:2];
    assign _3757 = _3753 & _3756;
    assign _3760 = _3757 ? _3759 : _3746;
    assign _3750 = f_changed[2:2];
    assign _3751 = ~ _3750;
    assign _3749 = f_chg_now[2:2];
    assign _3752 = _3749 & _3751;
    assign _3762 = _3752 ? _2702 : _3760;
    assign _3743 = _488 == _1730;
    assign _3748 = _3743 ? _1573 : _3746;
    assign _3742 = _488 == _1729;
    assign _3763 = _3742 ? _3762 : _3748;
    assign _115 = _3763;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3746 <= _1573;
        else
            _3746 <= _115;
    end
    assign _3908 = f_watch[2:2];
    assign _3907 = f_changed[2:2];
    assign _3909 = _3907 & _3908;
    assign _3911 = _3909 ? _3746 : _1573;
    assign _3781 = _3768 + _2702;
    assign _3777 = _3768 == _3390;
    assign _3778 = ~ _3777;
    assign _3775 = f_changed[3:3];
    assign _3779 = _3775 & _3778;
    assign _3782 = _3779 ? _3781 : _3768;
    assign _3772 = f_changed[3:3];
    assign _3773 = ~ _3772;
    assign _3771 = f_chg_now[3:3];
    assign _3774 = _3771 & _3773;
    assign _3784 = _3774 ? _2702 : _3782;
    assign _3765 = _488 == _1730;
    assign _3770 = _3765 ? _1573 : _3768;
    assign _3764 = _488 == _1729;
    assign _3785 = _3764 ? _3784 : _3770;
    assign _116 = _3785;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3768 <= _1573;
        else
            _3768 <= _116;
    end
    assign _3903 = f_watch[3:3];
    assign _3902 = f_changed[3:3];
    assign _3904 = _3902 & _3903;
    assign _3906 = _3904 ? _3768 : _1573;
    assign _3912 = _3906 < _3911;
    assign _3913 = _3912 ? _3911 : _3906;
    assign _3926 = _3913 < _3925;
    assign _3927 = _3926 ? _3925 : _3913;
    assign _3803 = _3790 + _2702;
    assign _3799 = _3790 == _3390;
    assign _3800 = ~ _3799;
    assign _3797 = f_changed[4:4];
    assign _3801 = _3797 & _3800;
    assign _3804 = _3801 ? _3803 : _3790;
    assign _3794 = f_changed[4:4];
    assign _3795 = ~ _3794;
    assign _3793 = f_chg_now[4:4];
    assign _3796 = _3793 & _3795;
    assign _3806 = _3796 ? _2702 : _3804;
    assign _3787 = _488 == _1730;
    assign _3792 = _3787 ? _1573 : _3790;
    assign _3786 = _488 == _1729;
    assign _3807 = _3786 ? _3806 : _3792;
    assign _117 = _3807;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3790 <= _1573;
        else
            _3790 <= _117;
    end
    assign _3894 = f_watch[4:4];
    assign _3893 = f_changed[4:4];
    assign _3895 = _3893 & _3894;
    assign _3897 = _3895 ? _3790 : _1573;
    assign _3825 = _3812 + _2702;
    assign _3821 = _3812 == _3390;
    assign _3822 = ~ _3821;
    assign _3819 = f_changed[5:5];
    assign _3823 = _3819 & _3822;
    assign _3826 = _3823 ? _3825 : _3812;
    assign _3816 = f_changed[5:5];
    assign _3817 = ~ _3816;
    assign _3815 = f_chg_now[5:5];
    assign _3818 = _3815 & _3817;
    assign _3828 = _3818 ? _2702 : _3826;
    assign _3809 = _488 == _1730;
    assign _3814 = _3809 ? _1573 : _3812;
    assign _3808 = _488 == _1729;
    assign _3829 = _3808 ? _3828 : _3814;
    assign _118 = _3829;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3812 <= _1573;
        else
            _3812 <= _118;
    end
    assign _3889 = f_watch[5:5];
    assign _3888 = f_changed[5:5];
    assign _3890 = _3888 & _3889;
    assign _3892 = _3890 ? _3812 : _1573;
    assign _3898 = _3892 < _3897;
    assign _3899 = _3898 ? _3897 : _3892;
    assign _3847 = _3834 + _2702;
    assign _3843 = _3834 == _3390;
    assign _3844 = ~ _3843;
    assign _3841 = f_changed[6:6];
    assign _3845 = _3841 & _3844;
    assign _3848 = _3845 ? _3847 : _3834;
    assign _3838 = f_changed[6:6];
    assign _3839 = ~ _3838;
    assign _3837 = f_chg_now[6:6];
    assign _3840 = _3837 & _3839;
    assign _3850 = _3840 ? _2702 : _3848;
    assign _3831 = _488 == _1730;
    assign _3836 = _3831 ? _1573 : _3834;
    assign _3830 = _488 == _1729;
    assign _3851 = _3830 ? _3850 : _3836;
    assign _119 = _3851;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3834 <= _1573;
        else
            _3834 <= _119;
    end
    assign _3882 = f_watch[6:6];
    assign _3881 = f_changed[6:6];
    assign _3883 = _3881 & _3882;
    assign _3885 = _3883 ? _3834 : _1573;
    assign _3869 = _3856 + _2702;
    assign _3865 = _3856 == _3390;
    assign _3866 = ~ _3865;
    assign _3863 = f_changed[7:7];
    assign _3867 = _3863 & _3866;
    assign _3870 = _3867 ? _3869 : _3856;
    assign _3860 = f_changed[7:7];
    assign _3861 = ~ _3860;
    assign _3859 = f_chg_now[7:7];
    assign _3862 = _3859 & _3861;
    assign _3872 = _3862 ? _2702 : _3870;
    assign _3853 = _488 == _1730;
    assign _3858 = _3853 ? _1573 : _3856;
    assign _3852 = _488 == _1729;
    assign _3873 = _3852 ? _3872 : _3858;
    assign _120 = _3873;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3856 <= _1573;
        else
            _3856 <= _120;
    end
    assign _3877 = f_watch[7:7];
    assign _3876 = f_changed[7:7];
    assign _3878 = _3876 & _3877;
    assign _3880 = _3878 ? _3856 : _1573;
    assign _3886 = _3880 < _3885;
    assign _3887 = _3886 ? _3885 : _3880;
    assign _3900 = _3887 < _3899;
    assign _3901 = _3900 ? _3899 : _3887;
    assign _3928 = _3901 < _3927;
    assign _3929 = _3928 ? _3927 : _3901;
    assign _3930 = f_unexp_now ? _3929 : _1573;
    assign _3979 = f_amb_now ? _3978 : _3930;
    assign _3874 = ts_reg[2:0];
    assign _3980 = _3874 < _3979;
    assign _3983 = _3980 ? ts_hi_m1 : _3981;
    assign _3985 = { _3983,
                     _3984 };
    assign _3986 = { _3985,
                     _617,
                     _3110,
                     f_pins_s };
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3989 <= _4051;
        else
            _3989 <= _3986;
    end
    assign _121 = _3989;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4013 <= _4051;
        else
            if (_4012)
                _4013 <= _121;
    end
    assign _4006 = _4004 + _2702;
    assign _3996 = _122 + _2500;
    assign _3994 = _122 - _2500;
    assign _3997 = _3510 ? _3996 : _3994;
    assign _2906 = _122 == _2465;
    assign _3509 = ~ _2906;
    assign _3510 = _323 & _3509;
    assign _3992 = _3510 ^ _3991;
    assign _3998 = _3992 ? _3997 : _122;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4001 <= _2505;
        else
            _4001 <= _3998;
    end
    assign _122 = _4001;
    assign _3500 = _122 == _2505;
    assign _3990 = ~ _3500;
    assign _124 = host_vlog_pop;
    assign _3991 = _124 & _3990;
    assign _4007 = _3991 ? _4006 : _4004;
    assign _125 = _4007;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4004 <= _1573;
        else
            _4004 <= _125;
    end
    always @* begin
        case (_4004)
        0:
            _4056 = _4013;
        1:
            _4056 = _4019;
        2:
            _4056 = _4025;
        3:
            _4056 = _4031;
        4:
            _4056 = _4037;
        5:
            _4056 = _4043;
        6:
            _4056 = _4049;
        default:
            _4056 = _4055;
        endcase
    end
    assign _4268 = 5'b11111;
    assign _4269 = _128 == _4268;
    assign _4270 = _4062 & _4269;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4271 <= _1738;
        else
            if (_4270)
                _4271 <= _326;
    end
    assign _4262 = 5'b11110;
    assign _4263 = _128 == _4262;
    assign _4264 = _4062 & _4263;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4265 <= _1738;
        else
            if (_4264)
                _4265 <= _326;
    end
    assign _4256 = 5'b11101;
    assign _4257 = _128 == _4256;
    assign _4258 = _4062 & _4257;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4259 <= _1738;
        else
            if (_4258)
                _4259 <= _326;
    end
    assign _4250 = 5'b11100;
    assign _4251 = _128 == _4250;
    assign _4252 = _4062 & _4251;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4253 <= _1738;
        else
            if (_4252)
                _4253 <= _326;
    end
    assign _4244 = 5'b11011;
    assign _4245 = _128 == _4244;
    assign _4246 = _4062 & _4245;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4247 <= _1738;
        else
            if (_4246)
                _4247 <= _326;
    end
    assign _4238 = 5'b11010;
    assign _4239 = _128 == _4238;
    assign _4240 = _4062 & _4239;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4241 <= _1738;
        else
            if (_4240)
                _4241 <= _326;
    end
    assign _4232 = 5'b11001;
    assign _4233 = _128 == _4232;
    assign _4234 = _4062 & _4233;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4235 <= _1738;
        else
            if (_4234)
                _4235 <= _326;
    end
    assign _4226 = 5'b11000;
    assign _4227 = _128 == _4226;
    assign _4228 = _4062 & _4227;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4229 <= _1738;
        else
            if (_4228)
                _4229 <= _326;
    end
    assign _4220 = 5'b10111;
    assign _4221 = _128 == _4220;
    assign _4222 = _4062 & _4221;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4223 <= _1738;
        else
            if (_4222)
                _4223 <= _326;
    end
    assign _4214 = 5'b10110;
    assign _4215 = _128 == _4214;
    assign _4216 = _4062 & _4215;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4217 <= _1738;
        else
            if (_4216)
                _4217 <= _326;
    end
    assign _4208 = 5'b10101;
    assign _4209 = _128 == _4208;
    assign _4210 = _4062 & _4209;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4211 <= _1738;
        else
            if (_4210)
                _4211 <= _326;
    end
    assign _4202 = 5'b10100;
    assign _4203 = _128 == _4202;
    assign _4204 = _4062 & _4203;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4205 <= _1738;
        else
            if (_4204)
                _4205 <= _326;
    end
    assign _4196 = 5'b10011;
    assign _4197 = _128 == _4196;
    assign _4198 = _4062 & _4197;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4199 <= _1738;
        else
            if (_4198)
                _4199 <= _326;
    end
    assign _4190 = 5'b10010;
    assign _4191 = _128 == _4190;
    assign _4192 = _4062 & _4191;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4193 <= _1738;
        else
            if (_4192)
                _4193 <= _326;
    end
    assign _4184 = 5'b10001;
    assign _4185 = _128 == _4184;
    assign _4186 = _4062 & _4185;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4187 <= _1738;
        else
            if (_4186)
                _4187 <= _326;
    end
    assign _4178 = 5'b10000;
    assign _4179 = _128 == _4178;
    assign _4180 = _4062 & _4179;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4181 <= _1738;
        else
            if (_4180)
                _4181 <= _326;
    end
    assign _4172 = 5'b01111;
    assign _4173 = _128 == _4172;
    assign _4174 = _4062 & _4173;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4175 <= _1738;
        else
            if (_4174)
                _4175 <= _326;
    end
    assign _4166 = 5'b01110;
    assign _4167 = _128 == _4166;
    assign _4168 = _4062 & _4167;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4169 <= _1738;
        else
            if (_4168)
                _4169 <= _326;
    end
    assign _4160 = 5'b01101;
    assign _4161 = _128 == _4160;
    assign _4162 = _4062 & _4161;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4163 <= _1738;
        else
            if (_4162)
                _4163 <= _326;
    end
    assign _4154 = 5'b01100;
    assign _4155 = _128 == _4154;
    assign _4156 = _4062 & _4155;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4157 <= _1738;
        else
            if (_4156)
                _4157 <= _326;
    end
    assign _4148 = 5'b01011;
    assign _4149 = _128 == _4148;
    assign _4150 = _4062 & _4149;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4151 <= _1738;
        else
            if (_4150)
                _4151 <= _326;
    end
    assign _4142 = 5'b01010;
    assign _4143 = _128 == _4142;
    assign _4144 = _4062 & _4143;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4145 <= _1738;
        else
            if (_4144)
                _4145 <= _326;
    end
    assign _4136 = 5'b01001;
    assign _4137 = _128 == _4136;
    assign _4138 = _4062 & _4137;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4139 <= _1738;
        else
            if (_4138)
                _4139 <= _326;
    end
    assign _4130 = 5'b01000;
    assign _4131 = _128 == _4130;
    assign _4132 = _4062 & _4131;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4133 <= _1738;
        else
            if (_4132)
                _4133 <= _326;
    end
    assign _4124 = 5'b00111;
    assign _4125 = _128 == _4124;
    assign _4126 = _4062 & _4125;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4127 <= _1738;
        else
            if (_4126)
                _4127 <= _326;
    end
    assign _4118 = 5'b00110;
    assign _4119 = _128 == _4118;
    assign _4120 = _4062 & _4119;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4121 <= _1738;
        else
            if (_4120)
                _4121 <= _326;
    end
    assign _4112 = 5'b00101;
    assign _4113 = _128 == _4112;
    assign _4114 = _4062 & _4113;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4115 <= _1738;
        else
            if (_4114)
                _4115 <= _326;
    end
    assign _4106 = 5'b00100;
    assign _4107 = _128 == _4106;
    assign _4108 = _4062 & _4107;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4109 <= _1738;
        else
            if (_4108)
                _4109 <= _326;
    end
    assign _4100 = 5'b00011;
    assign _4101 = _128 == _4100;
    assign _4102 = _4062 & _4101;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4103 <= _1738;
        else
            if (_4102)
                _4103 <= _326;
    end
    assign _4094 = 5'b00010;
    assign _4095 = _128 == _4094;
    assign _4096 = _4062 & _4095;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4097 <= _1738;
        else
            if (_4096)
                _4097 <= _326;
    end
    assign _4089 = _128 == _3489;
    assign _4090 = _4062 & _4089;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4091 <= _1738;
        else
            if (_4090)
                _4091 <= _326;
    end
    assign _4069 = f_rx_rc[4:0];
    assign _4070 = _4068 + _4069;
    assign _4064 = _128 + _3489;
    assign _4065 = _4062 ? _4064 : _128;
    assign _4071 = _324 ? _4070 : _4065;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4074 <= _3487;
        else
            _4074 <= _4071;
    end
    assign _128 = _4074;
    assign _4083 = _128 == _3487;
    assign _4084 = _4062 & _4083;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4085 <= _1738;
        else
            if (_4084)
                _4085 <= _326;
    end
    assign _4078 = _4068 + _3489;
    assign _4079 = _4076 ? _4078 : _4068;
    assign _129 = _4079;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4068 <= _3487;
        else
            _4068 <= _129;
    end
    always @* begin
        case (_4068)
        0:
            _4272 = _4085;
        1:
            _4272 = _4091;
        2:
            _4272 = _4097;
        3:
            _4272 = _4103;
        4:
            _4272 = _4109;
        5:
            _4272 = _4115;
        6:
            _4272 = _4121;
        7:
            _4272 = _4127;
        8:
            _4272 = _4133;
        9:
            _4272 = _4139;
        10:
            _4272 = _4145;
        11:
            _4272 = _4151;
        12:
            _4272 = _4157;
        13:
            _4272 = _4163;
        14:
            _4272 = _4169;
        15:
            _4272 = _4175;
        16:
            _4272 = _4181;
        17:
            _4272 = _4187;
        18:
            _4272 = _4193;
        19:
            _4272 = _4199;
        20:
            _4272 = _4205;
        21:
            _4272 = _4211;
        22:
            _4272 = _4217;
        23:
            _4272 = _4223;
        24:
            _4272 = _4229;
        25:
            _4272 = _4235;
        26:
            _4272 = _4241;
        27:
            _4272 = _4247;
        28:
            _4272 = _4253;
        29:
            _4272 = _4259;
        30:
            _4272 = _4265;
        default:
            _4272 = _4271;
        endcase
    end
    assign _4273 = 32'b00000000000000000000000000000001;
    assign _4274 = ts_reg + _4273;
    assign _133 = _4274;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            ts_reg <= _3106;
        else
            ts_reg <= _133;
    end
    assign _3112 = 2'b00;
    assign _3108 = { _3091,
                     f_unexp_now };
    assign _3110 = f_amb_now ? _3112 : _3108;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3113 <= _3112;
        else
            _3113 <= _3110;
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3103 <= _1565;
        else
            _3103 <= f_viol_now;
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3116 <= _3112;
        else
            _3116 <= f_winner;
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3077 <= _1565;
        else
            _3077 <= _1708;
    end
    assign _4275 = _594[60:60];
    assign _4276 = f_in_eval & _4275;
    assign _4277 = ~ _1763;
    assign _4349 = _146 & _3012;
    assign _4350 = ~ _4349;
    assign _4299 = _633[23:16];
    assign _4298 = _594[23:16];
    assign _4300 = _619 ? _4299 : _4298;
    assign _4296 = _1144[86:79];
    assign _4295 = _1138[86:79];
    assign _4294 = _1132[86:79];
    assign _4293 = _504[86:79];
    always @* begin
        case (f_winner)
        0:
            _4297 = _4293;
        1:
            _4297 = _4294;
        2:
            _4297 = _4295;
        default:
            _4297 = _4296;
        endcase
    end
    assign _4301 = f_entry_now ? _4300 : _4297;
    assign _4302 = _4301 & f_a_mask;
    assign _4291 = ~ f_a_mask;
    assign _4292 = f_poe & _4291;
    assign _4303 = _4292 | _4302;
    assign _4343 = _4303 | _4342;
    assign _4344 = _4281 ? _4343 : f_poe;
    assign _4346 = _473 ? _1738 : _4344;
    assign _4348 = _3070 ? _1738 : _4346;
    assign _143 = _4348;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_poe <= _1738;
        else
            f_poe <= _143;
    end
    assign _4351 = f_poe & _4350;
    assign _146 = host_open_drain;
    assign _6806 = ~ _146;
    assign _3010 = f_lane1_out & _3004;
    assign _3009 = ~ f_lane1_out;
    assign _3007 = ~ f_lane0_out;
    assign _3008 = _3007 & _3004;
    assign _3006 = f_lane0_out & _3004;
    assign _3005 = ~ f_lane0_out;
    assign _3004 = f_pout[0:0];
    assign _3003 = _483[2:0];
    always @* begin
        case (_3003)
        0:
            _3011 = _3004;
        1:
            _3011 = f_lane0_out;
        2:
            _3011 = _3005;
        3:
            _3011 = _3006;
        4:
            _3011 = _3008;
        5:
            _3011 = f_lane1_out;
        6:
            _3011 = _3009;
        default:
            _3011 = _3010;
        endcase
    end
    assign _3001 = f_lane1_out & _2995;
    assign _3000 = ~ f_lane1_out;
    assign _2998 = ~ f_lane0_out;
    assign _2999 = _2998 & _2995;
    assign _2997 = f_lane0_out & _2995;
    assign _2996 = ~ f_lane0_out;
    assign _2995 = f_pout[1:1];
    assign _2994 = _483[5:3];
    always @* begin
        case (_2994)
        0:
            _3002 = _2995;
        1:
            _3002 = f_lane0_out;
        2:
            _3002 = _2996;
        3:
            _3002 = _2997;
        4:
            _3002 = _2999;
        5:
            _3002 = f_lane1_out;
        6:
            _3002 = _3000;
        default:
            _3002 = _3001;
        endcase
    end
    assign _2992 = f_lane1_out & _2986;
    assign _2991 = ~ f_lane1_out;
    assign _2989 = ~ f_lane0_out;
    assign _2990 = _2989 & _2986;
    assign _2988 = f_lane0_out & _2986;
    assign _2987 = ~ f_lane0_out;
    assign _2986 = f_pout[2:2];
    assign _2985 = _483[8:6];
    always @* begin
        case (_2985)
        0:
            _2993 = _2986;
        1:
            _2993 = f_lane0_out;
        2:
            _2993 = _2987;
        3:
            _2993 = _2988;
        4:
            _2993 = _2990;
        5:
            _2993 = f_lane1_out;
        6:
            _2993 = _2991;
        default:
            _2993 = _2992;
        endcase
    end
    assign _2983 = f_lane1_out & _2977;
    assign _2982 = ~ f_lane1_out;
    assign _2980 = ~ f_lane0_out;
    assign _2981 = _2980 & _2977;
    assign _2979 = f_lane0_out & _2977;
    assign _2978 = ~ f_lane0_out;
    assign _2977 = f_pout[3:3];
    assign _2976 = _483[11:9];
    always @* begin
        case (_2976)
        0:
            _2984 = _2977;
        1:
            _2984 = f_lane0_out;
        2:
            _2984 = _2978;
        3:
            _2984 = _2979;
        4:
            _2984 = _2981;
        5:
            _2984 = f_lane1_out;
        6:
            _2984 = _2982;
        default:
            _2984 = _2983;
        endcase
    end
    assign _2974 = f_lane1_out & _2968;
    assign _2973 = ~ f_lane1_out;
    assign _2971 = ~ f_lane0_out;
    assign _2972 = _2971 & _2968;
    assign _2970 = f_lane0_out & _2968;
    assign _2969 = ~ f_lane0_out;
    assign _2968 = f_pout[4:4];
    assign _2967 = _483[14:12];
    always @* begin
        case (_2967)
        0:
            _2975 = _2968;
        1:
            _2975 = f_lane0_out;
        2:
            _2975 = _2969;
        3:
            _2975 = _2970;
        4:
            _2975 = _2972;
        5:
            _2975 = f_lane1_out;
        6:
            _2975 = _2973;
        default:
            _2975 = _2974;
        endcase
    end
    assign _2965 = f_lane1_out & _2959;
    assign _2964 = ~ f_lane1_out;
    assign _2962 = ~ f_lane0_out;
    assign _2963 = _2962 & _2959;
    assign _2961 = f_lane0_out & _2959;
    assign _2960 = ~ f_lane0_out;
    assign _2959 = f_pout[5:5];
    assign _2958 = _483[17:15];
    always @* begin
        case (_2958)
        0:
            _2966 = _2959;
        1:
            _2966 = f_lane0_out;
        2:
            _2966 = _2960;
        3:
            _2966 = _2961;
        4:
            _2966 = _2963;
        5:
            _2966 = f_lane1_out;
        6:
            _2966 = _2964;
        default:
            _2966 = _2965;
        endcase
    end
    assign _2956 = f_lane1_out & _2950;
    assign _2955 = ~ f_lane1_out;
    assign _2953 = ~ f_lane0_out;
    assign _2954 = _2953 & _2950;
    assign _2952 = f_lane0_out & _2950;
    assign _2951 = ~ f_lane0_out;
    assign _2950 = f_pout[6:6];
    assign _2949 = _483[20:18];
    always @* begin
        case (_2949)
        0:
            _2957 = _2950;
        1:
            _2957 = f_lane0_out;
        2:
            _2957 = _2951;
        3:
            _2957 = _2952;
        4:
            _2957 = _2954;
        5:
            _2957 = f_lane1_out;
        6:
            _2957 = _2955;
        default:
            _2957 = _2956;
        endcase
    end
    assign _2947 = f_lane1_out & _2941;
    assign _2946 = ~ f_lane1_out;
    assign _2944 = ~ f_lane0_out;
    assign _2945 = _2944 & _2941;
    assign _2943 = f_lane0_out & _2941;
    assign _2942 = ~ f_lane0_out;
    assign _6797 = _6796[3:0];
    assign _6799 = { _6797,
                     _2505 };
    assign _6793 = _6792[5:0];
    assign _6795 = { _6793,
                     _3112 };
    assign _6789 = f_tx_sr[6:0];
    assign _6791 = { _6789,
                     _1565 };
    assign _6788 = f_w_tx_pin[0:0];
    assign _6792 = _6788 ? _6791 : f_tx_sr;
    assign _6787 = f_w_tx_pin[1:1];
    assign _6796 = _6787 ? _6795 : _6792;
    assign _6786 = f_w_tx_pin[2:2];
    assign _6800 = _6786 ? _6799 : _6796;
    assign _6801 = _6800 & _4342;
    assign _4338 = _4337[3:0];
    assign _4340 = { _4338,
                     _2505 };
    assign _4334 = _4333[5:0];
    assign _4336 = { _4334,
                     _3112 };
    assign _4330 = _4329[6:0];
    assign _4332 = { _4330,
                     _1565 };
    assign _4327 = 8'b00001111;
    assign _4326 = 8'b00000011;
    always @* begin
        case (_4324)
        0:
            _4329 = _2800;
        1:
            _4329 = _4326;
        2:
            _4329 = _4327;
        default:
            _4329 = _1736;
        endcase
    end
    assign _4319 = f_w_tx_pin[0:0];
    assign _4333 = _4319 ? _4332 : _4329;
    assign _4318 = f_w_tx_pin[1:1];
    assign _4337 = _4318 ? _4336 : _4333;
    assign _4317 = f_w_tx_pin[2:2];
    assign _4341 = _4317 ? _4340 : _4337;
    assign _4304 = ~ f_entry_now;
    assign f_a_tx_en = _4304 & _4309;
    assign _4342 = f_a_tx_en ? _4341 : _1738;
    assign _6784 = ~ _4342;
    assign _6779 = _633[15:8];
    assign _6778 = _594[15:8];
    assign _6780 = _619 ? _6779 : _6778;
    assign _6776 = _1144[78:71];
    assign _6775 = _1138[78:71];
    assign _6774 = _1132[78:71];
    assign _6773 = _504[78:71];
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
    assign _4288 = _633[7:0];
    assign _4287 = _594[7:0];
    assign _4289 = _619 ? _4288 : _4287;
    assign _4285 = _1144[70:63];
    assign _4284 = _1138[70:63];
    assign _4283 = _1132[70:63];
    assign _4282 = _504[70:63];
    always @* begin
        case (f_winner)
        0:
            _4286 = _4282;
        1:
            _4286 = _4283;
        2:
            _4286 = _4284;
        default:
            _4286 = _4285;
        endcase
    end
    assign f_a_mask = f_entry_now ? _4289 : _4286;
    assign _6771 = ~ f_a_mask;
    assign _6772 = f_pout & _6771;
    assign _6783 = _6772 | _6782;
    assign _6785 = _6783 & _6784;
    assign _6802 = _6785 | _6801;
    assign _4279 = _1073 == _3112;
    assign f_drive = _4279 | _1075;
    assign _4281 = f_act_en & f_drive;
    assign _6803 = _4281 ? _6802 : f_pout;
    assign _3067 = { gnd,
                     _458 };
    assign _3068 = _3067 < _1786;
    assign _3065 = { gnd,
                     _156 };
    assign _3066 = _3065 < _1786;
    assign _3069 = _3066 & _3068;
    assign _148 = host_crc_expect;
    assign _6764 = 32'b11111111111111111111111111111111;
    assign _4463 = 32'b11101101101110001000001100100000;
    assign _4461 = _4455[31:1];
    assign _4462 = { _1565,
                     _4461 };
    assign _4464 = _4462 ^ _4463;
    assign _4458 = _4455[31:1];
    assign _4459 = { _1565,
                     _4458 };
    assign _4451 = _4445[31:1];
    assign _4452 = { _1565,
                     _4451 };
    assign _4454 = _4452 ^ _4463;
    assign _4448 = _4445[31:1];
    assign _4449 = { _1565,
                     _4448 };
    assign _4441 = _4435[31:1];
    assign _4442 = { _1565,
                     _4441 };
    assign _4444 = _4442 ^ _4463;
    assign _4438 = _4435[31:1];
    assign _4439 = { _1565,
                     _4438 };
    assign _4431 = _4425[31:1];
    assign _4432 = { _1565,
                     _4431 };
    assign _4434 = _4432 ^ _4463;
    assign _4428 = _4425[31:1];
    assign _4429 = { _1565,
                     _4428 };
    assign _4421 = _4415[31:1];
    assign _4422 = { _1565,
                     _4421 };
    assign _4424 = _4422 ^ _4463;
    assign _4418 = _4415[31:1];
    assign _4419 = { _1565,
                     _4418 };
    assign _4411 = _4405[31:1];
    assign _4412 = { _1565,
                     _4411 };
    assign _4414 = _4412 ^ _4463;
    assign _4408 = _4405[31:1];
    assign _4409 = { _1565,
                     _4408 };
    assign _4401 = _4395[31:1];
    assign _4402 = { _1565,
                     _4401 };
    assign _4404 = _4402 ^ _4463;
    assign _4398 = _4395[31:1];
    assign _4399 = { _1565,
                     _4398 };
    assign _4391 = _4385[31:1];
    assign _4392 = { _1565,
                     _4391 };
    assign _4394 = _4392 ^ _4463;
    assign _4388 = _4385[31:1];
    assign _4389 = { _1565,
                     _4388 };
    assign _4382 = _274[127:120];
    assign _4381 = _274[119:112];
    assign _4380 = _274[111:104];
    assign _4379 = _274[103:96];
    assign _4378 = _274[95:88];
    assign _4377 = _274[87:80];
    assign _4376 = _274[79:72];
    assign _4375 = _274[71:64];
    assign _4374 = _274[63:56];
    assign _4373 = _274[55:48];
    assign _4372 = _274[47:40];
    assign _4371 = _274[39:32];
    assign _4370 = _274[31:24];
    assign _4369 = _274[23:16];
    assign _4368 = _274[15:8];
    assign _4367 = _274[7:0];
    assign _4364 = f_sw_cnt[3:0];
    assign _4366 = _4364 - _2500;
    always @* begin
        case (_4366)
        0:
            _4383 = _4367;
        1:
            _4383 = _4368;
        2:
            _4383 = _4369;
        3:
            _4383 = _4370;
        4:
            _4383 = _4371;
        5:
            _4383 = _4372;
        6:
            _4383 = _4373;
        7:
            _4383 = _4374;
        8:
            _4383 = _4375;
        9:
            _4383 = _4376;
        10:
            _4383 = _4377;
        11:
            _4383 = _4378;
        12:
            _4383 = _4379;
        13:
            _4383 = _4380;
        14:
            _4383 = _4381;
        default:
            _4383 = _4382;
        endcase
    end
    assign _4363 = 24'b000000000000000000000000;
    assign _4384 = { _4363,
                     _4383 };
    assign _4361 = f_sw_cnt == _1580;
    assign _4362 = ~ _4361;
    assign _4466 = _4362 ? _4465 : _4359;
    assign _4359 = _4354 ? _6764 : _4357;
    assign _4467 = f_sweeping ? _4466 : _4359;
    assign _149 = _4467;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4357 <= _6764;
        else
            _4357 <= _149;
    end
    assign _4385 = _4357 ^ _4384;
    assign _4386 = _4385[0:0];
    assign _4395 = _4386 ? _4394 : _4389;
    assign _4396 = _4395[0:0];
    assign _4405 = _4396 ? _4404 : _4399;
    assign _4406 = _4405[0:0];
    assign _4415 = _4406 ? _4414 : _4409;
    assign _4416 = _4415[0:0];
    assign _4425 = _4416 ? _4424 : _4419;
    assign _4426 = _4425[0:0];
    assign _4435 = _4426 ? _4434 : _4429;
    assign _4436 = _4435[0:0];
    assign _4445 = _4436 ? _4444 : _4439;
    assign _4446 = _4445[0:0];
    assign _4455 = _4446 ? _4454 : _4449;
    assign _4456 = _4455[0:0];
    assign _4465 = _4456 ? _4464 : _4459;
    assign _6765 = _4465 ^ _6764;
    assign f_sw_match = _6765 == _148;
    assign _6767 = f_sw_last ? f_sw_match : _6763;
    assign _6769 = _6751 ? _1565 : _6767;
    assign _6758 = f_store_we | _152;
    assign _6759 = _6758 | f_spec_we;
    assign _6761 = _6759 ? _1565 : f_image_valid;
    assign _6763 = _4354 ? _1565 : _6761;
    assign _4470 = 13'b0000000000001;
    assign _4471 = f_sw_cnt + _4470;
    assign _4469 = _4354 ? _1580 : f_sw_cnt;
    assign _4472 = f_sweeping ? _4471 : _4469;
    assign _150 = _4472;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_sw_cnt <= _1580;
        else
            f_sw_cnt <= _150;
    end
    assign f_sw_last = f_sw_cnt == _1788;
    assign _6754 = f_sw_last ? _1565 : _6747;
    assign _152 = host_crc_expect_we;
    assign _6748 = _480 | _446;
    assign _6749 = _6748 | _152;
    assign _6750 = _6749 | f_spec_we;
    assign _6751 = f_sweeping & _6750;
    assign _6756 = _6751 ? _1565 : _6754;
    assign _4353 = ~ f_sweeping;
    assign _6740 = f_entry_now ? _1730 : _488;
    assign _6736 = _6665 ? _1729 : _488;
    assign _6727 = f_policy == _3023;
    assign _6729 = _6727 ? _3112 : _488;
    assign _6726 = f_policy == _1730;
    assign _6731 = _6726 ? _1729 : _6729;
    assign _6725 = f_policy == _3112;
    assign _6733 = _6725 ? _3112 : _6731;
    assign _6734 = f_viol_now ? _6733 : _488;
    assign _1703 = f_chgmask3 & f_multi_eff;
    assign _1705 = _1703 == _1738;
    assign _1696 = _1651 == _1562;
    assign _1691 = 16'b0000000000000000;
    assign _1692 = _1651 == _1691;
    assign _1693 = _1692 & _1673;
    assign _1690 = _1613 == _1647;
    assign _1694 = _1690 | _1693;
    assign _1697 = _1612 ? _1696 : _1694;
    assign _1687 = _1102[3:0];
    assign _1689 = _1687 == _2505;
    assign _1698 = _1689 | _1697;
    assign _1685 = _1651 == _1562;
    assign _1681 = _1651 == _1691;
    assign _1682 = _1681 & _1673;
    assign _1679 = _1613 == _1647;
    assign _1683 = _1679 | _1682;
    assign _1686 = _1612 ? _1685 : _1683;
    assign _1677 = _1631 == _1562;
    assign _1672 = { _1580,
                     f_adjage3 };
    assign _1673 = _1610 < _1672;
    assign _1670 = _1631 == _1691;
    assign _1674 = _1670 & _1673;
    assign _1668 = _1613 == _1628;
    assign _1675 = _1668 | _1674;
    assign _1678 = _1612 ? _1677 : _1675;
    assign _1667 = _1144[104:103];
    always @* begin
        case (_1667)
        0:
            _1699 = vdd;
        1:
            _1699 = _1678;
        2:
            _1699 = _1686;
        default:
            _1699 = _1698;
        endcase
    end
    assign _1666 = ~ _1075;
    assign _1700 = _1666 | _1699;
    assign _1651 = _1144[57:42];
    assign _1653 = _1651 == _1562;
    assign _1646 = 17'b00000000000000000;
    assign _1641 = _1509[73:58];
    assign _1639 = _274[73:58];
    assign _1638 = _493[73:58];
    assign _1636 = f_beat_r == _2672;
    assign _1637 = f_in_fetch & _1636;
    assign _1640 = _1637 ? _1639 : _1638;
    assign _1642 = _563 ? _1641 : _1640;
    assign _1643 = { gnd,
                     _1642 };
    assign _1644 = _1643 + _1624;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1647 <= _1646;
        else
            _1647 <= _1644;
    end
    assign _1648 = _1647 < _1613;
    assign _1649 = ~ _1648;
    assign _1631 = _1144[41:26];
    assign _1633 = _1631 == _1691;
    assign _1623 = 14'b00000000000000;
    assign _1624 = { _1623,
                     _1549 };
    assign _1620 = _1509[57:42];
    assign _1618 = _274[57:42];
    assign _1617 = _493[57:42];
    assign _1615 = f_beat_r == _2672;
    assign _1616 = f_in_fetch & _1615;
    assign _1619 = _1616 ? _1618 : _1617;
    assign _1621 = _563 ? _1620 : _1619;
    assign _1622 = { gnd,
                     _1621 };
    assign _1625 = _1622 + _1624;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1628 <= _1646;
        else
            _1628 <= _1625;
    end
    assign _1613 = { gnd,
                     _1610 };
    assign _1629 = _1613 < _1628;
    assign _1630 = ~ _1629;
    assign _1634 = _1630 | _1633;
    assign _1650 = _1634 & _1649;
    assign _1555 = _1144[25:24];
    always @* begin
        case (_1555)
        0:
            _1610 = f_clk0;
        1:
            _1610 = _547;
        2:
            _1610 = _550;
        default:
            _1610 = _550;
        endcase
    end
    assign _1612 = _1610 == _1562;
    assign _1654 = _1612 ? _1653 : _1650;
    assign _1604 = f_changed_all & f_chgmask3;
    assign _1606 = _1604 == _1738;
    assign _1607 = ~ _1606;
    assign _1603 = f_chgmask3 == _1738;
    assign _1608 = _1603 | _1607;
    assign _1597 = _1144[7:0];
    assign _1595 = _1144[15:8];
    assign _1596 = f_pins_s ^ _1595;
    assign _1598 = _1596 & _1597;
    assign _1600 = _1598 == _1738;
    assign _1601 = f_valid3 & _1600;
    assign _1609 = _1601 & _1608;
    assign _1655 = _1609 & _1654;
    assign _1665 = _1655 & _1664;
    assign _1701 = _1665 & _1700;
    assign _1702 = f_in_eval & _1701;
    assign _1706 = _1702 & _1705;
    assign f_fire3 = _1706 & _1159;
    assign _1124 = f_chgmask0 & f_multi_eff;
    assign _1126 = _1124 == _1738;
    assign _1112 = _960 == _1562;
    assign _1108 = _960 == _1691;
    assign _1109 = _1108 & _1086;
    assign _1106 = _555 == _956;
    assign _1110 = _1106 | _1109;
    assign _1113 = _553 ? _1112 : _1110;
    assign _1103 = _1102[3:0];
    assign _1105 = _1103 == _2505;
    assign _1114 = _1105 | _1113;
    assign _1098 = _960 == _1562;
    assign _1094 = _960 == _1691;
    assign _1095 = _1094 & _1086;
    assign _1092 = _555 == _956;
    assign _1096 = _1092 | _1095;
    assign _1099 = _553 ? _1098 : _1096;
    assign _1090 = _940 == _1562;
    assign _1085 = { _1580,
                     f_adjage0 };
    assign _1086 = _551 < _1085;
    assign _1080 = _940 == _1691;
    assign _1087 = _1080 & _1086;
    assign _1078 = _555 == _937;
    assign _1088 = _1078 | _1087;
    assign _1091 = _553 ? _1090 : _1088;
    assign _1077 = _504[104:103];
    always @* begin
        case (_1077)
        0:
            _1115 = vdd;
        1:
            _1115 = _1091;
        2:
            _1115 = _1099;
        default:
            _1115 = _1114;
        endcase
    end
    assign _1076 = ~ _1075;
    assign _1116 = _1076 | _1115;
    assign _960 = _504[57:42];
    assign _962 = _960 == _1562;
    assign _950 = f_shadow0[121:106];
    assign _948 = _274[121:106];
    assign _947 = _502[121:106];
    assign _945 = f_beat_r == _2702;
    assign _946 = f_in_fetch & _945;
    assign _949 = _946 ? _948 : _947;
    assign _951 = _563 ? _950 : _949;
    assign _952 = { gnd,
                    _951 };
    assign _953 = _952 + _933;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _956 <= _1646;
        else
            _956 <= _953;
    end
    assign _957 = _956 < _555;
    assign _958 = ~ _957;
    assign _940 = _504[41:26];
    assign _942 = _940 == _1691;
    assign _933 = { _1623,
                    _932 };
    assign _573 = f_shadow0[105:90];
    assign _568 = _274[105:90];
    assign _567 = _502[105:90];
    assign _565 = f_beat_r == _2702;
    assign _566 = f_in_fetch & _565;
    assign _569 = _566 ? _568 : _567;
    assign _574 = _563 ? _573 : _569;
    assign _575 = { gnd,
                    _574 };
    assign _934 = _575 + _933;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _937 <= _1646;
        else
            _937 <= _934;
    end
    assign _555 = { gnd,
                    _551 };
    assign _938 = _555 < _937;
    assign _939 = ~ _938;
    assign _943 = _939 | _942;
    assign _959 = _943 & _958;
    assign _541 = _504[25:24];
    always @* begin
        case (_541)
        0:
            _551 = f_clk0;
        1:
            _551 = _547;
        2:
            _551 = _550;
        default:
            _551 = _550;
        endcase
    end
    assign _553 = _551 == _1562;
    assign _963 = _553 ? _962 : _959;
    assign _535 = f_changed_all & f_chgmask0;
    assign _537 = _535 == _1738;
    assign _538 = ~ _537;
    assign _521 = f_chgmask0 == _1738;
    assign _539 = _521 | _538;
    assign _514 = _504[7:0];
    assign _512 = _504[15:8];
    assign _513 = f_pins_s ^ _512;
    assign _515 = _513 & _514;
    assign _517 = _515 == _1738;
    assign _492 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6715 = f_beat_r == _2672;
    assign _6716 = _6715 ? _274 : _493;
    assign _6707 = f_beat_r + _2702;
    assign _6709 = _619 ? _1573 : _6707;
    assign _6703 = _6665 ? _1573 : f_beat_r;
    assign _6698 = f_policy == _1730;
    assign _6700 = _6698 ? _1573 : f_beat_r;
    assign _3094 = f_changed_all & f_watch;
    assign _3096 = _3094 == _1738;
    assign _3097 = ~ _3096;
    assign _3092 = ~ _1708;
    assign _3093 = f_in_eval & _3092;
    assign f_unexp_now = _3093 & _3097;
    assign _4476 = ~ f_amb_now;
    assign _4477 = _3091 & _4476;
    assign _4479 = _4477 ? _3331 : _4475;
    assign _4480 = _1708 ? _4475 : _4479;
    assign _4475 = f_act_en ? _1565 : _3089;
    assign _4473 = _488 == _1730;
    assign _4481 = _4473 ? _4480 : _4475;
    assign _153 = _4481;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _3089 <= _1565;
        else
            _3089 <= _153;
    end
    assign _3090 = ~ _3089;
    assign _6692 = { _1580,
                     _5409 };
    assign _6688 = _599 & f_tick;
    assign _6687 = 15'b000000000000000;
    assign _6689 = { _6687,
                     _6688 };
    assign _6684 = 16'b0000000000000001;
    assign _6685 = f_clk0 + _6684;
    assign _6681 = f_clk0 == _1562;
    assign _6682 = ~ _6681;
    assign _6683 = f_tick & _6682;
    assign _6686 = _6683 ? _6685 : f_clk0;
    assign _6678 = f_ent_rst[0:0];
    assign _6679 = f_pre_fix & _6678;
    assign _6690 = _6679 ? _6689 : _6686;
    assign _6676 = f_a_rst[0:0];
    assign _625 = f_pf_got == _3396;
    assign _629 = _625 & f_pf_infl;
    assign _623 = f_pf_got[2:2];
    assign _630 = _623 | _629;
    assign _618 = f_pf_loc == _617;
    assign _613 = 6'b000000;
    assign _4530 = _4529 ? _4525 : f_pf_loc;
    assign _154 = _4530;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pf_loc <= _613;
        else
            f_pf_loc <= _154;
    end
    assign _4522 = _4504 ? _4483 : _4487;
    assign _4521 = _4507 ? _4492 : _4497;
    assign _4523 = _4518 ? _4522 : _4521;
    assign _4519 = _4507 | _4509;
    assign _4518 = _4504 | _4505;
    assign _4520 = _4518 | _4519;
    assign _4524 = _4520 ? _4523 : _4497;
    assign _4515 = _4486 ? _4483 : _4487;
    assign _4514 = _4495 ? _4492 : _4497;
    assign _4516 = _4511 ? _4515 : _4514;
    assign _4512 = _4495 | _4500;
    assign _4511 = _4486 | _4490;
    assign _4513 = _4511 | _4512;
    assign _4517 = _4513 ? _4516 : _4497;
    assign _1659 = _1144[62:62];
    assign _1658 = _1656 == _2505;
    assign _1660 = _1658 & _1659;
    assign _1661 = _1660 & f_tx_last;
    assign _1662 = ~ _1661;
    assign _1656 = _1144[61:58];
    always @* begin
        case (_1656)
        0:
            _1663 = _1662;
        1:
            _1663 = _979;
        2:
            _1663 = _983;
        3:
            _1663 = _987;
        4:
            _1663 = f_tx_empty;
        5:
            _1663 = _991;
        6:
            _1663 = f_flag6;
        7:
            _1663 = _1031;
        8:
            _1663 = _1036;
        9:
            _1663 = _1039;
        10:
            _1663 = _1042;
        11:
            _1663 = _1045;
        12:
            _1663 = _1050;
        13:
            _1663 = _1053;
        14:
            _1663 = _1064;
        default:
            _1663 = _1067;
        endcase
    end
    assign _1664 = _1663 ^ _1659;
    assign _4509 = _4500 & _1664;
    assign _4507 = _4495 & _1446;
    assign _4505 = _4490 & _1280;
    assign _968 = _504[62:62];
    assign _967 = _965 == _2505;
    assign _969 = _967 & _968;
    assign _973 = _969 & f_tx_last;
    assign _974 = ~ _973;
    assign _965 = _504[61:58];
    always @* begin
        case (_965)
        0:
            _1068 = _974;
        1:
            _1068 = _979;
        2:
            _1068 = _983;
        3:
            _1068 = _987;
        4:
            _1068 = f_tx_empty;
        5:
            _1068 = _991;
        6:
            _1068 = f_flag6;
        7:
            _1068 = _1031;
        8:
            _1068 = _1036;
        9:
            _1068 = _1039;
        10:
            _1068 = _1042;
        11:
            _1068 = _1045;
        12:
            _1068 = _1050;
        13:
            _1068 = _1053;
        14:
            _1068 = _1064;
        default:
            _1068 = _1067;
        endcase
    end
    assign _1069 = _1068 ^ _968;
    assign _4504 = _4486 & _1069;
    assign _4506 = _4504 | _4505;
    assign _4508 = _4506 | _4507;
    assign _4510 = _4508 | _4509;
    assign _4525 = _4510 ? _4524 : _4517;
    assign _4526 = _4525 == f_pf_loc;
    assign _4527 = ~ _4526;
    assign _4503 = ~ f_pf_on;
    assign _4528 = _4503 | _4527;
    assign _4498 = _4497 == _617;
    assign _4499 = ~ _4498;
    assign _4500 = f_valid3 & _4499;
    assign _4493 = _4492 == _617;
    assign _4494 = ~ _4493;
    assign _4495 = f_valid2 & _4494;
    assign _4488 = _4487 == _617;
    assign _4489 = ~ _4488;
    assign _4490 = f_valid1 & _4489;
    assign _156 = host_start_loc;
    assign _4497 = _1144[110:105];
    assign _4492 = _1138[110:105];
    assign _4487 = _1132[110:105];
    assign _1488 = f_chgmask2 & f_multi_eff;
    assign _1490 = _1488 == _1738;
    assign _1481 = _1433 == _1562;
    assign _1477 = _1433 == _1691;
    assign _1478 = _1477 & _1458;
    assign _1475 = _1346 == _1429;
    assign _1479 = _1475 | _1478;
    assign _1482 = _1345 ? _1481 : _1479;
    assign _1472 = _1102[3:0];
    assign _1474 = _1472 == _2505;
    assign _1483 = _1474 | _1482;
    assign _1470 = _1433 == _1562;
    assign _1466 = _1433 == _1691;
    assign _1467 = _1466 & _1458;
    assign _1464 = _1346 == _1429;
    assign _1468 = _1464 | _1467;
    assign _1471 = _1345 ? _1470 : _1468;
    assign _1462 = _1413 == _1562;
    assign _1457 = { _1580,
                     f_adjage2 };
    assign _1458 = _1343 < _1457;
    assign _1452 = _1413 == _1691;
    assign _1459 = _1452 & _1458;
    assign _1450 = _1346 == _1410;
    assign _1460 = _1450 | _1459;
    assign _1463 = _1345 ? _1462 : _1460;
    assign _1449 = _1138[104:103];
    always @* begin
        case (_1449)
        0:
            _1484 = vdd;
        1:
            _1484 = _1463;
        2:
            _1484 = _1471;
        default:
            _1484 = _1483;
        endcase
    end
    assign _1448 = ~ _1075;
    assign _1485 = _1448 | _1484;
    assign _1441 = _1138[62:62];
    assign _1440 = _1438 == _2505;
    assign _1442 = _1440 & _1441;
    assign _1443 = _1442 & f_tx_last;
    assign _1444 = ~ _1443;
    assign _1438 = _1138[61:58];
    always @* begin
        case (_1438)
        0:
            _1445 = _1444;
        1:
            _1445 = _979;
        2:
            _1445 = _983;
        3:
            _1445 = _987;
        4:
            _1445 = f_tx_empty;
        5:
            _1445 = _991;
        6:
            _1445 = f_flag6;
        7:
            _1445 = _1031;
        8:
            _1445 = _1036;
        9:
            _1445 = _1039;
        10:
            _1445 = _1042;
        11:
            _1445 = _1045;
        12:
            _1445 = _1050;
        13:
            _1445 = _1053;
        14:
            _1445 = _1064;
        default:
            _1445 = _1067;
        endcase
    end
    assign _1446 = _1445 ^ _1441;
    assign _1433 = _1138[57:42];
    assign _1435 = _1433 == _1562;
    assign _1423 = f_shadow2[89:74];
    assign _1421 = _274[89:74];
    assign _1420 = _496[89:74];
    assign _1418 = f_beat_r == _3396;
    assign _1419 = f_in_fetch & _1418;
    assign _1422 = _1419 ? _1421 : _1420;
    assign _1424 = _563 ? _1423 : _1422;
    assign _1425 = { gnd,
                     _1424 };
    assign _1426 = _1425 + _1406;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1429 <= _1646;
        else
            _1429 <= _1426;
    end
    assign _1430 = _1429 < _1346;
    assign _1431 = ~ _1430;
    assign _1413 = _1138[41:26];
    assign _1415 = _1413 == _1691;
    assign _1406 = { _1623,
                     _1405 };
    assign _1356 = f_shadow2[73:58];
    assign _1351 = _274[73:58];
    assign _1350 = _496[73:58];
    assign _1348 = f_beat_r == _3396;
    assign _1349 = f_in_fetch & _1348;
    assign _1352 = _1349 ? _1351 : _1350;
    assign _1357 = _563 ? _1356 : _1352;
    assign _1358 = { gnd,
                     _1357 };
    assign _1407 = _1358 + _1406;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1410 <= _1646;
        else
            _1410 <= _1407;
    end
    assign _1346 = { gnd,
                     _1343 };
    assign _1411 = _1346 < _1410;
    assign _1412 = ~ _1411;
    assign _1416 = _1412 | _1415;
    assign _1432 = _1416 & _1431;
    assign _1342 = _1138[25:24];
    always @* begin
        case (_1342)
        0:
            _1343 = f_clk0;
        1:
            _1343 = _547;
        2:
            _1343 = _550;
        default:
            _1343 = _550;
        endcase
    end
    assign _1345 = _1343 == _1562;
    assign _1436 = _1345 ? _1435 : _1432;
    assign _1336 = f_changed_all & f_chgmask2;
    assign _1338 = _1336 == _1738;
    assign _1339 = ~ _1338;
    assign _1335 = f_chgmask2 == _1738;
    assign _1340 = _1335 | _1339;
    assign _1329 = _1138[7:0];
    assign _1327 = _1138[15:8];
    assign _1328 = f_pins_s ^ _1327;
    assign _1330 = _1328 & _1329;
    assign _1332 = _1330 == _1738;
    assign _1333 = f_valid2 & _1332;
    assign _1341 = _1333 & _1340;
    assign _1437 = _1341 & _1436;
    assign _1447 = _1437 & _1446;
    assign _1486 = _1447 & _1485;
    assign _1487 = f_in_eval & _1486;
    assign _1491 = _1487 & _1490;
    assign f_fire2 = _1491 & _1159;
    assign _1495 = f_fire2 ? _1730 : _3023;
    assign _1158 = f_policy == _1729;
    assign f_valid3 = _1144[111:111];
    assign _1148 = f_valid3 ? f_chgmask3 : _1738;
    assign f_valid2 = _1138[111:111];
    assign _1142 = f_valid2 ? f_chgmask2 : _1738;
    assign _1136 = f_valid1 ? f_chgmask1 : _1738;
    assign _1130 = f_valid0 ? f_chgmask0 : _1738;
    assign _1131 = f_watch | _1130;
    assign _1137 = _1131 | _1136;
    assign _1143 = _1137 | _1142;
    assign f_relevant = _1143 | _1148;
    assign _1150 = f_multi_eff & f_relevant;
    assign _1152 = _1150 == _1738;
    assign _1153 = ~ _1152;
    assign f_amb_now = f_in_eval & _1153;
    assign _1155 = ~ f_amb_now;
    assign _1159 = _1155 | _1158;
    assign _1122 = f_changed & f_chg_now;
    assign _4535 = f_changed & f_chg_now;
    assign _4536 = _1121 | _4535;
    assign _4532 = _488 == _1730;
    assign _4534 = _4532 ? _1738 : _1121;
    assign _4531 = _488 == _1729;
    assign _4537 = _4531 ? _4536 : _4534;
    assign _4539 = _3070 ? _1738 : _4537;
    assign _157 = _4539;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1121 <= _1738;
        else
            _1121 <= _157;
    end
    assign f_multi_eff = _1121 | _1122;
    assign _1322 = f_chgmask1 & f_multi_eff;
    assign _1324 = _1322 == _1738;
    assign _1315 = _1267 == _1562;
    assign _1311 = _1267 == _1691;
    assign _1312 = _1311 & _1292;
    assign _1309 = _1180 == _1263;
    assign _1313 = _1309 | _1312;
    assign _1316 = _1179 ? _1315 : _1313;
    assign _1100 = 16'b1010110011100001;
    assign _4544 = _1102[10:10];
    assign _4543 = _1102[12:12];
    assign _4545 = _4543 ^ _4544;
    assign _4542 = _1102[13:13];
    assign _4546 = _4542 ^ _4545;
    assign _4541 = _1102[15:15];
    assign _4547 = _4541 ^ _4546;
    assign _4540 = _1102[14:0];
    assign _4548 = { _4540,
                     _4547 };
    assign _158 = _4548;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1102 <= _1100;
        else
            _1102 <= _158;
    end
    assign _1306 = _1102[3:0];
    assign _1308 = _1306 == _2505;
    assign _1317 = _1308 | _1316;
    assign _1304 = _1267 == _1562;
    assign _1300 = _1267 == _1691;
    assign _1301 = _1300 & _1292;
    assign _1298 = _1180 == _1263;
    assign _1302 = _1298 | _1301;
    assign _1305 = _1179 ? _1304 : _1302;
    assign _1296 = _1247 == _1562;
    assign _1291 = { _1580,
                     f_adjage1 };
    assign _1292 = _1177 < _1291;
    assign _1286 = _1247 == _1691;
    assign _1293 = _1286 & _1292;
    assign _1284 = _1180 == _1244;
    assign _1294 = _1284 | _1293;
    assign _1297 = _1179 ? _1296 : _1294;
    assign _1283 = _1132[104:103];
    always @* begin
        case (_1283)
        0:
            _1318 = vdd;
        1:
            _1318 = _1297;
        2:
            _1318 = _1305;
        default:
            _1318 = _1317;
        endcase
    end
    assign _160 = host_role;
    assign _4549 = _3070 ? _160 : _1073;
    assign _161 = _4549;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1073 <= _3112;
        else
            _1073 <= _161;
    end
    assign _1075 = _1073 == _1730;
    assign _1282 = ~ _1075;
    assign _1319 = _1282 | _1318;
    assign _4553 = _2762 ? _3331 : _4551;
    assign _4551 = _2728 ? _3331 : _1067;
    assign _4554 = _1983 ? _4553 : _4551;
    assign _4556 = _2713 ? _1565 : _4554;
    assign _4558 = _2711 ? _1565 : _4556;
    assign _162 = _4558;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1067 <= _1565;
        else
            _1067 <= _162;
    end
    assign _5056 = _4577[7:0];
    assign _5057 = _5056 == _4855;
    assign _5022 = _4577[7:0];
    assign _5023 = _5022 + _4855;
    assign _5024 = { _1738,
                     _5023 };
    assign _5018 = 16'b1010000000000001;
    assign _5016 = _5010[15:1];
    assign _5017 = { _1565,
                     _5016 };
    assign _5019 = _5017 ^ _5018;
    assign _5013 = _5010[15:1];
    assign _5014 = { _1565,
                     _5013 };
    assign _5006 = _5000[15:1];
    assign _5007 = { _1565,
                     _5006 };
    assign _5009 = _5007 ^ _5018;
    assign _5003 = _5000[15:1];
    assign _5004 = { _1565,
                     _5003 };
    assign _4996 = _4990[15:1];
    assign _4997 = { _1565,
                     _4996 };
    assign _4999 = _4997 ^ _5018;
    assign _4993 = _4990[15:1];
    assign _4994 = { _1565,
                     _4993 };
    assign _4986 = _4980[15:1];
    assign _4987 = { _1565,
                     _4986 };
    assign _4989 = _4987 ^ _5018;
    assign _4983 = _4980[15:1];
    assign _4984 = { _1565,
                     _4983 };
    assign _4976 = _4970[15:1];
    assign _4977 = { _1565,
                     _4976 };
    assign _4979 = _4977 ^ _5018;
    assign _4973 = _4970[15:1];
    assign _4974 = { _1565,
                     _4973 };
    assign _4966 = _4960[15:1];
    assign _4967 = { _1565,
                     _4966 };
    assign _4969 = _4967 ^ _5018;
    assign _4963 = _4960[15:1];
    assign _4964 = { _1565,
                     _4963 };
    assign _4956 = _4950[15:1];
    assign _4957 = { _1565,
                     _4956 };
    assign _4959 = _4957 ^ _5018;
    assign _4953 = _4950[15:1];
    assign _4954 = { _1565,
                     _4953 };
    assign _4946 = _4940[15:1];
    assign _4947 = { _1565,
                     _4946 };
    assign _4949 = _4947 ^ _5018;
    assign _4943 = _4940[15:1];
    assign _4944 = { _1565,
                     _4943 };
    assign _4939 = { _1738,
                     _4855 };
    assign _4940 = _4577 ^ _4939;
    assign _4941 = _4940[0:0];
    assign _4950 = _4941 ? _4949 : _4944;
    assign _4951 = _4950[0:0];
    assign _4960 = _4951 ? _4959 : _4954;
    assign _4961 = _4960[0:0];
    assign _4970 = _4961 ? _4969 : _4964;
    assign _4971 = _4970[0:0];
    assign _4980 = _4971 ? _4979 : _4974;
    assign _4981 = _4980[0:0];
    assign _4990 = _4981 ? _4989 : _4984;
    assign _4991 = _4990[0:0];
    assign _5000 = _4991 ? _4999 : _4994;
    assign _5001 = _5000[0:0];
    assign _5010 = _5001 ? _5009 : _5004;
    assign _5011 = _5010[0:0];
    assign _5020 = _5011 ? _5019 : _5014;
    assign _4934 = 8'b00000111;
    assign _4931 = _4926[6:0];
    assign _4933 = { _4931,
                     _1565 };
    assign _4935 = _4933 ^ _4934;
    assign _4928 = _4926[6:0];
    assign _4930 = { _4928,
                     _1565 };
    assign _4921 = _4916[6:0];
    assign _4923 = { _4921,
                     _1565 };
    assign _4925 = _4923 ^ _4934;
    assign _4918 = _4916[6:0];
    assign _4920 = { _4918,
                     _1565 };
    assign _4911 = _4906[6:0];
    assign _4913 = { _4911,
                     _1565 };
    assign _4915 = _4913 ^ _4934;
    assign _4908 = _4906[6:0];
    assign _4910 = { _4908,
                     _1565 };
    assign _4901 = _4896[6:0];
    assign _4903 = { _4901,
                     _1565 };
    assign _4905 = _4903 ^ _4934;
    assign _4898 = _4896[6:0];
    assign _4900 = { _4898,
                     _1565 };
    assign _4891 = _4886[6:0];
    assign _4893 = { _4891,
                     _1565 };
    assign _4895 = _4893 ^ _4934;
    assign _4888 = _4886[6:0];
    assign _4890 = { _4888,
                     _1565 };
    assign _4881 = _4876[6:0];
    assign _4883 = { _4881,
                     _1565 };
    assign _4885 = _4883 ^ _4934;
    assign _4878 = _4876[6:0];
    assign _4880 = { _4878,
                     _1565 };
    assign _4871 = _4866[6:0];
    assign _4873 = { _4871,
                     _1565 };
    assign _4875 = _4873 ^ _4934;
    assign _4868 = _4866[6:0];
    assign _4870 = { _4868,
                     _1565 };
    assign _4861 = _4856[6:0];
    assign _4863 = { _4861,
                     _1565 };
    assign _4865 = _4863 ^ _4934;
    assign _4858 = _4856[6:0];
    assign _4860 = { _4858,
                     _1565 };
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4854 <= _1738;
        else
            _4854 <= _4851;
    end
    assign _4580 = _168[2:2];
    assign _4855 = _4580 ? _4854 : f_eng_d;
    assign _4579 = _4577[7:0];
    assign _4856 = _4579 ^ _4855;
    assign _4857 = _4856[7:7];
    assign _4866 = _4857 ? _4865 : _4860;
    assign _4867 = _4866[7:7];
    assign _4876 = _4867 ? _4875 : _4870;
    assign _4877 = _4876[7:7];
    assign _4886 = _4877 ? _4885 : _4880;
    assign _4887 = _4886[7:7];
    assign _4896 = _4887 ? _4895 : _4890;
    assign _4897 = _4896[7:7];
    assign _4906 = _4897 ? _4905 : _4900;
    assign _4907 = _4906[7:7];
    assign _4916 = _4907 ? _4915 : _4910;
    assign _4917 = _4916[7:7];
    assign _4926 = _4917 ? _4925 : _4920;
    assign _4927 = _4926[7:7];
    assign _4936 = _4927 ? _4935 : _4930;
    assign _4937 = { _1738,
                     _4936 };
    assign _4573 = _4559 == _1730;
    assign _4576 = _4573 ? _1562 : _1691;
    assign _5028 = _4559 == _3112;
    assign _5030 = _5028 ? _1691 : _4576;
    assign _5026 = _4568 ? _5025 : _2619;
    assign _5031 = _4562 ? _5030 : _5026;
    assign _163 = _5031;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2619 <= _1691;
        else
            _2619 <= _163;
    end
    assign _5047 = _4568 ? _1565 : _4571;
    assign _5043 = f_w_rx_pin[2:2];
    assign _5041 = f_w_rx_op == _3112;
    assign _5042 = _1708 & _5041;
    assign _5044 = _5042 & _5043;
    assign _5039 = _5038 | _324;
    assign _5045 = _5039 | _5044;
    assign _5049 = _5045 ? _3331 : _5047;
    assign _5051 = _4562 ? _1565 : _5049;
    assign _164 = _5051;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4571 <= _1565;
        else
            _4571 <= _164;
    end
    assign _4577 = _4571 ? _4576 : _2619;
    always @* begin
        case (_4559)
        0:
            _5025 = _4577;
        1:
            _5025 = _4937;
        2:
            _5025 = _5020;
        default:
            _5025 = _5024;
        endcase
    end
    assign _5055 = _5025 == _1691;
    assign _5053 = _4559 == _3023;
    assign _5058 = _5053 ? _5057 : _5055;
    assign _4564 = f_act_en & _3301;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4567 <= _1565;
        else
            _4567 <= _4564;
    end
    assign _4563 = _168[2:2];
    assign _4568 = _4563 ? _4567 : f_eng_push;
    assign _5059 = _4568 ? _5058 : _1063;
    assign _4559 = _168[1:0];
    assign _4561 = _4559 == _3112;
    assign _4562 = _3070 | _4561;
    assign _5061 = _4562 ? _1565 : _5059;
    assign _165 = _5061;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1063 <= _1565;
        else
            _1063 <= _165;
    end
    assign _5068 = _5067 ^ _172;
    assign _5069 = _5068 & _170;
    assign _5071 = _5069 == _1691;
    assign _5062 = ~ _346;
    assign _5072 = _5062 & _5071;
    assign _5074 = _5072 ? _3331 : _1060;
    assign _5075 = _1992 ? _5074 : _1060;
    assign _5076 = _2762 ? _1060 : _5075;
    assign _5077 = _1983 ? _5076 : _1060;
    assign _5079 = _2713 ? _1565 : _5077;
    assign _5081 = _2711 ? _1565 : _5079;
    assign _166 = _5081;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1060 <= _1565;
        else
            _1060 <= _166;
    end
    assign _168 = host_crc_cfg;
    assign _1054 = _168[1:0];
    assign _1056 = _1054 == _3112;
    assign _1057 = ~ _1056;
    assign _1064 = _1057 ? _1063 : _1060;
    assign _170 = host_lane1_sync_mask;
    assign _172 = host_lane1_sync;
    assign _5119 = g_crc[31:16];
    assign _5120 = _5119 ^ _172;
    assign _5121 = _5120 & _170;
    assign _5123 = _5121 == _1691;
    assign _5094 = _2753 == _5093;
    assign _5095 = ~ _5094;
    assign _5097 = _5088 ? _5096 : g_crc_bad;
    assign _5098 = _1992 ? _5097 : g_crc_bad;
    assign _5099 = _2762 ? g_crc_bad : _5098;
    assign _5100 = _1983 ? _5099 : g_crc_bad;
    assign _5102 = _2713 ? _1565 : _5100;
    assign _173 = _5102;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_crc_bad <= _1565;
        else
            g_crc_bad <= _173;
    end
    assign _5096 = g_crc_bad | _5095;
    assign _5113 = ~ _5096;
    assign _5111 = 6'b000001;
    assign _5112 = g_left == _5111;
    assign _5114 = _5112 ? _5113 : _1053;
    assign _5115 = _5088 ? _5114 : _1053;
    assign _5116 = _1992 ? _5115 : _1053;
    assign _5117 = _2762 ? _1053 : _5116;
    assign _5118 = _1983 ? _5117 : _1053;
    assign _5106 = ~ _2711;
    assign _5104 = ~ _2713;
    assign _5103 = g_rx_push & _346;
    assign _5105 = _5103 & _5104;
    assign _5107 = _5105 & _5106;
    assign _174 = _5107;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_resid_chk <= _1565;
        else
            g_resid_chk <= _174;
    end
    assign _5124 = g_resid_chk ? _5123 : _5118;
    assign _5126 = _2713 ? _1565 : _5124;
    assign _5128 = _2711 ? _1565 : _5126;
    assign _175 = _5128;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1053 <= _1565;
        else
            _1053 <= _175;
    end
    assign _5132 = _2701 ? _3331 : _5130;
    assign _5130 = _2667 ? _3331 : _1045;
    assign _5133 = _2301 ? _5132 : _5130;
    assign _5135 = _2652 ? _1565 : _5133;
    assign _5137 = _2650 ? _1565 : _5135;
    assign _176 = _5137;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1045 <= _1565;
        else
            _1045 <= _176;
    end
    assign _5144 = _5143 ^ _181;
    assign _5145 = _5144 & _179;
    assign _5147 = _5145 == _1691;
    assign _5138 = ~ _402;
    assign _5148 = _5138 & _5147;
    assign _5150 = _5148 ? _3331 : _1042;
    assign _5151 = _2310 ? _5150 : _1042;
    assign _5152 = _2701 ? _1042 : _5151;
    assign _5153 = _2301 ? _5152 : _1042;
    assign _5155 = _2652 ? _1565 : _5153;
    assign _5157 = _2650 ? _1565 : _5155;
    assign _177 = _5157;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1042 <= _1565;
        else
            _1042 <= _177;
    end
    assign _179 = host_lane0_sync_mask;
    assign _181 = host_lane0_sync;
    assign _5195 = g_crc_0[31:16];
    assign _5196 = _5195 ^ _181;
    assign _5197 = _5196 & _179;
    assign _5199 = _5197 == _1691;
    assign _5170 = _2692 == _5169;
    assign _5171 = ~ _5170;
    assign _5173 = _5164 ? _5172 : g_crc_bad_0;
    assign _5174 = _2310 ? _5173 : g_crc_bad_0;
    assign _5175 = _2701 ? g_crc_bad_0 : _5174;
    assign _5176 = _2301 ? _5175 : g_crc_bad_0;
    assign _5178 = _2652 ? _1565 : _5176;
    assign _182 = _5178;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_crc_bad_0 <= _1565;
        else
            g_crc_bad_0 <= _182;
    end
    assign _5172 = g_crc_bad_0 | _5171;
    assign _5189 = ~ _5172;
    assign _5188 = g_left_0 == _5111;
    assign _5190 = _5188 ? _5189 : _1039;
    assign _5191 = _5164 ? _5190 : _1039;
    assign _5192 = _2310 ? _5191 : _1039;
    assign _5193 = _2701 ? _1039 : _5192;
    assign _5194 = _2301 ? _5193 : _1039;
    assign _5182 = ~ _2650;
    assign _5180 = ~ _2652;
    assign _5179 = g_rx_push_0 & _402;
    assign _5181 = _5179 & _5180;
    assign _5183 = _5181 & _5182;
    assign _183 = _5183;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_resid_chk_0 <= _1565;
        else
            g_resid_chk_0 <= _183;
    end
    assign _5200 = g_resid_chk_0 ? _5199 : _5194;
    assign _5202 = _2652 ? _1565 : _5200;
    assign _5204 = _2650 ? _1565 : _5202;
    assign _184 = _5204;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1039 <= _1565;
        else
            _1039 <= _184;
    end
    assign _186 = host_match_addr;
    assign _1030 = f_rx_sr[7:1];
    assign _1031 = _1030 == _186;
    assign _1026 = _1012[7:7];
    assign _1024 = _1012[6:6];
    assign _1022 = _1012[5:5];
    assign _1020 = _1012[4:4];
    assign _1018 = _1012[3:3];
    assign _1016 = _1012[2:2];
    assign _1014 = _1012[1:1];
    assign _5219 = f_w_rx_op == _1730;
    assign _5217 = f_w_rx_op == _1729;
    assign _5220 = _5217 | _5219;
    assign _5221 = _1708 & _5220;
    assign _5268 = _5221 ? _5267 : _1738;
    assign _5270 = _5215 ? _1738 : _5268;
    assign _187 = _5270;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1012 <= _1738;
        else
            _1012 <= _187;
    end
    assign _1013 = _1012[0:0];
    assign _1015 = _1013 ^ _1014;
    assign _1017 = _1015 ^ _1016;
    assign _1019 = _1017 ^ _1018;
    assign _1021 = _1019 ^ _1020;
    assign _1023 = _1021 ^ _1022;
    assign _1025 = _1023 ^ _1024;
    assign _1027 = _1025 ^ _1026;
    assign _5211 = f_w_rx_pin[1:1];
    assign _5210 = f_w_rx_op == _3023;
    assign _5212 = _5210 & _5211;
    assign _5207 = f_w_rx_pin[2:2];
    assign _5206 = f_w_rx_op == _3112;
    assign _5208 = _5206 & _5207;
    assign _5213 = _5208 | _5212;
    assign _5214 = _1708 & _5213;
    assign _5215 = _3070 | _5214;
    assign _5272 = _5215 ? _1565 : _1028;
    assign _188 = _5272;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1009 <= _1565;
        else
            _1009 <= _188;
    end
    assign _1028 = _1009 ^ _1027;
    assign _1005 = f_rx_sr[7:7];
    assign _1003 = f_rx_sr[6:6];
    assign _1001 = f_rx_sr[5:5];
    assign _999 = f_rx_sr[4:4];
    assign _997 = f_rx_sr[3:3];
    assign _995 = f_rx_sr[2:2];
    assign _993 = f_rx_sr[1:1];
    assign _992 = f_rx_sr[0:0];
    assign _994 = _992 ^ _993;
    assign _996 = _994 ^ _995;
    assign _998 = _996 ^ _997;
    assign _1000 = _998 ^ _999;
    assign _1002 = _1000 ^ _1001;
    assign _1004 = _1002 ^ _1003;
    assign _1006 = _1004 ^ _1005;
    assign _190 = host_par_run;
    assign f_flag6 = _190 ? _1028 : _1006;
    assign _5310 = f_rx_used + _5111;
    assign _5308 = f_rx_used - _5111;
    assign _5311 = _4062 ? _5310 : _5308;
    assign _5304 = f_rx_rc - _5111;
    assign _5305 = _4076 ? _5304 : f_rx_rc;
    assign _5300 = ~ _324;
    assign _5294 = ~ f_eng_push;
    assign _5295 = _5038 & _5294;
    assign _5283 = _5038 & f_eng_push;
    assign _5282 = _5281 | _5038;
    assign _5284 = _2888 ? _5283 : _5282;
    assign _5277 = ~ _2888;
    assign _5278 = _5277 & _5038;
    assign _5285 = f_eng_wait ? _5284 : _5278;
    assign _5274 = ~ f_eng_push;
    assign _5273 = ~ f_eng_wait;
    assign _5275 = _5273 & _5274;
    assign _5276 = _324 | _5275;
    assign _5287 = _5276 ? _1565 : _5285;
    assign _191 = _5287;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5281 <= _1565;
        else
            _5281 <= _191;
    end
    assign _5296 = _5281 | _5295;
    assign _5293 = f_eng_wait & _2888;
    assign _5297 = _5293 & _5296;
    assign _5290 = ~ f_eng_push;
    assign _5291 = _5290 | _2888;
    assign _5034 = f_w_rx_pin[1:1];
    assign _5032 = ~ f_entry_now;
    assign _5033 = _2861 & _5032;
    assign _5035 = _5033 & _5034;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5038 <= _1565;
        else
            _5038 <= _5035;
    end
    assign _5288 = ~ f_eng_wait;
    assign _5289 = _5288 & _5038;
    assign _5292 = _5289 & _5291;
    assign _5298 = _5292 | _5297;
    assign _192 = _5298;
    assign _5301 = _192 & _5300;
    assign _5299 = ~ _322;
    assign _5302 = _5299 | _5301;
    assign _5313 = _5302 ? _5312 : _5305;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5316 <= _613;
        else
            _5316 <= _5313;
    end
    assign f_rx_rc = _5316;
    assign _4058 = f_rx_rc == _613;
    assign _4075 = ~ _4058;
    assign _195 = host_rx_pop;
    assign _4076 = _195 & _4075;
    assign _4061 = ~ _324;
    assign _4059 = ~ _991;
    assign _5323 = ~ _5322;
    assign _5319 = f_eng_wait | f_eng_push;
    assign _5317 = _2807 | _2810;
    assign _5318 = _2775 | _5317;
    assign _5320 = _5318 | _5319;
    assign _5324 = _5320 & _5323;
    assign f_rx_push = _5324;
    assign _4060 = f_rx_push & _4059;
    assign _4062 = _4060 & _4061;
    assign _5306 = _4062 ^ _4076;
    assign _5312 = _5306 ? _5311 : f_rx_used;
    assign _5325 = _324 ? _5305 : _5312;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5328 <= _613;
        else
            _5328 <= _5325;
    end
    assign f_rx_used = _5328;
    assign _991 = f_rx_used == _3018;
    assign _987 = f_rx_sr[0:0];
    assign _5348 = f_tx_sr[7:1];
    assign _5349 = { vdd,
                     _5348 };
    assign _5344 = f_tx_sr[7:4];
    assign _5345 = { _2429,
                     _5344 };
    assign _5341 = f_tx_sr[7:2];
    assign _5342 = { _3023,
                     _5341 };
    assign _5338 = f_tx_sr[7:1];
    assign _5339 = { vdd,
                     _5338 };
    assign _4323 = f_w_rx_pin[1:0];
    assign _4321 = f_w_rx_op == _3112;
    assign _4324 = _4321 ? _4323 : _3112;
    always @* begin
        case (_4324)
        0:
            _5347 = _5339;
        1:
            _5347 = _5342;
        2:
            _5347 = _5345;
        default:
            _5347 = _1736;
        endcase
    end
    assign _5350 = f_entry_now ? _5349 : _5347;
    assign _5336 = _4851[7:7];
    assign _5335 = _4851[6:6];
    assign _5334 = _4851[5:5];
    assign _5333 = _4851[4:4];
    assign _5332 = _4851[3:3];
    assign _5331 = _4851[2:2];
    assign _5330 = _4851[1:1];
    assign _5329 = _4851[0:0];
    assign _5337 = { _5329,
                     _5330,
                     _5331,
                     _5332,
                     _5333,
                     _5334,
                     _5335,
                     _5336 };
    assign _4851 = f_tx_empty ? _1736 : _4849;
    always @* begin
        case (f_a_tx_op)
        0:
            _5351 = f_tx_sr;
        1:
            _5351 = _4851;
        2:
            _5351 = _5337;
        default:
            _5351 = _5350;
        endcase
    end
    assign _5352 = f_act_en ? _5351 : f_tx_sr;
    assign _198 = _5352;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tx_sr <= _1738;
        else
            f_tx_sr <= _198;
    end
    assign _983 = f_tx_sr[0:0];
    assign _200 = host_cnt_b;
    assign _5365 = _977 + _2800;
    assign _202 = host_cnt_a;
    assign _204 = host_cnt_updown;
    assign _5366 = _204 ? _5365 : _202;
    assign _5363 = _977 - _2800;
    assign _5359 = _633[30:29];
    assign _5358 = _594[30:29];
    assign _5360 = _619 ? _5359 : _5358;
    assign _5356 = _1144[99:98];
    assign _5355 = _1138[99:98];
    assign _5354 = _1132[99:98];
    assign _5353 = _504[99:98];
    always @* begin
        case (f_winner)
        0:
            _5357 = _5353;
        1:
            _5357 = _5354;
        2:
            _5357 = _5355;
        default:
            _5357 = _5356;
        endcase
    end
    assign _5361 = f_entry_now ? _5360 : _5357;
    always @* begin
        case (_5361)
        0:
            _5367 = _977;
        1:
            _5367 = _5363;
        2:
            _5367 = _5366;
        default:
            _5367 = _200;
        endcase
    end
    assign _5368 = f_act_en ? _5367 : _977;
    assign _205 = _5368;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _977 <= _1738;
        else
            _977 <= _205;
    end
    assign _979 = _977 == _1738;
    assign f_tx_head_mark = _4848[8:8];
    assign _5375 = ~ f_tx_empty;
    assign _5377 = _5375 & f_tx_head_mark;
    assign _5372 = f_a_tx_op == _1730;
    assign _5370 = f_a_tx_op == _1729;
    assign _5373 = _5370 | _5372;
    assign _5374 = f_act_en & _5373;
    assign _5378 = _5374 ? _5377 : f_tx_last;
    assign _206 = _5378;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tx_last <= _1565;
        else
            f_tx_last <= _206;
    end
    assign _1275 = _1132[62:62];
    assign _1274 = _1272 == _2505;
    assign _1276 = _1274 & _1275;
    assign _1277 = _1276 & f_tx_last;
    assign _1278 = ~ _1277;
    assign _1272 = _1132[61:58];
    always @* begin
        case (_1272)
        0:
            _1279 = _1278;
        1:
            _1279 = _979;
        2:
            _1279 = _983;
        3:
            _1279 = _987;
        4:
            _1279 = f_tx_empty;
        5:
            _1279 = _991;
        6:
            _1279 = f_flag6;
        7:
            _1279 = _1031;
        8:
            _1279 = _1036;
        9:
            _1279 = _1039;
        10:
            _1279 = _1042;
        11:
            _1279 = _1045;
        12:
            _1279 = _1050;
        13:
            _1279 = _1053;
        14:
            _1279 = _1064;
        default:
            _1279 = _1067;
        endcase
    end
    assign _1280 = _1279 ^ _1275;
    assign _1267 = _1132[57:42];
    assign _1269 = _1267 == _1562;
    assign _1257 = f_shadow1[105:90];
    assign _1255 = _274[105:90];
    assign _1254 = _499[105:90];
    assign _1252 = f_beat_r == _2671;
    assign _1253 = f_in_fetch & _1252;
    assign _1256 = _1253 ? _1255 : _1254;
    assign _1258 = _563 ? _1257 : _1256;
    assign _1259 = { gnd,
                     _1258 };
    assign _1260 = _1259 + _1240;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1263 <= _1646;
        else
            _1263 <= _1260;
    end
    assign _1264 = _1263 < _1180;
    assign _1265 = ~ _1264;
    assign _1247 = _1132[41:26];
    assign _1249 = _1247 == _1691;
    assign _1240 = { _1623,
                     _1239 };
    assign _1190 = f_shadow1[89:74];
    assign _1185 = _274[89:74];
    assign _1184 = _499[89:74];
    assign _1182 = f_beat_r == _2671;
    assign _1183 = f_in_fetch & _1182;
    assign _1186 = _1183 ? _1185 : _1184;
    assign _1191 = _563 ? _1190 : _1186;
    assign _1192 = { gnd,
                     _1191 };
    assign _1241 = _1192 + _1240;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1244 <= _1646;
        else
            _1244 <= _1241;
    end
    assign _1180 = { gnd,
                     _1177 };
    assign _1245 = _1180 < _1244;
    assign _1246 = ~ _1245;
    assign _1250 = _1246 | _1249;
    assign _1266 = _1250 & _1265;
    assign _5410 = { _1580,
                     _5409 };
    assign _5403 = _599 & f_tick;
    assign _5404 = { _6687,
                     _5403 };
    assign _5400 = _550 + _6684;
    assign _5396 = _550 == _1562;
    assign _5397 = ~ _5396;
    assign _5398 = f_tick & _5397;
    assign _5401 = _5398 ? _5400 : _550;
    assign _5393 = f_ent_rst[2:2];
    assign _5394 = f_pre_fix & _5393;
    assign _5405 = _5394 ? _5404 : _5401;
    assign _5388 = f_a_rst[2:2];
    assign _5389 = f_act_en & _5388;
    assign _5411 = _5389 ? _5410 : _5405;
    assign _5413 = _3070 ? _1691 : _5411;
    assign _207 = _5413;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _550 <= _1691;
        else
            _550 <= _207;
    end
    assign _1541 = _1511[0:0];
    assign _1543 = _1541 ? _925 : _1573;
    assign _1538 = _1511[1:1];
    assign _1540 = _1538 ? _891 : _1573;
    assign _1544 = _1540 < _1543;
    assign _1545 = _1544 ? _1543 : _1540;
    assign _1533 = _1511[2:2];
    assign _1535 = _1533 ? _855 : _1573;
    assign _1530 = _1511[3:3];
    assign _1532 = _1530 ? _821 : _1573;
    assign _1536 = _1532 < _1535;
    assign _1537 = _1536 ? _1535 : _1532;
    assign _1546 = _1537 < _1545;
    assign _1547 = _1546 ? _1545 : _1537;
    assign _1523 = _1511[4:4];
    assign _1525 = _1523 ? _783 : _1573;
    assign _1520 = _1511[5:5];
    assign _1522 = _1520 ? _749 : _1573;
    assign _1526 = _1522 < _1525;
    assign _1527 = _1526 ? _1525 : _1522;
    assign _1515 = _1511[6:6];
    assign _1517 = _1515 ? _713 : _1573;
    assign _5414 = f_pf_got[1:0];
    assign _5416 = _5414 == _3023;
    assign _5417 = f_pf_infl & _5416;
    assign _5418 = _5417 ? _274 : f_shadow3;
    assign _208 = _5418;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_shadow3 <= _492;
        else
            f_shadow3 <= _208;
    end
    assign _1509 = f_pf_infl ? _274 : f_shadow3;
    assign _1510 = _1509[39:32];
    assign _1504 = _274[39:32];
    assign _1503 = _493[39:32];
    assign _1501 = f_beat_r == _2672;
    assign _1502 = f_in_fetch & _1501;
    assign _1505 = _1502 ? _1504 : _1503;
    assign _1511 = _563 ? _1510 : _1505;
    assign _1512 = _1511[7:7];
    assign _1514 = _1512 ? _679 : _1573;
    assign _1518 = _1514 < _1517;
    assign _1519 = _1518 ? _1517 : _1514;
    assign _1528 = _1519 < _1527;
    assign _1529 = _1528 ? _1527 : _1519;
    assign _1548 = _1529 < _1547;
    assign _1549 = _1548 ? _1547 : _1529;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_adjage3 <= _1573;
        else
            f_adjage3 <= _1549;
    end
    assign _1397 = _1367[0:0];
    assign _1399 = _1397 ? _925 : _1573;
    assign _1394 = _1367[1:1];
    assign _1396 = _1394 ? _891 : _1573;
    assign _1400 = _1396 < _1399;
    assign _1401 = _1400 ? _1399 : _1396;
    assign _1389 = _1367[2:2];
    assign _1391 = _1389 ? _855 : _1573;
    assign _1386 = _1367[3:3];
    assign _1388 = _1386 ? _821 : _1573;
    assign _1392 = _1388 < _1391;
    assign _1393 = _1392 ? _1391 : _1388;
    assign _1402 = _1393 < _1401;
    assign _1403 = _1402 ? _1401 : _1393;
    assign _1379 = _1367[4:4];
    assign _1381 = _1379 ? _783 : _1573;
    assign _1376 = _1367[5:5];
    assign _1378 = _1376 ? _749 : _1573;
    assign _1382 = _1378 < _1381;
    assign _1383 = _1382 ? _1381 : _1378;
    assign _1371 = _1367[6:6];
    assign _1373 = _1371 ? _713 : _1573;
    assign _1366 = f_shadow2[55:48];
    assign _1364 = _274[55:48];
    assign _5419 = f_pf_got[1:0];
    assign _5421 = _5419 == _1730;
    assign _5422 = f_pf_infl & _5421;
    assign _5423 = _5422 ? _274 : f_shadow2;
    assign _209 = _5423;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_shadow2 <= _492;
        else
            f_shadow2 <= _209;
    end
    assign _5426 = f_beat_r == _3396;
    assign _5427 = _5426 ? _274 : _496;
    assign _5428 = _563 ? f_shadow2 : _5427;
    assign _5424 = _488 == _1729;
    assign _5429 = _5424 ? _5428 : _496;
    assign _210 = _5429;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _496 <= _492;
        else
            _496 <= _210;
    end
    assign _1363 = _496[55:48];
    assign _1361 = f_beat_r == _3396;
    assign _1362 = f_in_fetch & _1361;
    assign _1365 = _1362 ? _1364 : _1363;
    assign _1367 = _563 ? _1366 : _1365;
    assign _1368 = _1367[7:7];
    assign _1370 = _1368 ? _679 : _1573;
    assign _1374 = _1370 < _1373;
    assign _1375 = _1374 ? _1373 : _1370;
    assign _1384 = _1375 < _1383;
    assign _1385 = _1384 ? _1383 : _1375;
    assign _1404 = _1385 < _1403;
    assign _1405 = _1404 ? _1403 : _1385;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_adjage2 <= _1573;
        else
            f_adjage2 <= _1405;
    end
    assign _1231 = _1201[0:0];
    assign _1233 = _1231 ? _925 : _1573;
    assign _1228 = _1201[1:1];
    assign _1230 = _1228 ? _891 : _1573;
    assign _1234 = _1230 < _1233;
    assign _1235 = _1234 ? _1233 : _1230;
    assign _1223 = _1201[2:2];
    assign _1225 = _1223 ? _855 : _1573;
    assign _1220 = _1201[3:3];
    assign _1222 = _1220 ? _821 : _1573;
    assign _1226 = _1222 < _1225;
    assign _1227 = _1226 ? _1225 : _1222;
    assign _1236 = _1227 < _1235;
    assign _1237 = _1236 ? _1235 : _1227;
    assign _1213 = _1201[4:4];
    assign _1215 = _1213 ? _783 : _1573;
    assign _1210 = _1201[5:5];
    assign _1212 = _1210 ? _749 : _1573;
    assign _1216 = _1212 < _1215;
    assign _1217 = _1216 ? _1215 : _1212;
    assign _1205 = _1201[6:6];
    assign _1207 = _1205 ? _713 : _1573;
    assign _1200 = f_shadow1[71:64];
    assign _1198 = _274[71:64];
    assign _5430 = f_pf_got[1:0];
    assign _5432 = _5430 == _1729;
    assign _5433 = f_pf_infl & _5432;
    assign _5434 = _5433 ? _274 : f_shadow1;
    assign _211 = _5434;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_shadow1 <= _492;
        else
            f_shadow1 <= _211;
    end
    assign _5437 = f_beat_r == _2671;
    assign _5438 = _5437 ? _274 : _499;
    assign _5439 = _563 ? f_shadow1 : _5438;
    assign _5435 = _488 == _1729;
    assign _5440 = _5435 ? _5439 : _499;
    assign _212 = _5440;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _499 <= _492;
        else
            _499 <= _212;
    end
    assign _1197 = _499[71:64];
    assign _1195 = f_beat_r == _2671;
    assign _1196 = f_in_fetch & _1195;
    assign _1199 = _1196 ? _1198 : _1197;
    assign _1201 = _563 ? _1200 : _1199;
    assign _1202 = _1201[7:7];
    assign _1204 = _1202 ? _679 : _1573;
    assign _1208 = _1204 < _1207;
    assign _1209 = _1208 ? _1207 : _1204;
    assign _1218 = _1209 < _1217;
    assign _1219 = _1218 ? _1217 : _1209;
    assign _1238 = _1219 < _1237;
    assign _1239 = _1238 ? _1237 : _1219;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_adjage1 <= _1573;
        else
            f_adjage1 <= _1239;
    end
    assign _922 = _599 & f_tick;
    assign _923 = { _3112,
                    _922 };
    assign _919 = { _3112,
                    f_tick };
    assign _916 = f_tage0 + _2702;
    assign _5442 = _488 == _1730;
    assign _5444 = _5442 ? _1573 : f_tage0;
    assign _5441 = _488 == _1729;
    assign _5445 = _5441 ? _924 : _5444;
    assign _213 = _5445;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage0 <= _1573;
        else
            f_tage0 <= _213;
    end
    assign _911 = f_tage0 == _3390;
    assign _912 = ~ _911;
    assign _906 = f_changed[0:0];
    assign _913 = _906 & _912;
    assign _914 = _913 & f_tick;
    assign _917 = _914 ? _916 : f_tage0;
    assign _903 = f_changed[0:0];
    assign _904 = ~ _903;
    assign _902 = f_chg_now[0:0];
    assign _905 = _902 & _904;
    assign _920 = _905 ? _919 : _917;
    assign _899 = f_changed[0:0];
    assign _898 = f_chg_now[0:0];
    assign _900 = _898 | _899;
    assign _901 = f_pre_fix & _900;
    assign _924 = _901 ? _923 : _920;
    assign _895 = f_changed_all[0:0];
    assign _896 = f_in_fetch & _895;
    assign _925 = _896 ? _924 : _1573;
    assign _893 = _584[0:0];
    assign _926 = _893 ? _925 : _1573;
    assign _888 = _599 & f_tick;
    assign _889 = { _3112,
                    _888 };
    assign _885 = { _3112,
                    f_tick };
    assign _882 = f_tage1 + _2702;
    assign _5447 = _488 == _1730;
    assign _5449 = _5447 ? _1573 : f_tage1;
    assign _5446 = _488 == _1729;
    assign _5450 = _5446 ? _890 : _5449;
    assign _214 = _5450;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage1 <= _1573;
        else
            f_tage1 <= _214;
    end
    assign _877 = f_tage1 == _3390;
    assign _878 = ~ _877;
    assign _872 = f_changed[1:1];
    assign _879 = _872 & _878;
    assign _880 = _879 & f_tick;
    assign _883 = _880 ? _882 : f_tage1;
    assign _869 = f_changed[1:1];
    assign _870 = ~ _869;
    assign _868 = f_chg_now[1:1];
    assign _871 = _868 & _870;
    assign _886 = _871 ? _885 : _883;
    assign _865 = f_changed[1:1];
    assign _864 = f_chg_now[1:1];
    assign _866 = _864 | _865;
    assign _867 = f_pre_fix & _866;
    assign _890 = _867 ? _889 : _886;
    assign _861 = f_changed_all[1:1];
    assign _862 = f_in_fetch & _861;
    assign _891 = _862 ? _890 : _1573;
    assign _859 = _584[1:1];
    assign _892 = _859 ? _891 : _1573;
    assign _927 = _892 < _926;
    assign _928 = _927 ? _926 : _892;
    assign _852 = _599 & f_tick;
    assign _853 = { _3112,
                    _852 };
    assign _849 = { _3112,
                    f_tick };
    assign _846 = f_tage2 + _2702;
    assign _5452 = _488 == _1730;
    assign _5454 = _5452 ? _1573 : f_tage2;
    assign _5451 = _488 == _1729;
    assign _5455 = _5451 ? _854 : _5454;
    assign _215 = _5455;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage2 <= _1573;
        else
            f_tage2 <= _215;
    end
    assign _841 = f_tage2 == _3390;
    assign _842 = ~ _841;
    assign _836 = f_changed[2:2];
    assign _843 = _836 & _842;
    assign _844 = _843 & f_tick;
    assign _847 = _844 ? _846 : f_tage2;
    assign _833 = f_changed[2:2];
    assign _834 = ~ _833;
    assign _832 = f_chg_now[2:2];
    assign _835 = _832 & _834;
    assign _850 = _835 ? _849 : _847;
    assign _829 = f_changed[2:2];
    assign _828 = f_chg_now[2:2];
    assign _830 = _828 | _829;
    assign _831 = f_pre_fix & _830;
    assign _854 = _831 ? _853 : _850;
    assign _825 = f_changed_all[2:2];
    assign _826 = f_in_fetch & _825;
    assign _855 = _826 ? _854 : _1573;
    assign _823 = _584[2:2];
    assign _856 = _823 ? _855 : _1573;
    assign _818 = _599 & f_tick;
    assign _819 = { _3112,
                    _818 };
    assign _815 = { _3112,
                    f_tick };
    assign _812 = f_tage3 + _2702;
    assign _5457 = _488 == _1730;
    assign _5459 = _5457 ? _1573 : f_tage3;
    assign _5456 = _488 == _1729;
    assign _5460 = _5456 ? _820 : _5459;
    assign _216 = _5460;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage3 <= _1573;
        else
            f_tage3 <= _216;
    end
    assign _807 = f_tage3 == _3390;
    assign _808 = ~ _807;
    assign _802 = f_changed[3:3];
    assign _809 = _802 & _808;
    assign _810 = _809 & f_tick;
    assign _813 = _810 ? _812 : f_tage3;
    assign _799 = f_changed[3:3];
    assign _800 = ~ _799;
    assign _798 = f_chg_now[3:3];
    assign _801 = _798 & _800;
    assign _816 = _801 ? _815 : _813;
    assign _795 = f_changed[3:3];
    assign _794 = f_chg_now[3:3];
    assign _796 = _794 | _795;
    assign _797 = f_pre_fix & _796;
    assign _820 = _797 ? _819 : _816;
    assign _791 = f_changed_all[3:3];
    assign _792 = f_in_fetch & _791;
    assign _821 = _792 ? _820 : _1573;
    assign _789 = _584[3:3];
    assign _822 = _789 ? _821 : _1573;
    assign _857 = _822 < _856;
    assign _858 = _857 ? _856 : _822;
    assign _929 = _858 < _928;
    assign _930 = _929 ? _928 : _858;
    assign _780 = _599 & f_tick;
    assign _781 = { _3112,
                    _780 };
    assign _777 = { _3112,
                    f_tick };
    assign _774 = f_tage4 + _2702;
    assign _5462 = _488 == _1730;
    assign _5464 = _5462 ? _1573 : f_tage4;
    assign _5461 = _488 == _1729;
    assign _5465 = _5461 ? _782 : _5464;
    assign _217 = _5465;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage4 <= _1573;
        else
            f_tage4 <= _217;
    end
    assign _769 = f_tage4 == _3390;
    assign _770 = ~ _769;
    assign _764 = f_changed[4:4];
    assign _771 = _764 & _770;
    assign _772 = _771 & f_tick;
    assign _775 = _772 ? _774 : f_tage4;
    assign _761 = f_changed[4:4];
    assign _762 = ~ _761;
    assign _760 = f_chg_now[4:4];
    assign _763 = _760 & _762;
    assign _778 = _763 ? _777 : _775;
    assign _757 = f_changed[4:4];
    assign _756 = f_chg_now[4:4];
    assign _758 = _756 | _757;
    assign _759 = f_pre_fix & _758;
    assign _782 = _759 ? _781 : _778;
    assign _753 = f_changed_all[4:4];
    assign _754 = f_in_fetch & _753;
    assign _783 = _754 ? _782 : _1573;
    assign _751 = _584[4:4];
    assign _784 = _751 ? _783 : _1573;
    assign _746 = _599 & f_tick;
    assign _747 = { _3112,
                    _746 };
    assign _743 = { _3112,
                    f_tick };
    assign _740 = f_tage5 + _2702;
    assign _5467 = _488 == _1730;
    assign _5469 = _5467 ? _1573 : f_tage5;
    assign _5466 = _488 == _1729;
    assign _5470 = _5466 ? _748 : _5469;
    assign _218 = _5470;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage5 <= _1573;
        else
            f_tage5 <= _218;
    end
    assign _735 = f_tage5 == _3390;
    assign _736 = ~ _735;
    assign _730 = f_changed[5:5];
    assign _737 = _730 & _736;
    assign _738 = _737 & f_tick;
    assign _741 = _738 ? _740 : f_tage5;
    assign _727 = f_changed[5:5];
    assign _728 = ~ _727;
    assign _726 = f_chg_now[5:5];
    assign _729 = _726 & _728;
    assign _744 = _729 ? _743 : _741;
    assign _723 = f_changed[5:5];
    assign _722 = f_chg_now[5:5];
    assign _724 = _722 | _723;
    assign _725 = f_pre_fix & _724;
    assign _748 = _725 ? _747 : _744;
    assign _719 = f_changed_all[5:5];
    assign _720 = f_in_fetch & _719;
    assign _749 = _720 ? _748 : _1573;
    assign _717 = _584[5:5];
    assign _750 = _717 ? _749 : _1573;
    assign _785 = _750 < _784;
    assign _786 = _785 ? _784 : _750;
    assign _710 = _599 & f_tick;
    assign _711 = { _3112,
                    _710 };
    assign _707 = { _3112,
                    f_tick };
    assign _704 = f_tage6 + _2702;
    assign _5472 = _488 == _1730;
    assign _5474 = _5472 ? _1573 : f_tage6;
    assign _5471 = _488 == _1729;
    assign _5475 = _5471 ? _712 : _5474;
    assign _219 = _5475;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage6 <= _1573;
        else
            f_tage6 <= _219;
    end
    assign _699 = f_tage6 == _3390;
    assign _700 = ~ _699;
    assign _694 = f_changed[6:6];
    assign _701 = _694 & _700;
    assign _702 = _701 & f_tick;
    assign _705 = _702 ? _704 : f_tage6;
    assign _691 = f_changed[6:6];
    assign _692 = ~ _691;
    assign _690 = f_chg_now[6:6];
    assign _693 = _690 & _692;
    assign _708 = _693 ? _707 : _705;
    assign _687 = f_changed[6:6];
    assign _686 = f_chg_now[6:6];
    assign _688 = _686 | _687;
    assign _689 = f_pre_fix & _688;
    assign _712 = _689 ? _711 : _708;
    assign _683 = f_changed_all[6:6];
    assign _684 = f_in_fetch & _683;
    assign _713 = _684 ? _712 : _1573;
    assign _681 = _584[6:6];
    assign _714 = _681 ? _713 : _1573;
    assign _676 = _599 & f_tick;
    assign _677 = { _3112,
                    _676 };
    assign _673 = { _3112,
                    f_tick };
    assign _670 = f_tage7 + _2702;
    assign _5477 = _488 == _1730;
    assign _5479 = _5477 ? _1573 : f_tage7;
    assign _5476 = _488 == _1729;
    assign _5480 = _5476 ? _678 : _5479;
    assign _220 = _5480;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_tage7 <= _1573;
        else
            f_tage7 <= _220;
    end
    assign _653 = f_tage7 == _3390;
    assign _654 = ~ _653;
    assign _648 = f_changed[7:7];
    assign _655 = _648 & _654;
    assign _668 = _655 & f_tick;
    assign _671 = _668 ? _670 : f_tage7;
    assign _645 = f_changed[7:7];
    assign _646 = ~ _645;
    assign _644 = f_chg_now[7:7];
    assign _647 = _644 & _646;
    assign _674 = _647 ? _673 : _671;
    assign _641 = f_changed[7:7];
    assign _640 = f_chg_now[7:7];
    assign _642 = _640 | _641;
    assign _643 = f_pre_fix & _642;
    assign _678 = _643 ? _677 : _674;
    assign _587 = f_changed_all[7:7];
    assign _588 = f_in_fetch & _587;
    assign _679 = _588 ? _678 : _1573;
    assign _583 = f_shadow0[87:80];
    assign _581 = _274[87:80];
    assign _5487 = f_shadow0[63:0];
    assign _5486 = _502[63:0];
    assign _5488 = _631 ? _5487 : _5486;
    assign _5485 = f_shadow0[127:64];
    assign _5489 = { _5485,
                     _5488 };
    assign _5483 = f_beat_r == _2702;
    assign _5484 = _5483 ? _274 : _502;
    assign _5490 = _563 ? _5489 : _5484;
    assign _5481 = _488 == _1729;
    assign _5491 = _5481 ? _5490 : _502;
    assign _221 = _5491;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _502 <= _492;
        else
            _502 <= _221;
    end
    assign _580 = _502[87:80];
    assign _578 = f_beat_r == _2702;
    assign _579 = f_in_fetch & _578;
    assign _582 = _579 ? _581 : _580;
    assign _584 = _563 ? _583 : _582;
    assign _585 = _584[7:7];
    assign _680 = _585 ? _679 : _1573;
    assign _715 = _680 < _714;
    assign _716 = _715 ? _714 : _680;
    assign _787 = _716 < _786;
    assign _788 = _787 ? _786 : _716;
    assign _931 = _788 < _930;
    assign _932 = _931 ? _930 : _788;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_adjage0 <= _1573;
        else
            f_adjage0 <= _932;
    end
    always @* begin
        case (f_winner)
        0:
            _5407 = f_adjage0;
        1:
            _5407 = f_adjage1;
        2:
            _5407 = f_adjage2;
        default:
            _5407 = f_adjage3;
        endcase
    end
    assign _5409 = f_entry_now ? _1573 : _5407;
    assign _6630 = { _1580,
                     _5409 };
    assign _6626 = _599 & f_tick;
    assign _6627 = { _6687,
                     _6626 };
    assign _6623 = _547 + _6684;
    assign _6619 = _547 == _1562;
    assign _6620 = ~ _6619;
    assign _665 = 9'b111111111;
    assign _666 = _658 == _665;
    assign _663 = 6'b111111;
    assign _662 = _658[5:0];
    assign _664 = _662 == _663;
    assign _657 = 9'b000000000;
    assign _5492 = 9'b000000001;
    assign _5493 = _658 + _5492;
    assign _5495 = _3070 ? _657 : _5493;
    assign _222 = _5495;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _658 <= _657;
        else
            _658 <= _222;
    end
    assign _659 = _658[2:0];
    assign _661 = _659 == _3390;
    always @* begin
        case (_595)
        0:
            f_tick = vdd;
        1:
            f_tick = _661;
        2:
            f_tick = _664;
        default:
            f_tick = _666;
        endcase
    end
    assign _6621 = f_tick & _6620;
    assign _6624 = _6621 ? _6623 : _547;
    assign _5497 = _1708 ? _5383 : _1573;
    assign _5498 = f_in_eval ? _5497 : f_ent_rst;
    assign _5500 = _3070 ? _3390 : _5498;
    assign _223 = _5500;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_ent_rst <= _1573;
        else
            f_ent_rst <= _223;
    end
    assign _6616 = f_ent_rst[1:1];
    assign _634 = _633[63:62];
    assign _636 = _634 == _3112;
    assign _637 = ~ _636;
    assign _632 = _225 & _631;
    assign _638 = _632 & _637;
    assign _595 = _594[63:62];
    assign _597 = _595 == _3112;
    assign _598 = ~ _597;
    assign _592 = f_beat_r == _2671;
    assign _225 = host_pre_entry;
    assign _590 = _225 & f_in_fetch;
    assign _593 = _590 & _592;
    assign _599 = _593 & _598;
    assign f_pre_fix = _599 | _638;
    assign _6617 = f_pre_fix & _6616;
    assign _6628 = _6617 ? _6627 : _6624;
    assign _5506 = f_pf_got + _2702;
    assign _5507 = f_pf_infl ? _5506 : f_pf_got;
    assign _5509 = _4529 ? _1573 : _5507;
    assign _5510 = _5504 ? _1573 : _5509;
    assign _226 = _5510;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pf_got <= _1573;
        else
            f_pf_got <= _226;
    end
    assign _6609 = f_pf_got[1:0];
    assign _6611 = _6609 == _3112;
    assign _6598 = _619 & f_fetch_rd;
    assign _2589 = f_pf_n[2:2];
    assign _2590 = ~ _2589;
    assign _2584 = ~ _2574;
    assign _2581 = f_pkt_tx_req1 | _2562;
    assign _2582 = ~ _2581;
    assign _2578 = f_pkt_tx_req0 | _2536;
    assign _2579 = ~ _2578;
    assign _6594 = f_pkt_gh & _5832;
    assign _6592 = f_pkt_g1 & _2562;
    assign _2532 = ~ _2531;
    assign _2527 = ~ _2526;
    assign _6574 = ~ _434;
    assign _6575 = _439 & _6574;
    assign _6576 = _6575 | _2348;
    assign _6579 = _6576 ? _1729 : _1730;
    assign _6567 = ~ _2370;
    assign _6568 = _2362 & _6567;
    assign _6569 = _1036 | _6568;
    assign _6570 = _6569 | _6559;
    assign _6572 = _6570 ? _1730 : _6566;
    assign _6553 = g_run_0 + _2702;
    assign _6550 = g_run_0 + _2702;
    assign _6546 = vdd == g_last_0;
    assign _6544 = g_run_0 == _1573;
    assign _6545 = ~ _6544;
    assign _6547 = _6545 & _6546;
    assign _6551 = _6547 ? _6550 : _2702;
    assign _6542 = _416 == _1730;
    assign _6554 = _6542 ? _6553 : _6551;
    assign _6555 = _6554 == _236;
    assign _6536 = g_run_0 + _2702;
    assign _6532 = gnd == g_last_0;
    assign _6530 = g_run_0 == _1573;
    assign _6531 = ~ _6530;
    assign _6533 = _6531 & _6532;
    assign _6537 = _6533 ? _6536 : _2702;
    assign _6528 = _416 == _1730;
    assign _6539 = _6528 ? _1573 : _6537;
    assign _6540 = _6539 == _236;
    assign _6556 = _2692 ? _6555 : _6540;
    assign _6557 = _2304 & _6556;
    assign _6558 = ~ _6557;
    assign _6524 = g_left_0 == _5111;
    assign _6522 = g_left_0 == _613;
    assign _6525 = _5164 ? _6524 : _6522;
    assign _6517 = g_cnt_0 + _6684;
    assign _6518 = _6517 == _2323;
    assign _6515 = g_cnt_0 == _2323;
    assign _6519 = _2325 ? _6518 : _6515;
    assign _6513 = ~ _2701;
    assign _6514 = _2301 & _6513;
    assign _6520 = _6514 & _6519;
    assign _6526 = _6520 & _6525;
    assign _6559 = _6526 & _6558;
    assign _6561 = _6559 ? _3023 : _6512;
    assign _6563 = _2701 ? _3112 : _6561;
    assign _6509 = _2370 ? _6507 : _3023;
    assign _6503 = _2148 & _2146;
    assign _6505 = _6503 ? _1730 : g_mode_0;
    assign _6507 = _2350 ? _1730 : _6505;
    assign _6510 = _2362 ? _6509 : _6507;
    assign _5541 = _2370 ? _5540 : _5513;
    assign _5542 = _2362 ? _5541 : _5513;
    assign _227 = _5542;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5513 <= _1565;
        else
            _5513 <= _227;
    end
    assign _5554 = ~ _5540;
    assign _5552 = ~ f_lane0_out;
    assign _5553 = _5540 ? f_lane0_out : _5552;
    always @* begin
        case (_430)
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
    assign _5556 = _2370 ? _5555 : _3331;
    assign _5557 = _2362 ? _5556 : f_lane0_out;
    assign _5549 = ~ _2361;
    assign _5546 = _430 == _1730;
    assign _5543 = ~ _439;
    assign _5544 = _2126 & _5543;
    assign _5547 = _5544 & _5546;
    assign _5548 = _5547 & _2300;
    assign _5550 = _5548 & _5549;
    assign _5558 = _5550 ? _5513 : _5557;
    assign _5560 = _2667 ? _3331 : _5558;
    assign _5562 = _2345 ? _3331 : _5560;
    assign _5564 = _2652 ? _3331 : _5562;
    assign _5566 = _2650 ? _3331 : _5564;
    assign _228 = _5566;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _228;
    end
    assign _2665 = _2139 == f_lane0_out;
    assign _2666 = ~ _2665;
    assign _2659 = _430 == _1730;
    assign _2660 = ~ _2659;
    assign _2656 = ~ _434;
    assign _230 = host_lane0_readback;
    assign _2653 = ~ _439;
    assign _2654 = _2126 & _2653;
    assign _2655 = _2654 & _230;
    assign _2657 = _2655 & _2656;
    assign _2661 = _2657 & _2660;
    assign _2662 = _2661 & _2300;
    assign _2667 = _2662 & _2666;
    assign _6512 = _2667 ? _3112 : _6510;
    assign _2278 = _2272 == _1691;
    assign _2275 = _2193 == _2272;
    assign _2266 = _428[15:2];
    assign _2267 = { _3112,
                     _2266 };
    assign _2263 = _428[15:1];
    assign _2264 = { _1565,
                     _2263 };
    assign _2268 = _2264 + _2267;
    assign _2260 = _428[15:1];
    assign _2261 = { _1565,
                     _2260 };
    assign _2258 = _439 & _2150;
    assign _2269 = _2258 ? _2268 : _2261;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2272 <= _1691;
        else
            _2272 <= _2269;
    end
    assign _2273 = g_ph_0 == _2272;
    assign _2257 = ~ _2256;
    assign _2274 = _2257 & _2273;
    assign _2249 = ~ g_hoff_0;
    assign _2226 = _2223[17:0];
    assign _2222 = 19'b0000000000000000000;
    assign _2220 = _2160 + _2162;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2223 <= _2222;
        else
            _2223 <= _2220;
    end
    assign _2224 = _2223[18:18];
    assign _2225 = ~ _2224;
    assign _2227 = { _2225,
                     _2226 };
    assign _2218 = _2210[17:0];
    assign _2216 = _2210[18:18];
    assign _2217 = ~ _2216;
    assign _2219 = { _2217,
                     _2218 };
    assign _2228 = _2219 < _2227;
    assign _2213 = _2210[17:0];
    assign _2208 = ~ _2188;
    assign _2207 = ~ _2206;
    assign _2209 = _2207 & _2208;
    assign _2203 = { gnd,
                     g_ph_0 };
    assign _2196 = g_ph_0 == _1691;
    assign _2197 = { _2196,
                     _2196 };
    assign _2198 = { _2197,
                     _2197 };
    assign _2199 = { _2198,
                     _2198 };
    assign _2200 = { _2199,
                     _2199 };
    assign _2201 = { _2200,
                     _2196 };
    assign _2194 = { gnd,
                     _2193 };
    assign _2202 = _2194 | _2201;
    assign _2187 = ~ _2186;
    assign _6499 = ~ g_hoff_0;
    assign _6496 = _2148 & _2146;
    assign _6497 = _6496 & _2150;
    assign _6498 = _6497 ? _2186 : g_hoff_0;
    assign _2252 = _2236 < g_ph_0;
    assign _2253 = ~ _2252;
    assign _2193 = g_ph_0 - _6684;
    assign _6482 = g_ph_0 + _6684;
    assign _6483 = _2256 ? _6482 : g_ph_0;
    assign _6484 = _2250 ? _2193 : _6483;
    assign _6486 = _2153 ? _1691 : _6484;
    assign _6488 = _6486 + _6684;
    assign _5598 = _5594 == _1646;
    assign _5590 = { gnd,
                     _428 };
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5593 <= _1646;
        else
            _5593 <= _5590;
    end
    assign _5585 = 17'b00000000000000001;
    assign _5584 = { gnd,
                     _428 };
    assign _5586 = _5584 - _5585;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5589 <= _1646;
        else
            _5589 <= _5586;
    end
    assign _232 = host_lane0_div_frac;
    assign _5602 = { gnd,
                     _232 };
    assign _5604 = _5603[7:0];
    assign _5605 = _5600 ? _5604 : _5575;
    assign _5606 = _5572 ? _5605 : _5575;
    assign _5608 = _2652 ? _1738 : _5606;
    assign _233 = _5608;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5575 <= _1738;
        else
            _5575 <= _233;
    end
    assign _5601 = { gnd,
                     _5575 };
    assign _5603 = _5601 + _5602;
    assign _5609 = _5603[8:8];
    assign _5610 = _5600 ? _5609 : g_extra;
    assign _5611 = _5572 ? _5610 : g_extra;
    assign _5613 = _2652 ? _1565 : _5611;
    assign _234 = _5613;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_extra <= _1565;
        else
            g_extra <= _234;
    end
    assign _5594 = g_extra ? _5593 : _5589;
    assign _5580 = { gnd,
                     g_ph_0 };
    assign _5595 = _5580 == _5594;
    assign _5578 = ~ _2256;
    assign _5577 = ~ _2250;
    assign _5579 = _5577 & _5578;
    assign _5596 = _5579 & _5595;
    assign _5599 = _2153 ? _5598 : _5596;
    assign _5576 = ~ _434;
    assign _5600 = _5576 & _5599;
    assign _6490 = _5600 ? _1691 : _6488;
    assign _5571 = ~ _434;
    assign _6479 = ~ _2412;
    assign _6472 = _2531 ? _3331 : _2526;
    assign _3337 = ~ _3313;
    assign _3307 = g_bitpos_0 == _1573;
    assign _236 = host_lane0_stuff_len;
    assign _6461 = g_run_0 + _2702;
    assign _6462 = _2692 ? _6461 : _1573;
    assign _6457 = g_run_0 + _2702;
    assign _6453 = _2692 == g_last_0;
    assign _6451 = g_run_0 == _1573;
    assign _6452 = ~ _6451;
    assign _6454 = _6452 & _6453;
    assign _6458 = _6454 ? _6457 : _2702;
    assign _6449 = _416 == _1730;
    assign _6463 = _6449 ? _6462 : _6458;
    assign _6464 = _2701 ? _6447 : _6463;
    assign _6443 = g_run_0 + _2702;
    assign _6444 = _5540 ? _6443 : _1573;
    assign _6439 = g_run_0 + _2702;
    assign _6435 = _5540 == g_last_0;
    assign _6433 = g_run_0 == _1573;
    assign _6434 = ~ _6433;
    assign _6436 = _6434 & _6435;
    assign _6440 = _6436 ? _6439 : _2702;
    assign _6431 = _416 == _1730;
    assign _6445 = _6431 ? _6444 : _6440;
    assign _5629 = _5628 ? _5626 : g_lim;
    assign _5630 = g_len_cap ? _5629 : g_lim;
    assign _237 = _5630;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_lim <= _1738;
        else
            g_lim <= _237;
    end
    assign _2322 = { _1738,
                     g_lim };
    assign _239 = host_lane0_frame_bits;
    assign _5142 = g_sr[14:0];
    assign _5143 = { _5142,
                     _2692 };
    assign _5631 = _2310 ? _5143 : g_sr;
    assign _5632 = _2701 ? g_sr : _5631;
    assign _5633 = _2301 ? _5632 : g_sr;
    assign _5635 = _2652 ? _1691 : _5633;
    assign _240 = _5635;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_sr <= _1691;
        else
            g_sr <= _240;
    end
    assign _5621 = g_sr[3:0];
    assign _242 = host_lane0_len_max;
    assign _5622 = _242 < _5621;
    assign _5623 = _5622 ? _242 : _5621;
    assign _5625 = { _1565,
                     _5623,
                     _1573 };
    assign _5619 = { _3112,
                     _393 };
    assign _5626 = _5619 + _5625;
    assign _5627 = { _1738,
                     _5626 };
    assign _5628 = _5627 < _239;
    assign _5656 = _5628 ? _3331 : g_len_known;
    assign _5642 = g_cnt_0[5:0];
    assign _5643 = _5642 == _400;
    assign _5638 = g_cnt_0[15:6];
    assign _5640 = _5638 == _1577;
    assign _5636 = ~ _402;
    assign _244 = host_lane0_len_en;
    assign _5637 = _244 & _5636;
    assign _5641 = _5637 & _5640;
    assign _5644 = _5641 & _5643;
    assign _5646 = _5644 ? _3331 : g_len_cap;
    assign _5647 = _2325 ? _5646 : g_len_cap;
    assign _5648 = _2310 ? _5647 : g_len_cap;
    assign _5649 = _2701 ? g_len_cap : _5648;
    assign _5650 = _2301 ? _5649 : g_len_cap;
    assign _5652 = g_len_cap ? _1565 : _5650;
    assign _5654 = _2652 ? _1565 : _5652;
    assign _245 = _5654;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_len_cap <= _1565;
        else
            g_len_cap <= _245;
    end
    assign _5657 = g_len_cap ? _5656 : g_len_known;
    assign _5659 = _2652 ? _1565 : _5657;
    assign _246 = _5659;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_len_known <= _1565;
        else
            g_len_known <= _246;
    end
    assign _2323 = g_len_known ? _2322 : _239;
    assign _6423 = g_cnt_0 + _6684;
    assign _6424 = _2325 ? _6423 : _6421;
    assign _6425 = _2310 ? _6424 : _6421;
    assign _6398 = _2701 ? _6397 : _2692;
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
    assign _5668 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5670 = _5667 ? _1565 : _5668;
    assign _5672 = _5665 ? _1565 : _5670;
    assign _247 = _5672;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2531 <= _1565;
        else
            _2531 <= _247;
    end
    assign _5676 = _2531 ? _2646 : _5675;
    assign _248 = _5676;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5675 <= _1738;
        else
            _5675 <= _248;
    end
    assign _249 = _5675;
    assign _5514 = ~ _439;
    assign _5515 = _441 & _5514;
    assign _5516 = _5515 ? _249 : _4849;
    assign _250 = _2526;
    assign _3312 = ~ _250;
    assign _6299 = _388 + _5111;
    assign _6297 = _388 - _5111;
    assign _6300 = _4654 ? _6299 : _6297;
    assign _2777 = _388 == _3018;
    assign _4653 = ~ _2777;
    assign _4650 = ~ _386;
    assign _252 = host_tx_push;
    assign _4651 = _252 & _4650;
    assign _6293 = _5925 ? _2807 : _1565;
    assign _2808 = _368 & _382;
    assign _2809 = ~ _2808;
    assign _2065 = ~ g_rx_push;
    assign _2059 = g_bitpos + _2702;
    assign _2054 = ~ _1991;
    assign g_tx_bit = _2044 & _2052;
    assign _2055 = g_tx_bit & _2054;
    assign _2056 = _2055 & g_data_left;
    assign _2057 = _2016 | _2056;
    assign _2060 = _2057 ? _2059 : g_bitpos;
    assign _2062 = _2060 == _1573;
    assign _2063 = ~ _2062;
    assign _2028 = _2027 & _382;
    assign _2064 = _2028 & _2063;
    assign _2066 = _2064 & _2065;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2069 <= _1565;
        else
            _2069 <= _2066;
    end
    assign _2021 = g_bitpos == _3390;
    assign _2012 = g_cnt[5:0];
    assign _2013 = _2012 < _268;
    assign _2014 = ~ _2013;
    assign _2008 = g_cnt[15:6];
    assign _2010 = _2008 == _1577;
    assign _2011 = ~ _2010;
    assign _2015 = _2011 | _2014;
    assign _6281 = ~ _378;
    assign _6282 = _382 & _6281;
    assign _6283 = _6282 | _2030;
    assign _6286 = _6283 ? _1729 : _1730;
    assign _6274 = ~ _2052;
    assign _6275 = _2044 & _6274;
    assign _6276 = _1050 | _6275;
    assign _6277 = _6276 | _6266;
    assign _6279 = _6277 ? _1730 : _6273;
    assign _6260 = g_run + _2702;
    assign _6257 = g_run + _2702;
    assign _6253 = vdd == g_last;
    assign _6251 = g_run == _1573;
    assign _6252 = ~ _6251;
    assign _6254 = _6252 & _6253;
    assign _6258 = _6254 ? _6257 : _2702;
    assign _6249 = _360 == _1730;
    assign _6261 = _6249 ? _6260 : _6258;
    assign _6262 = _6261 == _260;
    assign _6243 = g_run + _2702;
    assign _6239 = gnd == g_last;
    assign _6237 = g_run == _1573;
    assign _6238 = ~ _6237;
    assign _6240 = _6238 & _6239;
    assign _6244 = _6240 ? _6243 : _2702;
    assign _6235 = _360 == _1730;
    assign _6246 = _6235 ? _1573 : _6244;
    assign _6247 = _6246 == _260;
    assign _6263 = _2753 ? _6262 : _6247;
    assign _6264 = _1986 & _6263;
    assign _6265 = ~ _6264;
    assign _6231 = g_left == _5111;
    assign _6229 = g_left == _613;
    assign _6232 = _5088 ? _6231 : _6229;
    assign _6224 = g_cnt + _6684;
    assign _6225 = _6224 == _2005;
    assign _6222 = g_cnt == _2005;
    assign _6226 = _2007 ? _6225 : _6222;
    assign _6220 = ~ _2762;
    assign _6221 = _1983 & _6220;
    assign _6227 = _6221 & _6226;
    assign _6233 = _6227 & _6232;
    assign _6266 = _6233 & _6265;
    assign _6268 = _6266 ? _3023 : _6219;
    assign _6270 = _2762 ? _3112 : _6268;
    assign _6216 = _2052 ? _6214 : _3023;
    assign _6210 = _1827 & _1825;
    assign _6212 = _6210 ? _1730 : g_mode;
    assign _6214 = _2032 ? _1730 : _6212;
    assign _6217 = _2044 ? _6216 : _6214;
    assign _5707 = _2052 ? _5706 : _5679;
    assign _5708 = _2044 ? _5707 : _5679;
    assign _253 = _5708;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5679 <= _1565;
        else
            _5679 <= _253;
    end
    assign _5720 = ~ _5706;
    assign _5718 = ~ f_lane1_out;
    assign _5719 = _5706 ? f_lane1_out : _5718;
    always @* begin
        case (_376)
        0:
            _5721 = _5706;
        1:
            _5721 = _5719;
        2:
            _5721 = _5720;
        default:
            _5721 = _5706;
        endcase
    end
    assign _5722 = _2052 ? _5721 : _3331;
    assign _5723 = _2044 ? _5722 : f_lane1_out;
    assign _5715 = ~ _2043;
    assign _5712 = _376 == _1730;
    assign _5709 = ~ _382;
    assign _5710 = _1805 & _5709;
    assign _5713 = _5710 & _5712;
    assign _5714 = _5713 & _1982;
    assign _5716 = _5714 & _5715;
    assign _5724 = _5716 ? _5679 : _5723;
    assign _5726 = _2728 ? _3331 : _5724;
    assign _5728 = _2027 ? _3331 : _5726;
    assign _5730 = _2713 ? _3331 : _5728;
    assign _5732 = _2711 ? _3331 : _5730;
    assign _254 = _5732;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _254;
    end
    assign _2726 = _1818 == f_lane1_out;
    assign _2727 = ~ _2726;
    assign _1960 = _1954 == _1691;
    assign _1957 = _1875 == _1954;
    assign _1948 = _372[15:2];
    assign _1949 = { _3112,
                     _1948 };
    assign _1945 = _372[15:1];
    assign _1946 = { _1565,
                     _1945 };
    assign _1950 = _1946 + _1949;
    assign _1942 = _372[15:1];
    assign _1943 = { _1565,
                     _1942 };
    assign _1940 = _382 & _1829;
    assign _1951 = _1940 ? _1950 : _1943;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1954 <= _1691;
        else
            _1954 <= _1951;
    end
    assign _1955 = g_ph == _1954;
    assign _1939 = ~ _1938;
    assign _1956 = _1939 & _1955;
    assign _1931 = ~ g_hoff;
    assign _1908 = _1905[17:0];
    assign _1902 = _1839 + _1841;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1905 <= _2222;
        else
            _1905 <= _1902;
    end
    assign _1906 = _1905[18:18];
    assign _1907 = ~ _1906;
    assign _1909 = { _1907,
                     _1908 };
    assign _1900 = _1892[17:0];
    assign _1898 = _1892[18:18];
    assign _1899 = ~ _1898;
    assign _1901 = { _1899,
                     _1900 };
    assign _1910 = _1901 < _1909;
    assign _1895 = _1892[17:0];
    assign _1890 = ~ _1870;
    assign _1889 = ~ _1888;
    assign _1891 = _1889 & _1890;
    assign _1885 = { gnd,
                     g_ph };
    assign _1878 = g_ph == _1691;
    assign _1879 = { _1878,
                     _1878 };
    assign _1880 = { _1879,
                     _1879 };
    assign _1881 = { _1880,
                     _1880 };
    assign _1882 = { _1881,
                     _1881 };
    assign _1883 = { _1882,
                     _1878 };
    assign _1876 = { gnd,
                     _1875 };
    assign _1884 = _1876 | _1883;
    assign _1869 = ~ _1868;
    assign _6206 = ~ g_hoff;
    assign _6203 = _1827 & _1825;
    assign _6204 = _6203 & _1829;
    assign _6205 = _6204 ? _1868 : g_hoff;
    assign _1934 = _1918 < g_ph;
    assign _1935 = ~ _1934;
    assign _1875 = g_ph - _6684;
    assign _6189 = g_ph + _6684;
    assign _6190 = _1938 ? _6189 : g_ph;
    assign _6191 = _1932 ? _1875 : _6190;
    assign _6193 = _1832 ? _1691 : _6191;
    assign _6195 = _6193 + _6684;
    assign _5764 = _5760 == _1646;
    assign _5756 = { gnd,
                     _372 };
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5759 <= _1646;
        else
            _5759 <= _5756;
    end
    assign _5750 = { gnd,
                     _372 };
    assign _5752 = _5750 - _5585;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5755 <= _1646;
        else
            _5755 <= _5752;
    end
    assign _256 = host_lane1_div_frac;
    assign _5768 = { gnd,
                     _256 };
    assign _5770 = _5769[7:0];
    assign _5771 = _5766 ? _5770 : _5741;
    assign _5772 = _5738 ? _5771 : _5741;
    assign _5774 = _2713 ? _1738 : _5772;
    assign _257 = _5774;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5741 <= _1738;
        else
            _5741 <= _257;
    end
    assign _5767 = { gnd,
                     _5741 };
    assign _5769 = _5767 + _5768;
    assign _5775 = _5769[8:8];
    assign _5776 = _5766 ? _5775 : g_extra_0;
    assign _5777 = _5738 ? _5776 : g_extra_0;
    assign _5779 = _2713 ? _1565 : _5777;
    assign _258 = _5779;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_extra_0 <= _1565;
        else
            g_extra_0 <= _258;
    end
    assign _5760 = g_extra_0 ? _5759 : _5755;
    assign _5746 = { gnd,
                     g_ph };
    assign _5761 = _5746 == _5760;
    assign _5744 = ~ _1938;
    assign _5743 = ~ _1932;
    assign _5745 = _5743 & _5744;
    assign _5762 = _5745 & _5761;
    assign _5765 = _1832 ? _5764 : _5762;
    assign _5742 = ~ _378;
    assign _5766 = _5742 & _5765;
    assign _6197 = _5766 ? _1691 : _6195;
    assign _5737 = ~ _378;
    assign _6186 = ~ _2116;
    assign _6179 = _2557 ? _3331 : _2552;
    assign _3344 = ~ _3324;
    assign _3318 = g_bitpos == _1573;
    assign _260 = host_lane1_stuff_len;
    assign _6168 = g_run + _2702;
    assign _6169 = _2753 ? _6168 : _1573;
    assign _6164 = g_run + _2702;
    assign _6160 = _2753 == g_last;
    assign _6158 = g_run == _1573;
    assign _6159 = ~ _6158;
    assign _6161 = _6159 & _6160;
    assign _6165 = _6161 ? _6164 : _2702;
    assign _6156 = _360 == _1730;
    assign _6170 = _6156 ? _6169 : _6165;
    assign _6171 = _2762 ? _6154 : _6170;
    assign _6150 = g_run + _2702;
    assign _6151 = _5706 ? _6150 : _1573;
    assign _6146 = g_run + _2702;
    assign _6142 = _5706 == g_last;
    assign _6140 = g_run == _1573;
    assign _6141 = ~ _6140;
    assign _6143 = _6141 & _6142;
    assign _6147 = _6143 ? _6146 : _2702;
    assign _6138 = _360 == _1730;
    assign _6152 = _6138 ? _6151 : _6147;
    assign _5795 = _5794 ? _5792 : g_lim_0;
    assign _5796 = g_len_cap_0 ? _5795 : g_lim_0;
    assign _261 = _5796;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_lim_0 <= _1738;
        else
            g_lim_0 <= _261;
    end
    assign _2004 = { _1738,
                     g_lim_0 };
    assign _263 = host_lane1_frame_bits;
    assign _5066 = g_sr_0[14:0];
    assign _5067 = { _5066,
                     _2753 };
    assign _5797 = _1992 ? _5067 : g_sr_0;
    assign _5798 = _2762 ? g_sr_0 : _5797;
    assign _5799 = _1983 ? _5798 : g_sr_0;
    assign _5801 = _2713 ? _1691 : _5799;
    assign _264 = _5801;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_sr_0 <= _1691;
        else
            g_sr_0 <= _264;
    end
    assign _5787 = g_sr_0[3:0];
    assign _266 = host_lane1_len_max;
    assign _5788 = _266 < _5787;
    assign _5789 = _5788 ? _266 : _5787;
    assign _5791 = { _1565,
                     _5789,
                     _1573 };
    assign _268 = host_lane1_skip;
    assign _5785 = { _3112,
                     _268 };
    assign _5792 = _5785 + _5791;
    assign _5793 = { _1738,
                     _5792 };
    assign _5794 = _5793 < _263;
    assign _5822 = _5794 ? _3331 : g_len_known_0;
    assign _5808 = g_cnt[5:0];
    assign _5809 = _5808 == _344;
    assign _5804 = g_cnt[15:6];
    assign _5806 = _5804 == _1577;
    assign _5802 = ~ _346;
    assign _270 = host_lane1_len_en;
    assign _5803 = _270 & _5802;
    assign _5807 = _5803 & _5806;
    assign _5810 = _5807 & _5809;
    assign _5812 = _5810 ? _3331 : g_len_cap_0;
    assign _5813 = _2007 ? _5812 : g_len_cap_0;
    assign _5814 = _1992 ? _5813 : g_len_cap_0;
    assign _5815 = _2762 ? g_len_cap_0 : _5814;
    assign _5816 = _1983 ? _5815 : g_len_cap_0;
    assign _5818 = g_len_cap_0 ? _1565 : _5816;
    assign _5820 = _2713 ? _1565 : _5818;
    assign _271 = _5820;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_len_cap_0 <= _1565;
        else
            g_len_cap_0 <= _271;
    end
    assign _5823 = g_len_cap_0 ? _5822 : g_len_known_0;
    assign _5825 = _2713 ? _1565 : _5823;
    assign _272 = _5825;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_len_known_0 <= _1565;
        else
            g_len_known_0 <= _272;
    end
    assign _2005 = g_len_known_0 ? _2004 : _263;
    assign _6130 = g_cnt + _6684;
    assign _6131 = _2007 ? _6130 : _6128;
    assign _6132 = _1992 ? _6131 : _6128;
    assign _6105 = _2762 ? _6104 : _2753;
    assign _5703 = _5695[7:7];
    assign _5702 = _5695[6:6];
    assign _5701 = _5695[5:5];
    assign _5700 = _5695[4:4];
    assign _5699 = _5695[3:3];
    assign _5698 = _5695[2:2];
    assign _5697 = _5695[1:1];
    assign _5693 = _5685[7:7];
    assign _5692 = _5685[6:6];
    assign _5691 = _5685[5:5];
    assign _5690 = _5685[4:4];
    assign _5689 = _5685[3:3];
    assign _5688 = _5685[2:2];
    assign _5687 = _5685[1:1];
    assign _2645 = _274[127:120];
    assign _2644 = _274[119:112];
    assign _2643 = _274[111:104];
    assign _2642 = _274[103:96];
    assign _2641 = _274[95:88];
    assign _2640 = _274[87:80];
    assign _2639 = _274[79:72];
    assign _2638 = _274[71:64];
    assign _2637 = _274[63:56];
    assign _2636 = _274[55:48];
    assign _2635 = _274[47:40];
    assign _2634 = _274[39:32];
    assign _2633 = _274[31:24];
    assign _2632 = _274[23:16];
    assign _2631 = _274[15:8];
    assign _274 = ram_rec_rdata;
    assign _2630 = _274[7:0];
    always @* begin
        case (_2098)
        0:
            _2427 = f_pkt_wa0;
        1:
            _2427 = f_pkt_wa1;
        2:
            _2427 = _2426;
        default:
            _2427 = _2426;
        endcase
    end
    assign _2596 = f_pkt_addr0[11:0];
    assign _5826 = f_pkt_addr0[11:0];
    assign _5827 = f_pkt_acc0 ? _5826 : f_pkt_wa0;
    assign _275 = _5827;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pkt_wa0 <= _1745;
        else
            f_pkt_wa0 <= _275;
    end
    assign _2597 = f_pkt_tx_req0 ? _2596 : f_pkt_wa0;
    assign _2593 = f_pkt_addr1[11:0];
    assign _5828 = f_pkt_addr1[11:0];
    assign _5829 = f_pkt_acc1 ? _5828 : f_pkt_wa1;
    assign _276 = _5829;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pkt_wa1 <= _1745;
        else
            f_pkt_wa1 <= _276;
    end
    assign _2594 = f_pkt_tx_req1 ? _2593 : f_pkt_wa1;
    assign _1795 = ~ f_sweeping;
    assign _278 = host_pkt_addr;
    assign _1783 = { gnd,
                     _278 };
    assign _1789 = _1783 < _1788;
    assign _1790 = _281 & _1789;
    assign _5833 = ~ _5832;
    assign _5834 = f_pkt_gh & _5833;
    assign _279 = _5834;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2623 <= _1565;
        else
            _2623 <= _279;
    end
    assign _5840 = _2098 == _1730;
    assign _5841 = f_rmw_go & _5840;
    assign _281 = host_pkt_we;
    assign _5835 = _1796 ? _281 : _5832;
    assign _282 = _5835;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5832 <= _1565;
        else
            _5832 <= _282;
    end
    assign _5837 = ~ _5832;
    assign _2569 = f_pkt_tx_req1 | _2562;
    assign _2570 = ~ _2569;
    assign _2566 = f_pkt_tx_req0 | _2536;
    assign _2567 = ~ _2566;
    assign _2568 = _2515 & _2567;
    assign _2571 = _2568 & _2570;
    assign f_pkt_gh = _2571 & _2574;
    assign _5838 = f_pkt_gh & _5837;
    assign _5842 = _5838 | _5841;
    assign _5844 = _5842 ? _1565 : _2574;
    assign _5846 = _1796 ? _3331 : _5844;
    assign _5848 = f_spec_we ? _1565 : _5846;
    assign _283 = _5848;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2574 <= _1565;
        else
            _2574 <= _283;
    end
    assign _5849 = _2574 | _2623;
    assign _284 = _5849;
    assign _1791 = _284 | _1790;
    assign _1792 = _286 & _1791;
    assign _1793 = ~ _1792;
    assign _286 = host_pkt_req;
    assign _1794 = _286 & _1793;
    assign _1796 = _1794 & _1795;
    assign _5850 = _1796 ? _278 : _2426;
    assign _287 = _5850;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2426 <= _1745;
        else
            _2426 <= _287;
    end
    assign _2595 = f_pkt_g1 ? _2594 : _2426;
    assign _2598 = f_pkt_g0 ? _2597 : _2595;
    assign _2599 = f_rmw_go ? _2427 : _2598;
    assign _5851 = _2599[3:0];
    assign _288 = _5851;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2629 <= _2505;
        else
            _2629 <= _288;
    end
    always @* begin
        case (_2629)
        0:
            _2646 = _2630;
        1:
            _2646 = _2631;
        2:
            _2646 = _2632;
        3:
            _2646 = _2633;
        4:
            _2646 = _2634;
        5:
            _2646 = _2635;
        6:
            _2646 = _2636;
        7:
            _2646 = _2637;
        8:
            _2646 = _2638;
        9:
            _2646 = _2639;
        10:
            _2646 = _2640;
        11:
            _2646 = _2641;
        12:
            _2646 = _2642;
        13:
            _2646 = _2643;
        14:
            _2646 = _2644;
        default:
            _2646 = _2645;
        endcase
    end
    assign _2561 = _368 & _382;
    assign _2562 = _2561 & f_pkt_wv1;
    assign _2114 = f_pkt_addr1 < _1788;
    assign _2115 = ~ _2114;
    assign _2109 = { gnd,
                     _2106 };
    assign _290 = host_pkt1_start;
    assign _2108 = { gnd,
                     _290 };
    assign f_pkt_addr1 = _2108 + _2109;
    assign _2111 = f_pkt_addr1[12:12];
    assign _2112 = ~ _2111;
    assign _292 = host_pkt1_len;
    assign _5864 = 12'b000000000001;
    assign _5865 = _2106 + _5864;
    assign _5862 = _2106 + _5864;
    assign _5860 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5863 = _5860 ? _5862 : _2106;
    assign _2100 = _2098 == _1729;
    assign f_pkt_wr1 = f_rmw_go & _2100;
    assign _5853 = f_pkt_wr1 ? _1565 : f_pkt_wv1;
    assign _5855 = f_pkt_acc1 ? _3331 : _5853;
    assign _5857 = f_spec_we ? _1565 : _5855;
    assign _293 = _5857;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pkt_wv1 <= _1565;
        else
            f_pkt_wv1 <= _293;
    end
    assign _2076 = ~ f_pkt_wv1;
    assign _2102 = _2076 | f_pkt_wr1;
    assign _2071 = _368 & _382;
    assign f_pkt_push1 = _2070 & _2071;
    assign _2103 = f_pkt_push1 & _2102;
    assign f_pkt_acc1 = _2103 & _2116;
    assign _5866 = f_pkt_acc1 ? _5865 : _5863;
    assign _5868 = _5859 ? _1745 : _5866;
    assign _294 = _5868;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2106 <= _1745;
        else
            _2106 <= _294;
    end
    assign _2107 = _2106 < _292;
    assign _2113 = _2107 & _2112;
    assign _2116 = _2113 & _2115;
    assign _2558 = ~ _2557;
    assign _2553 = ~ _2552;
    assign _2548 = _1827 | _1805;
    assign _5876 = _5859 ? _3331 : _2546;
    assign _5878 = _5874 ? _1565 : _5876;
    assign _295 = _5878;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2546 <= _1565;
        else
            _2546 <= _295;
    end
    assign _2542 = ~ _382;
    assign _2543 = _368 & _2542;
    assign _2547 = _2543 & _2546;
    assign _2549 = _2547 & _2548;
    assign _2554 = _2549 & _2553;
    assign _2559 = _2554 & _2558;
    assign f_pkt_tx_req1 = _2559 & _2116;
    assign _2563 = f_pkt_tx_req1 | _2562;
    assign _5902 = f_pkt_wr0 ? _1565 : f_pkt_wv0;
    assign _1784 = 7'b1000000;
    assign _5882 = _1784 < _297;
    assign _297 = host_spec_locs;
    assign _5880 = _297 == _1725;
    assign _5883 = _5880 | _5882;
    assign _5885 = _5883 ? _1784 : _297;
    assign _5886 = f_spec_we ? _5885 : _1786;
    assign _298 = _5886;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1786 <= _1784;
        else
            _1786 <= _298;
    end
    assign _1788 = { _1786,
                     _613 };
    assign _2410 = f_pkt_addr0 < _1788;
    assign _2411 = ~ _2410;
    assign _2405 = { gnd,
                     _2402 };
    assign _300 = host_pkt0_start;
    assign _2404 = { gnd,
                     _300 };
    assign f_pkt_addr0 = _2404 + _2405;
    assign _2407 = f_pkt_addr0[12:12];
    assign _2408 = ~ _2407;
    assign _302 = host_pkt0_len;
    assign _5892 = _2402 + _5864;
    assign _5889 = _2402 + _5864;
    assign _5887 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5890 = _5887 ? _5889 : _2402;
    assign _5893 = f_pkt_acc0 ? _5892 : _5890;
    assign _5895 = _5667 ? _1745 : _5893;
    assign _303 = _5895;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2402 <= _1745;
        else
            _2402 <= _303;
    end
    assign _2403 = _2402 < _302;
    assign _2409 = _2403 & _2408;
    assign _2412 = _2409 & _2411;
    assign _5898 = f_pkt_g1 ? _1729 : _1730;
    assign _5900 = f_pkt_g0 ? _3112 : _5898;
    assign _304 = _5900;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2098 <= _3112;
        else
            _2098 <= _304;
    end
    assign _2396 = _2098 == _3112;
    assign _2094 = ~ _2093;
    assign f_rmw_go = _2079 & _2094;
    assign f_pkt_wr0 = f_rmw_go & _2396;
    assign _2394 = ~ f_pkt_wv0;
    assign _2398 = _2394 | f_pkt_wr0;
    assign _2389 = _441 & _439;
    assign f_pkt_push0 = _2388 & _2389;
    assign _2399 = f_pkt_push0 & _2398;
    assign f_pkt_acc0 = _2399 & _2412;
    assign _5904 = f_pkt_acc0 ? _3331 : _5902;
    assign _5906 = f_spec_we ? _1565 : _5904;
    assign _305 = _5906;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pkt_wv0 <= _1565;
        else
            f_pkt_wv0 <= _305;
    end
    assign _2535 = _441 & _439;
    assign _2536 = _2535 & f_pkt_wv0;
    assign _2539 = f_pkt_tx_req0 | _2536;
    assign _2540 = ~ _2539;
    assign _2541 = _2515 & _2540;
    assign f_pkt_g1 = _2541 & _2563;
    assign _5907 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5909 = _5859 ? _1565 : _5907;
    assign _5911 = _5874 ? _1565 : _5909;
    assign _306 = _5911;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2557 <= _1565;
        else
            _2557 <= _306;
    end
    assign _5915 = _2557 ? _2646 : _5914;
    assign _307 = _5915;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5914 <= _1738;
        else
            _5914 <= _307;
    end
    assign _308 = _5914;
    assign _4845 = _4657 == _4268;
    assign _4846 = _4654 & _4845;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4847 <= _657;
        else
            if (_4846)
                _4847 <= _4647;
    end
    assign _4839 = _4657 == _4262;
    assign _4840 = _4654 & _4839;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4841 <= _657;
        else
            if (_4840)
                _4841 <= _4647;
    end
    assign _4833 = _4657 == _4256;
    assign _4834 = _4654 & _4833;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4835 <= _657;
        else
            if (_4834)
                _4835 <= _4647;
    end
    assign _4827 = _4657 == _4250;
    assign _4828 = _4654 & _4827;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4829 <= _657;
        else
            if (_4828)
                _4829 <= _4647;
    end
    assign _4821 = _4657 == _4244;
    assign _4822 = _4654 & _4821;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4823 <= _657;
        else
            if (_4822)
                _4823 <= _4647;
    end
    assign _4815 = _4657 == _4238;
    assign _4816 = _4654 & _4815;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4817 <= _657;
        else
            if (_4816)
                _4817 <= _4647;
    end
    assign _4809 = _4657 == _4232;
    assign _4810 = _4654 & _4809;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4811 <= _657;
        else
            if (_4810)
                _4811 <= _4647;
    end
    assign _4803 = _4657 == _4226;
    assign _4804 = _4654 & _4803;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4805 <= _657;
        else
            if (_4804)
                _4805 <= _4647;
    end
    assign _4797 = _4657 == _4220;
    assign _4798 = _4654 & _4797;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4799 <= _657;
        else
            if (_4798)
                _4799 <= _4647;
    end
    assign _4791 = _4657 == _4214;
    assign _4792 = _4654 & _4791;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4793 <= _657;
        else
            if (_4792)
                _4793 <= _4647;
    end
    assign _4785 = _4657 == _4208;
    assign _4786 = _4654 & _4785;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4787 <= _657;
        else
            if (_4786)
                _4787 <= _4647;
    end
    assign _4779 = _4657 == _4202;
    assign _4780 = _4654 & _4779;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4781 <= _657;
        else
            if (_4780)
                _4781 <= _4647;
    end
    assign _4773 = _4657 == _4196;
    assign _4774 = _4654 & _4773;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4775 <= _657;
        else
            if (_4774)
                _4775 <= _4647;
    end
    assign _4767 = _4657 == _4190;
    assign _4768 = _4654 & _4767;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4769 <= _657;
        else
            if (_4768)
                _4769 <= _4647;
    end
    assign _4761 = _4657 == _4184;
    assign _4762 = _4654 & _4761;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4763 <= _657;
        else
            if (_4762)
                _4763 <= _4647;
    end
    assign _4755 = _4657 == _4178;
    assign _4756 = _4654 & _4755;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4757 <= _657;
        else
            if (_4756)
                _4757 <= _4647;
    end
    assign _4749 = _4657 == _4172;
    assign _4750 = _4654 & _4749;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4751 <= _657;
        else
            if (_4750)
                _4751 <= _4647;
    end
    assign _4743 = _4657 == _4166;
    assign _4744 = _4654 & _4743;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4745 <= _657;
        else
            if (_4744)
                _4745 <= _4647;
    end
    assign _4737 = _4657 == _4160;
    assign _4738 = _4654 & _4737;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4739 <= _657;
        else
            if (_4738)
                _4739 <= _4647;
    end
    assign _4731 = _4657 == _4154;
    assign _4732 = _4654 & _4731;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4733 <= _657;
        else
            if (_4732)
                _4733 <= _4647;
    end
    assign _4725 = _4657 == _4148;
    assign _4726 = _4654 & _4725;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4727 <= _657;
        else
            if (_4726)
                _4727 <= _4647;
    end
    assign _4719 = _4657 == _4142;
    assign _4720 = _4654 & _4719;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4721 <= _657;
        else
            if (_4720)
                _4721 <= _4647;
    end
    assign _4713 = _4657 == _4136;
    assign _4714 = _4654 & _4713;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4715 <= _657;
        else
            if (_4714)
                _4715 <= _4647;
    end
    assign _4707 = _4657 == _4130;
    assign _4708 = _4654 & _4707;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4709 <= _657;
        else
            if (_4708)
                _4709 <= _4647;
    end
    assign _4701 = _4657 == _4124;
    assign _4702 = _4654 & _4701;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4703 <= _657;
        else
            if (_4702)
                _4703 <= _4647;
    end
    assign _4695 = _4657 == _4118;
    assign _4696 = _4654 & _4695;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4697 <= _657;
        else
            if (_4696)
                _4697 <= _4647;
    end
    assign _4689 = _4657 == _4112;
    assign _4690 = _4654 & _4689;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4691 <= _657;
        else
            if (_4690)
                _4691 <= _4647;
    end
    assign _4683 = _4657 == _4106;
    assign _4684 = _4654 & _4683;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4685 <= _657;
        else
            if (_4684)
                _4685 <= _4647;
    end
    assign _4677 = _4657 == _4100;
    assign _4678 = _4654 & _4677;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4679 <= _657;
        else
            if (_4678)
                _4679 <= _4647;
    end
    assign _4671 = _4657 == _4094;
    assign _4672 = _4654 & _4671;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4673 <= _657;
        else
            if (_4672)
                _4673 <= _4647;
    end
    assign _4665 = _4657 == _3489;
    assign _4666 = _4654 & _4665;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4667 <= _657;
        else
            if (_4666)
                _4667 <= _4647;
    end
    assign _5917 = _4657 + _3489;
    assign _5918 = _4654 ? _5917 : _4657;
    assign _309 = _5918;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4657 <= _3487;
        else
            _4657 <= _309;
    end
    assign _4659 = _4657 == _3487;
    assign _4660 = _4654 & _4659;
    assign _5925 = _2807 & _2810;
    assign _5926 = _5925 ? g_byte : _5923;
    assign _5924 = _5920 ? g_byte : _5923;
    assign _5927 = _2814 ? _5926 : _5924;
    assign _310 = _5927;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5923 <= _1738;
        else
            _5923 <= _310;
    end
    assign _6002 = _2807 ? _5923 : g_byte;
    assign _5935 = _5934 ? f_eng_d : _5932;
    assign _5933 = _5929 ? f_eng_d : _5932;
    assign _5936 = _2888 ? _5935 : _5933;
    assign _5937 = _324 ? _5932 : _5936;
    assign _311 = _5937;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5932 <= _1738;
        else
            _5932 <= _311;
    end
    assign _4633 = f_rx_sr[0:0];
    assign _4635 = { _4633,
                     _1725 };
    assign _4631 = f_rx_sr[7:7];
    assign _4632 = { _1725,
                     _4631 };
    assign _4636 = f_rx_msb ? _4635 : _4632;
    assign _4626 = f_rx_sr[1:0];
    assign _4628 = { _4626,
                     _613 };
    assign _4624 = f_rx_sr[7:6];
    assign _4625 = { _613,
                     _4624 };
    assign _4629 = f_rx_msb ? _4628 : _4625;
    assign _4619 = f_rx_sr[2:0];
    assign _4621 = { _4619,
                     _3487 };
    assign _4617 = f_rx_sr[7:5];
    assign _4618 = { _3487,
                     _4617 };
    assign _4622 = f_rx_msb ? _4621 : _4618;
    assign _4612 = f_rx_sr[3:0];
    assign _4614 = { _4612,
                     _2505 };
    assign _4610 = f_rx_sr[7:4];
    assign _4611 = { _2505,
                     _4610 };
    assign _4615 = f_rx_msb ? _4614 : _4611;
    assign _4605 = f_rx_sr[4:0];
    assign _4607 = { _4605,
                     _1573 };
    assign _4603 = f_rx_sr[7:3];
    assign _4604 = { _1573,
                     _4603 };
    assign _4608 = f_rx_msb ? _4607 : _4604;
    assign _4598 = f_rx_sr[5:0];
    assign _4600 = { _4598,
                     _3112 };
    assign _4596 = f_rx_sr[7:2];
    assign _4597 = { _3112,
                     _4596 };
    assign _4601 = f_rx_msb ? _4600 : _4597;
    assign _4591 = f_rx_sr[6:0];
    assign _4593 = { _4591,
                     _1565 };
    assign _4589 = f_rx_sr[7:1];
    assign _4590 = { _1565,
                     _4589 };
    assign _4594 = f_rx_msb ? _4593 : _4590;
    assign _5941 = f_a_rx_op == _1730;
    assign _5943 = _5941 ? _3331 : f_rx_msb;
    assign _5939 = f_a_rx_op == _1729;
    assign _5945 = _5939 ? _1565 : _5943;
    assign _5946 = f_act_en ? _5945 : f_rx_msb;
    assign _312 = _5946;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_rx_msb <= _1565;
        else
            f_rx_msb <= _312;
    end
    assign _4587 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4582 = f_rx_n[2:0];
    assign _4583 = _1573 - _4582;
    always @* begin
        case (_4583)
        0:
            _4637 = _4587;
        1:
            _4637 = _4594;
        2:
            _4637 = _4601;
        3:
            _4637 = _4608;
        4:
            _4637 = _4615;
        5:
            _4637 = _4622;
        6:
            _4637 = _4629;
        default:
            _4637 = _4636;
        endcase
    end
    assign _5964 = _5267[3:0];
    assign _5963 = f_rx_sr[3:0];
    assign _5965 = { _5963,
                     _5964 };
    assign _5961 = _5267[1:0];
    assign _5960 = f_rx_sr[5:0];
    assign _5962 = { _5960,
                     _5961 };
    assign _5958 = _5267[0:0];
    assign _5957 = f_rx_sr[6:0];
    assign _5959 = { _5957,
                     _5958 };
    always @* begin
        case (_5261)
        0:
            _5966 = _5959;
        1:
            _5966 = _5962;
        2:
            _5966 = _5965;
        default:
            _5966 = _5267;
        endcase
    end
    assign _5954 = f_rx_sr[7:4];
    assign _5953 = _5267[3:0];
    assign _5955 = { _5953,
                     _5954 };
    assign _5951 = f_rx_sr[7:2];
    assign _5950 = _5267[1:0];
    assign _5952 = { _5950,
                     _5951 };
    assign _5948 = f_rx_sr[7:1];
    always @* begin
        case (_5261)
        0:
            _5266 = _2800;
        1:
            _5266 = _4326;
        2:
            _5266 = _4327;
        default:
            _5266 = _1736;
        endcase
    end
    assign _5249 = _5247[7:4];
    assign _5250 = { _2505,
                     _5249 };
    assign _5245 = _5243[7:2];
    assign _5246 = { _3112,
                     _5245 };
    assign _5241 = _5239[7:1];
    assign _5242 = { _1565,
                     _5241 };
    assign _314 = host_rx_inv;
    assign _5236 = { _314,
                     _314 };
    assign _5237 = { _5236,
                     _5236 };
    assign _5238 = { _5237,
                     _5237 };
    assign _5239 = f_pins_s ^ _5238;
    assign _5235 = _5232[0:0];
    assign _5243 = _5235 ? _5242 : _5239;
    assign _5234 = _5232[1:1];
    assign _5247 = _5234 ? _5246 : _5243;
    assign _5233 = _5232[2:2];
    assign _5251 = _5233 ? _5250 : _5247;
    assign _5267 = _5251 & _5266;
    assign _5947 = _5267[0:0];
    assign _5949 = { _5947,
                     _5948 };
    always @* begin
        case (_5261)
        0:
            _5956 = _5949;
        1:
            _5956 = _5952;
        2:
            _5956 = _5955;
        default:
            _5956 = _5267;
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
    assign _315 = _5968;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_rx_sr <= _1738;
        else
            f_rx_sr <= _315;
    end
    assign _4638 = f_partial ? _4637 : f_rx_sr;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_eng_d <= _1738;
        else
            f_eng_d <= _4638;
    end
    assign _5934 = f_eng_wait & f_eng_push;
    assign _5997 = _5934 ? f_eng_wait : _1565;
    assign _5928 = ~ f_eng_wait;
    assign _5929 = _5928 & f_eng_push;
    assign _5995 = _5929 ? _3331 : f_eng_wait;
    assign _5984 = _5982[3:0];
    assign _5259 = _317[4:3];
    assign _317 = host_rx_group;
    assign _5256 = _317[2:0];
    assign _5232 = _5231[2:0];
    assign _5257 = _5232 == _5256;
    assign _5260 = _5257 ? _5259 : _3112;
    assign _5230 = _319[39:35];
    assign _5229 = _319[34:30];
    assign _5228 = _319[29:25];
    assign _5227 = _319[24:20];
    assign _5226 = _319[19:15];
    assign _5225 = _319[14:10];
    assign _5224 = _319[9:5];
    assign _319 = host_rx_map;
    assign _5223 = _319[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5231 = _5223;
        1:
            _5231 = _5224;
        2:
            _5231 = _5225;
        3:
            _5231 = _5226;
        4:
            _5231 = _5227;
        5:
            _5231 = _5228;
        6:
            _5231 = _5229;
        default:
            _5231 = _5230;
        endcase
    end
    assign _5252 = _5231[4:3];
    assign _5254 = _5252 == _3112;
    assign _5255 = ~ _5254;
    assign _5261 = _5255 ? _5252 : _5260;
    always @* begin
        case (_5261)
        0:
            _5981 = _3489;
        1:
            _5981 = _4094;
        2:
            _5981 = _4106;
        default:
            _5981 = _4130;
        endcase
    end
    assign _5976 = { gnd,
                     f_rx_n };
    assign _5982 = _5976 + _5981;
    assign _5983 = _4130 < _5982;
    assign _5986 = _5983 ? _2465 : _5984;
    assign _5972 = f_a_rx_op == _3023;
    assign _5974 = _5972 ? _2505 : f_rx_n;
    assign _5970 = f_a_rx_op == _1730;
    assign _5987 = _5970 ? _5986 : _5974;
    assign _5969 = f_a_rx_op == _1729;
    assign _5988 = _5969 ? _5986 : _5987;
    assign _5989 = f_act_en ? _5988 : f_rx_n;
    assign _320 = _5989;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_rx_n <= _2505;
        else
            f_rx_n <= _320;
    end
    assign _2875 = f_rx_n == _2505;
    assign _2876 = ~ _2875;
    assign _2866 = _1144[102:100];
    assign _2865 = _1138[102:100];
    assign _2864 = _1132[102:100];
    assign _2863 = _504[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2863;
        1:
            f_w_rx_pin = _2864;
        2:
            f_w_rx_pin = _2865;
        default:
            f_w_rx_pin = _2866;
        endcase
    end
    assign _2868 = f_w_rx_pin[0:0];
    assign _2862 = ~ f_entry_now;
    assign f_partial = _2862 & _2868;
    assign _2870 = ~ f_partial;
    assign _2877 = _2870 | _2876;
    assign _2855 = _1144[97:96];
    assign _2854 = _1138[97:96];
    assign _2853 = _1132[97:96];
    assign _2852 = _504[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2852;
        1:
            f_w_rx_op = _2853;
        2:
            f_w_rx_op = _2854;
        default:
            f_w_rx_op = _2855;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3112 : f_w_rx_op;
    assign _2860 = f_a_rx_op == _3023;
    assign _2861 = f_act_en & _2860;
    assign _2878 = _2861 & _2877;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_eng_push <= _1565;
        else
            f_eng_push <= _2878;
    end
    assign _2887 = f_eng_wait | f_eng_push;
    assign _2884 = _2807 | _2810;
    assign _2885 = ~ _2884;
    assign _2883 = ~ _2775;
    assign _2886 = _2883 & _2885;
    assign _2888 = _2886 & _2887;
    assign _5998 = _2888 ? _5997 : _5995;
    assign _322 = host_rx_commit;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _5992 <= _1565;
        else
            _5992 <= f_viol_now;
    end
    assign _323 = _5992;
    assign _5993 = _323 & _322;
    assign _324 = _5993;
    assign _6000 = _324 ? _1565 : _5998;
    assign _325 = _6000;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_eng_wait <= _1565;
        else
            f_eng_wait <= _325;
    end
    assign _6001 = f_eng_wait ? _5932 : f_eng_d;
    assign _6003 = _2814 ? _6002 : _6001;
    assign _6004 = _2775 ? g_byte_0 : _6003;
    assign _326 = _6004;
    assign _327 = _326;
    assign _4646 = { gnd,
                     _327 };
    assign _329 = host_tx_data;
    assign _331 = host_tx_mark;
    assign _4645 = { _331,
                     _329 };
    assign _4647 = _387 ? _4646 : _4645;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4661 <= _657;
        else
            if (_4660)
                _4661 <= _4647;
    end
    assign _6010 = _4644 + _3489;
    assign _6007 = ~ f_tx_empty;
    assign _3346 = ~ _382;
    assign _3347 = _368 & _3346;
    assign _3348 = ~ _3347;
    assign _3349 = _3345 & _3348;
    assign _3339 = ~ _439;
    assign _3340 = _441 & _3339;
    assign _3341 = ~ _3340;
    assign _3342 = _3338 & _3341;
    assign _3350 = _3342 | _3349;
    assign _3300 = f_a_tx_op == _1730;
    assign _3294 = _633[28:27];
    assign _3293 = _594[28:27];
    assign _3295 = _619 ? _3294 : _3293;
    assign _3291 = _1144[95:94];
    assign _3290 = _1138[95:94];
    assign _3289 = _1132[95:94];
    assign _3288 = _504[95:94];
    always @* begin
        case (f_winner)
        0:
            _3292 = _3288;
        1:
            _3292 = _3289;
        2:
            _3292 = _3290;
        default:
            _3292 = _3291;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _3295 : _3292;
    assign _3298 = f_a_tx_op == _1729;
    assign _3301 = _3298 | _3300;
    assign _6005 = f_act_en & _3301;
    assign _6006 = _6005 | _3350;
    assign _332 = _6006;
    assign _6008 = _332 & _6007;
    assign _6011 = _6008 ? _6010 : _4644;
    assign _333 = _6011;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _4644 <= _3487;
        else
            _4644 <= _333;
    end
    always @* begin
        case (_4644)
        0:
            _4848 = _4661;
        1:
            _4848 = _4667;
        2:
            _4848 = _4673;
        3:
            _4848 = _4679;
        4:
            _4848 = _4685;
        5:
            _4848 = _4691;
        6:
            _4848 = _4697;
        7:
            _4848 = _4703;
        8:
            _4848 = _4709;
        9:
            _4848 = _4715;
        10:
            _4848 = _4721;
        11:
            _4848 = _4727;
        12:
            _4848 = _4733;
        13:
            _4848 = _4739;
        14:
            _4848 = _4745;
        15:
            _4848 = _4751;
        16:
            _4848 = _4757;
        17:
            _4848 = _4763;
        18:
            _4848 = _4769;
        19:
            _4848 = _4775;
        20:
            _4848 = _4781;
        21:
            _4848 = _4787;
        22:
            _4848 = _4793;
        23:
            _4848 = _4799;
        24:
            _4848 = _4805;
        25:
            _4848 = _4811;
        26:
            _4848 = _4817;
        27:
            _4848 = _4823;
        28:
            _4848 = _4829;
        29:
            _4848 = _4835;
        30:
            _4848 = _4841;
        default:
            _4848 = _4847;
        endcase
    end
    assign _4849 = _4848[7:0];
    assign _5680 = ~ _382;
    assign _5681 = _368 & _5680;
    assign _5682 = _5681 ? _308 : _4849;
    assign _334 = _2552;
    assign _3323 = ~ _334;
    assign _3321 = ~ _382;
    assign _3322 = _368 & _3321;
    assign _3324 = _3322 ? _3323 : f_tx_empty;
    assign _5684 = _3324 ? _1736 : _5682;
    assign _6018 = g_byte[7:1];
    assign _6019 = { _2753,
                     _6018 };
    assign _6016 = g_byte[6:0];
    assign _6017 = { _6016,
                     _2753 };
    assign _6020 = _337 ? _6019 : _6017;
    assign _6021 = _2016 ? _6020 : _6015;
    assign _6022 = _2007 ? _6021 : _6015;
    assign _6023 = _1992 ? _6022 : _6015;
    assign _6024 = _2762 ? _6015 : _6023;
    assign _6012 = g_data_left ? _5685 : g_byte;
    assign _6013 = _1991 ? g_byte : _6012;
    assign _6014 = _2052 ? _6013 : g_byte;
    assign _6015 = _2044 ? _6014 : g_byte;
    assign _6025 = _1983 ? _6024 : _6015;
    assign _335 = _6025;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_byte <= _1738;
        else
            g_byte <= _335;
    end
    assign _5685 = _3319 ? _5684 : g_byte;
    assign _5686 = _5685[0:0];
    assign _5694 = { _5686,
                     _5687,
                     _5688,
                     _5689,
                     _5690,
                     _5691,
                     _5692,
                     _5693 };
    assign _337 = host_lane1_lsb_first;
    assign _5695 = _337 ? _5685 : _5694;
    assign _5696 = _5695[0:0];
    assign _6033 = g_bitpos + _2702;
    assign _6034 = _2016 ? _6033 : _6031;
    assign _6035 = _2007 ? _6034 : _6031;
    assign _6036 = _1992 ? _6035 : _6031;
    assign _6037 = _2762 ? _6031 : _6036;
    assign _6027 = g_bitpos + _2702;
    assign _6028 = g_data_left ? _6027 : g_bitpos;
    assign _6029 = _1991 ? g_bitpos : _6028;
    assign _6030 = _2052 ? _6029 : g_bitpos;
    assign _6031 = _2044 ? _6030 : g_bitpos;
    assign _6038 = _1983 ? _6037 : _6031;
    assign _6040 = _2713 ? _1573 : _6038;
    assign _338 = _6040;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_bitpos <= _1573;
        else
            g_bitpos <= _338;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5704 = _5696;
        1:
            _5704 = _5697;
        2:
            _5704 = _5698;
        3:
            _5704 = _5699;
        4:
            _5704 = _5700;
        5:
            _5704 = _5701;
        6:
            _5704 = _5702;
        default:
            _5704 = _5703;
        endcase
    end
    assign _340 = host_lane1_crc_inv;
    assign _342 = host_lane1_init;
    assign _6093 = g_crc[30:0];
    assign _6095 = { _6093,
                     _1565 };
    assign _6086 = g_crc[31:31];
    assign _6087 = _2753 ^ _6086;
    assign _6089 = _6087 ? _351 : _3106;
    assign _6083 = g_crc[30:0];
    assign _6085 = { _6083,
                     _1565 };
    assign _6090 = _6085 ^ _6089;
    assign _344 = host_lane1_len_pos;
    assign _6079 = g_cnt[5:0];
    assign _6080 = _6079 < _344;
    assign _6081 = ~ _6080;
    assign _6074 = g_cnt[15:6];
    assign _6076 = _6074 == _1577;
    assign _6077 = ~ _6076;
    assign _346 = host_lane1_crc_resid;
    assign _6073 = ~ _346;
    assign _6078 = _6073 | _6077;
    assign _6082 = _6078 | _6081;
    assign _6091 = _6082 ? _6090 : _6072;
    assign _6092 = _2007 ? _6091 : _6072;
    assign _348 = host_lane1_crc_width;
    assign _6050 = g_left - _5111;
    assign _6051 = _5088 ? _6050 : _6048;
    assign _6052 = _1992 ? _6051 : _6048;
    assign _6053 = _2762 ? _6048 : _6052;
    assign _6044 = g_left - _5111;
    assign _6045 = g_data_left ? g_left : _6044;
    assign _6046 = _1991 ? g_left : _6045;
    assign _6047 = _2052 ? _6046 : g_left;
    assign _6048 = _2044 ? _6047 : g_left;
    assign _6054 = _1983 ? _6053 : _6048;
    assign _6055 = _6042 ? _348 : _6054;
    assign _6057 = _2713 ? _613 : _6055;
    assign _349 = _6057;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_left <= _613;
        else
            g_left <= _349;
    end
    assign _2050 = g_left == _613;
    assign _2051 = ~ _2050;
    assign _5086 = ~ g_data_left;
    assign _5085 = _1983 & _1992;
    assign _5087 = _5085 & _5086;
    assign _5088 = _5087 & _2051;
    assign _6096 = _5088 ? _6095 : _6092;
    assign _1992 = ~ _1991;
    assign _6097 = _1992 ? _6096 : _6072;
    assign _6098 = _2762 ? _6072 : _6097;
    assign _351 = host_lane1_poly;
    assign _6064 = g_crc[31:31];
    assign _6065 = _5706 ^ _6064;
    assign _6067 = _6065 ? _351 : _3106;
    assign _6061 = g_crc[30:0];
    assign _6063 = { _6061,
                     _1565 };
    assign _6068 = _6063 ^ _6067;
    assign _6058 = g_crc[30:0];
    assign _6060 = { _6058,
                     _1565 };
    assign _6069 = g_data_left ? _6068 : _6060;
    assign _6070 = _1991 ? g_crc : _6069;
    assign _6071 = _2052 ? _6070 : g_crc;
    assign _6072 = _2044 ? _6071 : g_crc;
    assign _6099 = _1983 ? _6098 : _6072;
    assign _6100 = _2713 ? _342 : _6099;
    assign _6102 = _2711 ? _3106 : _6100;
    assign _352 = _6102;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_crc <= _3106;
        else
            g_crc <= _352;
    end
    assign _5092 = g_crc[31:31];
    assign _5093 = _5092 ^ _340;
    assign _5705 = g_data_left ? _5704 : _5093;
    assign _5706 = _1991 ? _2759 : _5705;
    assign _6103 = _2052 ? _5706 : g_last;
    assign _6104 = _2044 ? _6103 : g_last;
    assign _6106 = _1983 ? _6105 : _6104;
    assign _6108 = _2713 ? _3331 : _6106;
    assign _353 = _6108;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_last <= vdd;
        else
            g_last <= _353;
    end
    assign _2758 = ~ g_last;
    assign _2755 = _360 == _1729;
    assign _2759 = _2755 ? _2758 : gnd;
    assign _6110 = _376 == _1729;
    assign _6111 = _6110 ? _1818 : g_prev;
    assign _6112 = _1983 ? _6111 : g_prev;
    assign _6114 = _2713 ? _3331 : _6112;
    assign _354 = _6114;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_prev <= vdd;
        else
            g_prev <= _354;
    end
    assign _2752 = _1818 == g_prev;
    assign _6115 = _1912 ? _1818 : _2748;
    assign _6116 = _1983 ? _2748 : _6115;
    assign _355 = _6116;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2748 <= _1565;
        else
            _2748 <= _355;
    end
    assign _2744 = ~ _1912;
    assign _6118 = _1912 ? _3331 : _2742;
    assign _6120 = _1983 ? _1565 : _6118;
    assign _6122 = _2713 ? _1565 : _6120;
    assign _356 = _6122;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2742 <= _1565;
        else
            _2742 <= _356;
    end
    assign _2738 = ~ _378;
    assign _2739 = _1829 & _2738;
    assign _2743 = _2739 & _2742;
    assign _2745 = _2743 & _2744;
    assign _2749 = _2745 ? _2748 : _1818;
    assign _2737 = _376 == _1729;
    assign _2753 = _2737 ? _2752 : _2749;
    assign _2760 = _2753 == _2759;
    assign _2761 = ~ _2760;
    assign _2762 = _1991 & _2761;
    assign _6133 = _2762 ? _6128 : _6132;
    assign _6124 = g_cnt + _6684;
    assign _6125 = g_data_left ? _6124 : g_cnt;
    assign _6126 = _1991 ? g_cnt : _6125;
    assign _6127 = _2052 ? _6126 : g_cnt;
    assign _6128 = _2044 ? _6127 : g_cnt;
    assign _6134 = _1983 ? _6133 : _6128;
    assign _6136 = _2713 ? _1691 : _6134;
    assign _357 = _6136;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_cnt <= _1691;
        else
            g_cnt <= _357;
    end
    assign g_data_left = g_cnt < _2005;
    assign _2045 = _1991 | g_data_left;
    assign _2052 = _2045 | _2051;
    assign _6153 = _2052 ? _6152 : g_run;
    assign _6154 = _2044 ? _6153 : g_run;
    assign _6172 = _1983 ? _6171 : _6154;
    assign _6174 = _2713 ? _1573 : _6172;
    assign _358 = _6174;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_run <= _1573;
        else
            g_run <= _358;
    end
    assign _1990 = g_run == _260;
    assign _360 = host_lane1_stuff;
    assign _1985 = _360 == _3112;
    assign _1986 = ~ _1985;
    assign _1991 = _1986 & _1990;
    assign _3315 = ~ _1991;
    assign _3316 = _3315 & g_data_left;
    assign _3319 = _3316 & _3318;
    assign _1979 = ~ _1973;
    assign _1980 = _1976 & _1979;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1976 <= _1565;
        else
            _1976 <= _1973;
    end
    assign _1977 = ~ _1976;
    assign _1969 = _508[7:7];
    assign _1968 = _508[6:6];
    assign _1967 = _508[5:5];
    assign _1966 = _508[4:4];
    assign _1965 = _508[3:3];
    assign _1964 = _508[2:2];
    assign _1963 = _508[1:1];
    assign _1962 = _508[0:0];
    assign _362 = host_lane1_clk_pin;
    always @* begin
        case (_362)
        0:
            _1970 = _1962;
        1:
            _1970 = _1963;
        2:
            _1970 = _1964;
        3:
            _1970 = _1965;
        4:
            _1970 = _1966;
        5:
            _1970 = _1967;
        6:
            _1970 = _1968;
        default:
            _1970 = _1969;
        endcase
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1973 <= _1565;
        else
            _1973 <= _1970;
    end
    assign _1978 = _1973 & _1977;
    assign _364 = host_lane1_clk_edge;
    assign _1981 = _364 ? _1980 : _1978;
    assign _2040 = g_ph == _1691;
    assign _1937 = _1912 & _1936;
    assign _1938 = _1937 & g_hoff;
    assign _2037 = ~ _1938;
    assign _2036 = ~ _1932;
    assign _2038 = _2036 & _2037;
    assign _2041 = _2038 & _2040;
    assign _2042 = _1832 ? vdd : _2041;
    assign _2043 = _378 ? _1981 : _2042;
    assign _2034 = ~ _382;
    assign _2033 = _1805 | _2032;
    assign _2035 = _2033 & _2034;
    assign _2044 = _2035 & _2043;
    assign _3343 = _2044 & _3319;
    assign _3345 = _3343 & _3344;
    assign _6175 = ~ _382;
    assign _6176 = _368 & _6175;
    assign _6177 = _6176 & _3345;
    assign _6181 = _6177 ? _1565 : _6179;
    assign _5859 = _436 == _3392;
    assign _6183 = _5859 ? _1565 : _6181;
    assign _5872 = _436 == _2672;
    assign _5870 = _436 == _3391;
    assign _5873 = _5870 | _5872;
    assign _5874 = _5873 | _473;
    assign _6185 = _5874 ? _1565 : _6183;
    assign _365 = _6185;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2552 <= _1565;
        else
            _2552 <= _365;
    end
    assign _6187 = _2552 | _6186;
    assign _366 = _6187;
    assign _2029 = ~ _382;
    assign _368 = host_pkt1_en;
    assign _2030 = _368 & _2029;
    assign _2031 = _1827 & _2030;
    assign _2032 = _2031 & _366;
    assign _5734 = _1827 & _1825;
    assign _5733 = _1805 | _1050;
    assign _5735 = _5733 | _5734;
    assign _5736 = _5735 | _2032;
    assign _5738 = _5736 & _5737;
    assign _6198 = _5738 ? _6197 : g_ph;
    assign _6200 = _2713 ? _1691 : _6198;
    assign _369 = _6200;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_ph <= _1691;
        else
            g_ph <= _369;
    end
    assign _1933 = g_ph < _1918;
    assign _1863 = _1855[7:7];
    assign _1862 = _1855[6:6];
    assign _1861 = _1855[5:5];
    assign _1860 = _1855[4:4];
    assign _1859 = _1855[3:3];
    assign _1858 = _1855[2:2];
    assign _1857 = _1855[1:1];
    assign _1856 = _1855[0:0];
    always @* begin
        case (_374)
        0:
            _1864 = _1856;
        1:
            _1864 = _1857;
        2:
            _1864 = _1858;
        3:
            _1864 = _1859;
        4:
            _1864 = _1860;
        5:
            _1864 = _1861;
        6:
            _1864 = _1862;
        default:
            _1864 = _1863;
        endcase
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1867 <= _1565;
        else
            _1867 <= _1864;
    end
    assign _1868 = _1867 == _1818;
    assign _1887 = ~ g_hoff;
    assign _1888 = _1887 & _1868;
    assign _1936 = _1888 ? _1935 : _1933;
    assign _1927 = _1892[17:0];
    assign _1925 = _1892[18:18];
    assign _1926 = ~ _1925;
    assign _1928 = { _1926,
                     _1927 };
    assign _1923 = _1920[17:0];
    assign _1914 = _372[15:1];
    assign _1915 = { _1565,
                     _1914 };
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1918 <= _1691;
        else
            _1918 <= _1915;
    end
    assign _1920 = { gnd,
                     _1918,
                     _1729 };
    assign _1921 = _1920[18:18];
    assign _1922 = ~ _1921;
    assign _1924 = { _1922,
                     _1923 };
    assign _1929 = _1924 < _1928;
    assign _6201 = _1929 | _1936;
    assign _6202 = _1912 & _6201;
    assign _6207 = _6202 ? _6206 : _6205;
    assign _6209 = _2713 ? _1565 : _6207;
    assign _370 = _6209;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_hoff <= _1565;
        else
            g_hoff <= _370;
    end
    assign _1870 = g_hoff & _1869;
    assign _1886 = _1870 ? _1885 : _1884;
    assign _1892 = { _1886,
                     _1891,
                     vdd };
    assign _1893 = _1892[18:18];
    assign _1894 = ~ _1893;
    assign _1896 = { _1894,
                     _1895 };
    assign _1848 = _1845[17:0];
    assign _1841 = { _1573,
                     _372 };
    assign _372 = host_lane1_div_int;
    assign _1837 = _372[15:1];
    assign _1839 = { _3112,
                     _1837,
                     _3112 };
    assign _1842 = _1839 - _1841;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1845 <= _2222;
        else
            _1845 <= _1842;
    end
    assign _1846 = _1845[18:18];
    assign _1847 = ~ _1846;
    assign _1849 = { _1847,
                     _1848 };
    assign _1897 = _1849 < _1896;
    assign _1911 = _1897 & _1910;
    assign _1050 = g_mode == _3023;
    assign _1834 = _1805 | _1050;
    assign _1833 = _1825 & _1829;
    assign _1835 = _1833 & _1834;
    assign _1912 = _1835 & _1911;
    assign _1930 = _1912 & _1929;
    assign _1932 = _1930 & _1931;
    assign _1958 = _1932 ? _1957 : _1956;
    assign _1829 = _376 == _1730;
    assign _1830 = ~ _1829;
    assign _1827 = g_mode == _1729;
    assign _1831 = _1827 | _1830;
    assign _1824 = ~ _378;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1821 <= _1565;
        else
            _1821 <= _1818;
    end
    assign _1814 = _508[7:7];
    assign _1813 = _508[6:6];
    assign _1812 = _508[5:5];
    assign _1811 = _508[4:4];
    assign _1810 = _508[3:3];
    assign _1809 = _508[2:2];
    assign _1808 = _508[1:1];
    assign _1807 = _508[0:0];
    assign _374 = host_lane1_data_pin;
    always @* begin
        case (_374)
        0:
            _1815 = _1807;
        1:
            _1815 = _1808;
        2:
            _1815 = _1809;
        3:
            _1815 = _1810;
        4:
            _1815 = _1811;
        5:
            _1815 = _1812;
        6:
            _1815 = _1813;
        default:
            _1815 = _1814;
        endcase
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1818 <= _1565;
        else
            _1818 <= _1815;
    end
    assign _1822 = _1818 ^ _1821;
    assign _1823 = _382 & _1822;
    assign _1825 = _1823 & _1824;
    assign _1832 = _1825 & _1831;
    assign _1961 = _1832 ? _1960 : _1958;
    assign _1982 = _378 ? _1981 : _1961;
    assign _376 = host_lane1_code;
    assign _2720 = _376 == _1730;
    assign _2721 = ~ _2720;
    assign _378 = host_lane1_clk_pin_en;
    assign _2717 = ~ _378;
    assign _380 = host_lane1_readback;
    assign _382 = host_lane1_dir;
    assign _2714 = ~ _382;
    assign _2715 = _1805 & _2714;
    assign _2716 = _2715 & _380;
    assign _2718 = _2716 & _2717;
    assign _2722 = _2718 & _2721;
    assign _2723 = _2722 & _1982;
    assign _2728 = _2723 & _2727;
    assign _6219 = _2728 ? _3112 : _6217;
    assign _6271 = _1983 ? _6270 : _6219;
    assign _2027 = _436 == _3391;
    assign _6273 = _2027 ? _3112 : _6271;
    assign _6042 = _436 == _3390;
    assign _6280 = _6042 ? _6279 : _6273;
    assign _2713 = _436 == _3392;
    assign _6287 = _2713 ? _6286 : _6280;
    assign _2710 = _436 == _2672;
    assign _2711 = _2710 | _473;
    assign _6289 = _2711 ? _3112 : _6287;
    assign _383 = _6289;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_mode <= _3112;
        else
            g_mode <= _383;
    end
    assign _1805 = g_mode == _1730;
    assign _1806 = _1805 & _382;
    assign _1983 = _1806 & _1982;
    assign _1993 = _1983 & _1992;
    assign _2007 = _1993 & g_data_left;
    assign _2016 = _2007 & _2015;
    assign g_rx_push = _2016 & _2021;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_push_r <= _1565;
        else
            g_push_r <= g_rx_push;
    end
    assign _2070 = g_push_r | _2069;
    assign _2810 = _2070 & _2809;
    assign _5919 = ~ _2807;
    assign _5920 = _5919 & _2810;
    assign _6291 = _5920 ? _3331 : _2807;
    assign _6294 = _2814 ? _6293 : _6291;
    assign _384 = _6294;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2807 <= _1565;
        else
            _2807 <= _384;
    end
    assign _2813 = _2807 | _2810;
    assign _2812 = ~ _2775;
    assign _2814 = _2812 & _2813;
    assign _2773 = _441 & _439;
    assign _2774 = ~ _2773;
    assign _2383 = ~ g_rx_push_0;
    assign _2377 = g_bitpos_0 + _2702;
    assign _2372 = ~ _2309;
    assign g_tx_bit_0 = _2362 & _2370;
    assign _2373 = g_tx_bit_0 & _2372;
    assign _2374 = _2373 & g_data_left_0;
    assign _2375 = _2334 | _2374;
    assign _2378 = _2375 ? _2377 : g_bitpos_0;
    assign _2380 = _2378 == _1573;
    assign _2381 = ~ _2380;
    assign _2346 = _2345 & _439;
    assign _2382 = _2346 & _2381;
    assign _2384 = _2382 & _2383;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2387 <= _1565;
        else
            _2387 <= _2384;
    end
    assign _2339 = g_bitpos_0 == _3390;
    assign g_rx_push_0 = _2334 & _2339;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_push_r_0 <= _1565;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2388 = g_push_r_0 | _2387;
    assign _2775 = _2388 & _2774;
    assign _5321 = _2775 | _2814;
    assign _386 = host_rx_to_tx;
    assign _5322 = _386 & _5321;
    assign _387 = _5322;
    assign _4652 = _387 | _4651;
    assign _4654 = _4652 & _4653;
    assign _6295 = _4654 ^ _6008;
    assign _6301 = _6295 ? _6300 : _388;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _6304 <= _613;
        else
            _6304 <= _6301;
    end
    assign _388 = _6304;
    assign f_tx_empty = _388 == _613;
    assign _3310 = ~ _439;
    assign _3311 = _441 & _3310;
    assign _3313 = _3311 ? _3312 : f_tx_empty;
    assign _5518 = _3313 ? _1736 : _5516;
    assign _6311 = g_byte_0[7:1];
    assign _6312 = { _2692,
                     _6311 };
    assign _6309 = g_byte_0[6:0];
    assign _6310 = { _6309,
                     _2692 };
    assign _6313 = _391 ? _6312 : _6310;
    assign _6314 = _2334 ? _6313 : _6308;
    assign _6315 = _2325 ? _6314 : _6308;
    assign _6316 = _2310 ? _6315 : _6308;
    assign _6317 = _2701 ? _6308 : _6316;
    assign _6305 = g_data_left_0 ? _5519 : g_byte_0;
    assign _6306 = _2309 ? g_byte_0 : _6305;
    assign _6307 = _2370 ? _6306 : g_byte_0;
    assign _6308 = _2362 ? _6307 : g_byte_0;
    assign _6318 = _2301 ? _6317 : _6308;
    assign _389 = _6318;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_byte_0 <= _1738;
        else
            g_byte_0 <= _389;
    end
    assign _5519 = _3308 ? _5518 : g_byte_0;
    assign _5520 = _5519[0:0];
    assign _5528 = { _5520,
                     _5521,
                     _5522,
                     _5523,
                     _5524,
                     _5525,
                     _5526,
                     _5527 };
    assign _391 = host_lane0_lsb_first;
    assign _5529 = _391 ? _5519 : _5528;
    assign _5530 = _5529[0:0];
    assign _6326 = g_bitpos_0 + _2702;
    assign _393 = host_lane0_skip;
    assign _2330 = g_cnt_0[5:0];
    assign _2331 = _2330 < _393;
    assign _2332 = ~ _2331;
    assign _2326 = g_cnt_0[15:6];
    assign _2328 = _2326 == _1577;
    assign _2329 = ~ _2328;
    assign _2333 = _2329 | _2332;
    assign _2334 = _2325 & _2333;
    assign _6327 = _2334 ? _6326 : _6324;
    assign _6328 = _2325 ? _6327 : _6324;
    assign _6329 = _2310 ? _6328 : _6324;
    assign _6330 = _2701 ? _6324 : _6329;
    assign _6320 = g_bitpos_0 + _2702;
    assign _6321 = g_data_left_0 ? _6320 : g_bitpos_0;
    assign _6322 = _2309 ? g_bitpos_0 : _6321;
    assign _6323 = _2370 ? _6322 : g_bitpos_0;
    assign _6324 = _2362 ? _6323 : g_bitpos_0;
    assign _6331 = _2301 ? _6330 : _6324;
    assign _6333 = _2652 ? _1573 : _6331;
    assign _394 = _6333;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_bitpos_0 <= _1573;
        else
            g_bitpos_0 <= _394;
    end
    always @* begin
        case (g_bitpos_0)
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
    assign _396 = host_lane0_crc_inv;
    assign _398 = host_lane0_init;
    assign _6386 = g_crc_0[30:0];
    assign _6388 = { _6386,
                     _1565 };
    assign _6379 = g_crc_0[31:31];
    assign _6380 = _2692 ^ _6379;
    assign _6382 = _6380 ? _407 : _3106;
    assign _6376 = g_crc_0[30:0];
    assign _6378 = { _6376,
                     _1565 };
    assign _6383 = _6378 ^ _6382;
    assign _400 = host_lane0_len_pos;
    assign _6372 = g_cnt_0[5:0];
    assign _6373 = _6372 < _400;
    assign _6374 = ~ _6373;
    assign _6367 = g_cnt_0[15:6];
    assign _6369 = _6367 == _1577;
    assign _6370 = ~ _6369;
    assign _402 = host_lane0_crc_resid;
    assign _6366 = ~ _402;
    assign _6371 = _6366 | _6370;
    assign _6375 = _6371 | _6374;
    assign _6384 = _6375 ? _6383 : _6365;
    assign _2311 = _2301 & _2310;
    assign _2325 = _2311 & g_data_left_0;
    assign _6385 = _2325 ? _6384 : _6365;
    assign _404 = host_lane0_crc_width;
    assign _6343 = g_left_0 - _5111;
    assign _6344 = _5164 ? _6343 : _6341;
    assign _6345 = _2310 ? _6344 : _6341;
    assign _6346 = _2701 ? _6341 : _6345;
    assign _6337 = g_left_0 - _5111;
    assign _6338 = g_data_left_0 ? g_left_0 : _6337;
    assign _6339 = _2309 ? g_left_0 : _6338;
    assign _6340 = _2370 ? _6339 : g_left_0;
    assign _6341 = _2362 ? _6340 : g_left_0;
    assign _6347 = _2301 ? _6346 : _6341;
    assign _6348 = _6335 ? _404 : _6347;
    assign _6350 = _2652 ? _613 : _6348;
    assign _405 = _6350;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_left_0 <= _613;
        else
            g_left_0 <= _405;
    end
    assign _2368 = g_left_0 == _613;
    assign _2369 = ~ _2368;
    assign _5162 = ~ g_data_left_0;
    assign _5161 = _2301 & _2310;
    assign _5163 = _5161 & _5162;
    assign _5164 = _5163 & _2369;
    assign _6389 = _5164 ? _6388 : _6385;
    assign _2310 = ~ _2309;
    assign _6390 = _2310 ? _6389 : _6365;
    assign _6391 = _2701 ? _6365 : _6390;
    assign _407 = host_lane0_poly;
    assign _6357 = g_crc_0[31:31];
    assign _6358 = _5540 ^ _6357;
    assign _6360 = _6358 ? _407 : _3106;
    assign _6354 = g_crc_0[30:0];
    assign _6356 = { _6354,
                     _1565 };
    assign _6361 = _6356 ^ _6360;
    assign _6351 = g_crc_0[30:0];
    assign _6353 = { _6351,
                     _1565 };
    assign _6362 = g_data_left_0 ? _6361 : _6353;
    assign _6363 = _2309 ? g_crc_0 : _6362;
    assign _6364 = _2370 ? _6363 : g_crc_0;
    assign _6365 = _2362 ? _6364 : g_crc_0;
    assign _6392 = _2301 ? _6391 : _6365;
    assign _6393 = _2652 ? _398 : _6392;
    assign _6395 = _2650 ? _3106 : _6393;
    assign _408 = _6395;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_crc_0 <= _3106;
        else
            g_crc_0 <= _408;
    end
    assign _5168 = g_crc_0[31:31];
    assign _5169 = _5168 ^ _396;
    assign _5539 = g_data_left_0 ? _5538 : _5169;
    assign _5540 = _2309 ? _2698 : _5539;
    assign _6396 = _2370 ? _5540 : g_last_0;
    assign _6397 = _2362 ? _6396 : g_last_0;
    assign _6399 = _2301 ? _6398 : _6397;
    assign _6401 = _2652 ? _3331 : _6399;
    assign _409 = _6401;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_last_0 <= vdd;
        else
            g_last_0 <= _409;
    end
    assign _2697 = ~ g_last_0;
    assign _2694 = _416 == _1729;
    assign _2698 = _2694 ? _2697 : gnd;
    assign _6403 = _430 == _1729;
    assign _6404 = _6403 ? _2139 : g_prev_0;
    assign _6405 = _2301 ? _6404 : g_prev_0;
    assign _6407 = _2652 ? _3331 : _6405;
    assign _410 = _6407;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _410;
    end
    assign _2691 = _2139 == g_prev_0;
    assign _6408 = _2230 ? _2139 : _2687;
    assign _6409 = _2301 ? _2687 : _6408;
    assign _411 = _6409;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2687 <= _1565;
        else
            _2687 <= _411;
    end
    assign _2683 = ~ _2230;
    assign _6411 = _2230 ? _3331 : _2681;
    assign _6413 = _2301 ? _1565 : _6411;
    assign _6415 = _2652 ? _1565 : _6413;
    assign _412 = _6415;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2681 <= _1565;
        else
            _2681 <= _412;
    end
    assign _2677 = ~ _434;
    assign _2678 = _2150 & _2677;
    assign _2682 = _2678 & _2681;
    assign _2684 = _2682 & _2683;
    assign _2688 = _2684 ? _2687 : _2139;
    assign _2676 = _430 == _1729;
    assign _2692 = _2676 ? _2691 : _2688;
    assign _2699 = _2692 == _2698;
    assign _2700 = ~ _2699;
    assign _2701 = _2309 & _2700;
    assign _6426 = _2701 ? _6421 : _6425;
    assign _6417 = g_cnt_0 + _6684;
    assign _6418 = g_data_left_0 ? _6417 : g_cnt_0;
    assign _6419 = _2309 ? g_cnt_0 : _6418;
    assign _6420 = _2370 ? _6419 : g_cnt_0;
    assign _6421 = _2362 ? _6420 : g_cnt_0;
    assign _6427 = _2301 ? _6426 : _6421;
    assign _6429 = _2652 ? _1691 : _6427;
    assign _413 = _6429;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_cnt_0 <= _1691;
        else
            g_cnt_0 <= _413;
    end
    assign g_data_left_0 = g_cnt_0 < _2323;
    assign _2363 = _2309 | g_data_left_0;
    assign _2370 = _2363 | _2369;
    assign _6446 = _2370 ? _6445 : g_run_0;
    assign _6447 = _2362 ? _6446 : g_run_0;
    assign _6465 = _2301 ? _6464 : _6447;
    assign _6467 = _2652 ? _1573 : _6465;
    assign _414 = _6467;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_run_0 <= _1573;
        else
            g_run_0 <= _414;
    end
    assign _2308 = g_run_0 == _236;
    assign _416 = host_lane0_stuff;
    assign _2303 = _416 == _3112;
    assign _2304 = ~ _2303;
    assign _2309 = _2304 & _2308;
    assign _3304 = ~ _2309;
    assign _3305 = _3304 & g_data_left_0;
    assign _3308 = _3305 & _3307;
    assign _2297 = ~ _2291;
    assign _2298 = _2294 & _2297;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2294 <= _1565;
        else
            _2294 <= _2291;
    end
    assign _2295 = ~ _2294;
    assign _2287 = _508[7:7];
    assign _2286 = _508[6:6];
    assign _2285 = _508[5:5];
    assign _2284 = _508[4:4];
    assign _2283 = _508[3:3];
    assign _2282 = _508[2:2];
    assign _2281 = _508[1:1];
    assign _2280 = _508[0:0];
    assign _418 = host_lane0_clk_pin;
    always @* begin
        case (_418)
        0:
            _2288 = _2280;
        1:
            _2288 = _2281;
        2:
            _2288 = _2282;
        3:
            _2288 = _2283;
        4:
            _2288 = _2284;
        5:
            _2288 = _2285;
        6:
            _2288 = _2286;
        default:
            _2288 = _2287;
        endcase
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2291 <= _1565;
        else
            _2291 <= _2288;
    end
    assign _2296 = _2291 & _2295;
    assign _420 = host_lane0_clk_edge;
    assign _2299 = _420 ? _2298 : _2296;
    assign _2358 = g_ph_0 == _1691;
    assign _2255 = _2230 & _2254;
    assign _2256 = _2255 & g_hoff_0;
    assign _2355 = ~ _2256;
    assign _2354 = ~ _2250;
    assign _2356 = _2354 & _2355;
    assign _2359 = _2356 & _2358;
    assign _2360 = _2153 ? vdd : _2359;
    assign _2361 = _434 ? _2299 : _2360;
    assign _2352 = ~ _439;
    assign _2351 = _2126 | _2350;
    assign _2353 = _2351 & _2352;
    assign _2362 = _2353 & _2361;
    assign _3336 = _2362 & _3308;
    assign _3338 = _3336 & _3337;
    assign _6468 = ~ _439;
    assign _6469 = _441 & _6468;
    assign _6470 = _6469 & _3338;
    assign _6474 = _6470 ? _1565 : _6472;
    assign _6476 = _5667 ? _1565 : _6474;
    assign _6478 = _5665 ? _1565 : _6476;
    assign _421 = _6478;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2526 <= _1565;
        else
            _2526 <= _421;
    end
    assign _6480 = _2526 | _6479;
    assign _422 = _6480;
    assign _2347 = ~ _439;
    assign _2348 = _441 & _2347;
    assign _2349 = _2148 & _2348;
    assign _2350 = _2349 & _422;
    assign _5568 = _2148 & _2146;
    assign _5567 = _2126 | _1036;
    assign _5569 = _5567 | _5568;
    assign _5570 = _5569 | _2350;
    assign _5572 = _5570 & _5571;
    assign _6491 = _5572 ? _6490 : g_ph_0;
    assign _6493 = _2652 ? _1691 : _6491;
    assign _423 = _6493;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_ph_0 <= _1691;
        else
            g_ph_0 <= _423;
    end
    assign _2251 = g_ph_0 < _2236;
    assign _2181 = _1855[7:7];
    assign _2180 = _1855[6:6];
    assign _2179 = _1855[5:5];
    assign _2178 = _1855[4:4];
    assign _2177 = _1855[3:3];
    assign _2176 = _1855[2:2];
    assign _2175 = _1855[1:1];
    assign _425 = pins_hn;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _1855 <= _1738;
        else
            _1855 <= _425;
    end
    assign _2174 = _1855[0:0];
    always @* begin
        case (_432)
        0:
            _2182 = _2174;
        1:
            _2182 = _2175;
        2:
            _2182 = _2176;
        3:
            _2182 = _2177;
        4:
            _2182 = _2178;
        5:
            _2182 = _2179;
        6:
            _2182 = _2180;
        default:
            _2182 = _2181;
        endcase
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2185 <= _1565;
        else
            _2185 <= _2182;
    end
    assign _2186 = _2185 == _2139;
    assign _2205 = ~ g_hoff_0;
    assign _2206 = _2205 & _2186;
    assign _2254 = _2206 ? _2253 : _2251;
    assign _2245 = _2210[17:0];
    assign _2243 = _2210[18:18];
    assign _2244 = ~ _2243;
    assign _2246 = { _2244,
                     _2245 };
    assign _2241 = _2238[17:0];
    assign _2232 = _428[15:1];
    assign _2233 = { _1565,
                     _2232 };
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2236 <= _1691;
        else
            _2236 <= _2233;
    end
    assign gnd = 1'b0;
    assign _2238 = { gnd,
                     _2236,
                     _1729 };
    assign _2239 = _2238[18:18];
    assign _2240 = ~ _2239;
    assign _2242 = { _2240,
                     _2241 };
    assign _2247 = _2242 < _2246;
    assign _6494 = _2247 | _2254;
    assign _6495 = _2230 & _6494;
    assign _6500 = _6495 ? _6499 : _6498;
    assign _6502 = _2652 ? _1565 : _6500;
    assign _426 = _6502;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_hoff_0 <= _1565;
        else
            g_hoff_0 <= _426;
    end
    assign _2188 = g_hoff_0 & _2187;
    assign _2204 = _2188 ? _2203 : _2202;
    assign _2210 = { _2204,
                     _2209,
                     vdd };
    assign _2211 = _2210[18:18];
    assign _2212 = ~ _2211;
    assign _2214 = { _2212,
                     _2213 };
    assign _2169 = _2166[17:0];
    assign _2162 = { _1573,
                     _428 };
    assign _428 = host_lane0_div_int;
    assign _2158 = _428[15:1];
    assign _2160 = { _3112,
                     _2158,
                     _3112 };
    assign _2163 = _2160 - _2162;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2166 <= _2222;
        else
            _2166 <= _2163;
    end
    assign _2167 = _2166[18:18];
    assign _2168 = ~ _2167;
    assign _2170 = { _2168,
                     _2169 };
    assign _2215 = _2170 < _2214;
    assign _2229 = _2215 & _2228;
    assign _1036 = g_mode_0 == _3023;
    assign _2155 = _2126 | _1036;
    assign _2154 = _2146 & _2150;
    assign _2156 = _2154 & _2155;
    assign _2230 = _2156 & _2229;
    assign _2248 = _2230 & _2247;
    assign _2250 = _2248 & _2249;
    assign _2276 = _2250 ? _2275 : _2274;
    assign _430 = host_lane0_code;
    assign _2150 = _430 == _1730;
    assign _2151 = ~ _2150;
    assign _2152 = _2148 | _2151;
    assign _2145 = ~ _434;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2142 <= _1565;
        else
            _2142 <= _2139;
    end
    assign _2135 = _508[7:7];
    assign _2134 = _508[6:6];
    assign _2133 = _508[5:5];
    assign _2132 = _508[4:4];
    assign _2131 = _508[3:3];
    assign _2130 = _508[2:2];
    assign _2129 = _508[1:1];
    assign _2128 = _508[0:0];
    assign _432 = host_lane0_data_pin;
    always @* begin
        case (_432)
        0:
            _2136 = _2128;
        1:
            _2136 = _2129;
        2:
            _2136 = _2130;
        3:
            _2136 = _2131;
        4:
            _2136 = _2132;
        5:
            _2136 = _2133;
        6:
            _2136 = _2134;
        default:
            _2136 = _2135;
        endcase
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2139 <= _1565;
        else
            _2139 <= _2136;
    end
    assign _2143 = _2139 ^ _2142;
    assign _2144 = _439 & _2143;
    assign _2146 = _2144 & _2145;
    assign _2153 = _2146 & _2152;
    assign _2279 = _2153 ? _2278 : _2276;
    assign _434 = host_lane0_clk_pin_en;
    assign _2300 = _434 ? _2299 : _2279;
    assign _2126 = g_mode_0 == _1730;
    assign _2127 = _2126 & _439;
    assign _2301 = _2127 & _2300;
    assign _6564 = _2301 ? _6563 : _6512;
    assign _2345 = _436 == _2671;
    assign _6566 = _2345 ? _3112 : _6564;
    assign _6335 = _436 == _3396;
    assign _6573 = _6335 ? _6572 : _6566;
    assign _2652 = _436 == _2702;
    assign _6580 = _2652 ? _6579 : _6573;
    assign _2649 = _436 == _2672;
    assign _2650 = _2649 | _473;
    assign _6582 = _2650 ? _3112 : _6580;
    assign _435 = _6582;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            g_mode_0 <= _3112;
        else
            g_mode_0 <= _435;
    end
    assign _2148 = g_mode_0 == _1729;
    assign _2522 = _2148 | _2126;
    assign _5667 = _436 == _2702;
    assign _6588 = _5667 ? _3331 : _2520;
    assign _5663 = _436 == _2672;
    assign _4315 = _1144[90:88];
    assign _4314 = _1138[90:88];
    assign _4313 = _1132[90:88];
    assign _4312 = _504[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _4312;
        1:
            f_w_tx_pin = _4313;
        2:
            f_w_tx_pin = _4314;
        default:
            f_w_tx_pin = _4315;
        endcase
    end
    assign _4308 = _1144[87:87];
    assign _4307 = _1138[87:87];
    assign _4306 = _1132[87:87];
    assign _4305 = _504[87:87];
    always @* begin
        case (f_winner)
        0:
            _4309 = _4305;
        1:
            _4309 = _4306;
        2:
            _4309 = _4307;
        default:
            _4309 = _4308;
        endcase
    end
    assign _6583 = ~ _4309;
    assign _6584 = _1708 & _6583;
    assign _6586 = _6584 ? f_w_tx_pin : _1573;
    assign _436 = _6586;
    assign _5661 = _436 == _2671;
    assign _5664 = _5661 | _5663;
    assign _5665 = _5664 | _473;
    assign _6590 = _5665 ? _1565 : _6588;
    assign _437 = _6590;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2520 <= _1565;
        else
            _2520 <= _437;
    end
    assign _439 = host_lane0_dir;
    assign _2516 = ~ _439;
    assign _441 = host_pkt0_en;
    assign _2517 = _441 & _2516;
    assign _2521 = _2517 & _2520;
    assign _2523 = _2521 & _2522;
    assign _2528 = _2523 & _2527;
    assign _2533 = _2528 & _2532;
    assign f_pkt_tx_req0 = _2533 & _2412;
    assign _2537 = f_pkt_tx_req0 | _2536;
    assign f_pkt_g0 = _2515 & _2537;
    assign _6591 = f_pkt_g0 & _2536;
    assign _6593 = _6591 | _6592;
    assign _6595 = _6593 | _6594;
    assign _443 = host_spec_locs_we;
    assign f_spec_we = _443 & _1763;
    assign _6597 = f_spec_we ? _1565 : _6595;
    assign _444 = _6597;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _2079 <= _1565;
        else
            _2079 <= _444;
    end
    assign _2514 = ~ _2079;
    assign _2091 = ~ f_sweeping;
    assign _446 = host_rec_we;
    assign _2090 = _446 & _1763;
    assign f_store_we = _2090 & _2091;
    assign _6601 = f_pf_n + _2702;
    assign _6602 = _6599 ? _6601 : f_pf_n;
    assign _6604 = _4529 ? _1573 : _6602;
    assign _6605 = _5504 ? _1573 : _6604;
    assign _447 = _6605;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pf_n <= _1573;
        else
            f_pf_n <= _447;
    end
    assign _2085 = f_pf_n[2:2];
    assign _2086 = ~ _2085;
    assign _2081 = f_beat_r < _2672;
    assign _2087 = _619 ? _2086 : _2081;
    assign f_fetch_rd = f_in_fetch & _2087;
    assign _2089 = f_fetch_rd | f_sweeping;
    assign _2093 = _2089 | f_store_we;
    assign _2513 = ~ _2093;
    assign _2515 = _2513 & _2514;
    assign _2580 = _2515 & _2579;
    assign _2583 = _2580 & _2582;
    assign _2585 = _2583 & _2584;
    assign _2586 = _2585 & f_in_eval;
    assign _2587 = _2586 & _468;
    assign _2588 = _2587 & f_pf_on;
    assign _2591 = _2588 & _2590;
    assign _6599 = _2591 | _6598;
    assign _6607 = _4529 ? _1565 : _6599;
    assign _6608 = _5504 ? _1565 : _6607;
    assign _448 = _6608;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pf_infl <= _1565;
        else
            f_pf_infl <= _448;
    end
    assign _6612 = f_pf_infl & _6611;
    assign _6613 = _6612 ? _274 : f_shadow0;
    assign _449 = _6613;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_shadow0 <= _492;
        else
            f_shadow0 <= _449;
    end
    assign _633 = f_shadow0[63:0];
    assign _5385 = _633[26:24];
    assign _5384 = _594[26:24];
    assign _5386 = _619 ? _5385 : _5384;
    assign _5382 = _1144[93:91];
    assign _5381 = _1138[93:91];
    assign _5380 = _1132[93:91];
    assign _5379 = _504[93:91];
    always @* begin
        case (f_winner)
        0:
            _5383 = _5379;
        1:
            _5383 = _5380;
        2:
            _5383 = _5381;
        default:
            _5383 = _5382;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5386 : _5383;
    assign _6614 = f_a_rst[1:1];
    assign _6615 = f_act_en & _6614;
    assign _6631 = _6615 ? _6630 : _6628;
    assign _6633 = _3070 ? _1691 : _6631;
    assign _450 = _6633;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _547 <= _1691;
        else
            _547 <= _450;
    end
    assign _1176 = _1132[25:24];
    always @* begin
        case (_1176)
        0:
            _1177 = f_clk0;
        1:
            _1177 = _547;
        2:
            _1177 = _550;
        default:
            _1177 = _550;
        endcase
    end
    assign _1179 = _1177 == _1562;
    assign _1270 = _1179 ? _1269 : _1266;
    assign _530 = { f_in_eval,
                    f_in_eval };
    assign _531 = { _530,
                    _530 };
    assign _532 = { _531,
                    _531 };
    assign _1144 = f_rec[511:400];
    assign f_chgmask3 = _1144[23:16];
    assign _1138 = f_rec[399:288];
    assign f_chgmask2 = _1138[23:16];
    assign f_chgmask0 = _504[23:16];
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
    assign _6640 = _1708 ? _6639 : _1738;
    assign _6641 = ~ _6640;
    assign f_watch = _594[57:50];
    assign _6636 = ~ f_watch;
    assign _6637 = f_changed_all & _6636;
    assign _6642 = _6637 & _6641;
    assign _452 = host_keep_chg;
    assign _6634 = f_in_eval & _452;
    assign _6643 = _6634 ? _6642 : _1738;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _6646 <= _1738;
        else
            _6646 <= _6643;
    end
    assign f_kept = _6646;
    assign _533 = f_kept & _532;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _527 <= _1738;
        else
            _527 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _527;
    assign _6648 = _488 == _1730;
    assign _6650 = _6648 ? _1738 : f_changed;
    assign _6647 = _488 == _1729;
    assign _6651 = _6647 ? f_changed_all : _6650;
    assign _6653 = _3070 ? _1738 : _6651;
    assign _454 = _6653;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_changed <= _1738;
        else
            f_changed <= _454;
    end
    assign _529 = f_changed | f_chg_now;
    assign f_changed_all = _529 | _533;
    assign _1170 = f_changed_all & f_chgmask1;
    assign _1172 = _1170 == _1738;
    assign _1173 = ~ _1172;
    assign f_chgmask1 = _1132[23:16];
    assign _1169 = f_chgmask1 == _1738;
    assign _1174 = _1169 | _1173;
    assign _1163 = _1132[7:0];
    assign _1161 = _1132[15:8];
    assign _456 = pins_in;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _508 <= _1738;
        else
            _508 <= _456;
    end
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pins_s <= _1738;
        else
            f_pins_s <= _508;
    end
    assign _1162 = f_pins_s ^ _1161;
    assign _1164 = _1162 & _1163;
    assign _1166 = _1164 == _1738;
    assign _1132 = f_rec[287:176];
    assign f_valid1 = _1132[111:111];
    assign _1167 = f_valid1 & _1166;
    assign _1175 = _1167 & _1174;
    assign _1271 = _1175 & _1270;
    assign _1281 = _1271 & _1280;
    assign _1320 = _1281 & _1319;
    assign _1321 = f_in_eval & _1320;
    assign _1325 = _1321 & _1324;
    assign f_fire1 = _1325 & _1159;
    assign _1497 = f_fire1 ? _1729 : _1495;
    assign f_winner = f_fire0 ? _3112 : _1497;
    always @* begin
        case (f_winner)
        0:
            _6663 = _4483;
        1:
            _6663 = _4487;
        2:
            _6663 = _4492;
        default:
            _6663 = _4497;
        endcase
    end
    assign _6664 = _6663 == _617;
    assign _6665 = ~ _6664;
    assign _6666 = _6665 ? _6663 : _617;
    assign _458 = host_recover_loc;
    assign _6657 = _3070 ? _458 : _6656;
    assign _459 = _6657;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _6656 <= _613;
        else
            _6656 <= _459;
    end
    assign f_policy = _594[59:58];
    assign _6660 = f_policy == _1730;
    assign _6661 = _6660 ? _6656 : _617;
    assign _6662 = f_viol_now ? _6661 : _617;
    assign _6667 = _1708 ? _6666 : _6662;
    assign _6658 = _488 == _1730;
    assign _6668 = _6658 ? _6667 : _617;
    assign _6669 = _3070 ? _156 : _6668;
    assign _460 = _6669;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _617 <= _613;
        else
            _617 <= _460;
    end
    assign _4483 = _504[110:105];
    assign _4484 = _4483 == _617;
    assign _4485 = ~ _4484;
    assign _4486 = f_valid0 & _4485;
    assign _4491 = _4486 | _4490;
    assign _4496 = _4491 | _4495;
    assign _4501 = _4496 | _4500;
    assign _4482 = f_in_eval & _468;
    assign _4502 = _4482 & _4501;
    assign _4529 = _4502 & _4528;
    assign _6671 = _4529 ? _3331 : f_pf_on;
    assign _5502 = ~ _619;
    assign _5503 = f_in_fetch & _5502;
    assign _5501 = _3070 | _631;
    assign _5504 = _5501 | _5503;
    assign _6673 = _5504 ? _1565 : _6671;
    assign _461 = _6673;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pf_on <= _1565;
        else
            f_pf_on <= _461;
    end
    assign vdd = 1'b1;
    assign _463 = clear;
    assign _465 = clock;
    assign _6674 = ~ _631;
    assign _6675 = _619 & _6674;
    assign _466 = _6675;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _605 <= _1565;
        else
            _605 <= _466;
    end
    assign _468 = host_fetch_ahead;
    assign _606 = _468 | _605;
    assign _601 = f_beat_r == _1573;
    assign _602 = f_in_fetch & _601;
    assign _607 = _602 & _606;
    assign _611 = _607 & f_pf_on;
    assign _619 = _611 & _618;
    assign _631 = _619 & _630;
    assign _2848 = f_beat_r == _2672;
    assign _2849 = f_in_fetch & _2848;
    assign f_entry_now = _2849 | _631;
    assign f_act_en = f_entry_now | _1708;
    assign _6677 = f_act_en & _6676;
    assign _6693 = _6677 ? _6692 : _6690;
    assign _6695 = _3070 ? _1691 : _6693;
    assign _469 = _6695;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_clk0 <= _1691;
        else
            f_clk0 <= _469;
    end
    assign _3083 = _594[33:32];
    always @* begin
        case (_3083)
        0:
            _3084 = f_clk0;
        1:
            _3084 = _547;
        2:
            _3084 = _550;
        default:
            _3084 = _550;
        endcase
    end
    assign _3082 = _594[49:34];
    assign _3085 = _3082 < _3084;
    assign _594 = f_rec[63:0];
    assign _3080 = _594[31:31];
    assign _3078 = ~ _1708;
    assign _3079 = f_in_eval & _3078;
    assign _3081 = _3079 & _3080;
    assign _3086 = _3081 & _3085;
    assign _3091 = _3086 & _3090;
    assign _3099 = _3091 | f_unexp_now;
    assign f_viol_now = _3099 | f_amb_now;
    assign _6701 = f_viol_now ? _6700 : f_beat_r;
    assign _6704 = _1708 ? _6703 : _6701;
    assign _6697 = _488 == _1730;
    assign _6705 = _6697 ? _6704 : f_beat_r;
    assign _6696 = _488 == _1729;
    assign _6710 = _6696 ? _6709 : _6705;
    assign _6712 = _3070 ? _1573 : _6710;
    assign _470 = _6712;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_beat_r <= _1573;
        else
            f_beat_r <= _470;
    end
    assign _562 = f_beat_r == _1573;
    assign f_in_fetch = _488 == _1729;
    assign _563 = f_in_fetch & _562;
    assign _6717 = _563 ? _1509 : _6716;
    assign _6713 = _488 == _1729;
    assign _6718 = _6713 ? _6717 : _493;
    assign _471 = _6718;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _493 <= _492;
        else
            _493 <= _471;
    end
    assign f_rec = { _493,
                     _496,
                     _499,
                     _502 };
    assign _504 = f_rec[175:64];
    assign f_valid0 = _504[111:111];
    assign _518 = f_valid0 & _517;
    assign _540 = _518 & _539;
    assign _964 = _540 & _963;
    assign _1070 = _964 & _1069;
    assign _1117 = _1070 & _1116;
    assign f_in_eval = _488 == _1730;
    assign _1118 = f_in_eval & _1117;
    assign _1127 = _1118 & _1126;
    assign f_fire0 = _1127 & _1159;
    assign _1593 = f_fire0 | f_fire1;
    assign _1594 = _1593 | f_fire2;
    assign _1708 = _1594 | f_fire3;
    assign _6737 = _1708 ? _6736 : _6734;
    assign _6722 = _488 == _3023;
    assign _6724 = _6722 ? _3112 : _488;
    assign _6720 = _488 == _1730;
    assign _6738 = _6720 ? _6737 : _6724;
    assign _6719 = _488 == _1729;
    assign _6741 = _6719 ? _6740 : _6738;
    assign _473 = host_stop;
    assign _6743 = _473 ? _3112 : _6741;
    assign _6745 = _3070 ? _1729 : _6743;
    assign _474 = _6745;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            _488 <= _3112;
        else
            _488 <= _474;
    end
    assign _1763 = _488 == _3112;
    assign _476 = host_verify;
    assign _4352 = _476 & _1763;
    assign _4354 = _4352 & _4353;
    assign _6747 = _4354 ? _3331 : f_sweeping;
    assign _6757 = f_sweeping ? _6756 : _6747;
    assign _477 = _6757;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_sweeping <= _1565;
        else
            f_sweeping <= _477;
    end
    assign _6770 = f_sweeping ? _6769 : _6763;
    assign _478 = _6770;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_image_valid <= _1565;
        else
            f_image_valid <= _478;
    end
    assign _480 = host_start;
    assign _3064 = _480 & f_image_valid;
    assign _3070 = _3064 & _3069;
    assign _6805 = _3070 ? _1738 : _6803;
    assign _481 = _6805;
    always @(posedge _465 or posedge _463) begin
        if (_463)
            f_pout <= _1738;
        else
            f_pout <= _481;
    end
    assign _2941 = f_pout[7:7];
    assign _483 = host_pin_src;
    assign _2937 = _483[23:21];
    always @* begin
        case (_2937)
        0:
            _2948 = _2941;
        1:
            _2948 = f_lane0_out;
        2:
            _2948 = _2942;
        3:
            _2948 = _2943;
        4:
            _2948 = _2945;
        5:
            _2948 = f_lane1_out;
        6:
            _2948 = _2946;
        default:
            _2948 = _2947;
        endcase
    end
    assign _3012 = { _2948,
                     _2957,
                     _2966,
                     _2975,
                     _2984,
                     _2993,
                     _3002,
                     _3011 };
    assign _6807 = _3012 & _6806;
    assign pins_out = _6807;
    assign pins_oe = _4351;
    assign st_running = _4277;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _617;
    assign st_accepting = _4276;
    assign st_taken = _3077;
    assign st_taken_edge = _3116;
    assign st_viol = _3103;
    assign st_viol_kind = _3113;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2777;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _4272;
    assign st_rx_empty = _4058;
    assign st_vlog_data = _4056;
    assign st_vlog_empty = _3500;
    assign st_cov_rdata = _3508;
    assign st_irq = _3504;
    assign st_halted_viol = _3458;
    assign st_rx_overflow = _3451;
    assign st_vlog_overflow = _3433;
    assign st_cov_overrun = _3426;
    assign st_host_err = _3409;
    assign st_host_err_cause = _3414;
    assign st_lane_active = _3359;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _3354;
    assign st_tx_underrun = _3330;
    assign st_digest = _3107;
    assign st_trip = _3015;
    assign st_drops = _2936;
    assign st_lane_status = _2772;
    assign st_pkt_busy = _284;
    assign st_pkt_rdata = _2626;
    assign st_pkt_cnt = _2620;
    assign st_cnt = _977;
    assign st_crc = _2619;
    assign st_spec_locs = _1786;
    assign ram_rec_addr = _2616;
    assign ram_rec_re = _2592;
    assign ram_rec_we = _2511;
    assign ram_rec_wdata = _2510;
    assign ram_cov_addr = _1782;
    assign ram_cov_re = _1777;
    assign ram_cov_we = _1774;
    assign ram_cov_wdata = _1761;

endmodule
